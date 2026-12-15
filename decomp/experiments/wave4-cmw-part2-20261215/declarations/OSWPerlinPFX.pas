unit OSWPerlinPFX;

interface

uses OSWParticleFX;

type
  TOSWPerlinPFXManager = class(TOSWBaseSpritePFXManager)
  public
    FTexMapSize: Integer;
    FNoiseSeed: Integer;
    FNoiseScale: Integer;
    FNoiseAmplitude: Integer;
    FSmoothness: Single;
    FBrightness: Single;
    FGamma: Single;
    FPointLightImage: Boolean;
  end;

implementation

end.
