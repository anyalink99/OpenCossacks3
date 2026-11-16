library SoundProbe;
uses SoundFactors;
var Keep: array[0..4] of Pointer;
begin
  Keep[0]:=@SoundFactors.SetSoundManagerHeightFactor;
  Keep[1]:=@SoundFactors.GetSoundManagerHeightFactor;
  Keep[2]:=@SoundFactors.SetSoundManagerScaleFactor;
  Keep[3]:=@SoundFactors.GetSoundManagerScaleFactor;
  Keep[4]:=Pointer(TSoundManagerView);
end.
