unit GB0050C0E4_G2a;
interface
uses Classes, GC0050C0E4_G2a;
type
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TAffineVector = array[0..2] of Single;
  TRenderContextInfo = record
    Scene: TObject;
    Buffer: TObject;
  end;
  { OSWMisc: GLScene TGLCadenceAbleComponent / TGLUpdateAbleComponent (VMT slots $30 / $34) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;
  { OSWCadencer: GLScene TGLCustomCadencedComponent / TGLCadencedComponent (Cadencer at +30) }
  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  private
    FCadencer: TComponent;
  end;
  TOSWCadencedComponent = class(TOSWCustomCadencedComponent)
  end;
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TPFXCreateParticleEvent = procedure(Sender: TObject; aParticle: TObject) of object;
  { OSWParticleFX.TOSWParticleFXManager (instance size $64; published Renderer +38, OnCreateParticle +48,
    ManagerName +58, ZTest +5C, ZSort +5E, NoFog +5F; BlendingMode +34) }
  TOSWParticleFXManager = class(TOSWCadencedComponent)
  private
    FBlendingMode: TBlendingMode;
    FRenderer: TComponent;
    FParticles: TObject;
    FNextID: Integer;
    FOnCreateParticle: TPFXCreateParticleEvent;
    FAutoFreeWhenEmpty: Boolean;
    FUsers: TList;
    FManagerName: string;
    FZTest: Boolean;
    FOldDepthTest: ByteBool;
    FZSort: Boolean;
    FNoFog: Boolean;
    FOldFog: Boolean;
  protected
    procedure dep_008890AC(const val: TComponent);  { SetRenderer }
    procedure dep_008890D8(const aParticles: TObject);  { SetParticles }
    function TexturingMode: Cardinal; virtual; abstract;
    procedure InitializeRendering(var rci: TRenderContextInfo); dynamic; abstract;
    procedure BeginParticles(var rci: TRenderContextInfo); virtual; abstract;
    procedure RenderParticle(var rci: TRenderContextInfo; aParticle: TObject); virtual; abstract;
    procedure EndParticles(var rci: TRenderContextInfo); virtual; abstract;
    procedure FinalizeRendering(var rci: TRenderContextInfo); dynamic; abstract;
    property NextID: Integer read FNextID write FNextID;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode;
    procedure dep_008890F0(var rci: TRenderContextInfo);  { ApplyBlendingMode }
    procedure dep_008891AC(var rci: TRenderContextInfo);  { UnapplyBlendingMode }
    procedure dep_00889268(obj: TObject);  { RegisterUser }
    procedure dep_00889288(obj: TObject);  { UnRegisterUser }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure NotifyChange(Sender: TObject); override;
    procedure DoProgress(const progressTime: TProgressTimes); override;
    class function ParticlesClass: TClass; virtual;
    function CreateParticle: TObject; virtual;
    function ParticleCount: Integer; virtual;
  end;
  { OSWParticleFX.TOSWDynamicPFXManager (instance size $84; published Acceleration +68, Friction +6C;
    CurrentTime +70 written by DoProgress 0088C3E4) }
  TOSWDynamicPFXManager = class(TOSWParticleFXManager)
  private
    FAcceleration: TPersistent;
    FFriction: Single;
    FCurrentTime: Double;
    FRotationCenter: TAffineVector;
  public
    constructor Create(AOwner: TComponent); override;
  end;
  { OSWColor.TOSWColor (class reference slot 004E6CA4) }
  TC004E6CA4 = class(TPersistent)
  public
    constructor dep_004E99CC(AOwner: TPersistent; const Color: TVector; changeEvent: TNotifyEvent = nil);  { CreateInitialized }
  end;
  TOSWColor = TC004E6CA4;
  { OSWParticleFX.TPFXLifeColor / TPFXLifeColors (class reference slot 008883DC) }
  TPFXLifeColor = class(TCollectionItem)
  private
    FColorInner: TOSWColor;
    FColorOuter: TOSWColor;
    FLifeTime: Single;
    procedure dep_0088C134(const val: Single);  { SetLifeTime }
  public
    property LifeTime: Single read FLifeTime write dep_0088C134;
  end;
  TC008883DC = class(TOwnedCollection)
  public
    constructor dep_0088C1D8(AOwner: TPersistent);  { Create }
    function dep_0088C228: TPFXLifeColor;  { Add }
  end;
  TPFXLifeColors = TC008883DC;
  { OSWParticleFX.TOSWLifeColoredPFXManager (instance size $B4; published LifeColors +88, ColorInner +94,
    ColorOuter +98, ParticleSize +9C) }
  TOSWLifeColoredPFXManager = class(TOSWDynamicPFXManager)
  private
    FLifeColors: TPFXLifeColors;
    FLifeColorsLookup: TList;
    FLifeRotations: Boolean;
    FLifeScaling: Boolean;
    FColorInner: TOSWColor;
    FColorOuter: TOSWColor;
    FParticleSize: Single;
    FA0: Boolean;
    FA4: Single;
    FA8: TAffineVector;
  public
    constructor Create(AOwner: TComponent); override;
  end;
  TSpritesPerTexture = (sptOne, sptFour);
  TSpriteColorMode = (scmFade, scmInner, scmOuter, scmNone);
  { OSWParticleFX.TOSWBaseSpritePFXManager (instance size $104; TexHandle +B8 created in Create 0088CE30,
    Fvx/Fvy/Fvz +BC/+C8/+D4 and FVertices/FVertBuf +E0/+E4 filled by InitializeRendering 0088D1C8;
    published AspectRatio +E8, Rotation +EC, ShareSprites +F0, ShareMaterialLibrary +F4, ShareLibMaterialName +F8,
    ShareLibMaterial +FC, SpritesPerTexture +100, ColorMode +101) }
  TOSWBaseSpritePFXManager = class(TOSWLifeColoredPFXManager)
  private
    FTexHandle: TObject;
    Fvx, Fvy, Fvz: TAffineVector;
    FVertices: TObject;
    FVertBuf: TObject;
    FAspectRatio: Single;
    FRotation: Single;
    FShareSprites: TOSWBaseSpritePFXManager;
    FShareMaterialLibrary: TComponent;
    FShareLibMaterialName: string;
    FShareLibMaterial: TObject;
    FSpritesPerTexture: TSpritesPerTexture;
    FColorMode: TSpriteColorMode;
  end;
  { OSWPerlinPFX.TOSWPerlinPFXManager (instance size $128; published TexMapSize +108, NoiseSeed +10C, NoiseScale +110,
    NoiseAmplitude +114, Smoothness +118, Brightness +11C, Gamma +120, PointLightImage +124) }
  TOSWPerlinPFXManager = class(TOSWBaseSpritePFXManager)
  private
    FTexMapSize: Integer;
    FNoiseSeed: Integer;
    FNoiseScale: Integer;
    FNoiseAmplitude: Integer;
    FSmoothness: Single;
    FBrightness: Single;
    FGamma: Single;
    FPointLightImage: TObject;
  public
    procedure SetTexMapSize(const val: Integer);
  end;
implementation
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
constructor TOSWParticleFXManager.Create(AOwner: TComponent); begin inherited; end;
destructor TOSWParticleFXManager.Destroy; begin inherited; end;
procedure TOSWParticleFXManager.dep_008890AC(const val: TComponent); begin end;
procedure TOSWParticleFXManager.dep_008890D8(const aParticles: TObject); begin end;
procedure TOSWParticleFXManager.dep_008890F0(var rci: TRenderContextInfo); begin end;
procedure TOSWParticleFXManager.dep_008891AC(var rci: TRenderContextInfo); begin end;
procedure TOSWParticleFXManager.dep_00889268(obj: TObject); begin end;
procedure TOSWParticleFXManager.dep_00889288(obj: TObject); begin end;
procedure TOSWParticleFXManager.NotifyChange(Sender: TObject); begin end;
procedure TOSWParticleFXManager.DoProgress(const progressTime: TProgressTimes); begin end;
class function TOSWParticleFXManager.ParticlesClass: TClass; begin Result := nil; end;
function TOSWParticleFXManager.CreateParticle: TObject; begin Result := nil; end;
function TOSWParticleFXManager.ParticleCount: Integer; begin Result := 0; end;
constructor TOSWDynamicPFXManager.Create(AOwner: TComponent); begin inherited; end;
constructor TC004E6CA4.dep_004E99CC(AOwner: TPersistent; const Color: TVector; changeEvent: TNotifyEvent); begin end;
procedure TPFXLifeColor.dep_0088C134(const val: Single); begin end;
constructor TC008883DC.dep_0088C1D8(AOwner: TPersistent); begin end;
function TC008883DC.dep_0088C228: TPFXLifeColor; begin Result := nil; end;

constructor TOSWLifeColoredPFXManager.Create(AOwner: TComponent); begin inherited; end;

procedure TOSWPerlinPFXManager.SetTexMapSize(const val: Integer);
begin
  if val <> FTexMapSize then begin
    FTexMapSize := val;
    if FTexMapSize < 3 then FTexMapSize := 3;
    if FTexMapSize > 9 then FTexMapSize := 9;
    NotifyChange(Self);
  end;
end;
end.
