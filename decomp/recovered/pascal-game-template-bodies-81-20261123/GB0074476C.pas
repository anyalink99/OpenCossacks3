unit GB0074476C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class(TObject)
  function dep_004A597C(const A, B: TVec3): TVec3;
  function dep_004A3910(const V: TVec3): Single;
end;
TX = class(TObject)
  Pad: array[0..$110-4-1] of Byte;
  F110: Single;
  Pad2: array[0..$134-$114-1] of Byte;
  F134: TVec3;
  F140: TVec3;
  function sub_0074476C(P: TP; var V: TVec3): Boolean;
end;
implementation
function TP.dep_004A597C(const A, B: TVec3): TVec3; begin end;
function TP.dep_004A3910(const V: TVec3): Single; begin Result := 0; end;
function TX.sub_0074476C(P: TP; var V: TVec3): Boolean;
var S: Single; T: TVec3;
begin
  T := P.dep_004A597C(F134, F140);
  V := T;
  S := P.dep_004A3910(V);
  Result := S <= F110;
end;
end.
