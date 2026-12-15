unit XEditorBrushes;

interface

uses
  Wave4Base;

type
  TXBrushSceneObject = class(TObject)
  public
    SceneObject: TOSWBaseSceneObject;
    OriginOffset: TAffineVector;
    OriginalPosition: TAffineVector;
    OriginalDirection: TAffineVector;
    OriginalUp: TAffineVector;
  end;

  TXEditorBrushIntersection = record
    Mode: TXEditorBrushMode;
    Axes: TXEditorBrushIntersectionVectors;
    Target: TXBrushSceneObject;
    Bounds: TBoundingBox;
    Origin: TAffineVector;
    XAxis: TAffineVector;
    YAxis: TAffineVector;
    ZAxis: TAffineVector;
    Hit: TAffineVector;
  end;

  TXEditorBrush = class(TOSWBaseSceneObject)
  public
    Targets: TPersistentObjectList;
    XYColor: TVector;
    YZColor: TVector;
    ZXColor: TVector;
    PlaneSize: Single;
    CenterHitRadius: Single;
    XAxisColor: TVector;
    YAxisColor: TVector;
    ZAxisColor: TVector;
    AxisLength: Single;
    ArrowLength: Single;
    ArrowRadius: Single;
    ArrowBottom: Single;
    ScaleBoxSize: Single;
    BoundingBoxColor: TVector;
    FMode: TXEditorBrushMode;
    FShowGroupTransform: Boolean;
    FShowWorldTransform: Boolean;
    RayOrigin: TAffineVector;
    RayDirection: TAffineVector;
    SelectedTransform: TXEditorBrushIntersection;
    FShowBoundingBox: Boolean;
    FShowCustAABBinSP: Boolean;
    FProject: TObject;
    FShowTerrainBrush: Boolean;
    FShowTrackPoints: Boolean;
  end;

implementation

end.
