unit GB008EAD24;
interface
function sub_008EAD24: Pointer;
function dep_008EA5E8: Pointer;
implementation
function dep_008EA5E8: Pointer;
begin Result := nil; end;
function sub_008EAD24: Pointer;
begin Result := dep_008EA5E8; end;
end.
