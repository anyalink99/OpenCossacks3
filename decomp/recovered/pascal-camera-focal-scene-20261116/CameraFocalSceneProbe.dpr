library CameraFocalSceneProbe;
uses CameraFocalScene;
var Keep: array[0..6] of Pointer;
begin
  Keep[0]:=@SetCameraFocalLengthInfo;
  Keep[1]:=@GetCameraFocalLengthInfo;
  Keep[2]:=@SetCameraSceneScale;
  Keep[3]:=@GetCameraSceneScale;
  Keep[4]:=@GetCameraFrustumQuadrangle;
  Keep[5]:=Pointer(TCameraView);
  Keep[6]:=Pointer(TFrustumManagerView);
end.
