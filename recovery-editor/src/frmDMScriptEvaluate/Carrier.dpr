library Carrier;

uses
  frmDMScriptEvaluate;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormScriptEvaluate;
    1: Result := @FormScriptEvaluate;
    2: Result := @ReleaseFormScriptEvaluate;
  end;
end;

procedure KeepProperties(Form: TFormScriptEvaluate); stdcall;
begin
  Form.OnEnter := Form.OnEnter;
  Form.OnExit := Form.OnExit;
end;

exports
  Keep, KeepProperties;

begin
end.
