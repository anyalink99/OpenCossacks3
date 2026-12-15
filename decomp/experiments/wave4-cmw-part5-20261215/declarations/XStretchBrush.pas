unit XStretchBrush;

interface

uses
  Wave4Base;

type
  TXStretchGroupInfo = class(TObject)
  public
    FGroup: TXGroup;
    Columns: Integer;
    Angle: Single;
    GroupIndex: Integer;
    Target: TAffineVector;
    Direction: TAffineVector;
    TrackMode: Boolean;
    WallMode: Boolean;
    Width: Single;
    Depth: Single;
    Rows: Integer;
    Across: TAffineVector;
    Position: TAffineVector;
    WallObject: TXGameObject;
    WallHit: TAffineVector;
    HasWall: Boolean;
    WallHeight: Single;
    Occupied: array of array of Boolean;
  end;

implementation

end.
