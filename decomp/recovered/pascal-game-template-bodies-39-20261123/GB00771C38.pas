unit GB00771C38;
{$G+}
interface
uses GC00771C38;
type
TV00771C38 = class;
TV00771C38 = class(TObject)
  Pad0: array[0..551] of Byte;
  F22C: Byte;
  function sub_00771C38: Boolean;
end;
implementation
function TV00771C38.sub_00771C38: Boolean;
begin
  if (F22C = 0) or (dep_00901B8D = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
