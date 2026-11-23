unit GB00705DB4;
interface
function sub_00705DB4: Pointer;
function dep_00872CE4: Pointer;
implementation
function dep_00872CE4: Pointer;
begin Result := nil; end;
function sub_00705DB4: Pointer;
begin Result := dep_00872CE4; end;
end.
