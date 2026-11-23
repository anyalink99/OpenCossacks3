unit GB006F9400;
interface
function sub_006F9400(V: Pointer): Integer; stdcall;
function dep_006ECBE8(P: Pointer): Integer;
implementation
function dep_006ECBE8(P: Pointer): Integer;
begin Result := 0; end;
function sub_006F9400(V: Pointer): Integer; stdcall;
begin if V <> nil then Result := dep_006ECBE8(V) else Result := 0; end;
end.
