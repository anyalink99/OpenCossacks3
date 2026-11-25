library GameTemplateBodiesFlagLookup;
uses
  Property007F39A4,
  Property006CF2C8,
  Property007FB160,
  Property006D7200,
  Property006CC22C,
  Property00615864,
  Property00800840,
  Property0087F058,
  Property006209DC;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @Property007F39A4.TOSWBAnimatedSpriteFXView.ReadBoolean;
  Keep[1] := @Property006CF2C8.TXLifeColorEffectView.ReadBoolean;
  Keep[2] := @Property007FB160.TOSWBSpriteFXView.ReadBoolean;
  Keep[3] := @Property006D7200.TXAlphaFadeAroundEffectView.ReadBoolean;
  Keep[4] := @Property006CC22C.TXZBufferEffectView.ReadBoolean;
  Keep[5] := @Property00615864.TXMiniMapPrimitiveBehaviourView.ReadBoolean;
  Keep[6] := @Property00800840.TOSWBAtmosphereFXView.ReadBoolean;
  Keep[7] := @Property0087F058.TOSWBThorFXView.ReadBoolean;
  Keep[8] := @Property006209DC.TXPhysicalFallBehaviourView.ReadBoolean;
end.
