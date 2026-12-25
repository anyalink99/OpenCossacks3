library Carrier;

uses
  frmAnimationEditor;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFrmAnimations;
    1: Result := @frmAnimationEditor.FrmAnimationsEditor;
    2: Result := @ReleaseFrmAnimationsEditor;
  end;
end;

exports
  Keep;

begin
end.
