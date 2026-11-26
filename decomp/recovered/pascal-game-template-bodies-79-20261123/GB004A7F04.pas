unit GB004A7F04;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TPl = array[0..5] of TVec4;
TM = record A: array[0..15] of Single; end;
PM = ^TM;
function sub_004A7F04(M: PM; const P: TPl): Boolean;
function dep_004A582C(const V: TVec4; const M: TM): Single;
implementation
function dep_004A582C(const V: TVec4; const M: TM): Single; begin Result := 0; end;
function sub_004A7F04(M: PM; const P: TPl): Boolean;
var A, B, C, D, F, E: Single;
begin
  A := dep_004A582C(P[0], M^);
  B := dep_004A582C(P[2], M^);
  C := dep_004A582C(P[1], M^);
  D := dep_004A582C(P[3], M^);
  E := dep_004A582C(P[4], M^);
  F := dep_004A582C(P[5], M^);
  Result := (A > 0) and (B > 0) and (C > 0) and (D > 0) and (E > 0) and (F > 0);
end;
end.
