unit GB004E6810;
interface
function sub_004E6810: Pointer;
function dep_00440B90: Pointer;
implementation
function dep_00440B90: Pointer;
begin Result := nil; end;
function sub_004E6810: Pointer;
begin Result := dep_00440B90; end;
end.
