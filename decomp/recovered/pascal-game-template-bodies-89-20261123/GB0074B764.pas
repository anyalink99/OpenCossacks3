//@TS.sub_0074B764
unit GB0074B764;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQ = class(TObject)
  procedure dep_004A2A60(const V: TVec3; X: Pointer);
end;
TS = class(TObject)
  function dep_0074B74C: TVec3;
  procedure sub_0074B764(X: Pointer);
end;
var dep_008FC6BC: TQ;
implementation
procedure TQ.dep_004A2A60(const V: TVec3; X: Pointer); begin end;
function TS.dep_0074B74C: TVec3; begin end;
procedure TS.sub_0074B764(X: Pointer);
var V: TVec3;
begin
  V := dep_0074B74C;
  dep_008FC6BC.dep_004A2A60(V, X);
end;
end.
