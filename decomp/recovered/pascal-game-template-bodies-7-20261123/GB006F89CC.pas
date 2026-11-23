unit GB006F89CC;
interface
function sub_006F89CC: Pointer;
function dep_006ECE64: Pointer;
implementation
function dep_006ECE64: Pointer;
begin Result := nil; end;
function sub_006F89CC: Pointer;
begin Result := dep_006ECE64; end;
end.
