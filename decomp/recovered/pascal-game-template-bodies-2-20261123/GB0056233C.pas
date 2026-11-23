unit GB0056233C;
interface
type
TPA = array[0..$FFFFFF] of Pointer;
PTPA = ^TPA;
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP8 = packed record Pad: array[0..7] of Byte; F: Pointer; end; PRP8 = ^RP8;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
function sub_0056233C(A: Pointer; I: Integer): Pointer;
implementation
function sub_0056233C(A: Pointer; I: Integer): Pointer;
begin if (I >= 0) and (I < PRIC(PRPC(A)^.F)^.F) then Result := PTPA(PRP8(PRPC(A)^.F)^.F)^[I] else Result := nil; end;
end.
