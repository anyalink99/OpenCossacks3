unit GB004A57B4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
function dep_004A6934(V: Single): Single;
procedure dep_004A35F4(var V: TVec4; S: Single);
procedure sub_004A57B4(var V: TVec4);
implementation
function dep_004A6934(V: Single): Single; begin Result := 0; end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
procedure sub_004A57B4(var V: TVec4);
var R: Single;
begin
  R := dep_004A6934(V.X * V.X + V.Y * V.Y + V.Z * V.Z + V.W * V.W);
  dep_004A35F4(V, R);
end;
end.
