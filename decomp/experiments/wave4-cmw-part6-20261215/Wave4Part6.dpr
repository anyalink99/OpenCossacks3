library Wave4Part6;

uses
  OSWParents,
  XRenderPool,
  XBaseActor,
  XLODActor,
  XLODActorLibrary,
  XObjectCollection,
  XPatternFreqs,
  XButton,
  XColorTable,
  XSedimentInterface,
  XCameraTrack,
  XFont,
  XWideFont,
  XPHDRGaussShader,
  XPHDRFilterShader,
  XGuiComboBox,
  XGuiPageControl,
  XBehaviours,
  XObjectEffect,
  XUserProfile,
  XParticleFX,
  XGui,
  XStretchBrush,
  XTrackPoint,
  XLightPatterns,
  XCollisionInertia,
  XSound,
  XAnimation,
  XTracerFX,
  XCliff,
  XTerrainData;

var Refs: array[0..47] of TClass;

procedure Keep;
begin
  Refs[0] := XRenderPool.TXShaderPoolItem;
  Refs[1] := XBaseActor.TXBaseActor;
  Refs[2] := XLODActor.TXLODActorItem;
  Refs[3] := XLODActor.TXLODActorCollection;
  Refs[4] := XLODActor.TXLODActor;
  Refs[5] := XLODActorLibrary.TXLODActorLibItem;
  Refs[6] := XLODActorLibrary.TXLODActorLibrary;
  Refs[7] := XObjectCollection.TXObjectItem;
  Refs[8] := XObjectCollection.TXObjectCollection;
  Refs[9] := XPatternFreqs.TXPatternFreq;
  Refs[10] := XPatternFreqs.TXBridgePatternFreq;
  Refs[11] := XButton.TXButtonCollection;
  Refs[12] := XColorTable.TXColorTableInterface;
  Refs[13] := XSedimentInterface.TXParticleCube;
  Refs[14] := XCameraTrack.TXCameraTrackList;
  Refs[15] := XFont.TXFontItem;
  Refs[16] := XWideFont.TXWideFontItem;
  Refs[17] := XWideFont.TXWideFontCollection;
  Refs[18] := XPHDRGaussShader.TXBaseGaussShader;
  Refs[19] := XPHDRGaussShader.TXPHDRGaussShader;
  Refs[20] := XPHDRFilterShader.TXPHDRFilterShader;
  Refs[21] := XGuiComboBox.TXGuiComboBox;
  Refs[22] := XGuiPageControl.TXGuiPageControl;
  Refs[23] := XBehaviours.TXMoveRotateWaveBehaviour;
  Refs[24] := XBehaviours.TXTLFAnimationBehaviour;
  Refs[25] := XBehaviours.TXTLFAnimationChildrenBehaviour;
  Refs[26] := XObjectEffect.TXAlphaFadeAnimationEffect;
  Refs[27] := XObjectEffect.TXLifeColorEffect;
  Refs[28] := XObjectEffect.TXSecMaterialEffect;
  Refs[29] := XUserProfile.TXUserProfile;
  Refs[30] := XParticleFX.TXPFXLibSource;
  Refs[31] := XGui.TXShortCutInfo;
  Refs[32] := XGui.TXBaseControl;
  Refs[33] := XStretchBrush.TXStretchLogicLine;
  Refs[34] := XTrackPoint.TXTrackPointPointInfo;
  Refs[35] := XTrackPoint.TXTrackPoint;
  Refs[36] := XLightPatterns.TXLightSourceDataList;
  Refs[37] := XLightPatterns.TXLightPatterns;
  Refs[38] := XCollisionInertia.TXCollisionInertia;
  Refs[39] := XSound.TXSoundVolume;
  Refs[40] := XAnimation.TXAnimationCycles;
  Refs[41] := XAnimation.TXAnimationCyclesList;
  Refs[42] := XAnimation.TXAnimationsLibrary;
  Refs[43] := XTracerFX.TXTracerParticle;
  Refs[44] := XTracerFX.TXTracerFXManager;
  Refs[45] := XCliff.TXCliffProxy;
  Refs[46] := XCliff.TXWaterProxy;
  Refs[47] := XTerrainData.TXTerrainData;
end;

exports Keep;

begin
end.
