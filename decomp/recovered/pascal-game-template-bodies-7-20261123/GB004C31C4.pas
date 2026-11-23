unit GB004C31C4;
interface
function sub_004C31C4: Pointer;
function dep_0040CFA0: Pointer;
implementation
function dep_0040CFA0: Pointer;
begin Result := nil; end;
function sub_004C31C4: Pointer;
begin Result := dep_0040CFA0; end;
end.
