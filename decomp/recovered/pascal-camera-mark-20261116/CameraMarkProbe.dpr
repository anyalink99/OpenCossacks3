library CameraMarkProbe;
uses CameraMark;
var Keep: array[0..10] of Pointer;
begin
  Keep[0]:=@SetCameraMoveSpeedToMark;
  Keep[1]:=@GetCameraMoveSpeedToMark;
  Keep[2]:=@SetCameraTurnSpeedToMark;
  Keep[3]:=@GetCameraTurnSpeedToMark;
  Keep[4]:=@SetCameraMoveToMarkObject;
  Keep[5]:=@GetCameraMoveToMarkObject;
  Keep[6]:=@SetCameraTurnToMarkObject;
  Keep[7]:=@GetCameraTurnToMarkObject;
  Keep[8]:=@SetCameraAutoRayCast;
  Keep[9]:=@GetCameraAutoRayCast;
  Keep[10]:=Pointer(TCameraView);
end.
