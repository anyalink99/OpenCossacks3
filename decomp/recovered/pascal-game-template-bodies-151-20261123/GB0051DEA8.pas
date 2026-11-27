unit GB0051DEA8;
interface
procedure dep_0040CB04(P: Pointer; Q: Pointer);
procedure sub_0051DEA8(P: Pointer); stdcall;
implementation
procedure dep_0040CB04(P: Pointer; Q: Pointer); begin end;
procedure sub_0051DEA8(P: Pointer); stdcall;
begin
  dep_0040CB04(P, nil);
end;
end.
