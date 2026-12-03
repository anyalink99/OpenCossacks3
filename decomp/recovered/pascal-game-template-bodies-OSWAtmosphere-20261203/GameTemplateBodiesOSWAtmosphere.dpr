library GameTemplateBodiesOSWAtmosphere;
uses
  OSWAtmosphere;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWAtmosphere.TOSWCustomAtmosphere.SetSlices;
end.
