unit GB005F29BC;
interface
type
TVec = record X, Y, Z, W: Single; end;
TB = class(TObject) public
  FPad: array[0..$17] of Byte; F1C: TVec;
  procedure dep_00890B1C(const V: TVec; S: Single);
end;
TS = class(TObject) public
  FPad: array[0..$B] of Byte; F10: TB;
  procedure sub_005F29BC(const V: TVec; K: Single);
end;
function dep_004A29E8(const A, B: TVec): Single;
function dep_004A3278(const V: TVec): Single;
implementation
procedure TB.dep_00890B1C(const V: TVec; S: Single); begin end;
function dep_004A29E8(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A3278(const V: TVec): Single; begin Result := 0; end;
procedure TS.sub_005F29BC(const V: TVec; K: Single);
var D: Single;
begin
  D := dep_004A29E8(F10.F1C, V);
  if D < 0 then
    F10.dep_00890B1C(V, (-D / dep_004A3278(V)) * (1 + K));
end;
end.
