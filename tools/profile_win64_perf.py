#!/usr/bin/env python3
"""Zero-Overhead Win64 Live CPU Sampling Profiler for Cossacks 3 (`cossacks64.exe`).

Pure Python 3 stdlib + Win32 `ctypes` statistical sampler that measures exact CPU
hotspot percentages by symbol from `.local/build_win64/exe/cossacks64.map` during
boot, main menu, and live matches.

Supported modes:
  1. Read-only live attach (`--pid <PID>`):
     Attaches with `PROCESS_QUERY_INFORMATION | PROCESS_VM_READ` ONLY, samples the
     main thread and worker threads (`RIP` + validated stack backtrace candidates)
     at configurable `--hz` (default 50 Hz) for `--duration` (default 10 s), and
     NEVER terminates or modifies the running game. Every `SuspendThread` is
     strictly paired with `ResumeThread` inside a `finally:` block with minimal
     sub-millisecond pause duration.
  2. Sandbox boot/menu profiling (`--launch-sandbox`):
     Silently launches `.local/sandbox_win64/cossacks64.exe` with Windows
     `SetErrorMode` crash-dialog suppression, samples from t=0 through boot and
     main menu (`--duration 20` default), then cleanly exits via `WM_CLOSE`.
  3. Offline self-test (`--self-test`):
     Validates `.map` parsing (FPC `-Xm` and GNU `ld`), ASLR base relocation,
     PE export lookup, subsystem classification, and report/JSON aggregation
     without launching any executable.

Examples:
  python tools/profile_win64_perf.py --pid 12345 --hz 50 --duration 10
  python tools/profile_win64_perf.py --pid 12345 --hz 50 --duration 15 --json match_prof.json
  python tools/profile_win64_perf.py --launch-sandbox --duration 20 --json boot_prof.json
  python tools/profile_win64_perf.py --self-test
"""

from __future__ import annotations

import argparse
import bisect
import ctypes
import ctypes.wintypes as wintypes
import datetime
import json
import os
import re
import struct
import subprocess
import sys
import time
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_MAP_PATH = ROOT / ".local" / "build_win64" / "exe" / "cossacks64.map"
DEFAULT_EXE_PATH = ROOT / ".local" / "build_win64" / "exe" / "cossacks64.exe"
DEFAULT_SANDBOX_EXE = ROOT / ".local" / "sandbox_win64" / "cossacks64.exe"
DEFAULT_IMAGE_BASE = 0x0000000100000000

# ---------------------------------------------------------------------------
# Win32 Constants & AMD64 Structures
# ---------------------------------------------------------------------------

PROCESS_QUERY_INFORMATION = 0x0400
PROCESS_VM_READ = 0x0010
LIST_MODULES_ALL = 0x03

THREAD_SUSPEND_RESUME = 0x0002
THREAD_GET_CONTEXT = 0x0008
THREAD_QUERY_INFORMATION = 0x0040

TH32CS_SNAPTHREAD = 0x00000004
TH32CS_SNAPPROCESS = 0x00000002
INVALID_HANDLE_VALUE = ctypes.c_void_p(-1).value

CONTEXT_AMD64 = 0x00100000
CONTEXT_CONTROL = CONTEXT_AMD64 | 0x00000001
CONTEXT_INTEGER = CONTEXT_AMD64 | 0x00000002
CONTEXT_PROFILE_FLAGS = CONTEXT_CONTROL | CONTEXT_INTEGER

SEM_FAILCRITICALERRORS = 0x0001
SEM_NOGPFAULTERRORBOX = 0x0002
SEM_NOOPENFILEERRORBOX = 0x8000
CREATE_NEW_PROCESS_GROUP = 0x00000200
WM_CLOSE = 0x0010


class M128A(ctypes.Structure):
    _fields_ = [
        ("Low", ctypes.c_uint64),
        ("High", ctypes.c_int64),
    ]


class CONTEXT64(ctypes.Structure):
    """Exact Windows x86_64 CONTEXT structure (1232 bytes, requires 16-byte alignment)."""

    _fields_ = [
        ("P1Home", ctypes.c_uint64),
        ("P2Home", ctypes.c_uint64),
        ("P3Home", ctypes.c_uint64),
        ("P4Home", ctypes.c_uint64),
        ("P5Home", ctypes.c_uint64),
        ("P6Home", ctypes.c_uint64),
        ("ContextFlags", wintypes.DWORD),
        ("MxCsr", wintypes.DWORD),
        ("SegCs", wintypes.WORD),
        ("SegDs", wintypes.WORD),
        ("SegEs", wintypes.WORD),
        ("SegFs", wintypes.WORD),
        ("SegGs", wintypes.WORD),
        ("SegSs", wintypes.WORD),
        ("EFlags", wintypes.DWORD),
        ("Dr0", ctypes.c_uint64),
        ("Dr1", ctypes.c_uint64),
        ("Dr2", ctypes.c_uint64),
        ("Dr3", ctypes.c_uint64),
        ("Dr6", ctypes.c_uint64),
        ("Dr7", ctypes.c_uint64),
        ("Rax", ctypes.c_uint64),
        ("Rcx", ctypes.c_uint64),
        ("Rdx", ctypes.c_uint64),
        ("Rbx", ctypes.c_uint64),
        ("Rsp", ctypes.c_uint64),
        ("Rbp", ctypes.c_uint64),
        ("Rsi", ctypes.c_uint64),
        ("Rdi", ctypes.c_uint64),
        ("R8", ctypes.c_uint64),
        ("R9", ctypes.c_uint64),
        ("R10", ctypes.c_uint64),
        ("R11", ctypes.c_uint64),
        ("R12", ctypes.c_uint64),
        ("R13", ctypes.c_uint64),
        ("R14", ctypes.c_uint64),
        ("R15", ctypes.c_uint64),
        ("Rip", ctypes.c_uint64),
        # FltSave / XMM_SAVE_AREA32 (512 bytes)
        ("FltSave", ctypes.c_ubyte * 512),
        # VectorRegister[26] (416 bytes)
        ("VectorRegister", M128A * 26),
        ("VectorControl", ctypes.c_uint64),
        ("DebugControl", ctypes.c_uint64),
        ("LastBranchToRip", ctypes.c_uint64),
        ("LastBranchFromRip", ctypes.c_uint64),
        ("LastExceptionToRip", ctypes.c_uint64),
        ("LastExceptionFromRip", ctypes.c_uint64),
    ]


class THREADENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD),
        ("cntUsage", wintypes.DWORD),
        ("th32ThreadID", wintypes.DWORD),
        ("th32OwnerProcessID", wintypes.DWORD),
        ("tpBasePri", wintypes.LONG),
        ("tpDeltaPri", wintypes.LONG),
        ("dwFlags", wintypes.DWORD),
    ]


class PROCESSENTRY32W(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD),
        ("cntUsage", wintypes.DWORD),
        ("th32ProcessID", wintypes.DWORD),
        ("th32DefaultHeapID", ctypes.c_size_t),
        ("th32ModuleID", wintypes.DWORD),
        ("cntThreads", wintypes.DWORD),
        ("th32ParentProcessID", wintypes.DWORD),
        ("pcPriClassBase", wintypes.LONG),
        ("dwFlags", wintypes.DWORD),
        ("szExeFile", wintypes.WCHAR * 260),
    ]


class MODULEINFO(ctypes.Structure):
    _fields_ = [
        ("lpBaseOfDll", ctypes.c_void_p),
        ("SizeOfImage", wintypes.DWORD),
        ("EntryPoint", ctypes.c_void_p),
    ]


class FILETIME(ctypes.Structure):
    _fields_ = [
        ("dwLowDateTime", wintypes.DWORD),
        ("dwHighDateTime", wintypes.DWORD),
    ]


def _alloc_aligned_context64() -> tuple[Any, CONTEXT64]:
    """Allocate a 16-byte-aligned CONTEXT64 buffer (required by GetThreadContext on x64)."""
    raw_buf = ctypes.create_string_buffer(ctypes.sizeof(CONTEXT64) + 32)
    base_addr = ctypes.addressof(raw_buf)
    aligned_addr = (base_addr + 15) & ~15
    ctx = CONTEXT64.from_address(aligned_addr)
    return raw_buf, ctx


class _SilentErrorMode:
    """Suppress Windows crash/missing-DLL popups for spawned sandbox child processes."""

    def __init__(self, enabled: bool = True) -> None:
        self.enabled = enabled
        self._prev_mode: int | None = None

    def __enter__(self) -> "_SilentErrorMode":
        if not self.enabled or os.name != "nt":
            return self
        kernel32 = ctypes.windll.kernel32
        kernel32.SetErrorMode.argtypes = [wintypes.UINT]
        kernel32.SetErrorMode.restype = wintypes.UINT
        flags = SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX | SEM_NOOPENFILEERRORBOX
        self._prev_mode = int(kernel32.SetErrorMode(flags))
        return self

    def __exit__(self, exc_type: Any, exc: Any, tb: Any) -> None:
        if self._prev_mode is not None and os.name == "nt":
            ctypes.windll.kernel32.SetErrorMode(self._prev_mode)


# ---------------------------------------------------------------------------
# Subsystem Classification
# ---------------------------------------------------------------------------

SUBSYSTEM_ORDER: tuple[str, ...] = (
    "Script VM / FFI",
    "OpenGL / Driver",
    "Renderer / Terrain / LOD",
    "Audio / OpenAL",
    "Serializer / VFS",
    "Simulation / Pathfinding",
    "LCL / Win32 Message Loop",
    "SEH / Unwind / ntdll",
    "FPC RTL / Other",
)

_SCRIPT_UNITS = {
    "dsbase", "dscommon", "dscompiler", "dsdebugger", "dsdep", "dsmanager",
    "dspastokenizer", "dsprogram", "dstypearray", "dstypeclass", "dstypestring",
    "dsunit", "xdmscript", "xscriptbytecodevm", "xscripthandletable",
    "xscriptwin64ffi", "xstatemachine", "xstatemachinelibrary",
    "xquerymachine", "xtrigger",
}

_OPENGL_UNITS = {
    "oswopengl", "oswxopengl", "oswcontext", "oswwin32context", "oswstate",
    "oswgpuexport", "direct3d9", "xdisplaymodern",
}

_OPENGL_DLL_PATTERNS = (
    "opengl32.dll", "glu32.dll", "nvoglv64.dll", "nvoglv32.dll", "nvapi64.dll",
    "nvcuda.dll", "nvwgf2umx.dll", "atio6axx.dll", "atig6pxx.dll", "atig6txx.dll",
    "amdxc64.dll", "atidxx64.dll", "ig7icd64.dll", "ig8icd64.dll", "ig9icd64.dll",
    "ig10icd64.dll", "ig11icd64.dll", "ig12icd64.dll", "igxelpicd64.dll",
    "igxeicd64.dll", "igc64.dll", "opengl32sw.dll", "mesa", "llvmpipe",
    "dxgi.dll", "d3d9.dll", "d3d11.dll", "d3d12.dll", "gdi32.dll",
    "gdi32full.dll", "win32u.dll",
)

_RENDERER_UNITS = {
    "xrenderer", "xrenderpool", "xterrain", "xterrainborders", "xterraindata",
    "xterraindatalite", "xtile", "xtileseason", "xtilesmooth", "xheightfield",
    "xwater", "xwaterfield", "xwatershader", "xlodactor", "xlodactorlibrary",
    "xlodproxyactor", "xbaseactor", "xshaderlod", "xshadowmap", "xlightshader",
    "xlightpatterns", "xlightsourcemanager", "xphdr", "xphdrfiltershader",
    "xphdrgaussshader", "xphdrtonemapshader", "xskydome", "xclouds", "xstars",
    "xhorizonrender", "xfowrender", "xcliff", "xdecal", "xdecalset",
    "xparticlefx", "xtracerfx", "xobjecteffect", "xanimation", "xhighlight",
    "xcamera", "xcameramodern", "xcameratrack", "xviewfrustum", "xviewer",
    "xworldviewer", "xminimap", "xgui", "xguibackground", "xguicombobox",
    "xguilayer", "xguipagecontrol", "xguiscroll", "xfont", "xwidefont",
    "xcursor", "xprogressbar", "xprogressbarcollection", "xselectionbrush",
    "xstretchbrush", "xarrowbrush", "xmateriallibrarycontainer",
    "xmateriallibraryinterface", "xmeshobjectslibrary", "xvideoplayer",
    "xenvironment", "oswscene", "oswtexture", "oswtexturecombiners",
    "oswtextureimageeditors", "oswvectorfileobjects", "oswmesh", "oswmeshutils",
    "oswobjects", "oswanimatedsprite", "oswparticlefx", "oswfirefx",
    "oswfountainfx", "oswthorfx", "oswspritefx", "oswtrail", "oswimposter",
    "oswinstancepool", "oswlensflare", "oswatmosphere", "oswbitmapfont",
    "oswgui", "oswhudobjects", "oswviewer", "oswwin32viewer",
    "oswfullscreenviewer", "oswscreen", "oswgraphics", "oswgraphicsformats",
    "oswproctextures", "oswsilhouette", "oswbasemeshsilhouette",
    "oswperlinnoise", "oswperlinpfx", "oswspacetext", "oswvectorlists",
    "oswgeometry", "oswgeometrybb", "oswoctree", "oswcadencer", "dds", "tga",
    "file3ds", "filelwo", "filemd2", "fileosm", "oswfile3ds", "oswfilelwo",
    "oswfilemd2", "oswfileosm", "oswfileoss", "oswfileobj", "const3ds",
    "utils3ds", "xcolortable", "xeditorbrushes", "xpicked", "xsedimentinterface",
}

_AUDIO_UNITS = {
    "xsound", "xsoundlibrary", "oswsound", "oswsoundfileobjects",
    "oswsmopenal", "openal",
}

_AUDIO_DLLS = {
    "openal32.dll", "soft_oal.dll", "ogg.dll", "vorbis.dll", "vorbisfile.dll",
    "vorbisenc.dll", "winmm.dll", "dsound.dll", "avrt.dll", "audioses.dll",
    "mmdevapi.dll", "wdmaud.drv", "msacm32.dll", "ksuser.dll",
}

_SERIALIZER_UNITS = {
    "oswserializer", "oswapplicationfileio", "oswfilestream", "oswpak",
    "oswzipfile", "oswmod", "oswpersistentclasses", "xassetcache", "xresource",
    "xrecordmanager", "xrecordpackage", "xproperty", "xconfig", "xlocaletable",
    "xuserprofile", "xwidetable", "fpjson", "jsonparser", "jsonscanner",
    "jsonreader", "laz2_dom", "laz2_xmlread", "fileutil", "lazfileutils",
    "zstream", "paszlib", "zipper", "inifiles", "streamio", "bufio",
}

_SIMULATION_UNITS = {
    "xpath", "xpathtypes", "xmovement", "oswmovement", "xtopology",
    "xspacepartition", "xgameobjectsgrid", "xgameobject", "xgroup",
    "xbehaviours", "oswbehaviours", "xcollisioninertia", "xcollisionmask",
    "xcollisiontags", "xworld", "xmap", "xmapcover", "xmapgenerator",
    "xglobalmap", "xglobalcover", "xcover", "xplayer", "xproject", "xmanager",
    "xscenario", "xrace", "xtown", "xairegion", "xair", "xcastlecollection",
    "xcastlegenerator", "xcastlescheme", "xwallconstructor", "xpattern",
    "xpatternfreqs", "xpatternmask", "xseason", "xseasontype",
    "xobjectcollection", "xcmd", "xlan", "xlancommands", "xlanmanager",
    "xlanpublicserver", "xinternet", "xsteamapp", "xsteamstub64", "xmath",
    "xhash", "xtypes", "xdatetimemanager", "xvectorlistmisc", "xmmprimitives",
    "oswcollection", "oswmisc", "oswutils", "oswspline", "oswconversions",
    "oswregexpr", "xschemeobject", "xregdep", "xtracknode", "xtrackpoint",
    "xtrackpointpreset", "xprofiler", "xmonitorapi", "xmisk", "xmisc",
}

_LCL_UNITS = {
    "winmain", "xlclformcompat", "forms", "controls", "comctrls", "stdctrls",
    "extctrls", "buttons", "dialogs", "menus", "grids", "graphics",
    "intfgraphics", "fpcanvas", "imglist", "interfacebase", "lclintf",
    "lclproc", "lcltype", "lclclasses", "lclmessageglue", "win32int",
    "win32proc", "win32extra", "win32themes", "appevnts", "xbutton",
    "xeditcontrol", "xgroupgui", "xgroupdataviewer", "xarmiesviewer",
    "xairegionviewer", "xgraphdebugger", "xperformanceview", "oswkeyboard",
}

_LCL_DLLS = {
    "user32.dll", "comctl32.dll", "comdlg32.dll", "shell32.dll", "uxtheme.dll",
    "dwmapi.dll", "imm32.dll", "ole32.dll", "oleaut32.dll", "shlwapi.dll",
    "msctf.dll", "textinputframework.dll", "coremessaging.dll",
    "coreuicomponents.dll", "dinput8.dll", "xinput1_4.dll",
}

_SEH_DLLS = {
    "ntdll.dll", "kernel32.dll", "kernelbase.dll", "ucrtbase.dll",
    "msvcrt.dll", "vcruntime140.dll", "dbghelp.dll", "psapi.dll",
    "sechost.dll", "rpcrt4.dll",
}

_SEH_SYMBOL_TOKENS = (
    "fpc_reraise", "fpc_raiseexception", "fpc_pushexceptaddr",
    "fpc_popaddrstack", "fpc_catches", "fpc_doneexception",
    "fpc_popobjectstack", "fpc_popsecondobjectstack", "fpc_unwind",
    "syswin64_x86_64_exception_handler", "exception_handler",
    "rtlunwind", "rtlvirtualunwind", "rtllookupfunctionentry",
    "kiuserexceptiondispatcher", "raiseexception", "_$$_fin$",
)

# Idle OS background-worker wait functions (never hides main thread samples).
_IDLE_WORKER_WAIT_SYMBOLS = (
    "ntwaitforworkviaworkerfactory",
    "ntwaitforsingleobject",
    "ntwaitformultipleobjects",
    "ntremoveiocompletion",
    "ntremoveiocompletionex",
    "ntdelayexecution",
    "ntusermsgwaitformultipleobjectsex",
    "ntusergetmessage",
    "zwremoveiocompletion",
    "zwwaitforsingleobject",
    "zwwaitformultipleobjects",
    "zwwaitforworkviaworkerfactory",
    "zwdelayexecution",
    "rtlsleepconditionvariablecs",
    "rtlsleepconditionvariablesrw",
    "sleepconditionvariablecs",
    "sleepconditionvariablesrw",
    "waitforsingleobjectex",
    "waitformultipleobjectsex",
    "sleepex",
)


def classify_subsystem(unit: str, symbol: str, module: str = "") -> str:
    """Classify a resolved (unit, symbol, module) tuple into an engine subsystem."""
    mod_l = module.lower()
    unit_l = unit.lower()
    sym_l = symbol.lower()

    # 1. External DLLs (when RIP is outside cossacks64.exe)
    if mod_l and mod_l not in ("cossacks64.exe", "cossacks.exe", ""):
        if any(pat in mod_l for pat in _OPENGL_DLL_PATTERNS):
            return "OpenGL / Driver"
        if mod_l in _AUDIO_DLLS or "openal" in mod_l or "vorbis" in mod_l:
            return "Audio / OpenAL"
        if mod_l in _LCL_DLLS:
            return "LCL / Win32 Message Loop"
        if mod_l in _SEH_DLLS:
            return "SEH / Unwind / ntdll"
        return "FPC RTL / Other"

    # 2. Import thunks inside *Internal* (__$dll$<dll>$<func>)
    if sym_l.startswith("__$dll$") or sym_l.startswith("import:"):
        if "opengl" in sym_l or "gdi32" in sym_l or "d3d" in sym_l:
            return "OpenGL / Driver"
        if "openal" in sym_l or "winmm" in sym_l or "dsound" in sym_l:
            return "Audio / OpenAL"
        if "user32" in sym_l or "comctl" in sym_l or "shell32" in sym_l or "uxtheme" in sym_l:
            return "LCL / Win32 Message Loop"
        if "ntdll" in sym_l or "kernel32" in sym_l or "raiseexception" in sym_l:
            return "SEH / Unwind / ntdll"

    # 3. Explicit SEH / Unwind / CrashGuard checks (even inside game units for fin$ handlers)
    if unit_l in ("xcrashguard", "sysinit"):
        return "SEH / Unwind / ntdll"
    if any(tok in sym_l for tok in _SEH_SYMBOL_TOKENS):
        return "SEH / Unwind / ntdll"

    # 4. Script VM / FFI
    if unit_l in _SCRIPT_UNITS or unit_l.startswith("xdscript") or unit_l.startswith("ds"):
        return "Script VM / FFI"

    # 5. OpenGL / Driver wrappers
    if unit_l in _OPENGL_UNITS or "opengl" in unit_l:
        return "OpenGL / Driver"

    # 6. Audio / OpenAL
    if unit_l in _AUDIO_UNITS:
        return "Audio / OpenAL"

    # 7. Serializer / VFS
    if unit_l in _SERIALIZER_UNITS:
        return "Serializer / VFS"

    # 8. Renderer / Terrain / LOD
    if unit_l in _RENDERER_UNITS:
        return "Renderer / Terrain / LOD"

    # 9. Simulation / Pathfinding
    if unit_l in _SIMULATION_UNITS:
        return "Simulation / Pathfinding"

    # 10. LCL / Win32 Message Loop
    if (
        unit_l in _LCL_UNITS
        or unit_l.startswith(("win32ws", "ws", "tnt", "syn", "frm", "lcl"))
    ):
        return "LCL / Win32 Message Loop"

    return "FPC RTL / Other"


def is_idle_worker_symbol(module: str, symbol: str) -> bool:
    """Return True if a worker thread sample is parked in a blocking OS wait call."""
    mod_l = module.lower()
    if mod_l not in ("ntdll.dll", "kernelbase.dll", "kernel32.dll", "win32u.dll", "user32.dll"):
        return False
    sym_l = symbol.lower()
    # Strip module! prefix and +0xOFFSET suffix
    if "!" in sym_l:
        sym_l = sym_l.split("!", 1)[1]
    if "+" in sym_l:
        sym_l = sym_l.split("+", 1)[0]
    return sym_l in _IDLE_WORKER_WAIT_SYMBOLS


# ---------------------------------------------------------------------------
# FPC Symbol Demangler
# ---------------------------------------------------------------------------

def demangle_fpc_symbol(raw_name: str, unit: str = "") -> str:
    """Convert an FPC mangled symbol into a concise, human-readable identifier."""
    if not raw_name:
        return "<unknown>"

    # Import thunk: __$dll$kernel32$Sleep -> import:kernel32!Sleep
    if raw_name.startswith("__$dll$"):
        parts = raw_name[7:].split("$", 1)
        if len(parts) == 2:
            return f"import:{parts[0]}!{parts[1]}"
        return raw_name

    # Strip leading .text.n_ if present
    s = raw_name
    if s.startswith(".text.n_"):
        s = s[8:]

    # Strip return type suffix ($$RETTYPE) after method name, keeping nested markers intact
    # FPC patterns:
    #   UNIT$_$TCLASS_$__$$_METHOD$ARG1$ARG2$$RET
    #   UNIT$_$TCLASS_$_OUTER_$$_NESTED$ARGS
    #   UNIT_$$_PROC$ARG1$$RET
    #   P$ENGINE_$$_PROC$ARGS
    if "_$__$$_" in s:
        lhs, rhs = s.split("_$__$$_", 1)
        # lhs is UNIT$_$TCLASS
        if "$_$ " in lhs:
            cls = lhs.split("$_$", 1)[1]
        elif "$_$" in lhs:
            cls = lhs.split("$_$", 1)[1]
        else:
            cls = lhs
        method = rhs.split("$", 1)[0]
        if method:
            return f"{cls}.{method}"
        return f"{cls}.{rhs}"

    if "_$$_" in s:
        lhs, rhs = s.split("_$$_", 1)
        # Could be UNIT$_$TCLASS_$_OUTER_$$_NESTED or UNIT_$$_PROC
        method = rhs.split("$", 1)[0]
        if "$_$" in lhs:
            after_unit = lhs.split("$_$", 1)[1]
            # Nested inside method: TCLASS_$_OUTER
            if "_$_" in after_unit:
                cls, outer = after_unit.split("_$_", 1)
                outer_clean = outer.split("$", 1)[0]
                if method.startswith("fin"):
                    return f"{cls}.{outer_clean} [SEH finally]"
                return f"{cls}.{outer_clean}::{method}"
            return f"{after_unit}.{method}"
        # Standalone procedure in unit
        if method.startswith("fin"):
            return f"{lhs} [SEH finally]"
        if unit and lhs.lower() == unit.lower():
            return method
        return f"{lhs}.{method}" if method else s

    return s


# ---------------------------------------------------------------------------
# Map File Parser (FPC `-Xm` & GNU `ld`)
# ---------------------------------------------------------------------------

def _clean_unit_name(raw_unit: str) -> str:
    if not raw_unit:
        return ""
    u = raw_unit.strip()
    if u.startswith("*"):
        return u
    # Handle GNU ld archive paths like libfoo.a(bar.o)
    if "(" in u and u.endswith(")"):
        u = u[u.rfind("(") + 1 : -1]
    u = os.path.basename(u.replace("\\", "/"))
    for ext in (".o", ".obj", ".ppu"):
        if u.lower().endswith(ext):
            u = u[: -len(ext)]
            break
    return u


@dataclass(slots=True)
class ResolvedSymbol:
    va: int
    rva: int
    module: str
    unit: str
    raw_name: str
    pretty_name: str
    offset_in_sym: int
    subsystem: str

    @property
    def key(self) -> tuple[str, str, str]:
        """Aggregation key: (module_or_unit, raw_name, subsystem)."""
        owner = self.unit if self.unit else self.module
        return (owner, self.raw_name, self.subsystem)


class SymbolTable:
    """Sorted O(log N) symbol resolver parsed from FPC `-Xm` or GNU `ld` `.map` files."""

    def __init__(
        self,
        image_base: int,
        text_start_rva: int,
        text_end_rva: int,
        rvas: list[int],
        ends: list[int],
        names: list[str],
        units: list[str],
        parse_seconds: float,
        source_path: str,
        fmt: str,
    ) -> None:
        self.image_base = image_base
        self.text_start_rva = text_start_rva
        self.text_end_rva = text_end_rva
        self.rvas = rvas
        self.ends = ends
        self.names = names
        self.units = units
        self.parse_seconds = parse_seconds
        self.source_path = source_path
        self.fmt = fmt
        self._pretty_cache: dict[int, str] = {}
        self._subsys_cache: dict[int, str] = {}

    def __len__(self) -> int:
        return len(self.rvas)

    @property
    def unique_units(self) -> int:
        return len(set(self.units))

    @classmethod
    def from_map_file(cls, path: Path | str) -> "SymbolTable":
        t0 = time.perf_counter()
        p = Path(path)
        data = p.read_bytes()
        return cls.from_map_bytes(data, source_path=str(p), _t0=t0)

    @classmethod
    def from_map_bytes(
        cls,
        data: bytes,
        source_path: str = "<memory>",
        _t0: float | None = None,
    ) -> "SymbolTable":
        t0 = _t0 if _t0 is not None else time.perf_counter()
        image_base = DEFAULT_IMAGE_BASE
        fmt = "unknown"

        # Fast binary seek to memory map section (skips ~96 MB of READOBJECT/removed-section logs in <0.1s)
        mm_idx = data.find(b"Memory map (ImageBase=")
        if mm_idx != -1:
            fmt = "fpc-internal"
            eol = data.find(b"\n", mm_idx)
            hdr = data[mm_idx : eol if eol != -1 else mm_idx + 128].decode("latin1", "replace")
            m = re.search(r"ImageBase=(0x[0-9a-fA-F]+)", hdr)
            if m:
                image_base = int(m.group(1), 16)
            search_from = mm_idx
        else:
            ld_idx = data.find(b"Linker script and memory map")
            if ld_idx != -1:
                fmt = "gnu-ld"
                search_from = ld_idx
            else:
                fmt = "generic-map"
                search_from = 0

        # Locate `.text` top-level output section header
        text_pos = data.find(b"\n.text", search_from)
        if text_pos == -1:
            if data[search_from:].startswith(b".text"):
                text_pos = search_from
            else:
                raise ValueError(f"Could not locate .text section in map file: {source_path}")
        else:
            text_pos += 1  # skip leading '\n'

        # Find end of `.text` section: next top-level section line starting with '.' (e.g. .data, .rdata)
        # or end of file.
        end_pos = len(data)
        scan_pos = data.find(b"\n", text_pos)
        while scan_pos != -1 and scan_pos + 1 < len(data):
            nxt = data[scan_pos + 1]
            if nxt == ord("."):
                # Top-level section header (column 0) that is not `.text`
                if not data[scan_pos + 1 : scan_pos + 7].startswith(b".text"):
                    end_pos = scan_pos
                    break
            elif nxt in (ord("L"), ord("O"), ord("S")) and data[scan_pos + 1 : scan_pos + 15].startswith(
                (b"LOAD ", b"OUTPUT(", b"START GROUP")
            ):
                end_pos = scan_pos
                break
            scan_pos = data.find(b"\n", scan_pos + 1)

        text_chunk = data[text_pos:end_pos].decode("latin1", "replace")
        lines = text_chunk.splitlines()
        if not lines:
            raise ValueError(f"Empty .text section in map file: {source_path}")

        # Parse `.text  0x0000000100001000  0x6d8600`
        header_parts = lines[0].split()
        text_start_va = int(header_parts[1], 16) if len(header_parts) >= 2 and header_parts[1].startswith("0x") else image_base + 0x1000
        text_size = int(header_parts[2], 16) if len(header_parts) >= 3 and header_parts[2].startswith("0x") else 0

        # Infer image_base for GNU ld maps where ImageBase header wasn't printed
        if mm_idx == -1:
            if text_start_va >= 0x100000000:
                image_base = text_start_va & ~0xFFFF
            elif text_start_va >= 0x00400000:
                image_base = 0x00400000
            else:
                image_base = 0

        text_start_rva = text_start_va - image_base
        text_end_rva = text_start_rva + text_size

        # rva -> [name, unit, size, is_explicit]
        by_rva: dict[int, list[Any]] = {}
        pending_sec: str | None = None
        current_unit = ""

        for raw_line in lines[1:]:
            if not raw_line or raw_line[0] != " ":
                continue

            stripped = raw_line.lstrip(" \t")
            if not stripped:
                continue

            # Case 1: Sub-section entry (` .text...` or ` *fill*` / ` *values*`)
            if stripped[0] == ".":
                parts = stripped.split()
                sec_name = parts[0]
                if len(parts) == 1:
                    pending_sec = sec_name
                elif len(parts) >= 3 and parts[1].startswith("0x") and parts[2].startswith("0x"):
                    addr = int(parts[1], 16)
                    size = int(parts[2], 16)
                    unit = _clean_unit_name(" ".join(parts[3:])) if len(parts) >= 4 else ""
                    current_unit = unit
                    pending_sec = None
                    if size > 0 and addr >= image_base:
                        rva = addr - image_base
                        fallback = _fallback_name_from_section(sec_name)
                        if fallback and rva not in by_rva:
                            by_rva[rva] = [fallback, current_unit, size, False]
                else:
                    pending_sec = None
                continue

            if stripped[0] == "*":
                pending_sec = None
                continue

            # Case 2: Indented hex address line (`0xADDR  0xSIZE  unit.o` OR `0xADDR  SymbolName`)
            if stripped.startswith("0x") or stripped.startswith("0X"):
                parts = stripped.split()
                if len(parts) < 2:
                    continue
                try:
                    addr = int(parts[0], 16)
                except ValueError:
                    continue
                if addr < image_base:
                    continue
                rva = addr - image_base

                # Sub-case 2A: Continuation line of a wrapped sub-section header: `0xADDR  0xSIZE  unit.o`
                if len(parts) >= 3 and (parts[1].startswith("0x") or parts[1].startswith("0X")):
                    try:
                        size = int(parts[1], 16)
                    except ValueError:
                        size = 0
                    unit = _clean_unit_name(" ".join(parts[2:]))
                    current_unit = unit
                    fallback = _fallback_name_from_section(pending_sec) if pending_sec else None
                    pending_sec = None
                    if size > 0 and fallback:
                        existing = by_rva.get(rva)
                        if existing is None:
                            by_rva[rva] = [fallback, current_unit, size, False]
                        else:
                            if existing[2] == 0:
                                existing[2] = size
                            if not existing[1] and current_unit:
                                existing[1] = current_unit
                    continue

                # Sub-case 2B: Explicit symbol line: `0xADDR  SYMBOL`
                sym_name = parts[1]
                # Skip GNU ld linker expressions like `. = ALIGN (0x10)` or `PROVIDE (...)`
                if sym_name in (".", "PROVIDE", "ASSERT", "LONG", "QUAD", "BYTE", "SHORT"):
                    continue
                existing = by_rva.get(rva)
                if existing is None:
                    by_rva[rva] = [sym_name, current_unit, 0, True]
                elif not existing[3]:
                    # Upgrade fallback `.text.n_...` name to the explicit linker symbol, keeping exact size & unit
                    existing[0] = sym_name
                    existing[3] = True
                    if not existing[1] and current_unit:
                        existing[1] = current_unit
                # If already has an explicit symbol at the same address, keep the first one
                # (usually the full FPC mangled symbol before shorter aliases like _FPC_Tls_Callback).

        if not by_rva:
            raise ValueError(f"No .text symbols parsed from map file: {source_path}")

        sorted_rvas = sorted(by_rva.keys())
        n = len(sorted_rvas)
        names: list[str] = [""] * n
        units: list[str] = [""] * n
        ends: list[int] = [0] * n

        max_end = text_end_rva
        for i, rva in enumerate(sorted_rvas):
            entry = by_rva[rva]
            names[i] = entry[0]
            units[i] = entry[1]
            size = entry[2]
            next_rva = sorted_rvas[i + 1] if i + 1 < n else max(text_end_rva, rva + max(size, 0x10))
            if size > 0:
                end_rva = min(rva + size, next_rva) if next_rva > rva else rva + size
            else:
                end_rva = next_rva
            ends[i] = end_rva
            if end_rva > max_end:
                max_end = end_rva

        if text_end_rva == text_start_rva:
            text_end_rva = max_end

        return cls(
            image_base=image_base,
            text_start_rva=text_start_rva,
            text_end_rva=text_end_rva,
            rvas=sorted_rvas,
            ends=ends,
            names=names,
            units=units,
            parse_seconds=time.perf_counter() - t0,
            source_path=source_path,
            fmt=fmt,
        )

    def resolve_rva(
        self,
        rva: int,
        va: int | None = None,
        module_name: str = "cossacks64.exe",
    ) -> ResolvedSymbol | None:
        """Resolve an RVA inside `.text` to its symbol via O(log N) binary search."""
        if rva < self.text_start_rva or rva >= self.text_end_rva:
            return None
        idx = bisect.bisect_right(self.rvas, rva) - 1
        if idx < 0:
            return None
        sym_rva = self.rvas[idx]
        sym_end = self.ends[idx]
        # Allow small alignment padding (<= 16 bytes) after function end, otherwise mark gap
        if rva >= sym_end and (rva - sym_end) > 16:
            return None
        raw_name = self.names[idx]
        unit = self.units[idx]
        pretty = self._pretty_cache.get(idx)
        if pretty is None:
            pretty = demangle_fpc_symbol(raw_name, unit)
            self._pretty_cache[idx] = pretty
        subsys = self._subsys_cache.get(idx)
        if subsys is None:
            subsys = classify_subsystem(unit, raw_name, module_name)
            self._subsys_cache[idx] = subsys
        return ResolvedSymbol(
            va=va if va is not None else (self.image_base + rva),
            rva=rva,
            module=module_name,
            unit=unit,
            raw_name=raw_name,
            pretty_name=pretty,
            offset_in_sym=rva - sym_rva,
            subsystem=subsys,
        )

    def resolve_va(
        self,
        va: int,
        runtime_base: int | None = None,
        module_name: str = "cossacks64.exe",
    ) -> ResolvedSymbol | None:
        """Resolve a live 64-bit virtual address, automatically adjusting for ASLR base."""
        base = self.image_base if runtime_base is None else runtime_base
        rva = va - base
        if rva < 0:
            return None
        return self.resolve_rva(rva, va=va, module_name=module_name)


def _fallback_name_from_section(sec_name: str | None) -> str | None:
    if not sec_name:
        return None
    if sec_name.startswith(".text.n_"):
        return sec_name[8:]
    if sec_name.startswith(".text.") and len(sec_name) > 6:
        tail = sec_name[6:]
        if tail not in ("startup", "unlikely", "hot", "cold"):
            return tail
    return None


# ---------------------------------------------------------------------------
# PE64 Helpers: `.text` Call-Site Validator & DLL Export Table Resolver
# ---------------------------------------------------------------------------

class PETextCallValidator:
    """Reads `.text` bytes from the exe on disk once to verify stack return addresses."""

    def __init__(self, text_rva: int, text_bytes: bytes) -> None:
        self.text_rva = text_rva
        self.text_bytes = text_bytes
        self.text_end_rva = text_rva + len(text_bytes)

    @classmethod
    def from_pe_file(cls, exe_path: Path | str) -> "PETextCallValidator | None":
        try:
            p = Path(exe_path)
            if not p.is_file():
                return None
            with p.open("rb") as f:
                dos = f.read(64)
                if len(dos) < 64 or dos[:2] != b"MZ":
                    return None
                pe_off = struct.unpack_from("<I", dos, 0x3C)[0]
                f.seek(pe_off)
                pe_sig = f.read(4)
                if pe_sig != b"PE\x00\x00":
                    return None
                coff = f.read(20)
                _, num_sections, _, _, _, opt_size, _ = struct.unpack("<HHIIIHH", coff)
                f.seek(pe_off + 24 + opt_size)
                for _ in range(num_sections):
                    sec = f.read(40)
                    if len(sec) < 40:
                        break
                    name = sec[:8].rstrip(b"\x00")
                    vsize, vaddr, raw_size, raw_ptr = struct.unpack_from("<IIII", sec, 8)
                    if name == b".text" and raw_size > 0:
                        f.seek(raw_ptr)
                        code = f.read(min(raw_size, max(vsize, raw_size)))
                        return cls(text_rva=vaddr, text_bytes=code)
        except OSError:
            return None
        return None

    def is_probable_return_rva(self, rva: int) -> bool:
        """Return True if `rva` is immediately preceded by an x86-64 CALL instruction."""
        off = rva - self.text_rva
        buf = self.text_bytes
        n = len(buf)
        if off < 2 or off > n:
            return False
        # Direct relative call: E8 rel32 (5 bytes)
        if off >= 5 and buf[off - 5] == 0xE8:
            return True
        # Indirect call: FF /2 (ModRM bits 5..3 == 010b -> (modrm & 0x38) == 0x10)
        # Covers 2-byte `call rax`, 3-byte `call [rax+disp8]` / `call [sib]`,
        # 4-byte `call [sib+disp8]`, 6-byte `call [rip+disp32]` / `call [reg+disp32]`,
        # and 7-byte `call [sib+disp32]`, with or without REX prefix before 0xFF.
        for back in (2, 3, 4, 6, 7):
            if off >= back and buf[off - back] == 0xFF and (buf[off - back + 1] & 0x38) == 0x10:
                return True
        return False


class PEExportResolver:
    """Lazy, read-only PE export table parser for system/driver DLL symbol resolution."""

    def __init__(self) -> None:
        # dll_path_lower -> (rvas, names) or None
        self._cache: dict[str, tuple[list[int], list[str]] | None] = {}

    def _load_exports(self, dll_path: str) -> tuple[list[int], list[str]] | None:
        key = dll_path.lower()
        if key in self._cache:
            return self._cache[key]

        result: tuple[list[int], list[str]] | None = None
        try:
            with open(dll_path, "rb") as f:
                dos = f.read(64)
                if len(dos) < 64 or dos[:2] != b"MZ":
                    self._cache[key] = None
                    return None
                pe_off = struct.unpack_from("<I", dos, 0x3C)[0]
                f.seek(pe_off)
                if f.read(4) != b"PE\x00\x00":
                    self._cache[key] = None
                    return None
                coff = f.read(20)
                _, num_sections, _, _, _, opt_size, _ = struct.unpack("<HHIIIHH", coff)
                opt = f.read(opt_size)
                if len(opt) < 120:
                    self._cache[key] = None
                    return None
                magic = struct.unpack_from("<H", opt, 0)[0]
                if magic == 0x20B:  # PE32+ (64-bit)
                    dd_off = 112
                elif magic == 0x10B:  # PE32 (32-bit)
                    dd_off = 96
                else:
                    self._cache[key] = None
                    return None
                export_rva, export_size = struct.unpack_from("<II", opt, dd_off)
                if export_rva == 0 or export_size == 0:
                    self._cache[key] = None
                    return None

                sections: list[tuple[int, int, int]] = []  # (vaddr, vend, raw_ptr)
                for _ in range(num_sections):
                    sec = f.read(40)
                    if len(sec) < 40:
                        break
                    vsize, vaddr, raw_size, raw_ptr = struct.unpack_from("<IIII", sec, 8)
                    span = max(vsize, raw_size)
                    sections.append((vaddr, vaddr + span, raw_ptr))

                def rva_to_off(rva: int) -> int | None:
                    for va_start, va_end, raw_ptr in sections:
                        if va_start <= rva < va_end:
                            return raw_ptr + (rva - va_start)
                    return None

                exp_off = rva_to_off(export_rva)
                if exp_off is None:
                    self._cache[key] = None
                    return None
                f.seek(exp_off)
                exp_hdr = f.read(40)
                if len(exp_hdr) < 40:
                    self._cache[key] = None
                    return None
                (
                    _flags, _ts, _maj, _min, _name_rva, _base,
                    num_funcs, num_names, funcs_rva, names_rva, ords_rva,
                ) = struct.unpack("<IIHHIIIIIII", exp_hdr)

                if num_names == 0 or num_funcs == 0 or num_names > 200_000:
                    self._cache[key] = None
                    return None

                funcs_off = rva_to_off(funcs_rva)
                names_off = rva_to_off(names_rva)
                ords_off = rva_to_off(ords_rva)
                if funcs_off is None or names_off is None or ords_off is None:
                    self._cache[key] = None
                    return None

                f.seek(funcs_off)
                func_rvas = struct.unpack(f"<{num_funcs}I", f.read(num_funcs * 4))
                f.seek(names_off)
                name_rvas = struct.unpack(f"<{num_names}I", f.read(num_names * 4))
                f.seek(ords_off)
                ordinals = struct.unpack(f"<{num_names}H", f.read(num_names * 2))

                # Read the export section blob to extract C strings quickly without seeking per name
                pairs: dict[int, str] = {}
                export_end = export_rva + export_size
                for i in range(num_names):
                    ord_idx = ordinals[i]
                    if ord_idx >= num_funcs:
                        continue
                    fn_rva = func_rvas[ord_idx]
                    if fn_rva == 0 or (export_rva <= fn_rva < export_end):
                        continue  # skip forwarded exports
                    if fn_rva in pairs:
                        continue
                    nm_off = rva_to_off(name_rvas[i])
                    if nm_off is None:
                        continue
                    f.seek(nm_off)
                    raw_nm = f.read(128).split(b"\x00", 1)[0]
                    if raw_nm:
                        pairs[fn_rva] = raw_nm.decode("ascii", "replace")

                if pairs:
                    s_rvas = sorted(pairs.keys())
                    s_names = [pairs[r] for r in s_rvas]
                    result = (s_rvas, s_names)
        except (OSError, struct.error):
            result = None

        self._cache[key] = result
        return result

    def resolve(self, dll_name: str, dll_path: str, rva: int) -> tuple[str, int]:
        """Resolve an RVA inside a DLL to `(export_name, offset)` or `(+0xRVA, 0)`."""
        table = self._load_exports(dll_path)
        if not table:
            return f"{dll_name}!+0x{rva:X}", 0
        rvas, names = table
        idx = bisect.bisect_right(rvas, rva) - 1
        if idx < 0:
            return f"{dll_name}!+0x{rva:X}", 0
        dist = rva - rvas[idx]
        # Avoid attributing huge gaps (>64 KB) to an unrelated earlier export
        if dist > 0x10000:
            return f"{dll_name}!+0x{rva:X}", 0
        return f"{dll_name}!{names[idx]}", dist


# ---------------------------------------------------------------------------
# Loaded Module Table & Unified Address Resolver
# ---------------------------------------------------------------------------

@dataclass(slots=True)
class ModuleInfo:
    name: str
    path: str
    base: int
    size: int

    @property
    def end(self) -> int:
        return self.base + self.size


class AddressResolver:
    """Resolves any 64-bit VA to `cossacks64.exe` `.map` symbols or loaded DLL exports."""

    def __init__(
        self,
        symtab: SymbolTable,
        modules: list[ModuleInfo],
        exe_module: ModuleInfo | None = None,
        call_validator: PETextCallValidator | None = None,
    ) -> None:
        self.symtab = symtab
        self.modules = sorted(modules, key=lambda m: m.base)
        self._mod_bases = [m.base for m in self.modules]
        self.exe_module = exe_module
        self.exe_base = exe_module.base if exe_module else symtab.image_base
        self.exe_name = exe_module.name if exe_module else "cossacks64.exe"
        self.aslr_relocated = self.exe_base != symtab.image_base
        self.call_validator = call_validator
        self.export_resolver = PEExportResolver()

    def update_modules(self, modules: list[ModuleInfo]) -> None:
        self.modules = sorted(modules, key=lambda m: m.base)
        self._mod_bases = [m.base for m in self.modules]
        if self.exe_module is None and self.modules:
            self.exe_module = _pick_exe_module(self.modules)
            if self.exe_module:
                self.exe_base = self.exe_module.base
                self.exe_name = self.exe_module.name
                self.aslr_relocated = self.exe_base != self.symtab.image_base

    def is_exe_code_va(self, va: int) -> bool:
        rva = va - self.exe_base
        return self.symtab.text_start_rva <= rva < self.symtab.text_end_rva

    def is_probable_stack_return_va(self, va: int) -> bool:
        """Check whether a candidate stack slot looks like a valid code return address."""
        rva = va - self.exe_base
        if self.symtab.text_start_rva <= rva < self.symtab.text_end_rva:
            if self.call_validator is not None:
                return self.call_validator.is_probable_return_rva(rva)
            return True
        return False

    def find_module(self, va: int) -> ModuleInfo | None:
        idx = bisect.bisect_right(self._mod_bases, va) - 1
        if idx < 0:
            return None
        mod = self.modules[idx]
        if mod.base <= va < mod.end:
            return mod
        return None

    def resolve_va(self, va: int) -> ResolvedSymbol:
        # 1. Fast path: inside main executable `.text`
        if self.is_exe_code_va(va):
            sym = self.symtab.resolve_va(va, runtime_base=self.exe_base, module_name=self.exe_name)
            if sym is not None:
                return sym
            rva = va - self.exe_base
            return ResolvedSymbol(
                va=va,
                rva=rva,
                module=self.exe_name,
                unit=self.exe_name,
                raw_name=f"{self.exe_name}!+0x{rva:X}",
                pretty_name=f"{self.exe_name}!+0x{rva:X}",
                offset_in_sym=0,
                subsystem="FPC RTL / Other",
            )

        # 2. Loaded DLL (ntdll, opengl32, nvoglv64, OpenAL32, user32, etc.)
        mod = self.find_module(va)
        if mod is not None:
            rva = va - mod.base
            if mod.base == self.exe_base:
                sym = self.symtab.resolve_rva(rva, va=va, module_name=mod.name)
                if sym is not None:
                    return sym
                name = f"{mod.name}!+0x{rva:X}"
                subsys = classify_subsystem("", name, mod.name)
                return ResolvedSymbol(
                    va=va, rva=rva, module=mod.name, unit=mod.name,
                    raw_name=name, pretty_name=name, offset_in_sym=0, subsystem=subsys,
                )
            exp_name, off = self.export_resolver.resolve(mod.name, mod.path, rva)
            subsys = classify_subsystem("", exp_name, mod.name)
            return ResolvedSymbol(
                va=va,
                rva=rva,
                module=mod.name,
                unit=mod.name,
                raw_name=exp_name,
                pretty_name=exp_name,
                offset_in_sym=off,
                subsystem=subsys,
            )

        # 3. Unknown / JIT / kernel address
        label = f"<unknown:0x{va:016X}>"
        return ResolvedSymbol(
            va=va,
            rva=0,
            module="<unknown>",
            unit="<unknown>",
            raw_name=label,
            pretty_name=label,
            offset_in_sym=0,
            subsystem="FPC RTL / Other",
        )


def _pick_exe_module(modules: list[ModuleInfo]) -> ModuleInfo | None:
    for m in modules:
        if m.name.lower() in ("cossacks64.exe", "cossacks.exe"):
            return m
    for m in modules:
        if m.name.lower().endswith(".exe"):
            return m
    return modules[0] if modules else None


# ---------------------------------------------------------------------------
# Win32 Process / Thread Inspection Helpers
# ---------------------------------------------------------------------------

def _init_win32_api() -> tuple[Any, Any, Any]:
    kernel32 = ctypes.windll.kernel32
    psapi = ctypes.windll.psapi
    user32 = ctypes.windll.user32

    kernel32.OpenProcess.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
    kernel32.OpenProcess.restype = wintypes.HANDLE
    kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
    kernel32.CloseHandle.restype = wintypes.BOOL
    kernel32.GetExitCodeProcess.argtypes = [wintypes.HANDLE, ctypes.POINTER(wintypes.DWORD)]
    kernel32.GetExitCodeProcess.restype = wintypes.BOOL

    kernel32.CreateToolhelp32Snapshot.argtypes = [wintypes.DWORD, wintypes.DWORD]
    kernel32.CreateToolhelp32Snapshot.restype = wintypes.HANDLE
    kernel32.Thread32First.argtypes = [wintypes.HANDLE, ctypes.POINTER(THREADENTRY32)]
    kernel32.Thread32First.restype = wintypes.BOOL
    kernel32.Thread32Next.argtypes = [wintypes.HANDLE, ctypes.POINTER(THREADENTRY32)]
    kernel32.Thread32Next.restype = wintypes.BOOL
    kernel32.Process32FirstW.argtypes = [wintypes.HANDLE, ctypes.POINTER(PROCESSENTRY32W)]
    kernel32.Process32FirstW.restype = wintypes.BOOL
    kernel32.Process32NextW.argtypes = [wintypes.HANDLE, ctypes.POINTER(PROCESSENTRY32W)]
    kernel32.Process32NextW.restype = wintypes.BOOL

    kernel32.OpenThread.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
    kernel32.OpenThread.restype = wintypes.HANDLE
    kernel32.SuspendThread.argtypes = [wintypes.HANDLE]
    kernel32.SuspendThread.restype = wintypes.DWORD
    kernel32.ResumeThread.argtypes = [wintypes.HANDLE]
    kernel32.ResumeThread.restype = wintypes.DWORD
    kernel32.GetThreadContext.argtypes = [wintypes.HANDLE, ctypes.c_void_p]
    kernel32.GetThreadContext.restype = wintypes.BOOL
    kernel32.GetThreadTimes.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
        ctypes.POINTER(FILETIME),
    ]
    kernel32.GetThreadTimes.restype = wintypes.BOOL
    kernel32.ReadProcessMemory.argtypes = [
        wintypes.HANDLE,
        ctypes.c_void_p,
        ctypes.c_void_p,
        ctypes.c_size_t,
        ctypes.POINTER(ctypes.c_size_t),
    ]
    kernel32.ReadProcessMemory.restype = wintypes.BOOL

    psapi.EnumProcessModulesEx.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(wintypes.HMODULE),
        wintypes.DWORD,
        ctypes.POINTER(wintypes.DWORD),
        wintypes.DWORD,
    ]
    psapi.EnumProcessModulesEx.restype = wintypes.BOOL
    psapi.GetModuleFileNameExW.argtypes = [
        wintypes.HANDLE,
        wintypes.HMODULE,
        wintypes.LPWSTR,
        wintypes.DWORD,
    ]
    psapi.GetModuleFileNameExW.restype = wintypes.DWORD
    psapi.GetModuleInformation.argtypes = [
        wintypes.HANDLE,
        wintypes.HMODULE,
        ctypes.POINTER(MODULEINFO),
        wintypes.DWORD,
    ]
    psapi.GetModuleInformation.restype = wintypes.BOOL

    user32.PostMessageW.argtypes = [wintypes.HWND, wintypes.UINT, wintypes.WPARAM, wintypes.LPARAM]
    user32.PostMessageW.restype = wintypes.BOOL
    user32.GetWindowThreadProcessId.argtypes = [wintypes.HWND, ctypes.POINTER(wintypes.DWORD)]
    user32.GetWindowThreadProcessId.restype = wintypes.DWORD

    return kernel32, psapi, user32


def find_pids_by_name(exe_name: str) -> list[int]:
    """Find running PIDs matching `exe_name` (case-insensitive) via Toolhelp32."""
    kernel32, _, _ = _init_win32_api()
    snap = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0)
    if not snap or snap == INVALID_HANDLE_VALUE:
        return []
    pids: list[int] = []
    target = exe_name.lower()
    try:
        pe = PROCESSENTRY32W()
        pe.dwSize = ctypes.sizeof(PROCESSENTRY32W)
        if kernel32.Process32FirstW(snap, ctypes.byref(pe)):
            while True:
                if pe.szExeFile.lower() == target:
                    pids.append(int(pe.th32ProcessID))
                if not kernel32.Process32NextW(snap, ctypes.byref(pe)):
                    break
    finally:
        kernel32.CloseHandle(snap)
    return pids


def enumerate_process_modules(hproc: Any) -> list[ModuleInfo]:
    """Enumerate all loaded modules (base address + size + path) via EnumProcessModulesEx."""
    _, psapi, _ = _init_win32_api()
    max_mods = 1024
    arr = (wintypes.HMODULE * max_mods)()
    cb_needed = wintypes.DWORD(0)
    ok = psapi.EnumProcessModulesEx(
        hproc, arr, ctypes.sizeof(arr), ctypes.byref(cb_needed), LIST_MODULES_ALL
    )
    if not ok:
        return []
    count = min(max_mods, cb_needed.value // ctypes.sizeof(wintypes.HMODULE))
    path_buf = ctypes.create_unicode_buffer(512)
    modinfo = MODULEINFO()
    modules: list[ModuleInfo] = []
    for i in range(count):
        hmod = arr[i]
        if not hmod:
            continue
        if not psapi.GetModuleInformation(hproc, hmod, ctypes.byref(modinfo), ctypes.sizeof(modinfo)):
            continue
        n = psapi.GetModuleFileNameExW(hproc, hmod, path_buf, 512)
        full_path = path_buf.value if n > 0 else ""
        base_name = os.path.basename(full_path) if full_path else f"mod_{i}"
        base_addr = int(modinfo.lpBaseOfDll or 0)
        if base_addr > 0 and modinfo.SizeOfImage > 0:
            modules.append(
                ModuleInfo(
                    name=base_name,
                    path=full_path,
                    base=base_addr,
                    size=int(modinfo.SizeOfImage),
                )
            )
    return modules


def enumerate_process_threads(pid: int) -> list[int]:
    """Return all thread IDs currently belonging to `pid`."""
    kernel32, _, _ = _init_win32_api()
    snap = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0)
    if not snap or snap == INVALID_HANDLE_VALUE:
        return []
    tids: list[int] = []
    try:
        te = THREADENTRY32()
        te.dwSize = ctypes.sizeof(THREADENTRY32)
        if kernel32.Thread32First(snap, ctypes.byref(te)):
            while True:
                if int(te.th32OwnerProcessID) == pid:
                    tids.append(int(te.th32ThreadID))
                if not kernel32.Thread32Next(snap, ctypes.byref(te)):
                    break
    finally:
        kernel32.CloseHandle(snap)
    return tids


def get_thread_times_us(hthread: Any) -> tuple[int, int] | None:
    """Return `(creation_100ns, cpu_time_us)` for a thread handle."""
    kernel32 = ctypes.windll.kernel32
    ct, et, kt, ut = FILETIME(), FILETIME(), FILETIME(), FILETIME()
    if not kernel32.GetThreadTimes(hthread, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt), ctypes.byref(ut)):
        return None
    creation = (ct.dwHighDateTime << 32) | ct.dwLowDateTime
    kernel_100ns = (kt.dwHighDateTime << 32) | kt.dwLowDateTime
    user_100ns = (ut.dwHighDateTime << 32) | ut.dwLowDateTime
    return creation, (kernel_100ns + user_100ns) // 10


def enum_process_windows(pid: int) -> list[int]:
    """Enumerate top-level HWNDs owned by `pid` (used for clean WM_CLOSE in sandbox mode)."""
    user32 = ctypes.windll.user32
    hwnds: list[int] = []
    EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)

    def _cb(hwnd: int, _lparam: int) -> bool:
        proc_id = wintypes.DWORD(0)
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(proc_id))
        if int(proc_id.value) == pid:
            hwnds.append(int(hwnd))
        return True

    cb = EnumWindowsProc(_cb)
    user32.EnumWindows(cb, 0)
    return hwnds


def graceful_close_sandbox(proc: subprocess.Popen[Any], pid: int, grace_s: float = 4.0) -> dict[str, Any]:
    """Cleanly close a sandbox-launched process via WM_CLOSE, falling back only if stuck."""
    if proc.poll() is not None:
        return {"method": "already-exited", "exit_code": proc.returncode}
    _, _, user32 = _init_win32_api()
    hwnds = enum_process_windows(pid)
    posted = 0
    for hwnd in hwnds:
        if user32.PostMessageW(wintypes.HWND(hwnd), WM_CLOSE, 0, 0):
            posted += 1
    if posted > 0:
        try:
            rc = proc.wait(timeout=grace_s)
            return {"method": "WM_CLOSE", "windows_notified": posted, "exit_code": rc}
        except subprocess.TimeoutExpired:
            pass
    try:
        proc.terminate()
        rc = proc.wait(timeout=3.0)
        return {"method": "terminate", "windows_notified": posted, "exit_code": rc}
    except subprocess.TimeoutExpired:
        proc.kill()
        rc = proc.wait(timeout=2.0)
        return {"method": "kill", "windows_notified": posted, "exit_code": rc}


# ---------------------------------------------------------------------------
# Stack Backtrace Reconstruction
# ---------------------------------------------------------------------------

def extract_stack_return_vas(
    rsp: int,
    rbp: int,
    stack_bytes: bytes,
    resolver: AddressResolver,
    max_frames: int = 32,
) -> list[int]:
    """Reconstruct probable caller return addresses from a captured stack snapshot.

    Combines:
      1. Frame-pointer (`RBP`) chain walk within `[rsp, rsp + len(stack_bytes))`.
      2. Raw 8-byte slot scan for validated return addresses inside `cossacks64.exe`
         `.text` (verified against x86-64 `CALL` sites when PE `.text` is loaded).
    """
    n = len(stack_bytes)
    if n < 16 or rsp == 0:
        return []

    stack_end = rsp + n
    frames: list[int] = []
    seen_slots: set[int] = set()

    # Pass 1: RBP frame chain walk
    cur_rbp = rbp
    visited_rbp: set[int] = set()
    while (
        len(frames) < max_frames
        and rsp <= cur_rbp <= stack_end - 16
        and (cur_rbp & 7) == 0
        and cur_rbp not in visited_rbp
    ):
        visited_rbp.add(cur_rbp)
        off = cur_rbp - rsp
        next_rbp, ret_va = struct.unpack_from("<QQ", stack_bytes, off)
        if resolver.is_exe_code_va(ret_va) or resolver.find_module(ret_va) is not None:
            # Prefer call-site check for exe addresses; allow DLL addresses on clean RBP frames
            if not resolver.is_exe_code_va(ret_va) or resolver.is_probable_stack_return_va(ret_va):
                frames.append(ret_va)
                seen_slots.add(off + 8)
        if next_rbp <= cur_rbp:
            break
        cur_rbp = next_rbp

    # Pass 2: Raw stack candidate scan for frame-pointer-omitted (-O2) functions
    if len(frames) < max_frames:
        # Unpack all aligned 64-bit qwords in one C-speed struct call
        qcount = n // 8
        qwords = struct.unpack_from(f"<{qcount}Q", stack_bytes, 0)
        for idx, val in enumerate(qwords):
            slot_off = idx * 8
            if slot_off in seen_slots:
                continue
            if resolver.is_probable_stack_return_va(val):
                frames.append(val)
                if len(frames) >= max_frames:
                    break

    return frames


# ---------------------------------------------------------------------------
# Sample Storage & Aggregation
# ---------------------------------------------------------------------------

@dataclass(slots=True)
class SampleRecord:
    elapsed_s: float
    tid: int
    is_main: bool
    is_idle_worker: bool
    self_sym: ResolvedSymbol
    stack_syms: list[ResolvedSymbol]


class ProfileAggregator:
    """Aggregates raw samples into Self-Time, Inclusive Stack, Subsystems, and Phase Timeline."""

    def __init__(
        self,
        bucket_seconds: float = 2.0,
        include_idle_workers: bool = False,
        raw_symbols: bool = False,
    ) -> None:
        self.bucket_seconds = max(0.5, bucket_seconds)
        self.include_idle_workers = include_idle_workers
        self.raw_symbols = raw_symbols
        self.samples: list[SampleRecord] = []
        self.thread_cpu_ms: dict[int, float] = {}
        self.main_tid: int | None = None

    def add_sample(self, rec: SampleRecord) -> None:
        self.samples.append(rec)

    def _display_name(self, sym: ResolvedSymbol) -> str:
        return sym.raw_name if self.raw_symbols else sym.pretty_name

    def _active_samples(self) -> list[SampleRecord]:
        if self.include_idle_workers:
            return self.samples
        return [s for s in self.samples if s.is_main or not s.is_idle_worker]

    def build_report_data(
        self,
        *,
        pid: int,
        mode: str,
        hz: float,
        requested_duration_s: float,
        actual_duration_s: float,
        resolver: AddressResolver,
        top_n: int = 25,
        extra_meta: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        active = self._active_samples()
        total_all = len(self.samples)
        total_active = len(active)
        total_main = sum(1 for s in self.samples if s.is_main)
        total_idle_workers = total_all - total_active

        # 1. Self-Time & Inclusive counters (keyed by (owner, raw_name, subsystem))
        self_counts: Counter[tuple[str, str, str]] = Counter()
        inc_counts: Counter[tuple[str, str, str]] = Counter()
        pretty_by_key: dict[tuple[str, str, str], str] = {}
        subsys_self: Counter[str] = Counter()
        subsys_inc: Counter[str] = Counter()

        # Phase timeline buckets
        buckets: dict[int, list[SampleRecord]] = defaultdict(list)

        for rec in active:
            s_sym = rec.self_sym
            s_key = s_sym.key
            self_counts[s_key] += 1
            pretty_by_key[s_key] = s_sym.pretty_name
            subsys_self[s_sym.subsystem] += 1

            seen_keys: set[tuple[str, str, str]] = {s_key}
            seen_subsys: set[str] = {s_sym.subsystem}
            inc_counts[s_key] += 1
            subsys_inc[s_sym.subsystem] += 1

            for f_sym in rec.stack_syms:
                f_key = f_sym.key
                if f_key not in seen_keys:
                    seen_keys.add(f_key)
                    inc_counts[f_key] += 1
                    pretty_by_key[f_key] = f_sym.pretty_name
                if f_sym.subsystem not in seen_subsys:
                    seen_subsys.add(f_sym.subsystem)
                    subsys_inc[f_sym.subsystem] += 1

            b_idx = int(rec.elapsed_s // self.bucket_seconds)
            buckets[b_idx].append(rec)

        def _format_top(counter: Counter[tuple[str, str, str]], limit: int) -> list[dict[str, Any]]:
            rows: list[dict[str, Any]] = []
            denom = max(1, total_active)
            for rank, (key, cnt) in enumerate(counter.most_common(limit), 1):
                owner, raw_name, subsys = key
                rows.append({
                    "rank": rank,
                    "pct": round(100.0 * cnt / denom, 2),
                    "samples": cnt,
                    "unit": owner,
                    "symbol": pretty_by_key.get(key, raw_name),
                    "raw_symbol": raw_name,
                    "subsystem": subsys,
                })
            return rows

        # 2. Subsystem breakdown
        denom = max(1, total_active)
        subsystems: list[dict[str, Any]] = []
        for name in SUBSYSTEM_ORDER:
            sc = subsys_self.get(name, 0)
            ic = subsys_inc.get(name, 0)
            subsystems.append({
                "subsystem": name,
                "self_pct": round(100.0 * sc / denom, 2),
                "self_samples": sc,
                "inclusive_pct": round(100.0 * ic / denom, 2),
                "inclusive_samples": ic,
            })
        subsystems.sort(key=lambda r: (-r["self_samples"], -r["inclusive_samples"]))

        # 3. Phase timeline (2-second buckets)
        max_bucket = max(buckets.keys()) if buckets else int(max(0.0, actual_duration_s - 0.01) // self.bucket_seconds)
        timeline: list[dict[str, Any]] = []
        for b_idx in range(max_bucket + 1):
            t_start = round(b_idx * self.bucket_seconds, 2)
            t_end = round((b_idx + 1) * self.bucket_seconds, 2)
            b_recs = buckets.get(b_idx, [])
            b_sub = Counter(r.self_sym.subsystem for r in b_recs)
            b_fn = Counter(r.self_sym.key for r in b_recs)
            b_n = len(b_recs)
            dom_sub = b_sub.most_common(1)[0] if b_sub else ("(no samples)", 0)
            top_fns = []
            for key, cnt in b_fn.most_common(3):
                owner, raw_name, _ = key
                top_fns.append({
                    "unit": owner,
                    "symbol": pretty_by_key.get(key, raw_name),
                    "raw_symbol": raw_name,
                    "pct": round(100.0 * cnt / max(1, b_n), 1),
                    "samples": cnt,
                })
            timeline.append({
                "t_start_s": t_start,
                "t_end_s": t_end,
                "samples": b_n,
                "dominant_subsystem": dom_sub[0],
                "dominant_subsystem_pct": round(100.0 * dom_sub[1] / max(1, b_n), 1),
                "top_functions": top_fns,
            })

        # 4. Per-thread summary (across ALL samples, including idle workers)
        by_tid: dict[int, list[SampleRecord]] = defaultdict(list)
        for rec in self.samples:
            by_tid[rec.tid].append(rec)
        threads_summary: list[dict[str, Any]] = []
        for tid, recs in sorted(by_tid.items(), key=lambda kv: (kv[0] != self.main_tid, -self.thread_cpu_ms.get(kv[0], 0.0), -len(kv[1]))):
            fn_c = Counter(r.self_sym.key for r in recs)
            idle_cnt = sum(1 for r in recs if r.is_idle_worker)
            top_key, top_cnt = fn_c.most_common(1)[0]
            threads_summary.append({
                "tid": tid,
                "role": "main" if tid == self.main_tid else "worker",
                "samples": len(recs),
                "idle_wait_samples": idle_cnt,
                "cpu_time_ms": round(self.thread_cpu_ms.get(tid, 0.0), 2),
                "top_unit": top_key[0],
                "top_symbol": pretty_by_key.get(top_key, top_key[1]),
                "top_pct": round(100.0 * top_cnt / max(1, len(recs)), 1),
            })

        return {
            "meta": {
                "timestamp_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
                "mode": mode,
                "pid": pid,
                "exe_name": resolver.exe_name,
                "exe_base": f"0x{resolver.exe_base:016X}",
                "map_image_base": f"0x{resolver.symtab.image_base:016X}",
                "aslr_relocated": resolver.aslr_relocated,
                "map_path": resolver.symtab.source_path,
                "map_format": resolver.symtab.fmt,
                "map_symbols_loaded": len(resolver.symtab),
                "map_parse_seconds": round(resolver.symtab.parse_seconds, 3),
                "call_site_validation": resolver.call_validator is not None,
                "hz": hz,
                "requested_duration_s": requested_duration_s,
                "actual_duration_s": round(actual_duration_s, 3),
                "bucket_seconds": self.bucket_seconds,
                "total_samples_all_threads": total_all,
                "total_samples_active": total_active,
                "total_samples_main_thread": total_main,
                "filtered_idle_worker_samples": total_idle_workers,
                "include_idle_workers": self.include_idle_workers,
                "main_tid": self.main_tid,
                **(extra_meta or {}),
            },
            "threads": threads_summary,
            "top_self_time": _format_top(self_counts, max(top_n, 25)),
            "top_inclusive_stack": _format_top(inc_counts, max(top_n, 25)),
            "subsystem_breakdown": subsystems,
            "phase_timeline": timeline,
            "loaded_modules_count": len(resolver.modules),
        }


# ---------------------------------------------------------------------------
# Live Win64 Sampling Engine
# ---------------------------------------------------------------------------

def sample_live_process(
    *,
    pid: int,
    resolver: AddressResolver,
    hz: float,
    duration_s: float,
    stack_bytes: int = 8192,
    max_frames: int = 32,
    main_only: bool = False,
    bucket_seconds: float = 2.0,
    include_idle_workers: bool = False,
    raw_symbols: bool = False,
    quiet: bool = False,
) -> tuple[ProfileAggregator, float]:
    """Attach read-only to `pid` and sample RIP + stack at `hz` Hz for `duration_s`."""
    kernel32, _, _ = _init_win32_api()
    # Strictly read-only process handle! Never requests PROCESS_TERMINATE or PROCESS_VM_WRITE.
    hproc = kernel32.OpenProcess(PROCESS_QUERY_INFORMATION | PROCESS_VM_READ, False, pid)
    if not hproc:
        err = ctypes.GetLastError()
        raise PermissionError(
            f"OpenProcess(PID={pid}) failed (Win32 error {err}). "
            "Verify the PID exists and run from the same elevation level."
        )

    agg = ProfileAggregator(
        bucket_seconds=bucket_seconds,
        include_idle_workers=include_idle_workers,
        raw_symbols=raw_symbols,
    )

    # Pre-allocate reusable 16-byte-aligned CONTEXT64 + stack read buffer (zero per-sample alloc)
    _ctx_anchor, ctx = _alloc_aligned_context64()
    stack_buf = ctypes.create_string_buffer(stack_bytes)
    bytes_read = ctypes.c_size_t(0)
    exit_code = wintypes.DWORD(0)

    thread_handles: dict[int, Any] = {}
    thread_start_cpu: dict[int, int] = {}
    thread_creation: dict[int, int] = {}

    def _refresh_threads() -> None:
        tids = set(enumerate_process_threads(pid))
        # Close handles for vanished threads
        for old_tid in list(thread_handles.keys()):
            if old_tid not in tids:
                h = thread_handles.pop(old_tid)
                tinfo = get_thread_times_us(h)
                if tinfo is not None and old_tid in thread_start_cpu:
                    agg.thread_cpu_ms[old_tid] = max(0.0, (tinfo[1] - thread_start_cpu[old_tid]) / 1000.0)
                kernel32.CloseHandle(h)
        # Open handles for new threads
        access = THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT | THREAD_QUERY_INFORMATION
        for tid in tids:
            if tid not in thread_handles:
                hthread = kernel32.OpenThread(access, False, tid)
                if hthread:
                    thread_handles[tid] = hthread
                    tinfo = get_thread_times_us(hthread)
                    if tinfo is not None:
                        thread_creation[tid] = tinfo[0]
                        thread_start_cpu[tid] = tinfo[1]
        # Identify main thread = earliest creation time
        if thread_creation and agg.main_tid not in thread_handles:
            agg.main_tid = min(
                (t for t in thread_handles if t in thread_creation),
                key=lambda t: thread_creation[t],
                default=next(iter(thread_handles), None),
            )

    t_start = time.perf_counter()
    try:
        # Initial module & thread discovery
        mods = enumerate_process_modules(hproc)
        if mods:
            resolver.update_modules(mods)
        _refresh_threads()

        if not quiet:
            reloc_note = " (ASLR relocated)" if resolver.aslr_relocated else ""
            print(
                f"[profile] Attached read-only to PID={pid} ({resolver.exe_name}) "
                f"base=0x{resolver.exe_base:016X}{reloc_note}, "
                f"threads={len(thread_handles)}, main_tid={agg.main_tid}, "
                f"hz={hz:g}, duration={duration_s:g}s",
                file=sys.stderr,
                flush=True,
            )

        period = 1.0 / max(1.0, hz)
        next_tick = t_start
        last_refresh = t_start
        last_mod_refresh = t_start

        while True:
            now = time.perf_counter()
            elapsed = now - t_start
            if elapsed >= duration_s:
                break

            # Stop cleanly if target process exited (e.g. during sandbox run)
            if kernel32.GetExitCodeProcess(hproc, ctypes.byref(exit_code)) and exit_code.value != 259:  # STILL_ACTIVE
                if not quiet:
                    print(f"[profile] Target PID={pid} exited at t={elapsed:.2f}s (code={exit_code.value}).", file=sys.stderr)
                break

            # Periodically refresh thread list & modules (early boot loads DLLs & spawns workers)
            if now - last_refresh >= 0.5:
                _refresh_threads()
                last_refresh = now
            if now - last_mod_refresh >= (0.5 if elapsed < 5.0 else 2.0):
                mods = enumerate_process_modules(hproc)
                if mods:
                    resolver.update_modules(mods)
                last_mod_refresh = now

            target_tids = [agg.main_tid] if (main_only and agg.main_tid in thread_handles) else list(thread_handles.keys())

            for tid in target_tids:
                hthread = thread_handles.get(tid)
                if not hthread:
                    continue

                rip = 0
                rsp = 0
                rbp = 0
                captured_stack = b""

                # Ultra-short critical section: Suspend -> GetContext -> ReadStack -> Resume!
                prev_suspend = kernel32.SuspendThread(hthread)
                if prev_suspend == 0xFFFFFFFF:
                    continue
                try:
                    ctx.ContextFlags = CONTEXT_PROFILE_FLAGS
                    if kernel32.GetThreadContext(hthread, ctypes.byref(ctx)):
                        rip = int(ctx.Rip)
                        rsp = int(ctx.Rsp)
                        rbp = int(ctx.Rbp)
                        if stack_bytes > 0 and rsp > 0x10000:
                            bytes_read.value = 0
                            if kernel32.ReadProcessMemory(
                                hproc,
                                ctypes.c_void_p(rsp),
                                stack_buf,
                                stack_bytes,
                                ctypes.byref(bytes_read),
                            ) and bytes_read.value > 0:
                                captured_stack = stack_buf.raw[: bytes_read.value]
                finally:
                    # ALWAYS resume immediately — never leave a live game thread suspended!
                    kernel32.ResumeThread(hthread)

                if rip == 0:
                    continue

                self_sym = resolver.resolve_va(rip)
                is_main = tid == agg.main_tid
                idle_worker = (not is_main) and is_idle_worker_symbol(self_sym.module, self_sym.raw_name)

                # Skip expensive stack walk for idle OS background wait threads unless requested
                stack_syms: list[ResolvedSymbol] = []
                if captured_stack and (not idle_worker or include_idle_workers):
                    ret_vas = extract_stack_return_vas(rsp, rbp, captured_stack, resolver, max_frames=max_frames)
                    stack_syms = [resolver.resolve_va(va) for va in ret_vas]

                agg.add_sample(
                    SampleRecord(
                        elapsed_s=elapsed,
                        tid=tid,
                        is_main=is_main,
                        is_idle_worker=idle_worker,
                        self_sym=self_sym,
                        stack_syms=stack_syms,
                    )
                )

            next_tick += period
            sleep_s = next_tick - time.perf_counter()
            if sleep_s > 0:
                time.sleep(sleep_s)
            elif sleep_s < -period * 4:
                # Avoid burst catch-up if host paused
                next_tick = time.perf_counter()

    except KeyboardInterrupt:
        if not quiet:
            print("\n[profile] Interrupted by user — finalizing collected samples...", file=sys.stderr)
    finally:
        # Collect final per-thread CPU deltas and close all handles
        for tid, hthread in list(thread_handles.items()):
            tinfo = get_thread_times_us(hthread)
            if tinfo is not None and tid in thread_start_cpu:
                agg.thread_cpu_ms[tid] = max(0.0, (tinfo[1] - thread_start_cpu[tid]) / 1000.0)
            kernel32.CloseHandle(hthread)
        kernel32.CloseHandle(hproc)

    actual_duration = time.perf_counter() - t_start
    return agg, actual_duration


# ---------------------------------------------------------------------------
# Human-Readable Report Printer
# ---------------------------------------------------------------------------

def _truncate(s: str, width: int) -> str:
    if len(s) <= width:
        return s
    return s[: max(1, width - 3)] + "..."


def _bar(pct: float, width: int = 24) -> str:
    filled = int(round(max(0.0, min(100.0, pct)) / 100.0 * width))
    return "#" * filled + "." * (width - filled)


def format_text_report(report: dict[str, Any], top_n: int = 25) -> str:
    meta = report["meta"]
    lines: list[str] = []
    sep = "=" * 108

    lines.append(sep)
    lines.append("COSSACKS 3 WIN64 LIVE CPU SAMPLING PROFILE")
    lines.append(sep)
    lines.append(
        f"Mode: {meta['mode']} | PID: {meta['pid']} ({meta['exe_name']}) | "
        f"ExeBase: {meta['exe_base']} (MapBase: {meta['map_image_base']}, ASLR: {meta['aslr_relocated']})"
    )
    lines.append(
        f"Map: {meta['map_path']} ({meta['map_symbols_loaded']:,} symbols [{meta['map_format']}] "
        f"in {meta['map_parse_seconds']:.3f}s) | CallSiteVerify: {meta['call_site_validation']}"
    )
    lines.append(
        f"Sampling: {meta['hz']:g} Hz for {meta['actual_duration_s']:.2f}s (target {meta['requested_duration_s']:g}s) | "
        f"Active samples: {meta['total_samples_active']:,} "
        f"(Main: {meta['total_samples_main_thread']:,}, Total all threads: {meta['total_samples_all_threads']:,}, "
        f"Filtered idle workers: {meta['filtered_idle_worker_samples']:,})"
    )
    if "sandbox_close" in meta:
        sc = meta["sandbox_close"]
        lines.append(f"Sandbox shutdown: method={sc.get('method')} exit_code={sc.get('exit_code')}")
    lines.append("")

    # 1. Subsystem Breakdown
    lines.append("1. SUBSYSTEM BREAKDOWN")
    lines.append("-" * 108)
    lines.append(f"{'Subsystem':<28} {'Self %':>8} {'Self #':>8} {'Incl %':>8} {'Incl #':>8}  Self Bar")
    lines.append("-" * 108)
    for row in report["subsystem_breakdown"]:
        lines.append(
            f"{row['subsystem']:<28} {row['self_pct']:>7.2f}% {row['self_samples']:>8,} "
            f"{row['inclusive_pct']:>7.2f}% {row['inclusive_samples']:>8,}  [{_bar(row['self_pct'])}]"
        )
    lines.append("")

    # 2. Top Self-Time Hot Functions
    lines.append(f"2. TOP {top_n} SELF-TIME HOT FUNCTIONS")
    lines.append("-" * 108)
    lines.append(f"{'#':>3} {'Self %':>8} {'Count':>7}  {'Unit / Module':<24} {'Subsystem':<24} Symbol")
    lines.append("-" * 108)
    for row in report["top_self_time"][:top_n]:
        lines.append(
            f"{row['rank']:>3} {row['pct']:>7.2f}% {row['samples']:>7,}  "
            f"{_truncate(row['unit'], 24):<24} {_truncate(row['subsystem'], 24):<24} "
            f"{_truncate(row['symbol'], 44)}"
        )
    lines.append("")

    # 3. Top Inclusive Stack Hot Functions
    lines.append(f"3. TOP {top_n} INCLUSIVE STACK HOT FUNCTIONS")
    lines.append("-" * 108)
    lines.append(f"{'#':>3} {'Incl %':>8} {'Count':>7}  {'Unit / Module':<24} {'Subsystem':<24} Symbol")
    lines.append("-" * 108)
    for row in report["top_inclusive_stack"][:top_n]:
        lines.append(
            f"{row['rank']:>3} {row['pct']:>7.2f}% {row['samples']:>7,}  "
            f"{_truncate(row['unit'], 24):<24} {_truncate(row['subsystem'], 24):<24} "
            f"{_truncate(row['symbol'], 44)}"
        )
    lines.append("")

    # 4. Phase Timeline
    bsec = meta["bucket_seconds"]
    lines.append(f"4. PHASE TIMELINE ({bsec:g}s BUCKETS)")
    lines.append("-" * 108)
    lines.append(f"{'Window':<12} {'Smpl':>6}  {'Dominant Subsystem':<32} Top Hot Functions")
    lines.append("-" * 108)
    for b in report["phase_timeline"]:
        win = f"{b['t_start_s']:>4.1f}-{b['t_end_s']:<4.1f}s"
        dom = f"{b['dominant_subsystem']} ({b['dominant_subsystem_pct']:.0f}%)"
        top_str = ", ".join(
            f"{f['unit']}:{_truncate(f['symbol'], 26)} ({f['pct']:.0f}%)"
            for f in b["top_functions"][:2]
        )
        lines.append(f"{win:<12} {b['samples']:>6,}  {_truncate(dom, 32):<32} {top_str}")
    lines.append("")

    # 5. Thread Summary
    if report["threads"]:
        lines.append("5. THREAD SUMMARY")
        lines.append("-" * 108)
        lines.append(f"{'TID':>8} {'Role':<7} {'CPU ms':>9} {'Smpl':>7} {'IdleWt':>7}  {'Top Unit':<22} Top Symbol")
        lines.append("-" * 108)
        for th in report["threads"][:20]:
            lines.append(
                f"{th['tid']:>8} {th['role']:<7} {th['cpu_time_ms']:>9.1f} "
                f"{th['samples']:>7,} {th['idle_wait_samples']:>7,}  "
                f"{_truncate(th['top_unit'], 22):<22} {_truncate(th['top_symbol'], 34)} ({th['top_pct']:.0f}%)"
            )
        lines.append("")

    lines.append(sep)
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Synthetic Self-Test (Zero GUI Launch!)
# ---------------------------------------------------------------------------

def run_self_test(map_path: Path, exe_path: Path | None) -> int:
    # Verify Windows x86_64 CONTEXT ABI offsets
    assert ctypes.sizeof(CONTEXT64) == 1232, f"CONTEXT64 size={ctypes.sizeof(CONTEXT64)}, expected 1232"
    assert CONTEXT64.ContextFlags.offset == 0x30
    assert CONTEXT64.Rsp.offset == 0x98
    assert CONTEXT64.Rbp.offset == 0xA0
    assert CONTEXT64.Rip.offset == 0xF8
    _raw_ctx, aligned_ctx = _alloc_aligned_context64()
    assert (ctypes.addressof(aligned_ctx) & 15) == 0, "CONTEXT64 must be 16-byte aligned"
    print("[self-test] CONTEXT64 ABI layout OK (size=1232, Rip=0xF8, Rsp=0x98, Rbp=0xA0, 16-byte aligned)")

    print(f"[self-test] Loading map file: {map_path}")
    if not map_path.is_file():
        print(f"[self-test] FAIL: map file not found: {map_path}", file=sys.stderr)
        return 1

    symtab = SymbolTable.from_map_file(map_path)
    print(
        f"[self-test] Parsed {len(symtab):,} symbols across {symtab.unique_units} units "
        f"(format={symtab.fmt}, ImageBase=0x{symtab.image_base:016X}, "
        f".text RVA=0x{symtab.text_start_rva:X}..0x{symtab.text_end_rva:X}) "
        f"in {symtab.parse_seconds:.3f}s"
    )
    assert len(symtab) > 20_000, f"Expected >20k symbols, got {len(symtab)}"
    assert symtab.image_base == DEFAULT_IMAGE_BASE, f"Unexpected ImageBase: 0x{symtab.image_base:X}"

    # Verify native ImageBase lookup AND ASLR-relocated lookup across diverse subsystems
    aslr_base = 0x00007FF612340000
    probe_units = [
        ("XScriptBytecodeVM", "Script VM / FFI"),
        ("OSWOpenGL", "OpenGL / Driver"),
        ("XTerrain", "Renderer / Terrain / LOD"),
        ("XSound", "Audio / OpenAL"),
        ("OSWSerializer", "Serializer / VFS"),
        ("XPath", "Simulation / Pathfinding"),
        ("WinMain", "LCL / Win32 Message Loop"),
        ("XCrashGuard", "SEH / Unwind / ntdll"),
    ]
    probe_syms: list[ResolvedSymbol] = []
    unit_to_idx: dict[str, int] = {}
    for idx, u in enumerate(symtab.units):
        if u not in unit_to_idx and "_$$_fin$" not in symtab.names[idx].lower():
            unit_to_idx[u] = idx

    # Verify SEH finally classification & non-false-positive on 'CloseHandle'
    assert classify_subsystem("OSWOpenGL", "oswopengl$_$glvendor$$tglvendor_$$_fin$00000251") == "SEH / Unwind / ntdll"
    assert classify_subsystem("OSWFileStream", "OSWFILESTREAM$_$TSTREAM_$__$$_CLOSEHANDLE") == "Serializer / VFS"

    print("[self-test] Verifying native & ASLR symbol lookups + subsystem classification:")
    for target_unit, expected_subsys in probe_units:
        idx = unit_to_idx.get(target_unit)
        assert idx is not None, f"Unit {target_unit} not found in map!"
        rva = symtab.rvas[idx]
        # Probe +4 bytes inside function if large enough
        probe_offset = 4 if (symtab.ends[idx] - rva) > 4 else 0
        probe_rva = rva + probe_offset

        s_native = symtab.resolve_va(symtab.image_base + probe_rva, runtime_base=symtab.image_base)
        s_aslr = symtab.resolve_va(aslr_base + probe_rva, runtime_base=aslr_base)
        assert s_native is not None and s_aslr is not None, f"Lookup failed for {target_unit}"
        assert s_native.raw_name == s_aslr.raw_name, "Native vs ASLR symbol mismatch!"
        assert s_native.offset_in_sym == probe_offset
        assert s_native.subsystem == expected_subsys, (
            f"Subsystem mismatch for {target_unit}: got {s_native.subsystem!r}, expected {expected_subsys!r}"
        )
        probe_syms.append(s_aslr)
        print(
            f"  OK  {target_unit:<20} RVA=0x{probe_rva:06X} -> "
            f"{_truncate(s_aslr.pretty_name, 38):<38} [{s_aslr.subsystem}]"
        )

    # Verify GNU ld synthetic map parser
    synthetic_ld = b"""
Linker script and memory map

.text           0x0000000100001000    0x300
 .text.startup  0x0000000100001000    0x100 build/WinMain.o
                0x0000000100001000                WINMAIN_$$_RUNLOOP
 .text.hot      0x0000000100001100    0x200 build/XPath.o
                0x0000000100001100                XPATH$_$TXPATHFINDER_$__$$_FINDPATH$LONGINT
.data           0x0000000100002000    0x100
"""
    ld_tab = SymbolTable.from_map_bytes(synthetic_ld, source_path="<synthetic-gnu-ld>")
    assert ld_tab.fmt == "gnu-ld" and len(ld_tab) == 2
    ld_hit = ld_tab.resolve_va(0x7FF700001140, runtime_base=0x7FF700000000)
    assert ld_hit is not None and ld_hit.unit == "XPath" and ld_hit.subsystem == "Simulation / Pathfinding"
    print(f"[self-test] GNU ld map parser OK: resolved -> {ld_hit.unit}:{ld_hit.pretty_name} [{ld_hit.subsystem}]")

    # Verify PE .text call-site validator if exe exists on disk
    call_val = PETextCallValidator.from_pe_file(exe_path) if (exe_path and exe_path.is_file()) else None
    if call_val is not None:
        print(
            f"[self-test] PE .text call-site validator loaded: "
            f"RVA=0x{call_val.text_rva:X}, size={len(call_val.text_bytes):,} bytes"
        )
    else:
        print("[self-test] PE .text validator skipped (exe not present at default path)")

    # Verify PE export resolver on ntdll.dll (read-only on Windows)
    if os.name == "nt":
        ntdll_path = Path(os.environ.get("SystemRoot", r"C:\Windows")) / "System32" / "ntdll.dll"
        if ntdll_path.is_file():
            exp = PEExportResolver()
            tbl = exp._load_exports(str(ntdll_path))
            assert tbl is not None and len(tbl[0]) > 500, "Failed to parse ntdll.dll exports"
            print(f"[self-test] PE Export Table parser OK: ntdll.dll ({len(tbl[0]):,} exports loaded)")

    # Verify synthetic end-to-end aggregation, timeline, text report, and JSON serialization
    mods = [
        ModuleInfo(name="cossacks64.exe", path=str(exe_path or ""), base=aslr_base, size=0x01000000),
        ModuleInfo(name="ntdll.dll", path="", base=0x00007FFA00000000, size=0x00200000),
        ModuleInfo(name="nvoglv64.dll", path="", base=0x00007FF900000000, size=0x02000000),
    ]
    resolver = AddressResolver(symtab, mods, exe_module=mods[0], call_validator=call_val)
    agg = ProfileAggregator(bucket_seconds=2.0)
    agg.main_tid = 1001
    agg.thread_cpu_ms = {1001: 4820.5, 1002: 320.0, 1003: 0.0}

    nv_sym = ResolvedSymbol(
        va=0x00007FF900051234, rva=0x51234, module="nvoglv64.dll", unit="nvoglv64.dll",
        raw_name="nvoglv64.dll!DrvSwapBuffers", pretty_name="nvoglv64.dll!DrvSwapBuffers",
        offset_in_sym=0x14, subsystem="OpenGL / Driver",
    )
    idle_sym = ResolvedSymbol(
        va=0x00007FFA0009ABCD, rva=0x9ABCD, module="ntdll.dll", unit="ntdll.dll",
        raw_name="ntdll.dll!NtWaitForWorkViaWorkerFactory",
        pretty_name="ntdll.dll!NtWaitForWorkViaWorkerFactory",
        offset_in_sym=0x14, subsystem="SEH / Unwind / ntdll",
    )

    # Simulate 6 seconds of boot/render/script samples across 3 threads
    for step in range(300):
        t_s = step * 0.02
        if t_s < 2.0:
            s = probe_syms[4]  # Serializer / VFS
            stack = [probe_syms[6]]
        elif t_s < 4.0:
            s = probe_syms[0] if (step % 2 == 0) else probe_syms[5]  # Script VM + Pathfinding
            stack = [probe_syms[0], probe_syms[6]]
        else:
            s = probe_syms[2] if (step % 3 != 0) else nv_sym  # Renderer + OpenGL driver
            stack = [probe_syms[2], probe_syms[6]]
        agg.add_sample(SampleRecord(t_s, 1001, True, False, s, stack))
        if step % 10 == 0:
            agg.add_sample(SampleRecord(t_s, 1002, False, False, probe_syms[3], []))  # Active OpenAL worker
        if step % 5 == 0:
            agg.add_sample(SampleRecord(t_s, 1003, False, True, idle_sym, []))  # Idle OS worker

    rep = agg.build_report_data(
        pid=0,
        mode="self-test-synthetic",
        hz=50.0,
        requested_duration_s=6.0,
        actual_duration_s=6.0,
        resolver=resolver,
        top_n=10,
    )
    assert rep["meta"]["total_samples_active"] == 330
    assert rep["meta"]["filtered_idle_worker_samples"] == 60
    assert len(rep["phase_timeline"]) == 3
    assert rep["phase_timeline"][0]["dominant_subsystem"] == "Serializer / VFS"
    json_blob = json.dumps(rep, indent=2)
    assert len(json_blob) > 1000
    text = format_text_report(rep, top_n=10)
    print("\n" + text)
    print(f"[self-test] ALL CHECKS PASSED (JSON payload: {len(json_blob):,} bytes)")
    return 0


# ---------------------------------------------------------------------------
# CLI Entry Point
# ---------------------------------------------------------------------------

def build_arg_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="profile_win64_perf.py",
        description=(
            "Zero-overhead Win64 live CPU sampling profiler for Cossacks 3 (cossacks64.exe). "
            "Resolves RIP + stack backtrace samples against `.local/build_win64/exe/cossacks64.map`."
        ),
    )
    target = p.add_mutually_exclusive_group(required=True)
    target.add_argument(
        "--pid",
        type=int,
        help="Attach read-only to an already-running process PID (NEVER closes or kills it).",
    )
    target.add_argument(
        "--process-name",
        type=str,
        help="Attach read-only to a running process by executable name (e.g. cossacks64.exe).",
    )
    target.add_argument(
        "--launch-sandbox",
        action="store_true",
        help="Silently launch .local/sandbox_win64/cossacks64.exe with SetErrorMode, sample boot+menu, then WM_CLOSE.",
    )
    target.add_argument(
        "--self-test",
        action="store_true",
        help="Run offline self-test verifying .map parsing, ASLR lookups, and synthetic report aggregation.",
    )

    p.add_argument(
        "--hz",
        type=float,
        default=50.0,
        help="Sampling frequency in Hz (default: 50).",
    )
    p.add_argument(
        "--duration",
        type=float,
        default=None,
        help="Sampling duration in seconds (default: 10 for --pid, 20 for --launch-sandbox).",
    )
    p.add_argument(
        "--bucket-seconds",
        type=float,
        default=2.0,
        help="Phase timeline bucket size in seconds (default: 2.0).",
    )
    p.add_argument(
        "--stack-bytes",
        type=int,
        default=8192,
        help="Stack bytes to snapshot per sample for inclusive backtraces (default: 8192).",
    )
    p.add_argument(
        "--max-frames",
        type=int,
        default=32,
        help="Maximum inclusive stack frames extracted per sample (default: 32).",
    )
    p.add_argument(
        "--main-only",
        action="store_true",
        help="Sample only the main thread instead of main + worker threads.",
    )
    p.add_argument(
        "--include-idle-workers",
        action="store_true",
        help="Include idle OS wait worker thread samples in Top-25/Subsystem percentages.",
    )
    p.add_argument(
        "--map",
        type=Path,
        default=DEFAULT_MAP_PATH,
        help=f"Path to cossacks64.map (default: {DEFAULT_MAP_PATH}).",
    )
    p.add_argument(
        "--exe",
        type=Path,
        default=DEFAULT_EXE_PATH,
        help=f"Optional exe path for PE .text call-site verification (default: {DEFAULT_EXE_PATH}).",
    )
    p.add_argument(
        "--sandbox-exe",
        type=Path,
        default=DEFAULT_SANDBOX_EXE,
        help=f"Sandbox executable path for --launch-sandbox (default: {DEFAULT_SANDBOX_EXE}).",
    )
    p.add_argument(
        "--top",
        type=int,
        default=25,
        help="Number of top functions to display (default: 25).",
    )
    p.add_argument(
        "--json",
        dest="json_out",
        type=str,
        default=None,
        help="Optional output path for JSON report (use '-' to print JSON to stdout).",
    )
    p.add_argument(
        "--raw-symbols",
        action="store_true",
        help="Display raw mangled linker symbol names instead of demangled names.",
    )
    p.add_argument(
        "--quiet",
        action="store_true",
        help="Suppress stderr status messages during sampling.",
    )
    return p


def main(argv: list[str] | None = None) -> int:
    parser = build_arg_parser()
    args = parser.parse_args(argv)

    if args.self_test:
        return run_self_test(args.map, args.exe)

    if os.name != "nt":
        print("Error: Live Win64 profiling requires Windows.", file=sys.stderr)
        return 2

    if not args.map.is_file():
        print(f"Error: Map file not found: {args.map}", file=sys.stderr)
        return 2

    if not args.quiet:
        print(f"[profile] Parsing map file {args.map} ...", file=sys.stderr, flush=True)
    symtab = SymbolTable.from_map_file(args.map)
    if not args.quiet:
        print(
            f"[profile] Loaded {len(symtab):,} symbols ({symtab.unique_units} units, "
            f"ImageBase=0x{symtab.image_base:016X}) in {symtab.parse_seconds:.3f}s",
            file=sys.stderr,
            flush=True,
        )

    exe_for_validator = args.sandbox_exe if args.launch_sandbox and args.sandbox_exe.is_file() else args.exe
    call_validator = PETextCallValidator.from_pe_file(exe_for_validator) if exe_for_validator else None
    resolver = AddressResolver(symtab, modules=[], exe_module=None, call_validator=call_validator)

    extra_meta: dict[str, Any] = {}
    launched_proc: subprocess.Popen[Any] | None = None

    if args.launch_sandbox:
        duration_s = 20.0 if args.duration is None else args.duration
        mode = "launch-sandbox"
        sb_exe = args.sandbox_exe.resolve()
        if not sb_exe.is_file():
            print(f"Error: Sandbox executable not found: {sb_exe}", file=sys.stderr)
            return 2
        with _SilentErrorMode(True):
            launched_proc = subprocess.Popen(
                [str(sb_exe)],
                cwd=str(sb_exe.parent),
                creationflags=CREATE_NEW_PROCESS_GROUP,
            )
        pid = int(launched_proc.pid)
        if not args.quiet:
            print(f"[profile] Launched sandbox {sb_exe} (PID={pid})", file=sys.stderr, flush=True)
        # Brief 25ms pause so loader maps primary image before first EnumProcessModulesEx
        time.sleep(0.025)
    elif args.process_name:
        duration_s = 10.0 if args.duration is None else args.duration
        mode = "attach-readonly"
        pids = find_pids_by_name(args.process_name)
        if not pids:
            print(f"Error: No running process found matching {args.process_name!r}.", file=sys.stderr)
            return 1
        if len(pids) > 1:
            print(
                f"Error: Multiple PIDs found for {args.process_name!r}: {pids}. Specify --pid explicitly.",
                file=sys.stderr,
            )
            return 1
        pid = pids[0]
    else:
        duration_s = 10.0 if args.duration is None else args.duration
        mode = "attach-readonly"
        pid = int(args.pid)

    try:
        agg, actual_duration = sample_live_process(
            pid=pid,
            resolver=resolver,
            hz=args.hz,
            duration_s=duration_s,
            stack_bytes=args.stack_bytes,
            max_frames=args.max_frames,
            main_only=args.main_only,
            bucket_seconds=args.bucket_seconds,
            include_idle_workers=args.include_idle_workers,
            raw_symbols=args.raw_symbols,
            quiet=args.quiet,
        )
    finally:
        if launched_proc is not None:
            close_res = graceful_close_sandbox(launched_proc, pid)
            extra_meta["sandbox_close"] = close_res
            if not args.quiet:
                print(
                    f"[profile] Sandbox PID={pid} closed via {close_res['method']} "
                    f"(exit_code={close_res.get('exit_code')})",
                    file=sys.stderr,
                    flush=True,
                )

    report = agg.build_report_data(
        pid=pid,
        mode=mode,
        hz=args.hz,
        requested_duration_s=duration_s,
        actual_duration_s=actual_duration,
        resolver=resolver,
        top_n=args.top,
        extra_meta=extra_meta,
    )

    if args.json_out == "-":
        print(json.dumps(report, indent=2))
    else:
        print(format_text_report(report, top_n=args.top))
        if args.json_out:
            out_path = Path(args.json_out)
            out_path.parent.mkdir(parents=True, exist_ok=True)
            out_path.write_text(json.dumps(report, indent=2), encoding="utf-8")
            if not args.quiet:
                print(f"[profile] Wrote JSON report to {out_path}", file=sys.stderr)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
