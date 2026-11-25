library GameTemplateBodiesVorbisDispatch;
uses
  VorbisDispatch;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @VorbisDispatch.LoadOgg;
  Keep[1] := @VorbisDispatch.LoadVorbis;
  Keep[2] := @VorbisDispatch.LoadVCEdit;
  Keep[3] := @VorbisDispatch.LoadVorbisEnc;
  Keep[4] := @VorbisDispatch.LoadVorbisFile;
end.
