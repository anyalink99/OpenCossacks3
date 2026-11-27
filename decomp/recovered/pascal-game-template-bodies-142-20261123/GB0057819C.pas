unit GB0057819C;
interface
type
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: array of Integer;
  procedure sub_0057819C(A: Integer; B: Integer);
end;
implementation
procedure TX.sub_0057819C(A: Integer; B: Integer);
var N: Integer;
begin
  N := Length(F60);
  SetLength(F60, N + 2);
  F60[N - 1] := A;
  F60[N] := B;
  F60[N + 1] := 0;
end;
end.
