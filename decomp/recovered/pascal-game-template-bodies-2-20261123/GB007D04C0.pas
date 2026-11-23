unit GB007D04C0;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RSB0 = packed record Pad: array[0..175] of Byte; F: Single; end; PRSB0 = ^RSB0;
procedure sub_007D04C0(A: Pointer; V: Single);
implementation
procedure sub_007D04C0(A: Pointer; V: Single);
begin PRSB0(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
