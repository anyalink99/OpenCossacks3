library GameTemplateBodiesOSWScreenModes;
uses
  OSWScreen;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWScreen.ReadVideoModes;
end.
