unit GB007D0534;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RSB8 = packed record Pad: array[0..183] of Byte; F: Single; end; PRSB8 = ^RSB8;
procedure sub_007D0534(A: Pointer; V: Single);
implementation
procedure sub_007D0534(A: Pointer; V: Single);
begin PRSB8(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
