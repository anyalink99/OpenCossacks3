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
    Member1263: Boolean;
    Width: Single;
    Depth: Single;
    Rows: Integer;
    Across: TAffineVector;
    Position: TAffineVector;
    Member1264: TXGameObject;
    Member1262: TAffineVector;
    Member1033: Boolean;
    Member1261: Single;
    Occupied: array of array of Boolean;
  end;

implementation

end.
