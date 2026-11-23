unit GB004F0BDC;
interface
function sub_004F0BDC: Pointer;
function dep_004260B4: Pointer;
implementation
function dep_004260B4: Pointer;
begin Result := nil; end;
function sub_004F0BDC: Pointer;
begin Result := dep_004260B4; end;
end.
