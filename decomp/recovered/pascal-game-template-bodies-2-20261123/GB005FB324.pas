unit GB005FB324;
interface
procedure sub_005FB324(V: Pointer); stdcall;
function dep_005F0A7C: Pointer;
procedure dep_005F0CC0(P, V: Pointer);
implementation
function dep_005F0A7C: Pointer;
begin Result := nil; end;
procedure dep_005F0CC0(P, V: Pointer);
begin end;
procedure sub_005FB324(V: Pointer); stdcall;
begin dep_005F0CC0(dep_005F0A7C, V); end;
end.
