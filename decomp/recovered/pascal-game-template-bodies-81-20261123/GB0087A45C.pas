unit GB0087A45C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  procedure sub_0087A45C(var Out: TVec3; var S: Single; V: TVec3);
end;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
implementation
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
procedure TX.sub_0087A45C(var Out: TVec3; var S: Single; V: TVec3);
var T: TVec3;
begin
  T := dep_004A368C(V, 2 * S);
  Out.X := (Random - 0.5) * T.X;
  Out.Y := (Random - 0.5) * T.Y;
  Out.Z := (Random - 0.5) * T.Z;
end;
end.
