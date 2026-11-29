library GameTemplateBodies246;
uses
  GB007CD1A4_C1,
  GB007C4BD4_C1,
  GB00657080_C1,
  GB006570C0_C1;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB007CD1A4_C1.TXGameObject.RayCastIntersect;
  Keep[1] := @GB007C4BD4_C1.TXGameObject.DoProgress;
  Keep[2] := @GB00657080_C1.ScriptObjectProgress;
  Keep[3] := @GB006570C0_C1.ScriptObjectProgressDelta;
end.
