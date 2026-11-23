unit GB008185E8;
interface
function sub_008185E8: Pointer;
function dep_008185F0: Pointer;
implementation
function dep_008185F0: Pointer;
begin Result := nil; end;
function sub_008185E8: Pointer;
begin Result := dep_008185F0; end;
end.
