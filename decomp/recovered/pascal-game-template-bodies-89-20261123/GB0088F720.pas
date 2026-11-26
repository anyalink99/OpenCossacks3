unit GB0088F720;
interface
type
TX = class(TObject)
  Pad0: array[0..$84-5] of Byte;
  F84: array[0..31] of Integer;
  procedure sub_0088F720(I, V: Integer);
end;
procedure dep_004AFD6C(A, B, C: Integer); stdcall;
implementation
procedure dep_004AFD6C(A, B, C: Integer); stdcall; begin end;
procedure TX.sub_0088F720(I, V: Integer);
var J: Integer;
begin
  J := I - $404;
  if F84[J] <> V then begin
    dep_004AFD6C(I, $1601, V);
    F84[J] := V;
  end;
end;
end.
