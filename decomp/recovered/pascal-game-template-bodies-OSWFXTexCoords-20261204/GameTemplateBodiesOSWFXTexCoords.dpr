library GameTemplateBodiesOSWFXTexCoords;
uses
  OSWFountainFX,
  OSWParticleFX;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @OSWFountainFX.TX.sub_0087AA58;
  Keep[1] := @OSWParticleFX.TP.sub_0088D440;
end.
