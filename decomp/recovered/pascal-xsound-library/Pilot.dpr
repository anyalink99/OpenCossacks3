library Pilot;

uses XSoundLibrary;

const
  Entries: array[0..2] of Pointer = (
    @TVolumeView.GetSoundLibrary, @TVolumeView.SetSoundLibrary,
    @TVolumeView.GetSoundName);

function Keep: Pointer;
begin
  Result := Entries[0];
end;

exports Keep;

begin
end.
