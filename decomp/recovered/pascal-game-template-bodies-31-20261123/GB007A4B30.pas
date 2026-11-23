unit GB007A4B30;
interface
type
TV007A4B30 = class;
TV007A4B30 = class(TObject)
  function dep_007A4B20: Integer;
  function sub_007A4B30: Integer;
end;
function dep_00710218(P0: Integer): Integer;
implementation
function TV007A4B30.dep_007A4B20: Integer;
begin Result := 0; end;
function dep_00710218(P0: Integer): Integer;
begin Result := 0; end;
function TV007A4B30.sub_007A4B30: Integer;
begin
  if dep_007A4B20 <> 0 then begin
Result := dep_00710218(dep_007A4B20);
Exit;
end;
  Result := 0;
end;
end.
