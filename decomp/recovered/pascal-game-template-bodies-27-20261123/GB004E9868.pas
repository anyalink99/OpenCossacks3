unit GB004E9868;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW004E9868_0 = class;
TV004E9868 = class;
TW004E9868_0 = class(TObject)

end;
TV004E9868 = class(TObject)
  procedure sub_004E9868;
end;
var dep_00422354: TD00404544C;
var dep_00902EBC: TW004E9868_0;
procedure dep_00424BA4(P0: TObject; P1: TObject);
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure dep_00424BA4(P0: TObject; P1: TObject);
begin end;
procedure TV004E9868.sub_004E9868;
begin
  if Pointer(dep_00902EBC) = nil then begin
dep_00902EBC := TW004E9868_0(dep_00422354.dep_00404544);
end;
  dep_00424BA4(dep_00902EBC, Self);
end;
end.
