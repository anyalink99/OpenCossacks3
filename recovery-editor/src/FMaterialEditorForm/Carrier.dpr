library Carrier;

uses
  FMaterialEditorForm;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TMaterialEditorForm;
    1: Result := @MaterialEditorForm;
    2: Result := @TMaterialEditorForm.Execute;
  end;
end;

exports
  Keep;

begin
end.
