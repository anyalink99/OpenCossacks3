unit GB008933A4;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP24 = packed record Pad: array[0..35] of Byte; F: Pointer; end; PRP24 = ^RP24;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
function sub_008933A4(A: Pointer; I: Integer): Pointer;
implementation
function sub_008933A4(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRP24(A)^.F)^.F) then Result := PTPA(PRP8(PRP24(A)^.F)^.F)^[I] else Result := nil; end;
end.
