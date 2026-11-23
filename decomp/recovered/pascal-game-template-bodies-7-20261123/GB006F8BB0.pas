unit GB006F8BB0;
interface
function sub_006F8BB0: Pointer;
function dep_006F415C: Pointer;
implementation
function dep_006F415C: Pointer;
begin Result := nil; end;
function sub_006F8BB0: Pointer;
begin Result := dep_006F415C; end;
end.
