unit GB007FF990;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad0: array[0..$BC-5] of Byte;
  FBC: Single;
  procedure sub_007FF990(var R: TV4);
end;
implementation
procedure TX.sub_007FF990(var R: TV4);
begin
  R.X := FBC;
  R.Y := R.X;
  R.Z := R.X;
  R.W := 0;
end;
end.
