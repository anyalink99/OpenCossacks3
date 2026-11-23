unit GB0078DC3C;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
function sub_0078DC3C(A: Pointer; I: Integer): Pointer;
implementation
function sub_0078DC3C(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRP14(A)^.F)^.F) then Result := PTPA(PRP8(PRP14(A)^.F)^.F)^[I] else Result := nil; end;
end.
