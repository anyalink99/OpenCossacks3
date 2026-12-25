library Carrier;

uses
  frmTriggerEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormTriggerEditor;
    1: Result := @FormTriggerEditor;
    2: Result := @ReleaseFormTriggerEditor;
  end;
end;

procedure Use(Form: TFormTriggerEditor); stdcall;
begin
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
