unit GB0050EF78;
interface
type
TVec = record X, Y, Z: Single; end;
function dep_004A2188(X, Y, Z: Single): TVec;
function dep_004A3858(const A, B: TVec): Boolean;
procedure dep_0050EC38(const A, B, C, D: TVec);
function dep_0050EE6C(const A, B, C, D: TVec): Single;
function dep_0050EEDC(const A, B, C, D: TVec; X, Y: Single): Single;
function sub_0050EF78(A, B, C, D: TVec; X, Y: Single): Integer;
implementation
function dep_004A2188(X, Y, Z: Single): TVec; begin end;
function dep_004A3858(const A, B: TVec): Boolean; begin Result := False; end;
procedure dep_0050EC38(const A, B, C, D: TVec); begin end;
function dep_0050EE6C(const A, B, C, D: TVec): Single; begin Result := 0; end;
function dep_0050EEDC(const A, B, C, D: TVec; X, Y: Single): Single; begin Result := 0; end;
function sub_0050EF78(A, B, C, D: TVec; X, Y: Single): Integer;
var S1, S2, S3: Single; V1, V2, V3, V4, V5: TVec; Same: Boolean;
begin
  V1 := dep_004A2188(A.X, 0, A.Z);
  V2 := dep_004A2188(B.X, 0, B.Z);
  V3 := dep_004A2188(C.X, 0, C.Z);
  V4 := dep_004A2188(D.X, 0, D.Z);
  V5 := dep_004A2188(X, 0, Y);
  if dep_004A3858(V5, V1) or dep_004A3858(V5, V2) or dep_004A3858(V5, V3) or dep_004A3858(V5, V4) then
    Result := 2
  else begin
    dep_0050EC38(V1, V2, V3, V4);
    S1 := dep_0050EE6C(V1, V2, V3, V4);
    S2 := dep_0050EEDC(V1, V2, V3, V4, X, Y);
    S3 := Abs(S1 - S2);
    Same := S3 / S1 < 0.0001;
    if Same then Result := 1 else Result := 0;
  end;
end;
end.
