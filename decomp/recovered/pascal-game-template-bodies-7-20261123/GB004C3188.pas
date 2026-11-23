unit GB004C3188;
interface
function sub_004C3188: Pointer;
function dep_0040CEC0: Pointer;
implementation
function dep_0040CEC0: Pointer;
begin Result := nil; end;
function sub_004C3188: Pointer;
begin Result := dep_0040CEC0; end;
end.
