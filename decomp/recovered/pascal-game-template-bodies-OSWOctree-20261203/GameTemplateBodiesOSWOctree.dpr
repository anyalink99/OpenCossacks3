library GameTemplateBodiesOSWOctree;
uses
  OSWOctree;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWOctree.TOctree.InitializeTree;
end.
