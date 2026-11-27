unit GB0057805C;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: array of Integer;
  procedure sub_0057805C(A: Integer; B: Integer);
end;
implementation
procedure TX.sub_0057805C(A: Integer; B: Integer);
var N: Integer;
begin
  N := Length(F58);
  SetLength(F58, N + 2);
  F58[N - 1] := A;
  F58[N] := B;
  F58[N + 1] := 0;
end;
end.
