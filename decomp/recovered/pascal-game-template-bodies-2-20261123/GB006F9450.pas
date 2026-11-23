unit GB006F9450;
interface
function sub_006F9450(V: Pointer): Integer; stdcall;
function dep_006ECC0C(P: Pointer): Integer;
implementation
function dep_006ECC0C(P: Pointer): Integer;
begin Result := 0; end;
function sub_006F9450(V: Pointer): Integer; stdcall;
begin if V <> nil then Result := dep_006ECC0C(V) and 127 else Result := 0; end;
end.
