unit GB008070D0;
interface
function sub_008070D0: Pointer;
function dep_008065D8: Pointer;
implementation
function dep_008065D8: Pointer;
begin Result := nil; end;
function sub_008070D0: Pointer;
begin Result := dep_008065D8; end;
end.
