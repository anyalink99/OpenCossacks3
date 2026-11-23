unit GB004C3180;
interface
function sub_004C3180: Pointer;
function dep_0040CFF8: Pointer;
implementation
function dep_0040CFF8: Pointer;
begin Result := nil; end;
function sub_004C3180: Pointer;
begin Result := dep_0040CFF8; end;
end.
