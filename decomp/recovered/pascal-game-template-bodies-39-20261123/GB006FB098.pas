unit GB006FB098;
interface
type
TW006FB098_0 = class;
TW006FB098_0 = class(TObject)
  Pad0: array[0..707] of Byte;
  F2C8: Integer;
end;
TV006FB098 = class(TObject) function sub_006FB098: Integer; end;
function dep_00703BFC: TW006FB098_0;
implementation
function dep_00703BFC: TW006FB098_0;
begin Result := nil; end;
function TV006FB098.sub_006FB098: Integer;
begin
  if Pointer(dep_00703BFC) <> nil then begin
Result := dep_00703BFC.F2C8;
Exit;
end;
  Result := 0;
end;
end.
