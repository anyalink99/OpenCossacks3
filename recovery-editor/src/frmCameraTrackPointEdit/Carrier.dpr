library Carrier;

uses
  frmCameraTrackPointEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCameraTrackPointEdit;
    1: Result := @frmCameraTrackPointEdit.CameraTrackPointEdit;
    2: Result := @ReleaseCameraTrackPointEdit;
    3: Result := @TCameraTrackPointEdit.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
