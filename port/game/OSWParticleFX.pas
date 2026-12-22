unit OSWParticleFX;
{$I oc3.inc}

{ The particle effect framework of the game (native unit OSWParticleFX, 0x888994..0x88D834; the OSW fork of
  GLScene's GLParticleFX): particles and particle lists, the particle managers (base, dynamic, life-coloured,
  sprite), the particle source effect of the scene objects and the depth-sorting particle renderer.

  Layout (32-bit offsets of the game, from the RTTI and the installed code):
    TOSWParticle 0x3C, TOSWParticleList 0x14, TOSWParticleFXManager 0x64, TOSWParticleFXEffect 0x18,
    TOSWParticleFXRenderer 0x8C0, TOSWSourcePFXEffect 0x5C, TOSWDynamicPFXManager 0x84, TPFXLifeColor 0x2C,
    TPFXLifeColors 0x1C, TOSWLifeColoredPFXManager 0xB4, TOSWBaseSpritePFXManager 0x104.

  PORT notes:
  - Virtual slots inherited from units not yet ported are overridden under the Sub_<VA8> name of the base slot
    body (OSWScene TOSWBaseBehaviour 0x4CC5F8.., TOSWBaseSceneObject.BuildList 0x4C9A0C, OSWMisc DoProgress
    0x890850 / NotifyChange 0x890854), as the other ported units do.
  - Routines and methods without an original name are named after the GLScene routine they were forked from;
    the Sub_<VA8> aliases at the end of the interface keep the address names callable.
  - Random is OC3Random's Delphi-compatible generator; every expression that consumes several Random values
    evaluates them into locals in the order of the game code.
  - Particle/list filer formats (TVirtualWriter) and the TWriter/TReader effect formats are written field by
    field exactly as the game does (archive versions 0 / 2 / 6). }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWCadencer, OSWPersistentClasses, OSWCollection, OSWScene,
  OSWTexture, OSWContext, OSWGraphics, OSWVectorLists, OSWSerializer;

const
  cPFXNbRegions = 128;      { number of distance regions }
  cPFXGranularity = 128;    { granularity of particles per region }

type
  TOSWParticleFXManager = class;
  TOSWParticleFXRenderer = class;

  { A particle (0x3C). }
  TOSWParticle = class(TPersistentObject)
  private
    FID: Integer;                                { 08 }
    FTag: Integer;                               { 0C }
    FManager: TOSWParticleFXManager;             { 10 }
    FPosition: TAffineVector;                    { 14 }
    FVelocity: TAffineVector;                    { 20 }
    FRotation: Single;                           { 2C }
    FCreationTime: Double;                       { 30 }
    FEffectScale: Single;                        { 38 }
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure WriteToFiler(Writer: TVirtualWriter); override;
    procedure ReadFromFiler(Reader: TVirtualReader); override;
    property Manager: TOSWParticleFXManager read FManager write FManager;
    property ID: Integer read FID;
    property Position: TAffineVector read FPosition write FPosition;
    property Velocity: TAffineVector read FVelocity write FVelocity;
    property CreationTime: Double read FCreationTime write FCreationTime;
    property Rotation: Single read FRotation write FRotation;
    property EffectScale: Single read FEffectScale write FEffectScale;
    property Tag: Integer read FTag write FTag;
  end;

  TOSWParticleClass = class of TOSWParticle;
  TOSWParticleArray = array[0..MaxInt shr 4] of TOSWParticle;
  POSWParticleArray = ^TOSWParticleArray;

  { The particles of a manager (0x14). }
  TOSWParticleList = class(TPersistentObject)
  private
    FOwner: TOSWParticleFXManager;               { 08 }
    FItemList: TPersistentObjectList;            { 0C }
    FDirectList: POSWParticleArray;              { 10 }
  protected
    procedure AfterItemCreated(Sender: TObject);
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure WriteToFiler(Writer: TVirtualWriter); override;
    procedure ReadFromFiler(Reader: TVirtualReader); override;
    function ItemCount: Integer;
    function AddItem(AItem: TOSWParticle): Integer;
    procedure Pack;
    property Owner: TOSWParticleFXManager read FOwner write FOwner;
    property List: POSWParticleArray read FDirectList;
  end;

  TOSWSourcePFXEffect = class;

  TPFXCreateParticleEvent = procedure(Sender: TObject; AParticle: TOSWParticle) of object;

  { The base particle manager (0x64). }
  TOSWParticleFXManager = class(TOSWCadencedComponent)
  private
    FBlendingMode: TBlendingMode;                { 34 }
    FRenderer: TOSWParticleFXRenderer;           { 38 }
    FParticles: TOSWParticleList;                { 3C }
    FNextID: Integer;                            { 40 }
    FOnCreateParticle: TPFXCreateParticleEvent;  { 48 }
    FAutoFreeWhenEmpty: Boolean;                 { 50 }
    FUsers: TList;                               { 54 the effects that use this manager }
    FManagerName: String;                        { 58 }
    FZTest: Boolean;                             { 5C }
    FDepthTestSaved: Boolean;                    { 5D state saved by the sprite managers' BeginParticles }
    FZSort: Boolean;                             { 5E }
    FNoFog: Boolean;                             { 5F }
    FFogSaved: Boolean;                          { 60 state saved by the sprite managers' BeginParticles }
  protected
    procedure RegisterUser(Obj: TOSWSourcePFXEffect);
    procedure UnRegisterUser(Obj: TOSWSourcePFXEffect);
    procedure SetRenderer(const Val: TOSWParticleFXRenderer);
    procedure SetParticles(const AParticles: TOSWParticleList);
    function TexturingMode: Cardinal; virtual; abstract;                                   { +38 }
    procedure InitializeRendering(var rci: TRenderContextInfo); dynamic; abstract;        { DMT -17 }
    procedure BeginParticles(var rci: TRenderContextInfo); virtual; abstract;             { +3C }
    procedure RenderParticle(var rci: TRenderContextInfo; AParticle: TOSWParticle); virtual; abstract; { +40 }
    procedure EndParticles(var rci: TRenderContextInfo); virtual; abstract;               { +44 }
    procedure FinalizeRendering(var rci: TRenderContextInfo); dynamic; abstract;          { DMT -18 }
    procedure ApplyBlendingMode(var rci: TRenderContextInfo);
    procedure UnapplyBlendingMode(var rci: TRenderContextInfo);
    property NextID: Integer read FNextID write FNextID;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode default bmAdditive;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890854(Sender: TObject); override;                                     { NotifyChange }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;                  { DoProgress }
    class function ParticlesClass: TOSWParticleClass; virtual;                             { +48 }
    function CreateParticle: TOSWParticle; virtual;                                        { +4C }
    function ParticleCount: Integer; virtual;                                              { +50 }
    property Particles: TOSWParticleList read FParticles write SetParticles;
    property AutoFreeWhenEmpty: Boolean read FAutoFreeWhenEmpty write FAutoFreeWhenEmpty;
  published
    property Cadencer;
    property Renderer: TOSWParticleFXRenderer read FRenderer write SetRenderer;
    property OnCreateParticle: TPFXCreateParticleEvent read FOnCreateParticle write FOnCreateParticle;
    property ManagerName: String read FManagerName write FManagerName;
    property ZTest: Boolean read FZTest write FZTest default True;
    property ZSort: Boolean read FZSort write FZSort default True;
    property NoFog: Boolean read FNoFog write FNoFog default False;
  end;

  { The base particle effect of a scene object (0x18). }
  TOSWParticleFXEffect = class(TOSWObjectPostEffect)
  private
    FManager: TOSWParticleFXManager;             { 10 }
    FEffectScale: Single;                        { 14 }
    procedure SetEffectScale(const Value: Single);
  protected
    procedure SetManager(Val: TOSWParticleFXManager);
    procedure ManagerNotification(AManager: TOSWParticleFXManager; Operation: TOperation);
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Loaded; override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
  published
    property Manager: TOSWParticleFXManager read FManager write SetManager;
    property EffectScale: Single read FEffectScale write SetEffectScale;
  end;

  { the depth sort accuracy (native TypeInfo 0x88791C) }
  TPFXSortAccuracy = (saLow, saOneTenth, saOneThird, saOneHalf, saHigh);

  TParticleReference = packed record
    Particle: TOSWParticle;   { PORT: in memory only (not saved) }
    Distance: Integer;        { the distance as the bits of a Single }
  end;
  PParticleReference = ^TParticleReference;
  TParticleReferenceArray = array[0..MaxInt shr 5] of TParticleReference;
  PParticleReferenceArray = ^TParticleReferenceArray;
  TParticleOrderArray = array[0..MaxInt shr 5] of PParticleReference;
  PParticleOrderArray = ^TParticleOrderArray;

  { a depth region of the renderer (packed: the region array starts at +$BD) }
  TPFXRegion = packed record
    Count, Capacity: Integer;
    ParticleRef: PParticleReferenceArray;
    ParticleOrder: PParticleOrderArray;
  end;
  PPFXRegion = ^TPFXRegion;

  { The depth-sorting renderer of the managers registered with it (0x8C0). }
  TOSWParticleFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TList;                         { A0 }
    FLastSortTime: Double;                       { A8 }
    FLastParticleCount: Integer;                 { B0 }
    FZWrite: Boolean;                            { B4 }
    FZTest: Boolean;                             { B5 }
    FZCull: Boolean;                             { B6 }
    FZSortAccuracy: TPFXSortAccuracy;            { B7 }
    FZMaxDistance: Single;                       { B8 }
    FBlendingMode: TBlendingMode;                { BC }
    FRegions: array[0..cPFXNbRegions - 1] of TPFXRegion; { BD }
  protected
    function StoreZMaxDistance: Boolean;
    procedure RegisterManager(AManager: TOSWParticleFXManager);
    procedure UnRegisterManager(AManager: TOSWParticleFXManager);
    procedure UnRegisterAll;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                         { BuildList }
    property LastSortTime: Double read FLastSortTime;
    property LastParticleCount: Integer read FLastParticleCount;
  published
    property ZWrite: Boolean read FZWrite write FZWrite default False;
    property ZTest: Boolean read FZTest write FZTest default True;
    property ZCull: Boolean read FZCull write FZCull default True;
    property ZSortAccuracy: TPFXSortAccuracy read FZSortAccuracy write FZSortAccuracy default saHigh;
    property ZMaxDistance: Single read FZMaxDistance write FZMaxDistance stored StoreZMaxDistance;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode default bmAdditive;
    property Visible;
  end;

  TOSWSourcePFXVelocityMode = (svmAbsolute, svmRelative);
  TOSWSourcePFXPositionMode = (spmAbsoluteOffset, spmRelative);
  TOSWSourcePFXDispersionMode = (sdmFast, sdmIsotropic);
  TOSWSourcePFXProgressMode = (spmBurst, spmRingExp, spmIsoExp);

  { The particle source effect (0x5C). }
  TOSWSourcePFXEffect = class(TOSWParticleFXEffect)
  public { private in the native class; read by XDScriptGameObject }
    FInitialVelocity: TOSWCoordinates;           { 18 }
    FInitialPosition: TOSWCoordinates;           { 1C }
    FPositionDispersionRange: TOSWCoordinates;   { 20 }
    FVelocityDispersion: Single;                 { 24 }
    FPositionDispersion: Single;                 { 28 }
    FParticleInterval: Single;                   { 2C }
    FVelocityMode: TOSWSourcePFXVelocityMode;    { 30 }
    FPositionMode: TOSWSourcePFXPositionMode;    { 31 }
    FDispersionMode: TOSWSourcePFXDispersionMode; { 32 }
    FEnabled: Boolean;                           { 33 }
    FDisabledIfOwnerInvisible: Boolean;          { 34 }
    FTimeRemainder: Double;                      { 38 }
    FRotationDispersion: Single;                 { 40 }
    FLifeTime: Single;                           { 44 the effect frees itself when it runs out }
    FProgressMode: TOSWSourcePFXProgressMode;    { 48 }
    FMinExpInitSpeed: Single;                    { 4C }
    FMaxExpInitSpeed: Single;                    { 50 }
    FExpNumbParticles: Integer;                  { 54 }
    FSleepTime: Single;                          { 58 }
    procedure SetInitialVelocity(const Val: TOSWCoordinates);
    procedure SetInitialPosition(const Val: TOSWCoordinates);
    procedure SetPositionDispersionRange(const Val: TOSWCoordinates);
    procedure SetParticleInterval(const Val: Single);
  protected
    function ParticleAbsoluteInitialPos: TAffineVector;
  public { t7: used by XParticleFX }
    procedure AssignFields(Source: TOSWSourcePFXEffect);
  protected
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;                  { DoProgress }
    procedure Sub_004CC784(const Name: AnsiString; Value: Boolean); override;               { set Boolean }
    procedure Sub_004CC790(const Name: AnsiString; Value: Integer); override;               { set Integer }
    procedure Sub_004CC788(const Name: AnsiString; Value: Single); override;                { set Single }
    procedure Sub_004CC794(const Name: AnsiString; const Value: AnsiString); override;      { set String }
    procedure Sub_004CC7BC(const Name: AnsiString; X, Y, Z, W: Single); override;           { set vector 4 }
    procedure Sub_004CC7C4(const Name: AnsiString; X, Y, Z: Single); override;              { set vector 3 }
    function Sub_004CC728(const Name: AnsiString): Boolean; override;                      { get Boolean }
    function Sub_004CC738(const Name: AnsiString): Integer; override;                      { get Integer }
    function Sub_004CC72C(const Name: AnsiString): Single; override;                       { get Single }
    function Sub_004CC73C(const Name: AnsiString): AnsiString; override;                   { get String }
    procedure Sub_004CC748(const Name: AnsiString; var X, Y, Z, W: Single); override;      { get vector 4 }
    procedure Sub_004CC768(const Name: AnsiString; var X, Y, Z: Single); override;         { get vector 3 }
    function Sub_004CC5FC(Struct: TOSWParserStruct): Boolean; override;                    { load from a node }
    function Sub_004CC670(Struct: TOSWParserStruct): Boolean; override;                    { save to a node }
    { Instantaneously creates nb particles }
    procedure Burst(Time: Double; Nb: Integer);
    procedure RingExplosion(Time: Double; MinInitialSpeed, MaxInitialSpeed: Single; NbParticles: Integer);
    procedure RingExplosionEx(const RingVectorX, RingVectorY: TAffineVector; Time: Double;
      MinInitialSpeed, MaxInitialSpeed: Single; NbParticles: Integer);
    procedure IsotropicExplosion(Time: Double; MinInitialSpeed, MaxInitialSpeed: Single; NbParticles: Integer);
    property TimeRemainder: Double read FTimeRemainder write FTimeRemainder;
  published
    property InitialVelocity: TOSWCoordinates read FInitialVelocity write SetInitialVelocity;
    property VelocityDispersion: Single read FVelocityDispersion write FVelocityDispersion;
    property InitialPosition: TOSWCoordinates read FInitialPosition write SetInitialPosition;
    property PositionDispersion: Single read FPositionDispersion write FPositionDispersion;
    property PositionDispersionRange: TOSWCoordinates read FPositionDispersionRange write SetPositionDispersionRange;
    property ParticleInterval: Single read FParticleInterval write SetParticleInterval;
    property VelocityMode: TOSWSourcePFXVelocityMode read FVelocityMode write FVelocityMode default svmAbsolute;
    property PositionMode: TOSWSourcePFXPositionMode read FPositionMode write FPositionMode default spmRelative;
    property DispersionMode: TOSWSourcePFXDispersionMode read FDispersionMode write FDispersionMode default sdmFast;
    property RotationDispersion: Single read FRotationDispersion write FRotationDispersion;
    property Enabled: Boolean read FEnabled write FEnabled;
    property DisabledIfOwnerInvisible: Boolean read FDisabledIfOwnerInvisible write FDisabledIfOwnerInvisible;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property ProgressMode: TOSWSourcePFXProgressMode read FProgressMode write FProgressMode default spmBurst;
    property MinExpInitSpeed: Single read FMinExpInitSpeed write FMinExpInitSpeed;
    property MaxExpInitSpeed: Single read FMaxExpInitSpeed write FMaxExpInitSpeed;
    property ExpNumbParticles: Integer read FExpNumbParticles write FExpNumbParticles default 1;
    property SleepTime: Single read FSleepTime write FSleepTime;
  end;

  { A manager whose particles move with velocity, acceleration and friction (0x84). }
  TOSWDynamicPFXManager = class(TOSWParticleFXManager)
  private
    FAcceleration: TOSWCoordinates;              { 68 }
    FFriction: Single;                           { 6C }
    FCurrentTime: Double;                        { 70 }
    procedure SetAcceleration(const Val: TOSWCoordinates);
  protected
    function MaxParticleAge: Single; dynamic; abstract;                                   { DMT -19 }
    property CurrentTime: Double read FCurrentTime;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;                  { DoProgress }
  published
    property Acceleration: TOSWCoordinates read FAcceleration write SetAcceleration;
    property Friction: Single read FFriction write FFriction;
  end;

  { A colour/size/rotation key of the life of the particles (0x2C). }
  TPFXLifeColor = class(TCollectionItem)
  private
    FColorInner: TOSWColor;                      { 0C }
    FColorOuter: TOSWColor;                      { 10 }
    FLifeTime: Single;                           { 14 }
    FInvLifeTime: Single;                        { 18 }
    FInvIntervalRatio: Single;                   { 1C }
    FSizeScale: Single;                          { 20 }
    FDoScale: Boolean;                           { 24 }
    FDoRotate: Boolean;                          { 25 }
    FRotateAngle: Single;                        { 28 }
    procedure SetColorInner(const Val: TOSWColor);
    procedure SetColorOuter(const Val: TOSWColor);
    procedure SetLifeTime(const Val: Single);
    procedure SetSizeScale(const Val: Single);
    procedure SetRotateAngle(const Val: Single);
  protected
    function GetDisplayName: String; override;
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property InvLifeTime: Single read FInvLifeTime;
    property InvIntervalRatio: Single read FInvIntervalRatio;
  published
    property ColorInner: TOSWColor read FColorInner write SetColorInner;
    property ColorOuter: TOSWColor read FColorOuter write SetColorOuter;
    property LifeTime: Single read FLifeTime write SetLifeTime;
    property SizeScale: Single read FSizeScale write SetSizeScale;
    property RotateAngle: Single read FRotateAngle write SetRotateAngle;
  end;

  { The life keys of a life-coloured manager (0x1C). }
  TPFXLifeColors = class(TOwnedCollection)
  protected
    function GetItems(Index: Integer): TPFXLifeColor;
  public
    constructor Create(AOwner: TPersistent);
    function Add: TPFXLifeColor;
    property Items[Index: Integer]: TPFXLifeColor read GetItems; default;
    function MaxLifeTime: Double;
    function RotationsDefined: Boolean;
    function ScalingDefined: Boolean;
    procedure PrepareIntervalRatios;
  end;

  { A dynamic manager whose particles change colour, size and rotation over their life (0xB4). }
  TOSWLifeColoredPFXManager = class(TOSWDynamicPFXManager)
  private
    FLifeColors: TPFXLifeColors;                 { 88 }
    FLifeColorsLookup: TList;                    { 8C }
    FLifeRotations: Boolean;                     { 90 }
    FLifeScaling: Boolean;                       { 91 }
    FColorInner: TOSWColor;                      { 94 }
    FColorOuter: TOSWColor;                      { 98 }
    FParticleSize: Single;                       { 9C }
    FUseLightColor: Boolean;                     { A0 tint the colours toward the first light of the scene }
    FLightColorRatio: Single;                    { A4 the tint ratio (0.25) }
    FLightColor: TAffineVector;                  { A8 the diffuse colour of that light (InitializeRendering) }
  protected
    procedure SetColorInner(const Val: TOSWColor);
    procedure SetColorOuter(const Val: TOSWColor);
    procedure SetLifeColors(const Val: TPFXLifeColors);
    procedure InitializeRendering(var rci: TRenderContextInfo); override;
    procedure FinalizeRendering(var rci: TRenderContextInfo); override;
    function MaxParticleAge: Single; override;
    procedure ComputeColors(var LifeTime: Single; var Inner, Outer: TVector);
    procedure ComputeInnerColor(var LifeTime: Single; var Inner: TVector);
    procedure ComputeOuterColor(var LifeTime: Single; var Outer: TVector);
    function ComputeSizeScale(var LifeTime: Single; var SizeScale: Single): Boolean;
    function ComputeRotateAngle(var LifeTime, RotateAngle: Single): Boolean;
    procedure RotateVertexBuf(Buf: TAffineVectorList; LifeTime: Single; const Axis: TAffineVector;
      OffsetAngle: Single);
    property ColorInner: TOSWColor read FColorInner write SetColorInner;
    property ColorOuter: TOSWColor read FColorOuter write SetColorOuter;
    property LifeColors: TPFXLifeColors read FLifeColors write SetLifeColors;
    property ParticleSize: Single read FParticleSize write FParticleSize;
    property UseLightColor: Boolean read FUseLightColor write FUseLightColor;
    property LightColorRatio: Single read FLightColorRatio write FLightColorRatio;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property BlendingMode default bmAdditive;
  end;

  TSpritesPerTexture = (sptOne, sptFour);
  TSpriteColorMode = (scmFade, scmInner, scmOuter, scmNone);

  { The base of the managers that draw their particles as sprites (0x104). }
  TOSWBaseSpritePFXManager = class(TOSWLifeColoredPFXManager)
  private
    FTexHandle: TOSWTextureHandle;               { B8 }
    Fvx, Fvy, Fvz: TAffineVector;                { BC, C8, D4 the billboard vectors }
    FVertices: TAffineVectorList;                { E0 }
    FVertBuf: TAffineVectorList;                 { E4 }
    FAspectRatio: Single;                        { E8 }
    FRotation: Single;                           { EC }
    FShareSprites: TOSWBaseSpritePFXManager;     { F0 }
    FShareMaterialLibrary: TOSWMaterialLibrary;  { F4 }
    FShareLibMaterialName: String;               { F8 }
    FShareLibMaterial: TOSWLibMaterial;          { FC }
    FSpritesPerTexture: TSpritesPerTexture;      { 100 }
    FColorMode: TSpriteColorMode;                { 101 }
  public { s9d: called by XDScriptBehaviour }
    procedure SetAspectRatio(const Val: Single);
    function StoreAspectRatio: Boolean;
    procedure SetRotation(const Val: Single);
    procedure SetShareMaterialLibrary(const Val: TOSWMaterialLibrary);
    procedure SetShareLibMaterialName(const Val: String);
    procedure SetShareLibMaterial(const Val: TOSWLibMaterial);
  protected
    procedure PrepareImage(Bmp32: TOSWBitmap32; var TexFormat: Integer); virtual; abstract; { +54 }
    procedure SetSpritesPerTexture(const Val: TSpritesPerTexture); virtual;               { +58 }
    procedure SetColorMode(const Val: TSpriteColorMode);
    procedure BindTexture(var rci: TRenderContextInfo);
    property SpritesPerTexture: TSpritesPerTexture read FSpritesPerTexture write SetSpritesPerTexture;
    property ColorMode: TSpriteColorMode read FColorMode write SetColorMode;
    function TexturingMode: Cardinal; override;
    procedure InitializeRendering(var rci: TRenderContextInfo); override;
    procedure BeginParticles(var rci: TRenderContextInfo); override;
    procedure RenderParticle(var rci: TRenderContextInfo; AParticle: TOSWParticle); override;
    procedure EndParticles(var rci: TRenderContextInfo); override;
    procedure FinalizeRendering(var rci: TRenderContextInfo); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AspectRatio: Single read FAspectRatio write SetAspectRatio stored StoreAspectRatio;
    property Rotation: Single read FRotation write SetRotation;
    property ShareSprites: TOSWBaseSpritePFXManager read FShareSprites write FShareSprites;
    property ShareMaterialLibrary: TOSWMaterialLibrary read FShareMaterialLibrary write SetShareMaterialLibrary;
    property ShareLibMaterialName: String read FShareLibMaterialName write SetShareLibMaterialName;
    property ShareLibMaterial: TOSWLibMaterial read FShareLibMaterial write SetShareLibMaterial;
  end;

{ Returns or creates the TOSWSourcePFXEffect of the effects of Obj (of the given name when Name is not ''). }
function GetOrCreateSourcePFX(Obj: TOSWBaseSceneObject; const Name: String = ''): TOSWSourcePFXEffect;
{ Returns the TOSWSourcePFXEffect of the effects of Obj (of the given name when Name is not ''), or nil. }
function GetSourcePFX(Obj: TOSWBaseSceneObject; const Name: String = ''): TOSWSourcePFXEffect;

{ the enumeration names the unit writes to and reads from the serializer nodes }
function SourcePFXVelocityModeFromString(const S: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode;
function SourcePFXVelocityModeToString(V: TOSWSourcePFXVelocityMode): AnsiString;
function SourcePFXDispersionModeFromString(const S: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode;
function SourcePFXDispersionModeToString(V: TOSWSourcePFXDispersionMode): AnsiString;
function SourcePFXProgressModeFromString(const S: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode;
function SourcePFXProgressModeToString(V: TOSWSourcePFXProgressMode): AnsiString;
function SourcePFXPositionModeFromString(const S: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode;
function SourcePFXPositionModeToString(V: TOSWSourcePFXPositionMode): AnsiString;

{ randomizes V inside the dispersion range (GLScene RndVector) }
procedure RndVector(const Dispersion: TOSWSourcePFXDispersionMode; var V: TAffineVector; var F: Single;
  DispersionRange: TOSWCoordinates);

const
  { the names of the enumerations (0x8FAF7C..0x8FAFB0) }
  G008FAF7C: array[TSpriteColorMode] of AnsiString = ('scmFade', 'scmInner', 'scmOuter', 'scmNone');
  G008FAF8C: array[TSpritesPerTexture] of AnsiString = ('sptOne', 'sptFour');
  G008FAF94: array[TOSWSourcePFXVelocityMode] of AnsiString = ('svmAbsolute', 'svmRelative');
  G008FAF9C: array[TOSWSourcePFXDispersionMode] of AnsiString = ('sdmFast', 'sdmIsotropic');
  G008FAFA4: array[TOSWSourcePFXProgressMode] of AnsiString = ('spmBurst', 'spmRingExp', 'spmIsoExp');
  G008FAFB0: array[TOSWSourcePFXPositionMode] of AnsiString = ('spmAbsoluteOffset', 'spmRelative');

{ address-name aliases of the routines above }
function Sub_00888994(Obj: TOSWBaseSceneObject; const Name: String = ''): TOSWSourcePFXEffect;
function Sub_00888A38(Obj: TOSWBaseSceneObject; const Name: String = ''): TOSWSourcePFXEffect;
function Sub_00888A9C(const S: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode;
function Sub_00888AD0(V: TOSWSourcePFXVelocityMode): AnsiString;
function Sub_00888AEC(const S: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode;
function Sub_00888B20(V: TOSWSourcePFXDispersionMode): AnsiString;
function Sub_00888B3C(const S: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode;
function Sub_00888B70(V: TOSWSourcePFXProgressMode): AnsiString;
function Sub_00888B8C(const S: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode;
function Sub_00888BC0(V: TOSWSourcePFXPositionMode): AnsiString;
procedure Sub_00888BDC(const Dispersion: TOSWSourcePFXDispersionMode; var V: TAffineVector; var F: Single;
  DispersionRange: TOSWCoordinates);

implementation

uses D7Compare, OC3Random, OSWOpenGL, OSWState, OSWGeometry, OSWCrossPlatform, XParticleFX, D7FloatStr;

const
  { the OSWGeometry vector constants the game reads through pointers }
  cNullHmgVector: TVector = (0, 0, 0, 0);       { 0x8F4B04 }
  cXYZHmgVector: TVector = (1, 1, 1, 0);        { 0x8F4AE4 }
  cNullVector: TAffineVector = (0, 0, 0);       { 0x8F4A98 }
  cXVector: TAffineVector = (1, 0, 0);          { 0x8F4A68 }
  cYVector: TAffineVector = (0, 1, 0);          { 0x8F4A74 }
  cColorYellow: TVector = (1, 1, 0, 1);         { 0x8F597C }
  cPIdiv2: Single = Pi / 2;                     { 0x8F4BEC }
  cPIdiv4: Single = Pi / 4;                     { 0x8F4BF0 }

  { the OSWState states the unit uses (ordinals of TGLState) }
  cStBlend = TGLState(2);
  cStCullFace = TGLState(4);
  cStDepthTest = TGLState(5);
  cStFog = TGLState(7);
  cStLighting = TGLState(8);
  cStTexture2D = TGLState(20);

  { TOSWCoordinates styles passed by the game (ordinals) }
  cCoordsVector = TOSWCoordinatesStyle(1);
  cCoordsPoint = TOSWCoordinatesStyle(0);

type
  TTexPoint = record S, T: Single; end;
  TTexCoordsSet = array[0..3] of TTexPoint;
  PTexCoordsSet = ^TTexCoordsSet;

const
  { 0x8FAFB8, 0x8FAFD8 }
  cBaseTexCoordsSet: TTexCoordsSet = ((S: 1; T: 1), (S: 0; T: 1), (S: 0; T: 0), (S: 1; T: 0));
  cTexCoordsSets: array[0..3] of TTexCoordsSet = (
    ((S: 1.0; T: 1.0), (S: 0.5; T: 1.0), (S: 0.5; T: 0.5), (S: 1.0; T: 0.5)),
    ((S: 0.5; T: 1.0), (S: 0.0; T: 1.0), (S: 0.0; T: 0.5), (S: 0.5; T: 0.5)),
    ((S: 1.0; T: 0.5), (S: 0.5; T: 0.5), (S: 0.5; T: 0.0), (S: 1.0; T: 0.0)),
    ((S: 0.5; T: 0.5), (S: 0.0; T: 0.5), (S: 0.0; T: 0.0), (S: 0.5; T: 0.0)));

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x888994 }
function GetOrCreateSourcePFX(Obj: TOSWBaseSceneObject; const Name: String): TOSWSourcePFXEffect;
var
  I: Integer;
  Effects: TOSWObjectEffects;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWSourcePFXEffect);
    if I >= 0 then
      Result := TOSWSourcePFXEffect(Effects.Items[I])
    else
      Result := TOSWSourcePFXEffect.Create(Obj.Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWSourcePFXEffect);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWSourcePFXEffect
    else
    begin
      Result := TOSWSourcePFXEffect.Create(Obj.Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x888A38 }
function GetSourcePFX(Obj: TOSWBaseSceneObject; const Name: String): TOSWSourcePFXEffect;
var
  I: Integer;
  Effects: TOSWObjectEffects;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWSourcePFXEffect);
    if I >= 0 then
      Result := TOSWSourcePFXEffect(Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWSourcePFXEffect);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWSourcePFXEffect
    else
      Result := nil;
  end;
end;

{ 0x888A9C }
function SourcePFXVelocityModeFromString(const S: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode;
var
  I: TOSWSourcePFXVelocityMode;
begin
  Result := Default;
  for I := Low(TOSWSourcePFXVelocityMode) to High(TOSWSourcePFXVelocityMode) do
    if SameText(S, G008FAF94[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x888AD0 }
function SourcePFXVelocityModeToString(V: TOSWSourcePFXVelocityMode): AnsiString;
begin
  Result := G008FAF94[V];
end;

{ 0x888AEC }
function SourcePFXDispersionModeFromString(const S: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode;
var
  I: TOSWSourcePFXDispersionMode;
begin
  Result := Default;
  for I := Low(TOSWSourcePFXDispersionMode) to High(TOSWSourcePFXDispersionMode) do
    if SameText(S, G008FAF9C[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x888B20 }
function SourcePFXDispersionModeToString(V: TOSWSourcePFXDispersionMode): AnsiString;
begin
  Result := G008FAF9C[V];
end;

{ 0x888B3C }
function SourcePFXProgressModeFromString(const S: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode;
var
  I: TOSWSourcePFXProgressMode;
begin
  Result := Default;
  for I := Low(TOSWSourcePFXProgressMode) to High(TOSWSourcePFXProgressMode) do
    if SameText(S, G008FAFA4[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x888B70 }
function SourcePFXProgressModeToString(V: TOSWSourcePFXProgressMode): AnsiString;
begin
  Result := G008FAFA4[V];
end;

{ 0x888B8C }
function SourcePFXPositionModeFromString(const S: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode;
var
  I: TOSWSourcePFXPositionMode;
begin
  Result := Default;
  for I := Low(TOSWSourcePFXPositionMode) to High(TOSWSourcePFXPositionMode) do
    if SameText(S, G008FAFB0[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x888BC0 }
function SourcePFXPositionModeToString(V: TOSWSourcePFXPositionMode): AnsiString;
begin
  Result := G008FAFB0[V];
end;

{ 0x888BDC }
procedure RndVector(const Dispersion: TOSWSourcePFXDispersionMode; var V: TAffineVector; var F: Single;
  DispersionRange: TOSWCoordinates);
var
  F2, FSq: Single;
  P: TVector;
begin
  F2 := 2 * F;
  if Assigned(DispersionRange) then
    P := Sub_004A36CC(DispersionRange.DirectVector, F2)
  else
    P := Sub_004A36CC(cXYZHmgVector, F2);
  case Dispersion of
    sdmFast:
      begin
        V[0] := (Random - 0.5) * P[0];
        V[1] := (Random - 0.5) * P[1];
        V[2] := (Random - 0.5) * P[2];
      end;
  else
    FSq := Sqr(0.5);
    repeat
      V[0] := (Random - 0.5);
      V[1] := (Random - 0.5);
      V[2] := (Random - 0.5);
    until Sub_004A3264(V) <= FSq;
    V[0] := V[0] * P[0];
    V[1] := V[1] * P[1];
    V[2] := V[2] * P[2];
  end;
end;

function Sub_00888994(Obj: TOSWBaseSceneObject; const Name: String): TOSWSourcePFXEffect;
begin Result := GetOrCreateSourcePFX(Obj, Name); end;
function Sub_00888A38(Obj: TOSWBaseSceneObject; const Name: String): TOSWSourcePFXEffect;
begin Result := GetSourcePFX(Obj, Name); end;
function Sub_00888A9C(const S: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode;
begin Result := SourcePFXVelocityModeFromString(S, Default); end;
function Sub_00888AD0(V: TOSWSourcePFXVelocityMode): AnsiString;
begin Result := SourcePFXVelocityModeToString(V); end;
function Sub_00888AEC(const S: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode;
begin Result := SourcePFXDispersionModeFromString(S, Default); end;
function Sub_00888B20(V: TOSWSourcePFXDispersionMode): AnsiString;
begin Result := SourcePFXDispersionModeToString(V); end;
function Sub_00888B3C(const S: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode;
begin Result := SourcePFXProgressModeFromString(S, Default); end;
function Sub_00888B70(V: TOSWSourcePFXProgressMode): AnsiString;
begin Result := SourcePFXProgressModeToString(V); end;
function Sub_00888B8C(const S: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode;
begin Result := SourcePFXPositionModeFromString(S, Default); end;
function Sub_00888BC0(V: TOSWSourcePFXPositionMode): AnsiString;
begin Result := SourcePFXPositionModeToString(V); end;
procedure Sub_00888BDC(const Dispersion: TOSWSourcePFXDispersionMode; var V: TAffineVector; var F: Single;
  DispersionRange: TOSWCoordinates);
begin RndVector(Dispersion, V, F, DispersionRange); end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWParticle                                                                                              }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x888CD8 }
constructor TOSWParticle.Create;
begin
  FEffectScale := 1;
  inherited Create;
end;

{ 0x888D14 }
destructor TOSWParticle.Destroy;
begin
  inherited Destroy;
end;

{ 0x888D3C }
procedure TOSWParticle.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  with Writer do
  begin
    WriteInteger(0); { archive version 0 }
    WriteInteger(FID);
    Write(FPosition, SizeOf(FPosition));
    Write(FVelocity, SizeOf(FVelocity));
    WriteFloat(FCreationTime);
  end;
end;

{ 0x888D94 }
procedure TOSWParticle.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
    with Reader do
    begin
      FID := ReadInteger;
      Read(FPosition, SizeOf(FPosition));
      Read(FVelocity, SizeOf(FVelocity));
      FCreationTime := ReadFloat;
    end
  else
    RaiseFilerException(ArchiveVersion);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWParticleList                                                                                          }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x888DF4 }
constructor TOSWParticleList.Create;
begin
  inherited Create;
  FItemList := TPersistentObjectList.Create;
  FItemList.GrowthDelta := 64;
  FDirectList := nil;
end;

{ 0x888E48 }
destructor TOSWParticleList.Destroy;
begin
  FItemList.CleanFree;
  inherited Destroy;
end;

{ 0x888E78 }
procedure TOSWParticleList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0); { archive version 0 }
  FItemList.WriteToFiler(Writer);
end;

{ 0x888EA0 }
procedure TOSWParticleList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    FItemList.ReadFromFilerWithEvent(Reader, AfterItemCreated);
    FDirectList := POSWParticleArray(FItemList.List);
  end
  else
    RaiseFilerException(ArchiveVersion);
end;

{ 0x888EE4 }
procedure TOSWParticleList.AfterItemCreated(Sender: TObject);
begin
  (Sender as TOSWParticle).Manager := Owner;
end;

{ 0x888F00 }
function TOSWParticleList.ItemCount: Integer;
begin
  Result := FItemList.Count;
end;

{ 0x888F08 }
function TOSWParticleList.AddItem(AItem: TOSWParticle): Integer;
begin
  AItem.Manager := Owner;
  Result := FItemList.Add(AItem);
  FDirectList := POSWParticleArray(FItemList.List);
end;

{ 0x888F24 }
procedure TOSWParticleList.Pack;
begin
  FItemList.Pack;
  FDirectList := POSWParticleArray(FItemList.List);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWParticleFXManager                                                                                     }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x888F3C }
constructor TOSWParticleFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FUsers := TList.Create;
  FParticles := TOSWParticleList.Create;
  FParticles.Owner := Self;
  FBlendingMode := bmAdditive;
  FManagerName := '';
  Sub_0089072C(Self); { OSWMisc: register the manager }
end;

{ 0x888FB0 }
destructor TOSWParticleFXManager.Destroy;
var
  I: Integer;
begin
  inherited Destroy;
  for I := FUsers.Count - 1 downto 0 do
    TOSWParticleFXEffect(FUsers[I]).ManagerNotification(Self, opRemove);
  Sub_00890768(Self); { OSWMisc: deregister the manager }
  Renderer := nil;
  FParticles.Free;
  FUsers.Free;
end;

{ 0x88901C }
procedure TOSWParticleFXManager.Sub_00890854(Sender: TObject);
begin
  if Assigned(FRenderer) then
    Renderer.Sub_004CB85C; { StructureChanged }
end;

{ 0x889030 }
procedure TOSWParticleFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  inherited Sub_00890850(ProgressTime);
  if FAutoFreeWhenEmpty and (FParticles.ItemCount = 0) then
    Free;
end;

{ 0x889058 }
class function TOSWParticleFXManager.ParticlesClass: TOSWParticleClass;
begin
  Result := TOSWParticle;
end;

{ 0x889060 }
function TOSWParticleFXManager.CreateParticle: TOSWParticle;
begin
  Result := ParticlesClass.Create;
  Result.FID := FNextID;
  if Assigned(Cadencer) then
    Result.FCreationTime := Cadencer.CurrentTime;
  Inc(FNextID);
  FParticles.AddItem(Result);
  if Assigned(FOnCreateParticle) then
    FOnCreateParticle(Self, Result);
end;

{ 0x8890AC }
procedure TOSWParticleFXManager.SetRenderer(const Val: TOSWParticleFXRenderer);
begin
  if FRenderer <> Val then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Val;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;

{ 0x8890D8 }
procedure TOSWParticleFXManager.SetParticles(const AParticles: TOSWParticleList);
begin
  FParticles.Assign(AParticles);
end;

{ 0x8890E4 }
function TOSWParticleFXManager.ParticleCount: Integer;
begin
  Result := FParticles.FItemList.Count;
end;

{ 0x8890F0 }
procedure TOSWParticleFXManager.ApplyBlendingMode(var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  if Renderer.BlendingMode <> BlendingMode then
  begin
    { case disjunction to minimize the OpenGL state changes }
    if Renderer.BlendingMode in [bmTransparency, bmAdditive] then
    begin
      case BlendingMode of
        bmAdditive: States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(1));
        bmTransparency: States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
        bmModulate: States.Sub_0088FB78(TBlendFunction(4), TBlendFunction(0));
      else
        States.Sub_0088EFE8(cStBlend);
      end;
    end
    else
    begin
      case BlendingMode of
        bmAdditive:
          begin
            States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(1));
            States.Sub_0088EF90(cStBlend);
          end;
        bmTransparency:
          begin
            States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
            States.Sub_0088EF90(cStBlend);
          end;
        bmModulate:
          begin
            States.Sub_0088FB78(TBlendFunction(4), TBlendFunction(0));
            States.Sub_0088EF90(cStBlend);
          end;
      end;
    end;
  end;
end;

{ 0x8891AC }
procedure TOSWParticleFXManager.UnapplyBlendingMode(var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  if Renderer.BlendingMode <> BlendingMode then
  begin
    if BlendingMode in [bmTransparency, bmAdditive] then
    begin
      case Renderer.BlendingMode of
        bmAdditive: States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(1));
        bmTransparency: States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
        bmModulate: States.Sub_0088FB78(TBlendFunction(4), TBlendFunction(0));
      else
        States.Sub_0088EFE8(cStBlend);
      end;
    end
    else
    begin
      case Renderer.BlendingMode of
        bmAdditive:
          begin
            States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(1));
            States.Sub_0088EF90(cStBlend);
          end;
        bmTransparency:
          begin
            States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
            States.Sub_0088EF90(cStBlend);
          end;
        bmModulate:
          begin
            States.Sub_0088FB78(TBlendFunction(4), TBlendFunction(0));
            States.Sub_0088EF90(cStBlend);
          end;
      end;
    end;
  end;
end;

{ 0x889268 }
procedure TOSWParticleFXManager.RegisterUser(Obj: TOSWSourcePFXEffect);
begin
  if FUsers.IndexOf(Obj) = -1 then
    FUsers.Add(Obj);
end;

{ 0x889288 }
procedure TOSWParticleFXManager.UnRegisterUser(Obj: TOSWSourcePFXEffect);
begin
  FUsers.Remove(Obj);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWParticleFXEffect                                                                                      }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x889294 }
constructor TOSWParticleFXEffect.Create(AOwner: TOSWCollection);
begin
  FEffectScale := 1;
  inherited Create(AOwner);
end;

{ 0x8892D0 }
destructor TOSWParticleFXEffect.Destroy;
begin
  Manager := nil;
  inherited Destroy;
end;

{ 0x889300 }
procedure TOSWParticleFXEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(2); { archive version 2 }
  Writer.WriteFloat(FEffectScale);
end;

{ 0x889330 }
procedure TOSWParticleFXEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger; { archive version }
  FEffectScale := Reader.ReadFloat;
end;

{ 0x889354 }
procedure TOSWParticleFXEffect.Loaded;
begin
  inherited Loaded;
end;

{ 0x88935C }
procedure TOSWParticleFXEffect.SetManager(Val: TOSWParticleFXManager);
begin
  if Assigned(FManager) then
    FManager.UnRegisterUser(TOSWSourcePFXEffect(Self));
  FManager := Val;
  if Assigned(FManager) then
    FManager.RegisterUser(TOSWSourcePFXEffect(Self));
end;

{ 0x889384 }
procedure TOSWParticleFXEffect.SetEffectScale(const Value: Single);
begin
  FEffectScale := Value;
end;

{ 0x889394 }
procedure TOSWParticleFXEffect.ManagerNotification(AManager: TOSWParticleFXManager; Operation: TOperation);
begin
  if (Operation = opRemove) and (AManager = Manager) then
    Manager := nil;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWParticleFXRenderer                                                                                    }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8893A8 }
constructor TOSWParticleFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FZTest := True;
  FZCull := True;
  FZSortAccuracy := saHigh;
  FManagerList := TList.Create;
  FBlendingMode := bmAdditive;
end;

{ 0x88941C }
destructor TOSWParticleFXRenderer.Destroy;
var
  I: Integer;
begin
  for I := 0 to cPFXNbRegions - 1 do
  begin
    FreeMem(FRegions[I].ParticleRef);
    FreeMem(FRegions[I].ParticleOrder);
  end;
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x889480 }
procedure TOSWParticleFXRenderer.RegisterManager(AManager: TOSWParticleFXManager);
begin
  FManagerList.Add(AManager);
end;

{ 0x88948C }
procedure TOSWParticleFXRenderer.UnRegisterManager(AManager: TOSWParticleFXManager);
begin
  FManagerList.Remove(AManager);
end;

{ 0x889498 }
procedure TOSWParticleFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWParticleFXManager(FManagerList[FManagerList.Count - 1]).Renderer := nil;
end;

{ 0x8894C4: QuickSortRegion, nested in BuildList (it receives the frame of BuildList, unused) }
procedure QuickSortRegion(StartIndex, EndIndex: Integer; Region: PPFXRegion);
var
  I, J: Integer;
  P: Integer;
  POPtr: PParticleOrderArray;
  Buf: PParticleReference;
begin
  if EndIndex - StartIndex > 1 then
  begin
    POPtr := Region^.ParticleOrder;
    repeat
      I := StartIndex;
      J := EndIndex;
      P := POPtr^[(I + J) shr 1]^.Distance;
      repeat
        while POPtr^[I]^.Distance < P do Inc(I);
        while POPtr^[J]^.Distance > P do Dec(J);
        if I <= J then
        begin
          Buf := POPtr^[I];
          POPtr^[I] := POPtr^[J];
          POPtr^[J] := Buf;
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if StartIndex < J then
        QuickSortRegion(StartIndex, J, Region);
      StartIndex := I;
    until I >= EndIndex;
  end
  else if EndIndex - StartIndex > 0 then
  begin
    POPtr := Region^.ParticleOrder;
    if POPtr^[EndIndex]^.Distance < POPtr^[StartIndex]^.Distance then
    begin
      Buf := POPtr^[StartIndex];
      POPtr^[StartIndex] := POPtr^[EndIndex];
      POPtr^[EndIndex] := Buf;
    end;
  end;
end;

{ 0x8895B8 }
procedure TOSWParticleFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Dist, DistDelta, InvRegionSize: Single;
  DistInt: Integer;
  MinDist, MaxDist: Single;
  I, J, K: Integer;
  Manager: TOSWParticleFXManager;
  ParticleList: POSWParticleArray;
  CurParticleOrder: PParticleOrderArray;
  Timer: Int64;
  CurrentTexturingMode: Cardinal;
  CameraPos, CameraVector: TAffineVector;
  CurParticle: TOSWParticle;
  CurRegion: PPFXRegion;
  RegionSortLimit: Integer;
  States: TOSWStateCache;
  OldCullFace, OldTexture2D, OldLighting, OldBlend, OldDepthTest: Boolean;
  OldBlendSrc, OldBlendDst: TBlendFunction;
  OldDepthFunc: TComparisonFunction;
  OldDepthMask: Boolean;
  NbParticles: Integer;

  procedure ComputeRegion;  { 0x88958C }
  begin
    DistInt := Sub_004A698C((Dist - DistDelta) * InvRegionSize);
  end;

begin
  if rci.ignoreMaterials then Exit;
  Timer := Sub_0089164C;
  { precompute the region boundaries }
  MinDist := Scene.CurrentGLCamera.NearPlane + 1;
  if NotTrue(ZMaxDistance > 0) then
  begin
    MaxDist := rci.rcci.farClippingDistance + 1;
    InvRegionSize := (cPFXNbRegions - 2) / (rci.rcci.farClippingDistance - Scene.CurrentGLCamera.NearPlane);
  end
  else
  begin
    MaxDist := Scene.CurrentGLCamera.NearPlane + ZMaxDistance + 1;
    InvRegionSize := (cPFXNbRegions - 2) / ZMaxDistance;
  end;
  DistDelta := 0.49999 / InvRegionSize + (Scene.CurrentGLCamera.NearPlane + 1);
  Sub_004A21A0(CameraPos, rci.cameraPosition);
  Sub_004A21A0(CameraVector, rci.cameraDirection);
  try
    { collect the particles (only those in the depth range) }
    FLastParticleCount := 0;
    for I := 0 to FManagerList.Count - 1 do
    begin
      Manager := TOSWParticleFXManager(FManagerList[I]);
      ParticleList := Manager.FParticles.List;
      FLastParticleCount := FLastParticleCount + Manager.ParticleCount;
      for J := 0 to Manager.ParticleCount - 1 do
      begin
        CurParticle := ParticleList^[J];
        Dist := Sub_004A2A20(CurParticle.FPosition, CameraPos, CameraVector) + 1;
        if not FZCull then
          if PInteger(@Dist)^ < PInteger(@MinDist)^ then
            PInteger(@Dist)^ := PInteger(@MinDist)^;
        if not Manager.FZSort then
          PInteger(@Dist)^ := PInteger(@MinDist)^;
        if (PInteger(@Dist)^ >= PInteger(@MinDist)^) and (PInteger(@Dist)^ <= PInteger(@MaxDist)^) then
        begin
          ComputeRegion;
          CurRegion := @FRegions[DistInt];
          { the particle is in the region; grow the region arrays when they are full }
          if CurRegion^.Count = CurRegion^.Capacity then
          begin
            Inc(CurRegion^.Capacity, cPFXGranularity);
            ReallocMem(CurRegion^.ParticleRef, CurRegion^.Capacity * SizeOf(TParticleReference));
            ReallocMem(CurRegion^.ParticleOrder, CurRegion^.Capacity * SizeOf(PParticleReference));
          end;
          with CurRegion^.ParticleRef^[CurRegion^.Count] do
          begin
            Particle := CurParticle;
            Distance := PInteger(@Dist)^;
          end;
          Inc(CurRegion^.Count);
        end;
      end;
    end;
    { sort the regions }
    case ZSortAccuracy of
      saLow: RegionSortLimit := 0;
      saOneTenth: RegionSortLimit := cPFXNbRegions div 10;
      saOneThird: RegionSortLimit := cPFXNbRegions div 3;
      saOneHalf: RegionSortLimit := cPFXNbRegions div 2;
    else
      RegionSortLimit := cPFXNbRegions;
    end;
    for I := 0 to cPFXNbRegions - 1 do
    begin
      CurRegion := @FRegions[I];
      if CurRegion^.Count > 1 then
      begin
        { the order of the particle references }
        CurParticleOrder := CurRegion^.ParticleOrder;
        for J := 0 to CurRegion^.Count - 1 do
          CurParticleOrder^[J] := @CurRegion^.ParticleRef^[J];
        if (I < RegionSortLimit) and (FBlendingMode <> bmAdditive) then
          QuickSortRegion(0, CurRegion^.Count - 1, CurRegion);
      end
      else if CurRegion^.Count = 1 then
        CurRegion^.ParticleOrder^[0] := @CurRegion^.ParticleRef^[0];
    end;
    FLastSortTime := Sub_00891660(Timer) * 1000;

    { render the particles }
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);

    States := TOSWStateCache(rci.GLStates);
    OldCullFace := cStCullFace in States.States;
    OldTexture2D := cStTexture2D in States.States;
    OldLighting := cStLighting in States.States;
    OldBlend := cStBlend in States.States;
    OldBlendSrc := States.BlendSrc;
    OldBlendDst := States.BlendDst;
    OldDepthFunc := States.DepthFunc;
    OldDepthMask := States.DepthWriteMask;
    OldDepthTest := cStDepthTest in States.States;

    States.Sub_0088EFE8(cStCullFace);
    States.Sub_0088EFE8(cStTexture2D);
    CurrentTexturingMode := 0;
    States.Sub_0088EFE8(cStLighting);
    case FBlendingMode of
      bmAdditive:
        begin
          States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(1));
          States.Sub_0088EF90(cStBlend);
        end;
      bmTransparency:
        begin
          States.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
          States.Sub_0088EF90(cStBlend);
        end;
      bmModulate:
        begin
          States.Sub_0088FB78(TBlendFunction(4), TBlendFunction(0));
          States.Sub_0088EF90(cStBlend);
        end;
    end;
    States.Sub_0088FB14(TComparisonFunction(3));
    if not FZWrite then
      States.Sub_0088FAF8(False);
    if not FZTest then
      States.Sub_0088EFE8(cStDepthTest);
    try
      { initialize the managers }
      for I := 0 to FManagerList.Count - 1 do
        TOSWParticleFXManager(FManagerList.List^[I]).InitializeRendering(rci);
      try
        { start from the farthest region }
        Manager := nil;
        for I := cPFXNbRegions - 1 downto 0 do
        begin
          CurRegion := @FRegions[I];
          NbParticles := CurRegion^.Count;
          if NbParticles > 0 then
          begin
            CurParticleOrder := CurRegion^.ParticleOrder;
            { the particles of the region from the farthest to the nearest }
            for K := NbParticles - 1 downto 0 do
            begin
              CurParticle := CurParticleOrder^[K]^.Particle;
              if CurParticle.Manager <> Manager then
              begin
                if Assigned(Manager) then
                  Manager.EndParticles(rci);
                Manager := CurParticle.Manager;
                if Manager.TexturingMode <> CurrentTexturingMode then
                begin
                  if CurrentTexturingMode <> 0 then
                    States.Sub_0088EFE8(States.Sub_0088FD34(CurrentTexturingMode));
                  CurrentTexturingMode := Manager.TexturingMode;
                  if CurrentTexturingMode <> 0 then
                    States.Sub_0088EF90(States.Sub_0088FD34(CurrentTexturingMode));
                end;
                Manager.BeginParticles(rci);
              end;
              Manager.RenderParticle(rci, CurParticle);
            end;
          end;
        end;
        if Assigned(Manager) then
          Manager.EndParticles(rci);
      finally
        { finalize the managers }
        for I := 0 to FManagerList.Count - 1 do
          TOSWParticleFXManager(FManagerList.List^[I]).FinalizeRendering(rci);
      end;
    finally
      States.Sub_0088F0E0(cStDepthTest, OldDepthTest);
      if not FZWrite then
        States.Sub_0088FAF8(OldDepthMask);
      States.Sub_0088FB14(OldDepthFunc);
      States.Sub_0088F0E0(cStBlend, OldBlend);
      States.Sub_0088FB78(OldBlendSrc, OldBlendDst);
      States.Sub_0088F0E0(cStLighting, OldLighting);
      States.Sub_0088F0E0(cStTexture2D, OldTexture2D);
      States.Sub_0088F0E0(cStCullFace, OldCullFace);
      glPopMatrix;
    end;
  finally
    { reset the regions (the memory is kept) }
    for I := cPFXNbRegions - 1 downto 0 do
      FRegions[I].Count := 0;
  end;
end;

{ 0x889CF8 }
function TOSWParticleFXRenderer.StoreZMaxDistance: Boolean;
begin
  Result := (FZMaxDistance <> 0);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWSourcePFXEffect                                                                                       }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x889D14 }
constructor TOSWSourcePFXEffect.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FInitialVelocity := TOSWCoordinates.Create(Self, cNullHmgVector, cCoordsVector);
  FInitialPosition := TOSWCoordinates.Create(Self, cNullHmgVector, cCoordsPoint);
  FPositionDispersionRange := TOSWCoordinates.Create(Self, cXYZHmgVector, cCoordsPoint);
  FVelocityDispersion := 0;
  FPositionDispersion := 0;
  FParticleInterval := 0.1;
  FVelocityMode := svmAbsolute;
  FPositionMode := spmRelative;
  FDispersionMode := sdmFast;
  FEnabled := True;
  FDisabledIfOwnerInvisible := False;
  FLifeTime := -1;
  FEffectScale := 1;
  FProgressMode := spmBurst;
  FMinExpInitSpeed := 0;
  FMaxExpInitSpeed := 0;
  FExpNumbParticles := 1;
  FSleepTime := 0;
end;

{ 0x889DE4 }
destructor TOSWSourcePFXEffect.Destroy;
begin
  FPositionDispersionRange.Free;
  FInitialVelocity.Free;
  FInitialPosition.Free;
  inherited Destroy;
end;

{ 0x889E24 }
procedure TOSWSourcePFXEffect.AssignFields(Source: TOSWSourcePFXEffect);
begin
  if Source is TOSWSourcePFXEffect then
  begin
    FInitialVelocity.Sub_00890CD0(Source.FInitialVelocity.DirectVector);
    FInitialPosition.Sub_00890D00(Source.FInitialPosition.Sub_00890D28);
    FPositionDispersionRange.Sub_00890D00(Source.FPositionDispersionRange.Sub_00890D28);
    FVelocityDispersion := Source.FVelocityDispersion;
    FPositionDispersion := Source.FPositionDispersion;
    FParticleInterval := Source.FParticleInterval;
    FVelocityMode := Source.FVelocityMode;
    FRotationDispersion := Source.FRotationDispersion;
    FPositionMode := Source.FPositionMode;
    FDispersionMode := Source.FDispersionMode;
    FEnabled := Source.FEnabled;
    FDisabledIfOwnerInvisible := Source.FDisabledIfOwnerInvisible;
    FEffectScale := Source.FEffectScale;
    FLifeTime := Source.FLifeTime;
    FProgressMode := Source.FProgressMode;
    FMinExpInitSpeed := Source.FMinExpInitSpeed;
    FMaxExpInitSpeed := Source.FMaxExpInitSpeed;
    FExpNumbParticles := Source.FExpNumbParticles;
    FSleepTime := Source.FSleepTime;
  end;
end;

{ 0x889EE4 }
procedure TOSWSourcePFXEffect.Assign(Source: TPersistent);
begin
  if Source is TOSWSourcePFXEffect then
  begin
    SetManager(TOSWSourcePFXEffect(Source).FManager);
    AssignFields(TOSWSourcePFXEffect(Source));
  end;
  inherited Assign(Source);
end;

{ 0x889F1C }
class function TOSWSourcePFXEffect.FriendlyName: AnsiString;
begin
  Result := 'PFX Source';
end;

{ 0x889F44 }
class function TOSWSourcePFXEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Simple Particles FX Source';
end;

{ 0x889F7C }
procedure TOSWSourcePFXEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  with Writer do
  begin
    WriteInteger(6); { archive version 6 }
    if Assigned(FManager) then
      WriteString(FManager.ManagerName)
    else
      WriteString('');
    FInitialVelocity.Sub_00890980(Writer);
    FInitialPosition.Sub_00890980(Writer);
    FPositionDispersionRange.Sub_00890980(Writer);
    WriteFloat(FVelocityDispersion);
    WriteFloat(FPositionDispersion);
    WriteFloat(FParticleInterval);
    WriteInteger(Integer(FVelocityMode));
    WriteInteger(Integer(FDispersionMode));
    WriteBoolean(FEnabled);
    WriteFloat(FRotationDispersion);
    WriteBoolean(FDisabledIfOwnerInvisible);
    WriteInteger(Integer(FPositionMode));
    WriteSingle(FLifeTime);
    WriteInteger(Integer(FProgressMode));
    WriteSingle(FMinExpInitSpeed);
    WriteSingle(FMaxExpInitSpeed);
    WriteInteger(FExpNumbParticles);
    WriteSingle(FSleepTime);
  end;
end;

{ 0x88A090 }
procedure TOSWSourcePFXEffect.ReadFromFiler(Reader: TReader);
var
  S: String;
  Item: TXPFXItem;
begin
  inherited ReadFromFiler(Reader);
  with Reader do
  begin
    ReadInteger; { archive version }
    S := ReadString;
    if (S <> '') and (Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
    begin
      Item := G008F4D4C.Sub_0076046C(S);
      if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FManager) and (Item.GetPFXType = pfxPerlin) then
        SetManager(TOSWParticleFXManager(Item.Manager));
    end;
    FInitialVelocity.Sub_008909D0(Reader);
    FInitialPosition.Sub_008909D0(Reader);
    FPositionDispersionRange.Sub_008909D0(Reader);
    FVelocityDispersion := ReadFloat;
    FPositionDispersion := ReadFloat;
    FParticleInterval := ReadFloat;
    FVelocityMode := TOSWSourcePFXVelocityMode(ReadInteger);
    FDispersionMode := TOSWSourcePFXDispersionMode(ReadInteger);
    FEnabled := ReadBoolean;
    FRotationDispersion := ReadFloat;
    FDisabledIfOwnerInvisible := ReadBoolean;
    FPositionMode := TOSWSourcePFXPositionMode(ReadInteger);
    FLifeTime := ReadSingle;
    FProgressMode := TOSWSourcePFXProgressMode(ReadInteger);
    FMinExpInitSpeed := ReadSingle;
    FMaxExpInitSpeed := ReadSingle;
    FExpNumbParticles := ReadInteger;
    FSleepTime := ReadSingle;
  end;
end;

{ 0x88A1F8 }
procedure TOSWSourcePFXEffect.SetInitialVelocity(const Val: TOSWCoordinates);
begin
  FInitialVelocity.Assign(Val);
end;

{ 0x88A204 }
procedure TOSWSourcePFXEffect.SetInitialPosition(const Val: TOSWCoordinates);
begin
  FInitialPosition.Assign(Val);
end;

{ 0x88A210 }
procedure TOSWSourcePFXEffect.SetPositionDispersionRange(const Val: TOSWCoordinates);
begin
  FPositionDispersionRange.Assign(Val);
end;

{ 0x88A21C }
procedure TOSWSourcePFXEffect.SetParticleInterval(const Val: Single);
begin
  if FParticleInterval <> Val then
  begin
    FParticleInterval := Val;
    if FParticleInterval < 0 then
      FParticleInterval := 0;
    if FTimeRemainder > FParticleInterval then
      FTimeRemainder := FParticleInterval;
  end;
end;

{ 0x88A260 }
procedure TOSWSourcePFXEffect.Sub_004CC5F8(const ProgressTime: TProgressTimes);
var
  N: Integer;
  Ratio: Single;
begin
  if FEnabled and Assigned(Manager) and (FParticleInterval > 0) then
  begin
    if Sub_004CC5C8.Visible or (not DisabledIfOwnerInvisible) then
    begin
      FTimeRemainder := FTimeRemainder + ProgressTime.deltaTime;
      if FSleepTime > 0 then
      begin
        if NotTrue(FTimeRemainder > FSleepTime) then Exit;
        FTimeRemainder := 0;
        FSleepTime := 0;
      end;
      if FTimeRemainder > FParticleInterval then
      begin
        Ratio := (FTimeRemainder - FParticleInterval) / FParticleInterval;
        N := Sub_004A698C(Ratio);
        case FProgressMode of
          spmBurst: Burst(ProgressTime.newTime, N);
          spmRingExp: RingExplosion(ProgressTime.newTime, FMinExpInitSpeed, FMaxExpInitSpeed, N * FExpNumbParticles);
          spmIsoExp: IsotropicExplosion(ProgressTime.newTime, FMinExpInitSpeed, FMaxExpInitSpeed, N * FExpNumbParticles);
        end;
        FTimeRemainder := FTimeRemainder - N * FParticleInterval;
      end;
      if FLifeTime > 0 then
      begin
        FLifeTime := FLifeTime - ProgressTime.deltaTime;
        if NotTrue(FLifeTime > 0) then
          Free;
      end;
    end;
  end;
end;

{ 0x88A394 }
function TOSWSourcePFXEffect.ParticleAbsoluteInitialPos: TAffineVector;
begin
  if PositionMode = spmRelative then
    Result := Sub_004CC5C8.Sub_004CA538(InitialPosition.Sub_00890D28)
  else
  begin
    Sub_004A21A0(Result, Sub_004CC5C8.Sub_004CA428);
    Sub_004A23F8(Result, InitialPosition.Sub_00890D28);
  end;
end;

{ 0x88A3F4 }
procedure TOSWSourcePFXEffect.Burst(Time: Double; Nb: Integer);
var
  Particle: TOSWParticle;
  AV, Pos: TAffineVector;
  OwnerObjRelPos: TAffineVector;
begin
  if Manager = nil then Exit;
  OwnerObjRelPos := Sub_004CC5C8.Sub_004CA538(cNullVector);
  Pos := ParticleAbsoluteInitialPos;
  while Nb > 0 do
  begin
    Particle := Manager.CreateParticle;
    Particle.FEffectScale := FEffectScale;
    RndVector(FDispersionMode, AV, FPositionDispersion, FPositionDispersionRange);
    if VelocityMode = svmRelative then
      AV := Sub_004A2504(Sub_004CC5C8.Sub_004CA538(AV), OwnerObjRelPos);
    Sub_004A35D4(AV, FEffectScale);
    Sub_004A2370(Pos, AV, @Particle.FPosition);
    RndVector(FDispersionMode, AV, FVelocityDispersion, nil);
    Sub_004A2370(InitialVelocity.Sub_00890D28, AV, @Particle.FVelocity);
    Particle.FVelocity := Sub_004A368C(Particle.FVelocity, FEffectScale);
    if VelocityMode = svmRelative then
      Particle.FVelocity := Sub_004A2504(Sub_004CC5C8.Sub_004CA538(Particle.FVelocity), OwnerObjRelPos);
    Particle.FCreationTime := Time;
    if FRotationDispersion <> 0 then
      Particle.FRotation := Random * FRotationDispersion
    else
      Particle.FRotation := 0;
    Dec(Nb);
  end;
end;

{ 0x88A56C }
procedure TOSWSourcePFXEffect.IsotropicExplosion(Time: Double; MinInitialSpeed, MaxInitialSpeed: Single;
  NbParticles: Integer);
var
  Pos, AV, Dir: TAffineVector;
  RX, RY, RZ: Single;
  Particle: TOSWParticle;
begin
  { the game tests "and": a nil manager with particles to create goes on }
  if (Manager = nil) and (NbParticles <= 0) then Exit;
  Pos := ParticleAbsoluteInitialPos;
  while NbParticles > 0 do
  begin
    RX := Random - 0.5;
    RY := Random - 0.5;
    RZ := Random - 0.5;
    Sub_004A2188(Dir, RX, RY, RZ);
    Sub_004A328C(Dir);
    Sub_004A35D4(Dir, Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed);
    Particle := Manager.CreateParticle;
    RndVector(FDispersionMode, AV, FPositionDispersion, FPositionDispersionRange);
    Sub_004A2370(Pos, AV, @Particle.FPosition);
    RndVector(FDispersionMode, AV, FVelocityDispersion, nil);
    Sub_004A2370(Dir, AV, @Particle.FVelocity);
    if VelocityMode = svmRelative then
      Particle.FVelocity := Sub_004CC5C8.Sub_004CA538(Particle.FVelocity);
    Particle.FCreationTime := Time;
    Dec(NbParticles);
  end;
end;

{ 0x88A694 }
procedure TOSWSourcePFXEffect.RingExplosion(Time: Double; MinInitialSpeed, MaxInitialSpeed: Single;
  NbParticles: Integer);
var
  Particle: TOSWParticle;
  AV, Pos, Tmp: TAffineVector;
  RingVectorX, RingVectorY: TAffineVector;
  FX, FY, D: Single;
begin
  { the game tests "and": a nil manager with particles to create goes on }
  if (Manager = nil) and (NbParticles <= 0) then Exit;
  Pos := ParticleAbsoluteInitialPos;
  Sub_004A21A0(RingVectorY, Sub_004CC5C8.Sub_004CA3B8);
  Sub_004A21A0(RingVectorX, Sub_004CC5C8.Sub_004CA360);
  RingVectorY := Sub_004A2A60(RingVectorX, RingVectorY);
  while NbParticles > 0 do
  begin
    { not exactly an "isotropic" ring }
    FX := Random - 0.5;
    FY := Random - 0.5;
    D := Sub_004A6970(FX, FY);
    Tmp := Sub_004A27D0(RingVectorX, RingVectorY, FX * D, FY * D);
    Sub_004A35D4(Tmp, Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed);
    Sub_004A2414(Tmp, InitialVelocity.DirectVector);
    Particle := Manager.CreateParticle;
    RndVector(FDispersionMode, AV, FPositionDispersion, FPositionDispersionRange);
    Sub_004A2370(Pos, AV, @Particle.FPosition);
    RndVector(FDispersionMode, AV, FVelocityDispersion, nil);
    Sub_004A2370(Tmp, AV, @Particle.FVelocity);
    if VelocityMode = svmRelative then
      Particle.FVelocity := Sub_004CC5C8.Sub_004CA538(Particle.FVelocity);
    Particle.FCreationTime := Time;
    Dec(NbParticles);
  end;
end;

{ 0x88A82C: RingExplosion with the ring vectors given }
procedure TOSWSourcePFXEffect.RingExplosionEx(const RingVectorX, RingVectorY: TAffineVector; Time: Double;
  MinInitialSpeed, MaxInitialSpeed: Single; NbParticles: Integer);
var
  Particle: TOSWParticle;
  AV, Pos, Tmp: TAffineVector;
  FX, FY, D: Single;
begin
  if (Manager = nil) and (NbParticles <= 0) then Exit;
  Pos := ParticleAbsoluteInitialPos;
  while NbParticles > 0 do
  begin
    FX := Random - 0.5;
    FY := Random - 0.5;
    D := Sub_004A6970(FX, FY);
    Tmp := Sub_004A27D0(RingVectorX, RingVectorY, FX * D, FY * D);
    Sub_004A35D4(Tmp, Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed);
    Sub_004A2414(Tmp, InitialVelocity.DirectVector);
    Particle := Manager.CreateParticle;
    RndVector(FDispersionMode, AV, FPositionDispersion, FPositionDispersionRange);
    Sub_004A2370(Pos, AV, @Particle.FPosition);
    RndVector(FDispersionMode, AV, FVelocityDispersion, nil);
    Sub_004A2370(Tmp, AV, @Particle.FVelocity);
    if VelocityMode = svmRelative then
      Particle.FVelocity := Sub_004CC5C8.Sub_004CA538(Particle.FVelocity);
    Particle.FCreationTime := Time;
    Dec(NbParticles);
  end;
end;

{ 0x88A978 }
procedure TOSWSourcePFXEffect.Sub_004CC784(const Name: AnsiString; Value: Boolean);
begin
  if SameText(Name, 'Enabled') then
    FEnabled := Value
  else if SameText(Name, 'DisabledIfOwnerInvisible') then
    FDisabledIfOwnerInvisible := Value;
end;

{ 0x88A9E4 }
procedure TOSWSourcePFXEffect.Sub_004CC790(const Name: AnsiString; Value: Integer);
begin
  if SameText(Name, 'ExpNumbParticles') then
    FExpNumbParticles := Value;
end;

{ 0x88AA20 }
procedure TOSWSourcePFXEffect.Sub_004CC788(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'VelocityDispersion') then
    FVelocityDispersion := Value
  else if SameText(Name, 'PositionDispersion') then
    FPositionDispersion := Value
  else if SameText(Name, 'ParticleInterval') then
    FParticleInterval := Value
  else if SameText(Name, 'RotationDispersion') then
    FRotationDispersion := Value
  else if SameText(Name, 'EffectScale') then
    FEffectScale := Value
  else if SameText(Name, 'LifeTime') then
    FLifeTime := Value
  else if SameText(Name, 'MinExpInitSpeed') then
    FMinExpInitSpeed := Value
  else if SameText(Name, 'MaxExpInitSpeed') then
    FMaxExpInitSpeed := Value
  else if SameText(Name, 'SleepTime') then
    FSleepTime := Value;
end;

{ 0x88ABEC }
procedure TOSWSourcePFXEffect.Sub_004CC794(const Name: AnsiString; const Value: AnsiString);
begin
  if SameText(Name, 'VelocityMode') then
    FVelocityMode := SourcePFXVelocityModeFromString(Value, FVelocityMode)
  else if SameText(Name, 'DispersionMode') then
    FDispersionMode := SourcePFXDispersionModeFromString(Value, FDispersionMode)
  else if SameText(Name, 'ProgressMode') then
    FProgressMode := SourcePFXProgressModeFromString(Value, FProgressMode)
  else if SameText(Name, 'PositionMode') then
    FPositionMode := SourcePFXPositionModeFromString(Value, FPositionMode);
end;

{ 0x88AD10 }
procedure TOSWSourcePFXEffect.Sub_004CC7BC(const Name: AnsiString; X, Y, Z, W: Single);
var
  V: TVector;
begin
  if SameText(Name, 'InitialVelocity') then
  begin
    Sub_004A21E8(V, X, Y, Z, W);
    FInitialVelocity.Sub_00890CD0(V);
  end;
end;

{ 0x88AD6C }
procedure TOSWSourcePFXEffect.Sub_004CC7C4(const Name: AnsiString; X, Y, Z: Single);
begin
  if SameText(Name, 'InitialPosition') then
    FInitialPosition.Sub_00890D00(Sub_004A2144(X, Y, Z))
  else if SameText(Name, 'PositionDispersionRange') then
    FPositionDispersionRange.Sub_00890D00(Sub_004A2144(X, Y, Z));
end;

{ 0x88AE14 }
function TOSWSourcePFXEffect.Sub_004CC728(const Name: AnsiString): Boolean;
begin
  if SameText(Name, 'Enabled') then
    Result := FEnabled
  else if SameText(Name, 'DisabledIfOwnerInvisible') then
    Result := FDisabledIfOwnerInvisible
  else
    Result := False;
end;

{ 0x88AE80 }
function TOSWSourcePFXEffect.Sub_004CC738(const Name: AnsiString): Integer;
begin
  if SameText(Name, 'ExpNumbParticles') then
    Result := FExpNumbParticles
  else
    Result := 1;
end;

{ 0x88AEC0 }
function TOSWSourcePFXEffect.Sub_004CC72C(const Name: AnsiString): Single;
begin
  if SameText(Name, 'VelocityDispersion') then
    Result := FVelocityDispersion
  else if SameText(Name, 'PositionDispersion') then
    Result := FPositionDispersion
  else if SameText(Name, 'ParticleInterval') then
    Result := FParticleInterval
  else if SameText(Name, 'RotationDispersion') then
    Result := FRotationDispersion
  else if SameText(Name, 'EffectScale') then
    Result := FEffectScale
  else if SameText(Name, 'LifeTime') then
    Result := FLifeTime
  else if SameText(Name, 'MinExpInitSpeed') then
    Result := FMinExpInitSpeed
  else if SameText(Name, 'MaxExpInitSpeed') then
    Result := FMaxExpInitSpeed
  else if SameText(Name, 'SleepTime') then
    Result := FSleepTime
  else
    Result := 0;
end;

{ 0x88B090 }
function TOSWSourcePFXEffect.Sub_004CC73C(const Name: AnsiString): AnsiString;
begin
  if SameText(Name, 'VelocityMode') then
    Result := SourcePFXVelocityModeToString(FVelocityMode)
  else if SameText(Name, 'DispersionMode') then
    Result := SourcePFXDispersionModeToString(FDispersionMode)
  else if SameText(Name, 'ProgressMode') then
    Result := SourcePFXProgressModeToString(FProgressMode)
  else if SameText(Name, 'PositionMode') then
    Result := SourcePFXPositionModeToString(FPositionMode)
  else
    Result := '';
end;

{ 0x88B174 }
procedure TOSWSourcePFXEffect.Sub_004CC748(const Name: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Name, 'InitialVelocity') then
  begin
    X := FInitialVelocity.DirectVector[0];
    Y := FInitialVelocity.DirectVector[1];
    Z := FInitialVelocity.DirectVector[2];
    W := FInitialVelocity.DirectVector[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;

{ 0x88B1EC }
procedure TOSWSourcePFXEffect.Sub_004CC768(const Name: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Name, 'InitialPosition') then
  begin
    X := FInitialPosition.DirectVector[0];
    Y := FInitialPosition.DirectVector[1];
    Z := FInitialPosition.DirectVector[2];
  end
  else if SameText(Name, 'PositionDispersionRange') then
  begin
    X := FPositionDispersionRange.DirectVector[0];
    Y := FPositionDispersionRange.DirectVector[1];
    Z := FPositionDispersionRange.DirectVector[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ 0x88B2A8 }
function TOSWSourcePFXEffect.Sub_004CC5FC(Struct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  Item: TXPFXItem;
  Node, RX, RY: TOSWParserStruct;
  NbParticles: Integer;
  Delta, Time: Double;
  MinSpeed, MaxSpeed: Single;
  VX, VY: TAffineVector;
  V: TVector;
begin
  if Struct <> nil then
  begin
    Name := Struct.Sub_00896BAC('LibSourceName', Name);
    S := Struct.Sub_00896BAC('LibManagerName', '');
    if (S <> '') and (Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
    begin
      Item := G008F4D4C.Sub_0076046C(S);
      if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FManager) and (Item.GetPFXType = pfxPerlin) then
        SetManager(TOSWParticleFXManager(Item.Manager));
    end;
    Node := Struct.Sub_008959F8('Burst');
    if Node <> nil then
    begin
      NbParticles := Node.Sub_00896A8C('NumParticles', 0);
      if NbParticles > 0 then
      begin
        Delta := Node.Sub_00896B1C('Delta', 0);
        Time := Node.Sub_00896B1C('Time', 0);
        if (Time = 0) and (Sub_004CC5C8 <> nil) and (Sub_004CC5C8.Scene <> nil) and
          (Sub_004CC5C8.Scene.Cadencer <> nil) then
          Time := TOSWCadencer(Sub_004CC5C8.Scene.Cadencer).CurrentTime;
        Burst(Time + Delta, NbParticles);
      end;
    end;
    Node := Struct.Sub_008959F8('Ring');
    if Node <> nil then
    begin
      NbParticles := Node.Sub_00896A8C('NumParticles', 0);
      if NbParticles > 0 then
      begin
        Delta := Node.Sub_00896B1C('Delta', 0);
        Time := Node.Sub_00896B1C('Time', 0);
        if (Time = 0) and (Sub_004CC5C8 <> nil) and (Sub_004CC5C8.Scene <> nil) and
          (Sub_004CC5C8.Scene.Cadencer <> nil) then
          Time := TOSWCadencer(Sub_004CC5C8.Scene.Cadencer).CurrentTime;
        RX := Node.Sub_008959F8('ringVectorX');
        RY := Node.Sub_008959F8('ringVectorY');
        MinSpeed := Node.Sub_00896B1C('minInitialSpeed', 0);
        MaxSpeed := Node.Sub_00896B1C('maxInitialSpeed', 0);
        VX := Node.Sub_008974F4('ringVectorX', cXVector, 3);
        VY := Node.Sub_008974F4('ringVectorY', cYVector, 3);
        if (RX <> nil) and (RY <> nil) then
          RingExplosionEx(VX, VY, Time + Delta, MinSpeed, MaxSpeed, NbParticles)
        else
          RingExplosion(Time + Delta, MinSpeed, MaxSpeed, NbParticles);
      end;
    end;
    V := FInitialVelocity.DirectVector;
    FInitialVelocity.Sub_00890CD0(Struct.Sub_00896CD4('InitialVelocity', @V, 4));
    FVelocityDispersion := Struct.Sub_00896B1C('VelocityDispersion', FVelocityDispersion);
    FInitialPosition.Sub_00890D00(Struct.Sub_008974F4('InitialPosition', FInitialPosition.Sub_00890D28, 3));
    FPositionDispersion := Struct.Sub_00896B1C('PositionDispersion', FPositionDispersion);
    FPositionDispersionRange.Sub_00890D00(Struct.Sub_008974F4('PositionDispersionRange',
      FPositionDispersionRange.Sub_00890D28, 3));
    FParticleInterval := Struct.Sub_00896B1C('ParticleInterval', FParticleInterval);
    FVelocityMode := SourcePFXVelocityModeFromString(Struct.Sub_00896BAC('VelocityMode', ''), FVelocityMode);
    FPositionMode := SourcePFXPositionModeFromString(Struct.Sub_00896BAC('PositionMode', ''), FPositionMode);
    FDispersionMode := SourcePFXDispersionModeFromString(Struct.Sub_00896BAC('DispersionMode', ''), FDispersionMode);
    FRotationDispersion := Struct.Sub_00896B1C('RotationDispersion', FRotationDispersion);
    FEnabled := Struct.Sub_008967B4('Enabled', FEnabled);
    FDisabledIfOwnerInvisible := Struct.Sub_008967B4('DisabledIfOwnerInvisible', FDisabledIfOwnerInvisible);
    FEffectScale := Struct.Sub_00896B1C('EffectScale', FEffectScale);
    FLifeTime := Struct.Sub_00896B1C('LifeTime', FLifeTime);
    FProgressMode := SourcePFXProgressModeFromString(Struct.Sub_00896BAC('ProgressMode', ''), FProgressMode);
    FMinExpInitSpeed := Struct.Sub_00896B1C('MinExpInitSpeed', FMinExpInitSpeed);
    FMaxExpInitSpeed := Struct.Sub_00896B1C('MaxExpInitSpeed', FMaxExpInitSpeed);
    FExpNumbParticles := Struct.Sub_00896A8C('ExpNumbParticles', FExpNumbParticles);
    FSleepTime := Struct.Sub_00896B1C('SleepTime', FSleepTime);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x88BA60 }
function TOSWSourcePFXEffect.Sub_004CC670(Struct: TOSWParserStruct): Boolean;
begin
  if Struct <> nil then
  begin
    Struct.Sub_008971C4('ClassName', ClassName);
    Struct.Sub_008971C4('Name', Name);
    Struct.Sub_008971C4('LibSourceName', Name);
    if FManager <> nil then
      Struct.Sub_008971C4('LibManagerName', FManager.ManagerName);
    Struct.Sub_008972DC('InitialVelocity', FInitialVelocity.DirectVector, 4);
    Struct.Sub_0089713C('VelocityDispersion', FVelocityDispersion);
    Struct.Sub_00897600('InitialPosition', FInitialPosition.Sub_00890D28, 3);
    Struct.Sub_0089713C('PositionDispersion', FPositionDispersion);
    Struct.Sub_00897600('PositionDispersionRange', FPositionDispersionRange.Sub_00890D28, 3);
    Struct.Sub_0089713C('ParticleInterval', FParticleInterval);
    Struct.Sub_008971C4('VelocityMode', G008FAF94[FVelocityMode]);
    Struct.Sub_008971C4('PositionMode', G008FAFB0[FPositionMode]);
    Struct.Sub_008971C4('DispersionMode', G008FAF9C[FDispersionMode]);
    Struct.Sub_0089713C('RotationDispersion', FRotationDispersion);
    Struct.Sub_00896E90('Enabled', FEnabled);
    Struct.Sub_00896E90('DisabledIfOwnerInvisible', FDisabledIfOwnerInvisible);
    Struct.Sub_0089713C('EffectScale', FEffectScale);
    Struct.Sub_0089713C('LifeTime', FLifeTime);
    Struct.Sub_008971C4('ProgressMode', G008FAFA4[FProgressMode]);
    Struct.Sub_0089713C('MinExpInitSpeed', FMinExpInitSpeed);
    Struct.Sub_0089713C('MaxExpInitSpeed', FMaxExpInitSpeed);
    Struct.Sub_008970B0('ExpNumbParticles', FExpNumbParticles);
    Struct.Sub_0089713C('SleepTime', FSleepTime);
    Result := True;
  end
  else
    Result := False;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TPFXLifeColor                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x88BEB0 }
constructor TPFXLifeColor.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FColorInner := TOSWColor.Create(Self, cNullHmgVector, nil);
  FColorOuter := TOSWColor.Create(Self, cNullHmgVector, nil);
  FLifeTime := 1;
  FInvLifeTime := 1;
  FSizeScale := 1;
  FRotateAngle := 0;
end;

{ 0x88BF38 }
destructor TPFXLifeColor.Destroy;
begin
  FColorOuter.Free;
  FColorInner.Free;
  inherited Destroy;
end;

{ 0x88BF70 }
procedure TPFXLifeColor.Assign(Source: TPersistent);
begin
  if Source is TPFXLifeColor then
  begin
    FColorInner.Assign(TPFXLifeColor(Source).ColorInner);
    FColorOuter.Assign(TPFXLifeColor(Source).ColorOuter);
    FLifeTime := TPFXLifeColor(Source).LifeTime;
    FRotateAngle := TPFXLifeColor(Source).RotateAngle;
  end
  else
    inherited Assign(Source);
end;

{ 0x88BFBC }
function TPFXLifeColor.GetDisplayName: String;
begin
  Result := D7Format('LifeTime %f - Inner [%.2f, %.2f, %.2f, %.2f] - Outer [%.2f, %.2f, %.2f, %.2f]',
    [LifeTime,
     ColorInner.Red, ColorInner.Green, ColorInner.Blue, ColorInner.Alpha,
     ColorOuter.Red, ColorOuter.Green, ColorOuter.Blue, ColorOuter.Alpha]);
end;

{ 0x88C11C }
procedure TPFXLifeColor.SetColorInner(const Val: TOSWColor);
begin
  FColorInner.Assign(Val);
end;

{ 0x88C128 }
procedure TPFXLifeColor.SetColorOuter(const Val: TOSWColor);
begin
  FColorOuter.Assign(Val);
end;

{ 0x88C134 }
procedure TPFXLifeColor.SetLifeTime(const Val: Single);
begin
  if FLifeTime <> Val then
  begin
    FLifeTime := Val;
    if FLifeTime <= 0 then
      FLifeTime := 1e-6;
    FInvLifeTime := 1 / FLifeTime;
  end;
end;

{ 0x88C178 }
procedure TPFXLifeColor.SetSizeScale(const Val: Single);
begin
  if FSizeScale <> Val then
  begin
    FSizeScale := Val;
    FDoScale := (FSizeScale <> 1);
  end;
end;

{ 0x88C1A8 }
procedure TPFXLifeColor.SetRotateAngle(const Val: Single);
begin
  if FRotateAngle <> Val then
  begin
    FRotateAngle := Val;
    FDoRotate := (FRotateAngle <> 0);
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TPFXLifeColors                                                                                            }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x88C1D8 }
constructor TPFXLifeColors.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TPFXLifeColor);
end;

{ 0x88C214 }
function TPFXLifeColors.GetItems(Index: Integer): TPFXLifeColor;
begin
  Result := TPFXLifeColor(inherited Items[Index]);
end;

{ 0x88C228 }
function TPFXLifeColors.Add: TPFXLifeColor;
begin
  Result := (inherited Add) as TPFXLifeColor;
end;

{ 0x88C240 }
function TPFXLifeColors.MaxLifeTime: Double;
begin
  if Count > 0 then
    Result := Items[Count - 1].LifeTime
  else
    Result := 1e30;
end;

{ 0x88C284 }
function TPFXLifeColors.RotationsDefined: Boolean;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I].RotateAngle <> 0 then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;

{ 0x88C2C4 }
function TPFXLifeColors.ScalingDefined: Boolean;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I].SizeScale <> 1 then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;

{ 0x88C304 }
procedure TPFXLifeColors.PrepareIntervalRatios;
var
  I: Integer;
begin
  for I := 0 to Count - 2 do
    Items[I].FInvIntervalRatio := 1 / (Items[I + 1].LifeTime - Items[I].LifeTime);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWDynamicPFXManager                                                                                     }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x88C35C }
constructor TOSWDynamicPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAcceleration := TOSWCoordinates.Create(Self, cNullHmgVector, cCoordsVector);
  FFriction := 1;
end;

{ 0x88C3B4 }
destructor TOSWDynamicPFXManager.Destroy;
begin
  FAcceleration.Free;
  inherited Destroy;
end;

{ 0x88C3E4 }
procedure TOSWDynamicPFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
  CurParticle: TOSWParticle;
  MaxAge: Double;
  AccelVector: TAffineVector;
  Dt: Single;
  List: POSWParticleArray;
  DoFriction, HaveDead: Boolean;
  FrictionMul: Single;
begin
  MaxAge := MaxParticleAge;
  AccelVector := Acceleration.Sub_00890D28;
  Dt := ProgressTime.deltaTime;
  DoFriction := (FFriction <> 1);
  if DoFriction then
    FrictionMul := Sub_004A6410(FFriction, Dt)
  else
    FrictionMul := 1;
  FCurrentTime := ProgressTime.newTime;
  HaveDead := False;
  List := Particles.List;
  for I := 0 to Particles.ItemCount - 1 do
  begin
    CurParticle := List^[I];
    if (ProgressTime.newTime - CurParticle.FCreationTime) < MaxAge then
    begin
      { the particle is alive: update its position and velocity }
      Sub_004A2694(CurParticle.FPosition, CurParticle.FVelocity, Dt);
      Sub_004A2694(CurParticle.FVelocity, AccelVector, Dt);
      if DoFriction then
        Sub_004A35D4(CurParticle.FVelocity, FrictionMul);
    end
    else
    begin
      { kill the particle }
      CurParticle.Free;
      List^[I] := nil;
      HaveDead := True;
    end;
  end;
  if HaveDead then
    Particles.Pack;
end;

{ 0x88C4FC }
procedure TOSWDynamicPFXManager.SetAcceleration(const Val: TOSWCoordinates);
begin
  FAcceleration.Assign(Val);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWLifeColoredPFXManager                                                                                 }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x88C508 }
constructor TOSWLifeColoredPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLifeColors := TPFXLifeColors.Create(Self);
  FColorInner := TOSWColor.Create(Self, cColorYellow, nil);
  FColorOuter := TOSWColor.Create(Self, cNullHmgVector, nil);
  FLifeColors.Add.LifeTime := 3;
  FParticleSize := 1;
  FUseLightColor := False;
  FLightColorRatio := 0.25;
end;

{ 0x88C5C4 }
destructor TOSWLifeColoredPFXManager.Destroy;
begin
  FLifeColors.Free;
  FColorInner.Free;
  FColorOuter.Free;
  inherited Destroy;
end;

{ 0x88C60C }
procedure TOSWLifeColoredPFXManager.SetColorInner(const Val: TOSWColor);
begin
  FColorInner.Assign(Val);
end;

{ 0x88C618 }
procedure TOSWLifeColoredPFXManager.SetColorOuter(const Val: TOSWColor);
begin
  FColorOuter.Assign(Val);
end;

{ 0x88C624 }
procedure TOSWLifeColoredPFXManager.SetLifeColors(const Val: TPFXLifeColors);
begin
  FLifeColors.Assign(Val);
end;

{ 0x88C634 }
procedure TOSWLifeColoredPFXManager.InitializeRendering(var rci: TRenderContextInfo);
var
  I, N: Integer;
  Lights: TPersistentObjectList;
begin
  N := LifeColors.Count;
  FLifeColorsLookup := TList.Create;
  FLifeColorsLookup.Capacity := N;
  for I := 0 to N - 1 do
    FLifeColorsLookup.Add(LifeColors[I]);
  FLifeRotations := LifeColors.RotationsDefined;
  FLifeScaling := LifeColors.ScalingDefined;
  LifeColors.PrepareIntervalRatios;
  if FUseLightColor then
  begin
    Lights := Renderer.Scene.Lights;
    if (Lights.Count > 0) and (Lights.Sub_0089DED4 <> nil) then
      Sub_004A21A0(FLightColor, TOSWLightSource(Lights.Sub_0089DED4).Diffuse.Color);
  end;
end;

{ 0x88C708 }
procedure TOSWLifeColoredPFXManager.FinalizeRendering(var rci: TRenderContextInfo);
begin
  FLifeColorsLookup.Free;
end;

{ 0x88C714 }
function TOSWLifeColoredPFXManager.MaxParticleAge: Single;
begin
  Result := LifeColors.MaxLifeTime;
end;

{ 0x88C730 }
procedure TOSWLifeColoredPFXManager.ComputeColors(var LifeTime: Single; var Inner, Outer: TVector);
var
  I, K, N: Integer;
  F: Single;
  LCK, LCK1: TPFXLifeColor;
begin
  with LifeColors do
  begin
    N := Count - 1;
    if N < 0 then
    begin
      Inner := ColorInner.Color;
      Outer := ColorOuter.Color;
    end
    else
    begin
      if N > 0 then
      begin
        K := -1;
        for I := 0 to N do
          if TPFXLifeColor(FLifeColorsLookup.List^[I]).LifeTime < LifeTime then
            K := I;
        if K < N then
          Inc(K);
      end
      else
        K := 0;
      case K of
        0:
          begin
            LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
            F := LifeTime * LCK.InvLifeTime;
            Sub_004A2DF4(ColorInner.Color, LCK.ColorInner.Color, Inner, F);
            Sub_004A2DF4(ColorOuter.Color, LCK.ColorOuter.Color, Outer, F);
          end;
      else
        LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
        LCK1 := TPFXLifeColor(FLifeColorsLookup.List^[K - 1]);
        F := (LifeTime - LCK1.LifeTime) * LCK1.InvIntervalRatio;
        Sub_004A2DF4(LCK1.ColorInner.Color, LCK.ColorInner.Color, Inner, F);
        Sub_004A2DF4(LCK1.ColorOuter.Color, LCK.ColorOuter.Color, Outer, F);
      end;
    end;
  end;
  if FUseLightColor then
  begin
    Inner[0] := (FLightColor[0] - Inner[0]) * FLightColorRatio + Inner[0];
    Inner[1] := (FLightColor[1] - Inner[1]) * FLightColorRatio + Inner[1];
    Inner[2] := (FLightColor[2] - Inner[2]) * FLightColorRatio + Inner[2];
    Outer[0] := (FLightColor[0] - Outer[0]) * FLightColorRatio + Outer[0];
    Outer[1] := (FLightColor[1] - Outer[1]) * FLightColorRatio + Outer[1];
    Outer[2] := (FLightColor[2] - Outer[2]) * FLightColorRatio + Outer[2];
  end;
end;

{ 0x88C92C }
procedure TOSWLifeColoredPFXManager.ComputeInnerColor(var LifeTime: Single; var Inner: TVector);
var
  I, K, N: Integer;
  F: Single;
  LCK, LCK1: TPFXLifeColor;
  Lookup: PPointerList;
begin
  with LifeColors do
  begin
    N := Count - 1;
    if N < 0 then
      Inner := ColorInner.Color
    else
    begin
      Lookup := FLifeColorsLookup.List;
      if N > 0 then
      begin
        K := -1;
        for I := 0 to N do
          if TPFXLifeColor(Lookup^[I]).LifeTime < LifeTime then
            K := I;
        if K < N then
          Inc(K);
      end
      else
        K := 0;
      if K = 0 then
      begin
        LCK := TPFXLifeColor(Lookup^[K]);
        F := LifeTime * LCK.InvLifeTime;
        Sub_004A2DF4(ColorInner.Color, LCK.ColorInner.Color, Inner, F);
      end
      else
      begin
        LCK := TPFXLifeColor(Lookup^[K]);
        LCK1 := TPFXLifeColor(Lookup^[K - 1]);
        F := (LifeTime - LCK1.LifeTime) * LCK1.InvIntervalRatio;
        Sub_004A2DF4(LCK1.ColorInner.Color, LCK.ColorInner.Color, Inner, F);
      end;
    end;
  end;
  if FUseLightColor then
  begin
    Inner[0] := (FLightColor[0] - Inner[0]) * FLightColorRatio + Inner[0];
    Inner[1] := (FLightColor[1] - Inner[1]) * FLightColorRatio + Inner[1];
    Inner[2] := (FLightColor[2] - Inner[2]) * FLightColorRatio + Inner[2];
  end;
end;

{ 0x88CA60 }
procedure TOSWLifeColoredPFXManager.ComputeOuterColor(var LifeTime: Single; var Outer: TVector);
var
  I, K, N: Integer;
  F: Single;
  LCK, LCK1: TPFXLifeColor;
begin
  with LifeColors do
  begin
    N := Count - 1;
    if N < 0 then
      Outer := ColorOuter.Color
    else
    begin
      if N > 0 then
      begin
        K := -1;
        for I := 0 to N do
          if TPFXLifeColor(FLifeColorsLookup.List^[I]).LifeTime < LifeTime then
            K := I;
        if K < N then
          Inc(K);
      end
      else
        K := 0;
      case K of
        0:
          begin
            LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
            F := LifeTime * LCK.InvLifeTime;
            Sub_004A2DF4(ColorOuter.Color, LCK.ColorOuter.Color, Outer, F);
          end;
      else
        LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
        LCK1 := TPFXLifeColor(FLifeColorsLookup.List^[K - 1]);
        F := (LifeTime - LCK1.LifeTime) * LCK1.InvIntervalRatio;
        Sub_004A2DF4(LCK1.ColorOuter.Color, LCK.ColorOuter.Color, Outer, F);
      end;
    end;
  end;
  if FUseLightColor then
  begin
    Outer[0] := (FLightColor[0] - Outer[0]) * FLightColorRatio + Outer[0];
    Outer[1] := (FLightColor[1] - Outer[1]) * FLightColorRatio + Outer[1];
    Outer[2] := (FLightColor[2] - Outer[2]) * FLightColorRatio + Outer[2];
  end;
end;

{ 0x88CB9C }
function TOSWLifeColoredPFXManager.ComputeSizeScale(var LifeTime: Single; var SizeScale: Single): Boolean;
var
  I, K, N: Integer;
  F: Single;
  LCK, LCK1: TPFXLifeColor;
begin
  with LifeColors do
  begin
    N := Count - 1;
    if N < 0 then
      Result := False
    else
    begin
      if N > 0 then
      begin
        K := -1;
        for I := 0 to N do
          if TPFXLifeColor(FLifeColorsLookup.List^[I]).LifeTime < LifeTime then
            K := I;
        if K < N then
          Inc(K);
      end
      else
        K := 0;
      case K of
        0:
          begin
            LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
            Result := LCK.FDoScale;
            if Result then
            begin
              F := LifeTime * LCK.InvLifeTime;
              SizeScale := Sub_004A2B6C(1, LCK.SizeScale, F);
            end;
          end;
      else
        LCK := TPFXLifeColor(FLifeColorsLookup.List^[K]);
        LCK1 := TPFXLifeColor(FLifeColorsLookup.List^[K - 1]);
        Result := LCK.FDoScale or LCK1.FDoScale;
        if Result then
        begin
          F := (LifeTime - LCK1.LifeTime) * LCK1.InvIntervalRatio;
          SizeScale := Sub_004A2B6C(LCK1.SizeScale, LCK.SizeScale, F);
        end;
      end;
    end;
  end;
end;

{ 0x88CCA0 }
function TOSWLifeColoredPFXManager.ComputeRotateAngle(var LifeTime, RotateAngle: Single): Boolean;
var
  I, K, N: Integer;
  F: Single;
  LCK, LCK1: TPFXLifeColor;
begin
  with LifeColors do
  begin
    N := Count - 1;
    if N < 0 then
    begin
      Result := False;
      Exit;
    end;
    if N > 0 then
    begin
      K := -1;
      for I := 0 to N do
        if Items[I].LifeTime < LifeTime then
          K := I;
      if K < N then
        Inc(K);
    end
    else
      K := 0;
    case K of
      0:
        begin
          LCK := Items[K];
          Result := LCK.FDoRotate;
          if Result then
          begin
            F := LifeTime * LCK.InvLifeTime;
            RotateAngle := Sub_004A2B6C(1, LCK.RotateAngle, F);
          end;
        end;
    else
      LCK := Items[K];
      LCK1 := Items[K - 1];
      Result := LCK.FDoRotate or LCK1.FDoRotate;
      if Result then
      begin
        F := (LifeTime - LCK1.LifeTime) * LCK1.InvIntervalRatio;
        RotateAngle := Sub_004A2B6C(LCK1.RotateAngle, LCK.RotateAngle, F);
      end;
    end;
  end;
end;

{ 0x88CDC4 }
procedure TOSWLifeColoredPFXManager.RotateVertexBuf(Buf: TAffineVectorList; LifeTime: Single;
  const Axis: TAffineVector; OffsetAngle: Single);
var
  RotateAngle: Single;
  RotMatrix: TMatrix;
  Diff: Single;
  LifeRotationApplied: Boolean;
begin
  RotateAngle := 0;
  LifeRotationApplied := ComputeRotateAngle(LifeTime, RotateAngle);
  RotateAngle := RotateAngle + OffsetAngle;
  if LifeRotationApplied or (RotateAngle <> 0) then
  begin
    Diff := Sub_004A64E4(RotateAngle);
    RotMatrix := Sub_004A3F34(Axis, Diff);
    Buf.Sub_004A9F74(RotMatrix);
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBaseSpritePFXManager                                                                                  }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x88CE30 }
constructor TOSWBaseSpritePFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTexHandle := TOSWTextureHandle.Create;
  FSpritesPerTexture := sptOne;
  FAspectRatio := 1;
  FShareMaterialLibrary := nil;
  FShareLibMaterialName := '';
  FShareLibMaterial := nil;
  FZTest := True;
end;

{ 0x88CEA8 }
destructor TOSWBaseSpritePFXManager.Destroy;
begin
  FTexHandle.Free;
  FShareSprites := nil;
  inherited Destroy;
end;

{ 0x88CEE0 }
procedure TOSWBaseSpritePFXManager.SetSpritesPerTexture(const Val: TSpritesPerTexture);
begin
  if Val <> FSpritesPerTexture then
  begin
    FSpritesPerTexture := Val;
    FTexHandle.Sub_004C0710; { DestroyHandle }
    Sub_00890854(Self);
  end;
end;

{ 0x88CF08 }
procedure TOSWBaseSpritePFXManager.SetColorMode(const Val: TSpriteColorMode);
begin
  if Val <> FColorMode then
  begin
    FColorMode := Val;
    Sub_00890854(Self);
  end;
end;

{ 0x88CF24 }
procedure TOSWBaseSpritePFXManager.SetAspectRatio(const Val: Single);
begin
  if FAspectRatio <> Val then
  begin
    FAspectRatio := Sub_004A6E64(Val, 1e-3, 1e3);
    Sub_00890854(Self);
  end;
end;

{ 0x88CF60 }
function TOSWBaseSpritePFXManager.StoreAspectRatio: Boolean;
begin
  Result := (FAspectRatio <> 1);
end;

{ 0x88CF7C }
procedure TOSWBaseSpritePFXManager.SetRotation(const Val: Single);
begin
  if FRotation <> Val then
  begin
    FRotation := Val;
    Sub_00890854(Self);
  end;
end;

{ 0x88CFA4 }
procedure TOSWBaseSpritePFXManager.SetShareMaterialLibrary(const Val: TOSWMaterialLibrary);
begin
  if FShareMaterialLibrary <> Val then
  begin
    FShareMaterialLibrary := nil;
    if Val <> nil then
      FShareMaterialLibrary := Val;
    SetShareLibMaterialName(FShareLibMaterialName);
  end;
end;

{ 0x88CFCC }
procedure TOSWBaseSpritePFXManager.SetShareLibMaterialName(const Val: String);
var
  LibMaterial: TOSWLibMaterial;
begin
  if FShareMaterialLibrary <> nil then
    LibMaterial := FShareMaterialLibrary.Sub_004F20B4(Val)
  else
    LibMaterial := nil;
  FShareLibMaterialName := Val;
  if LibMaterial <> FShareLibMaterial then
    FShareLibMaterial := LibMaterial;
end;

{ 0x88D00C }
procedure TOSWBaseSpritePFXManager.SetShareLibMaterial(const Val: TOSWLibMaterial);
begin
  if FShareMaterialLibrary = nil then Exit;
  if Val = FShareLibMaterial then Exit;
  FShareLibMaterial := Val;
  if FShareLibMaterial <> nil then
    FShareLibMaterialName := FShareLibMaterial.Name
  else
    FShareLibMaterialName := '';
end;

{ 0x88D04C }
procedure TOSWBaseSpritePFXManager.BindTexture(var rci: TRenderContextInfo);
var
  Bmp32: TOSWBitmap32;
  TexFormat, W, H: Integer;
begin
  if FShareLibMaterial <> nil then
    TOSWStateCache(rci.GLStates).Sub_0088F8A8(0, GL_TEXTURE_2D, LongInt(FShareLibMaterial.Material.Texture.Handle))
  else if FShareSprites <> nil then
    FShareSprites.BindTexture(rci)
  else if FTexHandle.Handle = 0 then
  begin
    FTexHandle.Sub_004C06C0; { AllocateHandle }
    glBindTexture(GL_TEXTURE_2D, FTexHandle.Handle);
    glHint(GL_PERSPECTIVE_CORRECTION_HINT, GL_NICEST);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 4);
    glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
    glPixelStorei(GL_UNPACK_SKIP_ROWS, 0);
    glPixelStorei(GL_UNPACK_SKIP_PIXELS, 0);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR_MIPMAP_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    Bmp32 := TOSWBitmap32.Create;
    try
      TexFormat := GL_RGBA;
      PrepareImage(Bmp32, TexFormat);
      W := Bmp32.Width;
      H := Bmp32.Height;
      Bmp32.Sub_004C29A4(GL_TEXTURE_2D, miLinearMipmapLinear, TexFormat, W, H);
    finally
      Bmp32.Free;
    end;
  end
  else
    TOSWStateCache(rci.GLStates).Sub_0088F8A8(0, GL_TEXTURE_2D, LongInt(FTexHandle.Handle));
end;

{ 0x88D1C0 }
function TOSWBaseSpritePFXManager.TexturingMode: Cardinal;
begin
  Result := GL_TEXTURE_2D;
end;

{ 0x88D1C8 }
procedure TOSWBaseSpritePFXManager.InitializeRendering(var rci: TRenderContextInfo);
var
  I: Integer;
  Matrix: TMatrix;
  S, C, W, H: Single;
begin
  inherited InitializeRendering(rci);
  glGetFloatv(GL_MODELVIEW_MATRIX, @Matrix);
  W := Sqrt(FAspectRatio) * FParticleSize;
  H := Sqr(FParticleSize) / W;
  for I := 0 to 2 do
  begin
    Fvx[I] := Matrix[I][0] * W;
    Fvy[I] := Matrix[I][1] * H;
    Fvz[I] := Matrix[I][2];
  end;
  FVertices := TAffineVectorList.Create;
  for I := 0 to 3 do
  begin
    Sub_004A6634(I * cPIdiv2 + cPIdiv4, S, C);
    FVertices.Sub_004A9C10(Sub_004A27D0(Fvx, Fvy, C, S));
  end;
  if FRotation <> 0 then
  begin
    Matrix := Sub_004A3F34(Fvz, -FRotation);
    FVertices.Sub_004A9F20(Matrix);
  end;
  FVertBuf := TAffineVectorList.Create;
  FVertBuf.Sub_004A95B4(FVertices.Count);
end;

{ 0x88D31C }
procedure TOSWBaseSpritePFXManager.BeginParticles(var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  if FNoFog then
  begin
    FFogSaved := cStFog in States.States;
    States.Sub_0088F148(cStFog);
    Inc(rci.fogDisabledCounter);
  end;
  if not FZTest then
  begin
    FDepthTestSaved := cStDepthTest in States.States;
    if FDepthTestSaved then
      States.Sub_0088EFE8(cStDepthTest);
  end;
  BindTexture(rci);
  if ColorMode = scmNone then
    glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_REPLACE)
  else
    glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
  ApplyBlendingMode(rci);
  if ColorMode <> scmFade then
    glBegin(GL_QUADS);
end;

{ 0x88D440 }
procedure TOSWBaseSpritePFXManager.RenderParticle(var rci: TRenderContextInfo; AParticle: TOSWParticle);
var
  LifeTime, SizeScale: Single;
  Inner, Outer: TVector;
  Pos: TAffineVector;
  VertexList: PAffineVectorArray;
  I: Integer;
  TCS: PTexCoordsSet;
  SPT: TSpritesPerTexture;

  procedure IssueVertices;  { 0x88D3C8 }
  begin
    glTexCoord2fv(@TCS^[0]); glVertex3fv(@VertexList^[0]);
    glTexCoord2fv(@TCS^[1]); glVertex3fv(@VertexList^[1]);
    glTexCoord2fv(@TCS^[2]); glVertex3fv(@VertexList^[2]);
    glTexCoord2fv(@TCS^[3]); glVertex3fv(@VertexList^[3]);
  end;

begin
  LifeTime := FCurrentTime - AParticle.FCreationTime;
  if Assigned(FShareSprites) then
    SPT := FShareSprites.FSpritesPerTexture
  else
    SPT := FSpritesPerTexture;
  case SPT of
    sptFour: TCS := @cTexCoordsSets[AParticle.FID and 3];
  else
    TCS := @cBaseTexCoordsSet;
  end;
  Pos := AParticle.FPosition;
  VertexList := FVertBuf.List;
  SizeScale := 1;
  { copy the vertices }
  for I := 0 to FVertBuf.Count - 1 do
    VertexList^[I] := FVertices.Sub_004A9D98(I);
  { rotate the vertices }
  if FLifeRotations or (AParticle.FRotation <> 0) then
    RotateVertexBuf(FVertBuf, LifeTime, Sub_004A215C(rci.cameraDirection), AParticle.FRotation);
  { scale and translate the vertices }
  if FLifeScaling or (AParticle.FEffectScale <> 1) then
  begin
    if FLifeScaling and ComputeSizeScale(LifeTime, SizeScale) then
      SizeScale := SizeScale * AParticle.FEffectScale
    else
      SizeScale := AParticle.FEffectScale;
    for I := 0 to FVertBuf.Count - 1 do
      VertexList^[I] := Sub_004A27D0(VertexList^[I], Pos, SizeScale, 1);
  end
  else
    FVertBuf.Translate(Pos);
  case ColorMode of
    scmFade:
      begin
        ComputeColors(LifeTime, Inner, Outer);
        glBegin(GL_TRIANGLE_FAN);
        glColor4fv(@Inner);
        glTexCoord2f((TCS^[0].S + TCS^[2].S) * 0.5, (TCS^[0].T + TCS^[2].T) * 0.5);
        glVertex3fv(@Pos);
        glColor4fv(@Outer);
        IssueVertices;
        glTexCoord2fv(@TCS^[0]);
        glVertex3fv(@VertexList^[0]);
        glEnd;
      end;
    scmInner:
      begin
        ComputeInnerColor(LifeTime, Inner);
        glColor4fv(@Inner);
        IssueVertices;
      end;
    scmOuter:
      begin
        ComputeOuterColor(LifeTime, Outer);
        glColor4fv(@Outer);
        IssueVertices;
      end;
    scmNone:
      IssueVertices;
  end;
end;

{ 0x88D6F0 }
procedure TOSWBaseSpritePFXManager.EndParticles(var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  if ColorMode <> scmFade then
    glEnd;
  UnapplyBlendingMode(rci);
  if (not FZTest) and FDepthTestSaved then
    States.Sub_0088EF90(cStDepthTest);
  if FNoFog then
  begin
    States.Sub_0088F0E0(cStFog, FFogSaved);
    Dec(rci.fogDisabledCounter);
  end;
end;

{ 0x88D73C }
procedure TOSWBaseSpritePFXManager.FinalizeRendering(var rci: TRenderContextInfo);
begin
  FVertBuf.Free;
  FVertices.Free;
  inherited FinalizeRendering(rci);
end;

initialization
  { 0x88D820 }
  RegisterOSWCollectionItemClass(TOSWSourcePFXEffect);

finalization
  { 0x88D764 }
  UnregisterOSWCollectionItemClass(TOSWSourcePFXEffect);

end.
