unit GB00891338;
interface
function sub_00891338: Pointer;
function dep_00440B90: Pointer;
implementation
function dep_00440B90: Pointer;
begin Result := nil; end;
function sub_00891338: Pointer;
begin Result := dep_00440B90; end;
end.
