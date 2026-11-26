unit GB007B4644;
//sym TX.sub_007B4644
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TVec3;
  function sub_007B4644: Single;
end;
var dep_008FA5B4: TVec3;
function dep_004A3564(const A: TVec3): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A6520(X: Single): Single;
implementation
function dep_004A3564(const A: TVec3): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function TX.sub_007B4644: Single;
var R, R2: TVec3;
begin
  R := dep_004A3564(F70);
  Result := dep_004A67B8(dep_004A3528(dep_008FA5B4, R));
  R2 := dep_004A2A60(dep_008FA5B4, R);
  if R2.Y < 0 then Result := 2 * Pi - Result;
  Result := dep_004A6520(Result);
end;
end.
