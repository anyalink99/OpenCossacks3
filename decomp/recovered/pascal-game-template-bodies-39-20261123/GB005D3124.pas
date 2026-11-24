unit GB005D3124;
interface
type
TV005D3124 = class;
TV005D3124 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Byte;
  function dep_005D30B8: Boolean;
  function sub_005D3124: Boolean;
end;
implementation
function TV005D3124.dep_005D30B8: Boolean;
begin Result := False; end;
function TV005D3124.sub_005D3124: Boolean;
begin
  if (F40 = 0) or (not dep_005D30B8) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
