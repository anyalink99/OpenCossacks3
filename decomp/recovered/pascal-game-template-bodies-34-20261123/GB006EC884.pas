unit GB006EC884;
interface
type
TW006EC884_0 = class;
TW006EC884_0 = class(TObject)

end;
TV006EC884 = class(TObject) function sub_006EC884: Integer; end;
var dep_008FA4E0: TW006EC884_0;
function dep_004C9D90(P0: TObject): Integer;
implementation
function dep_004C9D90(P0: TObject): Integer;
begin Result := 0; end;
function TV006EC884.sub_006EC884: Integer;
begin
  if Pointer(dep_008FA4E0) <> nil then begin
Result := dep_004C9D90(dep_008FA4E0);
Exit;
end;
  Result := 0;
end;
end.
