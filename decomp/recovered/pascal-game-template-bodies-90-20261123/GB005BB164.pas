unit GB005BB164;
interface
type
TY = class(TObject)
  procedure dep_005AD1AC(W: Integer);
end;
TX = class(TObject)
  Pad0: Integer;
  F8: TY;
  procedure M(W: Word);
end;
implementation
procedure TY.dep_005AD1AC(W: Integer); begin end;
procedure TX.M(W: Word);
begin
  if F8 <> nil then F8.dep_005AD1AC(W);
end;
end.
