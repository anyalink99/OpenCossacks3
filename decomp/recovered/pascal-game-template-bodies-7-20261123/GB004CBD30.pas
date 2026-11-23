unit GB004CBD30;
interface
function sub_004CBD30: Pointer;
function dep_004CBD38: Pointer;
implementation
function dep_004CBD38: Pointer;
begin Result := nil; end;
function sub_004CBD30: Pointer;
begin Result := dep_004CBD38; end;
end.
