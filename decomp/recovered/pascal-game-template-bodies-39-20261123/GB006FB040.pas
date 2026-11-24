unit GB006FB040;
interface
type
TW006FB040_0 = class;
TW006FB040_0 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: Byte;
end;
TV006FB040 = class(TObject) function sub_006FB040: Boolean; end;
function dep_00703BFC: TW006FB040_0;
implementation
function dep_00703BFC: TW006FB040_0;
begin Result := nil; end;
function TV006FB040.sub_006FB040: Boolean;
begin
  if (Pointer(dep_00703BFC) = nil) or (dep_00703BFC.F2C0 = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
