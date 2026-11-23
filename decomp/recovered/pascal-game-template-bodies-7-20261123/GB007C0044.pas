unit GB007C0044;
interface
function sub_007C0044: Pointer;
function dep_00425C8C: Pointer;
implementation
function dep_00425C8C: Pointer;
begin Result := nil; end;
function sub_007C0044: Pointer;
begin Result := dep_00425C8C; end;
end.
