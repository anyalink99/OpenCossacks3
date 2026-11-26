unit GB007CC578;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMat = record X, Y, Z, W: TVec4; end;
TQ = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TG = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48, F4C: TQ;
end;
TPR = record A: array[0..3] of Integer; end;
TP = ^TPR;
PMat = ^TMat;
TR = object A: array[0..15] of Single; procedure dep_004A4910(var M: TMat; const P: TPR); end;
TV = class(TObject)
  Pad0: array[0..$F4-5] of Byte;
  F1C: TR;
  function dep_004CA360: TVec4;
  function dep_004CA3B8: TVec4;
  procedure sub_007CC578(P: TP);
end;
function dep_004A2A94(const A, B: TVec4): TVec4;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A225C(var D: TVec4; X, Y, Z, W: Single);
procedure dep_004A3418(var V: TVec4);
implementation
function TV.dep_004CA360: TVec4; begin end;
function TV.dep_004CA3B8: TVec4; begin end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A225C(var D: TVec4; X, Y, Z, W: Single); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure TR.dep_004A4910(var M: TMat; const P: TPR); begin end;
procedure TV.sub_007CC578(P: TP);
var M: TMat; V: TVec4;
begin
  with M do begin
    V := dep_004A2A94(dep_004CA3B8, dep_004CA360);
    dep_004A229C(X, V);
    V := dep_004CA3B8;
    dep_004A229C(Y, V);
    V := dep_004CA360;
    dep_004A229C(Z, V);
    dep_004A225C(W, 0, 0, 0, 0);
    X.W := 0;
    Y.W := 0;
    Z.W := 0;
    W.W := 0;
    dep_004A3418(X);
    dep_004A3418(Y);
    dep_004A3418(Z);
    F1C.dep_004A4910(M, P^);
  end;
end;
end.
