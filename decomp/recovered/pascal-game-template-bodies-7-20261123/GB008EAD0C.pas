unit GB008EAD0C;
interface
function sub_008EAD0C: Pointer;
function dep_008EAB7C: Pointer;
implementation
function dep_008EAB7C: Pointer;
begin Result := nil; end;
function sub_008EAD0C: Pointer;
begin Result := dep_008EAB7C; end;
end.
