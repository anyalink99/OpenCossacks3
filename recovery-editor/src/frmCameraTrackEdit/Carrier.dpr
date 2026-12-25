library Carrier;

uses
  frmCameraTrackEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCameraTrackEditForm;
    1: Result := @frmCameraTrackEdit.CameraTrackEditForm;
    2: Result := @ReleaseCameraTrackEditForm;
    3: Result := @TCameraTrackEditForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
