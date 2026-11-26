unit GB00528F94;
interface
procedure dep_004039EC(var A; B: Pointer; C: Integer);
procedure sub_00528F94(var A; B: Pointer); stdcall;
implementation
procedure dep_004039EC(var A; B: Pointer; C: Integer); begin end;
procedure sub_00528F94(var A; B: Pointer); stdcall;
begin
  dep_004039EC(A, B, 0);
end;
end.