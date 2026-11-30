unit GB004C08B0_c;
//SYM TX.sub_004C08B0
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure sub_004C08B0;
end;
procedure dep_004AFBB4;
procedure dep_004B0304;
implementation
uses GC004C08B0c;
procedure dep_004AFBB4; begin end;
procedure dep_004B0304; begin end;
procedure TX.sub_004C08B0;
begin
  dep_004AFBB4;
  dep_009023D4(1, @F8);
  dep_004B0304;
end;
end.
