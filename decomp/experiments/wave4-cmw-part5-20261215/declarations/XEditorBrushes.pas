unit XEditorBrushes;

interface

uses
  Wave4Base;

type
  TXBrushSceneObject = class(TObject)
  public
    SceneObject: TOSWBaseSceneObject;
    Member1093: TAffineVector;
    OriginalPosition: TAffineVector;
    Member1091: TAffineVector;
    Member1092: TAffineVector;
  end;

  TXEditorBrushIntersection = record
    Mode: TXEditorBrushMode;
    Axes: TXEditorBrushIntersectionVectors;
    Target: TXBrushSceneObject;
    Bounds: TDeclType1210;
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
    Member1105: Single;
    Member0047: Single;
    Member1269: TVector;
    Member1272: TVector;
    Member1275: TVector;
    Member0018: Single;
    ArrowLength: Single;
    Member0015: Single;
    Member0014: Single;
    Member1156: Single;
    Member0040: TVector;
    FMode: TXEditorBrushMode;
    FField0776: Boolean;
    FField0778: Boolean;
    RayOrigin: TAffineVector;
    RayDirection: TAffineVector;
    Member1168: TXEditorBrushIntersection;
    FField0774: Boolean;
    FField0775: Boolean;
    FProject: TObject;
    FField0777: Boolean;
    FShowTrackPoints: Boolean;
  end;

implementation

end.
