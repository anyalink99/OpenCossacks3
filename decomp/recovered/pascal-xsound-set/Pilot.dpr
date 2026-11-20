library Pilot;
uses XSoundSet;
const Entries:array[0..10] of Pointer=(@TVolumeView.SetPriority,@TVolumeView.SetVolume,@TVolumeView.SetMinDistance,@TVolumeView.SetMaxDistance,@TVolumeView.SetInsideConeAngle,@TVolumeView.SetOutsideConeAngle,@TVolumeView.SetConeOutsideVolume,@TVolumeView.SetNbLoops,@TVolumeView.SetFrequency,@TVolumeView.SetVolumeRadius,@TVolumeView.SetMaxVolumeRadius);
function Keep:Pointer;begin Result:=Entries[0];end;
exports Keep;
begin end.
