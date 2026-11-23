unit GB007775D4;
interface
function sub_007775D4: Pointer;
function dep_004C9A0C: Pointer;
implementation
function dep_004C9A0C: Pointer;
begin Result := nil; end;
function sub_007775D4: Pointer;
begin Result := dep_004C9A0C; end;
end.
