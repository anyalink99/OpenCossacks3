unit XRenderPool;

interface

uses
  Wave4Base;

type
  TXRenderPoolItem = class(TObject)
  public
    Objects: TPersistentObjectList;
    Mesh: TObject;
    Material: TOSWLibMaterial;
    MinDist: Single;
    Member1070: Single;
    MaxDist: Single;
    Member1058: Single;
    Member1071: Single;
    Member1059: Single;
    Member1129: TRenderPool;
    RenderData: Integer;
  end;

implementation

end.
