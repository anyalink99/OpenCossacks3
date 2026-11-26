unit GB00866C64;
interface
type
TZ = class(TObject)
  procedure dep_0086457C;
end;
TY = class(TObject)
  F4: TZ;
end;
TX = class(TObject)
  F4: TY;
  procedure M;
end;
implementation
procedure TZ.dep_0086457C; begin end;
procedure TX.M;
begin
  if (F4 <> nil) and (F4.F4 <> nil) then F4.F4.dep_0086457C;
end;
end.
