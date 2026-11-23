unit GB006F89BC;
interface
function sub_006F89BC: Pointer;
function dep_006ECE00: Pointer;
implementation
function dep_006ECE00: Pointer;
begin Result := nil; end;
function sub_006F89BC: Pointer;
begin Result := dep_006ECE00; end;
end.
