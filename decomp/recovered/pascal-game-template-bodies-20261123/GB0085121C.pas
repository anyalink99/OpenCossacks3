unit GB0085121C;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
procedure sub_0085121C(A: Pointer);
procedure dep_00870B7C(A: Pointer);
implementation
procedure dep_00870B7C(A: Pointer);
begin end;
procedure sub_0085121C(A: Pointer);
begin dep_00870B7C(PRP1C(A)^.F); end;
end.
