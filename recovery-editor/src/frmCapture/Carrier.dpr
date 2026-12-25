library Carrier;

uses
  frmCapture, XGameObject;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormCapture;
    1: Result := @TFormCapture.PauseCapture;
    2: Result := @TFormCapture.StartCapture;
    3: Result := @TFormCapture.StopCapture;
    4: Result := @TFormCapture.DoRenderBuffer;
    5: Result := @TFormCapture.DoSaveSnapshot;
    6: Result := @TFormCapture.OnEndFrame;
    7: Result := @TFormCapture.UpdateStatusBar;
    8: Result := TXGameObject;
  end;
end;

exports
  Keep;

begin
end.
