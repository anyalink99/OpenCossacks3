library CameraInfoRecordsProbe;
uses CameraInfoRecords;
var Keep: array[0..4] of Pointer;
begin
  Keep[0]:=@SetCameraRestrictInfo;
  Keep[1]:=@GetCameraRestrictInfo;
  Keep[2]:=@SetCameraFreeRotationInfo;
  Keep[3]:=@GetCameraFreeRotationInfo;
  Keep[4]:=Pointer(TCameraView);
end.
