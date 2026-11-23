unit GB0079B048;
interface
type
TV0079B048 = class;
TW0079B048_1 = class;
TV0079B048 = class(TObject)
  F4: TW0079B048_1;
  function dep_0079AF6C: Integer;
  procedure sub_0079B048;
end;
TW0079B048_1 = class(TObject)
  function dep_0079AC88(P0: Integer): Integer;
end;
procedure dep_0079211C(P0: Integer);
implementation
function TV0079B048.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079B048_1.dep_0079AC88(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0079211C(P0: Integer);
begin end;
procedure TV0079B048.sub_0079B048;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0079AF6C;
  for I1 := (L0 - 1) downto 0 do begin
dep_0079211C(F4.dep_0079AC88(I1));
end;
end;
end.
