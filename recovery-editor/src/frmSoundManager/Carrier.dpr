library Carrier;

uses
  frmSoundManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSoundManager;
    1: Result := @frmSoundManager.FormSoundManager;
    2: Result := @ReleaseFormSoundManager;
  end;
end;

exports
  Keep;

begin
end.
