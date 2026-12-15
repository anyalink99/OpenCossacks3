unit XSkyDome;

interface

uses Wave4Part4Base;

type
  TXSkyDome = class(TOSWCameraInvariantObject)
  public
    SkyVisible: Boolean;
    SkyActive: Boolean;
    UpperBand: TObject;
    LowerBand: TObject;
    FDateTimeManager: TObject;
    FColorTableInterface: TObject;
    FStars: TObject;
    FFileName: AnsiString;
    FMaterialLibraryFileName: AnsiString;
    FScaleFactor: TObject;
    FBlendLibMaterial: TObject;
    FBlendAlpha: Single;
    FBlendMode: Boolean;
    FFocalLength: Single;
    FSceneScaleX: Single;
    FSceneScaleY: Single;
  end;

implementation

end.
