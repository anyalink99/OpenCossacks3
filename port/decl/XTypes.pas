unit XTypes;
{$I oc3.inc}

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

  { Batch 5 (XL): PropType of XGroup.TXGroup.MovementMode (EnumUnitName XTypes, TypeInfo 0x511BFC). }
  TXMovementMode = (mmNone, mmDoTrackOnce, mmDoTrackListLoop, mmDoTrackListBounceForward,
    mmDoTrackListBounceBackward, mmDoTrackPosition);

implementation

end.
