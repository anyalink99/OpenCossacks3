unit GB004A77F8;
interface
type
TVec3 = record X, Y, Z: Single; end;
function dep_004A2A40(const C, A, B: TVec3): Single;
procedure dep_004A2968(const A, B: TVec3; T: Single; var R);
function dep_004A396C(const C: TVec3; const V): Single;
function sub_004A77F8(const A, B, C: TVec3; R: Single; var V1, V2: TVec3): Boolean;
implementation
function dep_004A2A40(const C, A, B: TVec3): Single; begin end;
procedure dep_004A2968(const A, B: TVec3; T: Single; var R); begin end;
function dep_004A396C(const C: TVec3; const V): Single; begin end;
function sub_004A77F8(const A, B, C: TVec3; R: Single; var V1, V2: TVec3): Boolean;
var T, D: Single; V: array[0..3] of Single;
begin
  T := dep_004A2A40(C, A, B);
  dep_004A2968(A, B, T, V);
  D := R * R - dep_004A396C(C, V);
  if PInteger(@D)^ >= 0 then
  begin
    D := Sqrt(D);
    dep_004A2968(A, B, T - D, V1);
    dep_004A2968(A, B, T + D, V2);
    Result := True;
  end
  else
    Result := False;
end;
end.
