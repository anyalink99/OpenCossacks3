unit GB0079FD94;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TQuad = array[0..3] of TVec3;
T14 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Integer;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: T14;
  Pad1: array[0..$88-$18-1] of Byte;
  F88: Single;
  F8C: Single;
  Pad2: array[0..$E8-$90-1] of Byte;
  FE8: TVec3;
  FF4: Single;
end;
TQ = class(TObject)
  procedure dep_0085DB28(const Q: TQuad; var A, B, C, D: Single);
end;
T38 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: T38;
  Pad1: array[0..$4C-$3C-1] of Byte;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  procedure sub_0079FD94(P: TB);
end;
var dep_008FC6BC: PVec3;
function dep_004A64E4(X: Single): Single;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single);
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure TQ.dep_0085DB28(const Q: TQuad; var A, B, C, D: Single); begin end;
function dep_004A64E4(X: Single): Single; begin end;
procedure dep_004A3A84(var V: TVec3; var Axis: TVec3; Angle: Single); begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_0079FD94(P: TB);
var
  W, H: Single;
  V1, V2: TVec3;
  Q: TQuad;
begin
  P := P;
  with P.F14 do
  begin
    W := F10 * P.F88;
    H := F18 * P.F8C;
  end;
  V1.X := -Sin(dep_004A64E4(P.FF4));
  V1.Y := 0;
  V1.Z := -Cos(dep_004A64E4(P.FF4));
  V2 := V1;
  dep_004A3A84(V2, dep_008FC6BC^, Pi / 2);
  Q[0] := dep_004A2338(P.FE8, dep_004A368C(V2, W / 2));
  Q[1] := dep_004A2338(Q[0], dep_004A368C(V1, -H));
  Q[2] := dep_004A2338(Q[1], dep_004A368C(V2, -W));
  Q[3] := dep_004A2338(Q[2], dep_004A368C(V1, H));
  F38.FC.dep_0085DB28(Q, F4C, F54, F50, F58);
end;
end.
