library GameTemplateBodiesPropertyStreams;
uses
  PropertyStreams;
var Keep: array[0..11] of Pointer;
begin
  Keep[0] := @PropertyStreams.TXBasePropertyView.WriteToStream;
  Keep[1] := @PropertyStreams.TXBasePropertyView.ReadFromStream;
  Keep[2] := @PropertyStreams.TXMainPropertyView.WriteToStream;
  Keep[3] := @PropertyStreams.TXMainPropertyView.ReadFromStream;
  Keep[4] := @PropertyStreams.TXDebugPropertyView.WriteToStream;
  Keep[5] := @PropertyStreams.TXDebugPropertyView.ReadFromStream;
  Keep[6] := @PropertyStreams.TXCollisionMeshPropertyView.WriteToStream;
  Keep[7] := @PropertyStreams.TXCollisionMeshPropertyView.ReadFromStream;
  Keep[8] := @PropertyStreams.TXFrameAnimationPropertyView.WriteToStream;
  Keep[9] := @PropertyStreams.TXFrameAnimationPropertyView.ReadFromStream;
  Keep[10] := @PropertyStreams.TXOffsetPropertyView.WriteToStream;
  Keep[11] := @PropertyStreams.TXOffsetPropertyView.ReadFromStream;
end.
