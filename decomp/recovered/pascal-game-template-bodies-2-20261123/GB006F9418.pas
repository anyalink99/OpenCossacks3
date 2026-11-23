unit GB006F9418;
interface
function sub_006F9418(V: Pointer): Integer; stdcall;
function dep_006ECBEC(P: Pointer): Integer;
implementation
function dep_006ECBEC(P: Pointer): Integer;
begin Result := 0; end;
function sub_006F9418(V: Pointer): Integer; stdcall;
begin if V <> nil then Result := dep_006ECBEC(V) else Result := 0; end;
end.
