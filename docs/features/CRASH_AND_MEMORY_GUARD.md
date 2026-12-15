# Crash Diagnostics & 64-bit Memory Telemetry Guard (`XCrashGuard`)

**Unit:** [`src/engine_ext/XCrashGuard.pas`](../../src/engine_ext/XCrashGuard.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Delphi 7 (`DCC32.EXE`, `i386-win32`)  
**Static Import Footprint:** `kernel32.dll` / standard RTL only (**zero** hard import dependency on `dbghelp.dll` or `psapi.dll`)

---

## 1. Overview

`XCrashGuard` provides production-grade crash capture, stack backtracing, optional MiniDump creation, and 64-bit memory telemetry for the Act 2 Cossacks 3 engine modernization:

1. **Dual-Layer Crash Interception**
   - **Vectored Exception Handler (`AddVectoredExceptionHandler`)** catches fatal hardware/OS faults (`EXCEPTION_ACCESS_VIOLATION`, `EXCEPTION_STACK_OVERFLOW`, `EXCEPTION_INT_DIVIDE_BY_ZERO`, `EXCEPTION_ILLEGAL_INSTRUCTION`, `STATUS_HEAP_CORRUPTION`, `STATUS_STACK_BUFFER_OVERRUN`, etc.) immediately — including stack overflows that terminate before structured exception handling can unwind.
   - **Unhandled Exception Filter (`SetUnhandledExceptionFilter`)** acts as a last-chance safety net if an unhandled exception bypasses first-chance VEH filtering.
   - **Thread-Safe Re-Entrancy Guard & Deduplication** prevents recursive fault loops (via lock-free `AtomicCompareExchange32`) and deduplicates exceptions flowing from VEH into UEF within the same fault event.
   - **Stack Guarantee (`SetThreadStackGuarantee`)** reserves 32 KiB (Win64) / 16 KiB (Win32) on the installing thread so stack-overflow reporting has safe headroom.

2. **Rich Human-Readable Crash Reports (`logs/crash_YYYYMMDD_HHMMSS.txt`)**
   - Architecture (`x86_64` vs `i386`), compiler tag, pointer width, true OS version (via `ntdll!RtlGetVersion`, avoiding `GetVersionEx` manifest spoofing), PID/TID, local & UTC ISO timestamps, and 64-bit monotonic uptime (`GetTickCount64`).
   - Exact exception code + symbolic name, exception flags, faulting instruction (`RIP`/`EIP`) with resolved module + RVA, and access-violation direction (`READ`/`WRITE`/`DEP_EXECUTE`) + target fault address.
   - Full CPU register dump:
     - **Win64 (`x86_64`):** `RAX..R15`, `RIP`, `EFlags`, `MXCSR`, `CS/DS/ES/FS/GS/SS`
     - **Win32 (`i386`):** `EAX..ESP`, `EIP`, `EFlags`, `CS/DS/ES/FS/GS/SS`
   - Best-effort stack trace via dynamic `kernel32!RtlCaptureStackBackTrace` with module base + RVA resolution via dynamic `kernel32!GetModuleHandleExA` (`GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS or GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT`) and `VirtualQuery` fallback.
   - Complete 64-bit memory telemetry snapshot at crash time.

3. **Optional MiniDump Generation (`logs/crash_YYYYMMDD_HHMMSS.dmp`)**
   - Dynamically loads `dbghelp.dll` (`MiniDumpWriteDump`) only when a crash occurs and `WriteMiniDump = True`.
   - Zero load-time dependency on `dbghelp.dll`: if `dbghelp.dll` is absent, the text crash report is still written cleanly.
   - Uses exact Microsoft `pshpack4` ABI layout for `MINIDUMP_EXCEPTION_INFORMATION` (`16` bytes on Win64, `12` bytes on Win32).

4. **64-bit Memory Telemetry (`TMemoryTelemetry`)**
   - Uses `GlobalMemoryStatusEx` (`64`-byte `MEMORYSTATUSEX`) and `K32GetProcessMemoryInfo` / `psapi!GetProcessMemoryInfo` (`PROCESS_MEMORY_COUNTERS_EX`: `80` bytes on Win64, `44` bytes on Win32).
   - Stores all byte counters in 64-bit `UInt64` (native `QWord` on FPC Win64; 64-bit `Int64` alias on Delphi 7) — operates cleanly past 4 GiB, 16 GiB, and 128 TiB virtual address spaces with zero 32-bit overflow.
   - Tracks high-water marks (`TrackedPeakWorkingSetBytes`, `TrackedPeakPrivateBytes`), evaluates configurable soft and critical memory warning thresholds (`mwlNormal`, `mwlSoftWarning`, `mwlCritical`), and supports a warning callback (`TMemoryWarningCallback`).

---

## 2. Architecture & Dynamic API Resolution

All modern Win32/Win64 APIs missing from Delphi 7's 2002 `Windows.pas` or optional at runtime are resolved dynamically via `GetModuleHandleA` / `LoadLibraryA` + `GetProcAddress`:

| API | Primary DLL | Fallback | Purpose |
|---|---|---|---|
| `AddVectoredExceptionHandler` | `kernel32.dll` | — | First-chance fatal crash capture |
| `RemoveVectoredExceptionHandler` | `kernel32.dll` | — | Clean shutdown / uninstall |
| `SetUnhandledExceptionFilter` | `kernel32.dll` | — | Last-chance unhandled crash capture |
| `SetThreadStackGuarantee` | `kernel32.dll` | — | Stack-overflow reporting headroom |
| `GlobalMemoryStatusEx` | `kernel32.dll` | — | 64-bit physical/pagefile/virtual RAM |
| `K32GetProcessMemoryInfo` | `kernel32.dll` | `psapi.dll!GetProcessMemoryInfo` | 64-bit process working set & private commit |
| `RtlCaptureStackBackTrace` | `kernel32.dll` | `ntdll.dll` | Native stack walk |
| `GetModuleHandleExA` | `kernel32.dll` | `VirtualQuery` | Address → module base + RVA without refcount leak |
| `GetTickCount64` | `kernel32.dll` | `kernel32.dll!GetTickCount` | Wrap-free process uptime |
| `RtlGetVersion` | `ntdll.dll` | `GetVersionExA` | Accurate Windows 10/11 build number |
| `MiniDumpWriteDump` | `dbghelp.dll` (on demand) | Skipped cleanly | Optional `.dmp` crash dump |

### Compiler Portability Notes
- `{$MODE DELPHI}`, `{$H+}`, and `{$W+}` (`$STACKFRAMES ON`) are enabled so `RtlCaptureStackBackTrace` captures full call chains reliably on both Win64 (unwind tables) and Delphi 7 Win32 (EBP frame chain).
- `UInt64`, `PtrUInt`, and `PExceptionPointers` are conditionally aliased under Delphi 7 (`{$IFNDEF FPC}` + `{$IF not Declared(...)}`) without colliding with FPC 3.2.2 or newer Delphi RTLs.
- All crash-time formatting uses locale-independent custom `UInt64ToStrSafe`, `Hex64`, `Hex32`, and `HexPtr` routines and direct `CreateFileA`/`WriteFile` I/O.

---

## 3. Public API Quick Reference

### Lifecycle & Configuration
- `DefaultCrashGuardConfig: TCrashGuardConfig` — sensible defaults (`LogDirectory = 'logs'`, `EnableVectoredHandler = True`, `EnableUnhandledFilter = True`, `WriteMiniDump = True`, soft/critical memory thresholds: `4 GiB` / `8 GiB` on Win64, `1.5 GiB` / `1.76 GiB` on Win32).
- `InstallCrashGuard: Boolean` / `InstallCrashGuard(const Config: TCrashGuardConfig): Boolean`
- `UninstallCrashGuard`
- `IsCrashGuardInstalled: Boolean`
- `GetCrashGuardConfig: TCrashGuardConfig`

### 64-bit Memory Telemetry
- `GetMemoryTelemetry: TMemoryTelemetry`
- `SetMemoryWarningThresholds(SoftBytes, CriticalBytes: UInt64)`
- `SetMemoryWarningCallback(Callback: TMemoryWarningCallback)`
- `CheckMemoryPressure(out Telemetry: TMemoryTelemetry): TMemoryWarningLevel`
- `ResetPeakMemoryTracking`
- `FormatByteSize(Bytes: UInt64): string`
- `FormatMemoryTelemetry(const Telemetry: TMemoryTelemetry): string`
- `MemoryWarningLevelToStr(Level: TMemoryWarningLevel): string`

### Stack Backtrace & Crash Reporting
- `CaptureCurrentStackTrace(SkipFrames: Cardinal = 0; MaxFrames: Cardinal = 32): TStackTraceSnapshot`
- `ResolveAddressToModule(Address: PtrUInt; out Frame: TStackFrameInfo): Boolean`
- `FormatStackTrace(const Trace: TStackTraceSnapshot): string`
- `FormatCrashReport(ExceptionInfo: PExceptionPointers; const TriggerSource: string; const Trace: TStackTraceSnapshot; const Telemetry: TMemoryTelemetry): string`
- `WriteCrashReportToFile(const ReportText: string; out OutFilePath: string; const CustomDir: string = ''): Boolean`
- `WriteMiniDumpFile(ExceptionInfo: PExceptionPointers; const DumpFilePath: string; DumpType: DWORD = cMiniDumpNormal): Boolean`
- `WriteDiagnosticSnapshot(const Reason: string; out OutFilePath: string): Boolean`
- `GetLastCrashReportPath: string` / `GetLastMiniDumpPath: string`

### Diagnostics & Self-Test
- `GetProcessUptimeMs: UInt64`
- `GetOSVersionString: string`
- `GetExceptionCodeName(Code: DWORD): string`
- `IsFatalExceptionCode(Code: DWORD): Boolean`
- `RunCrashGuardSelfTest(out SummaryReport: string; const TempLogDir: string = ''): Boolean`

---

## 4. Integration Example

```pascal
uses
  XCrashGuard;

procedure OnMemoryWarning(const Telemetry: TMemoryTelemetry);
var
  SnapPath: string;
begin
  if Telemetry.WarningLevel = mwlCritical then
    WriteDiagnosticSnapshot('CriticalMemoryPressure', SnapPath);
end;

procedure InitEngineDiagnostics;
var
  Cfg: TCrashGuardConfig;
begin
  Cfg := DefaultCrashGuardConfig;
  Cfg.LogDirectory := 'logs';
  Cfg.AppName := 'Cossacks 3';
  Cfg.AppVersion := 'Act2-Win64';
  Cfg.WriteMiniDump := True;
  Cfg.SoftMemoryWarningBytes := UInt64(6) * 1024 * 1024 * 1024;      // 6 GiB
  Cfg.CriticalMemoryWarningBytes := UInt64(10) * 1024 * 1024 * 1024; // 10 GiB

  SetMemoryWarningCallback(@OnMemoryWarning);
  InstallCrashGuard(Cfg);
end;
```

Call `CheckMemoryPressure(Telemetry)` periodically (e.g., once every few seconds or on scene transitions) to track working-set high-water marks and trigger callbacks before out-of-memory conditions occur. Call `UninstallCrashGuard` during orderly engine shutdown (the unit's `finalization` section also cleans up automatically).

---

## 5. Sample Win64 Crash Report Output

```text
==============================================================================
  COSSACKS 3 ENGINE - CRASH & DIAGNOSTICS REPORT (XCrashGuard 1.0.0)
==============================================================================

[SYSTEM & PROCESS]
Application        : Cossacks 3 SelfTest Act2-A19
Executable         : ...\test_crash_guard_win64.exe
Architecture       : x86_64 (64-bit)
Compiler           : FPC 3.2.2
OS Version         : Windows 10.0.19045 (Build 19045)
Process ID (PID)   : 3948
Thread ID (TID)    : 13128
Local Time         : 2026-12-15 03:35:54.277 (Local)
UTC Time           : 2026-12-15 03:35:54.277 (UTC)
Process Uptime     : 0:00:00.000 (0 ms)
Trigger Source     : VectoredExceptionHandler

[EXCEPTION]
Exception Code     : 0xC0000005 (EXCEPTION_ACCESS_VIOLATION)
Exception Flags    : 0x00000000
Faulting IP (RIP)  : 0x00000001000017A5 (test_crash_guard_win64.exe + 0x00000000000017A5)
Fault Access Type  : WRITE
Fault Address      : 0x0000000000000100
Parameters (2)     : [0]=0x0000000000000001, [1]=0x0000000000000100

[CPU REGISTERS (x86_64)]
  RAX = 0x0000000000000100   RBX = 0x000000000008BDD4
  ...
  R14 = 0x0000000000000000   R15 = 0x0000000000000000
  RIP = 0x00000001000017A5   EFL = 0x00010246   MXCSR = 0x00001900
  CS  = 0x0033  DS = 0x002B  ES = 0x002B  FS = 0x0053  GS = 0x002B  SS = 0x002B

[STACK BACKTRACE]
Capture Source     : RtlCaptureStackBackTrace (5 frames)
  #00  0x00000001000017A5  test_crash_guard_win64.exe + 0x00000000000017A5  [...]
  ...

[MEMORY TELEMETRY (64-BIT)]
Status             : NORMAL
System Memory Load : 73%
Physical RAM Total : 15.93 GiB (17105719296 bytes)
Physical RAM Avail : 4.27 GiB (4586545152 bytes)
Virtual Addr Total : 127.99 TiB (140737488224256 bytes)
Working Set        : 5.37 MiB
Peak Working Set   : 5.38 MiB
...
MiniDump           : ...\crash_20261215_033554_01.dmp
```

---

## 6. Verification Summary

Verified with both toolchains on Windows 10 x64 (`Build 19045`):

| Verification Check | FPC 3.2.2 (`x86_64-win64`) | Delphi 7.1 (`DCC32.EXE`, `i386-win32`) |
|---|---|---|
| Compilation (`-vw` / `-W+ -H+`) | **PASS** (0 errors, 0 warnings) | **PASS** (0 errors, 0 warnings, 0 hints) |
| ABI struct sizes (`MEMORYSTATUSEX`, `PROCESS_MEMORY_COUNTERS_EX`, `MINIDUMP_EXCEPTION_INFORMATION`) | **PASS** (`64`, `80`, `16`) | **PASS** (`64`, `44`, `12`) |
| `GetMemoryTelemetry` + `>16 GiB` `UInt64` threshold & soft/critical triggers | **PASS** | **PASS** |
| `CaptureCurrentStackTrace` (`RtlCaptureStackBackTrace` + `GetModuleHandleExA` RVA) | **PASS** (7 frames resolved) | **PASS** (5 frames resolved) |
| Live VEH capture of controlled `ACCESS_VIOLATION` (`0xC0000005`) | **PASS** | **PASS** |
| Dynamic `dbghelp.dll` MiniDump (`MDMP` magic verified) | **PASS** (`34 252` bytes) | **PASS** (`21 505` bytes) |
| Zero static PE import of `dbghelp.dll` / `psapi.dll` | **PASS** | **PASS** |
