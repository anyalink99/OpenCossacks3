unit GB00744BA0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = array[0..3, 0..3] of Single;
TR = class(TObject)
  procedure dep_00890C7C(const V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TQ = class(TObject)
  Pad: array[4..$47] of Byte;
  F48: TR;
  F4C: TR;
end;
TP = class(TObject)
  F4: TQ;
  Pad: array[8..$1F] of Byte;
  F20: TVec3;
  F2C: TVec3;
end;
TOw = class(TObject)
  procedure Outer(S: Single);
end;
function dep_004A3F34(const V: TVec3; S: Single): TMat;
function dep_004A4910(const V: TVec3; const M: TMat): TVec3;
implementation
procedure TR.dep_00890C7C(const V: TVec3); begin end;
procedure TR.dep_00890D00(const V: TVec3); begin end;
function dep_004A3F34(const V: TVec3; S: Single): TMat; begin end;
function dep_004A4910(const V: TVec3; const M: TMat): TVec3; begin end;
procedure TOw.Outer(S: Single);
var V: TVec3;
  procedure sub_00744BA0(P: TP);
  var M: TMat; W: TVec3;
  begin
    M := dep_004A3F34(V, S);
    W := dep_004A4910(P.F2C, M);
    P.F4.F4C.dep_00890C7C(W);
    W := dep_004A4910(P.F20, M);
    P.F4.F48.dep_00890D00(W);
  end;
begin
  V.X := 0;
  sub_00744BA0(nil);
end;
end.
