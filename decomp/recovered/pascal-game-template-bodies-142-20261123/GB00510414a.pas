unit GB00510414a;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
function dep_004A2504(const A: TVec3; const B: TVec3): TVec3;
function dep_004A3528(const A: TVec3; const B: TVec3): Single;
function dep_004A64E4(V: Single): Extended;
function sub_00510414(A: PVec3; B: PVec3; C: PVec3; Angle: Single): Boolean;
implementation
function dep_004A2504(const A: TVec3; const B: TVec3): TVec3; begin end;
function dep_004A3528(const A: TVec3; const B: TVec3): Single; begin Result := 0; end;
function dep_004A64E4(V: Single): Extended; begin Result := 0; end;
function sub_00510414(A: PVec3; B: PVec3; C: PVec3; Angle: Single): Boolean;
var V: TVec3; D: Single; VA: Integer absolute V;
begin
  V := dep_004A2504(C^, A^);
  D := dep_004A3528(B^, V);
  if Cos(dep_004A64E4(Angle)) <= D then Result := True else Result := False;
end;
end.
