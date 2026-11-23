unit GB005FB194;
interface
procedure sub_005FB194(A, B, C: Pointer); stdcall;
function dep_005FACE0(P: Pointer): Pointer; stdcall;
procedure dep_005FA5D8(P, A, B: Pointer);
implementation
function dep_005FACE0(P: Pointer): Pointer; stdcall;
begin Result := nil; end;
procedure dep_005FA5D8(P, A, B: Pointer);
begin end;
procedure sub_005FB194(A, B, C: Pointer); stdcall;
begin dep_005FA5D8(dep_005FACE0(C), A, B); end;
end.
