unit GB006F9430;
interface
function sub_006F9430(V: Pointer): Integer; stdcall;
function dep_006ECC04(P: Pointer): Integer;
implementation
function dep_006ECC04(P: Pointer): Integer;
begin Result := 0; end;
function sub_006F9430(V: Pointer): Integer; stdcall;
begin if V <> nil then Result := dep_006ECC04(V) and 127 else Result := 0; end;
end.
