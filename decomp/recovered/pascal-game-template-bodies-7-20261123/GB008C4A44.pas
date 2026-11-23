unit GB008C4A44;
interface
function sub_008C4A44: Pointer;
function dep_008C4858: Pointer;
implementation
function dep_008C4858: Pointer;
begin Result := nil; end;
function sub_008C4A44: Pointer;
begin Result := dep_008C4858; end;
end.
