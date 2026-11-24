unit GB0053C214;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW0053C214_0 = class;
TV0053C214 = class;
TW0053C214_2 = class;
TW0053C214_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Integer;
end;
TV0053C214 = class(TObject)
  F4: Integer;
  F8: TW0053C214_2;
  function sub_0053C214: Integer;
end;
TW0053C214_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_0053AD78: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW0053C214_2.dep_0089DD90(P0: TObject);
begin end;
function TV0053C214.sub_0053C214: Integer;
var L0: TW0053C214_0;
begin
  L0 := TW0053C214_0(dep_0053AD78.dep_00404544);
  L0.F8 := '';
  L0.FC := F4;
  F8.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
