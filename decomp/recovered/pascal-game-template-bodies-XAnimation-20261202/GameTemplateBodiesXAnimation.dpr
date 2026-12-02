library GameTemplateBodiesXAnimation;
uses
  XAnimation;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XAnimation.TXAnimationCyclesList.Destroy;
end.
