library CameraTrackSmoothingProbe;
uses CameraTrackSmoothing;
var Keep: array[0..7] of Pointer;
begin
  Keep[0]:=@SetCameraTrackAccelerationFactor;
  Keep[1]:=@SetCameraTrackSmoothMoveStepInterval;
  Keep[2]:=@SetCameraTrackSmoothMoveStep;
  Keep[3]:=@SetCameraTrackSmoothLocalMoveStepInterval;
  Keep[4]:=@SetCameraTrackSmoothLocalMoveStep;
  Keep[5]:=Pointer(TScriptRootView);
  Keep[6]:=Pointer(TTrackManagerView);
  Keep[7]:=Pointer(TTrackItemView);
end.
