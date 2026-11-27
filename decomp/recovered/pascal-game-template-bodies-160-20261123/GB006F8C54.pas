unit GB006F8C54;
{$G+}
interface
uses GC006F8C54;
procedure dep_00703B14;
procedure sub_006F8C54(B: Boolean); stdcall;
implementation
procedure dep_00703B14; begin end;
procedure sub_006F8C54(B: Boolean); stdcall;
begin
  if not Assigned(dep_00904A54) then
    if B then dep_00904A54(@dep_00703B14) else dep_00904A54(nil);
end;
end.
