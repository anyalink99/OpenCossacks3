unit XWorldViewer;

interface

uses Wave4Part4Base;

type
  TXWorldViewer = class(TOSWBaseSceneObject)
  public
    FWorld: TObject;
    FTerrain: TObject;
    FMap: TObject;
    FWorldViewerCollisionOffset: Single;
    FWorldViewerCollisionColor: TVector4f;
    ViewFrustum: TObject;
    FWorldViewerTopologyOffset: Single;
    FWorldViewerTopologyColor: TVector4f;
    FWorldViewerCollisionVisible: Boolean;
    FWorldViewerTopologyVisible: Boolean;
  end;

implementation

end.
