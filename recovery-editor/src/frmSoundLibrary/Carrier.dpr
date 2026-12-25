library Carrier;

uses
  frmSoundLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSoundLibrary;
    1: Result := @frmSoundLibrary.FormSoundLibrary;
    2: Result := @ReleaseFormSoundLibrary;
  end;
end;

exports
  Keep;

begin
end.
