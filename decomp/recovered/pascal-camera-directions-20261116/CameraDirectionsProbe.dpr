library CameraDirectionsProbe;
uses CameraDirections;
var Keep: array[0..4] of Pointer;
begin
  Keep[0]:=@GetCameraAbsoluteLeftDirection;
  Keep[1]:=@GetCameraAbsoluteRightDirection;
  Keep[2]:=@GetCameraAbsoluteForwardDirection;
  Keep[3]:=@GetCameraAbsoluteBackwardDirection;
  Keep[4]:=Pointer(TCameraView);
end.
