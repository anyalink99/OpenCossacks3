unit GB008E8110;
interface
type
TZ = class(TObject)
  function dep_008959B0: Integer;
end;
TY = class(TObject)
  function dep_008959F8(const S: AnsiString): TZ;
end;
TX = class(TObject)
  F4: TObject;
  function sub_008E8110: Integer;
end;
function dep_0089909C(O: TObject): Integer;
function dep_008990A4(O: TObject; B: Integer): TY;
implementation
function TZ.dep_008959B0: Integer; begin Result := 0; end;
function TY.dep_008959F8(const S: AnsiString): TZ; begin Result := nil; end;
function dep_0089909C(O: TObject): Integer; begin Result := 0; end;
function dep_008990A4(O: TObject; B: Integer): TY; begin Result := nil; end;
function TX.sub_008E8110: Integer;
var Z: TZ;
begin
  Result := 0;
  if dep_0089909C(F4) <> 0 then begin
    Z := dep_008990A4(F4, 0).dep_008959F8('game.config');
    if Z <> nil then Result := Z.dep_008959B0;
  end;
end;
end.
