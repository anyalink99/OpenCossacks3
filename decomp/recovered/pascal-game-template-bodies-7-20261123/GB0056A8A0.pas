unit GB0056A8A0;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
function sub_0056A8A0(A: Pointer; I: Integer): Pointer;
implementation
function sub_0056A8A0(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRP4(A)^.F)^.F) then Result := PTPA(PRP8(PRP4(A)^.F)^.F)^[I] else Result := nil; end;
end.
