unit GB00770FF0;
interface
function sub_00770FF0: Pointer;
function dep_00770E8C: Pointer;
implementation
function dep_00770E8C: Pointer;
begin Result := nil; end;
function sub_00770FF0: Pointer;
begin Result := dep_00770E8C; end;
end.
