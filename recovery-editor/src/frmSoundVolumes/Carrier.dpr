library Carrier;

uses
  XManager, frmSoundVolumes;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormSoundVolumes;
    1: Result := TXEditManager;
    2: Result := @FormSoundVolumes;
    3: Result := @ReleaseFormSoundVolume;
  end;
end;

procedure KeepProperties(Form: TFormSoundVolumes); stdcall;
begin
  Form.ClassSoundVolumes := Form.ClassSoundVolumes;
end;

exports
  Keep, KeepProperties;

begin
end.
