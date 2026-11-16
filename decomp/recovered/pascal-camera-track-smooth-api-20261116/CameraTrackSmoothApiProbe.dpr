library CameraTrackSmoothApiProbe;
uses CameraTrackSmoothApi;
var Keep: array[0..8] of Pointer;
begin
  Keep[0]:=@SetCameraTrackSmooth;
  Keep[1]:=@SetCameraTrackSmoothMoveTime;
  Keep[2]:=@SetCameraTrackSmoothLocalMoveTime;
  Keep[3]:=@GetCameraTrackSmooth;
  Keep[4]:=@GetCameraTrackSmoothMoveTime;
  Keep[5]:=@GetCameraTrackSmoothLocalMoveTime;
  Keep[6]:=Pointer(TScriptRootView);
  Keep[7]:=Pointer(TTrackManagerView);
  Keep[8]:=Pointer(TTrackItemView);
end.
