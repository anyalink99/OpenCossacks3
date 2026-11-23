unit GB005FB2BC;
interface
function sub_005FB2BC(V: Pointer): Boolean; stdcall;
function dep_005FACE0(P: Pointer): Pointer; stdcall;
procedure dep_005FAC50(P: Pointer); stdcall;
implementation
function dep_005FACE0(P: Pointer): Pointer; stdcall;
begin Result := nil; end;
procedure dep_005FAC50(P: Pointer); stdcall;
begin end;
function sub_005FB2BC(V: Pointer): Boolean; stdcall;
begin dep_005FAC50(dep_005FACE0(V)); Result := True; end;
end.
