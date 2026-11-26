unit GB007B480C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$48-4-1] of Byte;
  F48: TVec3;
  procedure dep_007B3C28;
  function sub_007B480C(O: TX): Single;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(V: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A6520(V: Single): Single;
var dep_008FA5B4: TVec3;
implementation
procedure TX.dep_007B3C28; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin end;
function dep_004A67B8(V: Single): Single; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A6520(V: Single): Single; begin end;
function TX.sub_007B480C(O: TX): Single;
var V1, V2: TVec3;
begin
  dep_007B3C28;
  O.dep_007B3C28;
  V1 := dep_004A2504(O.F48, F48);
  V2 := dep_004A3308(V1);
  V1 := V2;
  Result := dep_004A67B8(dep_004A3528(dep_008FA5B4, V1));
  V2 := dep_004A2A60(dep_008FA5B4, V1);
  if V2.Y < 0 then
    Result := 2 * Pi - Result;
  Result := dep_004A6520(Result);
end;
end.
