unit XTopology;

interface

type
  TXConnection = record
    Zone: Integer;
    Distance: Integer;
  end;

  TXTopTrackPoint = record
    X: Single;
    Y: Single;
    Index: Integer;
    Flags: Byte;
  end;

  TXTopTrackPoints = array of TXTopTrackPoint;

  TXNeighbour = record
    Zone: Integer;
    Direct: Boolean;
    SourceColumn: Integer;
    Member1192: Integer;
    Member1207: Integer;
    Member1209: Integer;
    Points: TXTopTrackPoints;
  end;

  TXTopZone = class(TObject)
  public
    FIndex: Integer;
    FCellCount: Integer;
    FSeedX: Single;
    FSeedY: Single;
    FCenterX: Single;
    FCenterY: Single;
    FField0584: Integer;
    FArea: Integer;
    FDistance: Single;
    FPrevious: Integer;
    FBlocked: Boolean;
    FNeedPath: Boolean;
    FVisited: Boolean;
    FChecked: Boolean;
    FField0686: Boolean;
    FField1027: Byte;
    FField0581: Byte;
    FWeight: Single;
    FMinI: Integer;
    FMaxI: Integer;
    FField0474: Integer;
    FMaxJ: Integer;
    FBuffer: Pointer;
    FRegion: Integer;
    FOwner: TObject;
    FNeighbours: array of TXNeighbour;
    FConnections: array of TXConnection;
    FTrackPoints: TXTopTrackPoints;
    FField0262: TXTopTrackPoints;
  end;

implementation

end.
