library GameTemplateBodiesOSWSoundFileObjects;
uses
  OSWSoundFileObjects;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWSoundFileObjects.TOSWWAVFile.CreateCopy;
end.
