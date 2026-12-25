unit XTypes;

{ Enumerations of the engine and their names in files. }

interface

type
  TXGameMapType = (gmtOriginal, gmtSave, gmtReplay);
  TXStateMachineProgressOption = (smpoVisible, smpoAlways, smpoActive, smpoNever);
  TXStateMachineProgressChildrenOption = (smpcoHigherPriority, smpcoLowerPriority, smpcoAnyPriority, smpcoNever);
  TXHDRType = (htNone, htPseudoHDR);
  TXFrameAnimationSynchronizeOption = (fasoInherited, fasoFrame, fasoAnimation, fasoNone);
  TXSelectionOption = (stoCircle, stoTexture, stoBox);
  TXProjectMode = (pmNone, pmEdit, pmRun);
  TXMovementMode = (mmNone, mmDoTrackOnce, mmDoTrackListLoop, mmDoTrackListBounceForward, mmDoTrackListBounceBackward,
    mmDoTrackPosition);
  TXRotationMode = (rmNone, rmBeforeMove, rmAfterMove, rmSameTimeMove);
  TXLerpMode = (lmLerp, lmSpline);
  TXAccelerationMode = (amLinear, amSin, amSqr, amSqrt);
  TXCameraControlMode = (ccmNone, ccmRTS);
  TXGameCursor = (mgcNone, mgcStretch, mgcStretchPointOrObject, mgcStretchPointOrObjectClick, mgcTargetPoint, mgcArrowPoint,
    mgcTargetObject, mgcTargetPointOrObject, mgcArrowPointOrObject, mgcTargetPointClick, mgcTargetObjectClick,
    mgcTargetPointOrObjectClick, mgcArrowPointOrObjectClick);
  TXSelectionPickingMode = (spmNone, spmClear, spmXor, spmNot, spmRunTime, spmAdd, spmRemove);
  TXDisplayMode = (dmUndef, dmWindow, dmWindowFullScreen, dmFullScreen);
  TXEditEvent = (eetNone, eetManipulator, eetPick, eetCameraPosition, eetCameraLift, eetCameraDistance, eetCameraRotate,
    eetGameObjectCreate, eetGameObjectsMove, eetGameObjectsRotate, eetTerrainPaint, eetTerrainChangeHeight,
    eetDecalPaint, eetCollisionPaint, eetPatternPaint, eetPatternMaskPaint, eetColorPaint);
  TXGameEvent = (getNone, getArrow, getStretch, getPick, getCameraPosition, getCameraDistance, getCameraRotate, getGUIPickObject,
    getGUIPickPoint, getGUICommandExecute);
  TXRelativeQuarter = (rqBack, rqLeft, rqFront, rqRight);
  TXControlMode = (cmNone, cmPC, cmPlayer);
  TXGridFormat = (gfNone, gfWedge, gfLine, gfChess, gfStatic);
  TXObservationRotatingMode = (trmNone, trmToTargetObject, trmToTargetCoordinates, trmToTargetDirectionVector);
  TXCollisionBoundingMode = (cbmAABB, cbmSphere);
  TXCollisionBoundingData = (cbdGeometry, cbdCustom);
  TXCollisionBoundingSpace = (cbsProj, cbsAbs);
  TXAnimationCyclesMode = (acmNone, acmPlayOnce, acmLoop);
  TXRelativePosition = (rpNone, rpLeft, rpRight);
  TXCollidedExecRQ = (cerqBack, cerqLeft, cerqFront, cerqRight, cerqNone, cerqFull);
  TXOffsetCollideOption = (ocoTerrain, ocoWater, ocoTerrainWater, ocoNone);

const
  cCollisionBoundingMode: array[TXCollisionBoundingMode] of string = (
    'cbmAABB', 'cbmSphere');
  cCollisionBoundingData: array[TXCollisionBoundingData] of string = (
    'cbdGeometry', 'cbdCustom');
  cCollisionBoundingSpace: array[TXCollisionBoundingSpace] of string = (
    'cbsProj', 'cbsAbs');
  cControlMode: array[TXControlMode] of string = (
    'cmNone', 'cmPC', 'cmPlayer');
  cActorAnimationMode: array[0..6] of string = (
    'aamNone', 'aamPlayOnce', 'aamLoop', 'aamBounceForward', 'aamBounceBackward', 'aamLoopBackward', 'aamExternal');
  cAnimationCyclesMode: array[TXAnimationCyclesMode] of string = (
    'acmNone', 'acmPlayOnce', 'acmLoop');
  cMovementMode: array[TXMovementMode] of string = (
    'mmNone', 'mmDoTrackOnce', 'mmDoTrackListLoop', 'mmDoTrackListBounceForward', 'mmDoTrackListBounceBackward',
    'mmDoTrackPosition');
  cObservationRotatingMode: array[TXObservationRotatingMode] of string = (
    'trmNone', 'trmToTargetObject', 'trmToTargetCoordinates', 'trmToTargetDirectionVector');
  cGridFormat: array[TXGridFormat] of string = (
    'gfNone', 'gfWedge', 'gfLine', 'gfChess', 'gfStatic');
  cRelativePosition: array[TXRelativePosition] of string = (
    'rpNone', 'rpLeft', 'rpRight');
  cRelativeQuarter: array[TXRelativeQuarter] of string = (
    'rqBack', 'rqLeft', 'rqFront', 'rqRight');
  cCameraControlMode: array[TXCameraControlMode] of string = (
    'ccmNone', 'ccmRTS');
  cOffsetCollideOption: array[TXOffsetCollideOption] of string = (
    'ocoTerrain', 'ocoWater', 'ocoTerrainWater', 'ocoNone');
  ctActorAnimationReference: array[0..3] of string = (
    'aarMorph', 'aarSkeleton', 'aarNone', 'aarTransform');
  ctMeshNormalsOrientation: array[0..1] of string = (
    'mnoDefault', 'mnoInvert');
  ctActorFrameInterpolation: array[0..3] of string = (
    'afpNone', 'afpLinear', 'afpSkin', 'afpLSkin');
  ctMeshAutoCentering: array[0..3] of string = (
    'macCenterX', 'macCenterY', 'macCenterZ', 'macUseBarycenter');
  ctXSelectionOption: array[0..2] of string = (
    'stoCircle', 'stoRectangle', 'stoBox');
  ctXChildOption: array[0..2] of string = (
    'achildRequered', 'achildAdditional', 'achildDisabled');
  ctXFrameAnimationSynchronizeOption: array[TXFrameAnimationSynchronizeOption] of string = (
    'fasoInherited', 'fasoFrame', 'fasoAnimation', 'fasoNone');
  ctXMaterialAnimationSynchronizeOption: array[0..3] of string = (
    'masoInherited', 'masoMaterial', 'masoAnimation', 'masoNone');
  ctXStateMachineProgressOption: array[TXStateMachineProgressOption] of string = (
    'smpoVisible', 'smpoAlways', 'smpoActive', 'smpoNever');
  ctXStateMachineProgressChildrenOption: array[TXStateMachineProgressChildrenOption] of string = (
    'smpcoHigherPriority', 'smpcoLowerPriority', 'smpcoAnyPriority', 'smpcoNever');
  ctXSelectionPickingMode: array[TXSelectionPickingMode] of string = (
    'spmNone', 'spmClear', 'spmXor', 'spmNot', 'spmRunTime', 'spmAdd', 'spmRemove');
  ctXHDRType: array[TXHDRType] of string = (
    'htNone', 'htPseudoHDR');
  ctXDisplayMode: array[TXDisplayMode] of string = (
    'dmUndef', 'dmWindow', 'dmWindowFullScreen', 'dmFullScreen');
  ctXCollidedExecRQ: array[TXCollidedExecRQ] of string = (
    'cerqBack', 'cerqLeft', 'cerqFront', 'cerqRight', 'cerqNone', 'cerqFull');

implementation

end.
