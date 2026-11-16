library AmbientProbe;
uses AmbientSoundCallbacks;
var Keep: array[0..23] of Pointer;
begin
  Keep[0] := @GetSndAmbientThreadCurrentRange;
  Keep[1] := @GetSndAmbientThreadLoop;
  Keep[2] := @GetSndAmbientThreadMute;
  Keep[3] := @GetSndAmbientThreadPause;
  Keep[4] := @GetSndAmbientThreadPriority;
  Keep[5] := @GetSndAmbientThreadRanges;
  Keep[6] := @GetSndAmbientThreadSetPlaying;
  Keep[7] := @GetSndAmbientThreadSoundDelay;
  Keep[8] := @GetSndAmbientThreadSoundFrequency;
  Keep[9] := @GetSndAmbientThreadSoundVolume;
  Keep[10] := @GetSndAmbientThreadUseRanges;
  Keep[11] := @SetSndAmbientThreadCurrentRange;
  Keep[12] := @SetSndAmbientThreadLoop;
  Keep[13] := @SetSndAmbientThreadMute;
  Keep[14] := @SetSndAmbientThreadPause;
  Keep[15] := @SetSndAmbientThreadPriority;
  Keep[16] := @SetSndAmbientThreadRanges;
  Keep[17] := @SetSndAmbientThreadResetCurrentDelay;
  Keep[18] := @SetSndAmbientThreadSetPlaying;
  Keep[19] := @SetSndAmbientThreadSoundDelay;
  Keep[20] := @SetSndAmbientThreadSoundFrequency;
  Keep[21] := @SetSndAmbientThreadSoundVolume;
  Keep[22] := @SetSndAmbientThreadUseRanges;
  Keep[23] := Pointer(TAmbientThreadView);
end.
