unit GB004BDC7C;
interface
function sub_004BDC7C: Pointer;
function dep_004BDBB0: Pointer;
implementation
function dep_004BDBB0: Pointer;
begin Result := nil; end;
function sub_004BDC7C: Pointer;
begin Result := dep_004BDBB0; end;
end.
