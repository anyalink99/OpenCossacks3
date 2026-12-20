unit XCover;

interface

uses Wave4Part4Base;

type
  TXCoverMesh = class(TOSWBaseMesh)
  public
    Member1096: TObject;
    LODs: TObject;
    Handles: TPersistentObjectList;
    MeshIndex: Integer;
    DMax: Single;
    Member0078: Single;
    FadeScale: Boolean;
    FadeDMin: Single;
    Member0097: Single;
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
