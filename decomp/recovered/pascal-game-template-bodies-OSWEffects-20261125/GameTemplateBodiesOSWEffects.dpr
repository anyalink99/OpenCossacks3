library GameTemplateBodiesOSWEffects;
uses
  OSWEffectCollections;
var Keep: array[0..23] of Pointer;
begin
  Keep[0] := @OSWEffectCollections.EnsureOSWBAnimatedSpriteFX;
  Keep[1] := @OSWEffectCollections.FindOSWBAnimatedSpriteFX;
  Keep[2] := @OSWEffectCollections.EnsureOSWBSpriteFX;
  Keep[3] := @OSWEffectCollections.FindOSWBSpriteFX;
  Keep[4] := @OSWEffectCollections.EnsureOSWBAtmosphereFX;
  Keep[5] := @OSWEffectCollections.FindOSWBAtmosphereFX;
  Keep[6] := @OSWEffectCollections.EnsureOSWBTrailFX;
  Keep[7] := @OSWEffectCollections.FindOSWBTrailFX;
  Keep[8] := @OSWEffectCollections.EnsureOSWBFountainFX;
  Keep[9] := @OSWEffectCollections.FindOSWBFountainFX;
  Keep[10] := @OSWEffectCollections.EnsureOSWBFireFX;
  Keep[11] := @OSWEffectCollections.FindOSWBFireFX;
  Keep[12] := Pointer(OSWEffectCollections.TC007ECB68);
  Keep[13] := Pointer(OSWEffectCollections.TC007ECB68);
  Keep[14] := Pointer(OSWEffectCollections.TC007F8A14);
  Keep[15] := Pointer(OSWEffectCollections.TC007F8A14);
  Keep[16] := Pointer(OSWEffectCollections.TC007FEB9C);
  Keep[17] := Pointer(OSWEffectCollections.TC007FEB9C);
  Keep[18] := Pointer(OSWEffectCollections.TC00801F54);
  Keep[19] := Pointer(OSWEffectCollections.TC00801F54);
  Keep[20] := Pointer(OSWEffectCollections.TC008795F4);
  Keep[21] := Pointer(OSWEffectCollections.TC008795F4);
  Keep[22] := Pointer(OSWEffectCollections.TC00885104);
  Keep[23] := Pointer(OSWEffectCollections.TC00885104);
end.
