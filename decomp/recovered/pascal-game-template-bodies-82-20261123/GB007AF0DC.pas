unit GB007AF0DC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TA;
  function sub_007AF0DC: Single;
end;
var dep_008FC834: PVec3;
function dep_004A2144(X: Single; Y: Single; Z: Single): TVec3;
function dep_004A3528(const A: TVec3; B: PVec3): Single;
function dep_004A67B8(V: Single): Extended;
implementation
function dep_004A2144(X: Single; Y: Single; Z: Single): TVec3; begin end;
function dep_004A3528(const A: TVec3; B: PVec3): Single; begin Result := 0; end;
function dep_004A67B8(V: Single): Extended; begin Result := 0; end;
function TX.sub_007AF0DC: Single;
var V: TVec3;
begin
  V := dep_004A2144(F44.F1C, 0, F44.F24);
  Result := dep_004A67B8(dep_004A3528(V, dep_008FC834));
end;
end.
