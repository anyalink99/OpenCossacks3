unit GB007745B0;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP220 = packed record Pad: array[0..543] of Byte; F: Pointer; end; PRP220 = ^RP220;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
function sub_007745B0(A: Pointer; I: Integer): Pointer;
implementation
function sub_007745B0(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRP220(A)^.F)^.F) then Result := PTPA(PRP8(PRP220(A)^.F)^.F)^[I] else Result := nil; end;
end.
