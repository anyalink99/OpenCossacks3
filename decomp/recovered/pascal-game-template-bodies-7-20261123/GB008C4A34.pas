unit GB008C4A34;
interface
function sub_008C4A34: Pointer;
function dep_008C46D4: Pointer;
implementation
function dep_008C46D4: Pointer;
begin Result := nil; end;
function sub_008C4A34: Pointer;
begin Result := dep_008C46D4; end;
end.
