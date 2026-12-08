library GameTemplateBodiesSpatialPairs;
uses
  SpatialPairs100;
var Keep: array[0..15] of Pointer;
begin
  Keep[0] := @SpatialPairs100.RectanglesOverlapNoMargin;
  Keep[1] := @SpatialPairs100.RectangleCircleOverlapNoMargin;
  Keep[2] := @SpatialPairs100.CirclesOverlapNoMargin;
  Keep[3] := @SpatialPairs100.CircleRectangleOverlapNoMargin;
  Keep[4] := @SpatialPairs100.BoxesOverlapNoMargin;
  Keep[5] := @SpatialPairs100.BoxSphereOverlapNoMargin;
  Keep[6] := @SpatialPairs100.SpheresOverlapNoMargin;
  Keep[7] := @SpatialPairs100.SphereBoxOverlap;
  Keep[8] := @SpatialPairs100.RectanglesOverlap;
  Keep[9] := @SpatialPairs100.RectangleCircleOverlap;
  Keep[10] := @SpatialPairs100.CirclesOverlap;
  Keep[11] := @SpatialPairs100.CircleRectangleOverlap;
  Keep[12] := @SpatialPairs100.BoxesOverlap;
  Keep[13] := @SpatialPairs100.BoxSphereOverlap;
  Keep[14] := @SpatialPairs100.SpheresOverlap;
  Keep[15] := @SpatialPairs100.SphereBoxOverlapMargin;
end.
