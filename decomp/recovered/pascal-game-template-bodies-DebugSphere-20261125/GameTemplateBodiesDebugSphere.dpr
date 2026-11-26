library GameTemplateBodiesDebugSphere;
uses
  DebugSphereGeometry;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @DebugSphereGeometry.DebugDrawSphere;
end.
