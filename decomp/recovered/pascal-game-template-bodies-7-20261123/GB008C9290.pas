unit GB008C9290;
interface
function sub_008C9290: Pointer;
function dep_008C55F0: Pointer;
implementation
function dep_008C55F0: Pointer;
begin Result := nil; end;
function sub_008C9290: Pointer;
begin Result := dep_008C55F0; end;
end.
