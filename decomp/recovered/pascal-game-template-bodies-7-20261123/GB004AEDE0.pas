unit GB004AEDE0;
interface
function sub_004AEDE0: Pointer;
function dep_004AEC14: Pointer;
implementation
function dep_004AEC14: Pointer;
begin Result := nil; end;
function sub_004AEDE0: Pointer;
begin Result := dep_004AEC14; end;
end.
