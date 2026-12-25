library Carrier;

uses
  FVectorEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TVectorEditorForm;
    1: Result := @VectorEditorForm;
    2: Result := @TVectorEditorForm.Execute;
  end;
end;

exports
  Keep;

begin
end.
