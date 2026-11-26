unit GB0085D120;
interface
type
TX = class(TObject)
  procedure sub_0085D120(X, Y: Integer; var MinX, MinY, MaxX, MaxY: Integer);
end;
implementation
procedure TX.sub_0085D120(X, Y: Integer; var MinX, MinY, MaxX, MaxY: Integer);
begin
  if X < MinX then MinX := X;
  if X > MaxX then MaxX := X;
  if Y < MinY then MinY := Y;
  if Y > MaxY then MaxY := Y;
end;
end.
