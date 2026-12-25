library Carrier;

uses
  XDScriptEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TExecuteForm;
    1: Result := @FrmExecute;
    2: Result := @DScriptEditorExecuteMenu;
    3: Result := @DScriptEditorLoadMap;
    4: Result := @DScriptEditorSaveMap;
    5: Result := @DScriptEditorSaveMapAs;
    6: Result := @DScriptEditorRegisterMenu;
    7: Result := @DScriptEditorUnregisterMenu;
    8: Result := @DScriptEditorMouseMove;
    9: Result := @DScriptEditorShowMessage;
    10: Result := @DScriptEditorStartCapture;
    11: Result := @DScriptEditorStopCapture;
    12: Result := @DScriptEditorGetCaptureMode;
    13: Result := @DScriptEditorSetWindowSize;
  end;
end;

exports
  Keep;

begin
end.
