// addr:     00710280
// name:     FUN_00710280
// signature: (none)
// body_size: 18
// callers:   CameraInfoLoadWithProperties, FUN_00710e88, FUN_007130a0, FUN_00714940, FUN_00717620, FUN_0073c330, FUN_0073dab8, FUN_0073eb28, FUN_0073f45c, FUN_0073fd54, FUN_00740878, FUN_007408e4, FUN_00740ab8, FUN_00741b50, FUN_007420d8, FUN_007422d0, FUN_007424c0, FUN_00753b38, FUN_008359f4, GameObjectRayCastMouseRay, GameObjectSortRayCastList, GetCameraAbsoluteBackwardDirection, GetCameraAbsoluteForwardDirection, GetCameraAbsoluteLeftDirection, GetCameraAbsolutePosition, GetCameraAbsoluteRightDirection, GetCameraAutoRayCast, GetCameraBounded, GetCameraDepthOfView, GetCameraDistanceToTargetObject, GetCameraDynFogDensity, GetCameraDynFogDepth, GetCameraDynFogEnd, GetCameraDynFogOffset, GetCameraDynFogPower, GetCameraDynFogStart, GetCameraDynamicDOF, GetCameraDynamicFocalLength, GetCameraElasticAbsoluteHeightByXZ, GetCameraElasticDistance, GetCameraElasticRestrict, GetCameraElasticTargetAngle, GetCameraElasticTargetDistance, GetCameraElasticTargetObject, GetCameraFocalLengthInfo, GetCameraFreeRotationInfo, GetCameraFreeRotationMode, GetCameraHandle, GetCameraHeightTarget, GetCameraMarkObjectHandle, GetCameraMoveSpeedToMark, GetCameraMoveToMarkObject, GetCameraPosition, GetCameraProgressEnable, GetCameraRelativeMarkQuarter, GetCameraRestrictInfo, GetCameraSceneScale, GetCameraTargetHandle, GetCameraTargetPosition, GetCameraTurnSpeedToMark, GetCameraTurnToMarkObject, GetMainCameraMoveToTarget, GetMainCameraMoveToTargetSpeed, GetRayCastIntersectGameObjectFromMouseRay, GetUseSoundManagerListenerAsCamera, IsCameraMoveToPosition, ScreenToWorldRayCast, SetAbsSoundManagerListenerAsObject, SetCameraAutoRayCast, SetCameraBounded, SetCameraDepthOfView, SetCameraDynFogDensity, SetCameraDynFogDepth, SetCameraDynFogEnd, SetCameraDynFogOffset, SetCameraDynFogPower, SetCameraDynFogStart, SetCameraDynamicDOF, SetCameraDynamicFocalLength, SetCameraElasticDistance, SetCameraElasticModesCameraRayCast, SetCameraElasticModesTargetRayCast, SetCameraElasticMoveDirection, SetCameraElasticMoveFactor, SetCameraElasticMoveTurnOff, SetCameraElasticRestrict, SetCameraElasticRotateFactor, SetCameraElasticRotationTurnOff, SetCameraElasticTargetAngle, SetCameraElasticTargetDistance, SetCameraElasticTargetObject, SetCameraElasticVRotateFactor, SetCameraEventWheelDelta, SetCameraFocalLengthInfo, SetCameraFreeRotationInfo, SetCameraMarkObjectByHandle, SetCameraMoveSpeedToMark, SetCameraMoveToMarkObject, SetCameraProgressEnable, SetCameraRelativeMarkQuarter, SetCameraRestrictInfo, SetCameraSceneScale, SetCameraTurnSpeedToMark, SetCameraTurnToMarkObject, SetMainCameraMoveToTarget, SetMainCameraMoveToTargetSpeed, SetMainCameraMoveToTargetXZ, SetMainCameraPositionXZ, SetMainCameraRotateToTargetDir, SetMainCameraRotateXYZ, SetUseSoundManagerListenerAsCamera, SetUseSoundManagerListenerAsObject
// callees:   FUN_00710270
// ----------------------------------------------------------------------


undefined4 FUN_00710280(undefined4 param_1)

{
  int iVar1;
  
  iVar1 = FUN_00710270(param_1);
  return *(undefined4 *)(iVar1 + 0x11c);
}

