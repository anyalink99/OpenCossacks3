unit GB00818554;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TX = class(TObject)
  procedure sub_00818554(var P: Single; var Q: TVec4; A, B, C: Single);
end;
var dep_008FBD2C: PVec4;
function dep_004A323C(A, B: Single): Single;
implementation
function dep_004A323C(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_00818554(var P: Single; var Q: TVec4; A, B, C: Single);
begin
  P := dep_004A323C(A, B);
  P := Cos(P * 12) / ((6.28 * P + 1) * 2);
  Q := dep_008FBD2C^;
end;
end.