unit GB007712F0;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP39C = packed record Pad: array[0..923] of Byte; F: Pointer; end; PRP39C = ^RP39C;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
function sub_007712F0(A: Pointer; I: Integer): Pointer;
implementation
function sub_007712F0(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRP39C(A)^.F)^.F) then Result := PTPA(PRP8(PRP39C(A)^.F)^.F)^[I] else Result := nil; end;
end.
