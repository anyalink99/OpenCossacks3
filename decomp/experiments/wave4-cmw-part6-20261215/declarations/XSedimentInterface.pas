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
    FCameraOffsets: TObject;
    FElapsed: Double;
    FPreviousCamera: TAffineVector;
    FCurrentCamera: TAffineVector;
  end;

implementation

end.
