library CameraDepthDofProbe;
uses CameraDepthDof;
var Keep: array[0..4] of Pointer;
begin
  Keep[0]:=@GetCameraDepthOfView;
  Keep[1]:=@SetCameraDepthOfView;
  Keep[2]:=@GetCameraDynamicDOF;
  Keep[3]:=@SetCameraDynamicDOF;
  Keep[4]:=Pointer(TCameraView);
end.
