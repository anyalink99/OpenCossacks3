// addr:     00710270
// name:     FUN_00710270
// signature: (none)
// body_size: 13
// callers:   AddCameraInfo, CameraInfoAssignFromCamera, CameraInfoLoadToCurrentView, CameraInfoLoadWithProperties, CameraInfoNormalizeToElastic, CameraInfoNormalizeToFreeRotation, CameraInfoReadDepthOfView, CameraInfoReadProperties, CameraInfoSaveFromCurrentView, CameraInfoSaveWithProperties, CameraInfoWriteDepthOfView, DeleteCameraInfo, ExportCameras, ExportTextCameras, FUN_00710280, FUN_007a2c08, GetCameraDistToGroups, GetCameraExist, GetCameraInfoCount, GetCameraInfoNameByIndex, GetCameraInfoSmoothingChange, GetCameraInfoSmoothingTime, ImportCameras, ImportTextCameras, SetCameraDistToGroups, SetCameraInfoSmoothingChange, SetCameraInfoSmoothingTime
// callees:   (none)
// ----------------------------------------------------------------------


undefined4 FUN_00710270(int param_1)

{
  return *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x58) + 0x34) + 0xbc);
}

