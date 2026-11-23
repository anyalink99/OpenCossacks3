unit GB007A2C08;
interface
type
TV007A2C08 = class;
TV007A2C08 = class(TObject)
  function dep_007A26F8: Integer;
  function sub_007A2C08: Integer;
end;
function dep_00710270(P0: Integer): Integer;
implementation
function TV007A2C08.dep_007A26F8: Integer;
begin Result := 0; end;
function dep_00710270(P0: Integer): Integer;
begin Result := 0; end;
function TV007A2C08.sub_007A2C08: Integer;
begin
  if dep_007A26F8 <> 0 then begin
Result := dep_00710270(dep_007A26F8);
Exit;
end;
  Result := 0;
end;
end.
