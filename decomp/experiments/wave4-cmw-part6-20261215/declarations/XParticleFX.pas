unit XParticleFX;

interface

uses Classes;

type
  TXPFXLibSource = class(TCollectionItem)
  public
    SourceID: Integer;
    SourceName: AnsiString;
    FLibManagerName: AnsiString;
    FSourceData: TObject;
    FFireData: TObject;
    FTracerData: TObject;
    FThorData: TObject;
    FFountainData: TObject;
    FTrailData: TObject;
    FAtmosphereData: TObject;
    FSpriteData: TObject;
    FAnimatedSpriteData: TObject;
  end;

implementation

end.
