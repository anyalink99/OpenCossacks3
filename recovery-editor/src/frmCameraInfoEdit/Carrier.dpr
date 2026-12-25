library Carrier;

uses
  frmCameraInfoEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCameraInfoEditForm;
    1: Result := @frmCameraInfoEdit.CameraInfoEditForm;
    2: Result := @ReleaseCameraInfoEditForm;
    3: Result := @TCameraInfoEditForm.SetPCameraInfo;
    4: Result := @TCameraInfoEditForm.UpdateData;
    5: Result := @TCameraInfoEditForm.LoadData;
  end;
end;

exports
  Keep;

begin
end.
