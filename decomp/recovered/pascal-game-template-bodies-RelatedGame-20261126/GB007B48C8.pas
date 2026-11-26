unit GB007B48C8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TVec3;
  function sub_007B48C8: Single;
end;
var dep_008FA5B4: TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A6520(S: Single): Single;
implementation
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A6520(S: Single): Single; begin Result := 0; end;
function TX.sub_007B48C8: Single;
var V: TVec3;
begin
  Result := dep_004A67B8(dep_004A3528(dep_008FA5B4, F54));
  V := dep_004A2A60(dep_008FA5B4, F54);
  if V.Y < 0 then
    Result := 2 * Pi - Result;
  Result := dep_004A6520(Result);
end;
end.
