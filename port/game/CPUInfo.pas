unit CPUInfo;
{$I oc3.inc}

{ CPU and memory information (native 0x6079B8..0x607C8C), from this repository's decomp/ recovery; the memory
  routine and the unit initialization are checked against the disassembly (r19). CPUID stays assembler (no Pascal
  equivalent), with an i386 and an x86_64 variant. }

interface

uses
  Windows, SysUtils;

type
  TProcessorPowerInformation = packed record
    Number: Cardinal;
    MaxMhz: Cardinal;
    CurrentMhz: Cardinal;
    MhzLimit: Cardinal;
    MaxIdleState: Cardinal;
    CurrentIdleState: Cardinal;
  end;

  TMemoryStatusExD7 = packed record    { MEMORYSTATUSEX, $40 bytes }
    dwLength: Cardinal;
    dwMemoryLoad: Cardinal;
    ullTotalPhys: Int64;
    ullAvailPhys: Int64;
    ullTotalPageFile: Int64;
    ullAvailPageFile: Int64;
    ullTotalVirtual: Int64;
    ullAvailVirtual: Int64;
    ullAvailExtendedVirtual: Int64;
  end;

  TGlobalMemoryStatusExProc = function(var Buffer: TMemoryStatusExD7): BOOL; stdcall;

var
  G00904458: TGlobalMemoryStatusExProc = nil;   { 0x904458, GlobalMemoryStatusEx if kernel32 exports it }

function Sub_006079C0: Integer;                                                   { logical processor count }
procedure Sub_00607A04(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSSE3, HTT, MMXExt, AMD3DNowExt,
  AMD3DNow: Boolean; var LogicalCPUs, Cores: Integer; var MaxMhz, CurrentMhz: Cardinal);  { CPU features }
procedure Sub_00607B60(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64);       { memory status }

implementation

function CallNtPowerInformation(InformationLevel: LongInt; InputBuffer: Pointer; InputBufferLength: Cardinal;
  OutputBuffer: Pointer; OutputBufferLength: Cardinal): LongInt; stdcall; external 'PowrProf.dll';   { 0x6079B8 }

const
  ProcessorInformation = 11;

procedure CpuId(Leaf: Cardinal; out A, B, C, D: Cardinal);
var
  RA, RB, RC, RD: Cardinal;
begin
{$if defined(CPUI386)}
  asm
    push ebx
    mov eax, Leaf
    cpuid
    mov RA, eax
    mov RB, ebx
    mov RC, ecx
    mov RD, edx
    pop ebx
  end;
{$elseif defined(CPUX86_64)}
  asm
    push rbx
    mov eax, Leaf
    cpuid
    mov RA, eax
    mov RB, ebx
    mov RC, ecx
    mov RD, edx
    pop rbx
  end;
{$else}
  RA := 0; RB := 0; RC := 0; RD := 0;
{$endif}
  A := RA; B := RB; C := RC; D := RD;
end;

function Sub_006079C0: Integer;
var
  A, B, C, D: Cardinal;
begin
  Result := 0;
  CpuId(1, A, B, C, D);
  if (D and $10000000) <> 0 then
  begin
    CpuId(1, A, B, C, D);
    Result := (B and $FF0000) shr 16;
  end;
end;

procedure Sub_00607A04(var Vendor: AnsiString; var MMX, SSE, SSE2, SSE3, SSSE3, HTT, MMXExt, AMD3DNowExt,
  AMD3DNow: Boolean; var LogicalCPUs, Cores: Integer; var MaxMhz, CurrentMhz: Cardinal);
var
  VendorID: array[0..11] of AnsiChar;
  A, B, C, D: Cardinal;
  PowerInfo: TProcessorPowerInformation;
begin
  // PORT: from the recovered body (0x607A04); parameter list not re-checked against the disassembly
  CpuId(0, A, B, C, D);
  Move(B, VendorID[0], 4);
  Move(D, VendorID[4], 4);
  Move(C, VendorID[8], 4);
  Vendor := Trim(VendorID);
  CpuId(1, A, B, C, D);
  MMX := (D and $00800000) <> 0;
  SSE := (D and $02000000) <> 0;
  SSE2 := (D and $04000000) <> 0;
  SSE3 := (C and $00000001) <> 0;
  SSSE3 := (C and $00000200) <> 0;
  HTT := (D and $10000000) <> 0;
  if HTT then
  begin
    CpuId(1, A, B, C, D);
    LogicalCPUs := (B and $FF0000) shr 16;
    CpuId(4, A, B, C, D);
    Cores := (B and $FC000000) shr 26 + 1;
  end;
  CpuId($80000001, A, B, C, D);
  MMXExt := (D and $00400000) <> 0;
  AMD3DNowExt := (D and $40000000) <> 0;
  AMD3DNow := (D and $80000000) <> 0;
  CallNtPowerInformation(ProcessorInformation, nil, 0, @PowerInfo, SizeOf(PowerInfo));
  MaxMhz := PowerInfo.MaxMhz;
  CurrentMhz := PowerInfo.CurrentMhz;
end;

procedure Sub_00607B60(var TotalPhys, AvailPhys, TotalVirtual, AvailVirtual: Int64);
var
  MS: TMemoryStatusExD7;
  M: TMemoryStatus;
begin
  try
    if Assigned(G00904458) then
    begin
      MS.dwLength := $40;
      G00904458(MS);
      TotalPhys := MS.ullTotalPhys;
      AvailPhys := MS.ullAvailPhys;
      TotalVirtual := MS.ullTotalVirtual;
      AvailVirtual := MS.ullAvailVirtual;
    end
    else
    begin
      M.dwLength := $20;
      GlobalMemoryStatus(M);
      TotalPhys := Cardinal(M.dwTotalPhys);
      AvailPhys := Cardinal(M.dwAvailPhys);
      TotalVirtual := Cardinal(M.dwTotalVirtual);
      AvailVirtual := Cardinal(M.dwAvailVirtual);
    end;
  except
  end;
end;

initialization
  G00904458 := TGlobalMemoryStatusExProc(GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx'));
end.
