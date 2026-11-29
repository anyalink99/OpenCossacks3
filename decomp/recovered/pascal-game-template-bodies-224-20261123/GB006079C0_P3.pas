unit GB006079C0_P3;

interface

function GetLogicalProcessorCount: Integer;

implementation

{ Number of logical processors per physical package (CPUID leaf 1, EBX bits
  16..23), valid only when the HTT feature flag (EDX bit 28) is set. }
function GetLogicalProcessorCount: Integer;
var
  FeaturesEDX, FeaturesECX, FeaturesEBX: Cardinal;
  HyperThreading: Boolean;
begin
  Result := 0;
  asm
    PUSHAD
    MOV  EAX, 1
    CPUID
    MOV  FeaturesEDX, EDX
    MOV  FeaturesECX, ECX
    POPAD
  end;
  HyperThreading := (FeaturesEDX and $10000000) <> 0;
  if HyperThreading then
  begin
    asm
      PUSHAD
      MOV  EAX, 1
      CPUID
      MOV  FeaturesEBX, EBX
      POPAD
    end;
    Result := (FeaturesEBX and $FF0000) shr 16;
  end;
end;

end.
