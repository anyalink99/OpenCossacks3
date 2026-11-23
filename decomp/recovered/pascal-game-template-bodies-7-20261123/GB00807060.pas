unit GB00807060;
interface
function sub_00807060: Pointer;
function dep_00806EE4: Pointer;
implementation
function dep_00806EE4: Pointer;
begin Result := nil; end;
function sub_00807060: Pointer;
begin Result := dep_00806EE4; end;
end.
