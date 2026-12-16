#!/usr/bin/env python3
"""Automated Live Mod Hot-Reload Verifier & Perf Report Inspector for Cossacks 3 (Win64).

Zero-dependency Python 3 standard library tool (ctypes + Win32 API) providing two
verification workflows against the installed Steam Win64 `cossacks.exe` (or
`--sandbox` for `.local/sandbox_win64/cossacks64.exe`):

1. `--verify-reload`:
   - Refuses cleanly if `cossacks.exe` / `cossacks64.exe` is already running
     unless `--kill-existing` is passed.
   - Launches the target executable from its directory without mutating `mods/mods.ini`.
   - Waits for `TMainForm` (`class == 'Window'` and non-empty title) and stabilizes (~12s).
   - Enumerates top-level and child windows (`TMainForm` + `TOSWSceneViewer` child if windowed).
   - Posts `WM_OC3_RELOAD_MODS` (`0x8065`) to `TMainForm`.
   - Polls the window title every 250ms, recording stage transitions (`[1/7]`..`[7/7]`)
     and total reload duration until title returns to `'Cossacks 3'` / Cyrillic title.
   - Waits 2s post-reload, verifies `TMainForm` and child OpenGL viewer (if windowed)
     are still valid, visible, non-zero size, and responsive (`SendMessageTimeoutW`).
   - Captures a post-reload PNG screenshot to `.local/verify_post_reload.png` using
     GDI `PrintWindow` / `BitBlt` and verifies it is not solid black
     (`mean_luma > 5.0` and `non_black_ratio > 5.0%`).
   - Verifies `cossacks64_script_vm.log` does not exist.
   - Cleanly terminates the test process and prints a PASS/FAIL summary table.

2. `--read-perf`:
   - Reads `logs/oc3_perf_report.json` (or `logs/oc3_perf_report.txt`) from the target
     directory or explicit `--path`, validates its schema, and prints a compact summary
     of FPS/frame timings, primary bottleneck verdict, render stages, render counts,
     and the top 15 slowest DWS script states.

Exit codes:
  0 = All requested checks passed
  1 = One or more checks failed
"""

from __future__ import annotations

import argparse
import ctypes
import ctypes.wintypes as wintypes
import json
import os
import re
import struct
import subprocess
import sys
import time
import zlib
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_STEAM_DIR = Path(r"C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3")
DEFAULT_SANDBOX_DIR = ROOT / ".local" / "sandbox_win64"
DEFAULT_SCREENSHOT_PATH = ROOT / ".local" / "verify_post_reload.png"

WM_NULL = 0x0000
WM_CLOSE = 0x0010
WM_OC3_RELOAD_MODS = 0x8065  # WM_APP (0x8000) + 101

SMTO_NORMAL = 0x0000
SMTO_ABORTIFHUNG = 0x0002

TH32CS_SNAPPROCESS = 0x00000002
PROCESS_TERMINATE = 0x0001
PROCESS_SYNCHRONIZE = 0x00100000
INVALID_HANDLE_VALUE = ctypes.c_void_p(-1).value
WAIT_OBJECT_0 = 0x00000000

SEM_FAILCRITICALERRORS = 0x0001
SEM_NOGPFAULTERRORBOX = 0x0002
SEM_NOOPENFILEERRORBOX = 0x8000
CREATE_NEW_PROCESS_GROUP = 0x00000200

PW_CLIENTONLY = 0x00000001
PW_RENDERFULLCONTENT = 0x00000002
SRCCOPY = 0x00CC0020
CAPTUREBLT = 0x40000000
BI_RGB = 0
DIB_RGB_COLORS = 0

PFD_SUPPORT_OPENGL = 0x00000020

RESTING_TITLES = (
    "Cossacks 3",
    "\u041a\u0430\u0437\u0430\u043a\u0438 3",
)

STAGE_REGEX = re.compile(r"\[(\d+)\s*/\s*(\d+)\]")

# Pointer-sized Win32 integer types (safe on both x86 and x64)
LRESULT = ctypes.c_ssize_t
WPARAM = ctypes.c_size_t
LPARAM = ctypes.c_ssize_t
DWORD_PTR = ctypes.c_size_t
ULONG_PTR = ctypes.c_size_t


# ---------------------------------------------------------------------------
# Console Output Safety
# ---------------------------------------------------------------------------

def _configure_stdout() -> None:
    """Ensure stdout never crashes on non-ASCII window titles under narrow codepages."""
    for stream in (sys.stdout, sys.stderr):
        reconf = getattr(stream, "reconfigure", None)
        if callable(reconf):
            try:
                reconf(errors="replace")
            except Exception:
                pass


def _safe_text(text: str) -> str:
    """Return a clean single-line string safe for terminal printing."""
    cleaned = text.replace("\r", " ").replace("\n", " ").strip()
    return cleaned


# ---------------------------------------------------------------------------
# Win32 Structures & API Setup
# ---------------------------------------------------------------------------

class RECT(ctypes.Structure):
    _fields_ = [
        ("left", wintypes.LONG),
        ("top", wintypes.LONG),
        ("right", wintypes.LONG),
        ("bottom", wintypes.LONG),
    ]


class POINT(ctypes.Structure):
    _fields_ = [
        ("x", wintypes.LONG),
        ("y", wintypes.LONG),
    ]


class BITMAPINFOHEADER(ctypes.Structure):
    _fields_ = [
        ("biSize", wintypes.DWORD),
        ("biWidth", wintypes.LONG),
        ("biHeight", wintypes.LONG),
        ("biPlanes", wintypes.WORD),
        ("biBitCount", wintypes.WORD),
        ("biCompression", wintypes.DWORD),
        ("biSizeImage", wintypes.DWORD),
        ("biXPelsPerMeter", wintypes.LONG),
        ("biYPelsPerMeter", wintypes.LONG),
        ("biClrUsed", wintypes.DWORD),
        ("biClrImportant", wintypes.DWORD),
    ]


class RGBQUAD(ctypes.Structure):
    _fields_ = [
        ("rgbBlue", wintypes.BYTE),
        ("rgbGreen", wintypes.BYTE),
        ("rgbRed", wintypes.BYTE),
        ("rgbReserved", wintypes.BYTE),
    ]


class BITMAPINFO(ctypes.Structure):
    _fields_ = [
        ("bmiHeader", BITMAPINFOHEADER),
        ("bmiColors", RGBQUAD * 1),
    ]


class PROCESSENTRY32W(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD),
        ("cntUsage", wintypes.DWORD),
        ("th32ProcessID", wintypes.DWORD),
        ("th32DefaultHeapID", ULONG_PTR),
        ("th32ModuleID", wintypes.DWORD),
        ("cntThreads", wintypes.DWORD),
        ("th32ParentProcessID", wintypes.DWORD),
        ("pcPriClassBase", wintypes.LONG),
        ("dwFlags", wintypes.DWORD),
        ("szExeFile", wintypes.WCHAR * 260),
    ]


class PIXELFORMATDESCRIPTOR(ctypes.Structure):
    _fields_ = [
        ("nSize", wintypes.WORD),
        ("nVersion", wintypes.WORD),
        ("dwFlags", wintypes.DWORD),
        ("iPixelType", wintypes.BYTE),
        ("cColorBits", wintypes.BYTE),
        ("cRedBits", wintypes.BYTE),
        ("cRedShift", wintypes.BYTE),
        ("cGreenBits", wintypes.BYTE),
        ("cGreenShift", wintypes.BYTE),
        ("cBlueBits", wintypes.BYTE),
        ("cBlueShift", wintypes.BYTE),
        ("cAlphaBits", wintypes.BYTE),
        ("cAlphaShift", wintypes.BYTE),
        ("cAccumBits", wintypes.BYTE),
        ("cAccumRedBits", wintypes.BYTE),
        ("cAccumGreenBits", wintypes.BYTE),
        ("cAccumBlueBits", wintypes.BYTE),
        ("cAccumAlphaBits", wintypes.BYTE),
        ("cDepthBits", wintypes.BYTE),
        ("cStencilBits", wintypes.BYTE),
        ("cAuxBuffers", wintypes.BYTE),
        ("iLayerType", wintypes.BYTE),
        ("bReserved", wintypes.BYTE),
        ("dwLayerMask", wintypes.DWORD),
        ("dwVisibleMask", wintypes.DWORD),
        ("dwDamageMask", wintypes.DWORD),
    ]


WNDENUMPROC = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, LPARAM)


class _Win32API:
    """Lazy-initialized Win32 ctypes bindings with strict 64-bit argtypes/restype."""

    def __init__(self) -> None:
        if os.name != "nt":
            raise RuntimeError("Win32 live verification is only supported on Windows.")
        self.user32 = ctypes.windll.user32
        self.gdi32 = ctypes.windll.gdi32
        self.kernel32 = ctypes.windll.kernel32
        self._bind()
        self._enable_dpi_awareness()

    def _bind(self) -> None:
        u = self.user32
        g = self.gdi32
        k = self.kernel32

        # kernel32
        k.CreateToolhelp32Snapshot.argtypes = [wintypes.DWORD, wintypes.DWORD]
        k.CreateToolhelp32Snapshot.restype = wintypes.HANDLE
        k.Process32FirstW.argtypes = [wintypes.HANDLE, ctypes.POINTER(PROCESSENTRY32W)]
        k.Process32FirstW.restype = wintypes.BOOL
        k.Process32NextW.argtypes = [wintypes.HANDLE, ctypes.POINTER(PROCESSENTRY32W)]
        k.Process32NextW.restype = wintypes.BOOL
        k.OpenProcess.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
        k.OpenProcess.restype = wintypes.HANDLE
        k.TerminateProcess.argtypes = [wintypes.HANDLE, wintypes.UINT]
        k.TerminateProcess.restype = wintypes.BOOL
        k.WaitForSingleObject.argtypes = [wintypes.HANDLE, wintypes.DWORD]
        k.WaitForSingleObject.restype = wintypes.DWORD
        k.CloseHandle.argtypes = [wintypes.HANDLE]
        k.CloseHandle.restype = wintypes.BOOL
        k.SetErrorMode.argtypes = [wintypes.UINT]
        k.SetErrorMode.restype = wintypes.UINT

        # user32
        u.EnumWindows.argtypes = [WNDENUMPROC, LPARAM]
        u.EnumWindows.restype = wintypes.BOOL
        u.EnumChildWindows.argtypes = [wintypes.HWND, WNDENUMPROC, LPARAM]
        u.EnumChildWindows.restype = wintypes.BOOL
        u.GetWindowThreadProcessId.argtypes = [wintypes.HWND, ctypes.POINTER(wintypes.DWORD)]
        u.GetWindowThreadProcessId.restype = wintypes.DWORD
        u.GetClassNameW.argtypes = [wintypes.HWND, wintypes.LPWSTR, ctypes.c_int]
        u.GetClassNameW.restype = ctypes.c_int
        u.GetWindowTextLengthW.argtypes = [wintypes.HWND]
        u.GetWindowTextLengthW.restype = ctypes.c_int
        u.GetWindowTextW.argtypes = [wintypes.HWND, wintypes.LPWSTR, ctypes.c_int]
        u.GetWindowTextW.restype = ctypes.c_int
        u.IsWindow.argtypes = [wintypes.HWND]
        u.IsWindow.restype = wintypes.BOOL
        u.IsWindowVisible.argtypes = [wintypes.HWND]
        u.IsWindowVisible.restype = wintypes.BOOL
        u.IsIconic.argtypes = [wintypes.HWND]
        u.IsIconic.restype = wintypes.BOOL
        u.GetWindowRect.argtypes = [wintypes.HWND, ctypes.POINTER(RECT)]
        u.GetWindowRect.restype = wintypes.BOOL
        u.GetClientRect.argtypes = [wintypes.HWND, ctypes.POINTER(RECT)]
        u.GetClientRect.restype = wintypes.BOOL
        u.ClientToScreen.argtypes = [wintypes.HWND, ctypes.POINTER(POINT)]
        u.ClientToScreen.restype = wintypes.BOOL
        u.PostMessageW.argtypes = [wintypes.HWND, wintypes.UINT, WPARAM, LPARAM]
        u.PostMessageW.restype = wintypes.BOOL
        u.SendMessageTimeoutW.argtypes = [
            wintypes.HWND,
            wintypes.UINT,
            WPARAM,
            LPARAM,
            wintypes.UINT,
            wintypes.UINT,
            ctypes.POINTER(DWORD_PTR),
        ]
        u.SendMessageTimeoutW.restype = LRESULT
        u.GetWindowDC.argtypes = [wintypes.HWND]
        u.GetWindowDC.restype = wintypes.HDC
        u.GetDC.argtypes = [wintypes.HWND]
        u.GetDC.restype = wintypes.HDC
        u.ReleaseDC.argtypes = [wintypes.HWND, wintypes.HDC]
        u.ReleaseDC.restype = ctypes.c_int
        u.PrintWindow.argtypes = [wintypes.HWND, wintypes.HDC, wintypes.UINT]
        u.PrintWindow.restype = wintypes.BOOL

        # gdi32
        g.CreateCompatibleDC.argtypes = [wintypes.HDC]
        g.CreateCompatibleDC.restype = wintypes.HDC
        g.DeleteDC.argtypes = [wintypes.HDC]
        g.DeleteDC.restype = wintypes.BOOL
        g.CreateCompatibleBitmap.argtypes = [wintypes.HDC, ctypes.c_int, ctypes.c_int]
        g.CreateCompatibleBitmap.restype = wintypes.HBITMAP
        g.SelectObject.argtypes = [wintypes.HDC, wintypes.HGDIOBJ]
        g.SelectObject.restype = wintypes.HGDIOBJ
        g.DeleteObject.argtypes = [wintypes.HGDIOBJ]
        g.DeleteObject.restype = wintypes.BOOL
        g.BitBlt.argtypes = [
            wintypes.HDC,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            ctypes.c_int,
            wintypes.HDC,
            ctypes.c_int,
            ctypes.c_int,
            wintypes.DWORD,
        ]
        g.BitBlt.restype = wintypes.BOOL
        g.GetDIBits.argtypes = [
            wintypes.HDC,
            wintypes.HBITMAP,
            wintypes.UINT,
            wintypes.UINT,
            ctypes.c_void_p,
            ctypes.POINTER(BITMAPINFO),
            wintypes.UINT,
        ]
        g.GetDIBits.restype = ctypes.c_int
        g.GdiFlush.argtypes = []
        g.GdiFlush.restype = wintypes.BOOL
        g.GetPixelFormat.argtypes = [wintypes.HDC]
        g.GetPixelFormat.restype = ctypes.c_int
        g.DescribePixelFormat.argtypes = [
            wintypes.HDC,
            ctypes.c_int,
            wintypes.UINT,
            ctypes.POINTER(PIXELFORMATDESCRIPTOR),
        ]
        g.DescribePixelFormat.restype = ctypes.c_int

    def _enable_dpi_awareness(self) -> None:
        try:
            fn = self.user32.SetProcessDpiAwarenessContext
            fn.argtypes = [ctypes.c_void_p]
            fn.restype = wintypes.BOOL
            # DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2 = -4
            if fn(ctypes.c_void_p(-4)):
                return
        except Exception:
            pass
        try:
            fn2 = self.user32.SetProcessDPIAware
            fn2.argtypes = []
            fn2.restype = wintypes.BOOL
            fn2()
        except Exception:
            pass


# ---------------------------------------------------------------------------
# Process & Window Helpers
# ---------------------------------------------------------------------------

@dataclass
class WindowInfo:
    hwnd: int
    class_name: str
    title: str
    visible: bool
    minimized: bool
    win_width: int
    win_height: int
    client_width: int
    client_height: int
    has_opengl_pfd: bool = False
    is_child: bool = False


def list_processes_by_name(api: _Win32API, target_names: set[str]) -> list[tuple[int, str]]:
    """Return list of (pid, exe_name) matching any lowercase name in target_names."""
    matches: list[tuple[int, str]] = []
    snap = api.kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0)
    if not snap or snap == INVALID_HANDLE_VALUE:
        return matches
    try:
        entry = PROCESSENTRY32W()
        entry.dwSize = ctypes.sizeof(PROCESSENTRY32W)
        ok = bool(api.kernel32.Process32FirstW(snap, ctypes.byref(entry)))
        while ok:
            exe_name = str(entry.szExeFile)
            if exe_name.lower() in target_names:
                matches.append((int(entry.th32ProcessID), exe_name))
            ok = bool(api.kernel32.Process32NextW(snap, ctypes.byref(entry)))
    finally:
        api.kernel32.CloseHandle(snap)
    return matches


def terminate_pid(api: _Win32API, pid: int, timeout_ms: int = 5000) -> bool:
    """Terminate a process by PID and wait for exit."""
    handle = api.kernel32.OpenProcess(PROCESS_TERMINATE | PROCESS_SYNCHRONIZE, False, pid)
    if not handle:
        return False
    try:
        api.kernel32.TerminateProcess(handle, 1)
        res = api.kernel32.WaitForSingleObject(handle, timeout_ms)
        return res == WAIT_OBJECT_0
    finally:
        api.kernel32.CloseHandle(handle)


def get_window_class(api: _Win32API, hwnd: int) -> str:
    buf = ctypes.create_unicode_buffer(256)
    length = api.user32.GetClassNameW(wintypes.HWND(hwnd), buf, 256)
    return buf.value[:length] if length > 0 else ""


def get_window_title(api: _Win32API, hwnd: int) -> str:
    length = int(api.user32.GetWindowTextLengthW(wintypes.HWND(hwnd)))
    if length <= 0:
        return ""
    buf = ctypes.create_unicode_buffer(length + 2)
    copied = int(api.user32.GetWindowTextW(wintypes.HWND(hwnd), buf, length + 2))
    return buf.value[:copied] if copied > 0 else ""


def _hwnd_has_opengl_pfd(api: _Win32API, hwnd: int) -> bool:
    hdc = api.user32.GetDC(wintypes.HWND(hwnd))
    if not hdc:
        return False
    try:
        pf = int(api.gdi32.GetPixelFormat(hdc))
        if pf <= 0:
            return False
        pfd = PIXELFORMATDESCRIPTOR()
        pfd.nSize = ctypes.sizeof(PIXELFORMATDESCRIPTOR)
        if api.gdi32.DescribePixelFormat(hdc, pf, ctypes.sizeof(PIXELFORMATDESCRIPTOR), ctypes.byref(pfd)) <= 0:
            return False
        return bool(pfd.dwFlags & PFD_SUPPORT_OPENGL)
    finally:
        api.user32.ReleaseDC(wintypes.HWND(hwnd), hdc)


def inspect_window(api: _Win32API, hwnd: int, is_child: bool = False) -> WindowInfo:
    wrect = RECT()
    crect = RECT()
    api.user32.GetWindowRect(wintypes.HWND(hwnd), ctypes.byref(wrect))
    api.user32.GetClientRect(wintypes.HWND(hwnd), ctypes.byref(crect))
    return WindowInfo(
        hwnd=int(hwnd),
        class_name=get_window_class(api, hwnd),
        title=get_window_title(api, hwnd),
        visible=bool(api.user32.IsWindowVisible(wintypes.HWND(hwnd))),
        minimized=bool(api.user32.IsIconic(wintypes.HWND(hwnd))),
        win_width=max(0, int(wrect.right - wrect.left)),
        win_height=max(0, int(wrect.bottom - wrect.top)),
        client_width=max(0, int(crect.right - crect.left)),
        client_height=max(0, int(crect.bottom - crect.top)),
        has_opengl_pfd=_hwnd_has_opengl_pfd(api, hwnd),
        is_child=is_child,
    )


def enumerate_pid_windows(api: _Win32API, pid: int) -> list[WindowInfo]:
    """Enumerate all top-level windows belonging to `pid`."""
    hwnds: list[int] = []

    @WNDENUMPROC
    def _cb(hwnd: int, _lparam: int) -> bool:
        proc_id = wintypes.DWORD(0)
        api.user32.GetWindowThreadProcessId(wintypes.HWND(hwnd), ctypes.byref(proc_id))
        if int(proc_id.value) == pid:
            hwnds.append(int(hwnd))
        return True

    api.user32.EnumWindows(_cb, 0)
    return [inspect_window(api, h, is_child=False) for h in hwnds]


def enumerate_child_windows(api: _Win32API, parent_hwnd: int) -> list[WindowInfo]:
    """Enumerate all child windows inside `parent_hwnd`."""
    hwnds: list[int] = []

    @WNDENUMPROC
    def _cb(hwnd: int, _lparam: int) -> bool:
        hwnds.append(int(hwnd))
        return True

    api.user32.EnumChildWindows(wintypes.HWND(parent_hwnd), _cb, 0)
    return [inspect_window(api, h, is_child=True) for h in hwnds]


def find_main_form(windows: list[WindowInfo]) -> WindowInfo | None:
    """Locate TMainForm: class == 'Window' (or 'TMainForm') and non-empty title."""
    candidates = [
        w
        for w in windows
        if w.class_name in ("Window", "TMainForm") and bool(w.title.strip())
    ]
    if not candidates:
        return None

    def _rank(w: WindowInfo) -> tuple[int, int, int, int]:
        exact_class = 1 if w.class_name == "Window" else 0
        visible = 1 if w.visible and not w.minimized else 0
        known_title = 1 if any(t.lower() in w.title.lower() for t in RESTING_TITLES) else 0
        area = w.client_width * w.client_height
        return (visible, known_title, exact_class, area)

    return max(candidates, key=_rank)


def find_viewer_child(children: list[WindowInfo]) -> WindowInfo | None:
    """Locate the primary TOSWSceneViewer OpenGL child window (if windowed)."""
    if not children:
        return None
    non_zero = [c for c in children if c.client_width > 0 and c.client_height > 0]
    pool = non_zero if non_zero else children

    def _rank(c: WindowInfo) -> tuple[int, int, int, int]:
        has_gl = 1 if c.has_opengl_pfd else 0
        visible = 1 if c.visible else 0
        is_lcl_win = 1 if c.class_name in ("Window", "TOSWSceneViewer") else 0
        area = c.client_width * c.client_height
        return (has_gl, visible, is_lcl_win, area)

    return max(pool, key=_rank)


def ping_window_responsive(api: _Win32API, hwnd: int, timeout_ms: int = 1000) -> tuple[bool, float]:
    """Send WM_NULL via SendMessageTimeoutW to verify UI thread message-loop responsiveness."""
    result = DWORD_PTR(0)
    t0 = time.perf_counter()
    ret = api.user32.SendMessageTimeoutW(
        wintypes.HWND(hwnd),
        WM_NULL,
        0,
        0,
        SMTO_ABORTIFHUNG | SMTO_NORMAL,
        timeout_ms,
        ctypes.byref(result),
    )
    elapsed_ms = (time.perf_counter() - t0) * 1000.0
    return (bool(ret != 0), elapsed_ms)


def is_resting_title(title: str, initial_title: str) -> bool:
    """Return True if the window title represents the resting Cossacks 3 main title."""
    stripped = title.strip()
    if not stripped:
        return False
    low = stripped.lower()
    if "reloading" in low or "reload failed" in low:
        return False
    if STAGE_REGEX.search(stripped):
        return False
    for known in RESTING_TITLES:
        if stripped == known or low == known.lower():
            return True
    if initial_title and stripped == initial_title.strip():
        return True
    return False


# ---------------------------------------------------------------------------
# Pure-Stdlib Screenshot Capture (GDI PrintWindow / BitBlt + PNG Encoder)
# ---------------------------------------------------------------------------

def _png_chunk(chunk_type: bytes, data: bytes) -> bytes:
    crc = zlib.crc32(chunk_type)
    crc = zlib.crc32(data, crc) & 0xFFFFFFFF
    return struct.pack(">I", len(data)) + chunk_type + data + struct.pack(">I", crc)


def encode_png_rgb(width: int, height: int, rgb: bytes | bytearray) -> bytes:
    """Pure-stdlib 24-bit RGB PNG encoder (zero external dependencies)."""
    stride = width * 3
    mv = memoryview(rgb)
    raw_rows = bytearray((stride + 1) * height)
    dst = 0
    for y in range(height):
        raw_rows[dst] = 0  # Filter type 0 (None)
        raw_rows[dst + 1 : dst + 1 + stride] = mv[y * stride : (y + 1) * stride]
        dst += stride + 1
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    idat = zlib.compress(bytes(raw_rows), level=6)
    return (
        b"\x89PNG\r\n\x1a\n"
        + _png_chunk(b"IHDR", ihdr)
        + _png_chunk(b"IDAT", idat)
        + _png_chunk(b"IEND", b"")
    )


def analyze_bgra_pixels(width: int, height: int, bgra: bytes) -> tuple[bytearray, dict[str, Any]]:
    """Convert 32-bit BGRA buffer to 24-bit RGB and compute luma & non-black pixel ratio."""
    total_pixels = width * height
    rgb = bytearray(total_pixels * 3)
    rgb[0::3] = bgra[2::4]  # R
    rgb[1::3] = bgra[1::4]  # G
    rgb[2::3] = bgra[0::4]  # B

    step = max(1, total_pixels // 65536)
    sampled = 0
    non_black = 0
    sum_luma = 0.0
    max_luma = 0.0
    unique_colors: set[tuple[int, int, int]] = set()
    unique_cap = 4096

    mv = memoryview(rgb)
    for px in range(0, total_pixels, step):
        off = px * 3
        r = mv[off]
        g = mv[off + 1]
        b = mv[off + 2]
        sampled += 1
        if r or g or b:
            non_black += 1
        luma = 0.299 * r + 0.587 * g + 0.114 * b
        sum_luma += luma
        if luma > max_luma:
            max_luma = luma
        if len(unique_colors) < unique_cap:
            unique_colors.add((r, g, b))

    if sampled <= 0:
        mean_luma = 0.0
        non_black_ratio = 0.0
    else:
        mean_luma = sum_luma / sampled
        non_black_ratio = non_black / sampled

    stats = {
        "width": width,
        "height": height,
        "sampled_pixels": sampled,
        "mean_luma": round(mean_luma, 2),
        "max_luma": round(max_luma, 2),
        "non_black_ratio": round(non_black_ratio, 4),
        "non_black_pct": round(non_black_ratio * 100.0, 2),
        "unique_colors": len(unique_colors),
    }
    return rgb, stats


def _capture_hwnd_method(
    api: _Win32API, hwnd: int, method: str
) -> tuple[bool, str, bytearray | None, dict[str, Any]]:
    """Capture a window using the specified GDI strategy."""
    rect = RECT()
    if not api.user32.GetWindowRect(wintypes.HWND(hwnd), ctypes.byref(rect)):
        return False, "GetWindowRect failed", None, {}
    width = int(rect.right - rect.left)
    height = int(rect.bottom - rect.top)
    if width <= 0 or height <= 0:
        return False, f"Invalid window dimensions {width}x{height}", None, {}

    src_hwnd = 0 if method == "desktop_bitblt" else hwnd
    hdc_src = (
        api.user32.GetDC(wintypes.HWND(0))
        if method == "desktop_bitblt"
        else api.user32.GetWindowDC(wintypes.HWND(hwnd))
    )
    if not hdc_src:
        return False, f"Failed to acquire DC for {method}", None, {}

    hdc_mem = None
    hbmp = None
    old_obj = None
    selected = False
    try:
        hdc_mem = api.gdi32.CreateCompatibleDC(hdc_src)
        if not hdc_mem:
            return False, "CreateCompatibleDC failed", None, {}
        hbmp = api.gdi32.CreateCompatibleBitmap(hdc_src, width, height)
        if not hbmp:
            return False, "CreateCompatibleBitmap failed", None, {}
        old_obj = api.gdi32.SelectObject(hdc_mem, hbmp)
        if not old_obj:
            return False, "SelectObject failed", None, {}
        selected = True

        if method == "print_window_full":
            ok = bool(api.user32.PrintWindow(wintypes.HWND(hwnd), hdc_mem, PW_RENDERFULLCONTENT))
            detail = "PrintWindow(PW_RENDERFULLCONTENT)"
            if not ok:
                ok = bool(api.user32.PrintWindow(wintypes.HWND(hwnd), hdc_mem, 0))
                detail = "PrintWindow(0)"
        elif method == "bitblt_window":
            ok = bool(
                api.gdi32.BitBlt(hdc_mem, 0, 0, width, height, hdc_src, 0, 0, SRCCOPY | CAPTUREBLT)
            )
            detail = "BitBlt(WindowDC, SRCCOPY|CAPTUREBLT)"
            if not ok:
                ok = bool(api.gdi32.BitBlt(hdc_mem, 0, 0, width, height, hdc_src, 0, 0, SRCCOPY))
                detail = "BitBlt(WindowDC, SRCCOPY)"
        elif method == "desktop_bitblt":
            ok = bool(
                api.gdi32.BitBlt(
                    hdc_mem,
                    0,
                    0,
                    width,
                    height,
                    hdc_src,
                    int(rect.left),
                    int(rect.top),
                    SRCCOPY | CAPTUREBLT,
                )
            )
            detail = "BitBlt(DesktopDC)"
        else:
            return False, f"Unknown capture method {method}", None, {}

        api.gdi32.GdiFlush()
        api.gdi32.SelectObject(hdc_mem, old_obj)
        selected = False

        if not ok:
            return False, f"{detail} returned FALSE", None, {}

        bmi = BITMAPINFO()
        bmi.bmiHeader.biSize = ctypes.sizeof(BITMAPINFOHEADER)
        bmi.bmiHeader.biWidth = width
        bmi.bmiHeader.biHeight = -height  # top-down DIB
        bmi.bmiHeader.biPlanes = 1
        bmi.bmiHeader.biBitCount = 32
        bmi.bmiHeader.biCompression = BI_RGB

        buf = (ctypes.c_ubyte * (width * height * 4))()
        lines = int(
            api.gdi32.GetDIBits(hdc_mem, hbmp, 0, height, buf, ctypes.byref(bmi), DIB_RGB_COLORS)
        )
        if lines <= 0:
            return False, f"GetDIBits returned {lines}", None, {}

        rgb, stats = analyze_bgra_pixels(width, height, bytes(buf))
        stats["method"] = detail
        return True, detail, rgb, stats
    finally:
        if selected and hdc_mem and old_obj:
            api.gdi32.SelectObject(hdc_mem, old_obj)
        if hbmp:
            api.gdi32.DeleteObject(hbmp)
        if hdc_mem:
            api.gdi32.DeleteDC(hdc_mem)
        api.user32.ReleaseDC(wintypes.HWND(src_hwnd), hdc_src)


def capture_window_png(
    api: _Win32API,
    main_hwnd: int,
    child_hwnd: int | None,
    output_path: Path,
) -> dict[str, Any]:
    """Capture the post-reload game window to PNG and return luma/content metrics.

    Tries PrintWindow(PW_RENDERFULLCONTENT), WindowDC BitBlt, and DesktopDC BitBlt
    on the main window (and child viewer if needed), choosing the capture with the
    richest non-black pixel content.
    """
    candidates: list[tuple[tuple[int, float, int], str, bytearray, dict[str, Any]]] = []
    targets: list[tuple[str, int]] = [("main", main_hwnd)]
    if child_hwnd and child_hwnd != main_hwnd:
        targets.append(("viewer_child", child_hwnd))

    errors: list[str] = []
    for target_label, hwnd in targets:
        for method in ("print_window_full", "bitblt_window", "desktop_bitblt"):
            ok, detail, rgb, stats = _capture_hwnd_method(api, hwnd, method)
            if ok and rgb is not None:
                is_non_black = (
                    1 if (stats["mean_luma"] > 5.0 and stats["non_black_ratio"] > 0.05) else 0
                )
                score = (is_non_black, float(stats["mean_luma"]), int(stats["unique_colors"]))
                label = f"{target_label}:{detail}"
                candidates.append((score, label, rgb, stats))
            else:
                errors.append(f"{target_label}:{method} -> {detail}")
        # If the main window already produced a valid non-black capture, no need to keep trying.
        if any(c[0][0] == 1 for c in candidates):
            break

    if not candidates:
        return {
            "captured": False,
            "error": "; ".join(errors) if errors else "No capture candidates succeeded",
            "output_path": str(output_path.resolve()),
        }

    candidates.sort(key=lambda item: item[0], reverse=True)
    _, best_label, best_rgb, best_stats = candidates[0]

    out_abs = output_path.resolve()
    out_abs.parent.mkdir(parents=True, exist_ok=True)
    png_bytes = encode_png_rgb(best_stats["width"], best_stats["height"], best_rgb)
    out_abs.write_bytes(png_bytes)

    return {
        "captured": True,
        "output_path": str(out_abs),
        "bytes_written": len(png_bytes),
        "selected_capture": best_label,
        "stats": best_stats,
    }


# ---------------------------------------------------------------------------
# Mode 1: Live End-to-End Mod Hot-Reload Verification
# ---------------------------------------------------------------------------

@dataclass
class CheckResult:
    name: str
    passed: bool
    detail: str
    elapsed_sec: float | None = None


@dataclass
class StageTransition:
    elapsed_sec: float
    stage_label: str
    title: str


def _resolve_target_exe(args: argparse.Namespace) -> tuple[Path, Path]:
    """Return (target_dir, exe_path) for Steam or --sandbox mode."""
    if args.sandbox:
        target_dir = Path(args.game_dir).resolve() if args.game_dir else DEFAULT_SANDBOX_DIR.resolve()
        exe_path = target_dir / "cossacks64.exe"
        if not exe_path.is_file():
            alt = target_dir / "cossacks.exe"
            if alt.is_file():
                exe_path = alt
        return target_dir, exe_path
    target_dir = Path(args.game_dir).resolve() if args.game_dir else DEFAULT_STEAM_DIR.resolve()
    exe_path = target_dir / "cossacks.exe"
    return target_dir, exe_path


def _clean_terminate_process(
    api: _Win32API, proc: subprocess.Popen[bytes] | None, main_hwnd: int | None
) -> tuple[bool, str]:
    """Gracefully close via WM_CLOSE first, then force-terminate if needed."""
    if proc is None:
        return True, "No process started"
    if proc.poll() is not None:
        return True, f"Already exited (code {proc.returncode})"

    if main_hwnd and api.user32.IsWindow(wintypes.HWND(main_hwnd)):
        api.user32.PostMessageW(wintypes.HWND(main_hwnd), WM_CLOSE, 0, 0)
        deadline = time.monotonic() + 4.0
        while time.monotonic() < deadline:
            if proc.poll() is not None:
                return True, f"Exited cleanly via WM_CLOSE (code {proc.returncode})"
            time.sleep(0.1)

    try:
        proc.terminate()
    except OSError:
        pass
    try:
        proc.wait(timeout=3.0)
        return True, f"Terminated cleanly (code {proc.returncode})"
    except subprocess.TimeoutExpired:
        terminate_pid(api, proc.pid, timeout_ms=3000)
        try:
            proc.wait(timeout=2.0)
        except subprocess.TimeoutExpired:
            return False, f"Failed to terminate PID {proc.pid}"
        return True, f"Force-terminated PID {proc.pid}"


def run_verify_reload(args: argparse.Namespace) -> int:
    """Execute live end-to-end mod hot-reload and post-reload UI verification."""
    api = _Win32API()
    target_dir, exe_path = _resolve_target_exe(args)
    screenshot_path = Path(args.screenshot).resolve() if args.screenshot else DEFAULT_SCREENSHOT_PATH.resolve()
    script_vm_log = target_dir / "cossacks64_script_vm.log"

    checks: list[CheckResult] = []
    stage_transitions: list[StageTransition] = []

    print("=" * 78)
    print("COSSACKS 3 WIN64 LIVE MOD HOT-RELOAD VERIFICATION")
    print("=" * 78)
    print(f"Target Dir     : {target_dir}")
    print(f"Executable     : {exe_path}")
    print(f"Screenshot Out : {screenshot_path}")
    print(f"Policy         : Read-only on mods/mods.ini (zero config mutations)")
    print("-" * 78)

    if not exe_path.is_file():
        checks.append(CheckResult("Executable Exists", False, f"Not found: {exe_path}"))
        _print_reload_summary(checks, stage_transitions, None, None)
        return 1

    # 1. Check for existing running Cossacks instances
    watch_names = {"cossacks.exe", "cossacks64.exe", exe_path.name.lower()}
    existing = list_processes_by_name(api, watch_names)
    if existing:
        pid_desc = ", ".join(f"{name} (PID {pid})" for pid, name in existing)
        if not args.kill_existing:
            checks.append(
                CheckResult(
                    "No Existing Instance",
                    False,
                    f"Already running: {pid_desc}. Re-run with --kill-existing to terminate first.",
                )
            )
            _print_reload_summary(checks, stage_transitions, None, None)
            return 1
        print(f"[INFO] --kill-existing passed; terminating: {pid_desc}")
        all_killed = True
        for pid, _name in existing:
            if not terminate_pid(api, pid, timeout_ms=5000):
                all_killed = False
        time.sleep(0.5)
        remaining = list_processes_by_name(api, watch_names)
        if not all_killed or remaining:
            checks.append(
                CheckResult(
                    "Kill Existing Instance",
                    False,
                    f"Could not terminate existing instances: {remaining}",
                )
            )
            _print_reload_summary(checks, stage_transitions, None, None)
            return 1
        checks.append(CheckResult("Kill Existing Instance", True, f"Terminated: {pid_desc}"))
    else:
        checks.append(CheckResult("No Existing Instance", True, "No running Cossacks process found"))

    preexisting_vm_log = script_vm_log.exists()
    if preexisting_vm_log:
        print(f"[WARN] Pre-existing script VM log detected before launch: {script_vm_log}")

    # Suppress Windows crash popups for the launched test child process
    old_err_mode = api.kernel32.SetErrorMode(
        SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX | SEM_NOOPENFILEERRORBOX
    )

    proc: subprocess.Popen[bytes] | None = None
    main_hwnd: int | None = None
    boot_elapsed: float | None = None
    reload_elapsed: float | None = None

    try:
        t_launch = time.monotonic()
        print(f"[STEP] Launching {exe_path.name} ...")
        proc = subprocess.Popen(
            [str(exe_path)],
            cwd=str(target_dir),
            creationflags=CREATE_NEW_PROCESS_GROUP,
        )
        checks.append(CheckResult("Launch Process", True, f"PID {proc.pid} started"))

        # 2. Wait for TMainForm to appear
        print(f"[STEP] Waiting up to {args.boot_timeout:.1f}s for TMainForm (class='Window') ...")
        main_win: WindowInfo | None = None
        boot_deadline = t_launch + args.boot_timeout
        while time.monotonic() < boot_deadline:
            if proc.poll() is not None:
                checks.append(
                    CheckResult(
                        "TMainForm Appeared",
                        False,
                        f"Process exited early during boot (code {proc.returncode})",
                        time.monotonic() - t_launch,
                    )
                )
                _print_reload_summary(checks, stage_transitions, None, None)
                return 1
            wins = enumerate_pid_windows(api, proc.pid)
            cand = find_main_form(wins)
            if cand is not None and cand.visible and cand.client_width > 0 and cand.client_height > 0:
                main_win = cand
                main_hwnd = cand.hwnd
                boot_elapsed = time.monotonic() - t_launch
                break
            time.sleep(0.25)

        if main_win is None or main_hwnd is None:
            checks.append(
                CheckResult(
                    "TMainForm Appeared",
                    False,
                    f"Timed out after {args.boot_timeout:.1f}s waiting for visible TMainForm",
                    time.monotonic() - t_launch,
                )
            )
            _print_reload_summary(checks, stage_transitions, None, None)
            return 1

        print(
            f"[INFO] TMainForm detected in {boot_elapsed:.2f}s: HWND=0x{main_hwnd:X} "
            f"class='{main_win.class_name}' title='{_safe_text(main_win.title)}' "
            f"client={main_win.client_width}x{main_win.client_height}"
        )
        checks.append(
            CheckResult(
                "TMainForm Appeared",
                True,
                f"HWND=0x{main_hwnd:X} '{_safe_text(main_win.title)}' "
                f"({main_win.client_width}x{main_win.client_height})",
                boot_elapsed,
            )
        )

        # 3. Stabilize (~12s default)
        print(f"[STEP] Stabilizing for {args.stabilize_sec:.1f}s ...")
        stab_start = time.monotonic()
        stab_deadline = stab_start + args.stabilize_sec
        while time.monotonic() < stab_deadline:
            if proc.poll() is not None:
                checks.append(
                    CheckResult(
                        "Boot Stabilization",
                        False,
                        f"Process exited during stabilization (code {proc.returncode})",
                        time.monotonic() - stab_start,
                    )
                )
                _print_reload_summary(checks, stage_transitions, boot_elapsed, None)
                return 1
            time.sleep(0.25)
        checks.append(
            CheckResult(
                "Boot Stabilization",
                True,
                f"Process remained alive for {args.stabilize_sec:.1f}s",
                time.monotonic() - stab_start,
            )
        )

        # 4. Pre-reload window enumeration (top-level + child viewer)
        pre_top = enumerate_pid_windows(api, proc.pid)
        pre_main = find_main_form(pre_top)
        if pre_main is None:
            checks.append(
                CheckResult(
                    "Pre-Reload Windows",
                    False,
                    "TMainForm no longer found after stabilization",
                )
            )
            _print_reload_summary(checks, stage_transitions, boot_elapsed, None)
            return 1
        main_hwnd = pre_main.hwnd
        pre_children = enumerate_child_windows(api, main_hwnd)
        pre_viewer = find_viewer_child(pre_children)
        was_windowed = pre_viewer is not None
        initial_title = pre_main.title

        pre_ok = pre_main.visible and pre_main.client_width > 0 and pre_main.client_height > 0
        if pre_viewer is not None:
            pre_ok = pre_ok and pre_viewer.visible and pre_viewer.client_width > 0 and pre_viewer.client_height > 0
            viewer_desc = (
                f"viewer child HWND=0x{pre_viewer.hwnd:X} "
                f"({pre_viewer.client_width}x{pre_viewer.client_height}, "
                f"visible={pre_viewer.visible}, GL={pre_viewer.has_opengl_pfd})"
            )
        else:
            viewer_desc = f"fullscreen/single-HWND (GL={pre_main.has_opengl_pfd})"

        print(
            f"[INFO] Pre-reload: TMainForm HWND=0x{pre_main.hwnd:X} "
            f"({pre_main.client_width}x{pre_main.client_height}, visible={pre_main.visible}); "
            f"{viewer_desc}; total_top={len(pre_top)} total_children={len(pre_children)}"
        )
        checks.append(
            CheckResult(
                "Pre-Reload Windows",
                pre_ok,
                f"Main {pre_main.client_width}x{pre_main.client_height} vis={pre_main.visible}; {viewer_desc}",
            )
        )
        if not pre_ok:
            _print_reload_summary(checks, stage_transitions, boot_elapsed, None)
            return 1

        # 5. Post WM_OC3_RELOAD_MODS (0x8065) to TMainForm
        print(f"[STEP] Posting WM_OC3_RELOAD_MODS (0x{WM_OC3_RELOAD_MODS:04X}) to HWND=0x{main_hwnd:X} ...")
        t_reload_start = time.monotonic()
        posted = bool(api.user32.PostMessageW(wintypes.HWND(main_hwnd), WM_OC3_RELOAD_MODS, 0, 0))
        if not posted:
            err = ctypes.get_last_error()
            checks.append(
                CheckResult(
                    "Post WM_OC3_RELOAD_MODS",
                    False,
                    f"PostMessageW failed (last_error={err})",
                )
            )
            _print_reload_summary(checks, stage_transitions, boot_elapsed, None)
            return 1
        checks.append(
            CheckResult(
                "Post WM_OC3_RELOAD_MODS",
                True,
                f"Posted 0x{WM_OC3_RELOAD_MODS:04X} to HWND=0x{main_hwnd:X}",
            )
        )

        # 6. Poll window title every 250ms and record [1/7]..[7/7] transitions
        poll_sec = max(0.05, args.poll_ms / 1000.0)
        reload_deadline = t_reload_start + args.reload_timeout
        last_title = initial_title
        saw_reload_stage = False
        reload_failed_msg: str | None = None
        reload_completed = False

        print(
            f"[STEP] Polling title every {int(poll_sec * 1000)}ms "
            f"(timeout {args.reload_timeout:.1f}s) ..."
        )

        while time.monotonic() < reload_deadline:
            if proc.poll() is not None:
                reload_failed_msg = f"Process exited during reload (code {proc.returncode})"
                break

            if not api.user32.IsWindow(wintypes.HWND(main_hwnd)):
                # Re-resolve in case form handle was recreated
                cur_main = find_main_form(enumerate_pid_windows(api, proc.pid))
                if cur_main is not None:
                    main_hwnd = cur_main.hwnd
                else:
                    time.sleep(poll_sec)
                    continue

            cur_title = get_window_title(api, main_hwnd)
            now_elapsed = time.monotonic() - t_reload_start

            if cur_title != last_title:
                m = STAGE_REGEX.search(cur_title)
                stage_lbl = f"[{m.group(1)}/{m.group(2)}]" if m else "TITLE"
                stage_transitions.append(
                    StageTransition(
                        elapsed_sec=now_elapsed,
                        stage_label=stage_lbl,
                        title=_safe_text(cur_title),
                    )
                )
                print(f"  [+{now_elapsed:5.2f}s] {stage_lbl:<7} {_safe_text(cur_title)}")
                last_title = cur_title

            low_title = cur_title.lower()
            if "reload failed" in low_title:
                reload_failed_msg = f"Window reported failure: '{_safe_text(cur_title)}'"
                break

            if "reloading" in low_title or STAGE_REGEX.search(cur_title):
                saw_reload_stage = True
            elif saw_reload_stage and is_resting_title(cur_title, initial_title):
                reload_elapsed = now_elapsed
                reload_completed = True
                break

            time.sleep(poll_sec)

        if reload_failed_msg is not None:
            checks.append(
                CheckResult(
                    "Mod Hot-Reload",
                    False,
                    reload_failed_msg,
                    time.monotonic() - t_reload_start,
                )
            )
            _print_reload_summary(checks, stage_transitions, boot_elapsed, reload_elapsed)
            return 1

        if not reload_completed:
            reason = (
                f"Timed out after {args.reload_timeout:.1f}s; last title='{_safe_text(last_title)}'"
                if saw_reload_stage
                else f"No reload stage transition observed within {args.reload_timeout:.1f}s "
                f"(LiveModCanReloadNow may have rejected WM_OC3_RELOAD_MODS)"
            )
            checks.append(
                CheckResult(
                    "Mod Hot-Reload",
                    False,
                    reason,
                    time.monotonic() - t_reload_start,
                )
            )
            _print_reload_summary(checks, stage_transitions, boot_elapsed, reload_elapsed)
            return 1

        checks.append(
            CheckResult(
                "Mod Hot-Reload",
                True,
                f"Completed in {reload_elapsed:.2f}s ({len(stage_transitions)} title transitions); "
                f"restored title='{_safe_text(last_title)}'",
                reload_elapsed,
            )
        )

        # 7. Post-reload wait (2s) + UI & input responsiveness check
        print(f"[STEP] Waiting {args.post_wait_sec:.1f}s post-reload before UI & screenshot checks ...")
        post_wait_deadline = time.monotonic() + args.post_wait_sec
        while time.monotonic() < post_wait_deadline:
            if proc.poll() is not None:
                checks.append(
                    CheckResult(
                        "Post-Reload Stability",
                        False,
                        f"Process crashed within {args.post_wait_sec:.1f}s after reload (code {proc.returncode})",
                    )
                )
                _print_reload_summary(checks, stage_transitions, boot_elapsed, reload_elapsed)
                return 1
            time.sleep(0.2)

        post_top = enumerate_pid_windows(api, proc.pid)
        post_main = find_main_form(post_top)
        if post_main is None:
            checks.append(
                CheckResult(
                    "Post-Reload UI & Input",
                    False,
                    "TMainForm missing after reload",
                )
            )
            _print_reload_summary(checks, stage_transitions, boot_elapsed, reload_elapsed)
            return 1

        main_hwnd = post_main.hwnd
        main_valid = bool(api.user32.IsWindow(wintypes.HWND(main_hwnd)))
        main_ping_ok, main_ping_ms = ping_window_responsive(api, main_hwnd, timeout_ms=1000)

        post_children = enumerate_child_windows(api, main_hwnd)
        post_viewer = find_viewer_child(post_children)

        ui_errors: list[str] = []
        if not main_valid:
            ui_errors.append("TMainForm IsWindow=False")
        if not post_main.visible:
            ui_errors.append("TMainForm IsWindowVisible=False")
        if post_main.client_width <= 0 or post_main.client_height <= 0:
            ui_errors.append(
                f"TMainForm client rect invalid ({post_main.client_width}x{post_main.client_height})"
            )
        if not main_ping_ok:
            ui_errors.append(f"TMainForm SendMessageTimeoutW(WM_NULL, 1000ms) timed out ({main_ping_ms:.1f}ms)")

        viewer_status = "fullscreen (no child viewer)"
        if post_viewer is not None:
            v_valid = bool(api.user32.IsWindow(wintypes.HWND(post_viewer.hwnd)))
            v_ping_ok, v_ping_ms = ping_window_responsive(api, post_viewer.hwnd, timeout_ms=1000)
            if not v_valid:
                ui_errors.append("Viewer child IsWindow=False")
            if not post_viewer.visible:
                ui_errors.append("Viewer child IsWindowVisible=False")
            if post_viewer.client_width <= 0 or post_viewer.client_height <= 0:
                ui_errors.append(
                    f"Viewer child client rect invalid ({post_viewer.client_width}x{post_viewer.client_height})"
                )
            if not v_ping_ok:
                ui_errors.append(f"Viewer child SendMessageTimeoutW(WM_NULL, 1000ms) timed out ({v_ping_ms:.1f}ms)")
            viewer_status = (
                f"child HWND=0x{post_viewer.hwnd:X} {post_viewer.client_width}x{post_viewer.client_height} "
                f"vis={post_viewer.visible} ping={v_ping_ms:.1f}ms"
            )
        elif was_windowed:
            ui_errors.append("Windowed child OpenGL viewer disappeared after reload")

        ui_passed = len(ui_errors) == 0
        ui_detail = (
            f"Main HWND=0x{main_hwnd:X} {post_main.client_width}x{post_main.client_height} "
            f"vis={post_main.visible} ping={main_ping_ms:.1f}ms; {viewer_status}"
            if ui_passed
            else "; ".join(ui_errors)
        )
        checks.append(CheckResult("Post-Reload UI & Input", ui_passed, ui_detail))

        # 8. Capture post-reload screenshot & check non-black pixels
        print(f"[STEP] Capturing post-reload screenshot to {screenshot_path} ...")
        t_cap = time.monotonic()
        cap = capture_window_png(
            api,
            main_hwnd,
            post_viewer.hwnd if post_viewer is not None else None,
            screenshot_path,
        )
        cap_elapsed = time.monotonic() - t_cap
        if not cap.get("captured"):
            checks.append(
                CheckResult(
                    "Post-Reload Screenshot",
                    False,
                    f"Capture failed: {cap.get('error', 'unknown error')}",
                    cap_elapsed,
                )
            )
        else:
            st = cap["stats"]
            mean_luma = float(st["mean_luma"])
            non_black_pct = float(st["non_black_pct"])
            luma_ok = mean_luma > 5.0 and non_black_pct > 5.0
            checks.append(
                CheckResult(
                    "Post-Reload Screenshot",
                    luma_ok,
                    f"{st['width']}x{st['height']} via {cap['selected_capture']} | "
                    f"mean_luma={mean_luma:.2f} (>5.0), non_black={non_black_pct:.2f}% (>5.0%), "
                    f"unique_colors={st['unique_colors']} -> {cap['output_path']}",
                    cap_elapsed,
                )
            )

        # 9. Verify cossacks64_script_vm.log does NOT exist
        vm_log_exists = script_vm_log.exists()
        if vm_log_exists:
            size = script_vm_log.stat().st_size
            prefix = "Pre-existing file still present" if preexisting_vm_log else "Script VM errors logged"
            checks.append(
                CheckResult(
                    "Zero Script VM Errors",
                    False,
                    f"{prefix}: {script_vm_log} ({size} bytes)",
                )
            )
        else:
            checks.append(
                CheckResult(
                    "Zero Script VM Errors",
                    True,
                    f"{script_vm_log.name} absent (0 script VM errors)",
                )
            )
    finally:
        api.kernel32.SetErrorMode(old_err_mode)
        if proc is not None:
            print("[STEP] Terminating test process cleanly ...")
            t_term = time.monotonic()
            term_ok, term_msg = _clean_terminate_process(api, proc, main_hwnd)
            checks.append(CheckResult("Clean Termination", term_ok, term_msg, time.monotonic() - t_term))

    _print_reload_summary(checks, stage_transitions, boot_elapsed, reload_elapsed)
    return 0 if all(c.passed for c in checks) else 1


def _print_reload_summary(
    checks: list[CheckResult],
    transitions: list[StageTransition],
    boot_elapsed: float | None,
    reload_elapsed: float | None,
) -> None:
    print("\n" + "=" * 78)
    print("MOD HOT-RELOAD VERIFICATION SUMMARY")
    print("=" * 78)
    if transitions:
        print("Stage Transitions:")
        for tr in transitions:
            print(f"  +{tr.elapsed_sec:6.2f}s  {tr.stage_label:<7}  {tr.title}")
        print("-" * 78)

    print(f"{'Check':<26} {'Status':<8} {'Time':<9} Details")
    print("-" * 78)
    for chk in checks:
        status = "PASS" if chk.passed else "FAIL"
        t_str = f"{chk.elapsed_sec:6.2f}s" if chk.elapsed_sec is not None else "   -   "
        print(f"{chk.name:<26} {status:<8} {t_str:<9} {chk.detail}")

    print("-" * 78)
    timing_bits: list[str] = []
    if boot_elapsed is not None:
        timing_bits.append(f"Boot-to-MainForm: {boot_elapsed:.2f}s")
    if reload_elapsed is not None:
        timing_bits.append(f"Hot-Reload: {reload_elapsed:.2f}s")
    if timing_bits:
        print("Timings: " + " | ".join(timing_bits))

    passed_count = sum(1 for c in checks if c.passed)
    total_count = len(checks)
    overall = "PASS" if (total_count > 0 and passed_count == total_count) else "FAIL"
    print(f"OVERALL VERDICT: {overall} ({passed_count}/{total_count} checks passed)")
    print("=" * 78)


# ---------------------------------------------------------------------------
# Mode 2: Performance Report Inspector (--read-perf)
# ---------------------------------------------------------------------------

CANONICAL_STAGES: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("Cull", ("cull", "cullms", "quadcull", "frustumcull")),
    ("Shdw", ("shdw", "shdwms", "shadow", "shadowms", "shadows", "shadowsms")),
    ("Main", ("main", "mainms", "mainpass", "scene", "scenems", "render", "renderms")),
    ("Terr", ("terr", "terms", "terrms", "terrain", "terrainms")),
    ("Post", ("post", "postms", "postprocess", "postprocessms")),
    ("FOW", ("fow", "fowms", "fogofwar", "fogofwarms")),
    ("UI", ("ui", "uims", "gui", "guims")),
    ("Hud", ("hud", "hudms", "overlay", "overlayms")),
    ("Sim", ("sim", "simms", "simulation", "simulationms", "script", "scriptms", "scriptsms")),
    ("Pres", ("pres", "presms", "present", "presentms", "swap", "swapms")),
)

CANONICAL_COUNTERS: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("DrawCalls", ("avgdrawcalls", "drawcalls", "dc", "totaldrawcalls")),
    ("MaxDrawCalls", ("maxdrawcalls",)),
    ("Triangles", ("avgtriangles", "triangles", "tris", "tricount", "totaltriangles")),
    ("MaxTriangles", ("maxtriangles",)),
    ("TexBinds", ("avgtexbinds", "texbinds")),
    ("InstancedBatches", ("avginstancedbatches", "instancedbatches", "batches", "gpubatches", "instancebatches")),
    ("InstancedObjects", ("avginstancedobjects", "instancedobjects")),
    ("SkinnedBatches", ("avgskinnedbatches", "skinnedbatches")),
    ("SkinnedUnits", ("avgskinnedunits", "skinnedunits", "skinnedcount", "unitsskinned", "skinned")),
    ("UniquePoses", ("avguniqueposes", "uniqueposes")),
    ("FallbackCalls", ("avgfallbackcalls", "fallbackcalls")),
)


def _norm_key(key: str) -> str:
    return re.sub(r"[^a-z0-9]", "", key.lower())


def _lookup_key(mapping: dict[str, Any], aliases: tuple[str, ...]) -> tuple[bool, Any]:
    """Case/underscore-insensitive lookup in a dict."""
    norm_map = {_norm_key(k): v for k, v in mapping.items()}
    for alias in aliases:
        na = _norm_key(alias)
        if na in norm_map:
            return True, norm_map[na]
    return False, None


def _as_float(val: Any) -> float | None:
    if isinstance(val, bool) or val is None:
        return None
    if isinstance(val, (int, float)):
        return float(val)
    if isinstance(val, str):
        s = val.strip().rstrip("%")
        try:
            return float(s)
        except ValueError:
            return None
    return None


def _as_int(val: Any) -> int | None:
    f = _as_float(val)
    return int(round(f)) if f is not None else None


def _extract_stage_ms(raw: Any) -> float | None:
    direct = _as_float(raw)
    if direct is not None:
        return direct
    if isinstance(raw, dict):
        for k in ("avg_ms", "avgms", "ms", "mean_ms", "total_ms", "last_ms", "value"):
            found, v = _lookup_key(raw, (k,))
            if found:
                f = _as_float(v)
                if f is not None:
                    return f
    return None


@dataclass
class PerfReportData:
    source_path: Path
    source_format: str
    schema_errors: list[str] = field(default_factory=list)
    schema_warnings: list[str] = field(default_factory=list)
    metadata: dict[str, Any] = field(default_factory=dict)
    fps_avg: float | None = None
    fps_min: float | None = None
    fps_max: float | None = None
    fps_1pct_low: float | None = None
    frame_avg_ms: float | None = None
    frame_min_ms: float | None = None
    frame_max_ms: float | None = None
    frame_p95_ms: float | None = None
    frame_p99_ms: float | None = None
    bottleneck: str | None = None
    bottleneck_summary: str | None = None
    working_set_mb: int | None = None
    peak_working_set_mb: int | None = None
    stages: dict[str, float] = field(default_factory=dict)
    extra_stages: dict[str, float] = field(default_factory=dict)
    counts: dict[str, float] = field(default_factory=dict)
    gpu_instancer: dict[str, float] = field(default_factory=dict)
    scripts_summary: dict[str, Any] = field(default_factory=dict)
    script_states: list[dict[str, Any]] = field(default_factory=list)
    active_mods: list[dict[str, Any]] = field(default_factory=list)


def _derive_bottleneck(rep: PerfReportData) -> str:
    """Compute a concise bottleneck verdict when not explicitly provided in the report."""
    if rep.bottleneck:
        return rep.bottleneck

    combined = dict(rep.stages)
    combined.update(rep.extra_stages)
    if not combined:
        return "Unknown (no stage timing breakdown available)"

    total_stage_ms = sum(max(0.0, v) for v in combined.values())
    denom = rep.frame_avg_ms if (rep.frame_avg_ms and rep.frame_avg_ms > 0.0) else total_stage_ms
    if denom <= 0.0:
        return "Idle / Zero frame time"

    top_name, top_ms = max(combined.items(), key=lambda kv: kv[1])
    top_pct = (top_ms / denom) * 100.0

    render_ms = sum(combined.get(k, 0.0) for k in ("Cull", "Shdw", "Main", "Terr", "Post", "FOW"))
    ui_ms = sum(combined.get(k, 0.0) for k in ("UI", "Hud"))
    sim_ms = combined.get("Sim", 0.0)
    pres_ms = combined.get("Pres", 0.0)

    if pres_ms == top_ms and top_pct >= 35.0:
        category = "GPU Sync / Present-bound"
    elif sim_ms == top_ms and top_pct >= 30.0:
        category = "CPU Simulation / Script-bound"
    elif ui_ms >= render_ms and ui_ms >= sim_ms and ui_ms > 0.0:
        category = "UI / Overlay-bound"
    elif render_ms >= sim_ms:
        category = "Render / GPU-bound"
    else:
        category = "CPU / Mixed-bound"

    return f"{category} (top stage: {top_name} {top_ms:.2f} ms, {top_pct:.1f}% of frame)"


def parse_perf_json(path: Path) -> PerfReportData:
    """Parse and validate `oc3_perf_report.json`."""
    rep = PerfReportData(source_path=path, source_format="json")
    try:
        raw_text = path.read_text(encoding="utf-8-sig")
    except OSError as exc:
        rep.schema_errors.append(f"Failed to read file: {exc}")
        return rep

    try:
        data = json.loads(raw_text)
    except json.JSONDecodeError as exc:
        rep.schema_errors.append(f"Invalid JSON syntax: {exc}")
        return rep

    if not isinstance(data, dict) or not data:
        rep.schema_errors.append("Root JSON value must be a non-empty object")
        return rep

    # Metadata extraction (optional fields, top-level + capture section)
    for meta_key in (
        "timestamp",
        "generated_at",
        "version",
        "schema_version",
        "frames",
        "sample_frames",
        "total_frames",
        "window_frames",
        "duration_sec",
        "uptime_sec",
        "map",
        "scene",
        "build",
    ):
        found, val = _lookup_key(data, (meta_key,))
        if found and not isinstance(val, (dict, list)):
            rep.metadata[meta_key] = val

    found_cap, cap_sec = _lookup_key(data, ("capture",))
    if found_cap and isinstance(cap_sec, dict):
        for cap_key in ("duration_sec", "frames", "jit64_enabled", "qpc_freq_hz"):
            fc, fv = _lookup_key(cap_sec, (cap_key,))
            if fc and not isinstance(fv, (dict, list)):
                rep.metadata.setdefault(cap_key, fv)

    # 1. FPS / Frame timing section
    fps_sources: list[dict[str, Any]] = [data]
    for sec_name in ("fps", "frame", "framestats", "summary", "timing", "frame_stats", "overview"):
        found, sub = _lookup_key(data, (sec_name,))
        if found and isinstance(sub, dict):
            fps_sources.insert(0, sub)

    def _find_num(aliases: tuple[str, ...]) -> float | None:
        for src in fps_sources:
            found, val = _lookup_key(src, aliases)
            if found:
                f = _as_float(val)
                if f is not None:
                    return f
        return None

    def _find_str(aliases: tuple[str, ...]) -> str | None:
        for src in fps_sources:
            found, val = _lookup_key(src, aliases)
            if found and isinstance(val, str) and val.strip():
                return val.strip()
        return None

    rep.fps_avg = _find_num(("avg_fps", "avgfps", "fps_avg", "fps", "mean_fps"))
    rep.fps_min = _find_num(("min_fps", "minfps", "fps_min"))
    rep.fps_max = _find_num(("max_fps", "maxfps", "fps_max"))
    rep.fps_1pct_low = _find_num(("one_percent_low_fps", "fps_1pct_low", "p1_fps", "low1_fps", "low_1pct_fps"))
    rep.frame_avg_ms = _find_num(("avg_frame_ms", "avgframems", "frame_avg_ms", "avg_ms", "frame_ms", "total_ms"))
    rep.frame_min_ms = _find_num(("min_frame_ms", "minframems", "frame_min_ms", "min_ms"))
    rep.frame_max_ms = _find_num(("max_frame_ms", "maxframems", "frame_max_ms", "max_ms"))
    rep.frame_p95_ms = _find_num(("p95_ms", "p95_frame_ms", "frame_p95_ms"))
    rep.frame_p99_ms = _find_num(("p99_ms", "p99_frame_ms", "frame_p99_ms"))
    ws_val = _find_num(("working_set_mb", "workingsetmb"))
    if ws_val is not None:
        rep.working_set_mb = int(round(ws_val))
    peak_ws_val = _find_num(("peak_working_set_mb", "peakworkingsetmb"))
    if peak_ws_val is not None:
        rep.peak_working_set_mb = int(round(peak_ws_val))

    rep.bottleneck = _find_str(
        ("primary_bottleneck", "bottleneck", "bottleneck_verdict", "verdict", "primary_bottleneck_verdict")
    )
    if rep.bottleneck is None:
        found_bn, bn_obj = _lookup_key(data, ("bottleneck",))
        if found_bn and isinstance(bn_obj, dict):
            _, bn_primary = _lookup_key(bn_obj, ("primary", "label", "verdict"))
            _, bn_summary = _lookup_key(bn_obj, ("summary", "note", "diagnosis"))
            if isinstance(bn_primary, str) and bn_primary.strip():
                rep.bottleneck = bn_primary.strip()
            if isinstance(bn_summary, str) and bn_summary.strip():
                rep.bottleneck_summary = bn_summary.strip()

    if rep.fps_avg is None and rep.frame_avg_ms is not None and rep.frame_avg_ms > 0.0:
        rep.fps_avg = 1000.0 / rep.frame_avg_ms
    if rep.frame_avg_ms is None and rep.fps_avg is not None and rep.fps_avg > 0.0:
        rep.frame_avg_ms = 1000.0 / rep.fps_avg

    if rep.fps_avg is None and rep.frame_avg_ms is None:
        rep.schema_errors.append("Missing FPS / frame timing metrics (expected avg_fps or avg_frame_ms)")

    # 2. Render stages section
    stage_container: Any = None
    for sec_name in (
        "stage_timings_ms",
        "render_stages",
        "stages",
        "frame_stages",
        "stage_timings",
        "stage_ms",
        "stages_ms",
        "timings",
    ):
        found, sub = _lookup_key(data, (sec_name,))
        if found and isinstance(sub, (dict, list)):
            stage_container = sub
            break

    stage_raw_map: dict[str, float] = {}
    if isinstance(stage_container, dict):
        for k, v in stage_container.items():
            val = _extract_stage_ms(v)
            if val is not None:
                stage_raw_map[k] = val
    elif isinstance(stage_container, list):
        for item in stage_container:
            if isinstance(item, dict):
                fn, nm = _lookup_key(item, ("name", "stage", "label"))
                val = _extract_stage_ms(item)
                if fn and isinstance(nm, str) and val is not None:
                    stage_raw_map[nm] = val
    else:
        # Try flat top-level stage keys
        for k, v in data.items():
            val = _as_float(v)
            if val is not None:
                nk = _norm_key(k)
                for _canon, aliases in CANONICAL_STAGES:
                    if nk in aliases:
                        stage_raw_map[k] = val
                        break

    matched_raw_keys: set[str] = set()
    for canon_name, aliases in CANONICAL_STAGES:
        for rk, rv in stage_raw_map.items():
            if _norm_key(rk) in aliases:
                rep.stages[canon_name] = rv
                matched_raw_keys.add(rk)
                break

    for rk, rv in stage_raw_map.items():
        if rk not in matched_raw_keys and _norm_key(rk) not in ("total", "totalms", "rendertotal", "frame", "framems"):
            rep.extra_stages[rk] = rv

    if not rep.stages and not rep.extra_stages:
        rep.schema_errors.append("Missing render stage timings (expected Cull/Shdw/Main/Terr/Post/FOW/UI/Hud/Sim/Pres)")
    elif len(rep.stages) < 5:
        missing = [name for name, _ in CANONICAL_STAGES if name not in rep.stages]
        rep.schema_warnings.append(f"Partial render stages (missing: {', '.join(missing)})")

    # 3. Render counts & GPU instancer section
    counts_container: dict[str, Any] | None = None
    for sec_name in ("render_counters", "render_counts", "counts", "counters", "render_stats", "draw_stats", "stats"):
        found, sub = _lookup_key(data, (sec_name,))
        if found and isinstance(sub, dict):
            counts_container = sub
            break

    found_gi, gi_sec = _lookup_key(data, ("gpu_instancer", "gpuinstancer"))
    if found_gi and isinstance(gi_sec, dict):
        for gk, gv in gi_sec.items():
            num = _as_float(gv)
            if num is not None:
                rep.gpu_instancer[gk] = num

    combined_count_source: dict[str, Any] = {}
    if counts_container is not None:
        combined_count_source.update(counts_container)
    if found_gi and isinstance(gi_sec, dict):
        for gk, gv in gi_sec.items():
            if _norm_key(gk) != "samples":
                combined_count_source.setdefault(gk, gv)

    count_source = combined_count_source if combined_count_source else data
    matched_count_keys: set[str] = set()
    for canon_name, aliases in CANONICAL_COUNTERS:
        for ck, cv in count_source.items():
            if _norm_key(ck) in aliases:
                num = _as_float(cv)
                if num is not None:
                    rep.counts[canon_name] = num
                    matched_count_keys.add(ck)
                break

    if combined_count_source:
        for ck, cv in combined_count_source.items():
            if ck not in matched_count_keys:
                num = _as_float(cv)
                if num is not None:
                    rep.counts[ck] = num

    if not rep.counts:
        rep.schema_errors.append("Missing render counts (expected DrawCalls, Triangles, InstancedBatches, SkinnedUnits)")

    # Optional scripts_summary and active_mods sections
    found_ss, ss_sec = _lookup_key(data, ("scripts_summary", "scriptsummary"))
    if found_ss and isinstance(ss_sec, dict):
        rep.scripts_summary = dict(ss_sec)

    found_mods, mods_sec = _lookup_key(data, ("active_mods", "activemods", "mods"))
    if found_mods and isinstance(mods_sec, list):
        rep.active_mods = [m for m in mods_sec if isinstance(m, dict)]

    # 4. DWS Script States section
    script_section: Any = None
    script_section_found = False
    for sec_name in (
        "script_states",
        "dws_states",
        "dws_script_states",
        "scripts",
        "script_timings",
        "top_scripts",
        "script_profile",
        "vm_states",
    ):
        found, sub = _lookup_key(data, (sec_name,))
        if found:
            script_section_found = True
            script_section = sub
            break

    if script_section_found:
        if isinstance(script_section, dict):
            # Could be wrapper dict {"states": [...]} or mapping {"StateName": {...}}
            unwrapped = None
            for list_key in ("states", "entries", "top", "items", "list"):
                f_l, v_l = _lookup_key(script_section, (list_key,))
                if f_l and isinstance(v_l, list):
                    unwrapped = v_l
                    break
            if unwrapped is not None:
                script_section = unwrapped
            else:
                converted: list[dict[str, Any]] = []
                for k, v in script_section.items():
                    if isinstance(v, dict):
                        row = dict(v)
                        row.setdefault("Name", k)
                        converted.append(row)
                script_section = converted

        if not isinstance(script_section, list):
            rep.schema_errors.append("Invalid script_states section (expected list or object)")
        else:
            for idx, entry in enumerate(script_section):
                if not isinstance(entry, dict):
                    rep.schema_warnings.append(f"Skipping non-object script state entry at index {idx}")
                    continue
                fn, name_val = _lookup_key(entry, ("name", "state", "state_name", "script", "func", "function", "symbol"))
                name_str = str(name_val) if fn and name_val is not None else f"<state_{idx}>"

                _, calls_raw = _lookup_key(entry, ("calls", "call_count", "count", "invocations"))
                calls = _as_int(calls_raw) or 0

                _, tot_raw = _lookup_key(entry, ("total_ms", "totalms", "ms", "sum_ms", "inclusive_ms"))
                total_ms = _as_float(tot_raw)
                if total_ms is None:
                    _, tot_us_raw = _lookup_key(entry, ("total_us", "totalus"))
                    tot_us = _as_float(tot_us_raw)
                    total_ms = (tot_us / 1000.0) if tot_us is not None else 0.0

                _, avg_us_raw = _lookup_key(entry, ("avg_us", "avgus", "mean_us", "avg_micros"))
                avg_us = _as_float(avg_us_raw)
                if avg_us is None:
                    _, avg_ms_raw = _lookup_key(entry, ("avg_ms", "avgms", "mean_ms"))
                    avg_ms = _as_float(avg_ms_raw)
                    if avg_ms is not None:
                        avg_us = avg_ms * 1000.0
                    elif calls > 0:
                        avg_us = (total_ms * 1000.0) / calls
                    else:
                        avg_us = 0.0

                _, max_ms_raw = _lookup_key(entry, ("max_ms", "maxms", "peak_ms", "worst_ms"))
                max_ms = _as_float(max_ms_raw)
                if max_ms is None:
                    _, max_us_raw = _lookup_key(entry, ("max_us", "maxus", "peak_us"))
                    max_us = _as_float(max_us_raw)
                    max_ms = (max_us / 1000.0) if max_us is not None else 0.0

                jit_pct: float | None = None
                f_jp, jp_raw = _lookup_key(entry, ("jit_pct", "jitpct", "jit_percent", "jit_calls_pct", "jit"))
                if f_jp:
                    jit_pct = _as_float(jp_raw)
                if jit_pct is None:
                    f_jr, jr_raw = _lookup_key(entry, ("jit_ratio", "jitratio"))
                    if f_jr:
                        jr = _as_float(jr_raw)
                        if jr is not None:
                            jit_pct = jr * 100.0 if jr <= 1.0 else jr
                if jit_pct is None:
                    f_jc, jc_raw = _lookup_key(entry, ("jit_calls", "jitcalls", "jit_hits"))
                    if f_jc and calls > 0:
                        jc = _as_float(jc_raw)
                        if jc is not None:
                            jit_pct = (jc / calls) * 100.0

                rep.script_states.append(
                    {
                        "Name": name_str,
                        "Calls": calls,
                        "TotalMs": total_ms,
                        "AvgUs": avg_us,
                        "MaxMs": max_ms,
                        "JitPct": jit_pct,
                    }
                )
    else:
        rep.schema_warnings.append("No script_states section present in report")

    rep.script_states.sort(key=lambda r: (-float(r["TotalMs"]), -int(r["Calls"]), str(r["Name"])))
    return rep


def parse_perf_txt(path: Path) -> PerfReportData:
    """Fallback parser for human-readable `logs/oc3_perf_report.txt`."""
    rep = PerfReportData(source_path=path, source_format="txt")
    try:
        text = path.read_text(encoding="utf-8-sig", errors="replace")
    except OSError as exc:
        rep.schema_errors.append(f"Failed to read file: {exc}")
        return rep

    if not text.strip():
        rep.schema_errors.append("Perf report text file is empty")
        return rep

    # Extract FPS / frame ms metrics via regex
    m_fps = re.search(r"(?i)\b(?:avg\s*)?fps\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)", text)
    if m_fps:
        rep.fps_avg = float(m_fps.group(1))
    m_avg = re.search(r"(?i)\b(?:avg|mean)\s*frame\s*(?:time|ms)?\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)\s*ms?", text)
    if m_avg:
        rep.frame_avg_ms = float(m_avg.group(1))
    m_min = re.search(r"(?i)\bmin\s*frame\s*(?:time|ms)?\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)\s*ms?", text)
    if m_min:
        rep.frame_min_ms = float(m_min.group(1))
    m_max = re.search(r"(?i)\bmax\s*frame\s*(?:time|ms)?\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)\s*ms?", text)
    if m_max:
        rep.frame_max_ms = float(m_max.group(1))

    # Match inline "avg/min/max" pattern e.g. "Frame ms: avg=8.2 min=5.1 max=19.4"
    for label, attr in (("avg", "frame_avg_ms"), ("min", "frame_min_ms"), ("max", "frame_max_ms")):
        if getattr(rep, attr) is None:
            m = re.search(rf"(?i)\b{label}\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)\s*ms", text)
            if m:
                setattr(rep, attr, float(m.group(1)))

    if rep.fps_avg is None and rep.frame_avg_ms and rep.frame_avg_ms > 0.0:
        rep.fps_avg = 1000.0 / rep.frame_avg_ms
    if rep.frame_avg_ms is None and rep.fps_avg and rep.fps_avg > 0.0:
        rep.frame_avg_ms = 1000.0 / rep.fps_avg

    m_bn = re.search(r"(?im)^\s*(?:primary\s+)?bottleneck(?:\s+verdict)?\s*[:=]\s*(.+)$", text)
    if m_bn:
        rep.bottleneck = m_bn.group(1).strip()

    # Extract stage timings (both "Cull: 0.4 ms" and "Cull 0.4 | Shdw 1.2")
    for canon_name, aliases in CANONICAL_STAGES:
        for alias in (canon_name,) + aliases:
            pat = rf"(?i)\b{re.escape(alias)}\s*[:=]?\s*([0-9]+(?:\.[0-9]+)?)\s*(?:ms)?(?=\s*(?:\||$|,|;|\n))"
            m = re.search(pat, text)
            if m:
                rep.stages[canon_name] = float(m.group(1))
                break

    # Extract render counters
    for canon_name, aliases in CANONICAL_COUNTERS:
        for alias in (canon_name,) + aliases:
            pat = rf"(?i)\b{re.escape(alias)}\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)"
            m = re.search(pat, text)
            if m:
                rep.counts[canon_name] = float(m.group(1))
                break

    # Extract tabular DWS script state rows: Name Calls TotalMs AvgUs MaxMs JIT%
    row_re = re.compile(
        r"^\s*(?:\d+[\.\)]\s+)?([A-Za-z0-9_.:/$<>-]+)\s+"
        r"(\d+)\s+"
        r"([0-9]+(?:\.[0-9]+)?)\s*(?:ms)?\s+"
        r"([0-9]+(?:\.[0-9]+)?)\s*(?:us)?\s+"
        r"([0-9]+(?:\.[0-9]+)?)\s*(?:ms)?\s+"
        r"([0-9]+(?:\.[0-9]+)?)\s*%?\s*$"
    )
    for line in text.splitlines():
        m = row_re.match(line)
        if m:
            name = m.group(1)
            if name.lower() in ("name", "state", "script", "rank"):
                continue
            rep.script_states.append(
                {
                    "Name": name,
                    "Calls": int(m.group(2)),
                    "TotalMs": float(m.group(3)),
                    "AvgUs": float(m.group(4)),
                    "MaxMs": float(m.group(5)),
                    "JitPct": float(m.group(6)),
                }
            )

    rep.script_states.sort(key=lambda r: (-float(r["TotalMs"]), -int(r["Calls"]), str(r["Name"])))

    if rep.fps_avg is None and not rep.stages and not rep.counts and not rep.script_states:
        rep.schema_errors.append("Could not extract any recognized perf metrics from text report")
    return rep


def _resolve_perf_file(args: argparse.Namespace) -> Path | None:
    """Resolve the perf report file from --path, --sandbox, --game-dir, or Steam default."""
    if args.path:
        p = Path(args.path).resolve()
        if p.is_file():
            return p
        if p.is_dir():
            for rel in (
                Path("logs") / "oc3_perf_report.json",
                Path("logs") / "oc3_perf_report.txt",
                Path("oc3_perf_report.json"),
                Path("oc3_perf_report.txt"),
            ):
                cand = p / rel
                if cand.is_file():
                    return cand
        return p  # Return non-existent path so caller prints a clear missing-file error

    base_dir = (
        Path(args.game_dir).resolve()
        if args.game_dir
        else (DEFAULT_SANDBOX_DIR.resolve() if args.sandbox else DEFAULT_STEAM_DIR.resolve())
    )
    for rel in (
        Path("logs") / "oc3_perf_report.json",
        Path("logs") / "oc3_perf_report.txt",
    ):
        cand = base_dir / rel
        if cand.is_file():
            return cand
    return base_dir / "logs" / "oc3_perf_report.json"


def _fmt_opt(val: float | None, fmt: str = ".2f", suffix: str = "") -> str:
    if val is None:
        return "n/a"
    return f"{val:{fmt}}{suffix}"


def _fmt_count(val: float) -> str:
    if abs(val - round(val)) < 1e-6:
        return f"{int(round(val)):,}"
    return f"{val:,.2f}"


def _ascii_bar(pct: float, width: int = 20) -> str:
    clamped = max(0.0, min(100.0, pct))
    filled = int(round((clamped / 100.0) * width))
    return "[" + ("#" * filled) + ("-" * (width - filled)) + "]"


def print_perf_report(rep: PerfReportData) -> None:
    print("=" * 78)
    print("COSSACKS 3 WIN64 PERFORMANCE REPORT INSPECTOR")
    print("=" * 78)
    print(f"Report File : {rep.source_path} ({rep.source_format.upper()})")
    if rep.metadata:
        meta_str = " | ".join(f"{k}={v}" for k, v in rep.metadata.items())
        print(f"Metadata    : {meta_str}")

    schema_status = "PASS" if not rep.schema_errors else "FAIL"
    print(f"Schema      : {schema_status}")
    for err in rep.schema_errors:
        print(f"  [ERROR] {err}")
    for warn in rep.schema_warnings:
        print(f"  [WARN]  {warn}")

    # 1. FPS & Bottleneck
    print("-" * 78)
    print("1. FPS & FRAME TIMING")
    fps_line = f"  Avg FPS : {_fmt_opt(rep.fps_avg, '.1f')}"
    if rep.fps_min is not None or rep.fps_max is not None:
        fps_line += f"  (min {_fmt_opt(rep.fps_min, '.1f')} / max {_fmt_opt(rep.fps_max, '.1f')})"
    if rep.fps_1pct_low is not None:
        fps_line += f"  | 1% Low: {rep.fps_1pct_low:.1f}"
    print(fps_line)

    frame_line = (
        f"  Frame ms: avg {_fmt_opt(rep.frame_avg_ms, '.2f')} | "
        f"min {_fmt_opt(rep.frame_min_ms, '.2f')} | "
        f"max {_fmt_opt(rep.frame_max_ms, '.2f')}"
    )
    if rep.frame_p95_ms is not None or rep.frame_p99_ms is not None:
        frame_line += (
            f" | p95 {_fmt_opt(rep.frame_p95_ms, '.2f')} | "
            f"p99 {_fmt_opt(rep.frame_p99_ms, '.2f')}"
        )
    print(frame_line)
    if rep.working_set_mb is not None or rep.peak_working_set_mb is not None:
        ws_str = f"{rep.working_set_mb} MB avg" if rep.working_set_mb is not None else "n/a"
        pk_str = f"{rep.peak_working_set_mb} MB peak" if rep.peak_working_set_mb is not None else "n/a"
        print(f"  RAM     : {ws_str} | {pk_str}")
    print(f"  Verdict : {_derive_bottleneck(rep)}")
    if rep.bottleneck_summary:
        print(f"  Detail  : {rep.bottleneck_summary}")

    # 2. Render Stages
    print("-" * 78)
    print("2. RENDER STAGES (ms)")
    stage_sum = sum(rep.stages.values()) + sum(rep.extra_stages.values())
    denom = rep.frame_avg_ms if (rep.frame_avg_ms and rep.frame_avg_ms > 0.0) else stage_sum

    if rep.stages or rep.extra_stages:
        compact_parts = [
            f"{name} {rep.stages[name]:.2f}" if name in rep.stages else f"{name} n/a"
            for name, _ in CANONICAL_STAGES
        ]
        print("  Compact : " + " | ".join(compact_parts[:5]))
        print("            " + " | ".join(compact_parts[5:]))
        print("")
        print(f"  {'Stage':<12} {'Time (ms)':>10} {'Share':>8}  Distribution")
        ordered_items: list[tuple[str, float]] = [
            (name, rep.stages[name]) for name, _ in CANONICAL_STAGES if name in rep.stages
        ]
        ordered_items.extend(sorted(rep.extra_stages.items(), key=lambda kv: -kv[1]))
        for name, ms in ordered_items:
            pct = (ms / denom) * 100.0 if denom > 0.0 else 0.0
            print(f"  {name:<12} {ms:10.2f} {pct:7.1f}%  {_ascii_bar(pct, 24)}")
        print(f"  {'Stage Sum':<12} {stage_sum:10.2f}")
    else:
        print("  (no stage timing data)")

    # 3. Render Counts
    print("-" * 78)
    print("3. RENDER COUNTS")
    if rep.counts:
        ordered_counts: list[tuple[str, float]] = []
        seen: set[str] = set()
        for cname, _ in CANONICAL_COUNTERS:
            if cname in rep.counts:
                ordered_counts.append((cname, rep.counts[cname]))
                seen.add(cname)
        for ck, cv in rep.counts.items():
            if ck not in seen:
                ordered_counts.append((ck, cv))
        for i in range(0, len(ordered_counts), 2):
            left_k, left_v = ordered_counts[i]
            row = f"  {left_k:<20}: {_fmt_count(left_v):>12}"
            if i + 1 < len(ordered_counts):
                right_k, right_v = ordered_counts[i + 1]
                row += f"    {right_k:<20}: {_fmt_count(right_v):>12}"
            print(row)
    else:
        print("  (no render count data)")

    # 4. Top 15 Slowest DWS Script States
    print("-" * 78)
    print("4. TOP 15 SLOWEST DWS SCRIPT STATES")
    if rep.scripts_summary:
        ss = rep.scripts_summary
        tot_calls = _as_int(ss.get("total_calls"))
        avg_ms_f = _as_float(ss.get("avg_ms_per_frame"))
        jit_pct = _as_float(ss.get("jit_pct"))
        dist_st = _as_int(ss.get("distinct_states"))
        print(
            f"  Summary : {dist_st if dist_st is not None else 'n/a'} states | "
            f"{tot_calls if tot_calls is not None else 'n/a'} calls | "
            f"{_fmt_opt(avg_ms_f, '.2f', ' ms/frame')} | "
            f"JIT {_fmt_opt(jit_pct, '.1f', '%')}"
        )
    if rep.script_states:
        top15 = rep.script_states[:15]
        print(f"  {'#':>2}  {'Name':<30} {'Calls':>8} {'TotalMs':>9} {'AvgUs':>9} {'MaxMs':>8} {'JIT%':>6}")
        print("  " + "-" * 74)
        for idx, row in enumerate(top15, start=1):
            nm = str(row["Name"])
            if len(nm) > 30:
                nm = nm[:27] + "..."
            jit_str = f"{row['JitPct']:5.1f}%" if row["JitPct"] is not None else "   n/a"
            print(
                f"  {idx:>2}  {nm:<30} {int(row['Calls']):>8d} "
                f"{float(row['TotalMs']):>9.2f} {float(row['AvgUs']):>9.1f} "
                f"{float(row['MaxMs']):>8.2f} {jit_str:>6}"
            )
        if len(rep.script_states) > 15:
            print(f"  ... ({len(rep.script_states) - 15} additional states omitted)")
    else:
        print("  (0 DWS script states recorded)")

    if rep.active_mods:
        print("-" * 78)
        print(f"5. ACTIVE MODS ({len(rep.active_mods)})")
        for mod in rep.active_mods:
            title = _safe_text(str(mod.get("title", "<unknown>")))
            wid = mod.get("workshop_id")
            fcount = mod.get("file_count")
            tag = f"Workshop #{wid}" if mod.get("is_workshop") and wid else "Local"
            fc_str = f" ({fcount} files)" if fcount else ""
            print(f"  - {title} [{tag}]{fc_str}")

    print("=" * 78)


def run_read_perf(args: argparse.Namespace) -> int:
    """Read, validate, and summarize `logs/oc3_perf_report.json` (or `.txt`)."""
    report_path = _resolve_perf_file(args)
    if report_path is None or not report_path.is_file():
        print("=" * 78)
        print("COSSACKS 3 WIN64 PERFORMANCE REPORT INSPECTOR")
        print("=" * 78)
        print(f"[FAIL] Perf report not found: {report_path}")
        print("Hint: Run the game with perf reporting enabled, or pass --path <file_or_dir>.")
        print("=" * 78)
        return 1

    if report_path.suffix.lower() == ".json":
        rep = parse_perf_json(report_path)
    else:
        rep = parse_perf_txt(report_path)

    print_perf_report(rep)
    return 0 if not rep.schema_errors else 1


# ---------------------------------------------------------------------------
# CLI Entry Point
# ---------------------------------------------------------------------------

def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="verify_reload_and_perf.py",
        description=(
            "Automated live Win64 mod hot-reload verifier and performance report inspector "
            "for Cossacks 3 (pure Python 3 standard library)."
        ),
    )

    mode_group = parser.add_argument_group("Verification Modes (specify at least one)")
    mode_group.add_argument(
        "--verify-reload",
        action="store_true",
        help="Run live end-to-end mod hot-reload + post-reload UI responsiveness + screenshot check.",
    )
    mode_group.add_argument(
        "--read-perf",
        action="store_true",
        help="Read and validate logs/oc3_perf_report.json (or .txt) and print a compact summary.",
    )

    target_group = parser.add_argument_group("Target Selection")
    target_group.add_argument(
        "--sandbox",
        action="store_true",
        help=f"Target local sandbox ({DEFAULT_SANDBOX_DIR / 'cossacks64.exe'}) instead of Steam install.",
    )
    target_group.add_argument(
        "--game-dir",
        type=str,
        default=None,
        help=f"Override game installation directory (default Steam: {DEFAULT_STEAM_DIR}).",
    )
    target_group.add_argument(
        "--path",
        type=str,
        default=None,
        help="Explicit path to oc3_perf_report.json/.txt or game directory for --read-perf.",
    )

    reload_group = parser.add_argument_group("Reload Verification Options")
    reload_group.add_argument(
        "--kill-existing",
        action="store_true",
        help="Terminate any existing running cossacks.exe / cossacks64.exe before launching.",
    )
    reload_group.add_argument(
        "--boot-timeout",
        type=float,
        default=30.0,
        help="Max seconds to wait for TMainForm to appear (default: 30.0).",
    )
    reload_group.add_argument(
        "--stabilize-sec",
        type=float,
        default=12.0,
        help="Seconds to let Main Menu stabilize before posting WM_OC3_RELOAD_MODS (default: 12.0).",
    )
    reload_group.add_argument(
        "--reload-timeout",
        type=float,
        default=25.0,
        help="Max seconds to wait for hot-reload stages [1/7]..[7/7] to finish (default: 25.0).",
    )
    reload_group.add_argument(
        "--poll-ms",
        type=int,
        default=250,
        help="Window title polling interval in milliseconds during reload (default: 250).",
    )
    reload_group.add_argument(
        "--post-wait-sec",
        type=float,
        default=2.0,
        help="Seconds to wait after reload finishes before UI/screenshot checks (default: 2.0).",
    )
    reload_group.add_argument(
        "--screenshot",
        type=str,
        default=str(DEFAULT_SCREENSHOT_PATH),
        help=f"Output PNG path for post-reload screenshot (default: {DEFAULT_SCREENSHOT_PATH}).",
    )

    return parser


def main(argv: list[str] | None = None) -> int:
    _configure_stdout()
    parser = build_arg_parser()
    args = parser.parse_args(argv)

    if not args.verify_reload and not args.read_perf:
        parser.print_help()
        return 2

    rc = 0
    if args.verify_reload:
        rc = max(rc, run_verify_reload(args))
    if args.read_perf:
        rc = max(rc, run_read_perf(args))
    return rc


if __name__ == "__main__":
    sys.exit(main())
