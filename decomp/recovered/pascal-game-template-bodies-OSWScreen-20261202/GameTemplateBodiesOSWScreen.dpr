library GameTemplateBodiesOSWScreen;
uses
  OSWScreen;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWScreen.TryToAddToList;
end.
