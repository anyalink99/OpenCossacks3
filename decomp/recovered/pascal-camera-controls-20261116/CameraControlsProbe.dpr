library CameraControlsProbe;
uses CameraControls;
var Keep: array[0..15] of Pointer;
begin
  Keep[0]:=@SetCameraProgressEnable;
  Keep[1]:=@GetCameraProgressEnable;
  Keep[2]:=@SetCameraControlMouseWheelRotate;
  Keep[3]:=@SetCameraControlMouseWheelDistance;
  Keep[4]:=@GetCameraControlMouseWheelRotate;
  Keep[5]:=@GetCameraControlMouseWheelDistance;
  Keep[6]:=@GetCameraHandle;
  Keep[7]:=@GetCameraTargetHandle;
  Keep[8]:=@GetCameraMouseDistanceSpeed;
  Keep[9]:=@SetCameraMouseDistanceSpeed;
  Keep[10]:=@GetCameraMouseRotateFactor;
  Keep[11]:=@SetCameraMouseRotateFactor;
  Keep[12]:=@SetCameraEventDistance;
  Keep[13]:=Pointer(TCameraView);
  Keep[14]:=Pointer(TCameraControlView);
  Keep[15]:=Pointer(TSubManagerView);
end.
