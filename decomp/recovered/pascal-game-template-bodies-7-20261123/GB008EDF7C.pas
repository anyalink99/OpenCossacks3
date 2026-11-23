unit GB008EDF7C;
interface
function sub_008EDF7C: Pointer;
function dep_008EABC8: Pointer;
implementation
function dep_008EABC8: Pointer;
begin Result := nil; end;
function sub_008EDF7C: Pointer;
begin Result := dep_008EABC8; end;
end.
