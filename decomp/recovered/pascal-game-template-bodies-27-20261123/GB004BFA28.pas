unit GB004BFA28;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW004BFA28_0 = class;
TV004BFA28 = class;
TW004BFA28_0 = class(TObject)

end;
TV004BFA28 = class(TObject)
  procedure sub_004BFA28;
end;
var dep_00422354: TD00404544C;
var dep_008F4D24: TW004BFA28_0;
procedure dep_00424BA4(P0: TObject; P1: TObject);
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure dep_00424BA4(P0: TObject; P1: TObject);
begin end;
procedure TV004BFA28.sub_004BFA28;
begin
  if Pointer(dep_008F4D24) = nil then begin
dep_008F4D24 := TW004BFA28_0(dep_00422354.dep_00404544);
end;
  dep_00424BA4(dep_008F4D24, Self);
end;
end.
