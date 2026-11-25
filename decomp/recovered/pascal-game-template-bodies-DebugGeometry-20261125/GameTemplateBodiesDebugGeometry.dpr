library GameTemplateBodiesDebugGeometry;
uses
  DebugGeometry;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @DebugGeometry.Segment;
  Keep[1] := @DebugGeometry.DebugDrawBox;
  Keep[2] := @DebugGeometry.DebugDrawAxis;
end.
