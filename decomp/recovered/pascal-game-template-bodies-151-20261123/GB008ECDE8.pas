unit GB008ECDE8;
interface
procedure sub_008ECDE8(A: Single); stdcall;
implementation
uses GC00900034;
procedure dep_008E9374(A: Single); stdcall; begin end;
procedure dep_008E9398; begin end;
procedure dep_0047C6C8(P: Pointer); begin end;
procedure sub_008ECDE8(A: Single); stdcall;
begin
  dep_008E9374(A);
  dep_008E9398;
  dep_0047C6C8(dep_00900034);
end;
end.
