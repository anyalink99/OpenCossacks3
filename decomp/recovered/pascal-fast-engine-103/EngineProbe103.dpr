library EngineProbe103;
uses ActorTracks103;
var T:TTrack;I:Integer;F:Single;
procedure Keep;
begin
 I:=T.NextIndex;I:=T.FindIndex(I);T.SelectSegment(F);T.SetTime(F);
end;
exports Keep;
begin end.
