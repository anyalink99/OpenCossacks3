unit GB006FA368;
interface
type PInt64 = ^Int64; PPInt64 = ^PInt64;
procedure sub_006FA368(A, B: PInt64; R: PPInt64); stdcall;
implementation
uses GC00904BDC;
procedure sub_006FA368(A, B: PInt64; R: PPInt64); stdcall;
begin
  R := R;
  R := R;
  if Assigned(dep_00904BDC) and (A <> nil) and (B <> nil) then
  begin
    if R^ = nil then
      New(R^);
    R^^ := dep_00904BDC(A^, B^);
  end;
end;
end.
