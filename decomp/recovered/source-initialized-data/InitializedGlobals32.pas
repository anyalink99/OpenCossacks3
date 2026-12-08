unit InitializedGlobals32;

{ Initialized globals of the game DATA section, batch 32 (batch 31 code), described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it (see selection.json: reader instruction or the companion declaration
  of an accepted template layer); the value is the initial value of the global. Pointer constants
  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).
  Names keep the VA until the declaring unit is known. }

interface

uses
  SpatialPairs100;

{$J+}
const
  G008FA6B4: array[0..3] of Pointer =
    (@SpatialPairs100.RectanglesOverlapNoMargin, @SpatialPairs100.RectangleCircleOverlapNoMargin,
    @SpatialPairs100.CircleRectangleOverlapNoMargin, @SpatialPairs100.CirclesOverlapNoMargin);
  G008FA6C4: array[0..3] of Pointer =
    (@SpatialPairs100.BoxesOverlapNoMargin, @SpatialPairs100.BoxSphereOverlapNoMargin,
    @SpatialPairs100.SphereBoxOverlap, @SpatialPairs100.SpheresOverlapNoMargin);
  G008FA6D4: array[0..3] of Pointer =
    (@SpatialPairs100.RectanglesOverlap, @SpatialPairs100.RectangleCircleOverlap,
    @SpatialPairs100.CircleRectangleOverlap, @SpatialPairs100.CirclesOverlap);
  G008FA6E4: array[0..3] of Pointer =
    (@SpatialPairs100.BoxesOverlap, @SpatialPairs100.BoxSphereOverlap, @SpatialPairs100.SphereBoxOverlapMargin,
    @SpatialPairs100.SpheresOverlap);

implementation

end.
