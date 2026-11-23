unit GB0050678C;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
procedure sub_0050678C(A: Pointer);
procedure dep_004A97EC(A: Pointer);
implementation
procedure dep_004A97EC(A: Pointer);
begin end;
procedure sub_0050678C(A: Pointer);
begin dep_004A97EC(PRP1C(A)^.F); end;
end.
