#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

#include <cstring>

#include "multiple_instances_fix.h"
#include "../core/runtime_log.h"

namespace MultipleInstancesFix {
namespace {
constexpr uintptr_t kPreferredImageBase = 0x00400000;
// Change only the branch after GetLastError. The game's mutex creation and
// normal handle cleanup remain in its own code.

bool ReadBytes(uintptr_t address, uint8_t (&bytes)[2])
{
    __try {
        memcpy(bytes, reinterpret_cast<const void*>(address), sizeof(bytes));
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

bool SiblingIniPath(char (&path)[MAX_PATH])
{
    const DWORD length = GetModuleFileNameA(nullptr, path, MAX_PATH);
    if (!length || length >= MAX_PATH)
        return false;
    size_t prefix = length;
    while (prefix && path[prefix - 1] != '\\' && path[prefix - 1] != '/')
        --prefix;
    constexpr char name[] = "cossacks_patch.ini";
    if (!prefix || prefix + sizeof(name) > MAX_PATH)
        return false;
    memcpy(path + prefix, name, sizeof(name));
    return true;
}

bool ImageSize(uintptr_t base, uint32_t* size)
{
    IMAGE_DOS_HEADER dos{};
    IMAGE_NT_HEADERS32 nt{};
    __try {
        memcpy(&dos, reinterpret_cast<const void*>(base), sizeof(dos));
        if (dos.e_magic != IMAGE_DOS_SIGNATURE || dos.e_lfanew < 0 ||
            dos.e_lfanew > 4096)
            return false;
        memcpy(&nt, reinterpret_cast<const void*>(base + dos.e_lfanew),
               sizeof(nt));
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
    if (nt.Signature != IMAGE_NT_SIGNATURE ||
        nt.OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC ||
        nt.OptionalHeader.ImageBase != kPreferredImageBase)
        return false;
    *size = nt.OptionalHeader.SizeOfImage;
    return true;
}
} // namespace

bool Install(uintptr_t exeBase, uint32_t imageSize)
{
    if (!exeBase || imageSize < sizeof(kExpectedBytes) ||
        kPatchRva > imageSize - sizeof(kExpectedBytes)) {
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: patch RVA outside executable image");
        return false;
    }

    const uintptr_t address = exeBase + kPatchRva;
    uint8_t actual[2]{};
    if (!ReadBytes(address, actual)) {
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: cannot read VA=%08lX",
            static_cast<unsigned long>(address));
        return false;
    }
    if (memcmp(actual, kExpectedBytes, sizeof(actual)) != 0) {
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: byte mismatch at VA=%08lX (expected 75 3C, found %02X %02X)",
            static_cast<unsigned long>(address), actual[0], actual[1]);
        return false;
    }

    void* const target = reinterpret_cast<void*>(address);
    DWORD oldProtection = 0;
    if (!VirtualProtect(target, sizeof(kReplacementBytes),
                        PAGE_EXECUTE_READWRITE, &oldProtection)) {
        const DWORD error = GetLastError();
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: VirtualProtect at VA=%08lX, Win32=%lu",
            static_cast<unsigned long>(address), error);
        return false;
    }

    SIZE_T written = 0;
    const BOOL wrote = WriteProcessMemory(GetCurrentProcess(), target,
        kReplacementBytes, sizeof(kReplacementBytes), &written);
    const DWORD writeError = wrote ? ERROR_SUCCESS : GetLastError();
    uint8_t verified[2]{};
    const bool matches = wrote && written == sizeof(kReplacementBytes) &&
        ReadBytes(address, verified) &&
        memcmp(verified, kReplacementBytes, sizeof(verified)) == 0;
    const BOOL flushed = matches && FlushInstructionCache(
        GetCurrentProcess(), target, sizeof(kReplacementBytes));
    const DWORD flushError = matches && !flushed ? GetLastError() : ERROR_SUCCESS;
    if (!matches || !flushed) {
        SIZE_T restoredBytes = 0;
        const BOOL rolledBack = WriteProcessMemory(GetCurrentProcess(), target,
            kExpectedBytes, sizeof(kExpectedBytes), &restoredBytes);
        const BOOL rollbackFlushed = FlushInstructionCache(
            GetCurrentProcess(), target, sizeof(kExpectedBytes));
        DWORD ignored = 0;
        const BOOL protectionRestored = VirtualProtect(
            target, sizeof(kExpectedBytes), oldProtection, &ignored);
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed at VA=%08lX: wrote %lu/2, write Win32=%lu, verify=%s, flush Win32=%lu, rollback=%s, rollback cache=%s, protection=%s",
            static_cast<unsigned long>(address), static_cast<unsigned long>(written),
            writeError, matches ? "ok" : "failed", flushError,
            rolledBack && restoredBytes == sizeof(kExpectedBytes)
                ? "ok" : "failed", rollbackFlushed ? "ok" : "failed",
            protectionRestored ? "ok" : "failed");
        return false;
    }

    DWORD ignored = 0;
    if (!VirtualProtect(target, sizeof(kReplacementBytes), oldProtection, &ignored)) {
        const DWORD restoreError = GetLastError();
        SIZE_T restoredBytes = 0;
        const BOOL rolledBack = WriteProcessMemory(GetCurrentProcess(), target,
            kExpectedBytes, sizeof(kExpectedBytes), &restoredBytes);
        const BOOL rollbackFlushed = FlushInstructionCache(
            GetCurrentProcess(), target, sizeof(kExpectedBytes));
        const BOOL protectionRestored = VirtualProtect(
            target, sizeof(kExpectedBytes), oldProtection, &ignored);
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: restoring protection at VA=%08lX, Win32=%lu, rollback=%s, rollback cache=%s, protection retry=%s",
            static_cast<unsigned long>(address), restoreError,
            rolledBack && restoredBytes == sizeof(kExpectedBytes)
                ? "ok" : "failed", rollbackFlushed ? "ok" : "failed",
            protectionRestored ? "ok" : "failed");
        return false;
    }
    RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
        RuntimeLog::Level::Info,
        "[MultipleInstancesFix] installed at VA=%08lX (75 3C -> EB 3C)",
        static_cast<unsigned long>(address));
    return true;
}

void Start()
{
    char ini[MAX_PATH]{};
    if (!SiblingIniPath(ini)) {
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: cannot locate cossacks_patch.ini");
        return;
    }
    if (GetPrivateProfileIntA("Fixes", "AllowMultipleInstances", 0, ini) != 1)
        return;

    const uintptr_t base = reinterpret_cast<uintptr_t>(GetModuleHandleW(nullptr));
    uint32_t size = 0;
    if (!base || !ImageSize(base, &size)) {
        RuntimeLog::Write(RuntimeLog::Fix::MultipleInstances,
            RuntimeLog::Level::Error,
            "[MultipleInstancesFix] install failed: unsupported executable image");
        return;
    }
    Install(base, size);
}

} // namespace MultipleInstancesFix
