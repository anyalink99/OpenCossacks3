library CameraTrackFogExtrasProbe;
uses CameraTrackFogExtras;
var Keep: array[0..9] of Pointer;
begin
  Keep[0]:=@CameraTrackFogExtras.CameraTrackClear;
  Keep[1]:=@CameraTrackFogExtras.DeleteCameraTrackPointByIndex;
  Keep[2]:=@CameraTrackFogExtras.GetCameraTrackIndexByName;
  Keep[3]:=@CameraTrackFogExtras.GetCameraTrackNameByIndex;
  Keep[4]:=@CameraTrackFogExtras.SetCameraDynFogStart;
  Keep[5]:=@CameraTrackFogExtras.SetCameraDynFogEnd;
  Keep[6]:=@CameraTrackFogExtras.SetCameraDynFogPower;
  Keep[7]:=@CameraTrackFogExtras.SetCameraDynFogOffset;
  Keep[8]:=Pointer(TTrackManagerView);
  Keep[9]:=Pointer(TCameraView);
end.
