unit GB008EAD14;
interface
function sub_008EAD14: Pointer;
function dep_008EAC64: Pointer;
implementation
function dep_008EAC64: Pointer;
begin Result := nil; end;
function sub_008EAD14: Pointer;
begin Result := dep_008EAC64; end;
end.
