unit GB00881AF8;
interface
type
TY = class(TObject)
  procedure dep_008831D4;
end;
TX = class(TObject)
  F4: TY;
  procedure M(P: TObject);
end;
procedure dep_00404574(P: TObject);
implementation
procedure dep_00404574(P: TObject); begin end;
procedure TY.dep_008831D4; begin end;
procedure TX.M(P: TObject);
begin
  if F4 <> nil then F4.dep_008831D4 else dep_00404574(P);
end;
end.
