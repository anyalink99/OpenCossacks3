unit GB0088592C;
interface
type
TC = record R, G, B, A: Single; end;
TX = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TC;
  procedure M(const C: TC);
end;
implementation
procedure TX.M(const C: TC);
begin
  F88 := C;
end;
end.
