unit GB004CAF54;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = record X, Y, Z, W: Single; end;
TMatrix = record X, Y, Z, W: TVec4; end;
TX = class(TObject)
  function dep_004CC268: TMatrix;
  function dep_004CA4F8(var V: TVec3): TVec3;
  procedure dep_004CC298(const M: TMatrix);
  procedure sub_004CAF54(A, B, C: Single);
end;
var dep_008FC834: PVec3;
var dep_008FC6BC: PVec3;
var dep_008FC358: PVec3;
procedure dep_004A21B4(var V: TVec3; const S: TVec3);
function dep_004A64E4(X: Single): Single;
function dep_004A3F34(const Axis: TVec3; Angle: Single): TMatrix;
function dep_004A405C(const A, B: TMatrix): TMatrix;
implementation
function TX.dep_004CC268: TMatrix; begin end;
function TX.dep_004CA4F8(var V: TVec3): TVec3; begin end;
procedure TX.dep_004CC298(const M: TMatrix); begin end;
procedure dep_004A21B4(var V: TVec3; const S: TVec3); begin end;
function dep_004A64E4(X: Single): Single; begin end;
function dep_004A3F34(const Axis: TVec3; Angle: Single): TMatrix; begin end;
function dep_004A405C(const A, B: TMatrix): TMatrix; begin end;
procedure TX.sub_004CAF54(A, B, C: Single);
var
  M: TMatrix;
  Axis: TVec3;
begin
  M := dep_004CC268;
  if A <> 0 then
  begin
    dep_004A21B4(Axis, dep_004CA4F8(dep_008FC834^));
    M := dep_004A405C(dep_004A3F34(Axis, -dep_004A64E4(A)), M);
  end;
  if B <> 0 then
  begin
    dep_004A21B4(Axis, dep_004CA4F8(dep_008FC6BC^));
    M := dep_004A405C(dep_004A3F34(Axis, -dep_004A64E4(B)), M);
  end;
  if C <> 0 then
  begin
    dep_004A21B4(Axis, dep_004CA4F8(dep_008FC358^));
    M := dep_004A405C(dep_004A3F34(Axis, -dep_004A64E4(C)), M);
  end;
  dep_004CC298(M);
end;
end.
