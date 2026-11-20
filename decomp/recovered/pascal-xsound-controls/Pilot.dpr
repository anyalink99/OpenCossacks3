library Pilot;

uses XSoundControls;

const
  Entries: array[0..8] of Pointer = (
    @TSourceView.ResolveSample, @TSourceView.GetSoundLibrary,
    @TSourceView.SetSoundLibrary, @TSourceView.SetSoundName,
    @TVolumeView.GetSoundEmitter, @TVolumeView.SetSoundName,
    @TVolumeView.SetPlaying, @TVolumeView.SetMute, @TVolumeView.SetPause);

function Keep: Pointer;
begin
  Result := Entries[0];
end;

exports Keep;

begin
end.
