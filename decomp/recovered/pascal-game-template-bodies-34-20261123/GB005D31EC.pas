unit GB005D31EC;
interface
type
TV005D31EC = class;
TW005D31EC_1 = class;
TV005D31EC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005D31EC_1;
  function dep_005D316C: Boolean;
  function sub_005D31EC: Boolean;
end;
TW005D31EC_1 = class(TObject)
  function dep_005D06FC: Boolean;
end;
implementation
function TV005D31EC.dep_005D316C: Boolean;
begin Result := False; end;
function TW005D31EC_1.dep_005D06FC: Boolean;
begin Result := False; end;
function TV005D31EC.sub_005D31EC: Boolean;
begin
  if (not dep_005D316C) or (not FC.dep_005D06FC) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
