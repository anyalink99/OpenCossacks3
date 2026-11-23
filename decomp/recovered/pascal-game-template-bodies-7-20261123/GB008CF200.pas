unit GB008CF200;
interface
function sub_008CF200: Pointer;
function dep_008CE794: Pointer;
implementation
function dep_008CE794: Pointer;
begin Result := nil; end;
function sub_008CF200: Pointer;
begin Result := dep_008CE794; end;
end.
