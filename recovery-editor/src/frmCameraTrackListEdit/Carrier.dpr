library Carrier;

uses
  frmCameraTrackListEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCameraTrackListEditForm;
    1: Result := @frmCameraTrackListEdit.CameraTrackListEditForm;
    2: Result := @ReleaseCameraTrackListEditForm;
    3: Result := @TCameraTrackListEditForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
