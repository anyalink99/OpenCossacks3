unit GB008EDC94;
interface
function sub_008EDC94: Pointer;
function dep_008ED038: Pointer;
implementation
function dep_008ED038: Pointer;
begin Result := nil; end;
function sub_008EDC94: Pointer;
begin Result := dep_008ED038; end;
end.
