library GameTemplateBodiesOSWSerializer;
uses
  OSWSerializer;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWSerializer.ReadOSWStruct;
end.
