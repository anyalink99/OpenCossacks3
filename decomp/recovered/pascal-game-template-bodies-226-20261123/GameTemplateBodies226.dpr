library GameTemplateBodies226;
uses
  GB006ECEB8_P4,
  GB006ECFF8_P4;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB006ECEB8_P4.TriggerAchievements;
  Keep[1] := @GB006ECFF8_P4.ClearAchievements;
end.
