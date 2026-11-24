unit GB006FB080;
interface
type
TW006FB080_0 = class;
TW006FB080_0 = class(TObject)
  Pad0: array[0..703] of Byte;
  F2C4: Integer;
end;
TV006FB080 = class(TObject) function sub_006FB080: Integer; end;
function dep_00703BFC: TW006FB080_0;
implementation
function dep_00703BFC: TW006FB080_0;
begin Result := nil; end;
function TV006FB080.sub_006FB080: Integer;
begin
  if Pointer(dep_00703BFC) <> nil then begin
Result := dep_00703BFC.F2C4;
Exit;
end;
  Result := 0;
end;
end.
