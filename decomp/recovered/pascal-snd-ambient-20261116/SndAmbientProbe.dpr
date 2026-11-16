library SndAmbientProbe;
uses SndAmbient;
var Keep: array[0..4] of Pointer;
begin
  Keep[0]:=@SndAmbient.SndGetOrCreateAmbientThread;
  Keep[1]:=@SndAmbient.SetSndSoundFadePlaying;
  Keep[2]:=Pointer(TSoundThreadView);
  Keep[3]:=Pointer(TScriptRootView);
  Keep[4]:=Pointer(TAmbientManagerView);
end.
