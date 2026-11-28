library GameTemplateBodies189;
uses
  GB0086E860,
  GB0071D2FC;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB0086E860.TXAnimationCyclesList.Create;
  Keep[1] := @GB0071D2FC.TXMapGenerator.Create;
end.
