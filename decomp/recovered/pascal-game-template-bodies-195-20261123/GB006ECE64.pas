unit GB006ECE64;
interface
var dep_00904940: function: Integer; stdcall;
function dep_006ECE58: Boolean;
function sub_006ECE64: Integer;
implementation
function dep_006ECE58: Boolean; begin Result := False; end;
function sub_006ECE64: Integer;
begin
  try
    if dep_006ECE58 and Assigned(dep_00904940) then
      Result := dep_00904940
    else
      Result := -1;
  except
    Result := -1;
  end;
end;
end.
