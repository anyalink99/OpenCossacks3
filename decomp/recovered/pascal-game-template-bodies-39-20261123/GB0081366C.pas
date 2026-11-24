unit GB0081366C;
{$G+}
interface
uses GC0081366C;
type
TV0081366C = class;
TV0081366C = class(TObject)
  Pad0: array[0..367] of Byte;
  F174: Byte;
  function sub_0081366C: Boolean;
end;
implementation
function TV0081366C.sub_0081366C: Boolean;
begin
  if (F174 = 0) or (dep_00901B8D = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
