unit GB0079B074;
interface
type
TV0079B074 = class;
TW0079B074_1 = class;
TV0079B074 = class(TObject)
  F4: TW0079B074_1;
  function dep_0079AF6C: Integer;
  procedure sub_0079B074;
end;
TW0079B074_1 = class(TObject)
  function dep_0079AC88(P0: Integer): Integer;
end;
procedure dep_00791F50(P0: Integer);
implementation
function TV0079B074.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079B074_1.dep_0079AC88(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00791F50(P0: Integer);
begin end;
procedure TV0079B074.sub_0079B074;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0079AF6C;
  for I1 := (L0 - 1) downto 0 do begin
dep_00791F50(F4.dep_0079AC88(I1));
end;
end;
end.
