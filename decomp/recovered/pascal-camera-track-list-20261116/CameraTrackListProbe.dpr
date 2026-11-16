library CameraTrackListProbe;
uses CameraTrackList;
var Keep: array[0..5] of Pointer;
begin
  Keep[0]:=@CameraTrackListClear;
  Keep[1]:=@DeleteCameraTrack;
  Keep[2]:=@GetCameraTrackListCount;
  Keep[3]:=@AddCameraTrack;
  Keep[4]:=Pointer(TScriptRootView);
  Keep[5]:=Pointer(TCameraTrackView);
end.
