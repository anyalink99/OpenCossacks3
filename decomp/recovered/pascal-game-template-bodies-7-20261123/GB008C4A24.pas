unit GB008C4A24;
interface
function sub_008C4A24: Pointer;
function dep_008C4300: Pointer;
implementation
function dep_008C4300: Pointer;
begin Result := nil; end;
function sub_008C4A24: Pointer;
begin Result := dep_008C4300; end;
end.
