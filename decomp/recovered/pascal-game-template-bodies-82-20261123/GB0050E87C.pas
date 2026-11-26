unit GB0050E87C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = record A, B, C, D: TVec3; end;
function dep_004A3858(const A: TVec3; const B: TVec3): Boolean;
function sub_0050E87C(const A: TM; const B: TM): Boolean;
implementation
function dep_004A3858(const A: TVec3; const B: TVec3): Boolean; begin Result := False; end;
function sub_0050E87C(const A: TM; const B: TM): Boolean;
begin
  Result := False;
  if dep_004A3858(A.A, B.A) and dep_004A3858(A.B, B.B) and dep_004A3858(A.C, B.C) and dep_004A3858(A.D, B.D) then
    Result := True;
end;
end.
