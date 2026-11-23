unit GB004C31CC;
interface
function sub_004C31CC: Pointer;
function dep_0040CFC4: Pointer;
implementation
function dep_0040CFC4: Pointer;
begin Result := nil; end;
function sub_004C31CC: Pointer;
begin Result := dep_0040CFC4; end;
end.
