// start_resources.cpp - Phase 2 mod: 10x starting resources (PARTIAL).
//
// WARNING: This mod does NOT work for random maps. See explanation below.
//
// Hooks `ParserGetIntValueByKeyByHandle(parser, key)` at absolute address
// 0x006eabd4 (ASLR off, see findings/meta/engine_overview.md section 1).
//
// Original idea: script `common.inc/dogenerate.inc` calls this native with
// keys 'food'/'wood'/'stone'/'gold'/'iron'/'coal' to read the `addresources`
// block of starting settings. Intercepting and multiplying the result by 10
// would grant 10x starting resources.
//
// Reality:
// - The hook installs cleanly and bytes verify (jmp to hook_fn, trampoline
//   with copied 7-byte prologue + jmp_back).
// - The DLL is loaded into an ALREADY running cossacks.exe via
//   dev/attach.py (CreateProcess does not work because the Steam mutex
//   kills the stub process, focus returns to the existing window, and the
//   DLL loads into the dying stub instead of the live game).
// - The hook does NOT fire on random maps because random maps go through
//   `common.inc/initmapgen.inc`, which grants resources via a bytecode
//   literal 5000:
//
//       case gMap.settings.gen.resourcestart of
//          2: begin
//             _res_SetResToPlayerByIndex(i, j, 5000);
//             ...
//
//   `_res_SetResToPlayerByIndex` is a Pascal script procedure (not native),
//   and 5000 is a bytecode literal. The native `ParserGetIntValueByKeyByHandle`
//   is NOT called on this path. So the native hook is fundamentally not on
//   the right codepath for random maps.
//
// To actually modify random map starting resources we need either (a) patch
// the 5000 bytecode literal in the DWS constants pool after compilation,
// (b) use the DWS Eval API to run a custom script after game-start, or
// (c) hook another native invoked during random map setup that can affect
// resources. All three require a separate RE session.
//
// For scenarios with an `addresources` block (going through dogenerate.inc)
// the hook SHOULD trigger - this has not been empirically validated.

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <process.h>

// -- Constants -------------------------------------------------------
static const uintptr_t TARGET_ADDR = 0x006eabd4;
static const size_t    PROLOGUE_SIZE = 7;
static const int       RESOURCE_MULT = 10;
static const char*     LOG_PATH = "C:\\Temp\\cossacks_inject.log";

typedef int (__stdcall *ParserGetIntFn)(int aparser, const char *akey);

static ParserGetIntFn   g_orig_trampoline = nullptr;
static volatile LONG    g_call_count = 0;

// -- Logging ---------------------------------------------------------
static void log_line(const char *fmt, ...) {
    FILE *fp = nullptr;
    if (fopen_s(&fp, LOG_PATH, "a") != 0 || !fp) return;
    va_list ap;
    va_start(ap, fmt);
    vfprintf(fp, fmt, ap);
    va_end(ap);
    fclose(fp);
}

// -- Hook ------------------------------------------------------------
static bool is_resource_key(const char *key) {
    if (!key) return false;
    return strcmp(key, "food")  == 0
        || strcmp(key, "wood")  == 0
        || strcmp(key, "stone") == 0
        || strcmp(key, "gold")  == 0
        || strcmp(key, "iron")  == 0
        || strcmp(key, "coal")  == 0;
}

static int __stdcall hook_ParserGetInt(int aparser, const char *akey) {
    InterlockedIncrement(&g_call_count);
    int orig = g_orig_trampoline(aparser, akey);
    if (is_resource_key(akey)) {
        int modified = orig * RESOURCE_MULT;
        log_line("[hook] RESOURCE key='%s' orig=%d -> %d\n",
                 akey, orig, modified);
        return modified;
    }
    return orig;
}

// -- Hook installation -----------------------------------------------
//
// 1. Trampoline: 7 bytes of copied prologue + 5-byte jmp back to
//    (target+7). Allocated in RWX memory.
// 2. Target patch: 5-byte relative jmp to hook_ParserGetInt + 2 NOPs
//    to cleanly cover the `mov ebx, [ebp+8]` instruction.
// 3. FlushInstructionCache on both regions - required after self-modifying
//    code (i-cache vs d-cache coherency).

static bool install_hook() {
    uint8_t *target = (uint8_t*)TARGET_ADDR;

    static const uint8_t expected[PROLOGUE_SIZE] =
        { 0x55, 0x8b, 0xec, 0x53, 0x8b, 0x5d, 0x08 };
    if (memcmp(target, expected, PROLOGUE_SIZE) != 0) {
        log_line("[hook] PROLOGUE MISMATCH at 0x%p\n", (void*)target);
        return false;
    }

    const size_t TRAMP_SIZE = PROLOGUE_SIZE + 5;
    uint8_t *tramp = (uint8_t*)VirtualAlloc(
        nullptr, TRAMP_SIZE,
        MEM_COMMIT | MEM_RESERVE,
        PAGE_EXECUTE_READWRITE
    );
    if (!tramp) {
        log_line("[hook] VirtualAlloc failed: %lu\n", GetLastError());
        return false;
    }

    memcpy(tramp, target, PROLOGUE_SIZE);
    int32_t jmp_back =
        (int32_t)((uintptr_t)(target + PROLOGUE_SIZE)
                - (uintptr_t)(tramp  + PROLOGUE_SIZE + 5));
    tramp[PROLOGUE_SIZE] = 0xe9;
    *(int32_t*)(tramp + PROLOGUE_SIZE + 1) = jmp_back;
    g_orig_trampoline = (ParserGetIntFn)tramp;

    DWORD old_prot;
    if (!VirtualProtect(target, PROLOGUE_SIZE, PAGE_EXECUTE_READWRITE, &old_prot)) {
        log_line("[hook] VirtualProtect failed: %lu\n", GetLastError());
        return false;
    }
    int32_t jmp_to_hook =
        (int32_t)((uintptr_t)&hook_ParserGetInt - (uintptr_t)target - 5);
    target[0] = 0xe9;
    *(int32_t*)(target + 1) = jmp_to_hook;
    target[5] = 0x90;
    target[6] = 0x90;
    VirtualProtect(target, PROLOGUE_SIZE, old_prot, &old_prot);

    FlushInstructionCache(GetCurrentProcess(), target, PROLOGUE_SIZE);
    FlushInstructionCache(GetCurrentProcess(), tramp,  TRAMP_SIZE);

    log_line("[hook] Installed target=0x%p tramp=0x%p mult=%dx hook_fn=0x%p\n",
             (void*)target, (void*)tramp, RESOURCE_MULT,
             (void*)&hook_ParserGetInt);
    return true;
}

// -- DllMain --------------------------------------------------------
BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID /*reserved*/) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);

        time_t now = time(nullptr);
        struct tm tm_now;
        localtime_s(&tm_now, &now);
        char timebuf[64];
        strftime(timebuf, sizeof(timebuf), "%Y-%m-%d %H:%M:%S", &tm_now);

        log_line("\n[%s] starting_resources.dll PROCESS_ATTACH pid=%lu\n",
                 timebuf, GetCurrentProcessId());
        install_hook();
    }
    return TRUE;
}
