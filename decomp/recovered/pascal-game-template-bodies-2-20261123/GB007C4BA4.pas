unit GB007C4BA4;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
RP28 = packed record Pad: array[0..39] of Byte; F: Pointer; end; PRP28 = ^RP28;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007C4BA4(A: Pointer);
procedure dep_00863984(P: Pointer);
implementation
procedure dep_00863984(P: Pointer);
begin end;
procedure sub_007C4BA4(A: Pointer);
var P: Pointer;
begin P := PRP10(PRP28(PRPC8(A)^.F)^.F)^.F; PRP10(P)^.F := A; dep_00863984(P); end;
end.
