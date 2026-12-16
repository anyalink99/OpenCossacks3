"""inject.py — launch cossacks.exe with hello.dll injected via classic
CreateProcess(SUSPENDED) + CreateRemoteThread(LoadLibrary) technique.

Usage:
    python inject.py [path-to-cossacks.exe]

Defaults to the Steam install path if no argument given. Output appears
in C:\\Temp\\cossacks_inject.log (DLL writes there on attach).

Steps performed (textbook Windows DLL injection):
  1. CreateProcess on target.exe with CREATE_SUSPENDED — main thread
     created but not started yet.
  2. VirtualAllocEx in the target process — allocate memory for the
     DLL path string.
  3. WriteProcessMemory — copy our DLL path into that allocation.
  4. Find LoadLibraryA in the target (see below for the wrinkle).
  5. CreateRemoteThread with LoadLibraryA as entry point and the
     allocated path as the argument — target loads our DLL,
     DllMain fires DLL_PROCESS_ATTACH.
  6. WaitForSingleObject — wait until the remote LoadLibrary returns.
  7. ResumeThread — let the game's own main thread run.

The wrinkle: when the Python launcher is 64-bit but the target is
32-bit (cossacks.exe is x86), the kernel32.dll in OUR process is the
64-bit copy at a different base than the target's 32-bit kernel32.
So we can't just grab LoadLibraryA from our own kernel32. Instead:
  * find the target's kernel32 base via Toolhelp32 snapshot
  * parse SysWOW64\\kernel32.dll on disk to get LoadLibraryA's RVA
  * add them
If the launcher is 32-bit, the simple GetProcAddress path works.
"""
from __future__ import annotations

import ctypes
import ctypes.wintypes as wt
import sys
import time
from pathlib import Path

# ── Win32 API setup ──────────────────────────────────────────────────
kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
ntdll    = ctypes.WinDLL("ntdll",    use_last_error=True)

IS_64BIT = ctypes.sizeof(ctypes.c_void_p) == 8

# Constants
CREATE_SUSPENDED   = 0x00000004
PAGE_READWRITE     = 0x04
MEM_COMMIT_RESERVE = 0x00001000 | 0x00002000
INFINITE           = 0xFFFFFFFF
INVALID_HANDLE     = ctypes.c_void_p(-1).value
TH32CS_SNAPMODULE  = 0x00000008
TH32CS_SNAPMODULE32= 0x00000010

# ── Explicit ctypes signatures (critical on 64-bit Python) ──
# Default restype is c_int (4 bytes signed). For functions returning
# pointers, that truncates the address. Always set restype to c_void_p
# (or HANDLE) for pointer-returning APIs.
kernel32.GetModuleHandleA.restype  = ctypes.c_void_p
kernel32.GetModuleHandleA.argtypes = [ctypes.c_char_p]

kernel32.GetProcAddress.restype  = ctypes.c_void_p
kernel32.GetProcAddress.argtypes = [ctypes.c_void_p, ctypes.c_char_p]

kernel32.VirtualAllocEx.restype  = ctypes.c_void_p
kernel32.VirtualAllocEx.argtypes = [
    wt.HANDLE, ctypes.c_void_p, ctypes.c_size_t, wt.DWORD, wt.DWORD,
]

kernel32.WriteProcessMemory.restype  = wt.BOOL
kernel32.WriteProcessMemory.argtypes = [
    wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p,
    ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t),
]

kernel32.CreateRemoteThread.restype  = wt.HANDLE
kernel32.CreateRemoteThread.argtypes = [
    wt.HANDLE, ctypes.c_void_p, ctypes.c_size_t,
    ctypes.c_void_p, ctypes.c_void_p, wt.DWORD, ctypes.POINTER(wt.DWORD),
]

kernel32.WaitForSingleObject.restype  = wt.DWORD
kernel32.WaitForSingleObject.argtypes = [wt.HANDLE, wt.DWORD]

kernel32.ResumeThread.restype  = wt.DWORD
kernel32.ResumeThread.argtypes = [wt.HANDLE]

kernel32.CloseHandle.restype  = wt.BOOL
kernel32.CloseHandle.argtypes = [wt.HANDLE]

kernel32.CreateToolhelp32Snapshot.restype  = wt.HANDLE
kernel32.CreateToolhelp32Snapshot.argtypes = [wt.DWORD, wt.DWORD]

kernel32.SuspendThread.restype  = wt.DWORD
kernel32.SuspendThread.argtypes = [wt.HANDLE]

# NtResumeProcess decrements suspend count of ALL threads. Used once
# to let WOW64 finish loading the 32-bit kernel32 in the target.
# NB: we deliberately DON'T use NtSuspendProcess to re-suspend — that
# freezes sub-threads which may be holding the loader lock, causing the
# subsequent LoadLibraryA in our remote thread to deadlock.
ntdll.NtResumeProcess.restype   = wt.DWORD
ntdll.NtResumeProcess.argtypes  = [wt.HANDLE]


class STARTUPINFOA(ctypes.Structure):
    _fields_ = [
        ("cb",               wt.DWORD),
        ("lpReserved",       ctypes.c_char_p),
        ("lpDesktop",        ctypes.c_char_p),
        ("lpTitle",          ctypes.c_char_p),
        ("dwX",              wt.DWORD),
        ("dwY",              wt.DWORD),
        ("dwXSize",          wt.DWORD),
        ("dwYSize",          wt.DWORD),
        ("dwXCountChars",    wt.DWORD),
        ("dwYCountChars",    wt.DWORD),
        ("dwFillAttribute",  wt.DWORD),
        ("dwFlags",          wt.DWORD),
        ("wShowWindow",      wt.WORD),
        ("cbReserved2",      wt.WORD),
        ("lpReserved2",      ctypes.c_void_p),
        ("hStdInput",        wt.HANDLE),
        ("hStdOutput",       wt.HANDLE),
        ("hStdError",        wt.HANDLE),
    ]


class PROCESS_INFORMATION(ctypes.Structure):
    _fields_ = [
        ("hProcess",    wt.HANDLE),
        ("hThread",     wt.HANDLE),
        ("dwProcessId", wt.DWORD),
        ("dwThreadId",  wt.DWORD),
    ]


class MODULEENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize",         wt.DWORD),
        ("th32ModuleID",   wt.DWORD),
        ("th32ProcessID",  wt.DWORD),
        ("GlblcntUsage",   wt.DWORD),
        ("ProccntUsage",   wt.DWORD),
        ("modBaseAddr",    ctypes.c_void_p),
        ("modBaseSize",    wt.DWORD),
        ("hModule",        ctypes.c_void_p),
        ("szModule",       ctypes.c_char * 256),
        ("szExePath",      ctypes.c_char * 260),
    ]


kernel32.Module32First.restype  = wt.BOOL
kernel32.Module32First.argtypes = [wt.HANDLE, ctypes.POINTER(MODULEENTRY32)]
kernel32.Module32Next.restype   = wt.BOOL
kernel32.Module32Next.argtypes  = [wt.HANDLE, ctypes.POINTER(MODULEENTRY32)]


# ── Helpers for cross-bitness LoadLibraryA resolution ───────────────

def _find_module_base(pid: int, module_name: bytes) -> int:
    """Find the load base of `module_name` in the target process via
    Toolhelp32 snapshot. Works across the 64→32 bitness boundary when
    TH32CS_SNAPMODULE32 is included.

    Retries on ERROR_PARTIAL_COPY (299), which appears on suspended 32-bit
    targets queried from 64-bit code before WOW64 is fully initialized.
    """
    last_err = 0
    for _ in range(20):
        h_snap = kernel32.CreateToolhelp32Snapshot(
            TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid,
        )
        if h_snap != INVALID_HANDLE:
            try:
                me = MODULEENTRY32()
                me.dwSize = ctypes.sizeof(me)
                if kernel32.Module32First(h_snap, ctypes.byref(me)):
                    target = module_name.lower()
                    while True:
                        if me.szModule.lower() == target:
                            return me.modBaseAddr
                        if not kernel32.Module32Next(h_snap, ctypes.byref(me)):
                            break
            finally:
                kernel32.CloseHandle(h_snap)
        last_err = ctypes.get_last_error()
        time.sleep(0.05)
    raise OSError(f"Module {module_name.decode()} not found in pid={pid} "
                  f"(last GetLastError={last_err})")


def _parse_export_rva(dll_path: Path, export_name: bytes) -> int:
    """Read a PE32/PE32+ file from disk and return the RVA of a named
    export. Self-contained mini parser — avoids any external pefile dep.
    """
    data = dll_path.read_bytes()
    if data[:2] != b"MZ":
        raise ValueError(f"Not a PE file: {dll_path}")

    pe_off = int.from_bytes(data[0x3c:0x40], "little")
    if data[pe_off:pe_off+4] != b"PE\x00\x00":
        raise ValueError(f"Bad PE signature in {dll_path}")

    # COFF header (20 bytes) starts at pe_off+4
    num_sections    = int.from_bytes(data[pe_off+6:pe_off+8],   "little")
    opt_header_size = int.from_bytes(data[pe_off+20:pe_off+22], "little")
    opt_off = pe_off + 24

    magic = int.from_bytes(data[opt_off:opt_off+2], "little")
    # 0x10b = PE32, 0x20b = PE32+
    dd_off = opt_off + (96 if magic == 0x10b else 112)

    # Data directory 0 = export table
    export_rva  = int.from_bytes(data[dd_off:dd_off+4],     "little")
    # export_size unused here

    sec_off = opt_off + opt_header_size

    def rva_to_file(rva: int) -> int:
        for i in range(num_sections):
            s = sec_off + i * 40
            virt_size = int.from_bytes(data[s+8:s+12],  "little")
            virt_addr = int.from_bytes(data[s+12:s+16], "little")
            raw_off   = int.from_bytes(data[s+20:s+24], "little")
            if virt_addr <= rva < virt_addr + max(virt_size, 1):
                return raw_off + (rva - virt_addr)
        raise ValueError(f"RVA 0x{rva:x} not in any section")

    exp_off = rva_to_file(export_rva)
    # IMAGE_EXPORT_DIRECTORY layout (only fields we need):
    #   +20 NumberOfFunctions, +24 NumberOfNames,
    #   +28 AddressOfFunctions, +32 AddressOfNames, +36 AddressOfNameOrdinals
    num_names = int.from_bytes(data[exp_off+24:exp_off+28], "little")
    funcs_rva = int.from_bytes(data[exp_off+28:exp_off+32], "little")
    names_rva = int.from_bytes(data[exp_off+32:exp_off+36], "little")
    ords_rva  = int.from_bytes(data[exp_off+36:exp_off+40], "little")

    funcs_off = rva_to_file(funcs_rva)
    names_off = rva_to_file(names_rva)
    ords_off  = rva_to_file(ords_rva)

    for i in range(num_names):
        name_rva = int.from_bytes(data[names_off + i*4:names_off + i*4 + 4], "little")
        name_off = rva_to_file(name_rva)
        end = data.index(b"\x00", name_off)
        if data[name_off:end] == export_name:
            ordinal = int.from_bytes(data[ords_off + i*2:ords_off + i*2 + 2], "little")
            return int.from_bytes(data[funcs_off + ordinal*4:funcs_off + ordinal*4 + 4], "little")

    raise RuntimeError(f"export {export_name.decode()} not found in {dll_path}")


def resolve_target_loadlibrary(pid: int) -> int:
    """Get the absolute address of LoadLibraryA *inside the target
    process*, handling 64-bit injector → 32-bit target cross-bitness.
    """
    if not IS_64BIT:
        # Same bitness: our kernel32 IS the target's kernel32.
        h = kernel32.GetModuleHandleA(b"kernel32.dll")
        if not h:
            raise OSError(f"GetModuleHandleA failed: {ctypes.get_last_error()}")
        addr = kernel32.GetProcAddress(h, b"LoadLibraryA")
        if not addr:
            raise OSError(f"GetProcAddress LoadLibraryA failed: {ctypes.get_last_error()}")
        return addr

    # 64-bit launcher, presumed 32-bit target. Read SysWOW64\kernel32.dll
    # on disk for the RVA, find the target's kernel32 base via Toolhelp32.
    sys_wow64 = Path(r"C:\Windows\SysWOW64\kernel32.dll")
    rva  = _parse_export_rva(sys_wow64, b"LoadLibraryA")
    base = _find_module_base(pid, b"kernel32.dll")
    return base + rva


# ── Injection orchestrator ───────────────────────────────────────────

def inject(exe_path: Path, dll_path: Path, extra_args: list[str] | None = None) -> int:
    """Launch exe_path with dll_path injected. Returns target PID."""
    if not exe_path.exists():
        raise FileNotFoundError(f"Target exe not found: {exe_path}")
    if not dll_path.exists():
        raise FileNotFoundError(f"DLL not found: {dll_path} (run build.bat first)")

    si = STARTUPINFOA()
    si.cb = ctypes.sizeof(si)
    pi = PROCESS_INFORMATION()

    # ── 1. CreateProcess (SUSPENDED) ──
    exe_dir = str(exe_path.parent).encode()
    cmd_parts = [f'"{exe_path}"'] + list(extra_args or [])
    cmd = " ".join(cmd_parts).encode()
    ok = kernel32.CreateProcessA(
        None, cmd, None, None, False,
        CREATE_SUSPENDED, None, exe_dir,
        ctypes.byref(si), ctypes.byref(pi),
    )
    if not ok:
        raise OSError(f"CreateProcessA failed: {ctypes.get_last_error()}")
    print(f"  [+] CreateProcess: pid={pi.dwProcessId}, tid={pi.dwThreadId} (SUSPENDED)")

    try:
        # ── 1b. Coax WOW64 into initializing (only when injector is 64-bit
        # and target is 32-bit) so Toolhelp32(SNAPMODULE32) succeeds.
        #
        # NtResumeProcess decrements suspend count of all threads — the
        # main thread, created at count=1 by CREATE_SUSPENDED, goes to 0
        # and starts running. During the 100 ms sleep, WOW64 initialises
        # and the loader spawns its own helper threads.
        #
        # To re-suspend WITHOUT deadlocking the subsequent LoadLibraryA,
        # we use SuspendThread on the MAIN thread only — not
        # NtSuspendProcess, which would also freeze the loader's helper
        # threads while they hold the loader lock, causing the remote
        # LoadLibraryA to wait forever.
        if IS_64BIT:
            ntdll.NtResumeProcess(pi.hProcess)
            time.sleep(0.1)
            prev = kernel32.SuspendThread(pi.hThread)
            if prev == 0xFFFFFFFF:
                raise OSError(f"SuspendThread (main) failed: {ctypes.get_last_error()}")

        # ── 2. VirtualAllocEx for DLL path string ──
        dll_str = str(dll_path.resolve()).encode("mbcs") + b"\x00"
        remote_buf = kernel32.VirtualAllocEx(
            pi.hProcess, None, len(dll_str),
            MEM_COMMIT_RESERVE, PAGE_READWRITE,
        )
        if not remote_buf:
            raise OSError(f"VirtualAllocEx failed: {ctypes.get_last_error()}")
        print(f"  [+] VirtualAllocEx: remote buf @ 0x{remote_buf:08x}, size={len(dll_str)}")

        # ── 3. WriteProcessMemory ──
        written = ctypes.c_size_t(0)
        ok = kernel32.WriteProcessMemory(
            pi.hProcess, remote_buf, dll_str, len(dll_str),
            ctypes.byref(written),
        )
        if not ok:
            raise OSError(f"WriteProcessMemory failed: {ctypes.get_last_error()}")
        print(f"  [+] WriteProcessMemory: {written.value} bytes")

        # ── 4. Resolve LoadLibraryA in the target ──
        load_lib_addr = resolve_target_loadlibrary(pi.dwProcessId)
        print(f"  [+] LoadLibraryA in target: 0x{load_lib_addr:08x}"
              f" ({'cross-bitness via SysWOW64+Toolhelp32' if IS_64BIT else 'same-bitness'})")

        # ── 5. CreateRemoteThread ──
        h_thread = kernel32.CreateRemoteThread(
            pi.hProcess, None, 0, load_lib_addr, remote_buf, 0, None,
        )
        if not h_thread:
            raise OSError(f"CreateRemoteThread failed: {ctypes.get_last_error()}")
        print(f"  [+] CreateRemoteThread: handle=0x{h_thread:x}")

        # ── 6. Wait for LoadLibrary to complete in the target ──
        wait_result = kernel32.WaitForSingleObject(h_thread, INFINITE)
        print(f"  [+] LoadLibrary returned (wait_result={wait_result})")
        kernel32.CloseHandle(h_thread)

        # ── 7. Resume main thread ──
        prev_suspend = kernel32.ResumeThread(pi.hThread)
        if prev_suspend == 0xFFFFFFFF:
            raise OSError(f"ResumeThread failed: {ctypes.get_last_error()}")
        print(f"  [+] ResumeThread: prev_suspend_count={prev_suspend}")

        return pi.dwProcessId

    finally:
        kernel32.CloseHandle(pi.hThread)
        kernel32.CloseHandle(pi.hProcess)


def main() -> None:
    # Parse: [--dll <path>] [exe_path] [exe_args...]
    args = sys.argv[1:]
    default_exe = Path(r"C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3\cossacks.exe")
    dll_path = Path(__file__).parent.resolve() / "hello.dll"

    if args and args[0] == "--dll":
        dll_path = Path(args[1]).resolve()
        args = args[2:]
    exe_path = Path(args[0]) if args else default_exe
    extra_args = args[1:]

    print(f"Python:     {'64-bit' if IS_64BIT else '32-bit'}")
    print(f"Target exe: {exe_path}")
    if extra_args:
        print(f"Args:       {' '.join(extra_args)}")
    print(f"DLL:        {dll_path}")
    print()

    pid = inject(exe_path, dll_path, extra_args)
    print()
    print(f"Target launched with DLL injected. PID={pid}.")
    print(f"Check C:\\Temp\\cossacks_inject.log for DLL_PROCESS_ATTACH entry.")


if __name__ == "__main__":
    main()
