library GameTemplateBodiesXAnimation2;
uses
  XAnimation;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @XAnimation.TXAnimationCyclesList.Create;
  Keep[1] := @XAnimation.TXAnimationCyclesList.Destroy;
  Keep[2] := @XAnimation.TXAnimationCyclesList.AddCycles;
  Keep[3] := @XAnimation.TXAnimationCyclesList.Clear;
end.
