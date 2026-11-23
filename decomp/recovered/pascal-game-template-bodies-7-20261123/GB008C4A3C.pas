unit GB008C4A3C;
interface
function sub_008C4A3C: Pointer;
function dep_00478FCC: Pointer;
implementation
function dep_00478FCC: Pointer;
begin Result := nil; end;
function sub_008C4A3C: Pointer;
begin Result := dep_00478FCC; end;
end.
