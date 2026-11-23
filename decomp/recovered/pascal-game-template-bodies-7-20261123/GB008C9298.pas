unit GB008C9298;
interface
function sub_008C9298: Pointer;
function dep_008C9268: Pointer;
implementation
function dep_008C9268: Pointer;
begin Result := nil; end;
function sub_008C9298: Pointer;
begin Result := dep_008C9268; end;
end.
