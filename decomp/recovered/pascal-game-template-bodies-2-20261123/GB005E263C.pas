unit GB005E263C;
interface
type
RIC = packed record Pad: array[0..11] of Byte; F: Integer; end; PRIC = ^RIC;
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005E263C(A: Pointer; I: Integer);
procedure dep_0089E128(A: Pointer; I: Integer);
implementation
procedure dep_0089E128(A: Pointer; I: Integer);
begin end;
procedure sub_005E263C(A: Pointer; I: Integer);
begin if (I >= 0) and (I < PRIC(PRP4(A)^.F)^.F) then dep_0089E128(PRP4(A)^.F, I); end;
end.
