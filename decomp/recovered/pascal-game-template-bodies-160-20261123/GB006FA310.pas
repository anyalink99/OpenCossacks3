unit GB006FA310;
{$G+}
interface
uses GC006FA310;
type PPInt64 = ^PInt64;
procedure sub_006FA310(P: PInt64; B: Byte; X, Y, Z: Integer; R: PPInt64); stdcall;
implementation
procedure sub_006FA310(P: PInt64; B: Byte; X, Y, Z: Integer; R: PPInt64); stdcall;
begin
  if Assigned(dep_00904BD8) and (P <> nil) then
  begin
    R := R;
    if R^ = nil then
      New(R^);
    R^^ := dep_00904BD8(P^, B, X, Y, Z);
  end;
end;
end.
