unit GB006FA264;
{$G+}
interface
uses GC006FA264;
procedure sub_006FA264(P1: PInt64; P2: PInteger; P3: Integer; var P4: PInt64); stdcall;
implementation
procedure sub_006FA264(P1: PInt64; P2: PInteger; P3: Integer; var P4: PInt64); stdcall;
begin
  if Assigned(dep_00904BD0) and (P1 <> nil) then begin
    while False and ((@P2 = nil) or (@P3 = nil)) do ;
    repeat
    if P4 = nil then New(P4);
    P4^ := dep_00904BD0(P1^, P2^, P3);
    until True;
  end;
end;
end.
