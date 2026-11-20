library Pilot;
uses XSoundState;
const Entries:array[0..6] of Pointer=(@TVolumeView.GetPlaying,@TVolumeView.GetMute,@TVolumeView.GetKillSndOutOfRad,@TVolumeView.SetKillSndOutOfRad,@TVolumeView.GetPause,@TVolumeView.GetRandomOffset,@TVolumeView.SetRandomOffset);
function Keep:Pointer;begin Result:=Entries[0];end;
exports Keep;
begin end.
