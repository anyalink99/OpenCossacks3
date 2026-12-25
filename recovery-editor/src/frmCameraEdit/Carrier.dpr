library Carrier;

uses
  frmCameraEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCameraEditForm;
    1: Result := @frmCameraEdit.CameraEditForm;
    2: Result := @ReleaseCameraEditForm;
    3: Result := @TCameraEditForm.SetCamera;
    4: Result := @TCameraEditForm.RefreshCamera;
    5: Result := @TCameraEditForm.ApplyData;
  end;
end;

exports
  Keep;

begin
end.
