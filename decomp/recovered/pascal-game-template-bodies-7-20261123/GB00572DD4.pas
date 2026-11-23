unit GB00572DD4;
interface
function sub_00572DD4: Pointer;
function dep_00572EE8: Pointer;
implementation
function dep_00572EE8: Pointer;
begin Result := nil; end;
function sub_00572DD4: Pointer;
begin Result := dep_00572EE8; end;
end.
