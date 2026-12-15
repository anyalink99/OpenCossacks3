unit OSWMesh;

interface

uses
  OSWGeometry, OSWScene;

type
  TVertexList = class(TObject);
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);

  TOSWMesh = class(TOSWSceneObject)
  private
    FVertices: TVertexList;
  public
    FMode: TMeshMode;
    FVertexMode: TVertexMode;
  private
    FAxisAlignedDimensionsCache: TVector;
  end;

implementation

end.
