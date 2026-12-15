unit XStretchBrush;

interface

uses OSWParents;

type
  TXStretchLogicLine = class(TXStretchLogicBase)
  public
    CurrentGroups: TObject;
    StartPoint: TAffineVector;
    EndPoint: TAffineVector;
    MaxPlacementShift: Single;
    LineDirection: TAffineVector;
    Across: TAffineVector;
    LineLength: Single;
    PlacementDepth: Single;
    Angle: Single;
    FFormationOwner: TObject;
  end;

implementation

end.
