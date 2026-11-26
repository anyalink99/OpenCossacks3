unit GB00876CB0;
interface
type
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
  FAC: Single;
  procedure sub_00876CB0(X: Single);
end;
implementation
procedure TX.sub_00876CB0(X: Single);
begin
  FA8 := X;
  FAC := X;
end;
end.
