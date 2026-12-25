library Carrier;

uses
  frmColorEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TColorEditorForm;
    1: Result := @ColorEditorForm;
    2: Result := @TColorEditorForm.Execute;
  end;
end;

exports
  Keep;

begin
end.
