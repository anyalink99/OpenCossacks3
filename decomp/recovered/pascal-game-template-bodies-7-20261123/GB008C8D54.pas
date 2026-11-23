unit GB008C8D54;
interface
function sub_008C8D54: Pointer;
function dep_008C8058: Pointer;
implementation
function dep_008C8058: Pointer;
begin Result := nil; end;
function sub_008C8D54: Pointer;
begin Result := dep_008C8058; end;
end.
