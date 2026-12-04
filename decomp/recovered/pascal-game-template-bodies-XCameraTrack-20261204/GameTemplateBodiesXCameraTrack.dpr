library GameTemplateBodiesXCameraTrack;
uses
  XCameraTrack;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XCameraTrack.TXCameraTrack.PrepareMove;
end.
