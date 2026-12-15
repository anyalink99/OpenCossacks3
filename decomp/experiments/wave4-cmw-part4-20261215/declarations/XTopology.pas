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
    SourceRow: Integer;
    TargetColumn: Integer;
    TargetRow: Integer;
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
    FPathObjectCount: Integer;
    FArea: Integer;
    FDistance: Single;
    FPrevious: Integer;
    FBlocked: Boolean;
    FNeedPath: Boolean;
    FVisited: Boolean;
    FChecked: Boolean;
    FRegionBorder: Boolean;
    FZoneFlags: Byte;
    FPathFlags: Byte;
    FWeight: Single;
    FMinI: Integer;
    FMaxI: Integer;
    FMinJ: Integer;
    FMaxJ: Integer;
    FBuffer: Pointer;
    FRegion: Integer;
    FOwner: TObject;
    FNeighbours: array of TXNeighbour;
    FConnections: array of TXConnection;
    FTrackPoints: TXTopTrackPoints;
    FExitPoints: TXTopTrackPoints;
  end;

implementation

end.
