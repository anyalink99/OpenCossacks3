library AmbientProbe;
uses AmbientHandles;
var Keep: array[0..2] of Pointer;
begin
  Keep[0]:=@AmbientHandles.GetSndAmbientThreadHandleByName;
  Keep[1]:=@AmbientHandles.SetSndAmbientThreadActiveSoundByName;
  Keep[2]:=Pointer(TAmbientThreadView);
end.
