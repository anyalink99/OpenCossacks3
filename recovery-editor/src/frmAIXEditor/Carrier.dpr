library Carrier;

uses
  frmAIXEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAIXEditor;
    1: Result := @AIXEditorShowModal;
    2: Result := @AIXEditor;
    3: Result := @ReleaseAIXEditor;
    4: Result := @SetAIXEditor;
    5: Result := @CloseAIXEditor;
    6: Result := @AIXEditorList;
    7: Result := @GetAIXEditorList;
    8: Result := @GetOrAddAIXEditorList;
    9: Result := @CloseAIXEditorList;
    10: Result := @CloseModalAIXEditorList;
    11: Result := @ReleaseAIXEditorList;
    12: Result := @TAIXEditor.SetStateIndex;
  end;
end;

procedure KeepProperties(Form: TAIXEditor); stdcall;
begin
  Form.Mode := Form.Mode;
  Form.OnEnter := Form.OnEnter;
  Form.OnExit := Form.OnExit;
end;

exports
  Keep, KeepProperties;

begin
end.
