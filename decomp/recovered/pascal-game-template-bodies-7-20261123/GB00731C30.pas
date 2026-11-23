unit GB00731C30;
interface
function sub_00731C30: Pointer;
function dep_00731B6C: Pointer;
implementation
function dep_00731B6C: Pointer;
begin Result := nil; end;
function sub_00731C30: Pointer;
begin Result := dep_00731B6C; end;
end.
