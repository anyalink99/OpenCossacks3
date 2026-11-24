unit GB00743DA8;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW00743DA8_0 = class;
TV00743DA8 = class;
TW00743DA8_2 = class;
TW00743DA8_3 = class;
TW00743DA8_0 = class(TObject)
  procedure dep_0042E490(P0: TObject);
end;
TV00743DA8 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00743DA8_3;
  function dep_00743DE8(P0: TObject): Integer;
  procedure sub_00743DA8(A: TW00743DA8_0);
end;
TW00743DA8_2 = class(TObject)
  F4: TW00743DA8_0;
end;
TW00743DA8_3 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_00742AF8: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW00743DA8_0.dep_0042E490(P0: TObject);
begin end;
function TV00743DA8.dep_00743DE8(P0: TObject): Integer;
begin Result := 0; end;
procedure TW00743DA8_3.dep_0089DD90(P0: TObject);
begin end;
procedure TV00743DA8.sub_00743DA8(A: TW00743DA8_0);
var T0: TW00743DA8_2;
begin
  if A = nil then Exit;
  if dep_00743DE8(A) >= 0 then Exit;
  A.dep_0042E490(Self);
  T0 := TW00743DA8_2(dep_00742AF8.dep_00404544);
  T0.F4 := A;
  FA0.dep_0089DD90(T0);
end;
end.
