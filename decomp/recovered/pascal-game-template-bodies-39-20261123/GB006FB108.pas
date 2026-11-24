unit GB006FB108;
interface
type
TW006FB108_0 = class;
TW006FB108_0 = class(TObject)
  Pad0: array[0..651] of Byte;
  F290: Integer;
end;
TV006FB108 = class(TObject) function sub_006FB108: Integer; end;
function dep_00703BFC: TW006FB108_0;
implementation
function dep_00703BFC: TW006FB108_0;
begin Result := nil; end;
function TV006FB108.sub_006FB108: Integer;
begin
  if Pointer(dep_00703BFC) <> nil then begin
Result := dep_00703BFC.F290;
Exit;
end;
  Result := 0;
end;
end.
