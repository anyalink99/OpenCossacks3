library Carrier;

uses
  XSound;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXSoundVolume;
    1: Result := TXSoundVolumes;
    2: Result := TXSoundItem;
    3: Result := TXSoundCollection;
    4: Result := TXAmbientThreadItem;
    5: Result := TXAmbientThreadCollection;
    6: Result := TXSoundManager;
    7: Result := @TXSoundVolumes.GetSoundVolumeByIndex;
    8: Result := @TXSoundVolumes.RemoveSoundVolume;
    9: Result := @TXSoundItem.SaveToStruct;
    10: Result := @TXSoundCollection.SaveToStruct;
    11: Result := @TXAmbientThreadItem.GetIndex;
    12: Result := @TXAmbientThreadCollection.SaveToStruct;
    13: Result := @TXAmbientThreadItem.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
