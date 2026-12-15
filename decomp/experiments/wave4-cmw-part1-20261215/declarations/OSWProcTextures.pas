unit OSWProcTextures;

interface

uses
  OSWMisc, OSWTexture;

type
  TOSWProcTextureNoise = class(TOSWTextureImage)
  private
    FBitmap: TOSWBitmap32;
    FWidth: Integer;
    FHeight: Integer;
    FMinCut: Byte;
    FSharpness: Single;
    FNoiseAnimate: Single;
    FSeamless: Boolean;
    FGradients: array[0..767] of Single;
  end;

implementation

end.
