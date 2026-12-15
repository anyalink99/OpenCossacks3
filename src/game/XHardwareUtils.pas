unit XHardwareUtils;

interface

type
  POWER_INFORMATION_LEVEL = (SystemPowerPolicyAc, SystemPowerPolicyDc, VerifySystemPolicyAc,
    VerifySystemPolicyDc, SystemPowerCapabilities, SystemBatteryState, SystemPowerStateHandler,
    ProcessorStateHandler, SystemPowerPolicyCurrent, AdministratorPowerPolicy, SystemReserveHiberFile,
    ProcessorInformation, SystemPowerInformation, ProcessorStateHandler2, LastWakeTime, LastSleepTime,
    SystemExecutionState, SystemPowerStateNotifyHandler, ProcessorPowerPolicyAc,
    ProcessorPowerPolicyDc, VerifyProcessorPowerPolicyAc, VerifyProcessorPowerPolicyDc,
    ProcessorPowerPolicyCurrent, SystemPowerStateLogging, SystemPowerLoggingEntry); // @size $01
  PROCESSOR_POWER_INFORMATION = record // @size $18
    Number: Cardinal; // @offset $00
    MaxMhz: Cardinal; // @offset $04
    CurrentMhz: Cardinal; // @offset $08
    MhzLimit: Cardinal; // @offset $0C
    MaxIdleState: Cardinal; // @offset $10
    CurrentIdleState: Cardinal; // @offset $14
  end;

  PPROCESSOR_POWER_INFORMATION = ^PROCESSOR_POWER_INFORMATION;
  _MEMORYSTATUSEX = record // @size $40
    Length: Cardinal; // @offset $00
    MemoryLoad: Cardinal; // @offset $04
    TotalPhys: Int64; // @offset $08
    AvailPhys: Int64; // @offset $10
    TotalPageFile: Int64; // @offset $18
    AvailPageFile: Int64; // @offset $20
    TotalVirtual: Int64; // @offset $28
    AvailVirtual: Int64; // @offset $30
    AvailExtendedVirtual: Int64; // @offset $38
  end;
  PMemoryStatusEx = ^_MEMORYSTATUSEX;

{$IFNDEF LINUX}
type
  TQueryExtendedMemoryStatus = function(var Status: _MEMORYSTATUSEX): LongBool; stdcall;
var
  QueryExtendedMemoryStatus: TQueryExtendedMemoryStatus; // @addr $904458

{$ENDIF}

function GetHardwareCPUNumCores: Cardinal; // @unbound
function GetHardwareCPUNumLogProc: Cardinal; // @addr $6079C0
procedure GetHardwareCPUInfo(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSE4,
  HTT, AMDMMX, AMD3DNow, AMD3DNow2: Boolean;
  var LogicalProcessors, Cores, MaxMhz, CurrentMhz: Cardinal); // @addr $607A04
procedure GetHardwareRAMInfo(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64); // @addr $607B60

{$IFNDEF LINUX}
function CallNtPowerInformation(Level: POWER_INFORMATION_LEVEL; Input: Pointer; InputSize: Cardinal;
  Output: Pointer; OutputSize: Cardinal): Integer; stdcall;
  external 'PowrProf.dll' name 'CallNtPowerInformation'; // @addr $6079B8
{$ENDIF}

implementation

uses SysUtils, {$IFDEF LINUX}Linux{$ELSE}Windows{$ENDIF};

// @unit-initialization $607C50
// @unit-finalization $607C20

{$IFDEF LINUX}
function LibcSysInfo(Info: PSysInfo): LongInt; cdecl; external 'c' name 'sysinfo';
{$ENDIF}
{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
function IsProcessorFeaturePresent(ProcessorFeature: DWORD): BOOL; stdcall;
  external 'kernel32.dll' name 'IsProcessorFeaturePresent';
{$ENDIF}
{$ENDIF}

function GetHardwareCPUNumCores: Cardinal;
{$IFDEF CPUX86_64}
var
  {$IFNDEF LINUX}
  SysInfo: TSystemInfo;
  {$ENDIF}
begin
  {$IFDEF LINUX}
  Result := 1;
  {$ELSE}
  GetSystemInfo(SysInfo);
  Result := SysInfo.dwNumberOfProcessors;
  {$ENDIF}
end;
{$ELSE}
var
  HasHTT: Boolean;
  Topology, ExtendedFeatures, Features: Cardinal;
begin
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  HasHTT := (Features and $10000000) <> 0;
  if HasHTT then
  begin
    asm
      pushad
      mov eax, 4
      cpuid
      mov Topology, ebx
      popad
    end;
    Result := ((Topology and $FC000000) shr 26) + 1;
  end
  else Result := 0;
end;
{$ENDIF}

{ @routine $6079C0 GetHardwareCPUNumLogProc }
function GetHardwareCPUNumLogProc: Cardinal;
{$IFDEF CPUX86_64}
var
  {$IFNDEF LINUX}
  SysInfo: TSystemInfo;
  {$ENDIF}
begin
  {$IFDEF LINUX}
  Result := 1;
  {$ELSE}
  GetSystemInfo(SysInfo);
  Result := SysInfo.dwNumberOfProcessors;
  {$ENDIF}
end;
{$ELSE}
var
  HasHTT: Boolean;
  Topology, ExtendedFeatures, Features, LogicalProcessors: Cardinal;
begin
  LogicalProcessors := 0;
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  HasHTT := (Features and $10000000) <> 0;
  if HasHTT then
  begin
    asm
      pushad
      mov eax, 1
      cpuid
      mov Topology, ebx
      popad
    end;
    LogicalProcessors := (Topology and $00FF0000) shr 16;
  end;
  Result := LogicalProcessors;
end;
{$ENDIF}
{ @end $6079C0 }

{ @routine $607A04 GetHardwareCPUInfo }
procedure GetHardwareCPUInfo(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSE4,
  HTT, AMDMMX, AMD3DNow, AMD3DNow2: Boolean;
  var LogicalProcessors, Cores, MaxMhz, CurrentMhz: Cardinal);
{$IFDEF CPUX86_64}
var
  {$IFNDEF LINUX}
  SysInfo: TSystemInfo;
  PowerInfos: array of PROCESSOR_POWER_INFORMATION;
  RegKey: HKEY;
  Buf: array[0..63] of AnsiChar;
  BufSize, ValType: DWORD;
  {$ENDIF}
begin
  Vendor := 'x86_64';
  {$IFDEF LINUX}
  MMX := True;
  SSE := True;
  SSE2 := True;
  SSE3 := True;
  SSE4 := True;
  LogicalProcessors := 1;
  Cores := 1;
  HTT := False;
  AMDMMX := False;
  AMD3DNow := False;
  AMD3DNow2 := False;
  MaxMhz := 0;
  CurrentMhz := 0;
  {$ELSE}
  if RegOpenKeyExA(HKEY_LOCAL_MACHINE,
    'HARDWARE\DESCRIPTION\System\CentralProcessor\0', 0, KEY_READ, RegKey) = ERROR_SUCCESS then
  begin
    try
      BufSize := SizeOf(Buf) - 1;
      FillChar(Buf, SizeOf(Buf), 0);
      if (RegQueryValueExA(RegKey, 'VendorIdentifier', nil, @ValType, @Buf[0], @BufSize) = ERROR_SUCCESS) and
         (ValType = REG_SZ) then
        Vendor := Trim(AnsiString(PAnsiChar(@Buf[0])));
    finally
      RegCloseKey(RegKey);
    end;
  end;
  MMX := IsProcessorFeaturePresent(3);
  SSE := IsProcessorFeaturePresent(6);
  SSE2 := IsProcessorFeaturePresent(10);
  SSE3 := IsProcessorFeaturePresent(13);
  SSE4 := True;
  GetSystemInfo(SysInfo);
  LogicalProcessors := SysInfo.dwNumberOfProcessors;
  Cores := SysInfo.dwNumberOfProcessors;
  HTT := LogicalProcessors > 1;
  AMDMMX := False;
  AMD3DNow := IsProcessorFeaturePresent(7);
  AMD3DNow2 := False;
  MaxMhz := 0;
  CurrentMhz := 0;
  if LogicalProcessors > 0 then
  begin
    SetLength(PowerInfos, LogicalProcessors);
    FillChar(PowerInfos[0], LogicalProcessors * SizeOf(PROCESSOR_POWER_INFORMATION), 0);
    if CallNtPowerInformation(ProcessorInformation, nil, 0, @PowerInfos[0],
      LogicalProcessors * SizeOf(PROCESSOR_POWER_INFORMATION)) = 0 then
    begin
      MaxMhz := PowerInfos[0].MaxMhz;
      CurrentMhz := PowerInfos[0].CurrentMhz;
    end;
  end;
  {$ENDIF}
end;
{$ELSE}
var
  VendorCharacters: array[0..11] of Char;
  UnreferencedCPURegister, Topology, ExtendedFeatures, Features: Cardinal;
  PowerInfo: PROCESSOR_POWER_INFORMATION;
begin
  asm
    pushad
    mov eax, 0
    cpuid
    mov dword ptr [VendorCharacters], ebx
    mov dword ptr [VendorCharacters+4], edx
    mov dword ptr [VendorCharacters+8], ecx
    popad
  end;
  Vendor := Trim(VendorCharacters);
  asm
    pushad
    mov eax, 1
    cpuid
    mov Features, edx
    mov ExtendedFeatures, ecx
    popad
  end;
  MMX := (Features and $00800000) <> 0;
  SSE := (Features and $02000000) <> 0;
  SSE2 := (Features and $04000000) <> 0;
  SSE3 := (ExtendedFeatures and $00000001) <> 0;
  SSE4 := (ExtendedFeatures and $00000200) <> 0;
  HTT := (Features and $10000000) <> 0;
  if HTT then
  begin
    asm
      pushad
      mov eax, 1
      cpuid
      mov Topology, ebx
      popad
    end;
    LogicalProcessors := (Topology and $00FF0000) shr 16;
    asm
      pushad
      mov eax, 4
      cpuid
      mov Topology, ebx
      popad
    end;
    Cores := ((Topology and $FC000000) shr 26) + 1;
  end;
  asm
    pushad
    mov eax, $80000001
    cpuid
    mov Features, edx
    popad
  end;
  AMDMMX := (Features and $00400000) <> 0;
  AMD3DNow := (Features and $40000000) <> 0;
  AMD3DNow2 := (Features and $80000000) <> 0;
  {$IFNDEF LINUX}
  CallNtPowerInformation(ProcessorInformation, nil, 0, @PowerInfo, SizeOf(PowerInfo));
  MaxMhz := PowerInfo.MaxMhz;
  CurrentMhz := PowerInfo.CurrentMhz;
  {$ENDIF}
end;
{$ENDIF}
{ @end $607A04 }

{ @routine $607B60 GetHardwareRAMInfo }
procedure GetHardwareRAMInfo(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64);
var
  UnreferencedStatus: LongInt;
  {$IFDEF LINUX}
  Info: TSysInfo;
  {$ELSE}
  Basic: TMemoryStatus;
  ExtStatus: _MEMORYSTATUSEX;
  {$ENDIF}
begin
  try
    {$IFDEF LINUX}
    LibcSysInfo(@Info);
    TotalPhys := Cardinal(Info.totalram * Info.mem_unit);
    AvailPhys := Cardinal(Info.freeram * Info.mem_unit);
    TotalVirtual := Cardinal(Info.totalswap * Info.mem_unit);
    AvailVirtual := Cardinal(Info.freeswap * Info.mem_unit);
    {$ELSE}
    if Assigned(QueryExtendedMemoryStatus) then
    begin
      ExtStatus.Length := SizeOf(ExtStatus);
      QueryExtendedMemoryStatus(ExtStatus);
      TotalPhys := ExtStatus.TotalPhys;
      AvailPhys := ExtStatus.AvailPhys;
      TotalVirtual := ExtStatus.TotalVirtual;
      AvailVirtual := ExtStatus.AvailVirtual;
    end
    else
    begin
      Basic.dwLength := SizeOf(Basic);
      GlobalMemoryStatus(Basic);
      TotalPhys := Basic.dwTotalPhys;
      AvailPhys := Basic.dwAvailPhys;
      TotalVirtual := Basic.dwTotalVirtual;
      AvailVirtual := Basic.dwAvailVirtual;
    end;
    {$ENDIF}
  except
  end;
end;
{ @end $607B60 }

initialization
  {$IFNDEF LINUX}
  {$IFDEF FPC}
  QueryExtendedMemoryStatus := TQueryExtendedMemoryStatus(GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx'));
  {$ELSE}
  @QueryExtendedMemoryStatus := GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx');
  {$ENDIF}
  {$ENDIF}
end.
