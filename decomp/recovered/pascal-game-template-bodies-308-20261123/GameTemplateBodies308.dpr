library GameTemplateBodies308;
uses
  GB00413AB4_FC,
  GB00413C48_FC;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00413AB4_FC.SmallForwardMove;
  Keep[1] := @GB00413C48_FC.SmallBackwardMove;
end.
