unit GB006CBF98;
interface
function sub_006CBF98: Pointer;
function dep_006CBB9C: Pointer;
implementation
function dep_006CBB9C: Pointer;
begin Result := nil; end;
function sub_006CBF98: Pointer;
begin Result := dep_006CBB9C; end;
end.
