unit XTypes;

{ Enumerations of the native unit XTypes (EnumUnitName of their native TypeInfo records), declared by the sixteenth
  class witness route (class-metadata-witness-16) as PropTypes of published XProperty fields.
  The seventeenth route (class-metadata-witness-17) adds the PropTypes of TXSelectionProperty and
  TXStateMachineProperty. }

interface

type
  TXFrameAnimationSynchronizeOption = (fasoInherited, fasoFrame, fasoAnimation, fasoNone);
  TXSelectionOption = (stoCircle, stoTexture, stoBox);
  TXStateMachineProgressOption = (smpoVisible, smpoAlways, smpoActive, smpoNever);
  TXStateMachineProgressChildrenOption = (smpcoHigherPriority, smpcoLowerPriority, smpcoAnyPriority, smpcoNever);

  { Twenty-second route (class-metadata-witness-22, META16): the PropType of the published property DisplayMode of
    XResource.TXResource (names and EnumUnitName of its native TypeInfo 0x511E64). }
  TXDisplayMode = (dmUndef, dmWindow, dmWindowFullScreen, dmFullScreen);
  { Sixty-eighth route (class-metadata-witness-68, ANON17): the PropTypes of the published properties Mode and GameMapType
    of XProject.TXProject (names and EnumUnitName of their native TypeInfo 0x511BC0 / 0x5119A4). }
  TXProjectMode = (pmNone, pmEdit, pmRun);
  TXGameMapType = (gmtOriginal, gmtSave, gmtReplay);
  { Sixty-ninth route (ANON18): the PropType of TXRenderTree.HDRType (name, values and EnumUnitName XTypes of its native TypeInfo). }
  TXHDRType = (htNone, htPseudoHDR);

implementation

end.
