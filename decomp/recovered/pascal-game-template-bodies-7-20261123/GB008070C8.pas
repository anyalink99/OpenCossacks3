unit GB008070C8;
interface
function sub_008070C8: Pointer;
function dep_0080635C: Pointer;
implementation
function dep_0080635C: Pointer;
begin Result := nil; end;
function sub_008070C8: Pointer;
begin Result := dep_0080635C; end;
end.
