unit PsAPI;

{$IFDEF FPC}
{$MODE DELPHI}
{$ENDIF}

interface

uses
  Windows, JwaPsApi;

type
  PHMODULE = ^HMODULE;

  _MODULEINFO = JwaPsApi._MODULEINFO;
  MODULEINFO = JwaPsApi.MODULEINFO;
  LPMODULEINFO = JwaPsApi.LPMODULEINFO;
  TModuleInfo = JwaPsApi.TModuleInfo;
  PModuleInfo = JwaPsApi.PModuleInfo;

  _PSAPI_WS_WATCH_INFORMATION = JwaPsApi._PSAPI_WS_WATCH_INFORMATION;
  PSAPI_WS_WATCH_INFORMATION = JwaPsApi.PSAPI_WS_WATCH_INFORMATION;
  PPSAPI_WS_WATCH_INFORMATION = JwaPsApi.PPSAPI_WS_WATCH_INFORMATION;
  TPSAPIWsWatchInformation = JwaPsApi.TPsApiWsWatchInformation;
  PPSAPIWsWatchInformation = JwaPsApi.PPsApiWsWatchInformation;

  _PROCESS_MEMORY_COUNTERS = JwaPsApi._PROCESS_MEMORY_COUNTERS;
  PROCESS_MEMORY_COUNTERS = JwaPsApi.PROCESS_MEMORY_COUNTERS;
  PPROCESS_MEMORY_COUNTERS = JwaPsApi.PPROCESS_MEMORY_COUNTERS;
  TProcessMemoryCounters = JwaPsApi.TProcessMemoryCounters;
  PProcessMemoryCounters = JwaPsApi.PProcessMemoryCounters;

  _PROCESS_MEMORY_COUNTERS_EX = JwaPsApi._PROCESS_MEMORY_COUNTERS_EX;
  PROCESS_MEMORY_COUNTERS_EX = JwaPsApi.PROCESS_MEMORY_COUNTERS_EX;
  PPROCESS_MEMORY_COUNTERS_EX = JwaPsApi.PPROCESS_MEMORY_COUNTERS_EX;
  TProcessMemoryCountersEx = JwaPsApi.TProcessMemoryCountersEx;
  PProcessMemoryCountersEx = PPROCESS_MEMORY_COUNTERS_EX;

  _PERFORMANCE_INFORMATION = JwaPsApi._PERFORMANCE_INFORMATION;
  PERFORMANCE_INFORMATION = JwaPsApi.PERFORMANCE_INFORMATION;
  PPERFORMANCE_INFORMATION = JwaPsApi.PPERFORMANCE_INFORMATION;
  TPerformanceInformation = JwaPsApi.TPerformanceInformation;
  PPerformanceInformation = JwaPsApi.PPerformanceInformation;

  _ENUM_PAGE_FILE_INFORMATION = JwaPsApi._ENUM_PAGE_FILE_INFORMATION;
  ENUM_PAGE_FILE_INFORMATION = JwaPsApi.ENUM_PAGE_FILE_INFORMATION;
  PENUM_PAGE_FILE_INFORMATION = JwaPsApi.PENUM_PAGE_FILE_INFORMATION;
  TEnumPageFileInformation = JwaPsApi.TEnumPageFileInformation;
  PEnumPageFileInformation = JwaPsApi.PEnumPageFileInformation;

  TEnumProcesses = function(lpidProcess: LPDWORD; cb: DWORD; var cbNeeded: DWORD): BOOL; stdcall;
  TEnumProcessModules = function(hProcess: THandle; lphModule: PHMODULE; cb: DWORD;
    var lpcbNeeded: DWORD): BOOL; stdcall;
  TGetModuleBaseNameA = function(hProcess: THandle; hModule: HMODULE;
    lpBaseName: PAnsiChar; nSize: DWORD): DWORD; stdcall;
  TGetModuleBaseNameW = function(hProcess: THandle; hModule: HMODULE;
    lpBaseName: PWideChar; nSize: DWORD): DWORD; stdcall;
  TGetModuleBaseName = TGetModuleBaseNameA;
  TGetModuleFileNameExA = function(hProcess: THandle; hModule: HMODULE;
    lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
  TGetModuleFileNameExW = function(hProcess: THandle; hModule: HMODULE;
    lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
  TGetModuleFileNameEx = TGetModuleFileNameExA;
  TGetModuleInformation = function(hProcess: THandle; hModule: HMODULE;
    lpmodinfo: LPMODULEINFO; cb: DWORD): BOOL; stdcall;
  TEmptyWorkingSet = function(hProcess: THandle): BOOL; stdcall;
  TQueryWorkingSet = function(hProcess: THandle; pv: Pointer; cb: DWORD): BOOL; stdcall;
  TInitializeProcessForWsWatch = function(hProcess: THandle): BOOL; stdcall;
  TGetWsChanges = function(hProcess: THandle; lpWatchInfo: PPSAPI_WS_WATCH_INFORMATION;
    cb: DWORD): BOOL; stdcall;
  TGetMappedFileNameA = function(hProcess: THandle; lpv: Pointer;
    lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
  TGetMappedFileNameW = function(hProcess: THandle; lpv: Pointer;
    lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
  TGetMappedFileName = TGetMappedFileNameA;
  TGetDeviceDriverBaseNameA = function(ImageBase: Pointer; lpBaseName: PAnsiChar;
    nSize: DWORD): DWORD; stdcall;
  TGetDeviceDriverBaseNameW = function(ImageBase: Pointer; lpBaseName: PWideChar;
    nSize: DWORD): DWORD; stdcall;
  TGetDeviceDriverBaseName = TGetDeviceDriverBaseNameA;
  TGetDeviceDriverFileNameA = function(ImageBase: Pointer; lpFileName: PAnsiChar;
    nSize: DWORD): DWORD; stdcall;
  TGetDeviceDriverFileNameW = function(ImageBase: Pointer; lpFileName: PWideChar;
    nSize: DWORD): DWORD; stdcall;
  TGetDeviceDriverFileName = TGetDeviceDriverFileNameA;
  TEnumDeviceDrivers = function(lpImageBase: System.PPointer; cb: DWORD;
    var lpcbNeeded: DWORD): BOOL; stdcall;
  TGetProcessMemoryInfo = function(Process: THandle;
    ppsmemCounters: PPROCESS_MEMORY_COUNTERS; cb: DWORD): BOOL; stdcall;

function EnumProcesses(lpidProcess: LPDWORD; cb: DWORD; var cbNeeded: DWORD): BOOL; stdcall;
function EnumProcessModules(hProcess: THandle; lphModule: PHMODULE; cb: DWORD;
  var lpcbNeeded: DWORD): BOOL; stdcall;
function GetModuleBaseName(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetModuleBaseNameA(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetModuleBaseNameW(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PWideChar; nSize: DWORD): DWORD; stdcall;
function GetModuleFileNameEx(hProcess: THandle; hModule: HMODULE;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetModuleFileNameExA(hProcess: THandle; hModule: HMODULE;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetModuleFileNameExW(hProcess: THandle; hModule: HMODULE;
  lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
function GetModuleInformation(hProcess: THandle; hModule: HMODULE;
  lpmodinfo: LPMODULEINFO; cb: DWORD): BOOL; stdcall; overload;
function GetModuleInformation(hProcess: THandle; hModule: HMODULE;
  var lpmodinfo: MODULEINFO; cb: DWORD): BOOL; stdcall; overload;
function EmptyWorkingSet(hProcess: THandle): BOOL; stdcall;
function QueryWorkingSet(hProcess: THandle; pv: Pointer; cb: DWORD): BOOL; stdcall;
function InitializeProcessForWsWatch(hProcess: THandle): BOOL; stdcall;
function GetWsChanges(hProcess: THandle; lpWatchInfo: PPSAPI_WS_WATCH_INFORMATION;
  cb: DWORD): BOOL; stdcall; overload;
function GetWsChanges(hProcess: THandle; var lpWatchInfo: PSAPI_WS_WATCH_INFORMATION;
  cb: DWORD): BOOL; stdcall; overload;
function GetMappedFileName(hProcess: THandle; lpv: Pointer;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetMappedFileNameA(hProcess: THandle; lpv: Pointer;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
function GetMappedFileNameW(hProcess: THandle; lpv: Pointer;
  lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverBaseName(ImageBase: Pointer; lpBaseName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverBaseNameA(ImageBase: Pointer; lpBaseName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverBaseNameW(ImageBase: Pointer; lpBaseName: PWideChar;
  nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverFileName(ImageBase: Pointer; lpFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverFileNameA(ImageBase: Pointer; lpFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetDeviceDriverFileNameW(ImageBase: Pointer; lpFileName: PWideChar;
  nSize: DWORD): DWORD; stdcall;
function EnumDeviceDrivers(lpImageBase: System.PPointer; cb: DWORD;
  var lpcbNeeded: DWORD): BOOL; stdcall;
function GetProcessMemoryInfo(Process: THandle;
  ppsmemCounters: PPROCESS_MEMORY_COUNTERS; cb: DWORD): BOOL; stdcall; overload;
function GetProcessMemoryInfo(Process: THandle;
  var ppsmemCounters: PROCESS_MEMORY_COUNTERS; cb: DWORD): BOOL; stdcall; overload;
function GetPerformanceInfo(pPerformanceInformation: PPERFORMANCE_INFORMATION;
  cb: DWORD): BOOL; stdcall;
function GetProcessImageFileName(hProcess: THandle; lpImageFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetProcessImageFileNameA(hProcess: THandle; lpImageFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
function GetProcessImageFileNameW(hProcess: THandle; lpImageFileName: PWideChar;
  nSize: DWORD): DWORD; stdcall;

implementation

uses
  JwaWinType;

function EnumProcesses(lpidProcess: LPDWORD; cb: DWORD; var cbNeeded: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.EnumProcesses(lpidProcess, cb, cbNeeded);
end;

function EnumProcessModules(hProcess: THandle; lphModule: PHMODULE; cb: DWORD;
  var lpcbNeeded: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.EnumProcessModules(hProcess, JwaWinType.PHMODULE(lphModule), cb, lpcbNeeded);
end;

function GetModuleBaseName(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleBaseNameA(hProcess, hModule, lpBaseName, nSize);
end;

function GetModuleBaseNameA(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleBaseNameA(hProcess, hModule, lpBaseName, nSize);
end;

function GetModuleBaseNameW(hProcess: THandle; hModule: HMODULE;
  lpBaseName: PWideChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleBaseNameW(hProcess, hModule, lpBaseName, nSize);
end;

function GetModuleFileNameEx(hProcess: THandle; hModule: HMODULE;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleFileNameExA(hProcess, hModule, lpFilename, nSize);
end;

function GetModuleFileNameExA(hProcess: THandle; hModule: HMODULE;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleFileNameExA(hProcess, hModule, lpFilename, nSize);
end;

function GetModuleFileNameExW(hProcess: THandle; hModule: HMODULE;
  lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetModuleFileNameExW(hProcess, hModule, lpFilename, nSize);
end;

function GetModuleInformation(hProcess: THandle; hModule: HMODULE;
  lpmodinfo: LPMODULEINFO; cb: DWORD): BOOL; stdcall;
begin
  if lpmodinfo = nil then
    Result := False
  else
    Result := JwaPsApi.GetModuleInformation(hProcess, hModule, lpmodinfo^, cb);
end;

function GetModuleInformation(hProcess: THandle; hModule: HMODULE;
  var lpmodinfo: MODULEINFO; cb: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.GetModuleInformation(hProcess, hModule, lpmodinfo, cb);
end;

function EmptyWorkingSet(hProcess: THandle): BOOL; stdcall;
begin
  Result := JwaPsApi.EmptyWorkingSet(hProcess);
end;

function QueryWorkingSet(hProcess: THandle; pv: Pointer; cb: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.QueryWorkingSet(hProcess, pv, cb);
end;

function InitializeProcessForWsWatch(hProcess: THandle): BOOL; stdcall;
begin
  Result := JwaPsApi.InitializeProcessForWsWatch(hProcess);
end;

function GetWsChanges(hProcess: THandle; lpWatchInfo: PPSAPI_WS_WATCH_INFORMATION;
  cb: DWORD): BOOL; stdcall;
begin
  if lpWatchInfo = nil then
    Result := False
  else
    Result := JwaPsApi.GetWsChanges(hProcess, lpWatchInfo^, cb);
end;

function GetWsChanges(hProcess: THandle; var lpWatchInfo: PSAPI_WS_WATCH_INFORMATION;
  cb: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.GetWsChanges(hProcess, lpWatchInfo, cb);
end;

function GetMappedFileName(hProcess: THandle; lpv: Pointer;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetMappedFileNameA(hProcess, lpv, lpFilename, nSize);
end;

function GetMappedFileNameA(hProcess: THandle; lpv: Pointer;
  lpFilename: PAnsiChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetMappedFileNameA(hProcess, lpv, lpFilename, nSize);
end;

function GetMappedFileNameW(hProcess: THandle; lpv: Pointer;
  lpFilename: PWideChar; nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetMappedFileNameW(hProcess, lpv, lpFilename, nSize);
end;

function GetDeviceDriverBaseName(ImageBase: Pointer; lpBaseName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverBaseNameA(ImageBase, lpBaseName, nSize);
end;

function GetDeviceDriverBaseNameA(ImageBase: Pointer; lpBaseName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverBaseNameA(ImageBase, lpBaseName, nSize);
end;

function GetDeviceDriverBaseNameW(ImageBase: Pointer; lpBaseName: PWideChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverBaseNameW(ImageBase, lpBaseName, nSize);
end;

function GetDeviceDriverFileName(ImageBase: Pointer; lpFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverFileNameA(ImageBase, lpFileName, nSize);
end;

function GetDeviceDriverFileNameA(ImageBase: Pointer; lpFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverFileNameA(ImageBase, lpFileName, nSize);
end;

function GetDeviceDriverFileNameW(ImageBase: Pointer; lpFileName: PWideChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetDeviceDriverFileNameW(ImageBase, lpFileName, nSize);
end;

function EnumDeviceDrivers(lpImageBase: System.PPointer; cb: DWORD;
  var lpcbNeeded: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.EnumDeviceDrivers(JwaWinType.LPLPVOID(lpImageBase), cb, lpcbNeeded);
end;

function GetProcessMemoryInfo(Process: THandle;
  ppsmemCounters: PPROCESS_MEMORY_COUNTERS; cb: DWORD): BOOL; stdcall;
begin
  if ppsmemCounters = nil then
    Result := False
  else
    Result := JwaPsApi.GetProcessMemoryInfo(Process, ppsmemCounters^, cb);
end;

function GetProcessMemoryInfo(Process: THandle;
  var ppsmemCounters: PROCESS_MEMORY_COUNTERS; cb: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.GetProcessMemoryInfo(Process, ppsmemCounters, cb);
end;

function GetPerformanceInfo(pPerformanceInformation: PPERFORMANCE_INFORMATION;
  cb: DWORD): BOOL; stdcall;
begin
  Result := JwaPsApi.GetPerformanceInfo(pPerformanceInformation, cb);
end;

function GetProcessImageFileName(hProcess: THandle; lpImageFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetProcessImageFileNameA(hProcess, lpImageFileName, nSize);
end;

function GetProcessImageFileNameA(hProcess: THandle; lpImageFileName: PAnsiChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetProcessImageFileNameA(hProcess, lpImageFileName, nSize);
end;

function GetProcessImageFileNameW(hProcess: THandle; lpImageFileName: PWideChar;
  nSize: DWORD): DWORD; stdcall;
begin
  Result := JwaPsApi.GetProcessImageFileNameW(hProcess, lpImageFileName, nSize);
end;

end.
