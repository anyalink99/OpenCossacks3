library SoundProbe;
uses SoundModes;
var Keep: array[0..2] of Pointer;
begin
  Keep[0]:=@SoundModes.GetSoundManagerMuteMode;
  Keep[1]:=@SoundModes.GetSoundManagerPauseMode;
  Keep[2]:=Pointer(TSoundManagerView);
end.
