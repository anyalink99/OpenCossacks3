unit GB006F89C4;
interface
function sub_006F89C4: Pointer;
function dep_006ECE58: Pointer;
implementation
function dep_006ECE58: Pointer;
begin Result := nil; end;
function sub_006F89C4: Pointer;
begin Result := dep_006ECE58; end;
end.
