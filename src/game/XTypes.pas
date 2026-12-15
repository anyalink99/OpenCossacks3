unit XTypes;

interface

uses OSWVectorFileObjects, OSWVectorTypes;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

type
  TXGameMapType = (gmtOriginal, gmtSave, gmtReplay); // @size $01
  TXAnimationCyclesMode = (acmNone, acmPlayOnce, acmLoop); // @size $01
  TXCollidedExecRQ = (cerqBack, cerqLeft, cerqFront, cerqRight, cerqNone, cerqFull); // @size $01
  TXStateMachineProgressOption = (smpoVisible, smpoAlways, smpoActive, smpoNever); // @size $01
  TXStateMachineProgressChildrenOption = (smpcoHigherPriority, smpcoLowerPriority, smpcoAnyPriority, smpcoNever); // @size $01
  TXCollisionBoundingMode = (cbmAABB, cbmSphere); // @size $01
  TXCollisionBoundingData = (cbdGeometry, cbdCustom); // @size $01
  TXCollisionBoundingSpace = (cbsProj, cbsAbs); // @size $01
  TXSpaceChildOption = (scoCustAABBforSP, scoCameraCollider, scoNoSPCull,
    scoCustTransformed); // @size $01
  TXSpaceChildOptions = set of TXSpaceChildOption; // @size $01
  TXHDRType = (htNone, htPseudoHDR); // @size $01
  TXArrow = record // @size $38
    Vector0: TVector3f; // @offset $00
    Vector1: TVector3f; // @offset $0C
    Vector2: TVector3f; // @offset $18
    Scalar0: Single; // @offset $24
    Scalar1: Single; // @offset $28
    Scalar2: Single; // @offset $2C
    Scalar3: Single; // @offset $30
    Scalar4: Single; // @offset $34
  end;
  TXControlMode = (cmNone, cmPC, cmPlayer); // @size $01
  TXFrameAnimationSynchronizeOption = (fasoInherited, fasoFrame, fasoAnimation, fasoNone); // @size $01
  TXMaterialAnimationSynchronizeOption = (masoInherited, masoMaterial, masoAnimation,
    masoNone); // @size $01
  TXOffsetCollideOption = (ocoTerrain, ocoWater, ocoTerrainWater, ocoNone); // @size $01
  TXChildOption = (achildRequered, achildAdditional, achildDisabled); // @size $01
  TXSelectionOption = (stoCircle, stoTexture, stoBox); // @size $01
  TXProjectMode = (pmNone, pmEdit, pmRun); // @size $01
  TXMovementMode = (mmNone, mmDoTrackOnce, mmDoTrackListLoop, mmDoTrackListBounceForward,
    mmDoTrackListBounceBackward, mmDoTrackPosition); // @size $01
  TXObservationRotatingMode = (trmNone, trmToTargetObject, trmToTargetCoordinates,
    trmToTargetDirectionVector); // @size $01
  TXRelativePosition = (rpNone, rpLeft, rpRight); // @size $01
  TXRelativeQuarter = (rqBack, rqLeft, rqFront, rqRight); // @size $01
  TXRelativeQuarters = set of TXRelativeQuarter; // @size $01
  TXGridFormat = (gfNone, gfWedge, gfLine, gfChess, gfStatic); // @size $01
  TXStandingPlace = (spLeft, spRight); // @size $01
  TXMovingStyle = (movConstantSpeed, movConstantTime); // @size $01
  TXRotationMode = (rmNone, rmBeforeMove, rmAfterMove, rmSameTimeMove); // @size $01
  TXLerpMode = (lmLerp, lmSpline); // @size $01
  TXAccelerationMode = (amLinear, amSin, amSqr, amSqrt); // @size $01
  TXEditTransformationEvent = (eteMove, eteRotate); // @size $01
  TXEditEvent = (eetNone, eetManipulator, eetPick, eetCameraPosition, eetCameraLift,
    eetCameraDistance, eetCameraRotate, eetGameObjectCreate, eetGameObjectsMove, eetGameObjectsRotate,
    eetTerrainPaint, eetTerrainChangeHeight, eetDecalPaint, eetCollisionPaint, eetPatternPaint,
    eetPatternMaskPaint, eetColorPaint); // @size $01
  TXEditEvents = set of TXEditEvent; // @size $04
  TXArrowBrushStateType = (abtNone, abtStart, abtProcess, abtEnd); // @size $01
  TXEventArrowBrush = record // @size $1C
    StartPoint: TVector3f; // @offset $00
    EndPoint: TVector3f; // @offset $0C
    State: TXArrowBrushStateType; // @offset $18
  end;
  TXGameEvent = (getNone, getArrow, getStretch, getPick, getCameraPosition, getCameraDistance,
    getCameraRotate, getGUIPickObject, getGUIPickPoint, getGUICommandExecute); // @size $01
  TXGameEvents = set of TXGameEvent; // @size $02
  TXCameraControlMode = (ccmNone, ccmRTS); // @size $01
  TXGameCursor = (mgcNone, mgcStretch, mgcStretchPointOrObject, mgcStretchPointOrObjectClick,
    mgcTargetPoint, mgcArrowPoint, mgcTargetObject, mgcTargetPointOrObject, mgcArrowPointOrObject,
    mgcTargetPointClick, mgcTargetObjectClick, mgcTargetPointOrObjectClick,
    mgcArrowPointOrObjectClick); // @size $01
  TXSelectionPickingMode = (spmNone, spmClear, spmXor, spmNot, spmRunTime, spmAdd, spmRemove); // @size $01
  TXDisplayMode = (dmUndef, dmWindow, dmWindowFullScreen, dmFullScreen); // @size $01

const
  cCollisionBoundingMode: array[TXCollisionBoundingMode] of AnsiString = ('cbmAABB', 'cbmSphere'); // @addr $8F5D20 @indirect $8FBCF8
  cCollisionBoundingData: array[TXCollisionBoundingData] of AnsiString = ('cbdGeometry', 'cbdCustom'); // @addr $8F5D28 @indirect $8FCD10
  cCollisionBoundingSpace: array[TXCollisionBoundingSpace] of AnsiString = ('cbsProj', 'cbsAbs'); // @addr $8F5D30 @indirect $8FBCF4
  cControlMode: array[TXControlMode] of AnsiString = ('cmNone', 'cmPC', 'cmPlayer'); // @addr $8F5D38 @indirect $8FBCBC
  cActorAnimationMode: array[TActorAnimationMode] of AnsiString = ('aamNone', 'aamPlayOnce', 'aamLoop', 'aamBounceForward', 'aamBounceBackward', 'aamLoopBackward', 'aamExternal'); // @addr $8F5D44 @indirect $8FBC48
  cAnimationCyclesMode: array[TXAnimationCyclesMode] of AnsiString = ('acmNone', 'acmPlayOnce', 'acmLoop'); // @addr $8F5D60 @indirect $8FCD98
  cMovementMode: array[TXMovementMode] of AnsiString = ('mmNone', 'mmDoTrackOnce', 'mmDoTrackListLoop', 'mmDoTrackListBounceForward', 'mmDoTrackListBounceBackward', 'mmDoTrackPosition'); // @addr $8F5D6C @indirect $8FC560
  cObservationRotatingMode: array[TXObservationRotatingMode] of AnsiString = ('trmNone', 'trmToTargetObject', 'trmToTargetCoordinates', 'trmToTargetDirectionVector'); // @addr $8F5D84 @indirect $8FC390
  cGridFormat: array[TXGridFormat] of AnsiString = ('gfNone', 'gfWedge', 'gfLine', 'gfChess', 'gfStatic'); // @addr $8F5D94 @indirect $8FC424
  cRelativePosition: array[TXRelativePosition] of AnsiString = ('rpNone', 'rpLeft', 'rpRight'); // @addr $8F5DA8 @indirect $8FCBE0
  cRelativeQuarter: array[TXRelativeQuarter] of AnsiString = ('rqBack', 'rqLeft', 'rqFront', 'rqRight'); // @addr $8F5DB4 @indirect $8FBAE4
  cCameraControlMode: array[TXCameraControlMode] of AnsiString = ('ccmNone', 'ccmRTS'); // @addr $8F5DC4 @indirect $8FBA98
  cOffsetCollideOption: array[TXOffsetCollideOption] of AnsiString = ('ocoTerrain', 'ocoWater', 'ocoTerrainWater', 'ocoNone'); // @addr $8F5DCC @indirect $8FC654
  cTActorAnimationReference: array[TActorAnimationReference] of AnsiString = ('aarMorph', 'aarSkeleton', 'aarNone', 'aarTransform'); // @addr $8F5DDC @indirect $8FBC14
  cTMeshNormalsOrientation: array[TMeshNormalsOrientation] of AnsiString = ('mnoDefault', 'mnoInvert'); // @addr $8F5DEC @indirect $8FC158
  cTActorFrameInterpolation: array[TActorFrameInterpolation] of AnsiString = ('afpNone', 'afpLinear', 'afpSkin', 'afpLSkin'); // @addr $8F5DF4 @indirect $8FC024
  cTMeshAutoCentering: array[TMeshAutoCentering] of AnsiString = ('macCenterX', 'macCenterY', 'macCenterZ', 'macUseBarycenter'); // @addr $8F5E04 @indirect $8FC11C
  cTXSelectionOption: array[TXSelectionOption] of AnsiString = ('stoCircle', 'stoRectangle', 'stoBox'); // @addr $8F5E14 @indirect $8FCD3C
  cTXChildOption: array[TXChildOption] of AnsiString = ('achildRequered', 'achildAdditional', 'achildDisabled'); // @addr $8F5E20 @indirect $8FCDD4
  cTXFrameAnimationSynchronizeOption: array[TXFrameAnimationSynchronizeOption] of AnsiString = ('fasoInherited', 'fasoFrame', 'fasoAnimation', 'fasoNone'); // @addr $8F5E2C @indirect $8FBE70
  cTXMaterialAnimationSynchronizeOption: array[TXMaterialAnimationSynchronizeOption] of AnsiString = ('masoInherited', 'masoMaterial', 'masoAnimation', 'masoNone'); // @addr $8F5E3C
  cTXStateMachineProgressOption: array[TXStateMachineProgressOption] of AnsiString = ('smpoVisible', 'smpoAlways', 'smpoActive', 'smpoNever'); // @addr $8F5E4C @indirect $8FC7AC
  cTXStateMachineProgressChildrenOption: array[TXStateMachineProgressChildrenOption] of AnsiString = ('smpcoHigherPriority', 'smpcoLowerPriority', 'smpcoAnyPriority', 'smpcoNever'); // @addr $8F5E5C @indirect $8FC128
  cTXSelectionPickingMode: array[TXSelectionPickingMode] of AnsiString = ('spmNone', 'spmClear', 'spmXor', 'spmNot', 'spmRunTime', 'spmAdd', 'spmRemove'); // @addr $8F5E6C @indirect $8FC56C
  cTXHDRType: array[TXHDRType] of AnsiString = ('htNone', 'htPseudoHDR'); // @addr $8F5E88 @indirect $8FBE30
  cTXDisplayMode: array[TXDisplayMode] of AnsiString = ('dmUndef', 'dmWindow', 'dmWindowFullScreen', 'dmFullScreen'); // @addr $8F5E90 @indirect $8FC354
  cTXCollidedExecRQ: array[TXCollidedExecRQ] of AnsiString = ('cerqBack', 'cerqLeft', 'cerqFront', 'cerqRight', 'cerqNone', 'cerqFull'); // @addr $8F5EA0 @indirect $8FC594

implementation
// @unit-initialization $512958
// @unit-finalization $5126EC
initialization
finalization
end.
