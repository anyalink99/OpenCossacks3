unit GB004A8078;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
TX = class(TObject)
  function dep_004A5AD4(const A, B: TVec3): Single;
  function sub_004A8078(const P1, P2: TQuad): Single;
end;
implementation
{$W+}
function TX.dep_004A5AD4(const A, B: TVec3): Single; begin end;
function TX.sub_004A8078(const P1, P2: TQuad): Single;
var
  M: Single;
begin
  M := 3.4E38;
  if dep_004A5AD4(P1[0], P1[1]) < M then
    M := dep_004A5AD4(P1[0], P1[1]);
  if dep_004A5AD4(P1[1], P1[2]) < M then
    M := dep_004A5AD4(P1[1], P1[2]);
  if dep_004A5AD4(P1[2], P1[2]) < M then
    M := dep_004A5AD4(P1[2], P1[3]);
  if dep_004A5AD4(P1[3], P1[0]) < M then
    M := dep_004A5AD4(P1[3], P1[0]);
  if dep_004A5AD4(P2[0], P2[1]) < M then
    M := dep_004A5AD4(P2[0], P2[1]);
  if dep_004A5AD4(P2[1], P2[2]) < M then
    M := dep_004A5AD4(P2[1], P2[2]);
  if dep_004A5AD4(P2[2], P2[3]) < M then
    M := dep_004A5AD4(P2[2], P2[3]);
  if dep_004A5AD4(P2[3], P2[0]) < M then
    M := dep_004A5AD4(P2[3], P2[0]);
  if dep_004A5AD4(P1[0], P2[0]) < M then
    M := dep_004A5AD4(P1[0], P2[0]);
  if dep_004A5AD4(P1[1], P2[1]) < M then
    M := dep_004A5AD4(P1[1], P2[1]);
  if dep_004A5AD4(P1[2], P2[2]) < M then
    M := dep_004A5AD4(P1[2], P2[2]);
  if dep_004A5AD4(P1[3], P2[3]) < M then
    M := dep_004A5AD4(P1[3], P2[3]);
  Result := M;
end;
end.
