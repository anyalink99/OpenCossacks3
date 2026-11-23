unit GB005D323C;
interface
type
TV005D323C = class;
TW005D323C_1 = class;
TV005D323C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005D323C_1;
  function dep_005D316C: Boolean;
  function sub_005D323C: Boolean;
end;
TW005D323C_1 = class(TObject)
  function dep_005D0738: Boolean;
end;
implementation
function TV005D323C.dep_005D316C: Boolean;
begin Result := False; end;
function TW005D323C_1.dep_005D0738: Boolean;
begin Result := False; end;
function TV005D323C.sub_005D323C: Boolean;
begin
  if (not dep_005D316C) or (not FC.dep_005D0738) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
