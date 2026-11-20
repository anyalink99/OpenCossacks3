library Pilot;
uses XSoundProbe;
const Entries:array[0..2] of Pointer=(@TVolumeView.GetSource,@TVolumeView.GetRadius,@TVolumeView.GetMaxRadius);
function Keep:Pointer;begin Result:=Entries[0];end;
exports Keep;
begin end.
