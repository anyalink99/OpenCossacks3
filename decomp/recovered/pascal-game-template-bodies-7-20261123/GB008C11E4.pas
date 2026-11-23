unit GB008C11E4;
interface
function sub_008C11E4: Pointer;
function dep_008C0DCC: Pointer;
implementation
function dep_008C0DCC: Pointer;
begin Result := nil; end;
function sub_008C11E4: Pointer;
begin Result := dep_008C0DCC; end;
end.
