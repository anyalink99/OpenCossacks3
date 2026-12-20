unit OSWParticleFX;

interface

uses Classes, OSWBase;

type
  TOSWParticle = class(TPersistentObject);
  TOSWParticleList = class(TPersistentObject);
  TOSWParticleFXRenderer = class(TOSWBaseSceneObject);
  TPFXLifeColors = class(TCollection);

  TOSWSourcePFXVelocityMode = (svmAbsolute, svmRelative);
  TOSWSourcePFXPositionMode = (spmAbsoluteOffset, spmRelative);
  TOSWSourcePFXDispersionMode = (sdmFast, sdmIsotropic);
  TOSWSourcePFXProgressMode = (spmBurst, spmRingExp, spmIsoExp);

  TPFXCreateParticleEvent = procedure(Sender: TObject; aParticle: TOSWParticle) of object;
  TSpritesPerTexture = (sptOne, sptFour);
  TSpriteColorMode = (scmFade, scmInner, scmOuter, scmNone);

  TOSWParticleFXManager = class(TOSWCadencedComponent)
  public
    FBlendingMode: TBlendingMode;
    FRenderer: TOSWParticleFXRenderer;
    FParticles: TOSWParticleList;
    FNextID: Integer;
    FOnCreateParticle: TPFXCreateParticleEvent;
    FAutoFreeWhenEmpty: Boolean;
    FUsers: TList;
    LibManagerName: AnsiString;
    FZTest: Boolean;
    FField0637: ByteBool;
    FZSort: Boolean;
    FNoFog: Boolean;
    FField0293: Boolean;
    procedure InitializeRendering(var RCI: TRenderContextInfo); dynamic; abstract;
    procedure FinalizeRendering(var RCI: TRenderContextInfo); dynamic; abstract;
  end;

  TOSWParticleFXEffect = class(TOSWObjectPostEffect)
  public
    FManager: TOSWParticleFXManager;
    FEffectScale: Single;
  end;

  TOSWSourcePFXEffect = class(TOSWParticleFXEffect)
  public
    FInitialVelocity: TOSWCoordinates;
    FInitialPosition: TOSWCoordinates;
    FPositionDispersionRange: TOSWCoordinates;
    FVelocityDispersion: Single;
    FPositionDispersion: Single;
    FParticleInterval: Single;
    FVelocityMode: TOSWSourcePFXVelocityMode;
    FPositionMode: TOSWSourcePFXPositionMode;
    FDispersionMode: TOSWSourcePFXDispersionMode;
    FEnabled: Boolean;
    FDisabledIfOwnerInvisible: Boolean;
    FTimeRemainder: Double;
    FRotationDispersion: Single;
    FLifeTime: Single;
    FProgressMode: TOSWSourcePFXProgressMode;
    FMinExpInitSpeed: Single;
    FMaxExpInitSpeed: Single;
    FExpNumbParticles: Integer;
    FSleepTime: Single;
  end;

  TOSWDynamicPFXManager = class(TOSWParticleFXManager)
  public
    FAcceleration: TOSWCoordinates;
    FFriction: Single;
    FCurrentTime: Double;
    FRotationCenter: TAffineVector;
    function MaxParticleAge: Single; dynamic; abstract;
  end;

  TOSWLifeColoredPFXManager = class(TOSWDynamicPFXManager)
  public
    FLifeColors: TPFXLifeColors;
    FLifeColorsLookup: TList;
    FLifeRotations: Boolean;
    FField0424: Boolean;
    FColorInner: TOSWColor;
    FColorOuter: TOSWColor;
    FParticleSize: Single;
    FMixLSDiff0: Boolean;
    FMixLSDiff0Factor: Single;
    FField0425: TAffineVector;
    procedure InitializeRendering(var RCI: TRenderContextInfo); override;
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override;
    function MaxParticleAge: Single; override;
  end;

  TOSWBaseSpritePFXManager = class(TOSWLifeColoredPFXManager)
  public
    FTextureHandle: TOSWTextureHandle;
    FField1004: TAffineVector;
    FField1005: TAffineVector;
    FField1001: TAffineVector;
    FVertices: TAffineVectorList;
    FField0995: TAffineVectorList;
    FAspectRatio: Single;
    FRotation: Single;
    FShareSprites: TOSWBaseSpritePFXManager;
    FMaterialLibrary: TOSWMaterialLibrary;
    FShareLibMaterialName: AnsiString;
    FShareLibMaterial: TOSWLibMaterial;
    FSpritesPerTexture: TSpritesPerTexture;
    FColorMode: TSpriteColorMode;
    procedure InitializeRendering(var RCI: TRenderContextInfo); override;
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override;
  end;

implementation

procedure TOSWLifeColoredPFXManager.InitializeRendering(var RCI: TRenderContextInfo);
begin
end;

procedure TOSWLifeColoredPFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
end;

function TOSWLifeColoredPFXManager.MaxParticleAge: Single;
begin
  Result := 0.0;
end;

procedure TOSWBaseSpritePFXManager.InitializeRendering(var RCI: TRenderContextInfo);
begin
end;

procedure TOSWBaseSpritePFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
end;

end.
