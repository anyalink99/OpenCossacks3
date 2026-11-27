unit GB006FA210;
{$G+}
interface
uses GC006FA210;
type PPInt64 = ^PInt64;
procedure sub_006FA210(P: PInt64; B: Byte; X, Y: Integer; R: PPInt64); stdcall;
implementation
procedure sub_006FA210(P: PInt64; B: Byte; X, Y: Integer; R: PPInt64); stdcall;
begin
  if Assigned(dep_00904BCC) and (P <> nil) then
  begin
    R := R;
    if R^ = nil then
      New(R^);
    R^^ := dep_00904BCC(P^, B, X, Y);
  end;
end;
end.
