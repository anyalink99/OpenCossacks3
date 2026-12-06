library GameTemplateBodiesXDScriptProject;
uses
  XDScriptProject;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XDScriptProject.sub_006A9744;
  Keep[1] := @XDScriptProject.GetMapMostFrequentTile;
end.
