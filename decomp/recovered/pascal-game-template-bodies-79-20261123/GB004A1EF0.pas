unit GB004A1EF0;
interface
type
TD00404544 = class(TObject)
  function dep_004A1330: Integer;
  procedure dep_004A0A78(S: TObject);
  function dep_004A0D74(I: Integer): AnsiString;
end;
TD00404544C = class of TD00404544;
TD0042861C = class(TObject)
  constructor dep_0042861C(const S: AnsiString);
end;
TD0042861CC = class of TD0042861C;
TX = class(TObject)
  F4: TD0042861C;
  F8: TObject;
  constructor Create(S: TObject; B: Boolean);
end;
var
  dep_004A0714: TD00404544C;
  dep_00422D78: TD0042861CC;
implementation
function TD00404544.dep_004A1330: Integer; begin Result := 0; end;
procedure TD00404544.dep_004A0A78(S: TObject); begin end;
function TD00404544.dep_004A0D74(I: Integer): AnsiString; begin end;
constructor TD0042861C.dep_0042861C(const S: AnsiString); begin end;
constructor TX.Create(S: TObject; B: Boolean);
var Z: TD00404544;
begin
  inherited Create;
  Z := dep_004A0714.Create;
  Z.dep_004A0A78(S);
  if Z.dep_004A1330 > 0 then
    F4 := dep_00422D78.dep_0042861C(Z.dep_004A0D74(0))
  else
    F4 := nil;
  Z.Free;
  if B then F8 := S else F8 := nil;
end;
end.
