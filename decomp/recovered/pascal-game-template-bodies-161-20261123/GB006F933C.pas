unit GB006F933C;
interface
{$G+}
uses GC006F933C;
procedure sub_006F933C(var A, B, C, D: Integer); stdcall;
implementation
procedure sub_006F933C(var A, B, C, D: Integer); stdcall;
var R: TSID;
begin
  if Assigned(dep_00904A7C) then begin
    dep_00904A7C(R);
    A := dep_006ECBE8(R);
    B := dep_006ECBEC(R);
    C := dep_006ECC04(R) and $7F;
    D := dep_006ECC0C(R) and $7F;
  end else begin
    A := 0;
    B := 0;
    C := 0;
    D := 0;
  end;
end;
end.
