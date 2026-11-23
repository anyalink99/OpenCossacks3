unit GB007D02D0;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RS90 = packed record Pad: array[0..143] of Byte; F: Single; end; PRS90 = ^RS90;
procedure sub_007D02D0(A: Pointer; V: Single);
implementation
procedure sub_007D02D0(A: Pointer; V: Single);
begin PRS90(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
