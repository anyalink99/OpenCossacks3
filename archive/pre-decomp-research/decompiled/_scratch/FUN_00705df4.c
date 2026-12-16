// addr:     00705df4
// name:     FUN_00705df4
// signature: (none)
// body_size: 18
// callers:   AddCameraTrack, AddCameraTrackPoint, CameraTrackClear, CameraTrackListClear, DeleteCameraTrack, DeleteCameraTrackPointByIndex, GetCameraCurrentTrackIndex, GetCameraTrackIndexByName, GetCameraTrackListCount, GetCameraTrackListEnable, GetCameraTrackMovementMode, GetCameraTrackNameByIndex, GetCameraTrackSmooth, GetCameraTrackSmoothLocalMoveTime, GetCameraTrackSmoothMoveTime, InsertCameraTrackPoint, SetCameraCurrentTrackIndex, SetCameraTrackAccelerationFactor, SetCameraTrackListEnable, SetCameraTrackMovementMode, SetCameraTrackSmooth, SetCameraTrackSmoothLocalMoveStep, SetCameraTrackSmoothLocalMoveStepInterval, SetCameraTrackSmoothLocalMoveTime, SetCameraTrackSmoothMoveStep, SetCameraTrackSmoothMoveStepInterval, SetCameraTrackSmoothMoveTime
// callees:   FUN_00710268
// ----------------------------------------------------------------------


undefined4 FUN_00705df4(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x4c) != 0) {
    uVar1 = FUN_00710268(*(int *)(param_1 + 0x4c));
    return uVar1;
  }
  return 0;
}

