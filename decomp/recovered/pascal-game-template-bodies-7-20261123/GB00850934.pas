unit GB00850934;
interface
function sub_00850934: Pointer;
function dep_00424DAC: Pointer;
implementation
function dep_00424DAC: Pointer;
begin Result := nil; end;
function sub_00850934: Pointer;
begin Result := dep_00424DAC; end;
end.
