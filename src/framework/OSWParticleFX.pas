unit OSWParticleFX;

interface

uses OSWVectorTypes, OSWPersistentClasses, OSWContext, OSWCadencer, OSWMisc, OSWScene, Classes, OSWCollection, OSWTexture, OSWGeometry, OSWSerializer, SysUtils, OSWState, OSWVectorLists, OSWGraphics;

type
  TOSWParticleFXManager = class;
  TOSWParticleFXRenderer = class;
  TOSWParticleFXEffect = class;

  TSpriteTexCoords = array[0..3] of TVector2f;
  PSpriteTexCoords = ^TSpriteTexCoords;

  TOSWParticle = class(TPersistentObject) // @size $3C
  public
    ID: Integer; // @offset $08
    Tag: Integer; // @offset $0C
    Manager: TOSWParticleFXManager; // @offset $10
    Position: TAffineVector; // @offset $14
    Velocity: TAffineVector; // @offset $20
    Rotation: Single; // @offset $2C
    CreationTime: Double; // @offset $30
    EffectScale: Single; // @offset $38
    constructor Create; override; // @addr $888CD8 @slot $0C
    destructor Destroy; override; // @addr $888D14
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $888D3C @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $888D94 @slot $24
  end;

  TOSWParticleClass = class of TOSWParticle;
  TOSWParticleArray = array[0..134217727] of TOSWParticle;
  POSWParticleArray = ^TOSWParticleArray;

  TOSWParticleList = class(TPersistentObject) // @size $14
  public
    function GetItems(Index: Integer): TOSWParticle; // @unbound
    procedure SetItems(Index: Integer; Value: TOSWParticle); // @unbound
    procedure RemoveAndFreeItem(Item: TOSWParticle); // @unbound
    function IndexOfItem(Item: TOSWParticle): Integer; // @unbound
    property Items[Index: Integer]: TOSWParticle read GetItems write SetItems; default;
    procedure Pack; // @addr $888F24
    function AddItem(Item: TOSWParticle): Integer; // @addr $888F08
    function ItemCount: Integer; // @addr $888F00
    procedure AfterItemCreated(Sender: TObject); // @addr $888EE4
  public
    Owner: TOSWParticleFXManager; // @offset $08
    FItemList: TPersistentObjectList; // @offset $0C
    FDirectList: POSWParticleArray; // @offset $10
    constructor Create; override; // @addr $888DF4 @slot $0C
    destructor Destroy; override; // @addr $888E48
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $888E78 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $888EA0 @slot $24
  end;

  TPFXCreateParticleEvent = procedure(Sender: TObject; aparticle: TOSWParticle) of object;

  TOSWParticleFXManager = class(TOSWCadencedComponent) // @size $64
  public
    procedure CreateParticles(Count: Integer); // @unbound
    procedure SetParticles(Value: TOSWParticleList); // @addr $8890D8
    procedure UnregisterUser(Effect: TOSWParticleFXEffect); // @addr $889288
    procedure RegisterUser(Effect: TOSWParticleFXEffect); // @addr $889268
    destructor Destroy; override; // @addr $888FB0
    constructor Create(AOwner: TComponent); override; // @addr $888F3C @slot $2C
  public
    FBlendingMode: TBlendingMode; // @offset $34
    FRenderer: TOSWParticleFXRenderer; // @offset $38
    FParticles: TOSWParticleList; // @offset $3C
    FNextID: Integer; // @offset $40
    FOnCreateParticle: TPFXCreateParticleEvent; // @offset $48
    FAutoFreeWhenEmpty: Boolean; // @offset $50
    FUsers: TList; // @offset $54
    LibManagerName: AnsiString; // @offset $58
    FZTest: Boolean; // @offset $5C
    FPreviousZTest: ByteBool; // @offset $5D
    FZSort: Boolean; // @offset $5E
    FNoFog: Boolean; // @offset $5F
    FFogWasEnabled: Boolean; // @offset $60
    procedure ApplyBlendingMode(var RCI: TRenderContextInfo); // @addr $8890F0
    procedure UnApplyBlendingMode(var RCI: TRenderContextInfo); // @addr $8891AC
    function TexturingMode: Cardinal; virtual; abstract; // @slot $38
    procedure InitializeRendering(var RCI: TRenderContextInfo); dynamic; abstract; // @dmt -17
    procedure BeginParticles(var RCI: TRenderContextInfo); virtual; abstract; // @slot $3C
    procedure RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle); virtual; abstract; // @slot $40
    procedure EndParticles(var RCI: TRenderContextInfo); virtual; abstract; // @slot $44
    procedure FinalizeRendering(var RCI: TRenderContextInfo); dynamic; abstract; // @dmt -18
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $889030 @slot $30
    procedure NotifyChange(Sender: TObject); override; // @addr $88901C @slot $34
    class function ParticlesClass: TOSWParticleClass; virtual; // @addr $889058 @slot $48
    function CreateParticle: TOSWParticle; virtual; // @addr $889060 @slot $4C
    function ParticleCount: Integer; virtual; // @addr $8890E4 @slot $50
    procedure SetRenderer(Value: TOSWParticleFXRenderer); // @addr $8890AC
  published
    property Renderer: TOSWParticleFXRenderer read FRenderer write SetRenderer;
    property OnCreateParticle: TPFXCreateParticleEvent read FOnCreateParticle write FOnCreateParticle;
    property Cadencer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
    property ZTest: Boolean read FZTest write FZTest default True;
    property ZSort: Boolean read FZSort write FZSort default True;
    property NoFog: Boolean read FNoFog write FNoFog default False;
  end;

  TOSWParticleFXEffect = class(TOSWObjectPostEffect) // @size $18
  public
    procedure ManagerNotification(Manager: TOSWParticleFXManager; Operation: TOperation); // @addr $889394
  public
    FManager: TOSWParticleFXManager; // @offset $10
    FEffectScale: Single; // @offset $14
    {$IFDEF FPC}
    FUserListIndex: Integer;
    {$ENDIF}
    procedure SetEffectScale(Value: Single); // @addr $889384
    procedure SetManager(Value: TOSWParticleFXManager); // @addr $88935C
    destructor Destroy; override; // @addr $8892D0
    procedure Loaded; override; // @addr $889354 @slot $18
    constructor Create(AOwner: TOSWCollection); override; // @addr $889294 @slot $1C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $889300 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $889330 @slot $14
  published
    property Manager: TOSWParticleFXManager read FManager write SetManager;
    property EffectScale: Single read FEffectScale write SetEffectScale;
  end;

  TParticleReference = record // @size $08
    Item: TOSWParticle; // @offset $00
    Depth: Integer; // @offset $04
  end;
  PParticleReference = ^TParticleReference;
  TParticleReferences = array[0..67108863] of TParticleReference;
  PParticleReferences = ^TParticleReferences;
  TParticleOrder = array[0..134217727] of PParticleReference;
  PParticleOrder = ^TParticleOrder;

  TPFXRegion = packed record // @size $10
    Count: Integer; // @offset $00
    Capacity: Integer; // @offset $04
    References: PParticleReferences; // @offset $08
    Order: PParticleOrder; // @offset $0C
  end;
  PPFXRegion = ^TPFXRegion;

  TPFXSortAccuracy = (saLow, saOneTenth, saOneThird, saOneHalf, saHigh); // @size $01
  TOSWParticleFXRenderer = class(TOSWBaseSceneObject) // @size $8C0
  public
    procedure UnregisterManager(Manager: TOSWParticleFXManager); // @addr $88948C
    procedure RegisterManager(Manager: TOSWParticleFXManager); // @addr $889480
    constructor Create(AOwner: TComponent); override; // @addr $8893A8 @slot $2C
    destructor Destroy; override; // @addr $88941C
    procedure UnregisterAll; // @addr $889498
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $8895B8 @slot $90
    function StoreZMaxDistance: Boolean; // @addr $889CF8
  public
    FManagers: TList; // @offset $A0
    FLastSortTime: Double; // @offset $A8
    FLastParticleCount: Integer; // @offset $B0
    FZWrite: Boolean; // @offset $B4
    FZTest: Boolean; // @offset $B5
    FZCull: Boolean; // @offset $B6
    FZSortAccuracy: TPFXSortAccuracy; // @offset $B7
    FZMaxDistance: Single; // @offset $B8
    FBlendingMode: TBlendingMode; // @offset $BC
    FRegions: array[0..127] of TPFXRegion; // @offset $BD
  published
    property ZWrite: Boolean read FZWrite write FZWrite default False;
    property ZTest: Boolean read FZTest write FZTest default True;
    property ZCull: Boolean read FZCull write FZCull default True;
    property ZSortAccuracy: TPFXSortAccuracy read FZSortAccuracy write FZSortAccuracy default saHigh;
    property ZMaxDistance: Single read FZMaxDistance write FZMaxDistance stored StoreZMaxDistance;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode default bmAdditive;
    property Visible;
  end;

  TOSWSourcePFXVelocityMode = (svmAbsolute, svmRelative); // @size $01
  TOSWSourcePFXPositionMode = (spmAbsoluteOffset, spmRelative); // @size $01
  TOSWSourcePFXDispersionMode = (sdmFast, sdmIsotropic); // @size $01
  TOSWSourcePFXProgressMode = (spmBurst, spmRingExp, spmIsoExp); // @size $01
  TOSWSourcePFXEffect = class(TOSWParticleFXEffect) // @size $5C
  public
    FInitialVelocity: TOSWCoordinates; // @offset $18
    FInitialPosition: TOSWCoordinates; // @offset $1C
    FPositionDispersionRange: TOSWCoordinates; // @offset $20
    FVelocityDispersion: Single; // @offset $24
    FPositionDispersion: Single; // @offset $28
    FParticleInterval: Single; // @offset $2C
    FVelocityMode: TOSWSourcePFXVelocityMode; // @offset $30
    FPositionMode: TOSWSourcePFXPositionMode; // @offset $31
    FDispersionMode: TOSWSourcePFXDispersionMode; // @offset $32
    FEnabled: Boolean; // @offset $33
    FDisabledIfOwnerInvisible: Boolean; // @offset $34
    FTimeRemainder: Double; // @offset $38
    FRotationDispersion: Single; // @offset $40
    FLifeTime: Single; // @offset $44
    FProgressMode: TOSWSourcePFXProgressMode; // @offset $48
    FMinExpInitSpeed: Single; // @offset $4C
    FMaxExpInitSpeed: Single; // @offset $50
    FExpNumbParticles: Integer; // @offset $54
    FSleepTime: Single; // @offset $58
    destructor Destroy; override; // @addr $889DE4
    procedure SetInitialVelocity(const Value: TOSWCoordinates); // @addr $88A1F8
    procedure SetInitialPosition(const Value: TOSWCoordinates); // @addr $88A204
    procedure SetPositionDispersionRange(const Value: TOSWCoordinates); // @addr $88A210
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $88A260 @slot $34
    function ParticleAbsoluteInitialPos: TAffineVector; // @addr $88A394 @ida "void __usercall $name(TOSWSourcePFXEffect *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure IsotropicExplosion(Time: Double; MinSpeed, MaxSpeed: Single; Count: Integer); // @addr $88A56C
    procedure SetParticleInterval(Value: Single); // @addr $88A21C
    procedure AssignData(Source: TPersistent); // @addr $889E24
    procedure Assign(Source: TPersistent); override; // @addr $889EE4 @slot $08
    constructor Create(AOwner: TOSWCollection); override; // @addr $889D14 @slot $1C
    procedure Burst(Time: Double; Count: Integer); // @addr $88A3F4
    procedure RingExplosion(Time: Double; MinSpeed, MaxSpeed: Single; Count: Integer); overload; // @addr $88A694
    procedure RingExplosion(Time: Double; MinSpeed, MaxSpeed: Single; const RingX, RingY: TAffineVector; Count: Integer); overload; // @addr $88A82C @identity RingExplosionOriented
    procedure WriteToFiler(Writer: TWriter); override; // @addr $889F7C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $88A090 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $889F1C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $889F44 @slot $24
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $88A978 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $88A9E4 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $88AA20 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $88ABEC @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $88AD10 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $88AD6C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $88AE14 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $88AE80 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $88AEC0 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $88B090 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $88B174 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $88B1EC @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $88B2A8 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $88BA60 @slot $6C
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

  TOSWDynamicPFXManager = class(TOSWParticleFXManager) // @size $84
  public
    function MaxParticleAge: Single; dynamic; abstract; // @dmt -19
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $88C3E4 @slot $30
    procedure SetAcceleration(Value: TOSWCoordinates); // @addr $88C4FC
    destructor Destroy; override; // @addr $88C3B4
    constructor Create(AOwner: TComponent); override; // @addr $88C35C @slot $2C
  public
    FAcceleration: TOSWCoordinates; // @offset $68
    FFriction: Single; // @offset $6C
    FCurrentTime: Double; // @offset $70
    FRotationCenter: TAffineVector; // @offset $78
  published
    property Acceleration: TOSWCoordinates read FAcceleration write SetAcceleration;
    property Friction: Single read FFriction write FFriction;
  end;

  TPFXLifeColor = class(TCollectionItem) // @size $2C
  public
    procedure SetRotateAngle(Value: Single); // @addr $88C1A8
    procedure SetSizeScale(Value: Single); // @addr $88C178
    procedure SetLifeTime(Value: Single); // @addr $88C134
    procedure SetColorOuter(Value: TOSWColor); // @addr $88C128
    procedure SetColorInner(Value: TOSWColor); // @addr $88C11C
  public
    FColorInner: TOSWColor; // @offset $0C
    FColorOuter: TOSWColor; // @offset $10
    FLifeTime: Single; // @offset $14
    FInvLifeTime: Single; // @offset $18
    FIntervalRatio: Single; // @offset $1C
    FSizeScale: Single; // @offset $20
    FDoScale: Boolean; // @offset $24
    FDoRotate: Boolean; // @offset $25
    FRotateAngle: Single; // @offset $28
    constructor Create(Collection: TCollection); override; // @addr $88BEB0 @slot $1C
    destructor Destroy; override; // @addr $88BF38
    procedure Assign(Source: TPersistent); override; // @addr $88BF70 @slot $08
    function GetDisplayName: AnsiString; override; // @addr $88BFBC @slot $0C
  published
    property ColorInner: TOSWColor read FColorInner write SetColorInner;
    property ColorOuter: TOSWColor read FColorOuter write SetColorOuter;
    property LifeTime: Single read FLifeTime write SetLifeTime;
    property SizeScale: Single read FSizeScale write SetSizeScale;
    property RotateAngle: Single read FRotateAngle write SetRotateAngle;
  end;

  TPFXLifeColors = class(TOwnedCollection) // @size $1C
  public
    procedure PrepareIntervalRatios; // @addr $88C304
    function ScalingDefined: Boolean; // @addr $88C2C4
    function RotationsDefined: Boolean; // @addr $88C284
    function MaxLifeTime: Double; // @addr $88C240
    function Add: TPFXLifeColor; // @addr $88C228
    constructor Create(AOwner: TPersistent); // @addr $88C1D8
    function GetItems(Index: Integer): TPFXLifeColor; // @addr $88C214
    procedure SetItems(Index: Integer; const Value: TPFXLifeColor); // @unbound
    function FindItemID(ID: Integer): TPFXLifeColor; // @unbound
    property Items[Index: Integer]: TPFXLifeColor read GetItems write SetItems; default;
  end;

  TOSWLifeColoredPFXManager = class(TOSWDynamicPFXManager) // @size $B4
  public
    procedure RotateVertexBuf(Buffer: TAffineVectorList; LifeTime: Single; const Axis: TAffineVector; Rotation: Single); // @addr $88CDC4
    function ComputeRotateAngle(var LifeTime: Single; var RotateAngle: Single): Boolean; // @addr $88CCA0
    function ComputeSizeScale(var LifeTime: Single; var SizeScale: Single): Boolean; // @addr $88CB9C
    procedure ComputeOuterColor(var LifeTime: Single; var Outer: TVector); // @addr $88CA60
    procedure ComputeInnerColor(var LifeTime: Single; var Inner: TVector); // @addr $88C92C
    procedure ComputeColors(var LifeTime: Single; var Inner, Outer: TVector); // @addr $88C730
    procedure InitializeRendering(var RCI: TRenderContextInfo); override; // @addr $88C634 @dmt -17
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override; // @addr $88C708 @dmt -18
    function MaxParticleAge: Single; override; // @addr $88C714 @dmt -19
    procedure SetLifeColors(Value: TPFXLifeColors); // @addr $88C624
    procedure SetColorOuter(Value: TOSWColor); // @addr $88C618
    procedure SetColorInner(Value: TOSWColor); // @addr $88C60C
    destructor Destroy; override; // @addr $88C5C4
    constructor Create(AOwner: TComponent); override; // @addr $88C508 @slot $2C
  public
    FLifeColors: TPFXLifeColors; // @offset $88
    FLifeColorsLookup: TList; // @offset $8C
    FLifeRotations: Boolean; // @offset $90
    FLifeScalings: Boolean; // @offset $91
    FColorInner: TOSWColor; // @offset $94
    FColorOuter: TOSWColor; // @offset $98
    FParticleSize: Single; // @offset $9C
    FMixLSDiff0: Boolean; // @offset $A0
    FMixLSDiff0Factor: Single; // @offset $A4
    FLightDiffuse: TAffineVector; // @offset $A8
    property ColorInner: TOSWColor read FColorInner write SetColorInner;
    property ColorOuter: TOSWColor read FColorOuter write SetColorOuter;
    property ParticleSize: Single read FParticleSize write FParticleSize;
    property LifeColors: TPFXLifeColors read FLifeColors write SetLifeColors;
  published
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode default bmAdditive;
  end;

  TPFXDirectRenderEvent = procedure(Sender: TObject; Particle: TOSWParticle; var RCI: TRenderContextInfo) of object;
  TPFXProgressEvent = procedure(Sender: TObject; const Times: TProgressTimes; var DefaultProgress: Boolean) of object;
  TPFXParticleProgress = procedure(Sender: TObject; const Times: TProgressTimes; Particle: TOSWParticle; var KillParticle: Boolean) of object;
  TPFXGetParticleCountEvent = function(Sender: TObject): Integer of object;

  TOSWCustomPFXManager = class(TOSWLifeColoredPFXManager) // @size $F8
  private
    FOnInitializeRendering: TDirectRenderEvent; // @offset $B8
    FOnBeginParticles: TDirectRenderEvent; // @offset $C0
    FOnRenderParticle: TPFXDirectRenderEvent; // @offset $C8
    FOnEndParticles: TDirectRenderEvent; // @offset $D0
    FOnFinalizeRendering: TDirectRenderEvent; // @offset $D8
    FOnProgress: TPFXProgressEvent; // @offset $E0
    FOnParticleProgress: TPFXParticleProgress; // @offset $E8
    FOnGetParticleCountEvent: TPFXGetParticleCountEvent; // @offset $F0
  public
    function TexturingMode: Cardinal; override; // @unbound @slot $38
    procedure InitializeRendering(var RCI: TRenderContextInfo); override; // @unbound
    procedure BeginParticles(var RCI: TRenderContextInfo); override; // @unbound @slot $3C
    procedure RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle); override; // @unbound @slot $40
    procedure EndParticles(var RCI: TRenderContextInfo); override; // @unbound @slot $44
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override; // @unbound
    procedure DoProgress(const Times: TProgressTimes); override; // @unbound @slot $30
    function ParticleCount: Integer; override; // @unbound @slot $50
  published
    property OnInitializeRendering: TDirectRenderEvent read FOnInitializeRendering write FOnInitializeRendering;
    property OnBeginParticles: TDirectRenderEvent read FOnBeginParticles write FOnBeginParticles;
    property OnRenderParticle: TPFXDirectRenderEvent read FOnRenderParticle write FOnRenderParticle;
    property OnEndParticles: TDirectRenderEvent read FOnEndParticles write FOnEndParticles;
    property OnFinalizeRendering: TDirectRenderEvent read FOnFinalizeRendering write FOnFinalizeRendering;
    property OnProgress: TPFXProgressEvent read FOnProgress write FOnProgress;
    property OnParticleProgress: TPFXParticleProgress read FOnParticleProgress write FOnParticleProgress;
    property OnGetParticleCountEvent: TPFXGetParticleCountEvent read FOnGetParticleCountEvent write FOnGetParticleCountEvent;
    property ParticleSize;
    property ColorInner;
    property ColorOuter;
    property LifeColors;
  end;

  TOSWPolygonPFXManager = class(TOSWLifeColoredPFXManager) // @size $DC
  private
    FNbSides: Integer; // @offset $B8
    FViewRight: TAffineVector; // @offset $BC
    FViewUp: TAffineVector; // @offset $C8
    FVertices: TAffineVectorList; // @offset $D4
    FVertexBuffer: TAffineVectorList; // @offset $D8
    procedure SetNbSides(const Value: Integer); // @unbound
  public
    function TexturingMode: Cardinal; override; // @unbound @slot $38
    procedure InitializeRendering(var RCI: TRenderContextInfo); override; // @unbound
    procedure BeginParticles(var RCI: TRenderContextInfo); override; // @unbound @slot $3C
    procedure RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle); override; // @unbound @slot $40
    procedure EndParticles(var RCI: TRenderContextInfo); override; // @unbound @slot $44
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override; // @unbound
    constructor Create(AOwner: TComponent); override; // @unbound @slot $2C
    destructor Destroy; override; // @unbound
    procedure Assign(Source: TPersistent); override; // @unbound @slot $08
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property NbSides: Integer read FNbSides write SetNbSides default 6;
    property ParticleSize;
    property ColorInner;
    property ColorOuter;
    property LifeColors;
  end;

  TSpriteColorMode = (scmFade, scmInner, scmOuter, scmNone); // @size $01
  TSpritesPerTexture = (sptOne, sptFour); // @size $01
  TOSWBaseSpritePFXManager = class(TOSWLifeColoredPFXManager) // @size $104
  public
    procedure SetShareSprites(const Value: TOSWBaseSpritePFXManager); // @unbound
    function StoreAspectRatio: Boolean; // @addr $88CF60
    destructor Destroy; override; // @addr $88CEA8
    procedure SetShareLibMaterial(const Value: TOSWLibMaterial); // @addr $88D00C
    procedure SetColorMode(const Value: TSpriteColorMode); // @addr $88CF08
  public
    FTextureHandle: TOSWTextureHandle; // @offset $B8
    FViewRight: TAffineVector; // @offset $BC
    FViewUp: TAffineVector; // @offset $C8
    FViewDirection: TAffineVector; // @offset $D4
    FVertices: TAffineVectorList; // @offset $E0
    FVertexBuffer: TAffineVectorList; // @offset $E4
    procedure BindTexture(var RCI: TRenderContextInfo); // @addr $88D04C
    function TexturingMode: Cardinal; override; // @addr $88D1C0 @slot $38
    procedure BeginParticles(var RCI: TRenderContextInfo); override; // @addr $88D31C @slot $3C
    procedure RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle); override; // @addr $88D440 @slot $40
    procedure EndParticles(var RCI: TRenderContextInfo); override; // @addr $88D6F0 @slot $44
    procedure InitializeRendering(var RCI: TRenderContextInfo); override; // @addr $88D1C8 @dmt -17
    procedure FinalizeRendering(var RCI: TRenderContextInfo); override; // @addr $88D73C @dmt -18
    procedure PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer); virtual; abstract; // @slot $54
  public
    FAspectRatio: Single; // @offset $E8
    FRotation: Single; // @offset $EC
    FShareSprites: TOSWBaseSpritePFXManager; // @offset $F0
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $F4
    FShareLibMaterialName: AnsiString; // @offset $F8
    constructor Create(AOwner: TComponent); override; // @addr $88CE30 @slot $2C
    procedure SetSpritesPerTexture(const Value: TSpritesPerTexture); virtual; // @addr $88CEE0 @slot $58
  public
    FShareLibMaterial: TOSWLibMaterial; // @offset $FC
    FSpritesPerTexture: TSpritesPerTexture; // @offset $100
    FColorMode: TSpriteColorMode; // @offset $101
    procedure SetAspectRatio(Value: Single); // @addr $88CF24
    procedure SetRotation(Value: Single); // @addr $88CF7C
    procedure SetShareLibMaterialName(const Value: AnsiString); // @addr $88CFCC
    procedure SetShareMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $88CFA4
    property ColorMode: TSpriteColorMode read FColorMode write SetColorMode;
    property SpritesPerTexture: TSpritesPerTexture read FSpritesPerTexture write SetSpritesPerTexture;
  published
    property AspectRatio: Single read FAspectRatio write SetAspectRatio stored StoreAspectRatio;
    property Rotation: Single read FRotation write SetRotation;
    property ShareSprites: TOSWBaseSpritePFXManager read FShareSprites write FShareSprites;
    property ShareMaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetShareMaterialLibrary;
    property ShareLibMaterialName: AnsiString read FShareLibMaterialName write SetShareLibMaterialName;
    property ShareLibMaterial: TOSWLibMaterial read FShareLibMaterial write SetShareLibMaterial;
  end;

  TPFXPrepareTextureImageEvent = procedure(Sender: TObject; Bitmap: TOSWBitmap32; var Format: Integer) of object;

  TOSWCustomSpritePFXManager = class(TOSWBaseSpritePFXManager) // @size $110
  private
    FOnPrepareTextureImage: TPFXPrepareTextureImageEvent; // @offset $108
  public
    constructor Create(AOwner: TComponent); override; // @unbound @slot $2C
    destructor Destroy; override; // @unbound
    procedure PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer); override; // @unbound @slot $54
  published
    property OnPrepareTextureImage: TPFXPrepareTextureImageEvent read FOnPrepareTextureImage write FOnPrepareTextureImage;
    property ColorMode default scmInner;
    property SpritesPerTexture default sptOne;
    property ParticleSize;
    property ColorInner;
    property ColorOuter;
    property LifeColors;
  end;

  TOSWPointLightPFXManager = class(TOSWBaseSpritePFXManager) // @size $10C
  private
    FTexMapSize: Integer; // @offset $108
    procedure SetTexMapSize(const Value: Integer); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound @slot $2C
    destructor Destroy; override; // @unbound
    procedure PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer); override; // @unbound @slot $54
  published
    property TexMapSize: Integer read FTexMapSize write SetTexMapSize default 5;
    property ColorMode default scmInner;
    property ParticleSize;
    property ColorInner;
    property ColorOuter;
    property LifeColors;
  end;

function GetOrCreateSourcePFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWSourcePFXEffect; // @addr $888994

function GetSourcePFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWSourcePFXEffect; // @addr $888A38

const
  cTSpriteColorMode: array[TSpriteColorMode] of AnsiString = ('scmFade', 'scmInner', 'scmOuter', 'scmNone'); // @addr $8FAF7C @indirect $8FBC40
  cTSpritesPerTexture: array[TSpritesPerTexture] of AnsiString = ('sptOne', 'sptFour'); // @addr $8FAF8C @indirect $8FC288

const
  cSourcePFXVelocityMode: array[TOSWSourcePFXVelocityMode] of AnsiString = ('svmAbsolute', 'svmRelative'); // @addr $8FAF94

const
  cSourcePFXDispersionMode: array[TOSWSourcePFXDispersionMode] of AnsiString = ('sdmFast', 'sdmIsotropic'); // @addr $8FAF9C

const
  cSourcePFXProgressMode: array[TOSWSourcePFXProgressMode] of AnsiString = ('spmBurst', 'spmRingExp', 'spmIsoExp'); // @addr $8FAFA4

const
  cSourcePFXPositionMode: array[TOSWSourcePFXPositionMode] of AnsiString = ('spmAbsoluteOffset', 'spmRelative'); // @addr $8FAFB0

function StringToSourcePFXVelocityMode(const Value: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode; // @addr $888A9C

function StringToSourcePFXDispersionMode(const Value: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode; // @addr $888AEC

function StringToSourcePFXProgressMode(const Value: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode; // @addr $888B3C

function StringToSourcePFXPositionMode(const Value: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode; // @addr $888B8C

function SourcePFXVelocityModeToString(Value: TOSWSourcePFXVelocityMode): AnsiString; // @addr $888AD0

function SourcePFXDispersionModeToString(Value: TOSWSourcePFXDispersionMode): AnsiString; // @addr $888B20

function SourcePFXProgressModeToString(Value: TOSWSourcePFXProgressMode): AnsiString; // @addr $888B70

function SourcePFXPositionModeToString(Value: TOSWSourcePFXPositionMode): AnsiString; // @addr $888BC0

procedure RndVector(const Dispersion: TOSWSourcePFXDispersionMode; var Vector: TAffineVector; var Amount: Single; Range: TOSWCoordinates); // @addr $888BDC

implementation

uses OSWCrossPlatform, XParticleFX, OSWOpenGL, OSWXOpenGL;

const
  SpriteTexCoords: TSpriteTexCoords =
    ((1, 1), (0, 1), (0, 0), (1, 0)); // @addr $8FAFB8
  SpriteAtlasTexCoords: array[0..3] of TSpriteTexCoords =
    (((1, 1), (0.5, 1), (0.5, 0.5), (1, 0.5)),
     ((0.5, 1), (0, 1), (0, 0.5), (0.5, 0.5)),
     ((1, 0.5), (0.5, 0.5), (0.5, 0), (1, 0)),
     ((0.5, 0.5), (0, 0.5), (0, 0), (0.5, 0))); // @addr $8FAFD8


{ @routine $888994 GetOrCreateSourcePFX }
function GetOrCreateSourcePFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWSourcePFXEffect;
var
  Effects: TOSWObjectEffects;
  Index: Integer;
begin
  Effects := Owner.Effects;
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWSourcePFXEffect);
    if Index >= 0 then
      Result := TOSWSourcePFXEffect(Effects.GetItems(Index))
    else
      Result := TOSWSourcePFXEffect.Create(Owner.Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWSourcePFXEffect);
    if Index >= 0 then
      Result := Effects.GetItems(Index) as TOSWSourcePFXEffect
    else
    begin
      Result := TOSWSourcePFXEffect.Create(Owner.Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $888994 }

{ @routine $888A38 GetSourcePFX }
function GetSourcePFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWSourcePFXEffect;
var
  Effects: TOSWObjectEffects;
  Index: Integer;
begin
  Effects := Owner.Effects;
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWSourcePFXEffect);
    if Index >= 0 then Result := TOSWSourcePFXEffect(Effects.GetItems(Index))
    else Result := nil;
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWSourcePFXEffect);
    if Index >= 0 then Result := Effects.GetItems(Index) as TOSWSourcePFXEffect
    else Result := nil;
  end;
end;
{ @end $888A38 }

{ @routine $888A9C StringToSourcePFXVelocityMode }
function StringToSourcePFXVelocityMode(const Value: AnsiString; Default: TOSWSourcePFXVelocityMode): TOSWSourcePFXVelocityMode;
var
  I: TOSWSourcePFXVelocityMode;
begin
  Result := Default;
  for I := Low(cSourcePFXVelocityMode) to High(cSourcePFXVelocityMode) do
    if SameText(Value, cSourcePFXVelocityMode[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $888A9C }

{ @routine $888AD0 SourcePFXVelocityModeToString }
function SourcePFXVelocityModeToString(Value: TOSWSourcePFXVelocityMode): AnsiString;
begin
  Result := cSourcePFXVelocityMode[Value];
end;
{ @end $888AD0 }

{ @routine $888AEC StringToSourcePFXDispersionMode }
function StringToSourcePFXDispersionMode(const Value: AnsiString; Default: TOSWSourcePFXDispersionMode): TOSWSourcePFXDispersionMode;
var
  I: TOSWSourcePFXDispersionMode;
begin
  Result := Default;
  for I := Low(cSourcePFXDispersionMode) to High(cSourcePFXDispersionMode) do
    if SameText(Value, cSourcePFXDispersionMode[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $888AEC }

{ @routine $888B20 SourcePFXDispersionModeToString }
function SourcePFXDispersionModeToString(Value: TOSWSourcePFXDispersionMode): AnsiString;
begin
  Result := cSourcePFXDispersionMode[Value];
end;
{ @end $888B20 }

{ @routine $888B3C StringToSourcePFXProgressMode }
function StringToSourcePFXProgressMode(const Value: AnsiString; Default: TOSWSourcePFXProgressMode): TOSWSourcePFXProgressMode;
var
  I: TOSWSourcePFXProgressMode;
begin
  Result := Default;
  for I := Low(cSourcePFXProgressMode) to High(cSourcePFXProgressMode) do
    if SameText(Value, cSourcePFXProgressMode[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $888B3C }

{ @routine $888B70 SourcePFXProgressModeToString }
function SourcePFXProgressModeToString(Value: TOSWSourcePFXProgressMode): AnsiString;
begin
  Result := cSourcePFXProgressMode[Value];
end;
{ @end $888B70 }

{ @routine $888B8C StringToSourcePFXPositionMode }
function StringToSourcePFXPositionMode(const Value: AnsiString; Default: TOSWSourcePFXPositionMode): TOSWSourcePFXPositionMode;
var
  I: TOSWSourcePFXPositionMode;
begin
  Result := Default;
  for I := Low(cSourcePFXPositionMode) to High(cSourcePFXPositionMode) do
    if SameText(Value, cSourcePFXPositionMode[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $888B8C }

{ @routine $888BC0 SourcePFXPositionModeToString }
function SourcePFXPositionModeToString(Value: TOSWSourcePFXPositionMode): AnsiString;
begin
  Result := cSourcePFXPositionMode[Value];
end;
{ @end $888BC0 }

{ @routine $888BDC RndVector }
procedure RndVector(const Dispersion: TOSWSourcePFXDispersionMode; var Vector: TAffineVector; var Amount: Single; Range: TOSWCoordinates);
var
  Scale, RadiusSquared: Single;
  Extent: TVector;
begin
  Scale := 2 * Amount;
  if Assigned(Range) then Extent := VectorScale(Range.FCoords, Scale)
  else Extent := VectorScale(XYZHmgVector, Scale);
  case Dispersion of
    sdmFast:
      begin
        Vector[0] := (Random - 0.5) * Extent[0];
        Vector[1] := (Random - 0.5) * Extent[1];
        Vector[2] := (Random - 0.5) * Extent[2];
      end;
  else
    RadiusSquared := Sqr(0.5);
    repeat
      Vector[0] := Random - 0.5;
      Vector[1] := Random - 0.5;
      Vector[2] := Random - 0.5;
    until VectorNorm(Vector) <= RadiusSquared;
    Vector[0] := Vector[0] * Extent[0];
    Vector[1] := Vector[1] * Extent[1];
    Vector[2] := Vector[2] * Extent[2];
  end;
end;
{ @end $888BDC }

{ @routine $888CD8 TOSWParticle_Create }
constructor TOSWParticle.Create;
begin
  EffectScale := 1;
  inherited Create;
end;
{ @end $888CD8 }

{ @routine $888D14 TOSWParticle_Destroy }
destructor TOSWParticle.Destroy;
begin
  inherited Destroy;
end;
{ @end $888D14 }

{ @routine $888D3C TOSWParticle_WriteToFiler }
procedure TOSWParticle.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(ID);
  Writer.Write(Position, SizeOf(Position));
  Writer.Write(Velocity, SizeOf(Velocity));
  Writer.WriteFloat(CreationTime);
end;
{ @end $888D3C }

{ @routine $888D94 TOSWParticle_ReadFromFiler }
procedure TOSWParticle.ReadFromFiler(Reader: TVirtualReader);
var
  Version: Integer;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  if Version = 0 then begin
    ID := Reader.ReadInteger;
    Reader.Read(Position, SizeOf(Position));
    Reader.Read(Velocity, SizeOf(Velocity));
    CreationTime := Reader.ReadFloat;
  end else
    RaiseFilerException(Version);
end;
{ @end $888D94 }

{ @routine $888DF4 TOSWParticleList_Create }
constructor TOSWParticleList.Create;
begin
  inherited Create;
  FItemList := TPersistentObjectList.Create;
  FItemList.GrowthDelta := 64;
  FDirectList := nil;
end;
{ @end $888DF4 }

{ @routine $888E48 TOSWParticleList_Destroy }
destructor TOSWParticleList.Destroy;
begin
  FItemList.CleanFree;
  inherited Destroy;
end;
{ @end $888E48 }

{ @routine $888E78 TOSWParticleList_WriteToFiler }
procedure TOSWParticleList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FItemList.WriteToFiler(Writer);
end;
{ @end $888E78 }

{ @routine $888EA0 TOSWParticleList_ReadFromFiler }
procedure TOSWParticleList.ReadFromFiler(Reader: TVirtualReader);
var
  Version: Integer;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  if Version = 0 then begin
    FItemList.ReadFromFilerWithEvent(Reader, AfterItemCreated);
    FDirectList := POSWParticleArray(FItemList.List);
  end else
    RaiseFilerException(Version);
end;
{ @end $888EA0 }

function TOSWParticleList.GetItems(Index: Integer): TOSWParticle;
begin
  Result := TOSWParticle(FItemList[Index]);
end;

procedure TOSWParticleList.SetItems(Index: Integer; Value: TOSWParticle);
begin
  FItemList[Index] := Value;
end;

{ @routine $888EE4 TOSWParticleList_AfterItemCreated }
procedure TOSWParticleList.AfterItemCreated(Sender: TObject);
begin
  (Sender as TOSWParticle).Manager := Owner;
end;
{ @end $888EE4 }

{ @routine $888F00 TOSWParticleList_ItemCount }
function TOSWParticleList.ItemCount: Integer;
begin
  Result := FItemList.Count;
end;
{ @end $888F00 }

{ @routine $888F08 TOSWParticleList_AddItem }
function TOSWParticleList.AddItem(Item: TOSWParticle): Integer;
begin
  Item.Manager := Owner;
  Result := FItemList.Add(Item);
  FDirectList := POSWParticleArray(FItemList.List);
end;
{ @end $888F08 }

procedure TOSWParticleList.RemoveAndFreeItem(Item: TOSWParticle);
var
  Index: Integer;
begin
  Index := FItemList.IndexOf(Item);
  if Index >= 0 then
  begin
    if Item.Manager = Owner then Item.Manager := nil;
    Item.Free;
    FItemList.List^[Index] := nil;
  end;
end;

function TOSWParticleList.IndexOfItem(Item: TOSWParticle): Integer;
begin
  Result := FItemList.IndexOf(Item);
end;

{ @routine $888F24 TOSWParticleList_Pack }
procedure TOSWParticleList.Pack;
begin
  FItemList.Pack;
  FDirectList := POSWParticleArray(FItemList.List);
end;
{ @end $888F24 }

{ @routine $888F3C TOSWParticleFXManager_Create }
constructor TOSWParticleFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FUsers := TList.Create;
  FParticles := TOSWParticleList.Create;
  FParticles.Owner := Self;
  FBlendingMode := bmAdditive;
  LibManagerName := '';
  RegisterManager(Self);
end;
{ @end $888F3C }

{ @routine $888FB0 TOSWParticleFXManager_Destroy }
destructor TOSWParticleFXManager.Destroy;
var
  I: Integer;
begin
  inherited Destroy;
  for I := FUsers.Count - 1 downto 0 do
    TOSWParticleFXEffect(FUsers[I]).ManagerNotification(Self, opRemove);
  OSWMisc.UnregisterManager(Self);
  SetRenderer(nil);
  FParticles.Free;
  FUsers.Free;
end;
{ @end $888FB0 }

{ @routine $88901C TOSWParticleFXManager_NotifyChange }
procedure TOSWParticleFXManager.NotifyChange(Sender: TObject);
begin
  if Assigned(FRenderer) then
    FRenderer.StructureChanged;
end;
{ @end $88901C }

{ @routine $889030 TOSWParticleFXManager_DoProgress }
procedure TOSWParticleFXManager.DoProgress(const Times: TProgressTimes);
begin
  inherited;
  if FAutoFreeWhenEmpty and (FParticles.ItemCount = 0) then Free;
end;
{ @end $889030 }

{ @routine $889058 TOSWParticleFXManager_ParticlesClass }
class function TOSWParticleFXManager.ParticlesClass: TOSWParticleClass;
begin
  Result := TOSWParticle;
end;
{ @end $889058 }

{ @routine $889060 TOSWParticleFXManager_CreateParticle }
function TOSWParticleFXManager.CreateParticle: TOSWParticle;
type
  TParticleConstructor = class of TOSWParticle;
begin
  Result := TParticleConstructor(ParticlesClass).Create;
  Result.ID := FNextID;
  if Assigned(FCadencer) then Result.CreationTime := FCadencer.CurrentTime;
  Inc(FNextID);
  FParticles.AddItem(Result);
  if Assigned(FOnCreateParticle) then FOnCreateParticle(Self, Result);
end;
{ @end $889060 }

procedure TOSWParticleFXManager.CreateParticles(Count: Integer);
var
  I: Integer;
begin
  FParticles.FItemList.RequiredCapacity(FParticles.ItemCount + Count);
  for I := 1 to Count do CreateParticle;
end;

{ @routine $8890AC TOSWParticleFXManager_SetRenderer }
procedure TOSWParticleFXManager.SetRenderer(Value: TOSWParticleFXRenderer);
begin
  if Value <> FRenderer then begin
    if Assigned(FRenderer) then FRenderer.UnregisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then FRenderer.RegisterManager(Self);
  end;
end;
{ @end $8890AC }

{ @routine $8890D8 TOSWParticleFXManager_SetParticles }
procedure TOSWParticleFXManager.SetParticles(Value: TOSWParticleList);
begin
  FParticles.Assign(Value);
end;
{ @end $8890D8 }

{ @routine $8890E4 TOSWParticleFXManager_ParticleCount }
function TOSWParticleFXManager.ParticleCount: Integer;
begin
  Result := FParticles.FItemList.Count;
end;
{ @end $8890E4 }

{ @routine $8890F0 TOSWParticleFXManager_ApplyBlendingMode }
procedure TOSWParticleFXManager.ApplyBlendingMode(var RCI: TRenderContextInfo);
begin
  if FRenderer.FBlendingMode <> FBlendingMode then
    if FRenderer.FBlendingMode in [bmTransparency, bmAdditive] then
    begin
      case FBlendingMode of
        bmAdditive: RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
        bmTransparency: RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        bmModulate: RCI.States.SetBlendFunc(bfDstColor, bfZero);
      else
        RCI.States.Disable(stBlend);
      end;
    end
    else
      case FBlendingMode of
        bmAdditive:
          begin
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
            RCI.States.Enable(stBlend);
          end;
        bmTransparency:
          begin
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
            RCI.States.Enable(stBlend);
          end;
        bmModulate:
          begin
            RCI.States.SetBlendFunc(bfDstColor, bfZero);
            RCI.States.Enable(stBlend);
          end;
      end;
end;
{ @end $8890F0 }

{ @routine $8891AC TOSWParticleFXManager_UnApplyBlendingMode }
procedure TOSWParticleFXManager.UnApplyBlendingMode(var RCI: TRenderContextInfo);
begin
  if FRenderer.FBlendingMode <> FBlendingMode then
    if FBlendingMode in [bmTransparency, bmAdditive] then
    begin
      case FRenderer.FBlendingMode of
        bmAdditive: RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
        bmTransparency: RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        bmModulate: RCI.States.SetBlendFunc(bfDstColor, bfZero);
      else
        RCI.States.Disable(stBlend);
      end;
    end
    else
      case FRenderer.FBlendingMode of
        bmAdditive:
          begin
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
            RCI.States.Enable(stBlend);
          end;
        bmTransparency:
          begin
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
            RCI.States.Enable(stBlend);
          end;
        bmModulate:
          begin
            RCI.States.SetBlendFunc(bfDstColor, bfZero);
            RCI.States.Enable(stBlend);
          end;
      end;
end;
{ @end $8891AC }

{ @routine $889268 TOSWParticleFXManager_RegisterUser }
procedure TOSWParticleFXManager.RegisterUser(Effect: TOSWParticleFXEffect);
begin
  {$IFDEF FPC}
  if (Effect.FUserListIndex >= 0) and (Effect.FUserListIndex < FUsers.Count) and
     (FUsers.List^[Effect.FUserListIndex] = Pointer(Effect)) then
    Exit;
  Effect.FUserListIndex := FUsers.Count;
  FUsers.Add(Effect);
  {$ELSE}
  if FUsers.IndexOf(Effect) = -1 then FUsers.Add(Effect);
  {$ENDIF}
end;
{ @end $889268 }

{ @routine $889288 TOSWParticleFXManager_UnregisterUser }
procedure TOSWParticleFXManager.UnregisterUser(Effect: TOSWParticleFXEffect);
{$IFDEF FPC}
var
  Idx, LastIdx: Integer;
  LastEff: TOSWParticleFXEffect;
{$ENDIF}
begin
  {$IFDEF FPC}
  Idx := Effect.FUserListIndex;
  if (Idx < 0) or (Idx >= FUsers.Count) or (FUsers.List^[Idx] <> Pointer(Effect)) then
    Idx := FUsers.IndexOf(Effect);
  if Idx >= 0 then
  begin
    LastIdx := FUsers.Count - 1;
    if Idx <> LastIdx then
    begin
      LastEff := TOSWParticleFXEffect(FUsers.List^[LastIdx]);
      FUsers.List^[Idx] := LastEff;
      if LastEff <> nil then
        LastEff.FUserListIndex := Idx;
    end;
    FUsers.Delete(LastIdx);
  end;
  Effect.FUserListIndex := -1;
  {$ELSE}
  FUsers.Remove(Effect);
  {$ENDIF}
end;
{ @end $889288 }

{ @routine $889294 TOSWParticleFXEffect_Create }
constructor TOSWParticleFXEffect.Create(AOwner: TOSWCollection);
begin
  FEffectScale := 1;
  {$IFDEF FPC}
  FUserListIndex := -1;
  {$ENDIF}
  inherited Create(AOwner);
end;
{ @end $889294 }

{ @routine $8892D0 TOSWParticleFXEffect_Destroy }
destructor TOSWParticleFXEffect.Destroy;
begin
  SetManager(nil);
  inherited Destroy;
end;
{ @end $8892D0 }

{ @routine $889300 TOSWParticleFXEffect_WriteToFiler }
procedure TOSWParticleFXEffect.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(2);
  Writer.WriteFloat(FEffectScale);
end;
{ @end $889300 }

{ @routine $889330 TOSWParticleFXEffect_ReadFromFiler }
procedure TOSWParticleFXEffect.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion: Integer;
begin
  inherited;
  with Reader do
  begin
    ArchiveVersion := ReadInteger;
    Assert(ArchiveVersion in [0..2]);
    FEffectScale := ReadFloat;
  end;
end;
{ @end $889330 }

{ @routine $889354 TOSWParticleFXEffect_Loaded }
procedure TOSWParticleFXEffect.Loaded;
begin
  inherited Loaded;
end;
{ @end $889354 }

{ @routine $88935C TOSWParticleFXEffect_SetManager }
procedure TOSWParticleFXEffect.SetManager(Value: TOSWParticleFXManager);
begin
  {$IFDEF FPC}
  if FManager = Value then Exit;
  {$ENDIF}
  if Assigned(FManager) then FManager.UnregisterUser(Self);
  FManager := Value;
  if Assigned(FManager) then FManager.RegisterUser(Self);
end;
{ @end $88935C }

{ @routine $889384 TOSWParticleFXEffect_SetEffectScale }
procedure TOSWParticleFXEffect.SetEffectScale(Value: Single);
begin
  FEffectScale := Value;
end;
{ @end $889384 }

{ @routine $889394 TOSWParticleFXEffect_ManagerNotification }
procedure TOSWParticleFXEffect.ManagerNotification(Manager: TOSWParticleFXManager; Operation: TOperation);
begin
  if (Operation = opRemove) and (Manager = FManager) then
    SetManager(nil);
end;
{ @end $889394 }

{ @routine $8893A8 TOSWParticleFXRenderer_Create }
constructor TOSWParticleFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FZTest := True;
  FZCull := True;
  FZSortAccuracy := saHigh;
  FManagers := TList.Create;
  FBlendingMode := bmAdditive;
end;
{ @end $8893A8 }

{ @routine $88941C TOSWParticleFXRenderer_Destroy }
destructor TOSWParticleFXRenderer.Destroy;
var
  I: Integer;
begin
  for I := Low(FRegions) to High(FRegions) do
  begin
    FreeMem(FRegions[I].References);
    FreeMem(FRegions[I].Order);
  end;
  UnregisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $88941C }

{ @routine $889480 TOSWParticleFXRenderer_RegisterManager }
procedure TOSWParticleFXRenderer.RegisterManager(Manager: TOSWParticleFXManager);
begin
  FManagers.Add(Manager);
end;
{ @end $889480 }

{ @routine $88948C TOSWParticleFXRenderer_UnregisterManager }
procedure TOSWParticleFXRenderer.UnregisterManager(Manager: TOSWParticleFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $88948C }

{ @routine $889498 TOSWParticleFXRenderer_UnregisterAll }
procedure TOSWParticleFXRenderer.UnregisterAll;
begin
  while FManagers.Count > 0 do
    TOSWParticleFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $889498 }

{ @routine $8895B8 TOSWParticleFXRenderer_BuildList }
procedure TOSWParticleFXRenderer.BuildList(var RCI: TRenderContextInfo);
const
  RegionCount = 128;
  RegionGranularity = 128;
var
  Dist, DistDelta, InvRegionSize: Single;
  ManagerIndex, ParticleIndex, RegionIndex: Integer;

  // @nested $8894C4 QuickSortRegion
  procedure QuickSortRegion(StartIndex, EndIndex: Integer; Region: PPFXRegion); // @addr $8894C4 @ida "void __usercall $name(int StartIndex@<eax>, int EndIndex@<edx>, TPFXRegion *Region@<ecx>, void *ParentFrame@<^0>);"
  var
    I, J, Pivot: Integer;
    Order: PPointerList;
    Temp: Pointer;
  begin
    if EndIndex - StartIndex > 1 then
    begin
      Order := @Region^.Order^[0];
      repeat
        I := StartIndex;
        J := EndIndex;
        Pivot := PParticleReference(Order^[(I + J) shr 1])^.Depth;
        repeat
          while PParticleReference(Order^[I])^.Depth < Pivot do
            Inc(I);
          while PParticleReference(Order^[J])^.Depth > Pivot do
            Dec(J);
          if I <= J then
          begin
            Temp := Order^[I];
            Order^[I] := Order^[J];
            Order^[J] := Temp;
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
      Order := @Region^.Order^[0];
      if PParticleReference(Order^[EndIndex])^.Depth < PParticleReference(Order^[StartIndex])^.Depth then
      begin
        Temp := Order^[StartIndex];
        Order^[StartIndex] := Order^[EndIndex];
        Order^[EndIndex] := Temp;
      end;
    end;
  end;

  // @nested $88958C DistToRegionIdx
  procedure DistToRegionIdx; register; // @addr $88958C @ida "void __usercall $name(void *ParentFrame@<^0>);"
  begin
    RegionIndex := OSWGeometry.Trunc((Dist - DistDelta) * InvRegionSize);
  end;

var
  MinDist, MaxDist, SortMaxRegion: Integer;
  Manager: TOSWParticleFXManager;
  List: POSWParticleArray;
  Particle: TOSWParticle;
  Region: PPFXRegion;
  Order: PParticleOrder;
  CameraPosition, CameraDirection: TAffineVector;
  Timer: Int64;
  TexturingMode: Cardinal;
  OldBlendSource: TBlendFunction;
  OldBlendDestination: TDstBlendFunction;
  OldDepthFunc: TComparisonFunction;
  OldCullFace, OldTexture2D, OldLighting, OldBlend, OldDepthWrite, OldDepthTest: Boolean;
begin
  if RCI.IgnoreMaterials then
    Exit;
  Timer := StartPrecisionTimer;
  PSingle(@MinDist)^ := Scene.CurrentCamera.NearPlane + 1;
  if FZMaxDistance <= 0 then
  begin
    PSingle(@MaxDist)^ := RCI.Frustum.FarClip + 1;
    InvRegionSize := (RegionCount - 2) / (RCI.Frustum.FarClip - Scene.CurrentCamera.NearPlane);
  end
  else
  begin
    PSingle(@MaxDist)^ := Scene.CurrentCamera.NearPlane + FZMaxDistance + 1;
    InvRegionSize := (RegionCount - 2) / FZMaxDistance;
  end;
  DistDelta := Scene.CurrentCamera.NearPlane + 1 + 0.49999 / InvRegionSize;

  SetVector(CameraPosition, RCI.CameraPosition);
  SetVector(CameraDirection, RCI.CameraDirection);
  try
    FLastParticleCount := 0;
    for ManagerIndex := 0 to FManagers.Count - 1 do
    begin
      Manager := TOSWParticleFXManager(FManagers[ManagerIndex]);
      List := Manager.FParticles.FDirectList;
      Inc(FLastParticleCount, Manager.ParticleCount);
      for ParticleIndex := 0 to Manager.ParticleCount - 1 do
      begin
        Particle := List^[ParticleIndex];
        Dist := PointProject(Particle.Position, CameraPosition, CameraDirection) + 1;
        if not FZCull then
          if PInteger(@Dist)^ < MinDist then
            PInteger(@Dist)^ := MinDist;
        if not Manager.FZSort then
          PInteger(@Dist)^ := MinDist;
        if (PInteger(@Dist)^ >= MinDist) and (PInteger(@Dist)^ <= MaxDist) then
        begin
          DistToRegionIdx;
          Region := @FRegions[RegionIndex];
          if Region^.Count = Region^.Capacity then
          begin
            Inc(Region^.Capacity, RegionGranularity);
            ReallocMem(Region^.References, Region^.Capacity * SizeOf(TParticleReference));
            ReallocMem(Region^.Order, Region^.Capacity * SizeOf(Pointer));
          end;
          with Region^.References^[Region^.Count] do
          begin
            Item := Particle;
            Depth := PInteger(@Dist)^;
          end;
          Inc(Region^.Count);
        end;
      end;
    end;

    case FZSortAccuracy of
      saLow: SortMaxRegion := 0;
      saOneTenth: SortMaxRegion := RegionCount div 10;
      saOneThird: SortMaxRegion := RegionCount div 3;
      saOneHalf: SortMaxRegion := RegionCount div 2;
    else
      SortMaxRegion := RegionCount;
    end;
    for RegionIndex := 0 to RegionCount - 1 do
    begin
      Region := @FRegions[RegionIndex];
      if Region^.Count > 1 then
      begin
        with Region^ do
          for ParticleIndex := 0 to Count - 1 do
            Order^[ParticleIndex] := @References^[ParticleIndex];
        if (RegionIndex < SortMaxRegion) and (FBlendingMode <> bmAdditive) then
          QuickSortRegion(0, Region^.Count - 1, Region);
      end
      else if Region^.Count = 1 then
        Region^.Order^[0] := @Region^.References^[0];
    end;
    FLastSortTime := StopPrecisionTimer(Timer) * 1000;

    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);
    OldCullFace := stCullFace in RCI.States.EnabledStates;
    OldTexture2D := stTexture2D in RCI.States.EnabledStates;
    OldLighting := stLighting in RCI.States.EnabledStates;
    OldBlend := stBlend in RCI.States.EnabledStates;
    OldBlendSource := RCI.States.BlendSourceAlpha;
    OldBlendDestination := RCI.States.BlendDestinationAlpha;
    OldDepthFunc := RCI.States.DepthFunc;
    OldDepthWrite := RCI.States.DepthWriteMask;
    OldDepthTest := stDepthTest in RCI.States.EnabledStates;
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stTexture2D);
    TexturingMode := 0;
    RCI.States.Disable(stLighting);
    case FBlendingMode of
      bmAdditive:
        begin
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
          RCI.States.Enable(stBlend);
        end;
      bmTransparency:
        begin
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          RCI.States.Enable(stBlend);
        end;
      bmModulate:
        begin
          RCI.States.SetBlendFunc(bfDstColor, bfZero);
          RCI.States.Enable(stBlend);
        end;
    end;
    RCI.States.SetDepthFunc(cfLEqual);
    if not ZWrite then
      RCI.States.SetDepthWriteMask(False);
    if not FZTest then
      RCI.States.Disable(stDepthTest);

    try
      for ManagerIndex := 0 to FManagers.Count - 1 do
        TOSWParticleFXManager(FManagers.List^[ManagerIndex]).InitializeRendering(RCI);
      try
        Manager := nil;
        for RegionIndex := RegionCount - 1 downto 0 do
        begin
          Region := @FRegions[RegionIndex];
          if Region^.Count > 0 then
          begin
            Order := @Region^.Order^[0];
            for ParticleIndex := Region^.Count - 1 downto 0 do
            begin
              Particle := Order^[ParticleIndex]^.Item;
              if Particle.Manager <> Manager then
              begin
                if Assigned(Manager) then
                  Manager.EndParticles(RCI);
                Manager := Particle.Manager;
                if Manager.TexturingMode <> TexturingMode then
                begin
                  if TexturingMode <> 0 then
                    RCI.States.Disable(RCI.States.GetTextureStateByEnum(TexturingMode));
                  TexturingMode := Manager.TexturingMode;
                  if TexturingMode <> 0 then
                    RCI.States.Enable(RCI.States.GetTextureStateByEnum(TexturingMode));
                end;
                Manager.BeginParticles(RCI);
              end;
              Manager.RenderParticle(RCI, Particle);
            end;
          end;
        end;
        if Assigned(Manager) then
          Manager.EndParticles(RCI);
      finally
        for ManagerIndex := 0 to FManagers.Count - 1 do
          TOSWParticleFXManager(FManagers.List^[ManagerIndex]).FinalizeRendering(RCI);
      end;
    finally
      RCI.States.SetGLState(stDepthTest, OldDepthTest);
      if not ZWrite then
        RCI.States.SetDepthWriteMask(OldDepthWrite);
      RCI.States.SetDepthFunc(OldDepthFunc);
      RCI.States.SetGLState(stBlend, OldBlend);
      RCI.States.SetBlendFunc(OldBlendSource, OldBlendDestination);
      RCI.States.SetGLState(stLighting, OldLighting);
      RCI.States.SetGLState(stTexture2D, OldTexture2D);
      RCI.States.SetGLState(stCullFace, OldCullFace);
      glPopMatrix;
    end;
  finally
    for RegionIndex := RegionCount - 1 downto 0 do
      FRegions[RegionIndex].Count := 0;
  end;
end;
{ @end $8895B8 }

{ @routine $889CF8 TOSWParticleFXRenderer_StoreZMaxDistance }
function TOSWParticleFXRenderer.StoreZMaxDistance;
begin
  Result := FZMaxDistance <> 0;
end;
{ @end $889CF8 }

{ @routine $889D14 TOSWSourcePFXEffect_Create }
constructor TOSWSourcePFXEffect.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FInitialVelocity := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csVector);
  FInitialPosition := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csPoint);
  FPositionDispersionRange := TOSWCoordinates.CreateInitialized(Self, XYZHmgVector, csPoint);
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
{ @end $889D14 }

{ @routine $889DE4 TOSWSourcePFXEffect_Destroy }
destructor TOSWSourcePFXEffect.Destroy;
begin
  FPositionDispersionRange.Free;
  FInitialVelocity.Free;
  FInitialPosition.Free;
  inherited Destroy;
end;
{ @end $889DE4 }

{ @routine $889E24 TOSWSourcePFXEffect_AssignData }
procedure TOSWSourcePFXEffect.AssignData(Source: TPersistent);
begin
  if Source is TOSWSourcePFXEffect then
    with TOSWSourcePFXEffect(Source) do
    begin
      {$IFDEF FPC}
      Self.FInitialVelocity.FCoords := FInitialVelocity.FCoords;
      Self.FInitialPosition.FCoords := FInitialPosition.FCoords;
      Self.FPositionDispersionRange.FCoords := FPositionDispersionRange.FCoords;
      {$ELSE}
      Self.FInitialVelocity.SetAsVector(FInitialVelocity.FCoords);
      Self.FInitialPosition.SetAsAffineVector(FInitialPosition.GetAsAffineVector);
      Self.FPositionDispersionRange.SetAsAffineVector(FPositionDispersionRange.GetAsAffineVector);
      {$ENDIF}
      Self.FVelocityDispersion := FVelocityDispersion;
      Self.FPositionDispersion := FPositionDispersion;
      Self.FParticleInterval := FParticleInterval;
      Self.FVelocityMode := FVelocityMode;
      Self.FRotationDispersion := FRotationDispersion;
      Self.FPositionMode := FPositionMode;
      Self.FDispersionMode := FDispersionMode;
      Self.FEnabled := FEnabled;
      Self.FDisabledIfOwnerInvisible := FDisabledIfOwnerInvisible;
      Self.FEffectScale := FEffectScale;
      Self.FLifeTime := FLifeTime;
      Self.FProgressMode := FProgressMode;
      Self.FMinExpInitSpeed := FMinExpInitSpeed;
      Self.FMaxExpInitSpeed := FMaxExpInitSpeed;
      Self.FExpNumbParticles := FExpNumbParticles;
      Self.FSleepTime := FSleepTime;
    end;
end;
{ @end $889E24 }

{ @routine $889EE4 TOSWSourcePFXEffect_Assign }
procedure TOSWSourcePFXEffect.Assign(Source: TPersistent);
begin
  if Source is TOSWSourcePFXEffect then
  begin
    SetManager(TOSWSourcePFXEffect(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $889EE4 }

{ @routine $889F1C TOSWSourcePFXEffect_FriendlyName }
class function TOSWSourcePFXEffect.FriendlyName: AnsiString;
begin
  Result := 'PFX Source';
end;
{ @end $889F1C }

{ @routine $889F44 TOSWSourcePFXEffect_FriendlyDescription }
class function TOSWSourcePFXEffect.FriendlyDescription: AnsiString;
begin
  Result := 'Simple Particles FX Source';
end;
{ @end $889F44 }

{ @routine $889F7C TOSWSourcePFXEffect_WriteToFiler }
procedure TOSWSourcePFXEffect.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(6);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  FInitialVelocity.WriteToFiler(Writer);
  FInitialPosition.WriteToFiler(Writer);
  FPositionDispersionRange.WriteToFiler(Writer);
  Writer.WriteFloat(FVelocityDispersion);
  Writer.WriteFloat(FPositionDispersion);
  Writer.WriteFloat(FParticleInterval);
  Writer.WriteInteger(Ord(FVelocityMode));
  Writer.WriteInteger(Ord(FDispersionMode));
  Writer.WriteBoolean(FEnabled);
  Writer.WriteFloat(FRotationDispersion);
  Writer.WriteBoolean(FDisabledIfOwnerInvisible);
  Writer.WriteInteger(Ord(FPositionMode));
  Writer.WriteSingle(FLifeTime);
  Writer.WriteInteger(Ord(FProgressMode));
  Writer.WriteSingle(FMinExpInitSpeed);
  Writer.WriteSingle(FMaxExpInitSpeed);
  Writer.WriteInteger(FExpNumbParticles);
  Writer.WriteSingle(FSleepTime);
end;
{ @end $889F7C }

{ @routine $88A090 TOSWSourcePFXEffect_ReadFromFiler }
procedure TOSWSourcePFXEffect.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion: Integer;
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  inherited;
  with Reader do
  begin
    ArchiveVersion := ReadInteger;
    Assert(ArchiveVersion in [0..6]);
    ManagerName := ReadString;
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxPerlin) then
        SetManager(TOSWParticleFXManager(Item.FManager));
    end;
    FInitialVelocity.ReadFromFiler(Reader);
    FInitialPosition.ReadFromFiler(Reader);
    FPositionDispersionRange.ReadFromFiler(Reader);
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
{ @end $88A090 }

{ @routine $88A1F8 TOSWSourcePFXEffect_SetInitialVelocity }
procedure TOSWSourcePFXEffect.SetInitialVelocity(const Value: TOSWCoordinates);
begin
  FInitialVelocity.Assign(Value);
end;
{ @end $88A1F8 }

{ @routine $88A204 TOSWSourcePFXEffect_SetInitialPosition }
procedure TOSWSourcePFXEffect.SetInitialPosition(const Value: TOSWCoordinates);
begin
  FInitialPosition.Assign(Value);
end;
{ @end $88A204 }

{ @routine $88A210 TOSWSourcePFXEffect_SetPositionDispersionRange }
procedure TOSWSourcePFXEffect.SetPositionDispersionRange(const Value: TOSWCoordinates);
begin
  FPositionDispersionRange.Assign(Value);
end;
{ @end $88A210 }

{ @routine $88A21C TOSWSourcePFXEffect_SetParticleInterval }
procedure TOSWSourcePFXEffect.SetParticleInterval(Value: Single);
begin
  if FParticleInterval <> Value then
  begin
    FParticleInterval := Value;
    if FParticleInterval < 0 then FParticleInterval := 0;
    if FTimeRemainder > FParticleInterval then FTimeRemainder := FParticleInterval;
  end;
end;
{ @end $88A21C }

{ @routine $88A260 TOSWSourcePFXEffect_DoProgress }
procedure TOSWSourcePFXEffect.DoProgress(const ProgressTime: TProgressTimes);
var
  Count: Integer;
begin
  if FEnabled and Assigned(FManager) and (FParticleInterval > 0) then
    if OwnerBaseSceneObject.FVisible or not FDisabledIfOwnerInvisible then
    begin
      FTimeRemainder := FTimeRemainder + ProgressTime.DeltaTime;
      if FSleepTime > 0 then
      begin
        if FTimeRemainder > FSleepTime then
        begin
          FTimeRemainder := 0;
          FSleepTime := 0;
        end
        else Exit;
      end;
      if FTimeRemainder > FParticleInterval then
      begin
        Count := Trunc((FTimeRemainder - FParticleInterval) / FParticleInterval);
        case FProgressMode of
          spmBurst: Burst(ProgressTime.NewTime, Count);
          spmRingExp: RingExplosion(ProgressTime.NewTime, FMinExpInitSpeed, FMaxExpInitSpeed, Count * FExpNumbParticles);
          spmIsoExp: IsotropicExplosion(ProgressTime.NewTime, FMinExpInitSpeed, FMaxExpInitSpeed, Count * FExpNumbParticles);
        end;
        FTimeRemainder := FTimeRemainder - Count * FParticleInterval;
      end;
      if FLifeTime > 0 then
      begin
        FLifeTime := FLifeTime - ProgressTime.DeltaTime;
        if FLifeTime <= 0 then Free;
      end;
    end;
end;
{ @end $88A260 }

{ @routine $88A394 TOSWSourcePFXEffect_ParticleAbsoluteInitialPos }
function TOSWSourcePFXEffect.ParticleAbsoluteInitialPos: TAffineVector;
begin
  if FPositionMode = spmRelative then
    Result := OwnerBaseSceneObject.LocalToAbsolute(FInitialPosition.GetAsAffineVector)
  else
  begin
    SetVector(Result, OwnerBaseSceneObject.GetAbsolutePosition);
    AddVector(Result, FInitialPosition.GetAsAffineVector);
  end;
end;
{ @end $88A394 }

{ @routine $88A3F4 TOSWSourcePFXEffect_Burst }
procedure TOSWSourcePFXEffect.Burst(Time: Double; Count: Integer);
var
  Particle: TOSWParticle;
  Offset, Position, Origin: TAffineVector;
begin
  if FManager = nil then Exit;
  Origin := OwnerBaseSceneObject.LocalToAbsolute(NullVector);
  Position := ParticleAbsoluteInitialPos;
  while Count > 0 do
  begin
    Particle := FManager.CreateParticle;
    Particle.EffectScale := FEffectScale;
    RndVector(FDispersionMode, Offset, FPositionDispersion, FPositionDispersionRange);
    if FVelocityMode = svmRelative then
      Offset := VectorSubtract(OwnerBaseSceneObject.LocalToAbsolute(Offset), Origin);
    ScaleVector(Offset, FEffectScale);
    VectorAdd(Position, Offset, @Particle.Position);
    RndVector(FDispersionMode, Offset, FVelocityDispersion, nil);
    VectorAdd(FInitialVelocity.GetAsAffineVector, Offset, @Particle.Velocity);
    Particle.Velocity := VectorScale(Particle.Velocity, FEffectScale);
    if FVelocityMode = svmRelative then
      Particle.Velocity := VectorSubtract(OwnerBaseSceneObject.LocalToAbsolute(Particle.Velocity), Origin);
    Particle.CreationTime := Time;
    if FRotationDispersion <> 0 then Particle.Rotation := Random * FRotationDispersion
    else Particle.Rotation := 0;
    Dec(Count);
  end;
end;
{ @end $88A3F4 }

{ @routine $88A56C TOSWSourcePFXEffect_IsotropicExplosion }
procedure TOSWSourcePFXEffect.IsotropicExplosion(Time: Double; MinSpeed, MaxSpeed: Single; Count: Integer);
var
  Particle: TOSWParticle;
  Velocity, Position, Offset: TAffineVector;
begin
  if (FManager = nil) and (Count <= 0) then Exit;
  Position := ParticleAbsoluteInitialPos;
  while Count > 0 do
  begin
    SetVector(Velocity, Random - 0.5, Random - 0.5, Random - 0.5);
    NormalizeVector(Velocity);
    ScaleVector(Velocity, Random * (MaxSpeed - MinSpeed) + MinSpeed);
    Particle := FManager.CreateParticle;
    RndVector(FDispersionMode, Offset, FPositionDispersion, FPositionDispersionRange);
    VectorAdd(Position, Offset, @Particle.Position);
    RndVector(FDispersionMode, Offset, FVelocityDispersion, nil);
    VectorAdd(Velocity, Offset, @Particle.Velocity);
    if FVelocityMode = svmRelative then
      Particle.Velocity := OwnerBaseSceneObject.LocalToAbsolute(Particle.Velocity);
    Particle.CreationTime := Time;
    Dec(Count);
  end;
end;
{ @end $88A56C }

{ @routine $88A694 TOSWSourcePFXEffect_RingExplosion }
procedure TOSWSourcePFXEffect.RingExplosion(Time: Double; MinSpeed, MaxSpeed: Single; Count: Integer);
var
  Particle: TOSWParticle;
  Offset, SpawnPosition, SpawnVelocity: TAffineVector;
  RingX, RingY: TAffineVector;
  X, Y, InvLength: Single;
begin
  if (FManager = nil) and (Count <= 0) then Exit;
  SpawnPosition := ParticleAbsoluteInitialPos;
  SetVector(RingY, OwnerBaseSceneObject.GetAbsoluteUp);
  SetVector(RingX, OwnerBaseSceneObject.GetAbsoluteDirection);
  RingY := VectorCrossProduct(RingX, RingY);
  while Count > 0 do
  begin
    X := Random - 0.5;
    Y := Random - 0.5;
    InvLength := RLength(X, Y);
    SpawnVelocity := VectorCombine(RingX, RingY, X * InvLength, Y * InvLength);
    ScaleVector(SpawnVelocity, Random * (MaxSpeed - MinSpeed) + MinSpeed);
    AddVector(SpawnVelocity, FInitialVelocity.FCoords);
    Particle := FManager.CreateParticle;
    with Particle do
    begin
      RndVector(FDispersionMode, Offset, FPositionDispersion, FPositionDispersionRange);
      VectorAdd(SpawnPosition, Offset, @Position);
      RndVector(FDispersionMode, Offset, FVelocityDispersion, nil);
      VectorAdd(SpawnVelocity, Offset, @Velocity);
      if FVelocityMode = svmRelative then
        Velocity := OwnerBaseSceneObject.LocalToAbsolute(Velocity);
      Particle.CreationTime := Time;
    end;
    Dec(Count);
  end;
end;
{ @end $88A694 }

{ @routine $88A82C TOSWSourcePFXEffect_RingExplosionOriented }
procedure TOSWSourcePFXEffect.RingExplosion(Time: Double; MinSpeed, MaxSpeed: Single; const RingX, RingY: TAffineVector; Count: Integer); // @identity RingExplosionOriented
var
  Particle: TOSWParticle;
  Offset, SpawnPosition, SpawnVelocity: TAffineVector;
  X, Y, InvLength: Single;
begin
  if (FManager = nil) and (Count <= 0) then Exit;
  SpawnPosition := ParticleAbsoluteInitialPos;
  while Count > 0 do
  begin
    X := Random - 0.5;
    Y := Random - 0.5;
    InvLength := RLength(X, Y);
    SpawnVelocity := VectorCombine(RingX, RingY, X * InvLength, Y * InvLength);
    ScaleVector(SpawnVelocity, Random * (MaxSpeed - MinSpeed) + MinSpeed);
    AddVector(SpawnVelocity, FInitialVelocity.FCoords);
    Particle := FManager.CreateParticle;
    with Particle do
    begin
      RndVector(FDispersionMode, Offset, FPositionDispersion, FPositionDispersionRange);
      VectorAdd(SpawnPosition, Offset, @Position);
      RndVector(FDispersionMode, Offset, FVelocityDispersion, nil);
      VectorAdd(SpawnVelocity, Offset, @Velocity);
      if FVelocityMode = svmRelative then
        Velocity := OwnerBaseSceneObject.LocalToAbsolute(Velocity);
      Particle.CreationTime := Time;
    end;
    Dec(Count);
  end;
end;
{ @end $88A82C }

{ @routine $88A978 TOSWSourcePFXEffect_SetBoolProperty }
procedure TOSWSourcePFXEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enabled') then
    FEnabled := Value
  else if SameText(Key, 'DisabledIfOwnerInvisible') then
    FDisabledIfOwnerInvisible := Value;
end;
{ @end $88A978 }

{ @routine $88A9E4 TOSWSourcePFXEffect_SetIntProperty }
procedure TOSWSourcePFXEffect.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'ExpNumbParticles') then
    FExpNumbParticles := Value;
end;
{ @end $88A9E4 }

{ @routine $88AA20 TOSWSourcePFXEffect_SetFloatProperty }
procedure TOSWSourcePFXEffect.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'VelocityDispersion') then
    FVelocityDispersion := Value
  else if SameText(Key, 'PositionDispersion') then
    FPositionDispersion := Value
  else if SameText(Key, 'ParticleInterval') then
    FParticleInterval := Value
  else if SameText(Key, 'RotationDispersion') then
    FRotationDispersion := Value
  else if SameText(Key, 'EffectScale') then
    FEffectScale := Value
  else if SameText(Key, 'LifeTime') then
    FLifeTime := Value
  else if SameText(Key, 'MinExpInitSpeed') then
    FMinExpInitSpeed := Value
  else if SameText(Key, 'MaxExpInitSpeed') then
    FMaxExpInitSpeed := Value
  else if SameText(Key, 'SleepTime') then
    FSleepTime := Value;
end;
{ @end $88AA20 }

{ @routine $88ABEC TOSWSourcePFXEffect_SetStringProperty }
procedure TOSWSourcePFXEffect.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'VelocityMode') then
    FVelocityMode := StringToSourcePFXVelocityMode(Value, FVelocityMode)
  else if SameText(Key, 'DispersionMode') then
    FDispersionMode := StringToSourcePFXDispersionMode(Value, FDispersionMode)
  else if SameText(Key, 'ProgressMode') then
    FProgressMode := StringToSourcePFXProgressMode(Value, FProgressMode)
  else if SameText(Key, 'PositionMode') then
    FPositionMode := StringToSourcePFXPositionMode(Value, FPositionMode);
end;
{ @end $88ABEC }

{ @routine $88AD10 TOSWSourcePFXEffect_SetVectorProperty }
procedure TOSWSourcePFXEffect.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'InitialVelocity') then
    FInitialVelocity.SetAsVector(VectorMake(X, Y, Z, W));
end;
{ @end $88AD10 }

{ @routine $88AD6C TOSWSourcePFXEffect_SetAffineVectorProperty }
procedure TOSWSourcePFXEffect.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'InitialPosition') then
    FInitialPosition.SetAsAffineVector(AffineVectorMake(X, Y, Z))
  else if SameText(Key, 'PositionDispersionRange') then
    FPositionDispersionRange.SetAsAffineVector(AffineVectorMake(X, Y, Z));
end;
{ @end $88AD6C }

{ @routine $88AE14 TOSWSourcePFXEffect_GetBoolProperty }
function TOSWSourcePFXEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'DisabledIfOwnerInvisible') then
    Result := FDisabledIfOwnerInvisible
  else
    Result := False;
end;
{ @end $88AE14 }

{ @routine $88AE80 TOSWSourcePFXEffect_GetIntProperty }
function TOSWSourcePFXEffect.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'ExpNumbParticles') then
    Result := FExpNumbParticles
  else
    Result := 1;
end;
{ @end $88AE80 }

{ @routine $88AEC0 TOSWSourcePFXEffect_GetFloatProperty }
function TOSWSourcePFXEffect.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'VelocityDispersion') then
    Result := FVelocityDispersion
  else if SameText(Key, 'PositionDispersion') then
    Result := FPositionDispersion
  else if SameText(Key, 'ParticleInterval') then
    Result := FParticleInterval
  else if SameText(Key, 'RotationDispersion') then
    Result := FRotationDispersion
  else if SameText(Key, 'EffectScale') then
    Result := FEffectScale
  else if SameText(Key, 'LifeTime') then
    Result := FLifeTime
  else if SameText(Key, 'MinExpInitSpeed') then
    Result := FMinExpInitSpeed
  else if SameText(Key, 'MaxExpInitSpeed') then
    Result := FMaxExpInitSpeed
  else if SameText(Key, 'SleepTime') then
    Result := FSleepTime
  else
    Result := 0;
end;
{ @end $88AEC0 }

{ @routine $88B090 TOSWSourcePFXEffect_GetStringProperty }
function TOSWSourcePFXEffect.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'VelocityMode') then
    Result := SourcePFXVelocityModeToString(FVelocityMode)
  else if SameText(Key, 'DispersionMode') then
    Result := SourcePFXDispersionModeToString(FDispersionMode)
  else if SameText(Key, 'ProgressMode') then
    Result := SourcePFXProgressModeToString(FProgressMode)
  else if SameText(Key, 'PositionMode') then
    Result := SourcePFXPositionModeToString(FPositionMode)
  else
    Result := '';
end;
{ @end $88B090 }

{ @routine $88B174 TOSWSourcePFXEffect_GetVectorProperty }
procedure TOSWSourcePFXEffect.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'InitialVelocity') then
  begin
    X := FInitialVelocity.FCoords[0];
    Y := FInitialVelocity.FCoords[1];
    Z := FInitialVelocity.FCoords[2];
    W := FInitialVelocity.FCoords[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $88B174 }

{ @routine $88B1EC TOSWSourcePFXEffect_GetAffineVectorProperty }
procedure TOSWSourcePFXEffect.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'InitialPosition') then
  begin
    X := FInitialPosition.FCoords[0];
    Y := FInitialPosition.FCoords[1];
    Z := FInitialPosition.FCoords[2];
  end
  else if SameText(Key, 'PositionDispersionRange') then
  begin
    X := FPositionDispersionRange.FCoords[0];
    Y := FPositionDispersionRange.FCoords[1];
    Z := FPositionDispersionRange.FCoords[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $88B1EC }

{ @routine $88B2A8 TOSWSourcePFXEffect_LoadFromStruct }
function TOSWSourcePFXEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  BurstNode, RingNode, RingXNode, RingYNode: TOSWParserStruct;
  ManagerName: AnsiString;
  Item: TXPFXItem;
  Time, Delta: Double;
  NumParticles: Integer;
  MinSpeed, MaxSpeed: Single;
  RingX, RingY: TAffineVector;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxPerlin) then
        SetManager(TOSWParticleFXManager(Item.FManager));
    end;
    BurstNode := Node.GetChild('Burst');
    if Assigned(BurstNode) then
    begin
      NumParticles := BurstNode.ReadAsInteger('NumParticles', 0);
      if NumParticles > 0 then
      begin
        Delta := BurstNode.ReadAsSingle('Delta', 0);
        Time := BurstNode.ReadAsSingle('Time', 0);
        if (Time = 0) and (OwnerBaseSceneObject <> nil) and Assigned(OwnerBaseSceneObject.Scene) and
          Assigned(OwnerBaseSceneObject.Scene.Cadencer) then
          Time := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
        Burst(Time + Delta, NumParticles);
      end;
    end;
    RingNode := Node.GetChild('Ring');
    if Assigned(RingNode) then
    begin
      NumParticles := RingNode.ReadAsInteger('NumParticles', 0);
      if NumParticles > 0 then
      begin
        Delta := RingNode.ReadAsSingle('Delta', 0);
        Time := RingNode.ReadAsSingle('Time', 0);
        if (Time = 0) and (OwnerBaseSceneObject <> nil) and Assigned(OwnerBaseSceneObject.Scene) and
          Assigned(OwnerBaseSceneObject.Scene.Cadencer) then
          Time := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
        RingXNode := RingNode.GetChild('ringVectorX');
        RingYNode := RingNode.GetChild('ringVectorY');
        MinSpeed := RingNode.ReadAsSingle('minInitialSpeed', 0);
        MaxSpeed := RingNode.ReadAsSingle('maxInitialSpeed', 0);
        RingX := RingNode.ReadAsAffineVector('ringVectorX', XVector, 3);
        RingY := RingNode.ReadAsAffineVector('ringVectorY', YVector, 3);
        if Assigned(RingXNode) and Assigned(RingYNode) then
          RingExplosion(Time + Delta, MinSpeed, MaxSpeed, RingX, RingY, NumParticles)
        else
          RingExplosion(Time + Delta, MinSpeed, MaxSpeed, NumParticles);
      end;
    end;
    FInitialVelocity.SetAsVector(Node.ReadAsVector('InitialVelocity', FInitialVelocity.FCoords, 4));
    FVelocityDispersion := Node.ReadAsSingle('VelocityDispersion', FVelocityDispersion);
    FInitialPosition.SetAsAffineVector(Node.ReadAsAffineVector('InitialPosition', FInitialPosition.GetAsAffineVector, 3));
    FPositionDispersion := Node.ReadAsSingle('PositionDispersion', FPositionDispersion);
    FPositionDispersionRange.SetAsAffineVector(Node.ReadAsAffineVector('PositionDispersionRange', FPositionDispersionRange.GetAsAffineVector, 3));
    FParticleInterval := Node.ReadAsSingle('ParticleInterval', FParticleInterval);
    FVelocityMode := StringToSourcePFXVelocityMode(Node.ReadAsString('VelocityMode', ''), FVelocityMode);
    FPositionMode := StringToSourcePFXPositionMode(Node.ReadAsString('PositionMode', ''), FPositionMode);
    FDispersionMode := StringToSourcePFXDispersionMode(Node.ReadAsString('DispersionMode', ''), FDispersionMode);
    FRotationDispersion := Node.ReadAsSingle('RotationDispersion', FRotationDispersion);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    FDisabledIfOwnerInvisible := Node.ReadAsBoolean('DisabledIfOwnerInvisible', FDisabledIfOwnerInvisible);
    FEffectScale := Node.ReadAsSingle('EffectScale', FEffectScale);
    FLifeTime := Node.ReadAsSingle('LifeTime', FLifeTime);
    FProgressMode := StringToSourcePFXProgressMode(Node.ReadAsString('ProgressMode', ''), FProgressMode);
    FMinExpInitSpeed := Node.ReadAsSingle('MinExpInitSpeed', FMinExpInitSpeed);
    FMaxExpInitSpeed := Node.ReadAsSingle('MaxExpInitSpeed', FMaxExpInitSpeed);
    FExpNumbParticles := Node.ReadAsInteger('ExpNumbParticles', FExpNumbParticles);
    FSleepTime := Node.ReadAsSingle('SleepTime', FSleepTime);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $88B2A8 }

{ @routine $88BA60 TOSWSourcePFXEffect_SaveToStruct }
function TOSWSourcePFXEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    Node.WriteAsVector('InitialVelocity', FInitialVelocity.FCoords, 4);
    Node.WriteAsSingle('VelocityDispersion', FVelocityDispersion);
    Node.WriteAsAffineVector('InitialPosition', FInitialPosition.GetAsAffineVector, 3);
    Node.WriteAsSingle('PositionDispersion', FPositionDispersion);
    Node.WriteAsAffineVector('PositionDispersionRange', FPositionDispersionRange.GetAsAffineVector, 3);
    Node.WriteAsSingle('ParticleInterval', FParticleInterval);
    Node.WriteAsString('VelocityMode', cSourcePFXVelocityMode[FVelocityMode]);
    Node.WriteAsString('PositionMode', cSourcePFXPositionMode[FPositionMode]);
    Node.WriteAsString('DispersionMode', cSourcePFXDispersionMode[FDispersionMode]);
    Node.WriteAsSingle('RotationDispersion', FRotationDispersion);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Node.WriteAsBoolean('DisabledIfOwnerInvisible', FDisabledIfOwnerInvisible);
    Node.WriteAsSingle('EffectScale', FEffectScale);
    Node.WriteAsSingle('LifeTime', FLifeTime);
    Node.WriteAsString('ProgressMode', cSourcePFXProgressMode[FProgressMode]);
    Node.WriteAsSingle('MinExpInitSpeed', FMinExpInitSpeed);
    Node.WriteAsSingle('MaxExpInitSpeed', FMaxExpInitSpeed);
    Node.WriteAsInteger('ExpNumbParticles', FExpNumbParticles);
    Node.WriteAsSingle('SleepTime', FSleepTime);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $88BA60 }

{ @routine $88BEB0 TPFXLifeColor_Create }
constructor TPFXLifeColor.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FColorInner := TOSWColor.CreateInitialized(Self, NullHmgVector);
  FColorOuter := TOSWColor.CreateInitialized(Self, NullHmgVector);
  FLifeTime := 1;
  FInvLifeTime := 1;
  FSizeScale := 1;
  FRotateAngle := 0;
end;
{ @end $88BEB0 }

{ @routine $88BF38 TPFXLifeColor_Destroy }
destructor TPFXLifeColor.Destroy;
begin
  FColorOuter.Free;
  FColorInner.Free;
  inherited Destroy;
end;
{ @end $88BF38 }

{ @routine $88BF70 TPFXLifeColor_Assign }
procedure TPFXLifeColor.Assign(Source: TPersistent);
begin
  if Source is TPFXLifeColor then
  begin
    FColorInner.Assign(TPFXLifeColor(Source).FColorInner);
    FColorOuter.Assign(TPFXLifeColor(Source).FColorOuter);
    FLifeTime := TPFXLifeColor(Source).FLifeTime;
    FRotateAngle := TPFXLifeColor(Source).FRotateAngle;
  end
  else
    inherited;
end;
{ @end $88BF70 }

{ @routine $88BFBC TPFXLifeColor_GetDisplayName }
function TPFXLifeColor.GetDisplayName: AnsiString;
begin
  Result := Format('LifeTime %f - Inner [%.2f, %.2f, %.2f, %.2f] - Outer [%.2f, %.2f, %.2f, %.2f]',
    [FLifeTime, FColorInner.Channels[0], FColorInner.Channels[1],
     FColorInner.Channels[2], FColorInner.Channels[3], FColorOuter.Channels[0],
     FColorOuter.Channels[1], FColorOuter.Channels[2], FColorOuter.Channels[3]]);
end;
{ @end $88BFBC }

{ @routine $88C11C TPFXLifeColor_SetColorInner }
procedure TPFXLifeColor.SetColorInner(Value: TOSWColor);
begin
  FColorInner.Assign(Value);
end;
{ @end $88C11C }

{ @routine $88C128 TPFXLifeColor_SetColorOuter }
procedure TPFXLifeColor.SetColorOuter(Value: TOSWColor);
begin
  FColorOuter.Assign(Value);
end;
{ @end $88C128 }

{ @routine $88C134 TPFXLifeColor_SetLifeTime }
procedure TPFXLifeColor.SetLifeTime(Value: Single);
begin
  if FLifeTime <> Value then
  begin
    FLifeTime := Value;
    if FLifeTime <= 0 then FLifeTime := 1e-6;
    FInvLifeTime := 1 / FLifeTime;
  end;
end;
{ @end $88C134 }

{ @routine $88C178 TPFXLifeColor_SetSizeScale }
procedure TPFXLifeColor.SetSizeScale(Value: Single);
begin
  if FSizeScale <> Value then
  begin
    FSizeScale := Value;
    FDoScale := FSizeScale <> 1;
  end;
end;
{ @end $88C178 }

{ @routine $88C1A8 TPFXLifeColor_SetRotateAngle }
procedure TPFXLifeColor.SetRotateAngle(Value: Single);
begin
  if FRotateAngle <> Value then
  begin
    FRotateAngle := Value;
    FDoRotate := FRotateAngle <> 0;
  end;
end;
{ @end $88C1A8 }

{ @routine $88C1D8 TPFXLifeColors_Create }
constructor TPFXLifeColors.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TPFXLifeColor);
end;
{ @end $88C1D8 }

procedure TPFXLifeColors.SetItems(Index: Integer; const Value: TPFXLifeColor);
begin
  inherited Items[Index] := Value;
end;

{ @routine $88C214 TPFXLifeColors_GetItems }
function TPFXLifeColors.GetItems(Index: Integer): TPFXLifeColor;
begin
  Result := TPFXLifeColor(inherited Items[Index]);
end;
{ @end $88C214 }

{ @routine $88C228 TPFXLifeColors_Add }
function TPFXLifeColors.Add: TPFXLifeColor;
begin
  Result := inherited Add as TPFXLifeColor;
end;
{ @end $88C228 }

function TPFXLifeColors.FindItemID(ID: Integer): TPFXLifeColor;
begin
  Result := inherited FindItemID(ID) as TPFXLifeColor;
end;

{ @routine $88C240 TPFXLifeColors_MaxLifeTime }
function TPFXLifeColors.MaxLifeTime: Double;
begin
  if Count > 0 then
    Result := Items[Count - 1].FLifeTime
  else
    Result := 1e30;
end;
{ @end $88C240 }

{ @routine $88C284 TPFXLifeColors_RotationsDefined }
function TPFXLifeColors.RotationsDefined: Boolean;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I].FRotateAngle <> 0 then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;
{ @end $88C284 }

{ @routine $88C2C4 TPFXLifeColors_ScalingDefined }
function TPFXLifeColors.ScalingDefined: Boolean;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I].FSizeScale <> 1 then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;
{ @end $88C2C4 }

{ @routine $88C304 TPFXLifeColors_PrepareIntervalRatios }
procedure TPFXLifeColors.PrepareIntervalRatios;
var
  I: Integer;
begin
  for I := 0 to Count - 2 do
    Items[I].FIntervalRatio := 1 / (Items[I + 1].FLifeTime - Items[I].FLifeTime);
end;
{ @end $88C304 }

{ @routine $88C35C TOSWDynamicPFXManager_Create }
constructor TOSWDynamicPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAcceleration := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csVector);
  FFriction := 1;
end;
{ @end $88C35C }

{ @routine $88C3B4 TOSWDynamicPFXManager_Destroy }
destructor TOSWDynamicPFXManager.Destroy;
begin
  FAcceleration.Free;
  inherited Destroy;
end;
{ @end $88C3B4 }

{ @routine $88C3E4 TOSWDynamicPFXManager_DoProgress }
procedure TOSWDynamicPFXManager.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
  Particle: TOSWParticle;
  MaxAge: Double;
  Acceleration: TAffineVector;
  Delta: Single;
  List: POSWParticleArray;
  DoFriction, DoPack: Boolean;
  FrictionScale: Single;
begin
  MaxAge := MaxParticleAge;
  Acceleration := FAcceleration.GetAsAffineVector;
  Delta := Times.DeltaTime;
  DoFriction := FFriction <> 1;
  if DoFriction then
    FrictionScale := OSWGeometry.Power(FFriction, Delta)
  else
    FrictionScale := 1;
  FCurrentTime := Times.NewTime;

  DoPack := False;
  List := FParticles.FDirectList;
  for I := 0 to FParticles.ItemCount - 1 do
  begin
    Particle := List^[I];
    if Times.NewTime - Particle.CreationTime < MaxAge then
    begin
      with Particle do
      begin
        CombineVector(Position, Velocity, Delta);
        CombineVector(Velocity, Acceleration, Delta);
        if DoFriction then
          ScaleVector(Velocity, FrictionScale);
      end;
    end
    else
    begin
      Particle.Free;
      List^[I] := nil;
      DoPack := True;
    end;
  end;
  if DoPack then
    FParticles.Pack;
end;
{ @end $88C3E4 }

{ @routine $88C4FC TOSWDynamicPFXManager_SetAcceleration }
procedure TOSWDynamicPFXManager.SetAcceleration(Value: TOSWCoordinates);
begin
  FAcceleration.Assign(Value);
end;
{ @end $88C4FC }

{ @routine $88C508 TOSWLifeColoredPFXManager_Create }
constructor TOSWLifeColoredPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLifeColors := TPFXLifeColors.Create(Self);
  FColorInner := TOSWColor.CreateInitialized(Self, clrYellow);
  FColorOuter := TOSWColor.CreateInitialized(Self, NullHmgVector);
  with LifeColors.Add do LifeTime := 3;
  FParticleSize := 1;
  FMixLSDiff0 := False;
  FMixLSDiff0Factor := 0.25;
end;
{ @end $88C508 }

{ @routine $88C5C4 TOSWLifeColoredPFXManager_Destroy }
destructor TOSWLifeColoredPFXManager.Destroy;
begin
  LifeColors.Free;
  FColorInner.Free;
  FColorOuter.Free;
  inherited Destroy;
end;
{ @end $88C5C4 }

{ @routine $88C60C TOSWLifeColoredPFXManager_SetColorInner }
procedure TOSWLifeColoredPFXManager.SetColorInner(Value: TOSWColor);
begin
  FColorInner.Assign(Value);
end;
{ @end $88C60C }

{ @routine $88C618 TOSWLifeColoredPFXManager_SetColorOuter }
procedure TOSWLifeColoredPFXManager.SetColorOuter(Value: TOSWColor);
begin
  FColorOuter.Assign(Value);
end;
{ @end $88C618 }

{ @routine $88C624 TOSWLifeColoredPFXManager_SetLifeColors }
procedure TOSWLifeColoredPFXManager.SetLifeColors(Value: TPFXLifeColors);
begin
  LifeColors.Assign(Value);
end;
{ @end $88C624 }

{ @routine $88C634 TOSWLifeColoredPFXManager_InitializeRendering }
procedure TOSWLifeColoredPFXManager.InitializeRendering(var RCI: TRenderContextInfo);
var
  I, N: Integer;
begin
  N := LifeColors.Count;
  FLifeColorsLookup := TList.Create;
  FLifeColorsLookup.Capacity := N;
  for I := 0 to N - 1 do
    FLifeColorsLookup.Add(LifeColors[I]);
  FLifeRotations := LifeColors.RotationsDefined;
  FLifeScalings := LifeColors.ScalingDefined;
  LifeColors.PrepareIntervalRatios;
  if FMixLSDiff0 and (FRenderer.Scene.Lights.Count > 0) and (FRenderer.Scene.Lights.First <> nil) then
    SetVector(FLightDiffuse, TOSWLightSource(FRenderer.Scene.Lights.First).Diffuse.Channels);
end;
{ @end $88C634 }

{ @routine $88C708 TOSWLifeColoredPFXManager_FinalizeRendering }
procedure TOSWLifeColoredPFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
  FLifeColorsLookup.Free;
end;
{ @end $88C708 }

{ @routine $88C714 TOSWLifeColoredPFXManager_MaxParticleAge }
function TOSWLifeColoredPFXManager.MaxParticleAge: Single;
begin
  Result := LifeColors.MaxLifeTime;
end;
{ @end $88C714 }

{ @routine $88C730 TOSWLifeColoredPFXManager_ComputeColors }
procedure TOSWLifeColoredPFXManager.ComputeColors(var LifeTime: Single; var Inner, Outer: TVector);
var
   i, k, n : Integer;
   MixFactor: PSingle;
   f : Single;
   lck, lck1 : TPFXLifeColor;
begin
   with LifeColors do begin
      n:=Count-1;
      if n<0 then begin
         inner:=FColorInner.Channels;
         outer:=FColorOuter.Channels;
      end else begin
         if n>0 then begin
            k:=-1;
            for i:=0 to n do
               if TPFXLifeColor(FLifeColorsLookup.List[i]).LifeTime<lifeTime then k:=i;
            if k<n then Inc(k);
         end else k:=0;
         case k of
            0 : begin
               lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
               f:=lifeTime*lck.FInvLifeTime;
               VectorLerp(FColorInner.Channels, lck.FColorInner.Channels, f, inner);
               VectorLerp(FColorOuter.Channels, lck.FColorOuter.Channels, f, outer);
            end;
         else
            lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
            lck1:=TPFXLifeColor(FLifeColorsLookup.List[k-1]);
            f:=(lifeTime-lck1.LifeTime)*lck1.FIntervalRatio;
            VectorLerp(lck1.FColorInner.Channels, lck.FColorInner.Channels, f, inner);
            VectorLerp(lck1.FColorOuter.Channels, lck.FColorOuter.Channels, f, outer);
         end;
      end;
   end;
   if FMixLSDiff0 then begin
      MixFactor := @FMixLSDiff0Factor;
      inner[0] := inner[0] + (FLightDiffuse[0] - inner[0]) * MixFactor^;
      inner[1] := inner[1] + (FLightDiffuse[1] - inner[1]) * MixFactor^;
      inner[2] := inner[2] + (FLightDiffuse[2] - inner[2]) * MixFactor^;
      outer[0] := outer[0] + (FLightDiffuse[0] - outer[0]) * MixFactor^;
      outer[1] := outer[1] + (FLightDiffuse[1] - outer[1]) * MixFactor^;
      outer[2] := outer[2] + (FLightDiffuse[2] - outer[2]) * MixFactor^;
   end;
end;
{ @end $88C730 }

{ @routine $88C92C TOSWLifeColoredPFXManager_ComputeInnerColor }
procedure TOSWLifeColoredPFXManager.ComputeInnerColor(var LifeTime: Single; var Inner: TVector);
var
   MixFactor: PSingle;
   i, k, n : Integer;
   f : Single;
   lck, lck1 : TPFXLifeColor;
   lifeColorsLookupList : PPointerList;
begin
   with LifeColors do begin
      n:=Count-1;
      if n<0 then
         inner:=FColorInner.Channels
      else begin
         lifeColorsLookupList:=FLifeColorsLookup.List;
         if n>0 then begin
            k:=-1;
            for i:=0 to n do
               if TPFXLifeColor(lifeColorsLookupList[i]).LifeTime<lifeTime then k:=i;
            if k<n then Inc(k);
         end else k:=0;
         if k=0 then begin
            lck:=TPFXLifeColor(lifeColorsLookupList[k]);
            f:=lifeTime*lck.FInvLifeTime;
            VectorLerp(FColorInner.Channels, lck.FColorInner.Channels, f, inner);
         end else begin
            lck:=TPFXLifeColor(lifeColorsLookupList[k]);
            lck1:=TPFXLifeColor(lifeColorsLookupList[k-1]);
            f:=(lifeTime-lck1.LifeTime)*lck1.FIntervalRatio;
            VectorLerp(lck1.FColorInner.Channels, lck.FColorInner.Channels, f, inner);
         end;
      end;
   end;
   if FMixLSDiff0 then begin
      MixFactor := @FMixLSDiff0Factor;
      inner[0] := inner[0] + (FLightDiffuse[0] - inner[0]) * MixFactor^;
      inner[1] := inner[1] + (FLightDiffuse[1] - inner[1]) * MixFactor^;
      inner[2] := inner[2] + (FLightDiffuse[2] - inner[2]) * MixFactor^;
   end;
end;
{ @end $88C92C }

{ @routine $88CA60 TOSWLifeColoredPFXManager_ComputeOuterColor }
procedure TOSWLifeColoredPFXManager.ComputeOuterColor(var LifeTime: Single; var Outer: TVector);
var
   i, k, n : Integer;
   MixFactor: PSingle;
   f : Single;
   lck, lck1 : TPFXLifeColor;
begin
   with LifeColors do begin
      n:=Count-1;
      if n<0 then
         outer:=FColorOuter.Channels
      else begin
         if n>0 then begin
            k:=-1;
            for i:=0 to n do
               if TPFXLifeColor(FLifeColorsLookup.List[i]).LifeTime<lifeTime then k:=i;
            if k<n then Inc(k);
         end else k:=0;
         case k of
            0 : begin
               lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
               f:=lifeTime*lck.FInvLifeTime;
               VectorLerp(FColorOuter.Channels, lck.FColorOuter.Channels, f, outer);
            end;
         else
            lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
            lck1:=TPFXLifeColor(FLifeColorsLookup.List[k-1]);
            f:=(lifeTime-lck1.LifeTime)*lck1.FIntervalRatio;
            VectorLerp(lck1.FColorOuter.Channels, lck.FColorOuter.Channels, f, outer);
         end;
      end;
   end;
   if FMixLSDiff0 then begin
      MixFactor := @FMixLSDiff0Factor;
      outer[0] := outer[0] + (FLightDiffuse[0] - outer[0]) * MixFactor^;
      outer[1] := outer[1] + (FLightDiffuse[1] - outer[1]) * MixFactor^;
      outer[2] := outer[2] + (FLightDiffuse[2] - outer[2]) * MixFactor^;
   end;
end;
{ @end $88CA60 }

{ @routine $88CB9C TOSWLifeColoredPFXManager_ComputeSizeScale }
function TOSWLifeColoredPFXManager.ComputeSizeScale(var LifeTime: Single; var SizeScale: Single): Boolean;
var
   i, k, n : Integer;
   f : Single;
   lck, lck1 : TPFXLifeColor;
begin
   with LifeColors do begin
      n:=Count-1;
      if n<0 then
         Result:=False
      else begin
         if n>0 then begin
            k:=-1;
            for i:=0 to n do
               if TPFXLifeColor(FLifeColorsLookup.List[i]).LifeTime<lifeTime then k:=i;
            if k<n then Inc(k);
         end else k:=0;
         case k of
            0 : begin
               lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
               Result:=lck.FDoScale;
               if Result then begin
                  f:=lifeTime*lck.FInvLifeTime;
                  sizeScale:=OSWGeometry.Lerp(1, lck.FSizeScale, f);
               end;
            end;
         else
            lck:=TPFXLifeColor(FLifeColorsLookup.List[k]);
            lck1:=TPFXLifeColor(FLifeColorsLookup.List[k-1]);
            Result:=lck.FDoScale or lck1.FDoScale;
            if Result then begin
               f:=(lifeTime-lck1.LifeTime)*lck1.FIntervalRatio;
               sizeScale:=OSWGeometry.Lerp(lck1.FSizeScale, lck.FSizeScale, f);
            end;
         end;
      end;
   end;
end;
{ @end $88CB9C }

{ @routine $88CCA0 TOSWLifeColoredPFXManager_ComputeRotateAngle }
function TOSWLifeColoredPFXManager.ComputeRotateAngle(var LifeTime: Single; var RotateAngle: Single): Boolean;
var
   i, k, n : Integer;
   f : Single;
   lck, lck1 : TPFXLifeColor;
begin
   with LifeColors do begin
      n:=Count-1;
      if n<0 then
         Result:=False
      else begin
         if n>0 then begin
            k:=-1;
            for i:=0 to n do
               if Items[i].LifeTime<lifeTime then k:=i;
            if k<n then Inc(k);
         end else k:=0;
         case k of
            0 : begin
               lck:=LifeColors[k];
               Result:=lck.FDoRotate;
               if Result then
               begin
                  f := lifeTime*lck.FInvLifeTime;
                  rotateAngle := OSWGeometry.Lerp(1, lck.FRotateAngle, f);
               end;
            end;
         else
            lck:=LifeColors[k];
            lck1:=LifeColors[k-1];
            Result:=lck.FDoRotate or lck1.FDoRotate;
            if Result then
            begin
               f:=(lifeTime-lck1.LifeTime)*lck1.FIntervalRatio;
               rotateAngle := OSWGeometry.Lerp(lck1.FRotateAngle, lck.FRotateAngle, f);
            end;
         end;
      end;
   end;
end;
{ @end $88CCA0 }

{ @routine $88CDC4 TOSWLifeColoredPFXManager_RotateVertexBuf }
procedure TOSWLifeColoredPFXManager.RotateVertexBuf(Buffer: TAffineVectorList; LifeTime: Single; const Axis: TAffineVector; Rotation: Single);
var
  Angle: Single;
  Matrix: TMatrix;
  Radians: Single;
  HasRotation: Boolean;
begin
  Angle := 0;
  HasRotation := ComputeRotateAngle(LifeTime, Angle);
  Angle := Angle + Rotation;
  if HasRotation or (Angle <> 0) then
  begin
    Radians := DegToRad(Angle);
    Matrix := CreateRotationMatrix(Axis, Radians);
    Buffer.TransformAsVectors(Matrix);
  end;
end;
{ @end $88CDC4 }

procedure TOSWCustomPFXManager.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
  List: POSWParticleArray;
  Particle: TOSWParticle;
  DefaultProgress, KillParticle, DoPack: Boolean;
begin
  if Assigned(FOnProgress) then
  begin
    DefaultProgress := False;
    FOnProgress(Self, Times, DefaultProgress);
    if DefaultProgress then inherited DoProgress(Times);
  end
  else
    inherited DoProgress(Times);
  if Assigned(FOnParticleProgress) then
  begin
    DoPack := False;
    List := FParticles.FDirectList;
    for I := 0 to FParticles.ItemCount - 1 do
    begin
      KillParticle := True;
      Particle := List^[I];
      FOnParticleProgress(Self, Times, Particle, KillParticle);
      if KillParticle then
      begin
        Particle.Free;
        List^[I] := nil;
        DoPack := True;
      end;
    end;
    if DoPack then FParticles.Pack;
  end;
end;

function TOSWCustomPFXManager.TexturingMode: Cardinal;
begin
  Result := 0;
end;

procedure TOSWCustomPFXManager.InitializeRendering(var RCI: TRenderContextInfo);
begin
  inherited InitializeRendering(RCI);
  if Assigned(FOnInitializeRendering) then FOnInitializeRendering(Self, RCI);
end;

procedure TOSWCustomPFXManager.BeginParticles(var RCI: TRenderContextInfo);
begin
  if Assigned(FOnBeginParticles) then FOnBeginParticles(Self, RCI);
end;

procedure TOSWCustomPFXManager.RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle);
begin
  if Assigned(FOnRenderParticle) then FOnRenderParticle(Self, Particle, RCI);
end;

procedure TOSWCustomPFXManager.EndParticles(var RCI: TRenderContextInfo);
begin
  if Assigned(FOnEndParticles) then FOnEndParticles(Self, RCI);
end;

procedure TOSWCustomPFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
  if Assigned(FOnFinalizeRendering) then FOnFinalizeRendering(Self, RCI);
  inherited FinalizeRendering(RCI);
end;

function TOSWCustomPFXManager.ParticleCount: Integer;
begin
  if Assigned(FOnGetParticleCountEvent) then Result := FOnGetParticleCountEvent(Self)
  else Result := FParticles.FItemList.Count;
end;

constructor TOSWPolygonPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNbSides := 6;
end;

destructor TOSWPolygonPFXManager.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWPolygonPFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWPolygonPFXManager then
    with TOSWPolygonPFXManager(Source) do
    begin
      Self.SetNbSides(FNbSides);
      Self.SetLifeColors(LifeColors);
      Self.SetColorInner(FColorInner);
      Self.SetColorOuter(FColorOuter);
      Self.FParticleSize := FParticleSize;
      Self.FMixLSDiff0 := FMixLSDiff0;
      Self.FMixLSDiff0Factor := FMixLSDiff0Factor;
      Self.SetAcceleration(FAcceleration);
      Self.FFriction := FFriction;
      Self.FBlendingMode := FBlendingMode;
      Self.SetRenderer(FRenderer);
      Self.SetParticles(FParticles);
      Self.FOnCreateParticle := FOnCreateParticle;
      Self.LibManagerName := LibManagerName;
      Self.FZTest := FZTest;
      Self.FZSort := FZSort;
      Self.FNoFog := FNoFog;
    end;
end;

function TOSWPolygonPFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ModeName: AnsiString;
  Scalar: Single;
  Number: Integer;
  Vector: TVector;
  Flag: Boolean;
  ColorsNode, ColorNode: TOSWParserStruct;
  LifeColor: TPFXLifeColor;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Number := FNbSides;
  Node.DoAsInteger(Number, 'NbSides');
  SetNbSides(Number);
  Scalar := FParticleSize;
  Node.DoAsSingle(Scalar, 'ParticleSize');
  FParticleSize := Scalar;
  Vector := FColorInner.Channels;
  Node.DoAsColor(Vector, 'ColorInner', 4);
  FColorInner.SetColorVector(Vector);
  Vector := FColorOuter.Channels;
  Node.DoAsColor(Vector, 'ColorOuter', 4);
  FColorOuter.SetColorVector(Vector);
  ColorsNode := Node.GetChild('LifeColors');
  for Number := 0 to ColorsNode.GetCount - 1 do
  begin
    ColorNode := ColorsNode.GetChildByIndex(Number);
    LifeColor := LifeColors.Add;
    if ColorNode.DoAsSingle(Scalar, 'LifeTime') then LifeColor.SetLifeTime(Scalar);
    if ColorNode.DoAsSingle(Scalar, 'RotateAngle') then LifeColor.SetRotateAngle(Scalar);
    if ColorNode.DoAsSingle(Scalar, 'SizeScale') then LifeColor.SetSizeScale(Scalar);
    Vector := LifeColor.FColorInner.Channels;
    ColorNode.DoAsColor(Vector, 'ColorInner', 4);
    LifeColor.FColorInner.SetColorVector(Vector);
    Vector := LifeColor.FColorOuter.Channels;
    ColorNode.DoAsColor(Vector, 'ColorOuter', 4);
    LifeColor.FColorOuter.SetColorVector(Vector);
  end;
  Scalar := FFriction;
  Node.DoAsSingle(Scalar, 'Friction');
  FFriction := Scalar;
  ModeName := cTBlendingMode[Ord(FBlendingMode)];
  Node.DoAsString(ModeName, 'BlendingMode');
  FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, ModeName, Ord(FBlendingMode)));
  Vector := FAcceleration.FCoords;
  Node.DoAsVector(Vector, 'Acceleration', 3);
  FAcceleration.SetAsVector(Vector);
  Flag := FMixLSDiff0;
  Node.DoAsBoolean(Flag, 'MixLSDiff0');
  FMixLSDiff0 := Flag;
  Scalar := FMixLSDiff0Factor;
  Node.DoAsSingle(Scalar, 'MixLSDiff0Factor');
  FMixLSDiff0Factor := Scalar;
  Flag := FZTest;
  Node.DoAsBoolean(Flag, 'ZTest');
  FZTest := Flag;
  Flag := FZSort;
  Node.DoAsBoolean(Flag, 'ZSort');
  FZSort := Flag;
  Flag := FNoFog;
  Node.DoAsBoolean(Flag, 'NoFog');
  FNoFog := Flag;
  Result := True;
end;

function TOSWPolygonPFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  ColorsNode, ColorNode: TOSWParserStruct;
  ModeName: AnsiString;
  Scalar: Single;
  Vector: TVector;
  Flag: Boolean;
  I: Integer;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Scalar := FParticleSize;
    Node.DoAsSingle(Scalar, 'ParticleSize');
    Vector := FColorInner.Channels;
    Node.DoAsColor(Vector, 'ColorInner', 4);
    Vector := FColorOuter.Channels;
    Node.DoAsColor(Vector, 'ColorOuter', 4);
    ColorsNode := Node.AddChild('LifeColors');
    for I := 0 to LifeColors.Count - 1 do
    begin
      ColorNode := ColorsNode.AddChild(IntToStr(I));
      Scalar := LifeColors[I].FLifeTime;
      ColorNode.DoAsSingle(Scalar, 'LifeTime');
      Scalar := LifeColors[I].FRotateAngle;
      ColorNode.DoAsSingle(Scalar, 'RotateAngle');
      Scalar := LifeColors[I].FSizeScale;
      ColorNode.DoAsSingle(Scalar, 'SizeScale');
      Vector := LifeColors[I].FColorInner.Channels;
      ColorNode.DoAsColor(Vector, 'ColorInner', 4);
      Vector := LifeColors[I].FColorOuter.Channels;
      ColorNode.DoAsColor(Vector, 'ColorOuter', 4);
    end;
    Scalar := FFriction;
    Node.DoAsSingle(Scalar, 'Friction');
    ModeName := cTBlendingMode[Ord(FBlendingMode)];
    Node.DoAsString(ModeName, 'BlendingMode');
    Vector := FAcceleration.FCoords;
    Node.DoAsVector(Vector, 'Acceleration', 3);
    Flag := FMixLSDiff0;
    Node.DoAsBoolean(Flag, 'MixLSDiff0');
    Scalar := FMixLSDiff0Factor;
    Node.DoAsSingle(Scalar, 'MixLSDiff0Factor');
    Flag := FZTest;
    Node.DoAsBoolean(Flag, 'ZTest');
    Flag := FZSort;
    Node.DoAsBoolean(Flag, 'ZSort');
    Flag := FNoFog;
    Node.DoAsBoolean(Flag, 'NoFog');
    Result := True;
  end;
end;

procedure TOSWPolygonPFXManager.SetNbSides(const Value: Integer);
begin
  if FNbSides <> Value then
  begin
    FNbSides := Value;
    if FNbSides < 3 then FNbSides := 3;
    NotifyChange(Self);
  end;
end;

function TOSWPolygonPFXManager.TexturingMode: Cardinal;
begin
  Result := 0;
end;

procedure TOSWPolygonPFXManager.InitializeRendering(var RCI: TRenderContextInfo);
var
  I: Integer;
  Matrix: TMatrix;
  Sin, Cos: Single;
begin
  inherited InitializeRendering(RCI);
  glGetFloatv($0BA6, @Matrix);
  for I := 0 to 2 do
  begin
    FViewRight[I] := Matrix[I][0] * FParticleSize;
    FViewUp[I] := Matrix[I][1] * FParticleSize;
  end;
  FVertices := TAffineVectorList.Create;
  FVertices.SetCapacity(FNbSides);
  for I := 0 to FNbSides - 1 do
  begin
    OSWGeometry.SinCos(I * c2PI / FNbSides, Sin, Cos);
    FVertices.Add(VectorCombine(FViewRight, FViewUp, Cos, Sin));
  end;
  FVertexBuffer := TAffineVectorList.Create;
  FVertexBuffer.SetCount(FVertices.Count);
end;

procedure TOSWPolygonPFXManager.BeginParticles(var RCI: TRenderContextInfo);
begin
  ApplyBlendingMode(RCI);
end;

procedure TOSWPolygonPFXManager.RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle);
var
  I: Integer;
  LifeTime, Scale: Single;
  Inner, Outer: TVector;
  Position: TAffineVector;
  Vertices: PAffineVectorArray;
begin
  LifeTime := FCurrentTime - Particle.CreationTime;
  ComputeColors(LifeTime, Inner, Outer);
  Position := Particle.Position;
  Vertices := FVertexBuffer.Data;
  for I := 0 to FVertexBuffer.Count - 1 do Vertices^[I] := FVertices[I];
  if FLifeRotations or (Particle.Rotation <> 0) then
    RotateVertexBuf(FVertexBuffer, LifeTime, AffineVectorMake(RCI.CameraDirection), Particle.Rotation);

  if FLifeScalings or (Particle.EffectScale <> 1) then
  begin
    if FLifeScalings and ComputeSizeScale(LifeTime, Scale) then
      Scale := Scale * Particle.EffectScale
    else
      Scale := Particle.EffectScale;
    for I := 0 to FVertexBuffer.Count - 1 do
      Vertices^[I] := VectorCombine(Vertices^[I], Position, Scale, 1);
  end
  else
    FVertexBuffer.Translate(Position);

  glBegin(6);
  glColor4fv(@Inner);
  glVertex3fv(@Position);
  glColor4fv(@Outer);
  for I := 0 to FVertexBuffer.Count - 1 do glVertex3fv(@Vertices^[I]);
  glVertex3fv(@Vertices^[0]);
  glEnd;
end;

procedure TOSWPolygonPFXManager.EndParticles(var RCI: TRenderContextInfo);
begin
  UnApplyBlendingMode(RCI);
end;

procedure TOSWPolygonPFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
  FVertexBuffer.Free;
  FVertices.Free;
  inherited FinalizeRendering(RCI);
end;

{ @routine $88CE30 TOSWBaseSpritePFXManager_Create }
constructor TOSWBaseSpritePFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTextureHandle := TOSWTextureHandle.Create;
  FSpritesPerTexture := sptOne;
  FAspectRatio := 1;
  FMaterialLibrary := nil;
  FShareLibMaterialName := '';
  FShareLibMaterial := nil;
  FZTest := True;
end;
{ @end $88CE30 }

{ @routine $88CEA8 TOSWBaseSpritePFXManager_Destroy }
destructor TOSWBaseSpritePFXManager.Destroy;
begin
  FTextureHandle.Free;
  FShareSprites := nil;
  inherited Destroy;
end;
{ @end $88CEA8 }

{ @routine $88CEE0 TOSWBaseSpritePFXManager_SetSpritesPerTexture }
procedure TOSWBaseSpritePFXManager.SetSpritesPerTexture(const Value: TSpritesPerTexture);
begin
  if Value <> FSpritesPerTexture then
  begin
    FSpritesPerTexture := Value;
    FTextureHandle.DestroyHandle;
    NotifyChange(Self);
  end;
end;
{ @end $88CEE0 }

{ @routine $88CF08 TOSWBaseSpritePFXManager_SetColorMode }
procedure TOSWBaseSpritePFXManager.SetColorMode(const Value: TSpriteColorMode);
begin
  if Value <> FColorMode then
  begin
    FColorMode := Value;
    NotifyChange(Self);
  end;
end;
{ @end $88CF08 }

{ @routine $88CF24 TOSWBaseSpritePFXManager_SetAspectRatio }
procedure TOSWBaseSpritePFXManager.SetAspectRatio(Value: Single);
begin
  if FAspectRatio <> Value then
  begin
    FAspectRatio := ClampValue(Value, 0.001, 1000);
    NotifyChange(Self);
  end;
end;
{ @end $88CF24 }

{ @routine $88CF60 TOSWBaseSpritePFXManager_StoreAspectRatio }
function TOSWBaseSpritePFXManager.StoreAspectRatio: Boolean;
begin
  Result := FAspectRatio <> 1;
end;
{ @end $88CF60 }

{ @routine $88CF7C TOSWBaseSpritePFXManager_SetRotation }
procedure TOSWBaseSpritePFXManager.SetRotation(Value: Single);
begin
  if FRotation <> Value then
  begin
    FRotation := Value;
    NotifyChange(Self);
  end;
end;
{ @end $88CF7C }

procedure TOSWBaseSpritePFXManager.SetShareSprites(const Value: TOSWBaseSpritePFXManager);
begin
  if FShareSprites <> Value then
  begin
    if Assigned(FShareSprites) then FShareSprites.RemoveFreeNotification(Self);
    FShareSprites := Value;
    if Assigned(FShareSprites) then FShareSprites.FreeNotification(Self);
  end;
end;

{ @routine $88CFA4 TOSWBaseSpritePFXManager_SetShareMaterialLibrary }
procedure TOSWBaseSpritePFXManager.SetShareMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  if Value <> FMaterialLibrary then
  begin
    FMaterialLibrary := nil;
    if Value <> FMaterialLibrary then FMaterialLibrary := Value;
    SetShareLibMaterialName(FShareLibMaterialName);
  end;
end;
{ @end $88CFA4 }

{ @routine $88CFCC TOSWBaseSpritePFXManager_SetShareLibMaterialName }
procedure TOSWBaseSpritePFXManager.SetShareLibMaterialName(const Value: AnsiString);
var
  Material: TOSWLibMaterial;
begin
  if Assigned(FMaterialLibrary) then
    Material := FMaterialLibrary.LibMaterialByName(Value)
  else
    Material := nil;
  FShareLibMaterialName := Value;
  if Material <> FShareLibMaterial then FShareLibMaterial := Material;
end;
{ @end $88CFCC }

{ @routine $88D00C TOSWBaseSpritePFXManager_SetShareLibMaterial }
procedure TOSWBaseSpritePFXManager.SetShareLibMaterial(const Value: TOSWLibMaterial);
begin
  if (FMaterialLibrary <> nil) and (Value <> FShareLibMaterial) then
  begin
    FShareLibMaterial := Value;
    if Assigned(FShareLibMaterial) then FShareLibMaterialName := FShareLibMaterial.Name
    else FShareLibMaterialName := '';
  end;
end;
{ @end $88D00C }

{ @routine $88D04C TOSWBaseSpritePFXManager_BindTexture }
procedure TOSWBaseSpritePFXManager.BindTexture(var RCI: TRenderContextInfo);
var
  Bitmap: TOSWBitmap32;
  Width, Height, InternalFormat: Integer;
begin
  if Assigned(FShareLibMaterial) then
    RCI.States.SetGLCurrentTexture(0, $0DE1, FShareLibMaterial.Material.GetTexture.GetHandle)
  else if Assigned(FShareSprites) then
    FShareSprites.BindTexture(RCI)
  else if FTextureHandle.Handle = 0 then
  begin
    FTextureHandle.AllocateHandle;
    glBindTexture($0DE1, FTextureHandle.Handle);
    glHint($0C50, $1102);
    glPixelStorei($0CF5, 4);
    glPixelStorei($0CF2, 0);
    glPixelStorei($0CF3, 0);
    glPixelStorei($0CF4, 0);
    glTexParameteri($0DE1, $2801, $2703);
    glTexParameteri($0DE1, $2800, $2601);
    Bitmap := TOSWBitmap32.Create;
    try
      InternalFormat := $1908;
      PrepareImage(Bitmap, InternalFormat);
      Width := Bitmap.FWidth;
      Height := Bitmap.FHeight;
      Bitmap.RegisterAsOpenGLTexture($0DE1, miLinearMipmapLinear, InternalFormat, Width, Height);
    finally
      Bitmap.Free;
    end;
  end
  else
    RCI.States.SetGLCurrentTexture(0, $0DE1, FTextureHandle.Handle);
end;
{ @end $88D04C }

{ @routine $88D1C0 TOSWBaseSpritePFXManager_TexturingMode }
function TOSWBaseSpritePFXManager.TexturingMode: Cardinal;
begin
  Result := $0DE1;
end;
{ @end $88D1C0 }

{ @routine $88D1C8 TOSWBaseSpritePFXManager_InitializeRendering }
procedure TOSWBaseSpritePFXManager.InitializeRendering(var RCI: TRenderContextInfo);
var
  I: Integer;
  Matrix: TMatrix;
  Sin, Cos, Width, Height: Single;
begin
  inherited InitializeRendering(RCI);
  glGetFloatv($0BA6, @Matrix);
  Width := Sqrt(FAspectRatio) * FParticleSize;
  Height := Sqr(FParticleSize) / Width;
  for I := 0 to 2 do
  begin
    FViewRight[I] := Matrix[I][0] * Width;
    FViewUp[I] := Matrix[I][1] * Height;
    FViewDirection[I] := Matrix[I][2];
  end;
  FVertices := TAffineVectorList.Create;
  for I := 0 to 3 do
  begin
    OSWGeometry.SinCos(I * cPiDiv2 + cPIdiv4, Sin, Cos);
    FVertices.Add(VectorCombine(FViewRight, FViewUp, Cos, Sin));
  end;
  if FRotation <> 0 then
  begin
    Matrix := CreateRotationMatrix(FViewDirection, -FRotation);
    FVertices.TransformAsPoints(Matrix);
  end;
  FVertexBuffer := TAffineVectorList.Create;
  FVertexBuffer.SetCount(FVertices.Count);
end;
{ @end $88D1C8 }

{ @routine $88D31C TOSWBaseSpritePFXManager_BeginParticles }
procedure TOSWBaseSpritePFXManager.BeginParticles(var RCI: TRenderContextInfo);
begin
  if FNoFog then
  begin
    FFogWasEnabled := stFog in RCI.States.EnabledStates;
    RCI.States.UnSetGLState(stFog);
    Inc(RCI.FogDisabledCount);
  end;
  if not FZTest then
  begin
    FPreviousZTest := stDepthTest in RCI.States.EnabledStates;
    if FPreviousZTest then RCI.States.Disable(stDepthTest);
  end;
  BindTexture(RCI);
  if FColorMode = scmNone then glTexEnvi($2300, $2200, $1E01)
  else glTexEnvi($2300, $2200, $2100);
  ApplyBlendingMode(RCI);
  if FColorMode <> scmFade then glBegin(7);
end;
{ @end $88D31C }

{ @routine $88D440 TOSWBaseSpritePFXManager_RenderParticle }
procedure TOSWBaseSpritePFXManager.RenderParticle(var RCI: TRenderContextInfo; Particle: TOSWParticle);
var
  LifeTime, Scale: Single;
  Inner, Outer: TVector;
  Position: TAffineVector;
  Vertices: PAffineVectorArray;
  I: Integer;
  TexCoords: PSpriteTexCoords;
  SpriteCount: TSpritesPerTexture;

  // @nested $88D3C8 IssueVertices
  procedure IssueVertices; // @addr $88D3C8 @ida "void __cdecl $name(void *Frame);"
  begin
    glTexCoord2fv(@TexCoords^[0]);
    glVertex3fv(@Vertices^[0]);
    glTexCoord2fv(@TexCoords^[1]);
    glVertex3fv(@Vertices^[1]);
    glTexCoord2fv(@TexCoords^[2]);
    glVertex3fv(@Vertices^[2]);
    glTexCoord2fv(@TexCoords^[3]);
    glVertex3fv(@Vertices^[3]);
  end;

begin
  LifeTime := FCurrentTime - Particle.CreationTime;
  if Assigned(FShareSprites) then SpriteCount := FShareSprites.FSpritesPerTexture
  else SpriteCount := FSpritesPerTexture;
  case SpriteCount of
    sptFour: TexCoords := @SpriteAtlasTexCoords[Particle.ID and 3];
  else
    TexCoords := Pointer(@SpriteTexCoords[0]);
  end;

  Position := Particle.Position;
  Vertices := FVertexBuffer.Data;
  Scale := 1;
  for I := 0 to FVertexBuffer.Count - 1 do Vertices^[I] := FVertices[I];
  if FLifeRotations or (Particle.Rotation <> 0) then
    RotateVertexBuf(FVertexBuffer, LifeTime, AffineVectorMake(RCI.CameraDirection), Particle.Rotation);

  if FLifeScalings or (Particle.EffectScale <> 1) then
  begin
    if FLifeScalings and ComputeSizeScale(LifeTime, Scale) then
      Scale := Scale * Particle.EffectScale
    else
      Scale := Particle.EffectScale;
    for I := 0 to FVertexBuffer.Count - 1 do
      Vertices^[I] := VectorCombine(Vertices^[I], Position, Scale, 1);
  end
  else
    FVertexBuffer.Translate(Position);

  case FColorMode of
    scmFade:
      begin
        ComputeColors(LifeTime, Inner, Outer);
        glBegin(6);
        glColor4fv(@Inner);
        glTexCoord2f((TexCoords^[0][0] + TexCoords^[2][0]) * 0.5,
          (TexCoords^[0][1] + TexCoords^[2][1]) * 0.5);
        glVertex3fv(@Position);
        glColor4fv(@Outer);
        IssueVertices;
        glTexCoord2fv(@TexCoords^[0]);
        glVertex3fv(@Vertices^[0]);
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
    scmNone: IssueVertices;
  end;
end;
{ @end $88D440 }

{ @routine $88D6F0 TOSWBaseSpritePFXManager_EndParticles }
procedure TOSWBaseSpritePFXManager.EndParticles(var RCI: TRenderContextInfo);
begin
  if FColorMode <> scmFade then glEnd;
  UnApplyBlendingMode(RCI);
  if not FZTest and FPreviousZTest then RCI.States.Enable(stDepthTest);
  if FNoFog then
  begin
    RCI.States.SetGLState(stFog, FFogWasEnabled);
    Dec(RCI.FogDisabledCount);
  end;
end;
{ @end $88D6F0 }

{ @routine $88D73C TOSWBaseSpritePFXManager_FinalizeRendering }
procedure TOSWBaseSpritePFXManager.FinalizeRendering(var RCI: TRenderContextInfo);
begin
  FVertexBuffer.Free;
  FVertices.Free;
  inherited FinalizeRendering(RCI);
end;
{ @end $88D73C }

constructor TOSWCustomSpritePFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FColorMode := scmInner;
  FSpritesPerTexture := sptOne;
end;

destructor TOSWCustomSpritePFXManager.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWCustomSpritePFXManager.PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer);
begin
  if Assigned(FOnPrepareTextureImage) then FOnPrepareTextureImage(Self, Bitmap, Format);
end;

constructor TOSWPointLightPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTexMapSize := 5;
  FColorMode := scmInner;
end;

destructor TOSWPointLightPFXManager.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWPointLightPFXManager.SetTexMapSize(const Value: Integer);
begin
  if Value <> FTexMapSize then
  begin
    FTexMapSize := Value;
    if FTexMapSize < 3 then FTexMapSize := 3;
    if FTexMapSize > 9 then FTexMapSize := 9;
    NotifyChange(Self);
  end;
end;

procedure TOSWPointLightPFXManager.PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer);
var
  Size, HalfSize, X, Y, Color: Integer;
  InvHalfSize, Radius2, DY2: Single;
  Top, Bottom: POSWPixel32Array;
begin
  Size := 1 shl FTexMapSize;
  Bitmap.SetWidth(Size);
  Bitmap.SetHeight(Size);
  Format := $190A;
  HalfSize := Size div 2;
  InvHalfSize := 1 / HalfSize;
  for Y := 0 to HalfSize - 1 do
  begin
    DY2 := Sqr((Y + 0.5 - HalfSize) * InvHalfSize);
    Top := Bitmap.ScanLine[Y];
    Bottom := Bitmap.ScanLine[Size - 1 - Y];
    for X := 0 to HalfSize - 1 do
    begin
      Radius2 := Sqr((X + 0.5 - HalfSize) * InvHalfSize) + DY2;
      if Radius2 < 1 then
      begin
        Color := OSWGeometry.Trunc((1 - Sqrt(Radius2)) * 256);
        Color := Color + (Color shl 8) + (Color shl 16) + (Color shl 24);
      end
      else Color := 0;
      PInteger(@Top^[X])^ := Color;
      PInteger(@Bottom^[X])^ := Color;
      PInteger(@Top^[Size - 1 - X])^ := Color;
      PInteger(@Bottom^[Size - 1 - X])^ := Color;
    end;
  end;
end;

// @unit-initialization $88D820
initialization
  RegisterOSWCollectionItemClass(TOSWSourcePFXEffect);
// @unit-finalization $88D764
finalization
  UnregisterOSWCollectionItemClass(TOSWSourcePFXEffect);
end.
