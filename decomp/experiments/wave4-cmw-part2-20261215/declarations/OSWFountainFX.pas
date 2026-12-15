unit OSWFountainFX;

interface

uses OSWBase, OSWParticleFX;

type
  TOSWFountainFXManager = class(TOSWCadenceAbleComponent);
  TListSPTR = class(TObject);
  TCalcFloorEvent = procedure(Sender: TObject; const Pos: TAffineVector; var Floor: Single) of object;

  TOSWBFountainFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWFountainFXManager;
    FNextID: Integer;
    FActived: Boolean;
    FNbParticles: Integer;
    FMaxParticles: Integer;
    FAddPerTime: Integer;
    FDelPerTime: Integer;
    FVelocityMax: Integer;
    FVelocityMin: Integer;
    FAngleStartMax: Integer;
    FAngleStartMin: Integer;
    FFloor: Single;
    FPositionDispersion: Single;
    FPositionDispersionRange: TAffineVector;
    FOffset: TAffineVector;
    FScaleFactor: TAffineVector;
    FDirection: TVector;
    FUp: TVector;
    FFountainSizeMin: Single;
    FFountainSizeMax: Single;
    FParticlesSizeMax: Integer;
    FParticlesSizeMin: Integer;
    FBoundingFactorMax: Single;
    FBoundingFactorMin: Single;
    FParticleMassMin: Single;
    FParticleMassMax: Single;
    FTimesFactorMin: Double;
    FTimesFactorMax: Double;
    FLifeFactorMin: Single;
    FLifeFactorMax: Single;
    FBounding: Boolean;
    FRelative: Boolean;
    FColorStart: TVector;
    FColorEnd: TVector;
    FZWrite: Boolean;
    FZTest: Boolean;
    FBlendingMode: TBlendingMode;
    FSpritesPerTexture: TSpritesPerTexture;
    FLibMaterialName: AnsiString;
    FLibMaterial: TOSWLibMaterial;
    FGravity: Single;
    FStartScale: Single;
    FStopScale: Single;
    FPowerScale: Single;
    FPowerColor: Single;
    FNewTime: Double;
    FDeltaTime: Double;
    FParticles: TListSPTR;
    OnRayCast: TCalcFloorEvent;
  end;

implementation

end.
