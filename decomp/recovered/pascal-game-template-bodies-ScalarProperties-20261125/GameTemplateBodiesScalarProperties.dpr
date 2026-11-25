library GameTemplateBodiesScalarProperties;
uses
  Scalar00613ED4,
  Scalar0061EEDC,
  Scalar0061F510,
  Scalar0061F7FC,
  Scalar00621880,
  Scalar006219C0,
  Scalar00626CDC,
  Scalar00626DB0,
  Scalar0062A064,
  Scalar006C9F70,
  Scalar006CA6FC,
  Scalar006D3DD8,
  Scalar007FB710,
  Scalar0080094C,
  Scalar0080428C,
  Scalar0087C424,
  Scalar0087EC88,
  Scalar0087F134,
  Scalar0088AA20,
  Scalar0088AEC0;
var Keep: array[0..19] of Pointer;
begin
  Keep[0] := @Scalar00613ED4.TXPoolBehaviourView.ReadScalar;
  Keep[1] := @Scalar0061EEDC.TXRotationBehaviourView.ReadScalar;
  Keep[2] := @Scalar0061F510.TXTiltBehaviourView.WriteScalar;
  Keep[3] := @Scalar0061F7FC.TXTiltBehaviourView.ReadScalar;
  Keep[4] := @Scalar00621880.TXTurnObjectBehaviourView.WriteScalar;
  Keep[5] := @Scalar006219C0.TXTurnObjectBehaviourView.ReadScalar;
  Keep[6] := @Scalar00626CDC.TXThrowUpBehaviourView.WriteScalar;
  Keep[7] := @Scalar00626DB0.TXThrowUpBehaviourView.ReadScalar;
  Keep[8] := @Scalar0062A064.TXDelayDestroyBehaviourView.ReadScalar;
  Keep[9] := @Scalar006C9F70.TXAlphaFadeAnimationEffectView.WriteScalar;
  Keep[10] := @Scalar006CA6FC.TXAlphaFadeAnimationEffectView.ReadScalar;
  Keep[11] := @Scalar006D3DD8.TXSecMaterialEffectView.ReadScalar;
  Keep[12] := @Scalar007FB710.TOSWBSpriteFXView.ReadScalar;
  Keep[13] := @Scalar0080094C.TOSWBAtmosphereFXView.ReadScalar;
  Keep[14] := @Scalar0080428C.TOSWBTrailFXView.ReadScalar;
  Keep[15] := @Scalar0087C424.TOSWBFountainFXView.ReadScalar;
  Keep[16] := @Scalar0087EC88.TOSWBThorFXView.WriteScalar;
  Keep[17] := @Scalar0087F134.TOSWBThorFXView.ReadScalar;
  Keep[18] := @Scalar0088AA20.TOSWSourcePFXEffectView.WriteScalar;
  Keep[19] := @Scalar0088AEC0.TOSWSourcePFXEffectView.ReadScalar;
end.
