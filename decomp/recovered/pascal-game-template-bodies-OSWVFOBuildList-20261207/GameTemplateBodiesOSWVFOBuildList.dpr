library GameTemplateBodiesOSWVFOBuildList;
uses
  OSWVectorFileObjects;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWVectorFileObjects.TMeshObject.BuildList;
end.
