unit XSedimentInterface;

interface

uses OSWParents;

type
  TXParticleCube = class(TOSWBaseSceneObject)
  public
    FName: AnsiString;
    FActive: Boolean;
    FWidth: Single;
    FHeight: Single;
    FDepth: Single;
    FAutoOffsetFromCamera: Boolean;
    FParticleCollection: TObject;
    FParticleCubeManager: TObject;
    FField0150: TObject;
    FElapsed: Double;
    FField0620: TAffineVector;
    FCurrentCamera: TAffineVector;
  end;

implementation

end.
