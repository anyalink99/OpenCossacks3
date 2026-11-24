unit XTypes;

{ Enumerations declared in XTypes, recovered from their Delphi 7 type information. }

interface

type
  TXGameMapType = (gmtOriginal, gmtSave, gmtReplay);
  TXStateMachineProgressOption = (smpoVisible, smpoAlways, smpoActive, smpoNever);
  TXStateMachineProgressChildrenOption = (smpcoHigherPriority, smpcoLowerPriority, smpcoAnyPriority, smpcoNever);
  TXHDRType = (htNone, htPseudoHDR);
  TXFrameAnimationSynchronizeOption = (fasoInherited, fasoFrame, fasoAnimation, fasoNone);
  TXSelectionOption = (stoCircle, stoTexture, stoBox);
  TXProjectMode = (pmNone, pmEdit, pmRun);
  TXMovementMode = (mmNone, mmDoTrackOnce, mmDoTrackListLoop, mmDoTrackListBounceForward, mmDoTrackListBounceBackward, mmDoTrackPosition);
  TXCameraControlMode = (ccmNone, ccmRTS);
  TXGameCursor = (mgcNone, mgcStretch, mgcStretchPointOrObject, mgcStretchPointOrObjectClick, mgcTargetPoint, mgcArrowPoint, mgcTargetObject, mgcTargetPointOrObject, mgcArrowPointOrObject, mgcTargetPointClick, mgcTargetObjectClick, mgcTargetPointOrObjectClick, mgcArrowPointOrObjectClick);
  TXSelectionPickingMode = (spmNone, spmClear, spmXor, spmNot, spmRunTime, spmAdd, spmRemove);
  TXDisplayMode = (dmUndef, dmWindow, dmWindowFullScreen, dmFullScreen);

implementation

end.
