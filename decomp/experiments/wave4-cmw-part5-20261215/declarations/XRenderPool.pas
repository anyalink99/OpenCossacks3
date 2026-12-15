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
    MinDist2: Single;
    MaxDist: Single;
    MaxDist2: Single;
    MinDistIM2: Single;
    MaxDistIM2: Single;
    RenderCallback: TRenderPool;
    RenderData: Integer;
  end;

implementation

end.
