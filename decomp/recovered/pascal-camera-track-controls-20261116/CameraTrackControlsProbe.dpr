library CameraTrackControlsProbe;
uses CameraTrackControls;
var Keep: array[0..8] of Pointer;
begin
  Keep[0]:=@GetCameraCurrentTrackIndex;
  Keep[1]:=@SetCameraCurrentTrackIndex;
  Keep[2]:=@IsCameraMoveToPosition;
  Keep[3]:=@SetCameraTrackListEnable;
  Keep[4]:=@GetCameraTrackListEnable;
  Keep[5]:=Pointer(TCameraView);
  Keep[6]:=Pointer(TCameraTrackView);
  Keep[7]:=Pointer(TSubManagerView);
  Keep[8]:=Pointer(TScriptRootView);
end.
