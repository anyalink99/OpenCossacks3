unit V006FA264a;
{$G+}
interface
uses GC006FA264;
procedure sub_006FA264(P1: PInt64; P2: PInteger; P3: Integer; var P4: PInt64); stdcall;
implementation
procedure sub_006FA264(P1: PInt64; P2: PInteger; P3: Integer; var P4: PInt64); stdcall;
begin
  if not Assigned(dep_00904BD0) or (P1 = nil) then Exit;
  if P4 = nil then New(P4);
  P4^ := dep_00904BD0(P1^, P2^, P3);
end;
end.
