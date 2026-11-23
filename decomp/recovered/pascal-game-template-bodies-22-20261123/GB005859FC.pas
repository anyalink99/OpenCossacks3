unit GB005859FC;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW005859FC_0 = class;
TV005859FC = class;
TW005859FC_0 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TV005859FC = class(TObject)
  F4: TW005859FC_0;
  function sub_005859FC: Integer;
end;
var dep_005844E4: TD00404544C;
procedure dep_005848D8(P0: TObject);
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW005859FC_0.dep_0089DD90(P0: TObject);
begin end;
procedure dep_005848D8(P0: TObject);
begin end;
function TV005859FC.sub_005859FC: Integer;
var L0: TD00404544;
begin
  L0 := dep_005844E4.dep_00404544;
  dep_005848D8(L0);
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
