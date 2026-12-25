library Carrier;

uses
  frmGameObjectEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TfrmGameObjectEditor;
    1: Result := @frmGameObjectEdit.FrmGameObjectEditor;
    2: Result := @ReleaseFrmGameObjectEditor;
  end;
end;

exports
  Keep;

begin
end.
