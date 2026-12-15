unit OSWAnimatedSprite;

interface

uses
  Classes, OSWCollection, OSWScene;

type
  TSpriteAnimFrameList = class(TObject);
  TSpriteAnimMargins = class(TPersistent);
  TSpriteFrameDimensions = (sfdDimensions, sfdFrameSize);
  TXDynamicUniforms = class(TObject);

  TSpriteAnimation = class(TOSWCollectionItem)
  public
    FCurrentFrame: Integer;
    FStartFrame: Integer;
    FEndFrame: Integer;
    FFrameWidth: Integer;
    FFrameHeight: Integer;
    FInterval: Integer;
    FFrames: TSpriteAnimFrameList;
    FLibMaterialName: AnsiString;
    FLibMaterialIndex: Integer;
    FLibMaterialCached: TOSWLibMaterial;
    FDimensions: TSpriteFrameDimensions;
    FMargins: TSpriteAnimMargins;
    FImageWidth: Integer;
    FImageHeight: Integer;
    FUniforms: TXDynamicUniforms;
  end;

implementation

end.
