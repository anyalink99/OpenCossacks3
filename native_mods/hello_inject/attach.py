"""attach.py — инжектить DLL в УЖЕ запущенный процесс cossacks.exe.

Зачем нужен отдельно от inject.py:
- Cossacks 3 запускается через Steam и держит mutex. Если попытаться
  спавнить второй процесс через CreateProcess(cossacks.exe), он
  стартует, видит mutex, мгновенно умирает — фокус переключается на
  ранее запущенную игру. DLL успевает загрузиться в stub'е, но он
  тут же умирает: реальная игра остаётся нетронутой.
- attach.py обходит это: ищет PID работающего cossacks.exe и
  инжектит туда напрямую через OpenProcess + WriteProcessMemory +
  CreateRemoteThread(LoadLibraryA).

Usage:
    python attach.py [--dll <path>] [--pid <pid>]

Если --pid не указан, ищем cossacks.exe через Toolhelp32 snapshot
и инжектим в первый найденный.

Кросс-битность (64-bit Python ↔ 32-bit target) обрабатывается так же,
как в inject.py: парс PE export'ов SysWOW64\\kernel32.dll + Toolhelp32.
"""
from __future__ import annotations

import ctypes
import ctypes.wintypes as wt
import sys
from pathlib import Path

# Переиспользуем функции из inject.py (он лежит в той же папке)
sys.path.insert(0, str(Path(__file__).parent))
from inject import (
    kernel32, ntdll, IS_64BIT, INVALID_HANDLE,
    MEM_COMMIT_RESERVE, PAGE_READWRITE, INFINITE,
    TH32CS_SNAPMODULE, TH32CS_SNAPMODULE32,
    MODULEENTRY32, resolve_target_loadlibrary,
)

# ── Дополнительный Win32 API для attach ──
PROCESS_ALL_ACCESS = 0x001F0FFF
TH32CS_SNAPPROCESS = 0x00000002


class PROCESSENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize",              wt.DWORD),
        ("cntUsage",            wt.DWORD),
        ("th32ProcessID",       wt.DWORD),
        ("th32DefaultHeapID",   ctypes.c_void_p),
        ("th32ModuleID",        wt.DWORD),
        ("cntThreads",          wt.DWORD),
        ("th32ParentProcessID", wt.DWORD),
        ("pcPriClassBase",      ctypes.c_long),
        ("dwFlags",             wt.DWORD),
        ("szExeFile",           ctypes.c_char * 260),
    ]


kernel32.Process32First.restype  = wt.BOOL
kernel32.Process32First.argtypes = [wt.HANDLE, ctypes.POINTER(PROCESSENTRY32)]
kernel32.Process32Next.restype   = wt.BOOL
kernel32.Process32Next.argtypes  = [wt.HANDLE, ctypes.POINTER(PROCESSENTRY32)]

kernel32.OpenProcess.restype  = wt.HANDLE
kernel32.OpenProcess.argtypes = [wt.DWORD, wt.BOOL, wt.DWORD]


def find_pid_by_name(name_bytes: bytes) -> int | None:
    """Найти PID первого процесса с указанным szExeFile."""
    h = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0)
    if h == INVALID_HANDLE:
        raise OSError(f"CreateToolhelp32Snapshot(PROCESS) failed: {ctypes.get_last_error()}")
    try:
        pe = PROCESSENTRY32()
        pe.dwSize = ctypes.sizeof(pe)
        if not kernel32.Process32First(h, ctypes.byref(pe)):
            return None
        target = name_bytes.lower()
        while True:
            if pe.szExeFile.lower() == target:
                return pe.th32ProcessID
            if not kernel32.Process32Next(h, ctypes.byref(pe)):
                return None
    finally:
        kernel32.CloseHandle(h)


def attach(pid: int, dll_path: Path) -> None:
    if not dll_path.exists():
        raise FileNotFoundError(f"DLL not found: {dll_path}")

    h_proc = kernel32.OpenProcess(PROCESS_ALL_ACCESS, False, pid)
    if not h_proc:
        raise OSError(f"OpenProcess({pid}) failed: {ctypes.get_last_error()}")
    print(f"  [+] OpenProcess: pid={pid} handle=0x{h_proc:x}")

    try:
        # 1. Аллоцируем буфер под путь к DLL
        dll_str = str(dll_path.resolve()).encode("mbcs") + b"\x00"
        remote_buf = kernel32.VirtualAllocEx(
            h_proc, None, len(dll_str),
            MEM_COMMIT_RESERVE, PAGE_READWRITE,
        )
        if not remote_buf:
            raise OSError(f"VirtualAllocEx failed: {ctypes.get_last_error()}")
        print(f"  [+] VirtualAllocEx: 0x{remote_buf:08x} ({len(dll_str)} bytes)")

        # 2. Пишем путь в чужой адрес-спейс
        written = ctypes.c_size_t(0)
        ok = kernel32.WriteProcessMemory(
            h_proc, remote_buf, dll_str, len(dll_str),
            ctypes.byref(written),
        )
        if not ok:
            raise OSError(f"WriteProcessMemory failed: {ctypes.get_last_error()}")
        print(f"  [+] WriteProcessMemory: {written.value} bytes")

        # 3. Резолвим LoadLibraryA в target (cross-bitness через PE-парс)
        load_lib_addr = resolve_target_loadlibrary(pid)
        print(f"  [+] LoadLibraryA in target: 0x{load_lib_addr:08x}")

        # 4. Стартуем remote-thread на LoadLibraryA
        h_thread = kernel32.CreateRemoteThread(
            h_proc, None, 0, load_lib_addr, remote_buf, 0, None,
        )
        if not h_thread:
            raise OSError(f"CreateRemoteThread failed: {ctypes.get_last_error()}")
        print(f"  [+] CreateRemoteThread: handle=0x{h_thread:x}")

        # 5. Ждём, пока LoadLibrary отработает в чужом процессе
        kernel32.WaitForSingleObject(h_thread, INFINITE)
        print(f"  [+] LoadLibrary returned in target process")
        kernel32.CloseHandle(h_thread)

    finally:
        kernel32.CloseHandle(h_proc)


def main() -> None:
    args = sys.argv[1:]
    dll_path = Path(__file__).parent.resolve() / "hello.dll"
    pid: int | None = None

    while args:
        if args[0] == "--dll":
            dll_path = Path(args[1]).resolve()
            args = args[2:]
        elif args[0] == "--pid":
            pid = int(args[1])
            args = args[2:]
        else:
            print(f"Unknown arg: {args[0]}")
            sys.exit(2)

    print(f"Python:     {'64-bit' if IS_64BIT else '32-bit'}")
    print(f"DLL:        {dll_path}")

    if pid is None:
        pid = find_pid_by_name(b"cossacks.exe")
        if pid is None:
            print("ERROR: no cossacks.exe process running. Launch the game first.")
            sys.exit(1)
        print(f"Found PID: {pid} (cossacks.exe)")
    else:
        print(f"Target PID: {pid} (explicit)")

    print()
    attach(pid, dll_path)
    print()
    print(f"DLL injected into pid={pid}. Check C:\\Temp\\cossacks_inject.log.")


if __name__ == "__main__":
    main()
