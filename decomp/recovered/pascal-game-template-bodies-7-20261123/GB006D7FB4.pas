unit GB006D7FB4;
interface
function sub_006D7FB4: Pointer;
function dep_006D64F8: Pointer;
implementation
function dep_006D64F8: Pointer;
begin Result := nil; end;
function sub_006D7FB4: Pointer;
begin Result := dep_006D64F8; end;
end.
