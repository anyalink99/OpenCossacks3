unit GB006CBF90;
interface
function sub_006CBF90: Pointer;
function dep_006CBA2C: Pointer;
implementation
function dep_006CBA2C: Pointer;
begin Result := nil; end;
function sub_006CBF90: Pointer;
begin Result := dep_006CBA2C; end;
end.
