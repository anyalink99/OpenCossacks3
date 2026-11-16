library SoundProbe;
uses SoundUnload;
var Keep: array[0..5] of Pointer;
begin
  Keep[0]:=@SoundUnload.SoundManagerUnloadSource;
  Keep[1]:=@SoundUnload.SoundManagerUnloadLibrary;
  Keep[2]:=Pointer(TSoundLibraryView);
  Keep[3]:=@SoundUnload.SoundManagerPreloadSource;
  Keep[4]:=@SoundUnload.SoundManagerRequestAmbientThreads;
  Keep[5]:=@SoundUnload.SoundManagerUnloadAmbientThreads;
end.
