unit GB00607A04_P3;

interface

type
  TProcessorPowerInformation = record
    Number: Cardinal;
    MaxMhz: Cardinal;
    CurrentMhz: Cardinal;
    MhzLimit: Cardinal;
    MaxIdleState: Cardinal;
    CurrentIdleState: Cardinal;
  end;

const
  ProcessorInformation = 11;

function dep_0040C138(const S: string): string;                     { SysUtils.Trim }
function dep_006079B8(InformationLevel: Integer; InputBuffer: Pointer;
  InputBufferSize: Cardinal; OutputBuffer: Pointer;
  OutputBufferSize: Cardinal): Longint; stdcall;                     { PowrProf.CallNtPowerInformation }
procedure GetCPUFeatures(var Vendor: string; var MMX, SSE, SSE2, SSE3, SSSE3,
  HTT, MMXExt, AMD3DNowExt, AMD3DNow: Boolean; var LogicalCPUs, Cores: Integer;
  var MaxMhz, CurrentMhz: Cardinal);

implementation

function dep_0040C138(const S: string): string;
begin
  Result := S;
end;

function dep_006079B8(InformationLevel: Integer; InputBuffer: Pointer;
  InputBufferSize: Cardinal; OutputBuffer: Pointer;
  OutputBufferSize: Cardinal): Longint; stdcall;
begin
  Result := 0;
end;

procedure GetCPUFeatures(var Vendor: string; var MMX, SSE, SSE2, SSE3, SSSE3,
  HTT, MMXExt, AMD3DNowExt, AMD3DNow: Boolean; var LogicalCPUs, Cores: Integer;
  var MaxMhz, CurrentMhz: Cardinal);
var
  VendorID: array[0..11] of Char;
  FeaturesEDX, FeaturesECX, RegEBX: Cardinal;
  PowerInfo: TProcessorPowerInformation;
begin
  asm
    PUSHAD
    MOV  EAX, 0                     { leaf 0: vendor string }
    CPUID
    MOV  DWORD PTR [VendorID], EBX
    MOV  DWORD PTR [VendorID+4], EDX
    MOV  DWORD PTR [VendorID+8], ECX
    POPAD
  end;
  Vendor := dep_0040C138(VendorID);
  asm
    PUSHAD
    MOV  EAX, 1                     { leaf 1: feature flags }
    CPUID
    MOV  FeaturesEDX, EDX
    MOV  FeaturesECX, ECX
    POPAD
  end;
  MMX := (FeaturesEDX and $00800000) <> 0;
  SSE := (FeaturesEDX and $02000000) <> 0;
  SSE2 := (FeaturesEDX and $04000000) <> 0;
  SSE3 := (FeaturesECX and $00000001) <> 0;
  SSSE3 := (FeaturesECX and $00000200) <> 0;
  HTT := (FeaturesEDX and $10000000) <> 0;
  if HTT then
  begin
    asm
      PUSHAD
      MOV  EAX, 1
      CPUID
      MOV  RegEBX, EBX
      POPAD
    end;
    LogicalCPUs := (RegEBX and $FF0000) shr 16;
    asm
      PUSHAD
      MOV  EAX, 4                   { leaf 4: cache/core topology }
      CPUID
      MOV  RegEBX, EBX
      POPAD
    end;
    Cores := (RegEBX and $FC000000) shr 26 + 1;
  end;
  asm
    PUSHAD
    MOV  EAX, $80000001             { extended feature flags (AMD) }
    CPUID
    MOV  FeaturesEDX, EDX
    POPAD
  end;
  MMXExt := (FeaturesEDX and $00400000) <> 0;
  AMD3DNowExt := (FeaturesEDX and $40000000) <> 0;
  AMD3DNow := (FeaturesEDX and $80000000) <> 0;
  dep_006079B8(ProcessorInformation, nil, 0, @PowerInfo, SizeOf(PowerInfo));
  MaxMhz := PowerInfo.MaxMhz;
  CurrentMhz := PowerInfo.CurrentMhz;
end;

end.
