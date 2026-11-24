unit GB006FB120;
interface
type
TW006FB120_0 = class;
TW006FB120_0 = class(TObject)
  Pad0: array[0..675] of Byte;
  F2A8: Integer;
end;
TV006FB120 = class(TObject) function sub_006FB120: Integer; end;
function dep_00703BFC: TW006FB120_0;
implementation
function dep_00703BFC: TW006FB120_0;
begin Result := nil; end;
function TV006FB120.sub_006FB120: Integer;
begin
  if Pointer(dep_00703BFC) <> nil then begin
Result := dep_00703BFC.F2A8;
Exit;
end;
  Result := 0;
end;
end.
