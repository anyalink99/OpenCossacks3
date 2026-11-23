unit GB004D2004;
interface
function sub_004D2004: Pointer;
function dep_004D2914: Pointer;
implementation
function dep_004D2914: Pointer;
begin Result := nil; end;
function sub_004D2004: Pointer;
begin Result := dep_004D2914; end;
end.
