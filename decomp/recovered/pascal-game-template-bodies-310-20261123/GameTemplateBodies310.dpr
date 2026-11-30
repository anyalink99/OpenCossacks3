library GameTemplateBodies310;
uses
  GB005AB07C_X2,
  GB00606A38_O1;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB005AB07C_X2.TCustomWinSocket.Open;
  Keep[1] := @GB00606A38_O1.SafeCallError;
end.
