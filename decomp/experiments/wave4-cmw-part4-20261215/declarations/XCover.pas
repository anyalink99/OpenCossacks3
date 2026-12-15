unit XCover;

interface

uses Wave4Part4Base;

type
  TXCoverMesh = class(TOSWBaseMesh)
  public
    OwnerLibrary: TObject;
    LODs: TObject;
    Handles: TPersistentObjectList;
    MeshIndex: Integer;
    DMax: Single;
    DMaxSquared: Single;
    FadeScale: Boolean;
    FadeDMin: Single;
    FadeDMinSquared: Single;
    FadePower: Single;
    FadeMaxScaleX: Single;
    FadeMinScaleX: Single;
    FadeMaxScaleY: Single;
    FadeMinScaleY: Single;
    FadeMaxScaleZ: Single;
    FadeMinScaleZ: Single;
    WavingFreq: Single;
    WavingAmp: Single;
    Translate: TAffineVector;
  end;

implementation

end.
