library CameraScalarsAProbe;
uses CameraScalarsA;
var Keep: array[0..9] of Pointer;
begin
  Keep[0]:=@GetCameraDistToGroups;
  Keep[1]:=@SetCameraDistToGroups;
  Keep[2]:=@GetCameraBounded;
  Keep[3]:=@SetCameraBounded;
  Keep[4]:=@GetCameraHeightTarget;
  Keep[5]:=@GetCameraFreeRotationMode;
  Keep[6]:=@GetCameraDynamicFocalLength;
  Keep[7]:=@SetCameraDynamicFocalLength;
  Keep[8]:=Pointer(TCameraView);
  Keep[9]:=Pointer(TCameraInfoView);
end.
