library Carrier;

uses
  frmObjectManagerEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TfrmObjectManager;
    1: Result := @frmObjectManagerEdit.FrmObjectManager;
    2: Result := @ReleaseFrmObjectManager;
  end;
end;

exports
  Keep;

begin
end.
