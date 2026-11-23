unit GB008C4A2C;
interface
function sub_008C4A2C: Pointer;
function dep_008C43CC: Pointer;
implementation
function dep_008C43CC: Pointer;
begin Result := nil; end;
function sub_008C4A2C: Pointer;
begin Result := dep_008C43CC; end;
end.
