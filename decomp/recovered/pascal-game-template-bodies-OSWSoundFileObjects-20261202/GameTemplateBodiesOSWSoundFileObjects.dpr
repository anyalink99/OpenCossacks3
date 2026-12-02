library GameTemplateBodiesOSWSoundFileObjects;
uses
  OSWSoundFileObjects;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @OSWSoundFileObjects.TOSWMP3File.LoadFromStream;
  Keep[1] := @OSWSoundFileObjects.TOSWOGGFile.LoadFromStream;
end.
