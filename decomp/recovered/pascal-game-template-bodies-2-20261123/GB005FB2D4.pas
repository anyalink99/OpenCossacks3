unit GB005FB2D4;
interface
function sub_005FB2D4(V: Pointer): Boolean; stdcall;
function dep_005FACE0(P: Pointer): Pointer; stdcall;
procedure dep_005FAB9C(P: Pointer); stdcall;
implementation
function dep_005FACE0(P: Pointer): Pointer; stdcall;
begin Result := nil; end;
procedure dep_005FAB9C(P: Pointer); stdcall;
begin end;
function sub_005FB2D4(V: Pointer): Boolean; stdcall;
begin dep_005FAB9C(dep_005FACE0(V)); Result := True; end;
end.
