unit GB00568FE4;
interface
type
TC = record R, G, B, A: Single; end;
TX = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: TC;
  procedure M(const C: TC);
end;
implementation
procedure TX.M(const C: TC);
begin
  F108 := C;
end;
end.
