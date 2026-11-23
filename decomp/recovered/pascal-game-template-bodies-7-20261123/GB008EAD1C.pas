unit GB008EAD1C;
interface
function sub_008EAD1C: Pointer;
function dep_008EAC18: Pointer;
implementation
function dep_008EAC18: Pointer;
begin Result := nil; end;
function sub_008EAD1C: Pointer;
begin Result := dep_008EAC18; end;
end.
