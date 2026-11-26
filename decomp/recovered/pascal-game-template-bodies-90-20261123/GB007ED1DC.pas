unit GB007ED1DC;
interface
type
TY = class(TObject)
  procedure dep_007ED6C4;
end;
TX = class(TObject)
  F4: TY;
  procedure M;
end;
implementation
procedure TY.dep_007ED6C4; begin end;
procedure TX.M;
begin
  if F4 <> nil then F4.dep_007ED6C4;
end;
end.
