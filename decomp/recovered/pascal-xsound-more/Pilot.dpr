library Pilot;
uses XSoundMore;
const Entries:array[0..8] of Pointer=(@TVolumeView.GetPriority,@TVolumeView.GetVolume,@TVolumeView.GetMinDistance,@TVolumeView.GetMaxDistance,@TVolumeView.GetInsideConeAngle,@TVolumeView.GetOutsideConeAngle,@TVolumeView.GetConeOutsideVolume,@TVolumeView.GetNbLoops,@TVolumeView.GetFrequency);
function Keep:Pointer;begin Result:=Entries[0];end;
exports Keep;
begin end.
