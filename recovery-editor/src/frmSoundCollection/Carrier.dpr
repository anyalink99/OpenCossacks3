library Carrier;

uses
  frmSoundCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSoundCollection;
    1: Result := @frmSoundCollection.FormSoundCollection;
    2: Result := @ReleaseFormSoundCollection;
  end;
end;

exports
  Keep;

begin
end.
