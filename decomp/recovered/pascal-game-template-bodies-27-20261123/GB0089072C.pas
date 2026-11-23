unit GB0089072C;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW0089072C_0 = class;
TV0089072C = class;
TW0089072C_0 = class(TObject)

end;
TV0089072C = class(TObject)
  procedure sub_0089072C;
end;
var dep_00422354: TD00404544C;
var dep_009052EC: TW0089072C_0;
function dep_00424DAC(P0: TObject; P1: TObject): Integer;
procedure dep_00424BA4(P0: TObject; P1: TObject);
implementation
constructor TD00404544.dep_00404544;
begin end;
function dep_00424DAC(P0: TObject; P1: TObject): Integer;
begin Result := 0; end;
procedure dep_00424BA4(P0: TObject; P1: TObject);
begin end;
procedure TV0089072C.sub_0089072C;
begin
  if Pointer(dep_009052EC) = nil then begin
dep_009052EC := TW0089072C_0(dep_00422354.dep_00404544);
end;
  if dep_00424DAC(dep_009052EC, Self) >= 0 then Exit;
  dep_00424BA4(dep_009052EC, Self);
end;
end.
