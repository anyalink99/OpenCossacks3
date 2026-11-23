unit GB00867F3C;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TW00867F3C_0 = class;
TV00867F3C = class;
TW00867F3C_0 = class(TObject)

end;
TV00867F3C = class(TObject)
  procedure sub_00867F3C;
end;
var dep_00422354: TD00404544C;
var dep_00905274: TW00867F3C_0;
function dep_00424DAC(P0: TObject; P1: TObject): Integer;
procedure dep_00424BA4(P0: TObject; P1: TObject);
implementation
constructor TD00404544.dep_00404544;
begin end;
function dep_00424DAC(P0: TObject; P1: TObject): Integer;
begin Result := 0; end;
procedure dep_00424BA4(P0: TObject; P1: TObject);
begin end;
procedure TV00867F3C.sub_00867F3C;
begin
  if Pointer(dep_00905274) = nil then begin
dep_00905274 := TW00867F3C_0(dep_00422354.dep_00404544);
end;
  if dep_00424DAC(dep_00905274, Self) >= 0 then Exit;
  dep_00424BA4(dep_00905274, Self);
end;
end.
