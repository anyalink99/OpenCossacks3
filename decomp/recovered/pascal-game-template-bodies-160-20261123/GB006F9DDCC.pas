unit GB006F9DDCC;
{$G+}
interface
uses GC006F9DDC;
type PInt64 = ^Int64;
procedure sub_006F9DDC(A: PInt64; var B: PInt64); stdcall;
implementation
procedure sub_006F9DDC(A: PInt64; var B: PInt64); stdcall;
var D: PInt64;
begin
  if Assigned(dep_00904B9C) and (A <> nil) then begin
    if B = nil then GetMem(B, 8);
    B^ := dep_00904B9C(A^);
    D := B;
  end;
end;
end.
