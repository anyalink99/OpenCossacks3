unit GB005D316C;
interface
type
TV005D316C = class;
TW005D316C_1 = class;
TV005D316C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005D316C_1;
  function dep_005D3104: Boolean;
  function sub_005D316C: Boolean;
end;
TW005D316C_1 = class(TObject)
  function dep_005D0650: Boolean;
end;
implementation
function TV005D316C.dep_005D3104: Boolean;
begin Result := False; end;
function TW005D316C_1.dep_005D0650: Boolean;
begin Result := False; end;
function TV005D316C.sub_005D316C: Boolean;
begin
  if (not FC.dep_005D0650) or (not dep_005D3104) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
