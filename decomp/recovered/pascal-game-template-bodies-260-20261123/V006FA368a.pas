unit V006FA368a;
interface
type PInt64 = ^Int64; PPInt64 = ^PInt64;
procedure sub_006FA368(A, B: PInt64; R: PPInt64); stdcall;
implementation
uses GC00904BDC;
procedure sub_006FA368(A, B: PInt64; R: PPInt64); stdcall;
begin
  if not Assigned(dep_00904BDC) or (A = nil) or (B = nil) then Exit;
  if R^ = nil then
    New(R^);
  R^^ := dep_00904BDC(A^, B^);
end;
end.
