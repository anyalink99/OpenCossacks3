unit GB00406D5C;
interface
procedure dep_00406D7C(a: Pointer; typeInfo: Pointer; index, count : Integer; var Result: Pointer);
procedure dep_00406E7C(var a: Pointer; typeInfo: Pointer);
procedure _DynArrayCopy(a: Pointer; typeInfo: Pointer; var Result: Pointer);
implementation
procedure dep_00406D7C(a: Pointer; typeInfo: Pointer; index, count : Integer; var Result: Pointer); begin end;
procedure dep_00406E7C(var a: Pointer; typeInfo: Pointer); begin end;
procedure _DynArrayCopy(a: Pointer; typeInfo: Pointer; var Result: Pointer);
begin
  if a <> nil then
    dep_00406D7C(a, typeInfo, 0, PLongint(PChar(a)-4)^, Result)
  else
    dep_00406E7C(Result, typeInfo);
end;
end.
