library TrackProbe101;
uses Classes,Track101;
var P:TTrackPoint101;T:TTrack101;S:TStream;I:Integer;
procedure Keep;
begin P.ReadFromStream(S);P.WriteToStream(S);I:=T.GetCount;T.SetCurrentIndex(I);I:=T.GetFirstIndex;I:=T.GetLastIndex;end;
exports Keep;
begin end.
