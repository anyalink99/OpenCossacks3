unit GB0050EEDC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPl = record A, B, C: Single; end;
function dep_004A2188(X, Y, Z: Single): TPl;
function dep_004A6D20(const L: TPl; const A, B: TVec3): Single;
function sub_0050EEDC(A, B, C, D: TVec3; P5, P6: Single): Single;
implementation
function dep_004A2188(X, Y, Z: Single): TPl; begin end;
function dep_004A6D20(const L: TPl; const A, B: TVec3): Single; begin Result := 0; end;
function sub_0050EEDC(A, B, C, D: TVec3; P5, P6: Single): Single;
var L: TPl;
begin
  L := dep_004A2188(P5, 0, P6);
  Result := dep_004A6D20(L, A, B) + dep_004A6D20(L, B, C) + dep_004A6D20(L, C, D) + dep_004A6D20(L, D, A);
end;
end.
