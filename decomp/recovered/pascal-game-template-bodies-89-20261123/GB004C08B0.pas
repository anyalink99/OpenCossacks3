unit GB004C08B0;
//SYM TX.sub_004C08B0
interface
type
TP = procedure(N: Integer; P: Pointer); stdcall;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure sub_004C08B0;
end;
var dep_008FC21C: PInteger;
procedure dep_004AFBB4;
procedure dep_004B0304;
implementation
procedure dep_004AFBB4; begin end;
procedure dep_004B0304; begin end;
procedure TX.sub_004C08B0;
begin
  dep_004AFBB4;
  TP(dep_008FC21C^ + 0)(1, @F8);
  dep_004B0304;
end;
end.
