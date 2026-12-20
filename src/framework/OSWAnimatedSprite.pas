unit OSWAnimatedSprite;

interface

uses Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWTexture, OSWCadencer, OSWGeometry, OSWVectorLists, SysUtils, XLightShader, OSWPersistentClasses, OSWState;

type
  TSpriteAnimationList = class;
  TSpriteAnimFrameList = class;
  TSpriteAnimMargins = class;
  TSpriteAnimFrame = class;
  TSpriteAnimation = class;
  TOSWAnimatedSpriteFXManager = class;
  TOSWAnimatedSpriteFXRenderer = class;
  TOSWBAnimatedSpriteFX = class;
  TOSWAnimatedSprite = class;


  TSpriteAnimFrame = class(TOSWCollectionItem) // @size $1C
  public
    FOffsetX: Integer; // @offset $0C
    FOffsetY: Integer; // @offset $10
    FWidth: Integer; // @offset $14
    FHeight: Integer; // @offset $18
    procedure DoChanged; // @addr $7ECF1C
    procedure Assign(Source: TPersistent); override; // @addr $7ECF4C @slot $08
    class function FriendlyName: AnsiString; override; // @addr $7ECF9C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $7ECFC0 @slot $24
    procedure WriteToFiler(Writer: TWriter); override; // @addr $7ECFF4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $7ED038 @slot $14
    procedure SetOffsetX(Value: Integer); // @addr $7ED094
    procedure SetOffsetY(Value: Integer); // @addr $7ED0A4
    procedure SetWidth(Value: Integer); // @addr $7ED0B4
    procedure SetHeight(Value: Integer); // @addr $7ED0C4
  published
    property OffsetX: Integer read FOffsetX write SetOffsetX;
    property OffsetY: Integer read FOffsetY write SetOffsetY;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
  end;

  TSpriteAnimFrameList = class(TOSWCollection) // @size $10
  public
    constructor Create(AOwner: TPersistent); override; // @addr $7ED0D4 @slot $10
    class function ItemsClass: TOSWCollectionItemClass; override; // @addr $7ED10C @slot $14
    function Add: TSpriteAnimFrame; // @addr $7ED114
  end;

  TSpriteFrameDimensions = (sfdAuto, sfdManual); // @size $01

  TSpriteAnimMargins = class(TPersistent) // @size $18
  public
    FOwner: TSpriteAnimation; // @offset $04
    constructor Create(Animation: TSpriteAnimation); // @addr $7ED124
    procedure Assign(Source: TPersistent); override; // @addr $7ED160 @slot $08
    procedure DoChanged; // @addr $7ED1DC
  public
    FLeft: Integer; // @offset $08
    FTop: Integer; // @offset $0C
    FRight: Integer; // @offset $10
    FBottom: Integer; // @offset $14
    procedure SetLeft(Value: Integer); // @addr $7ED19C
    procedure SetTop(Value: Integer); // @addr $7ED1AC
    procedure SetRight(Value: Integer); // @addr $7ED1BC
    procedure SetBottom(Value: Integer); // @addr $7ED1CC
  published
    property Left: Integer read FLeft write SetLeft;
    property Top: Integer read FTop write SetTop;
    property Right: Integer read FRight write SetRight;
    property Bottom: Integer read FBottom write SetBottom;
  end;

  TSpriteAnimation = class(TOSWCollectionItem) // @size $48
  public
    FCurrentFrame: Integer; // @offset $0C
    FStartFrame: Integer; // @offset $10
    FEndFrame: Integer; // @offset $14
    FFrameWidth: Integer; // @offset $18
    FFrameHeight: Integer; // @offset $1C
    FInterval: Integer; // @offset $20
    FFrames: TSpriteAnimFrameList; // @offset $24
    FLibMaterialName: AnsiString; // @offset $28
    FLibMaterialIndex: Integer; // @offset $2C
    FLibMaterialCached: TOSWLibMaterial; // @offset $30
    FDimensions: TSpriteFrameDimensions; // @offset $34
    FMargins: TSpriteAnimMargins; // @offset $38
    FImageWidth: Integer; // @offset $3C
    FImageHeight: Integer; // @offset $40
    FUniforms: TXDynamicUniforms; // @offset $44
    constructor Create(AOwner: TOSWCollection); override; // @addr $7ED1EC @slot $1C
    destructor Destroy; override; // @addr $7ED248
    procedure Assign(Source: TPersistent); override; // @addr $7ED284 @slot $08
    function GetMaterialLibrary: TOSWMaterialLibrary; virtual; // @addr $7ED338 @slot $34
    class function FriendlyName: AnsiString; override; // @addr $7ED378 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $7ED3A0 @slot $24
    procedure WriteToFiler(Writer: TWriter); override; // @addr $7ED444 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $7ED580 @slot $14
    procedure DoChanged; // @addr $7ED6C4
    function GetLibMaterialIndex: Integer; // @addr $7ED740
    function GetLibMaterialCached: TOSWLibMaterial; // @addr $7ED758
    procedure UniformsToFiler(Writer: TWriter); // @addr $7ED3D0
    procedure UniformsFromFiler(Reader: TReader); // @addr $7ED510
    procedure SetCurrentFrame(Value: Integer); // @addr $7ED6C8
    procedure SetFrameWidth(Value: Integer); // @addr $7ED6E4
    procedure SetFrameHeight(Value: Integer); // @addr $7ED6F4
    procedure SetDimensions(Value: TSpriteFrameDimensions); // @addr $7ED704
    procedure SetLibMaterialName(const Value: AnsiString); // @addr $7ED714
    procedure SetInterval(Value: Integer); // @addr $7ED7B0
    procedure SetFrameRate(Value: Single); // @addr $7ED7C0
    function GetFrameRate: Single; // @addr $7ED80C
    procedure CreateUniforms; // @addr $7ED83C
    procedure DestroyUniforms; // @addr $7ED858
  published
    property CurrentFrame: Integer read FCurrentFrame write SetCurrentFrame;
    property StartFrame: Integer read FStartFrame write FStartFrame;
    property EndFrame: Integer read FEndFrame write FEndFrame;
    property FrameWidth: Integer read FFrameWidth write SetFrameWidth;
    property FrameHeight: Integer read FFrameHeight write SetFrameHeight;
    property LibMaterialName: AnsiString read FLibMaterialName write SetLibMaterialName;
    property Frames: TSpriteAnimFrameList read FFrames;
    property Dimensions: TSpriteFrameDimensions read FDimensions write SetDimensions;
    property Interval: Integer read FInterval write SetInterval;
    property FrameRate: Single read GetFrameRate write SetFrameRate;
    property Margins: TSpriteAnimMargins read FMargins;
    property ImageWidth: Integer read FImageWidth write FImageWidth;
    property ImageHeight: Integer read FImageHeight write FImageHeight;
    property Uniforms: TXDynamicUniforms read FUniforms;
  end;

  TSpriteAnimationList = class(TOSWCollection) // @size $10
  public
    constructor Create(AOwner: TPersistent); override; // @addr $7ED868 @slot $10
    class function ItemsClass: TOSWCollectionItemClass; override; // @addr $7ED8A0 @slot $14
    function Add: TSpriteAnimation; // @addr $7ED8A8
  end;

  TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward); // @size $01

  TOSWAnimatedSprite = class(TOSWBaseSceneObject) // @size $1DC
  public
    FAnimations: TSpriteAnimationList; // @offset $A0
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $A4
    FAnimationIndex: Integer; // @offset $A8
    FInterval: Integer; // @offset $AC
    FPixelRatio: Integer; // @offset $B0
    FRotation: Single; // @offset $B4
    FMirrorU: Boolean; // @offset $B8
    FMirrorV: Boolean; // @offset $B9
    FAnimationMode: TSpriteAnimationMode; // @offset $BA
    FCurrentFrameDelta: Double; // @offset $C0
    FOnFrameChanged: TNotifyEvent; // @offset $C8
    FOnEndFrameReached: TNotifyEvent; // @offset $D0
    FOnStartFrameReached: TNotifyEvent; // @offset $D8
    FNoZWrite: Boolean; // @offset $E0
    FNoZTest: Boolean; // @offset $E1
    FUseLifeColor: Boolean; // @offset $E2
    FStartColor: TOSWColor; // @offset $E4
    FStartTime: Single; // @offset $E8
    FLifeColor: TOSWColor; // @offset $EC
    FLifeTime: Single; // @offset $F0
    FEndColor: TOSWColor; // @offset $F4
    FEndTime: Single; // @offset $F8
    FBirthTime: Single; // @offset $FC
    FCurrTime: Single; // @offset $100
    FOnEndTimeReached: TNotifyEvent; // @offset $108
    FTimeLoop: Boolean; // @offset $110
    FTimeLoopBackward: Boolean; // @offset $111
    FTimeBounceBackward: Boolean; // @offset $112
    FStartPower: Single; // @offset $114
    FEndPower: Single; // @offset $118
    FTurn: Single; // @offset $11C
    FLerpScale: Boolean; // @offset $120
    FLerpRotation: Boolean; // @offset $121
    FStartScale: Single; // @offset $124
    FStartRotation: Single; // @offset $128
    FEndScale: Single; // @offset $12C
    FEndRotation: Single; // @offset $130
    FSleepTime: Single; // @offset $134
    FStartPosition: TAffineVector; // @offset $138
    FEndPosition: TAffineVector; // @offset $144
    FLerpPosition: Boolean; // @offset $150
    FLerpAround: Boolean; // @offset $151
    FTurnTime: Single; // @offset $154
    FTurnDelta: Single; // @offset $158
    FAlphaStartFactor: Single; // @offset $15C
    FAlphaEndFactor: Single; // @offset $160
    FAlphaTime: Single; // @offset $164
    FAlphaDelta: Single; // @offset $168
    FAlphaPower: Single; // @offset $16C
    FAlphaReset: Boolean; // @offset $170
    FAlphaDisabled: Boolean; // @offset $171
    FAlphaInvisible: Boolean; // @offset $172
    FEnabled: Boolean; // @offset $173
    FAlphaFactor: Single; // @offset $174
    FAxisAligned: Boolean; // @offset $178
    FAxisAlignedX: Byte; // @offset $179
    FAxisAlignedY: Byte; // @offset $17A
    FAxisAlignedToCamera: Boolean; // @offset $17B
    FAxisAlignedToCamMatrix: TMatrix; // @offset $17C
    FAxisAlignedToCamDir: Byte; // @offset $1BC
    FAxisAlignedToCamRot: TAffineVector; // @offset $1C0
    FAxisAlignedToCamAngles: TVectorList; // @offset $1CC
    FAxisAlignedToCamEul: Integer; // @offset $1D0
    FPolygonOffsetFactor: Single; // @offset $1D4
    FPolygonOffsetUnits: Single; // @offset $1D8
    {$IFDEF FPC}
    FLastAssignedAnimList: Pointer;
    FLastAssignedAnimCount: Integer;
    {$ENDIF}
    constructor Create(AOwner: TComponent); override; // @addr $7ED8B8 @slot $2C
    destructor Destroy; override; // @addr $7EDB7C
    procedure Assign(Source: TPersistent); override; // @addr $7EDF78 @slot $08
    function IsRenderNeeded: Boolean; // @addr $7EE008
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $7EE0FC @slot $90
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7EF13C @slot $30
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $7EF518 @slot $10
    procedure DefineProperties(Filer: TFiler); override; // @addr $7EF538 @slot $04
    procedure WriteAnimations(Stream: TStream); // @addr $7EF58C
    procedure ReadAnimations(Stream: TStream); // @addr $7EF5E8
    procedure NextFrame; // @addr $7EF644
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $7EF8AC
    function GetAnimationLibMaterial: TOSWLibMaterial; // @addr $7EF970
    function GetAnimationIndMaterial: Integer; // @addr $7EF9A4
    procedure SetInterval(Value: Integer); // @addr $7EF780
    procedure SetFrameRate(Value: Single); // @addr $7EF790
    function GetFrameRate: Single; // @addr $7EF7DC
    procedure SetAnimationIndex(Value: Integer); // @addr $7EF830
    procedure SetAnimationMode(Value: TSpriteAnimationMode); // @addr $7EF89C
    procedure SetPixelRatio(Value: Integer); // @addr $7EF91C
    procedure SetRotation(Value: Single); // @addr $7EF930
    procedure SetMirrorU(Value: Boolean); // @addr $7EF950
    procedure SetMirrorV(Value: Boolean); // @addr $7EF960
    function GetAnimation: TSpriteAnimation; // @addr $7EF9DC
    function GetOrCreateAxisAlignedToCamAng: TVectorList; // @addr $7EFA0C
    procedure FreeAxisAlignedToCamAng; // @addr $7EFA3C
    procedure AssignData(Source: TPersistent); // @addr $7EDBD0
    procedure SetStartColor(Value: TOSWColor); // @addr $7EF80C
    procedure SetLifeColor(Value: TOSWColor); // @addr $7EF818
    procedure SetEndColor(Value: TOSWColor); // @addr $7EF824
  published
    property Animations: TSpriteAnimationList read FAnimations;
    property Animation: TSpriteAnimation read GetAnimation;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property Interval: Integer read FInterval write SetInterval;
    property AnimationIndex: Integer read FAnimationIndex write SetAnimationIndex;
    property AnimationMode: TSpriteAnimationMode read FAnimationMode write SetAnimationMode;
    property PixelRatio: Integer read FPixelRatio write SetPixelRatio;
    property Rotation: Single read FRotation write SetRotation;
    property MirrorU: Boolean read FMirrorU write SetMirrorU;
    property MirrorV: Boolean read FMirrorV write SetMirrorV;
    property FrameRate: Single read GetFrameRate write SetFrameRate;
    property Position;
    property Scale;
    property Visible;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property NoZTest: Boolean read FNoZTest write FNoZTest;
    property UseLifeColor: Boolean read FUseLifeColor write FUseLifeColor;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StartTime: Single read FStartTime write FStartTime;
    property LifeColor: TOSWColor read FLifeColor write SetLifeColor;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property EndColor: TOSWColor read FEndColor write SetEndColor;
    property EndTime: Single read FEndTime write FEndTime;
    property BirthTime: Single read FBirthTime write FBirthTime;
    property CurrTime: Single read FCurrTime write FCurrTime;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property TimeLoop: Boolean read FTimeLoop write FTimeLoop;
    property TimeLoopBackward: Boolean read FTimeLoopBackward write FTimeLoopBackward;
    property TimeBounceBackward: Boolean read FTimeBounceBackward write FTimeBounceBackward;
    property StartPower: Single read FStartPower write FStartPower;
    property EndPower: Single read FEndPower write FEndPower;
    property Turn: Single read FTurn write FTurn;
    property LerpScale: Boolean read FLerpScale write FLerpScale;
    property LerpRotation: Boolean read FLerpRotation write FLerpRotation;
    property StartScale: Single read FStartScale write FStartScale;
    property StartRotation: Single read FStartRotation write FStartRotation;
    property EndScale: Single read FEndScale write FEndScale;
    property EndRotation: Single read FEndRotation write FEndRotation;
    property SleepTime: Single read FSleepTime write FSleepTime;
    property TurnTime: Single read FTurnTime write FTurnTime;
    property TurnDelta: Single read FTurnDelta write FTurnDelta;
    property AlphaStartFactor: Single read FAlphaStartFactor write FAlphaStartFactor;
    property AlphaEndFactor: Single read FAlphaEndFactor write FAlphaEndFactor;
    property AlphaTime: Single read FAlphaTime write FAlphaTime;
    property AlphaDelta: Single read FAlphaDelta write FAlphaDelta;
    property AlphaPower: Single read FAlphaPower write FAlphaPower;
    property AlphaReset: Boolean read FAlphaReset write FAlphaReset;
    property AlphaDisabled: Boolean read FAlphaDisabled write FAlphaDisabled;
    property AlphaInvisible: Boolean read FAlphaInvisible write FAlphaInvisible;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AnimationLibMaterial: TOSWLibMaterial read GetAnimationLibMaterial;
    property AnimationIndMaterial: Integer read GetAnimationIndMaterial;
  end;

  TAnimatedSpriteFXSorting = (assBackward, assForward, assMaterial); // @size $01

  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent) // @size $74
  public
    FEffects: TPersistentObjectList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FRenderer: TOSWAnimatedSpriteFXRenderer; // @offset $38
    LibManagerName: AnsiString; // @offset $3C
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $40
    FMaterialEffects: TPersistentObjectList; // @offset $44
    FOnEndTimeReached: TNotifyEvent; // @offset $48
    FOnFrameChanged: TNotifyEvent; // @offset $50
    FOnEndFrameReached: TNotifyEvent; // @offset $58
    FOnStartFrameReached: TNotifyEvent; // @offset $60
    FSorting: TAnimatedSpriteFXSorting; // @offset $68
    FShaderID: Integer; // @offset $6C
    FVisibilityCulling: Boolean; // @offset $70
    procedure RegisterClient(Effect: TOSWBAnimatedSpriteFX); // @addr $7EFCEC
    procedure UnRegisterClient(Effect: TOSWBAnimatedSpriteFX); // @addr $7EFDB8
    procedure UnRegisterAllClients; // @addr $7EFDD8
    procedure SetShaderID(Value: Integer); // @addr $7EFEC8
    procedure DoEndTimeReached(Sender: TObject); // @addr $7EFA50
    procedure DoFrameChanged(Sender: TObject); // @addr $7EFB2C
    procedure DoEndFrameReached(Sender: TObject); // @addr $7EFB88
    procedure DoStartFrameReached(Sender: TObject); // @addr $7EFC64
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $7EFEFC @slot $10
    destructor Destroy; override; // @addr $7EFFF0
    procedure Assign(Source: TPersistent); override; // @addr $7F0048 @slot $08
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7F00D8 @slot $30
    procedure DoRender(var RCI: TRenderContextInfo); // @addr $7F0244
    procedure SetRenderer(Value: TOSWAnimatedSpriteFXRenderer); // @addr $7EFCC0
    procedure SetCadencer(Value: TOSWCadencer); // @addr $7EFE0C
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $7EFE38
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $7F00DC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $7F01BC
    constructor Create(AOwner: TComponent); override; // @addr $7EFF38 @slot $2C
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWAnimatedSpriteFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Sorting: TAnimatedSpriteFXSorting read FSorting write FSorting;
    property ShaderID: Integer read FShaderID write SetShaderID;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

  TOSWBAnimatedSpriteFX = class(TOSWObjectPostEffect) // @size $54
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $7F1D24 @slot $34
  public
    FManager: TOSWAnimatedSpriteFXManager; // @offset $10
    FSprite: TOSWAnimatedSprite; // @offset $14
    FOnEndTimeFree: Boolean; // @offset $18
    FOnEndTimeHide: Boolean; // @offset $19
    FOnEndTimeDisable: Boolean; // @offset $1A
    FOnEndTimeFreeOwner: Boolean; // @offset $1B
    FOnEndFrameFree: Boolean; // @offset $1C
    FOnEndFrameHide: Boolean; // @offset $1D
    FOnEndFrameDisable: Boolean; // @offset $1E
    FOnEndFrameFreeOwner: Boolean; // @offset $1F
    FOnEndTimeState: AnsiString; // @offset $20
    FOnFrameState: AnsiString; // @offset $24
    FOnEndFrameState: AnsiString; // @offset $28
    FOnStartFrameState: AnsiString; // @offset $2C
    FUnscale: Boolean; // @offset $30
    FUnrotate: Boolean; // @offset $31
    FUnposition: Boolean; // @offset $32
    FUseTLF: Boolean; // @offset $33
    FUseAnim: Boolean; // @offset $34
    FAnimIgnoreBlend: Boolean; // @offset $35
    FAnimNameOnly: AnsiString; // @offset $38
    FAnimIndOnly: Integer; // @offset $3C
    FAnimStartFrame: Integer; // @offset $40
    FAnimEndFrame: Integer; // @offset $44
    FAnimFadeTime: Single; // @offset $48
    FShaderUniforms: TXDynamicUniforms; // @offset $4C
    FPendingFree: Boolean; // @offset $50
    {$IFDEF FPC}
    FClientListIndex: Integer;
    {$ENDIF}
    destructor Destroy; override; // @addr $7F1AE0
    procedure ClearDynamicUniforms; // @addr $7F83B8
    procedure PrepareUniforms(Shader: TXCustomShader); // @addr $7F83C8
    procedure BuildMatrix(var RCI: TRenderContextInfo); // @addr $7F8170
    procedure BuildUniforms(var RCI: TRenderContextInfo; Shader: TXCustomShader); // @addr $7F8470
    procedure AssignData(Source: TPersistent); // @addr $7F1B20
    function IsNeedAnimatedSprite: Boolean; // @addr $7F1C28
    procedure SetManager(Value: TOSWAnimatedSpriteFXManager); // @addr $7F19D0
    procedure Assign(Source: TPersistent); override; // @addr $7F1BF0 @slot $08
    constructor Create(AOwner: TOSWCollection); override; // @addr $7F1A00 @slot $1C
    function DoParseKeyIndices(const Key: AnsiString; var Name, Remaining: AnsiString): Integer; // @addr $7F16C8
    procedure SetDynamicUniform(const Key: AnsiString; X, Y, Z, W: Single); // @addr $7F825C
    procedure GetDynamicUniform(const Key: AnsiString; var X, Y, Z, W: Single); // @addr $7F8300
    procedure WriteToFiler(Writer: TWriter); override; // @addr $7F0720 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $7F0E10 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $7F1E8C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $7F1EBC @slot $24
    class function UniqueItem: Boolean; override; // @addr $7F1EEC @slot $2C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $7F5474 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $7F6CE0 @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $7F80EC @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $7F814C @slot $90
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $7F1EF0 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $7F254C @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $7F2C48 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $7F3254 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $7F3664 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $7F379C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $7F39A4 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $7F3FF8 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $7F4714 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $7F4D2C @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $7F5130 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $7F524C @slot $64
  end;

  TOSWAnimatedSpriteFXRenderer = class(TOSWBaseSceneObject) // @size $A8
  public
    FManagers: TPersistentObjectList; // @offset $A0
    FLightShader: TOSWShader; // @offset $A4
    procedure RegisterManager(Manager: TOSWAnimatedSpriteFXManager); // @addr $7F852C
    procedure UnRegisterManager(Manager: TOSWAnimatedSpriteFXManager); // @addr $7F8554
    procedure UnRegisterAll; // @addr $7F8560
    constructor Create(AOwner: TComponent); override; // @addr $7F858C @slot $2C
    destructor Destroy; override; // @addr $7F85EC
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $7F8624 @slot $90
  end;

function GetOrCreateAnimatedSpriteFX(Effects: TOSWObjectEffects;
  const Name: AnsiString): TOSWBAnimatedSpriteFX; overload; // @addr $7F866C @identity GetOrCreateSpriteEffectInCollection

function GetOrCreateAnimatedSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX; overload; // @addr $7F86F8

function GetAnimatedSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX; // @addr $7F8710

const
  cTSpriteFrameDimensions: array[TSpriteFrameDimensions] of AnsiString = ('sfdAuto', 'sfdManual'); // @addr $8FA5F0

const
  cTSpriteAnimationMode: array[TSpriteAnimationMode] of AnsiString = ('samNone', 'samPlayOnce', 'samLoop', 'samBounceForward', 'samBounceBackward', 'samLoopBackward'); // @addr $8FA5F8

const
  cTAnimatedSpriteFXSorting: array[TAnimatedSpriteFXSorting] of AnsiString = ('assBackward', 'assForward', 'assMaterial'); // @addr $8FA610

implementation
// @unit-finalization $7F8784

uses OSWVectorTypes, OSWCrossPlatform, XParticleFX, XGameObject, XProject, XSpacePartition, OSWOpenGL, OSWXOpenGL, OSWUtils, XDateTimeManager;

{ @routine $7ECF1C TSpriteAnimFrame_DoChanged }
procedure TSpriteAnimFrame.DoChanged;
begin
  if Assigned(FOwner) and (FOwner.Owner <> nil)
      and (FOwner.Owner is TSpriteAnimation) then
    TSpriteAnimation(FOwner.Owner).DoChanged;
end;
{ @end $7ECF1C }

{ @routine $7ECF4C TSpriteAnimFrame_Assign }
procedure TSpriteAnimFrame.Assign(Source: TPersistent);
begin
  if Source is TSpriteAnimFrame then
    with TSpriteAnimFrame(Source) do
    begin
      Self.SetOffsetX(FOffsetX);
      Self.SetOffsetY(FOffsetY);
      Self.SetWidth(FWidth);
      Self.SetHeight(FHeight);
    end;
  inherited Assign(Source);
end;
{ @end $7ECF4C }

{ @routine $7ECF9C TSpriteAnimFrame_FriendlyName }
class function TSpriteAnimFrame.FriendlyName: AnsiString;
begin
  Result := 'Frame';
end;
{ @end $7ECF9C }

{ @routine $7ECFC0 TSpriteAnimFrame_FriendlyDescription }
class function TSpriteAnimFrame.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite Animation Frame';
end;
{ @end $7ECFC0 }

{ @routine $7ECFF4 TSpriteAnimFrame_WriteToFiler }
procedure TSpriteAnimFrame.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FOffsetX);
  Writer.WriteInteger(FOffsetY);
  Writer.WriteInteger(FWidth);
  Writer.WriteInteger(FHeight);
end;
{ @end $7ECFF4 }

{ @routine $7ED038 TSpriteAnimFrame_ReadFromFiler }
procedure TSpriteAnimFrame.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion: Integer;
begin
  inherited;
  ArchiveVersion := Reader.ReadInteger;
  Assert(ArchiveVersion = 0);
  with Reader do
  begin
    OffsetX := ReadInteger;
    OffsetY := ReadInteger;
    Width := ReadInteger;
    Height := ReadInteger;
  end;
end;
{ @end $7ED038 }

{ @routine $7ED094 TSpriteAnimFrame_SetOffsetX }
procedure TSpriteAnimFrame.SetOffsetX(Value: Integer);
begin
  if Value <> FOffsetX then
  begin
    FOffsetX := Value;
    DoChanged;
  end;
end;
{ @end $7ED094 }

{ @routine $7ED0A4 TSpriteAnimFrame_SetOffsetY }
procedure TSpriteAnimFrame.SetOffsetY(Value: Integer);
begin
  if Value <> FOffsetY then
  begin
    FOffsetY := Value;
    DoChanged;
  end;
end;
{ @end $7ED0A4 }

{ @routine $7ED0B4 TSpriteAnimFrame_SetWidth }
procedure TSpriteAnimFrame.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    DoChanged;
  end;
end;
{ @end $7ED0B4 }

{ @routine $7ED0C4 TSpriteAnimFrame_SetHeight }
procedure TSpriteAnimFrame.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    DoChanged;
  end;
end;
{ @end $7ED0C4 }

{ @routine $7ED0D4 TSpriteAnimFrameList_Create }
constructor TSpriteAnimFrameList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;
{ @end $7ED0D4 }

{ @routine $7ED10C TSpriteAnimFrameList_ItemsClass }
class function TSpriteAnimFrameList.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TSpriteAnimFrame;
end;
{ @end $7ED10C }

{ @routine $7ED114 TSpriteAnimFrameList_Add }
function TSpriteAnimFrameList.Add: TSpriteAnimFrame;
begin
  Result := TSpriteAnimFrame.Create(Self);
end;
{ @end $7ED114 }

{ @routine $7ED124 TSpriteAnimMargins_Create }
constructor TSpriteAnimMargins.Create(Animation: TSpriteAnimation);
begin
  inherited Create;
  FOwner := Animation;
end;
{ @end $7ED124 }

{ @routine $7ED160 TSpriteAnimMargins_Assign }
procedure TSpriteAnimMargins.Assign(Source: TPersistent);
begin
  if Source is TSpriteAnimMargins then
  begin
    FLeft := TSpriteAnimMargins(Source).FLeft;
    FTop := TSpriteAnimMargins(Source).FTop;
    FRight := TSpriteAnimMargins(Source).FRight;
    FBottom := TSpriteAnimMargins(Source).FBottom;
    DoChanged;
  end;
end;
{ @end $7ED160 }

{ @routine $7ED19C TSpriteAnimMargins_SetLeft }
procedure TSpriteAnimMargins.SetLeft(Value: Integer);
begin
  if Value <> FLeft then
  begin
    FLeft := Value;
    DoChanged;
  end;
end;
{ @end $7ED19C }

{ @routine $7ED1AC TSpriteAnimMargins_SetTop }
procedure TSpriteAnimMargins.SetTop(Value: Integer);
begin
  if Value <> FTop then
  begin
    FTop := Value;
    DoChanged;
  end;
end;
{ @end $7ED1AC }

{ @routine $7ED1BC TSpriteAnimMargins_SetRight }
procedure TSpriteAnimMargins.SetRight(Value: Integer);
begin
  if Value <> FRight then
  begin
    FRight := Value;
    DoChanged;
  end;
end;
{ @end $7ED1BC }

{ @routine $7ED1CC TSpriteAnimMargins_SetBottom }
procedure TSpriteAnimMargins.SetBottom(Value: Integer);
begin
  if Value <> FBottom then
  begin
    FBottom := Value;
    DoChanged;
  end;
end;
{ @end $7ED1CC }

{ @routine $7ED1DC TSpriteAnimMargins_DoChanged }
procedure TSpriteAnimMargins.DoChanged;
begin
  if Assigned(FOwner) then
    FOwner.DoChanged;
end;
{ @end $7ED1DC }

{ @routine $7ED1EC TSpriteAnimation_Create }
constructor TSpriteAnimation.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FFrames := TSpriteAnimFrameList.Create(Self);
  FMargins := TSpriteAnimMargins.Create(Self);
  FUniforms := nil;
end;
{ @end $7ED1EC }

{ @routine $7ED248 TSpriteAnimation_Destroy }
destructor TSpriteAnimation.Destroy;
begin
  FFrames.Free;
  FMargins.Free;
  DestroyUniforms;
  inherited Destroy;
end;
{ @end $7ED248 }

{ @routine $7ED284 TSpriteAnimation_Assign }
procedure TSpriteAnimation.Assign(Source: TPersistent);
{$IFDEF FPC}
var
  SrcLib, DstLib: TOSWMaterialLibrary;
{$ENDIF}
begin
  if Source is TSpriteAnimation then
    with TSpriteAnimation(Source) do
    begin
      {$IFDEF FPC}
      Self.FLibMaterialName := FLibMaterialName;
      if Assigned(FLibMaterialCached) then
      begin
        SrcLib := GetMaterialLibrary;
        DstLib := Self.GetMaterialLibrary;
        if (SrcLib <> nil) and (SrcLib = DstLib) then
        begin
          Self.FLibMaterialCached := FLibMaterialCached;
          Self.FLibMaterialIndex := FLibMaterialIndex;
        end
        else
        begin
          Self.FLibMaterialCached := nil;
          Self.FLibMaterialIndex := -1;
        end;
      end
      else
      begin
        Self.FLibMaterialCached := nil;
        Self.FLibMaterialIndex := -1;
      end;
      Self.FFrames.Assign(FFrames);
      Self.FStartFrame := FStartFrame;
      Self.FEndFrame := FEndFrame;
      Self.FCurrentFrame := FCurrentFrame;
      Self.FFrameWidth := FFrameWidth;
      Self.FFrameHeight := FFrameHeight;
      Self.FInterval := FInterval;
      Self.FDimensions := FDimensions;
      Self.FImageWidth := FImageWidth;
      Self.FImageHeight := FImageHeight;
      Self.FMargins.FLeft := FMargins.FLeft;
      Self.FMargins.FTop := FMargins.FTop;
      Self.FMargins.FRight := FMargins.FRight;
      Self.FMargins.FBottom := FMargins.FBottom;
      Self.DestroyUniforms;
      if Assigned(FUniforms) then
      begin
        Self.CreateUniforms;
        Self.FUniforms.Assign(FUniforms);
      end;
      Self.DoChanged;
      {$ELSE}
      Self.SetLibMaterialName(FLibMaterialName);
      Self.FFrames.Assign(FFrames);
      Self.FStartFrame := FStartFrame;
      Self.FEndFrame := FEndFrame;
      Self.SetCurrentFrame(FCurrentFrame);
      Self.SetFrameWidth(FFrameWidth);
      Self.SetFrameHeight(FFrameHeight);
      Self.SetInterval(FInterval);
      Self.SetDimensions(FDimensions);
      Self.FImageWidth := FImageWidth;
      Self.FImageHeight := FImageHeight;
      Self.FMargins.Assign(FMargins);
      Self.DestroyUniforms;
      if Assigned(FUniforms) then
      begin
        Self.CreateUniforms;
        Self.FUniforms.Assign(FUniforms);
      end;
      {$ENDIF}
    end;
  inherited Assign(Source);
end;
{ @end $7ED284 }

{ @routine $7ED338 TSpriteAnimation_GetMaterialLibrary }
function TSpriteAnimation.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  if not (FOwner is TSpriteAnimationList) then
    Result := nil
  else if not (TSpriteAnimationList(FOwner).Owner is TOSWAnimatedSprite) then
    Result := nil
  else
    Result := TOSWAnimatedSprite(TSpriteAnimationList(FOwner).Owner).FMaterialLibrary;
end;
{ @end $7ED338 }

{ @routine $7ED378 TSpriteAnimation_FriendlyName }
class function TSpriteAnimation.FriendlyName: AnsiString;
begin
  Result := 'Animation';
end;
{ @end $7ED378 }

{ @routine $7ED3A0 TSpriteAnimation_FriendlyDescription }
class function TSpriteAnimation.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite Animation';
end;
{ @end $7ED3A0 }

{ @routine $7ED3D0 TSpriteAnimation_UniformsToFiler }
procedure TSpriteAnimation.UniformsToFiler(Writer: TWriter);
var
  I: Integer;
begin
  if not Assigned(FUniforms) then
    Writer.WriteInteger(0)
  else
  begin
    Writer.WriteInteger(FUniforms.Count);
    for I := 0 to FUniforms.Count - 1 do
    begin
      Writer.WriteInteger(FUniforms.Get(I).UniformIndex);
      Writer.Write(FUniforms.Get(I).Components, SizeOf(TMatrix));
    end;
  end;
end;
{ @end $7ED3D0 }

{ @routine $7ED444 TSpriteAnimation_WriteToFiler }
procedure TSpriteAnimation.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(3);
  FFrames.WriteToFiler(Writer);
  Writer.WriteString(FLibMaterialName);
  Writer.WriteInteger(FCurrentFrame);
  Writer.WriteInteger(FStartFrame);
  Writer.WriteInteger(FEndFrame);
  Writer.WriteInteger(FFrameWidth);
  Writer.WriteInteger(FFrameHeight);
  Writer.WriteInteger(Ord(FDimensions));
  Writer.WriteInteger(FInterval);
  Writer.WriteInteger(FMargins.FLeft);
  Writer.WriteInteger(FMargins.FTop);
  Writer.WriteInteger(FMargins.FRight);
  Writer.WriteInteger(FMargins.FBottom);
  Writer.WriteInteger(FImageWidth);
  Writer.WriteInteger(FImageHeight);
  UniformsToFiler(Writer);
end;
{ @end $7ED444 }

{ @routine $7ED510 TSpriteAnimation_UniformsFromFiler }
procedure TSpriteAnimation.UniformsFromFiler(Reader: TReader);
var
  I, Count: Integer;
  Uniform: TXDynamicUniform;
  Components: TMatrix;
begin
  DestroyUniforms;
  Count := Reader.ReadInteger;
  if Count > 0 then
  begin
    CreateUniforms;
    for I := 0 to Count - 1 do
    begin
      Uniform := FUniforms.Add;
      Uniform.UniformIndex := Reader.ReadInteger;
      Reader.Read(Components, SizeOf(Components));
      Uniform.Components := Components;
    end;
  end;
end;
{ @end $7ED510 }

{ @routine $7ED580 TSpriteAnimation_ReadFromFiler }
procedure TSpriteAnimation.ReadFromFiler(Reader: TReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  FFrames.ReadFromFiler(Reader);
  FLibMaterialName := Reader.ReadString;
  SetCurrentFrame(Reader.ReadInteger);
  FStartFrame := Reader.ReadInteger;
  FEndFrame := Reader.ReadInteger;
  SetFrameWidth(Reader.ReadInteger);
  SetFrameHeight(Reader.ReadInteger);
  SetDimensions(TSpriteFrameDimensions(Reader.ReadInteger));
  if ArchiveVersion >= 1 then
    SetInterval(Reader.ReadInteger);
  if ArchiveVersion >= 2 then
  begin
    FMargins.SetLeft(Reader.ReadInteger);
    FMargins.SetTop(Reader.ReadInteger);
    FMargins.SetRight(Reader.ReadInteger);
    FMargins.SetBottom(Reader.ReadInteger);
    FImageWidth := Reader.ReadInteger;
    FImageHeight := Reader.ReadInteger;
  end;
  if ArchiveVersion >= 3 then
    UniformsFromFiler(Reader);
end;
{ @end $7ED580 }

{ @routine $7ED6C4 TSpriteAnimation_DoChanged }
procedure TSpriteAnimation.DoChanged;
begin
end;
{ @end $7ED6C4 }

{ @routine $7ED6C8 TSpriteAnimation_SetCurrentFrame }
procedure TSpriteAnimation.SetCurrentFrame(Value: Integer);
begin
  if Value <> FCurrentFrame then
  begin
    FCurrentFrame := Value;
    if FCurrentFrame < 0 then
      FCurrentFrame := -1;
    DoChanged;
  end;
end;
{ @end $7ED6C8 }

{ @routine $7ED6E4 TSpriteAnimation_SetFrameWidth }
procedure TSpriteAnimation.SetFrameWidth(Value: Integer);
begin
  if Value <> FFrameWidth then
  begin
    FFrameWidth := Value;
    DoChanged;
  end;
end;
{ @end $7ED6E4 }

{ @routine $7ED6F4 TSpriteAnimation_SetFrameHeight }
procedure TSpriteAnimation.SetFrameHeight(Value: Integer);
begin
  if Value <> FFrameHeight then
  begin
    FFrameHeight := Value;
    DoChanged;
  end;
end;
{ @end $7ED6F4 }

{ @routine $7ED704 TSpriteAnimation_SetDimensions }
procedure TSpriteAnimation.SetDimensions(Value: TSpriteFrameDimensions);
begin
  if Value <> FDimensions then
  begin
    FDimensions := Value;
    DoChanged;
  end;
end;
{ @end $7ED704 }

{ @routine $7ED714 TSpriteAnimation_SetLibMaterialName }
procedure TSpriteAnimation.SetLibMaterialName(const Value: AnsiString);
begin
  if Value <> FLibMaterialName then
  begin
    FLibMaterialName := Value;
    FLibMaterialIndex := -1;
    FLibMaterialCached := nil;
  end;
end;
{ @end $7ED714 }

{ @routine $7ED740 TSpriteAnimation_GetLibMaterialIndex }
function TSpriteAnimation.GetLibMaterialIndex: Integer;
begin
  if GetLibMaterialCached <> nil then
    Result := FLibMaterialIndex
  else
    Result := -1;
end;
{ @end $7ED740 }

{ @routine $7ED758 TSpriteAnimation_GetLibMaterialCached }
function TSpriteAnimation.GetLibMaterialCached: TOSWLibMaterial;
begin
  Result := nil;
  if FLibMaterialName = '' then
    Exit;
  if not Assigned(FLibMaterialCached) then
    if Assigned(FOwner) then
      if Assigned(FOwner.Owner) then
        if FOwner.Owner is TOSWAnimatedSprite then
          if Assigned(TOSWAnimatedSprite(FOwner.Owner).FMaterialLibrary) then
            TOSWAnimatedSprite(FOwner.Owner).FMaterialLibrary.Materials.GetLibIndMaterialByName(
              FLibMaterialName, FLibMaterialIndex, FLibMaterialCached);
  Result := FLibMaterialCached;
end;
{ @end $7ED758 }

{ @routine $7ED7B0 TSpriteAnimation_SetInterval }
procedure TSpriteAnimation.SetInterval(Value: Integer);
begin
  if Value <> FInterval then
  begin
    FInterval := Value;
    DoChanged;
  end;
end;
{ @end $7ED7B0 }

{ @routine $7ED7C0 TSpriteAnimation_SetFrameRate }
procedure TSpriteAnimation.SetFrameRate(Value: Single);
begin
  if Value > 0.0 then
    SetInterval(OSWGeometry.Round(1000 / Value))
  else
    SetInterval(0);
end;
{ @end $7ED7C0 }

{ @routine $7ED80C TSpriteAnimation_GetFrameRate }
function TSpriteAnimation.GetFrameRate: Single;
begin
  if FInterval > 0 then
    Result := 1000 / FInterval
  else
    Result := 0;
end;
{ @end $7ED80C }

{ @routine $7ED83C TSpriteAnimation_CreateUniforms }
procedure TSpriteAnimation.CreateUniforms;
begin
  if not Assigned(FUniforms) then
    FUniforms := TXDynamicUniforms.Create;
end;
{ @end $7ED83C }

{ @routine $7ED858 TSpriteAnimation_DestroyUniforms }
procedure TSpriteAnimation.DestroyUniforms;
begin
  if Assigned(FUniforms) then
    OSWCrossPlatform.FreeAndNil(FUniforms);
end;
{ @end $7ED858 }

{ @routine $7ED868 TSpriteAnimationList_Create }
constructor TSpriteAnimationList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;
{ @end $7ED868 }

{ @routine $7ED8A0 TSpriteAnimationList_ItemsClass }
class function TSpriteAnimationList.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TSpriteAnimation;
end;
{ @end $7ED8A0 }

{ @routine $7ED8A8 TSpriteAnimationList_Add }
function TSpriteAnimationList.Add: TSpriteAnimation;
begin
  Result := TSpriteAnimation.Create(Self);
end;
{ @end $7ED8A8 }

{ @routine $7ED8B8 TOSWAnimatedSprite_Create }
constructor TOSWAnimatedSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAnimations := TSpriteAnimationList.Create(Self);
  FAnimationIndex := -1;
  FInterval := 100;
  FPixelRatio := 100;
  FRotation := 0;
  FMirrorU := False;
  FMirrorV := False;
  ObjectStyle := [osDirectDraw];
  FNoZWrite := False;
  FNoZTest := False;
  FUseLifeColor := True;
  FStartColor := TOSWColor.CreateInitialized(Self, clrWhite);
  FStartTime := 0;
  FLifeColor := TOSWColor.CreateInitialized(Self, clrWhite);
  FLifeTime := 0;
  FEndColor := TOSWColor.CreateInitialized(Self, clrWhite);
  FEndTime := 0;
  FBirthTime := 0;
  FCurrTime := 0;
  FOnEndTimeReached := nil;
  FTimeLoop := False;
  FTimeLoopBackward := False;
  FTimeBounceBackward := False;
  FStartPower := 1;
  FEndPower := 1;
  FTurn := 0;
  FLerpScale := False;
  FLerpRotation := False;
  FStartScale := 1;
  FStartRotation := 0;
  FEndScale := 1;
  FEndRotation := 0;
  FSleepTime := 0;
  FStartPosition := NullVector;
  FEndPosition := NullVector;
  FLerpPosition := False;
  FLerpAround := False;
  FTurnTime := 0;
  FTurnDelta := 0;
  FAlphaStartFactor := 1;
  FAlphaEndFactor := 0;
  FAlphaTime := 0;
  FAlphaDelta := 0;
  FAlphaPower := 1;
  FAlphaReset := False;
  FAlphaDisabled := False;
  FAlphaInvisible := False;
  FEnabled := True;
  FAlphaFactor := 1;
  FAxisAligned := False;
  FAxisAlignedX := 0;
  FAxisAlignedY := 1;
  FAxisAlignedToCamera := True;
  FAxisAlignedToCamMatrix := IdentityHmgMatrix;
  FAxisAlignedToCamDir := 0;
  FAxisAlignedToCamRot := YVector;
  FAxisAlignedToCamAngles := nil;
  FAxisAlignedToCamEul := -1;
  FPolygonOffsetFactor := 0;
  FPolygonOffsetUnits := 0;
end;
{ @end $7ED8B8 }

{ @routine $7EDB7C TOSWAnimatedSprite_Destroy }
destructor TOSWAnimatedSprite.Destroy;
begin
  FAnimations.Free;
  FStartColor.Free;
  FLifeColor.Free;
  FEndColor.Free;
  inherited Destroy;
end;
{ @end $7EDB7C }

{ @routine $7EDBD0 TOSWAnimatedSprite_AssignData }
procedure TOSWAnimatedSprite.AssignData(Source: TPersistent);
{$IFDEF FPC}
var
  I: Integer;
  SrcAnim, DstAnim: TSpriteAnimation;
  SameAnims: Boolean;
{$ENDIF}
begin
  if Source is TOSWAnimatedSprite then
    with TOSWAnimatedSprite(Source) do
    begin
      {$IFDEF FPC}
      SameAnims := (Self.FLastAssignedAnimList = Pointer(FAnimations)) and
                   (Self.FLastAssignedAnimCount = FAnimations.FCount) and
                   (Self.FAnimations.FCount = FAnimations.FCount);
      if SameAnims then
      begin
        for I := 0 to FAnimations.FCount - 1 do
        begin
          SrcAnim := TSpriteAnimation(FAnimations.Items.List^[I]);
          DstAnim := TSpriteAnimation(Self.FAnimations.Items.List^[I]);
          if (DstAnim = nil) or (SrcAnim = nil) or (DstAnim.FLibMaterialName <> SrcAnim.FLibMaterialName) then
          begin
            SameAnims := False;
            Break;
          end;
          DstAnim.SetCurrentFrame(SrcAnim.FCurrentFrame);
        end;
      end;
      if not SameAnims then
      begin
        Self.FAnimations.Assign(FAnimations);
        Self.FLastAssignedAnimList := Pointer(FAnimations);
        Self.FLastAssignedAnimCount := FAnimations.FCount;
      end;
      {$ELSE}
      Self.FAnimations.Assign(FAnimations);
      {$ENDIF}
      Self.SetAnimationIndex(FAnimationIndex);
      Self.SetInterval(FInterval);
      Self.SetAnimationMode(FAnimationMode);
      Self.SetPixelRatio(FPixelRatio);
      Self.SetRotation(FRotation);
      Self.SetMirrorU(FMirrorU);
      Self.SetMirrorV(FMirrorV);
      Self.FCurrentFrameDelta := FCurrentFrameDelta;
      Self.FNoZWrite := FNoZWrite;
      Self.FNoZTest := FNoZTest;
      Self.FUseLifeColor := FUseLifeColor;
      {$IFDEF FPC}
      Self.FStartColor.Channels := FStartColor.Channels;
      Self.FStartTime := FStartTime;
      Self.FLifeColor.Channels := FLifeColor.Channels;
      Self.FLifeTime := FLifeTime;
      Self.FEndColor.Channels := FEndColor.Channels;
      {$ELSE}
      Self.SetStartColor(FStartColor);
      Self.FStartTime := FStartTime;
      Self.SetLifeColor(FLifeColor);
      Self.FLifeTime := FLifeTime;
      Self.SetEndColor(FEndColor);
      {$ENDIF}
      Self.FEndTime := FEndTime;
      Self.FBirthTime := FBirthTime;
      Self.FCurrTime := FCurrTime;
      Self.FTimeLoop := FTimeLoop;
      Self.FTimeLoopBackward := FTimeLoopBackward;
      Self.FTimeBounceBackward := FTimeBounceBackward;
      Self.FStartPower := FStartPower;
      Self.FEndPower := FEndPower;
      Self.FTurn := FTurn;
      Self.FLerpScale := FLerpScale;
      Self.FLerpRotation := FLerpRotation;
      Self.FStartScale := FStartScale;
      Self.FStartRotation := FStartRotation;
      Self.FEndScale := FEndScale;
      Self.FEndRotation := FEndRotation;
      Self.FSleepTime := FSleepTime;
      Self.FStartPosition := FStartPosition;
      Self.FEndPosition := FEndPosition;
      Self.FLerpPosition := FLerpPosition;
      Self.FLerpAround := FLerpAround;
      Self.FTurnTime := FTurnTime;
      Self.FTurnDelta := FTurnDelta;
      Self.FAlphaStartFactor := FAlphaStartFactor;
      Self.FAlphaEndFactor := FAlphaEndFactor;
      Self.FAlphaTime := FAlphaTime;
      Self.FAlphaDelta := FAlphaDelta;
      Self.FAlphaPower := FAlphaPower;
      Self.FAlphaReset := FAlphaReset;
      Self.FAlphaDisabled := FAlphaDisabled;
      Self.FAlphaInvisible := FAlphaInvisible;
      Self.FEnabled := FEnabled;
      Self.FAxisAligned := FAxisAligned;
      Self.FAxisAlignedX := FAxisAlignedX;
      Self.FAxisAlignedY := FAxisAlignedY;
      Self.FAxisAlignedToCamera := FAxisAlignedToCamera;
      Self.FAxisAlignedToCamMatrix := FAxisAlignedToCamMatrix;
      Self.FAxisAlignedToCamDir := FAxisAlignedToCamDir;
      Self.FAxisAlignedToCamRot := FAxisAlignedToCamRot;
      if FAxisAlignedToCamAngles = nil then
        Self.FreeAxisAlignedToCamAng
      else
      begin
        Self.GetOrCreateAxisAlignedToCamAng;
        Self.FAxisAlignedToCamAngles.Assign(FAxisAlignedToCamAngles);
      end;
      Self.FAxisAlignedToCamEul := FAxisAlignedToCamEul;
      Self.FPolygonOffsetFactor := FPolygonOffsetFactor;
      Self.FPolygonOffsetUnits := FPolygonOffsetUnits;
      {$IFDEF FPC}
      Self.FPosition.FCoords := FPosition.FCoords;
      Self.FScale.FCoords := FScale.FCoords;
      Self.FDirection.FCoords := FDirection.FCoords;
      Self.FUp.FCoords := FUp.FCoords;
      Include(Self.FChanges, ocTransformation);
      Include(Self.FChanges, ocAbsoluteMatrix);
      Include(Self.FChanges, ocInvAbsoluteMatrix);
      Self.FVisible := FVisible;
      {$ELSE}
      Self.FPosition.Assign(FPosition);
      Self.FScale.Assign(FScale);
      Self.FDirection.Assign(FDirection);
      Self.FUp.Assign(FUp);
      Self.SetVisible(FVisible);
      {$ENDIF}
    end;
end;
{ @end $7EDBD0 }

{ @routine $7EDF78 TOSWAnimatedSprite_Assign }
procedure TOSWAnimatedSprite.Assign(Source: TPersistent);
begin
  if Source is TOSWAnimatedSprite then
  begin
    AssignData(Source);
    FOnFrameChanged := TOSWAnimatedSprite(Source).FOnFrameChanged;
    FOnEndFrameReached := TOSWAnimatedSprite(Source).FOnEndFrameReached;
    FOnStartFrameReached := TOSWAnimatedSprite(Source).FOnStartFrameReached;
    FOnEndTimeReached := TOSWAnimatedSprite(Source).FOnEndTimeReached;
  end;
  inherited Assign(Source);
end;
{ @end $7EDF78 }

{ @routine $7EE008 TOSWAnimatedSprite_IsRenderNeeded }
function TOSWAnimatedSprite.IsRenderNeeded: Boolean;
begin
  Result := FVisible and (FAnimationIndex >= 0)
    and (FAnimations.FCount > FAnimationIndex)
    and (TSpriteAnimation(FAnimations.GetItems(FAnimationIndex)).FCurrentFrame >= 0);
end;
{ @end $7EE008 }

{ @routine $7EE0FC TOSWAnimatedSprite_BuildList }
procedure TOSWAnimatedSprite.BuildList(var RCI: TRenderContextInfo);
var
  Normal, P1, P2, P3, P4, Horizontal, Vertical: TAffineVector;
  HalfWidth, HalfHeight, Factor, Angle, Swap, AlphaFactor: Single;
  ModelView: TMatrix;
  LeftU, BottomV, RightU, TopV: Single;
  Left, Right, Bottom, ImageWidth, Top, ImageHeight: Integer;
  Frame: TSpriteAnimFrame;
  SavedDepthTest: ByteBool;
  FrameValid: Boolean;
  SavedDepthWrite: ByteBool;
  SavedColor, Color: TVector;
  PositionOffset, StartOffset, EndOffset: TAffineVector;
  CameraMatrix: TMatrix;
  CameraAngle: Single;
  ToCamera, AxisDirection, Euler: TAffineVector;
  SavedOffsetFactor, SavedOffsetUnits: Single;
  SavedPolygonOffset: ByteBool;
  Animation: TSpriteAnimation;
  Material: TOSWLibMaterial;

  // @nested $7EE04C GetAxisAlignedToCamAng
  function GetAxisAlignedToCamAng(Value: Single): Single; // @addr $7EE04C
  var
    Range: TVector;
    T: Single;
    I: Integer;
  begin
    if Assigned(FAxisAlignedToCamAngles) then
    begin
      Result := Value;
      for I := 0 to FAxisAlignedToCamAngles.Count - 1 do
      begin
        Range := FAxisAlignedToCamAngles.Get(I);
        if (Result >= Range[0]) and (Result < Range[1]) then
        begin
          if Range[1] <> Range[0] then
            T := (Result - Range[0]) / (Range[1] - Range[0])
          else
            T := 1;
          Result := OSWGeometry.Lerp(Range[2], Range[3], T);
          Break;
        end;
      end;
    end
    else
      Result := Value;
  end;

begin
  if (FAnimationIndex >= 0) and (FAnimationIndex < FAnimations.FCount) then
  begin
    Animation := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex));
    if Animation.FCurrentFrame >= 0 then
    begin
      if (Animation.FDimensions = sfdManual) and (Animation.FFrames.FCount > Animation.FCurrentFrame) then
        Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(Animation.FCurrentFrame))
      else
        Frame := nil;
      FrameValid := (Animation.FCurrentFrame <= Animation.FEndFrame) and
        (Animation.FCurrentFrame >= Animation.FStartFrame) and (Animation.FDimensions = sfdAuto);
      if Assigned(Frame) or FrameValid then
      begin
        Material := Animation.GetLibMaterialCached;
        HalfHeight := 0.5;
        HalfWidth := 0.5;
        LeftU := 0;
        BottomV := 0;
        RightU := 0;
        TopV := 0;
        Angle := FRotation;
        CameraAngle := 0;
        if Assigned(Material) then
        begin
          ImageWidth := Material.Material.GetTexture.Image.GetWidth;
          ImageHeight := Material.Material.GetTexture.Image.GetHeight;
          if ImageWidth = 0 then ImageWidth := Animation.FImageWidth;
          if ImageHeight = 0 then ImageHeight := Animation.FImageHeight;
          if Animation.FDimensions = sfdManual then
          begin
            Left := Frame.FOffsetX;
            Top := Frame.FOffsetY;
            Right := Left + Frame.FWidth - 1;
            Bottom := Top + Frame.FHeight - 1;
          end
          else
          begin
            if (ImageWidth > 0) and (Animation.FFrameWidth > 0) and
              (ImageHeight > 0) and (Animation.FFrameHeight > 0) then
            begin
              Left := Animation.FFrameWidth *
                (Animation.FCurrentFrame mod (ImageWidth div Animation.FFrameWidth));
              Top := (Animation.FCurrentFrame div (ImageWidth div Animation.FFrameWidth)) *
                Animation.FFrameHeight;
            end
            else
            begin
              Left := 0;
              Top := 0;
            end;
            Right := Left + Animation.FFrameWidth - 1;
            Bottom := Top + Animation.FFrameHeight - 1;
            Left := Left + Animation.FMargins.FLeft;
            Top := Top + Animation.FMargins.FTop;
            Right := Right - Animation.FMargins.FRight;
            Bottom := Bottom - Animation.FMargins.FBottom;
          end;
          if (ImageWidth > 0) and (ImageHeight > 0) and (Left <> Right) and (Top <> Bottom) then
          begin
            LeftU := Left / ImageWidth;
            BottomV := 1 - Bottom / ImageHeight;
            RightU := Right / ImageWidth;
            TopV := 1 - Top / ImageHeight;
            HalfWidth := (Right - Left) * 0.5 / FPixelRatio;
            HalfHeight := (Bottom - Top) * 0.5 / FPixelRatio;
          end;
        end;
        if FUseLifeColor then
          Color := FLifeColor.Channels
        else if Assigned(Material) then
          Color := Material.Material.FrontProperties.Diffuse.Channels;
        if FLerpPosition then
        begin
          StartOffset := VectorSubtract(FStartPosition, FPosition.GetAsAffineVector);
          EndOffset := VectorSubtract(FEndPosition, FPosition.GetAsAffineVector);
          PositionOffset := NullVector;
        end;
        if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
        begin
          Factor := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
          Color := VectorLerp(FStartColor.Channels, Color, Factor);
          if FLerpScale and (FStartScale <> 1) then
          begin
            HalfWidth := OSWGeometry.Lerp(HalfWidth * FStartScale, HalfWidth, Factor);
            HalfHeight := OSWGeometry.Lerp(HalfHeight * FStartScale, HalfHeight, Factor);
          end;
          if FLerpRotation and (FStartRotation <> Angle) then
            Angle := OSWGeometry.Lerp(FStartRotation, Angle, Factor);
          if FLerpPosition then
            PositionOffset := VectorLerp(StartOffset, PositionOffset, Factor);
        end
        else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
        begin
          Factor := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime,
            FEndPower);
          Color := VectorLerp(Color, FEndColor.Channels, Factor);
          if FLerpScale and (FEndScale <> 1) then
          begin
            HalfWidth := OSWGeometry.Lerp(HalfWidth, HalfWidth * FEndScale, Factor);
            HalfHeight := OSWGeometry.Lerp(HalfHeight, HalfHeight * FEndScale, Factor);
          end;
          if FLerpRotation and (FEndRotation <> Angle) then
            Angle := OSWGeometry.Lerp(Angle, FEndRotation, Factor);
          if FLerpPosition then
            PositionOffset := VectorLerp(PositionOffset, EndOffset, Factor);
        end;
        if FAlphaTime > 0 then
        begin
          AlphaFactor := OSWGeometry.Lerp(FAlphaStartFactor, FAlphaEndFactor,
            OSWGeometry.Power(ClampValue(FAlphaDelta, 0, 1), FAlphaPower));
          Color[3] := Color[3] * AlphaFactor;
        end;
        Color[3] := Color[3] * FAlphaFactor;

        glGetFloatv($0BA6, @ModelView);
        if FAxisAligned then
        begin
          Horizontal := NullVector;
          Vertical := NullVector;
          Horizontal[FAxisAlignedX] := -HalfHeight * FScale.FCoords[0];
          Horizontal[FAxisAlignedY] := -HalfWidth * FScale.FCoords[1];
          Vertical[FAxisAlignedX] := HalfHeight * FScale.FCoords[0];
          Vertical[FAxisAlignedY] := HalfWidth * FScale.FCoords[1];
          ScaleVector(Horizontal, FScale.GetAsAffineVector);
          ScaleVector(Vertical, FScale.GetAsAffineVector);
          if FAxisAlignedToCamera then
          begin
            if FAxisAlignedToCamEul >= 0 then
            begin
              if not Assigned(FParent) then
                CameraMatrix := FAxisAlignedToCamMatrix
              else
                CameraMatrix := AbsoluteMatrixAsAddress^;
              TransposeMatrix(CameraMatrix);
              EulerFromMatrix(CameraMatrix, Euler, TEulerOrder(FAxisAlignedToCamEul));
              CameraAngle := GetAxisAlignedToCamAng(RadToDeg(Euler[FAxisAlignedToCamDir]));
            end
            else
            begin
              VectorSubtract(PAffineVector(@RCI.CameraPosition)^,
                AffineVectorMake(FAxisAlignedToCamMatrix[3]), ToCamera);
              if not Assigned(FParent) then
                AxisDirection := AffineVectorMake(
                  VectorNormalize(FAxisAlignedToCamMatrix[FAxisAlignedToCamDir]))
              else
                AxisDirection := AffineVectorMake(
                  VectorNormalize(AbsoluteMatrixAsAddress^[FAxisAlignedToCamDir]));
              if VectorEquals(ToCamera, NullVector) then ToCamera := AxisDirection;
              CameraAngle := RadToDeg(ArcCos(ClampValue(VectorAngleCosine(ToCamera, AxisDirection), -1, 1)));
              CameraAngle := GetAxisAlignedToCamAng(CameraAngle);
            end;
          end;
        end
        else
        begin
          Horizontal[0] := ModelView[0][0];
          Vertical[0] := ModelView[0][1];
          Horizontal[1] := ModelView[1][0];
          Vertical[1] := ModelView[1][1];
          Horizontal[2] := ModelView[2][0];
          Vertical[2] := ModelView[2][1];
          ScaleVector(Horizontal, VectorLength(Horizontal) * HalfWidth);
          ScaleVector(Vertical, VectorLength(Vertical) * HalfHeight);
        end;
        if FMirrorU then
        begin
          Swap := LeftU;
          LeftU := RightU;
          RightU := Swap;
        end;
        if FMirrorV then
        begin
          Swap := BottomV;
          BottomV := TopV;
          TopV := Swap;
        end;
        if Assigned(Material) then
          if not RCI.IgnoreMaterials then
          begin
            Material.Apply(RCI);
            if stagMultiTextured in RCI.States.ShaderOptions then
              Material.FShaderTextures.Apply(RCI);
          end;
        if FNoZWrite then
        begin
          SavedDepthWrite := RCI.States.DepthWriteMask;
          RCI.States.SetDepthWriteMask(False);
        end;
        if FNoZTest then
        begin
          SavedDepthTest := stDepthTest in RCI.States.EnabledStates;
          RCI.States.UnSetGLState(stDepthTest);
        end;
        glGetFloatv($0B00, @SavedColor);
        if stLighting in RCI.States.EnabledStates then
        begin
          RCI.States.SetGLMaterialDiffuseColor($0404, Color);
          RCI.States.SetGLMaterialEmissionColor($0404, Color);
        end
        else
          glColor4fv(@Color);
        if (Angle <> 0) or (CameraAngle <> 0) or FLerpPosition then
        begin
          glMatrixMode($1700);
          glPushMatrix;
        end;
        if FLerpAround then
        begin
          if Angle <> 0 then
            glRotatef(Angle, ModelView[0][2], ModelView[1][2], ModelView[2][2]);
          if FLerpPosition then
            glTranslatef(PositionOffset[0], PositionOffset[1], PositionOffset[2]);
        end
        else
        begin
          if FLerpPosition then
            glTranslatef(PositionOffset[0], PositionOffset[1], PositionOffset[2]);
          if Angle <> 0 then
            glRotatef(Angle, ModelView[0][2], ModelView[1][2], ModelView[2][2]);
        end;
        if CameraAngle <> 0 then
          glRotatef(CameraAngle, FAxisAlignedToCamRot[0], FAxisAlignedToCamRot[1],
            FAxisAlignedToCamRot[2]);

        if FAxisAligned then
        begin
          P1 := AffineVectorMake(Horizontal[0], Vertical[1], Vertical[2]);
          P2 := AffineVectorMake(Horizontal[0], Horizontal[1], Horizontal[2]);
          P3 := AffineVectorMake(Vertical[0], Horizontal[1], Horizontal[2]);
          P4 := AffineVectorMake(Vertical[0], Vertical[1], Vertical[2]);
        end
        else
        begin
          P1 := AffineVectorMake(Horizontal[0] + Vertical[0], Horizontal[1] + Vertical[1],
            Horizontal[2] + Vertical[2]);
          P2 := AffineVectorMake(-Horizontal[0] + Vertical[0], -Horizontal[1] + Vertical[1],
            -Horizontal[2] + Vertical[2]);
          P3 := AffineVectorMake(-Horizontal[0] - Vertical[0], -Horizontal[1] - Vertical[1],
            -Horizontal[2] - Vertical[2]);
          P4 := AffineVectorMake(Horizontal[0] - Vertical[0], Horizontal[1] - Vertical[1],
            Horizontal[2] - Vertical[2]);
        end;
        CalcPlaneNormal(P1, P2, P3, Normal);
        if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
        begin
          SavedOffsetFactor := RCI.States.PolygonFactor;
          SavedOffsetUnits := RCI.States.PolygonUnits;
          SavedPolygonOffset := stPolygonOffsetFill in RCI.States.EnabledStates;
          RCI.States.Enable(stPolygonOffsetFill);
          RCI.States.SetPolygonOffset(FPolygonOffsetFactor, FPolygonOffsetUnits);
        end;
        glBegin(7);
        glTexCoord2f(RightU, TopV);
        glNormal3fv(@Normal);
        glVertex3fv(@P1);
        glTexCoord2f(LeftU, TopV);
        glNormal3fv(@Normal);
        glVertex3fv(@P2);
        glTexCoord2f(LeftU, BottomV);
        glNormal3fv(@Normal);
        glVertex3fv(@P3);
        glTexCoord2f(RightU, BottomV);
        glNormal3fv(@Normal);
        glVertex3fv(@P4);
        glEnd;
        if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
        begin
          RCI.States.SetPolygonOffset(SavedOffsetFactor, SavedOffsetUnits);
          RCI.States.SetGLState(stPolygonOffsetFill, SavedPolygonOffset);
        end;
        if (Angle <> 0) or (CameraAngle <> 0) or FLerpPosition then glPopMatrix;
        glColor4fv(@SavedColor);
        if FNoZTest then RCI.States.SetGLState(stDepthTest, SavedDepthTest);
        if FNoZWrite then RCI.States.SetDepthWriteMask(SavedDepthWrite);
        if Assigned(Material) then
        begin
          if not RCI.IgnoreMaterials then
          begin
            if stagMultiTextured in RCI.States.ShaderOptions then
              Material.FShaderTextures.UnApply(RCI);
            Material.UnApply(RCI);
          end;
          glTexEnvi($2300, $2200, $2100);
        end;
      end;
    end;
  end;
end;
{ @end $7EE0FC }

{ @routine $7EF13C TOSWAnimatedSprite_DoProgress }
procedure TOSWAnimatedSprite.DoProgress(const Times: TProgressTimes);
var
  Interval, I: Integer;
  EndOfLife: Double;
begin
  inherited DoProgress(Times);
  if FEnabled and (FAnimationIndex <> -1) then
  begin
    Interval := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex)).FInterval;
    if Interval = 0 then
      Interval := FInterval;
    if (FAnimationMode <> samNone) and (Interval > 0) then
    begin
      if (FBirthTime > 0) and not FVisible then
      begin
        FBirthTime := FBirthTime - ActiveManager.GetCurrentIntervalFactor * Times.DeltaTime;
        if FBirthTime < 0 then
        begin
          FCurrentFrameDelta := Abs(FBirthTime) * 1000 / Interval + FCurrentFrameDelta;
          FBirthTime := 0;
          SetVisible(True);
        end;
      end
      else
        FCurrentFrameDelta := ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000)
          / Interval + FCurrentFrameDelta;
      if FCurrentFrameDelta >= 1 then
        for I := 0 to OSWGeometry.Floor(FCurrentFrameDelta) - 1 do
        begin
          NextFrame;
          FCurrentFrameDelta := FCurrentFrameDelta - 1;
        end;
    end;

    if not FVisible then Exit;
    if FTurn <> 0 then
    begin
      if FTurnTime > 0 then
        FTurnDelta := Times.DeltaTime / FTurnTime + FTurnDelta
      else
        FTurnDelta := 1;
      if FTurnDelta >= 1 then
      begin
        FRotation := FRotation + FTurn;
        FTurnDelta := 0;
      end;
    end;
    if FAlphaTime > 0 then
    begin
      FAlphaDelta := Times.DeltaTime / FAlphaTime + FAlphaDelta;
      if FAlphaDelta > 1 then
      begin
        if FAlphaReset then
        begin
          FAlphaTime := 0;
          FAlphaDelta := 0;
        end;
        if FAlphaEndFactor = 0 then
        begin
          if FAlphaInvisible and FVisible then
            SetVisible(False);
          if FAlphaDisabled and FEnabled then
            FEnabled := False;
        end;
      end;
    end;
    if FStartTime + FLifeTime + FEndTime > 0 then
    begin
      if FTimeBounceBackward then
      begin
        FBirthTime := (Times.NewTime - FCurrTime) * 2 + FBirthTime;
        if FBirthTime > FCurrTime then
        begin
          FBirthTime := Times.NewTime;
          FTimeBounceBackward := False;
          if Assigned(FOnEndTimeReached) then
            FOnEndTimeReached(Self);
          if not FTimeLoop then
          begin
            FStartTime := 0;
            FLifeTime := 0;
            FEndTime := 0;
          end;
        end;
      end;
      if FBirthTime = 0 then
        FBirthTime := Times.NewTime;
      EndOfLife := FStartTime + FLifeTime + FEndTime + FBirthTime;
      if EndOfLife + FSleepTime < Times.NewTime then
      begin
        FCurrTime := Times.NewTime;
        if Assigned(FOnEndTimeReached) then
          FOnEndTimeReached(Self);
        if FTimeLoop then
        begin
          if FTimeLoopBackward then
            FTimeBounceBackward := True
          else
          begin
            FTimeBounceBackward := False;
            FBirthTime := Times.NewTime;
          end;
        end
        else
        begin
          FStartTime := 0;
          FLifeTime := 0;
          FEndTime := 0;
        end;
      end
      else if Times.NewTime <= EndOfLife then
        FCurrTime := Times.NewTime;
    end;
  end;
end;
{ @end $7EF13C }

{ @routine $7EF518 TOSWAnimatedSprite_Notification }
procedure TOSWAnimatedSprite.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMaterialLibrary) then
    FMaterialLibrary := nil;
  inherited Notification(AComponent, Operation);
end;
{ @end $7EF518 }

{ @routine $7EF538 TOSWAnimatedSprite_DefineProperties }
procedure TOSWAnimatedSprite.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('SpriteAnimations', ReadAnimations, WriteAnimations,
    FAnimations.FCount > 0);
end;
{ @end $7EF538 }

{ @routine $7EF58C TOSWAnimatedSprite_WriteAnimations }
procedure TOSWAnimatedSprite.WriteAnimations(Stream: TStream);
var
  Writer: TWriter;
begin
  Writer := TWriter.Create(Stream, 16384);
  try
    FAnimations.WriteToFiler(Writer);
  finally
    Writer.Free;
  end;
end;
{ @end $7EF58C }

{ @routine $7EF5E8 TOSWAnimatedSprite_ReadAnimations }
procedure TOSWAnimatedSprite.ReadAnimations(Stream: TStream);
var
  Reader: TReader;
begin
  Reader := TReader.Create(Stream, 16384);
  try
    FAnimations.ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;
{ @end $7EF5E8 }

{ @routine $7EF644 TOSWAnimatedSprite_NextFrame }
procedure TOSWAnimatedSprite.NextFrame;
var
  CurrentFrame, StartFrame, EndFrame: Integer;
  Animation: TSpriteAnimation;
begin
  if (FAnimationIndex = -1) or (FAnimationIndex >= FAnimations.FCount) then
    Exit;
  Animation := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex));
  CurrentFrame := Animation.FCurrentFrame;
  if Animation.FDimensions = sfdManual then
  begin
    StartFrame := 0;
    EndFrame := Animation.FFrames.FCount - 1;
  end
  else
  begin
    StartFrame := Animation.FStartFrame;
    EndFrame := Animation.FEndFrame;
  end;

  case FAnimationMode of
    samLoop, samBounceForward, samPlayOnce:
      begin
        if (CurrentFrame = EndFrame) and Assigned(FOnEndFrameReached) then
          FOnEndFrameReached(Self);
        Inc(CurrentFrame);
      end;
    samBounceBackward, samLoopBackward:
      begin
        if (CurrentFrame = StartFrame) and Assigned(FOnStartFrameReached) then
          FOnStartFrameReached(Self);
        Dec(CurrentFrame);
      end;
  end;
  if (FAnimationMode <> samNone) and Assigned(FOnFrameChanged) then
    FOnFrameChanged(Self);

  case FAnimationMode of
    samPlayOnce:
      if CurrentFrame > EndFrame then
        SetAnimationMode(samNone);
    samLoop:
      if CurrentFrame > EndFrame then
        CurrentFrame := StartFrame;
    samBounceForward:
      if CurrentFrame = EndFrame then
        SetAnimationMode(samBounceBackward);
    samLoopBackward:
      if CurrentFrame < StartFrame then
        CurrentFrame := EndFrame;
    samBounceBackward:
      if CurrentFrame = StartFrame then
        SetAnimationMode(samBounceForward);
  end;
  Animation.SetCurrentFrame(CurrentFrame);
end;
{ @end $7EF644 }

{ @routine $7EF780 TOSWAnimatedSprite_SetInterval }
procedure TOSWAnimatedSprite.SetInterval(Value: Integer);
begin
  if Value <> FInterval then
    FInterval := Value;
end;
{ @end $7EF780 }

{ @routine $7EF790 TOSWAnimatedSprite_SetFrameRate }
procedure TOSWAnimatedSprite.SetFrameRate(Value: Single);
begin
  if Value > 0.0 then
    SetInterval(OSWGeometry.Round(1000 / Value))
  else
    SetInterval(0);
end;
{ @end $7EF790 }

{ @routine $7EF7DC TOSWAnimatedSprite_GetFrameRate }
function TOSWAnimatedSprite.GetFrameRate: Single;
begin
  if FInterval > 0 then
    Result := 1000 / FInterval
  else
    Result := 0;
end;
{ @end $7EF7DC }

{ @routine $7EF80C TOSWAnimatedSprite_SetStartColor }
procedure TOSWAnimatedSprite.SetStartColor(Value: TOSWColor);
begin
  FStartColor.Assign(Value);
end;
{ @end $7EF80C }

{ @routine $7EF818 TOSWAnimatedSprite_SetLifeColor }
procedure TOSWAnimatedSprite.SetLifeColor(Value: TOSWColor);
begin
  FLifeColor.Assign(Value);
end;
{ @end $7EF818 }

{ @routine $7EF824 TOSWAnimatedSprite_SetEndColor }
procedure TOSWAnimatedSprite.SetEndColor(Value: TOSWColor);
begin
  FEndColor.Assign(Value);
end;
{ @end $7EF824 }

{ @routine $7EF830 TOSWAnimatedSprite_SetAnimationIndex }
procedure TOSWAnimatedSprite.SetAnimationIndex(Value: Integer);
begin
  if Value <> FAnimationIndex then
  begin
    FAnimationIndex := Value;
    if FAnimationIndex < 0 then
      FAnimationIndex := -1;
    if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.FCount) then
      with TSpriteAnimation(FAnimations.GetItems(FAnimationIndex)) do
        case FAnimationMode of
          samNone..samBounceForward: SetCurrentFrame(FStartFrame);
          samBounceBackward..samLoopBackward: SetCurrentFrame(FEndFrame);
        end;
  end;
end;
{ @end $7EF830 }

{ @routine $7EF89C TOSWAnimatedSprite_SetAnimationMode }
procedure TOSWAnimatedSprite.SetAnimationMode(Value: TSpriteAnimationMode);
begin
  if Value <> FAnimationMode then
    FAnimationMode := Value;
end;
{ @end $7EF89C }

{ @routine $7EF8AC TOSWAnimatedSprite_SetMaterialLibrary }
procedure TOSWAnimatedSprite.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  if Value <> FMaterialLibrary then
  begin
    if Assigned(FMaterialLibrary) then
      FMaterialLibrary.RemoveFreeNotification(Self);
    FMaterialLibrary := Value;
    if Assigned(FMaterialLibrary) then
      FMaterialLibrary.FreeNotification(Self);
    for I := 0 to FAnimations.FCount - 1 do
    begin
      TSpriteAnimation(FAnimations.GetItems(I)).FLibMaterialIndex := -1;
      TSpriteAnimation(FAnimations.GetItems(I)).FLibMaterialCached := nil;
    end;
  end;
end;
{ @end $7EF8AC }

{ @routine $7EF91C TOSWAnimatedSprite_SetPixelRatio }
procedure TOSWAnimatedSprite.SetPixelRatio(Value: Integer);
begin
  if (Value <> FPixelRatio) and (Value > 0) then
    FPixelRatio := Value;
end;
{ @end $7EF91C }

{ @routine $7EF930 TOSWAnimatedSprite_SetRotation }
procedure TOSWAnimatedSprite.SetRotation(Value: Single);
begin
  if Value <> FRotation then
    FRotation := Value;
end;
{ @end $7EF930 }

{ @routine $7EF950 TOSWAnimatedSprite_SetMirrorU }
procedure TOSWAnimatedSprite.SetMirrorU(Value: Boolean);
begin
  if Value <> FMirrorU then
    FMirrorU := Value;
end;
{ @end $7EF950 }

{ @routine $7EF960 TOSWAnimatedSprite_SetMirrorV }
procedure TOSWAnimatedSprite.SetMirrorV(Value: Boolean);
begin
  if Value <> FMirrorV then
    FMirrorV := Value;
end;
{ @end $7EF960 }

{ @routine $7EF970 TOSWAnimatedSprite_GetAnimationLibMaterial }
function TOSWAnimatedSprite.GetAnimationLibMaterial: TOSWLibMaterial;
begin
  if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.FCount) then
    Result := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex)).GetLibMaterialCached
  else
    Result := nil;
end;
{ @end $7EF970 }

{ @routine $7EF9A4 TOSWAnimatedSprite_GetAnimationIndMaterial }
function TOSWAnimatedSprite.GetAnimationIndMaterial: Integer;
begin
  if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.FCount) then
    Result := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex)).GetLibMaterialIndex
  else
    Result := -1;
end;
{ @end $7EF9A4 }

{ @routine $7EF9DC TOSWAnimatedSprite_GetAnimation }
function TOSWAnimatedSprite.GetAnimation: TSpriteAnimation;
begin
  if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.FCount) then
    Result := TSpriteAnimation(FAnimations.GetItems(FAnimationIndex))
  else
    Result := nil;
end;
{ @end $7EF9DC }

{ @routine $7EFA0C TOSWAnimatedSprite_GetOrCreateAxisAlignedToCamAng }
function TOSWAnimatedSprite.GetOrCreateAxisAlignedToCamAng: TVectorList;
begin
  if not Assigned(FAxisAlignedToCamAngles) then
  begin
    FAxisAlignedToCamAngles := TVectorList.Create;
    FAxisAlignedToCamAngles.ReleaseOnClear := False;
  end;
  Result := FAxisAlignedToCamAngles;
end;
{ @end $7EFA0C }

{ @routine $7EFA3C TOSWAnimatedSprite_FreeAxisAlignedToCamAng }
procedure TOSWAnimatedSprite.FreeAxisAlignedToCamAng;
begin
  if Assigned(FAxisAlignedToCamAngles) then
    OSWCrossPlatform.FreeAndNil(FAxisAlignedToCamAngles);
end;
{ @end $7EFA3C }

{ @routine $7EFA50 TOSWAnimatedSpriteFXManager_DoEndTimeReached }
procedure TOSWAnimatedSpriteFXManager.DoEndTimeReached(Sender: TObject);
begin
  if Assigned(TOSWAnimatedSprite(Sender).TagObject) and
     (TOSWAnimatedSprite(Sender).TagObject is TOSWBAnimatedSpriteFX) then
  begin
    with TOSWAnimatedSprite(Sender) do
    begin
      if (TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeState <> '')
          and (TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject is TXGameObject) then
        TXGameObject(TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject).ExecuteState(
          TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeState);
      if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeHide then
        SetVisible(False);
      if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeDisable then
        FEnabled := False;
    end;
    if TOSWBAnimatedSpriteFX(TOSWAnimatedSprite(Sender).FSpatialData).FOnEndTimeFree then
      TOSWBAnimatedSpriteFX(TOSWAnimatedSprite(Sender).FSpatialData).FPendingFree := True
    else
      with TOSWAnimatedSprite(Sender) do
        if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndTimeFreeOwner and Assigned(gProject) then
          gProject.GetSpacePartition.AddToDestroyList(
            TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject);
  end;
end;
{ @end $7EFA50 }

{ @routine $7EFB2C TOSWAnimatedSpriteFXManager_DoFrameChanged }
procedure TOSWAnimatedSpriteFXManager.DoFrameChanged(Sender: TObject);
begin
  with TOSWAnimatedSprite(Sender) do
    if Assigned(TagObject) and
      (TagObject is TOSWBAnimatedSpriteFX) and
      (TOSWBAnimatedSpriteFX(TagObject).FOnFrameState <> '') and
      (TOSWBAnimatedSpriteFX(TagObject).OwnerBaseSceneObject is TXGameObject) then
      TXGameObject(TOSWBAnimatedSpriteFX(TagObject).OwnerBaseSceneObject).ExecuteState(
        TOSWBAnimatedSpriteFX(TagObject).FOnFrameState);
end;
{ @end $7EFB2C }

{ @routine $7EFB88 TOSWAnimatedSpriteFXManager_DoEndFrameReached }
procedure TOSWAnimatedSpriteFXManager.DoEndFrameReached(Sender: TObject);
begin
  if Assigned(TOSWAnimatedSprite(Sender).TagObject) and
     (TOSWAnimatedSprite(Sender).TagObject is TOSWBAnimatedSpriteFX) then
  begin
    with TOSWAnimatedSprite(Sender) do
    begin
      if (TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameState <> '')
          and (TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject is TXGameObject) then
        TXGameObject(TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject).ExecuteState(
          TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameState);
      if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameHide then
        SetVisible(False);
      if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameDisable then
        FEnabled := False;
    end;
    if TOSWBAnimatedSpriteFX(TOSWAnimatedSprite(Sender).FSpatialData).FOnEndFrameFree then
      TOSWBAnimatedSpriteFX(TOSWAnimatedSprite(Sender).FSpatialData).FPendingFree := True
    else
      with TOSWAnimatedSprite(Sender) do
        if TOSWBAnimatedSpriteFX(FSpatialData).FOnEndFrameFreeOwner and Assigned(gProject) then
          gProject.GetSpacePartition.AddToDestroyList(
            TOSWBAnimatedSpriteFX(FSpatialData).OwnerBaseSceneObject);
  end;
end;
{ @end $7EFB88 }

{ @routine $7EFC64 TOSWAnimatedSpriteFXManager_DoStartFrameReached }
procedure TOSWAnimatedSpriteFXManager.DoStartFrameReached(Sender: TObject);
begin
  with TOSWAnimatedSprite(Sender) do
    if Assigned(TagObject) and
      (TagObject is TOSWBAnimatedSpriteFX) and
      (TOSWBAnimatedSpriteFX(TagObject).FOnStartFrameState <> '') and
      (TOSWBAnimatedSpriteFX(TagObject).OwnerBaseSceneObject is TXGameObject) then
      TXGameObject(TOSWBAnimatedSpriteFX(TagObject).OwnerBaseSceneObject).ExecuteState(
        TOSWBAnimatedSpriteFX(TagObject).FOnStartFrameState);
end;
{ @end $7EFC64 }

{ @routine $7EFCC0 TOSWAnimatedSpriteFXManager_SetRenderer }
procedure TOSWAnimatedSpriteFXManager.SetRenderer(Value: TOSWAnimatedSpriteFXRenderer);
begin
  if Value <> FRenderer then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;
{ @end $7EFCC0 }

{ @routine $7EFCEC TOSWAnimatedSpriteFXManager_RegisterClient }
procedure TOSWAnimatedSpriteFXManager.RegisterClient(Effect: TOSWBAnimatedSpriteFX);
var
  I: Integer;
begin
  {$IFDEF FPC}
  if Assigned(Effect) then
  begin
    if (Effect.FClientListIndex >= 0) and (Effect.FClientListIndex < FEffects.Count) and
       (FEffects.List^[Effect.FClientListIndex] = Pointer(Effect)) then
      Exit;
    Effect.FClientListIndex := FEffects.Count;
    FEffects.Add(Effect);
    Effect.FManager := Self;
    Effect.FSprite.SetMaterialLibrary(FMaterialLibrary);
    for I := 0 to Effect.FSprite.FAnimations.FCount - 1 do
      TSpriteAnimation(Effect.FSprite.FAnimations.GetItems(I)).SetLibMaterialName(
        TSpriteAnimation(Effect.FSprite.FAnimations.GetItems(I)).FLibMaterialName);
    Effect.FSprite.FOnEndTimeReached := DoEndTimeReached;
    Effect.FSprite.FOnFrameChanged := DoFrameChanged;
    Effect.FSprite.FOnEndFrameReached := DoEndFrameReached;
    Effect.FSprite.FOnStartFrameReached := DoStartFrameReached;
    Effect.ClearDynamicUniforms;
  end;
  {$ELSE}
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
    Effect.FSprite.SetMaterialLibrary(FMaterialLibrary);
    for I := 0 to Effect.FSprite.FAnimations.FCount - 1 do
      TSpriteAnimation(Effect.FSprite.FAnimations.GetItems(I)).SetLibMaterialName(
        TSpriteAnimation(Effect.FSprite.FAnimations.GetItems(I)).FLibMaterialName);
    Effect.FSprite.FOnEndTimeReached := DoEndTimeReached;
    Effect.FSprite.FOnFrameChanged := DoFrameChanged;
    Effect.FSprite.FOnEndFrameReached := DoEndFrameReached;
    Effect.FSprite.FOnStartFrameReached := DoStartFrameReached;
    Effect.ClearDynamicUniforms;
  end;
  {$ENDIF}
end;
{ @end $7EFCEC }

{ @routine $7EFDB8 TOSWAnimatedSpriteFXManager_UnRegisterClient }
procedure TOSWAnimatedSpriteFXManager.UnRegisterClient(Effect: TOSWBAnimatedSpriteFX);
{$IFDEF FPC}
var
  Idx, LastIdx: Integer;
  LastEff: TOSWBAnimatedSpriteFX;
{$ENDIF}
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    {$IFDEF FPC}
    Idx := Effect.FClientListIndex;
    if (Idx < 0) or (Idx >= FEffects.Count) or (FEffects.List^[Idx] <> Pointer(Effect)) then
      Idx := FEffects.IndexOf(Effect);
    if Idx >= 0 then
    begin
      LastIdx := FEffects.Count - 1;
      if Idx <> LastIdx then
      begin
        LastEff := TOSWBAnimatedSpriteFX(FEffects.List^[LastIdx]);
        FEffects.List^[Idx] := LastEff;
        if LastEff <> nil then LastEff.FClientListIndex := Idx;
      end;
      FEffects.Delete(LastIdx);
    end;
    Effect.FClientListIndex := -1;
    {$ELSE}
    FEffects.Remove(Effect);
    {$ENDIF}
    Effect.ClearDynamicUniforms;
  end;
end;
{ @end $7EFDB8 }

{ @routine $7EFDD8 TOSWAnimatedSpriteFXManager_UnRegisterAllClients }
procedure TOSWAnimatedSpriteFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
  begin
    TOSWBAnimatedSpriteFX(FEffects[I]).FManager := nil;
    {$IFDEF FPC}
    TOSWBAnimatedSpriteFX(FEffects[I]).FClientListIndex := -1;
    {$ENDIF}
  end;
  FEffects.Clear;
end;
{ @end $7EFDD8 }

{ @routine $7EFE0C TOSWAnimatedSpriteFXManager_SetCadencer }
procedure TOSWAnimatedSpriteFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if Assigned(FCadencer) then
      FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Subscribe(Self);
  end;
end;
{ @end $7EFE0C }

{ @routine $7EFE38 TOSWAnimatedSpriteFXManager_SetMaterialLibrary }
procedure TOSWAnimatedSpriteFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I, J: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to FEffects.Count - 1 do
    with TOSWBAnimatedSpriteFX(FEffects[I]) do
    begin
      FSprite.SetMaterialLibrary(FMaterialLibrary);
      for J := 0 to FSprite.FAnimations.FCount - 1 do
        TSpriteAnimation(FSprite.FAnimations.GetItems(J)).SetLibMaterialName(
          TSpriteAnimation(FSprite.FAnimations.GetItems(J)).FLibMaterialName);
    end;
end;
{ @end $7EFE38 }

{ @routine $7EFEC8 TOSWAnimatedSpriteFXManager_SetShaderID }
procedure TOSWAnimatedSpriteFXManager.SetShaderID(Value: Integer);
var
  I: Integer;
begin
  if FShaderID <> Value then
  begin
    FShaderID := Value;
    for I := 0 to FEffects.Count - 1 do
      TOSWBAnimatedSpriteFX(FEffects[I]).ClearDynamicUniforms;
  end;
end;
{ @end $7EFEC8 }

{ @routine $7EFEFC TOSWAnimatedSpriteFXManager_Notification }
procedure TOSWAnimatedSpriteFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      SetCadencer(nil)
    else if AComponent = FRenderer then
      SetRenderer(nil);
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $7EFEFC }

{ @routine $7EFF38 TOSWAnimatedSpriteFXManager_Create }
constructor TOSWAnimatedSpriteFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TPersistentObjectList.Create;
  FEffects.ReleaseStorageOnClear := False;
  RegisterManager(Self);
  FCadencer := nil;
  FRenderer := nil;
  LibManagerName := '';
  FMaterialLibrary := nil;
  OnEndTimeReached := nil;
  OnFrameChanged := nil;
  OnEndFrameReached := nil;
  OnStartFrameReached := nil;
  FSorting := assBackward;
  FMaterialEffects := TPersistentObjectList.Create;
  FMaterialEffects.ReleaseStorageOnClear := False;
  FShaderID := -2;
  FVisibilityCulling := False;
end;
{ @end $7EFF38 }

{ @routine $7EFFF0 TOSWAnimatedSpriteFXManager_Destroy }
destructor TOSWAnimatedSpriteFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FEffects.Free;
  FMaterialEffects.CleanFree;
  inherited Destroy;
end;
{ @end $7EFFF0 }

{ @routine $7F0048 TOSWAnimatedSpriteFXManager_Assign }
procedure TOSWAnimatedSpriteFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWAnimatedSpriteFXManager then
    with TOSWAnimatedSpriteFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
      Self.SetMaterialLibrary(FMaterialLibrary);
      Self.OnEndTimeReached := OnEndTimeReached;
      Self.OnFrameChanged := OnFrameChanged;
      Self.OnEndFrameReached := OnEndFrameReached;
      Self.OnStartFrameReached := OnStartFrameReached;
      Self.FSorting := FSorting;
      Self.SetShaderID(FShaderID);
      Self.FVisibilityCulling := FVisibilityCulling;
    end;
end;
{ @end $7F0048 }

{ @routine $7F00D8 TOSWAnimatedSpriteFXManager_DoProgress }
procedure TOSWAnimatedSpriteFXManager.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $7F00D8 }

{ @routine $7F00DC TOSWAnimatedSpriteFXManager_LoadFromStruct }
function TOSWAnimatedSpriteFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    FSorting := TAnimatedSpriteFXSorting(GetEnumByName(cTAnimatedSpriteFXSorting, Node.ReadAsString('Sorting', ''), Ord(FSorting)));
    SetShaderID(Node.ReadAsInteger('ShaderID', FShaderID));
    FVisibilityCulling := Node.ReadAsBoolean('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;
{ @end $7F00DC }

{ @routine $7F01BC TOSWAnimatedSpriteFXManager_SaveToStruct }
function TOSWAnimatedSpriteFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Sorting', cTAnimatedSpriteFXSorting[FSorting]);
  Node.WriteAsInteger('ShaderID', FShaderID);
  Node.WriteAsBoolean('VisibilityCulling', FVisibilityCulling);
  Result := True;
end;
{ @end $7F01BC }

{ @routine $7F0244 TOSWAnimatedSpriteFXManager_DoRender }
procedure TOSWAnimatedSpriteFXManager.DoRender(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  SavedIgnoreMaterials, UseShader: Boolean;
  MaterialEffects: TPersistentObjectList;
  SavedShaderID, MaterialIndex: Integer;
  SavedTarget: TXShaderTarget;
  ActiveShader, Shader: TXCustomShader;
  Effect: TOSWBAnimatedSpriteFX;
begin
  if FEffects.Count = 0 then Exit;
  if (FSorting = assMaterial) and Assigned(FMaterialLibrary) and
    (FMaterialEffects.Count <> FMaterialLibrary.Materials.Count) then
  begin
    FMaterialEffects.Clean;
    FMaterialEffects.SetCount(FMaterialLibrary.Materials.Count);
    for I := 0 to FMaterialEffects.Count - 1 do
    begin
      FMaterialEffects.Put(I, TPersistentObjectList.Create);
      TPersistentObjectList(FMaterialEffects.Get(I)).ReleaseStorageOnClear := False;
    end;
  end;

  UseShader := Assigned(FRenderer) and Assigned(FRenderer.FLightShader) and FRenderer.FLightShader.Enabled
    and TXLightShader(FRenderer.FLightShader).GetGLSLSupport;
  if UseShader then
  begin
    Shader := TXLightShader(FRenderer.FLightShader).GetShaderByID(FShaderID);
    if Assigned(Shader) then
    begin
      ActiveShader := TXLightShader(FRenderer.FLightShader).GetAppliedShader;
      SavedShaderID := TXLightShader(FRenderer.FLightShader).ShaderID;
      SavedTarget := TXLightShader(FRenderer.FLightShader).ShaderTarget;
      if Assigned(ActiveShader) then
        RCI.States.UnApplyShader(FRenderer.FLightShader, @RCI);
      TXLightShader(FRenderer.FLightShader).PrepareShaderByID(FShaderID);
      RCI.States.ApplyShader(FRenderer.FLightShader, @RCI, Self);
    end;
  end
  else
    Shader := nil;

  case FSorting of
    assBackward:
      for I := FEffects.Count - 1 downto 0 do
      begin
        Effect := TOSWBAnimatedSpriteFX(FEffects.Get(I));
        if (not FVisibilityCulling) or IsVolumeClipped1(Effect.OwnerBaseSceneObject.GetAbsolutePosition, 0, RCI.Frustum) then
        begin
          Effect.BuildMatrix(RCI);
          Effect.BuildUniforms(RCI, Shader);
          Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
        end;
      end;
    assForward:
      for I := 0 to FEffects.Count - 1 do
      begin
        Effect := TOSWBAnimatedSpriteFX(FEffects.Get(I));
        if (not FVisibilityCulling) or IsVolumeClipped1(Effect.OwnerBaseSceneObject.GetAbsolutePosition, 0, RCI.Frustum) then
        begin
          Effect.BuildMatrix(RCI);
          Effect.BuildUniforms(RCI, Shader);
          Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
        end;
      end;
    assMaterial:
      begin
        SavedIgnoreMaterials := RCI.IgnoreMaterials;
        for I := 0 to FEffects.Count - 1 do
        begin
          Effect := TOSWBAnimatedSpriteFX(FEffects.Get(I));
          if Effect.FSprite.IsRenderNeeded and Effect.OwnerHierarchicalVisibility then
            if (not FVisibilityCulling) or IsVolumeClipped1(Effect.OwnerBaseSceneObject.GetAbsolutePosition, 0, RCI.Frustum) then
            begin
              MaterialIndex := Effect.FSprite.GetAnimationIndMaterial;
              if (MaterialIndex >= 0) and (MaterialIndex < FMaterialEffects.Count) then
                TPersistentObjectList(FMaterialEffects.List^[MaterialIndex]).Add(Effect);
            end;
        end;
        for I := 0 to FMaterialEffects.Count - 1 do
        begin
          MaterialEffects := TPersistentObjectList(FMaterialEffects.List^[I]);
          if MaterialEffects.Count > 0 then
          begin
            RCI.States.PerformDisable(stBlend);
            RCI.States.PerformDisable(stAlphaTest);
            RCI.States.SetBlendFunc(bfOne, bfZero);
            FMaterialLibrary.Materials.GetItems(I).Material.Apply(RCI);
            if stagMultiTextured in RCI.States.ShaderOptions then
              FMaterialLibrary.Materials.GetItems(I).FShaderTextures.Apply(RCI);
            RCI.IgnoreMaterials := True;
            for J := 0 to MaterialEffects.Count - 1 do
            begin
              Effect := TOSWBAnimatedSpriteFX(MaterialEffects.List^[J]);
              Effect.BuildMatrix(RCI);
              Effect.BuildUniforms(RCI, Shader);
              Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
            end;
            RCI.IgnoreMaterials := SavedIgnoreMaterials;
            if stagMultiTextured in RCI.States.ShaderOptions then
              FMaterialLibrary.Materials.GetItems(I).FShaderTextures.UnApply(RCI);
            FMaterialLibrary.Materials.GetItems(I).Material.UnApply(RCI);
            TPersistentObjectList(FMaterialEffects.List^[I]).Clear;
          end;
        end;
        RCI.IgnoreMaterials := SavedIgnoreMaterials;
      end;
  end;

  if Assigned(Shader) then
  begin
    RCI.States.UnApplyShader(FRenderer.FLightShader, @RCI);
    if Assigned(ActiveShader) then
    begin
      TXLightShader(FRenderer.FLightShader).ShaderID := SavedShaderID;
      TXLightShader(FRenderer.FLightShader).SetShaderTarget(SavedTarget);
      RCI.States.ApplyShader(FRenderer.FLightShader, @RCI, Self);
    end;
  end;
end;
{ @end $7F0244 }

{ @routine $7F0720 TOSWBAnimatedSpriteFX_WriteToFiler }
procedure TOSWBAnimatedSpriteFX.WriteToFiler(Writer: TWriter);
var
  I, J: Integer;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
  Angle: TVector;
begin
  inherited;
  Writer.WriteInteger(5);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  Writer.WriteInteger(FSprite.FAnimations.FCount);
  for I := 0 to FSprite.FAnimations.FCount - 1 do
  begin
    Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(I));
    Writer.WriteInteger(Animation.FCurrentFrame);
    Writer.WriteInteger(Animation.FStartFrame);
    Writer.WriteInteger(Animation.FEndFrame);
    Writer.WriteInteger(Animation.FFrameWidth);
    Writer.WriteInteger(Animation.FFrameHeight);
    Writer.WriteString(Animation.FLibMaterialName);
    Writer.WriteInteger(Animation.FFrames.FCount);
    for J := 0 to Animation.FFrames.FCount - 1 do
    begin
      Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(J));
      Writer.WriteInteger(Frame.FOffsetX);
      Writer.WriteInteger(Frame.FOffsetY);
      Writer.WriteInteger(Frame.FWidth);
      Writer.WriteInteger(Frame.FHeight);
    end;
    Writer.WriteInteger(Ord(Animation.FDimensions));
    Writer.WriteInteger(Animation.FInterval);
    Writer.WriteSingle(Animation.GetFrameRate);
    Writer.WriteInteger(Animation.FMargins.FLeft);
    Writer.WriteInteger(Animation.FMargins.FTop);
    Writer.WriteInteger(Animation.FMargins.FRight);
    Writer.WriteInteger(Animation.FMargins.FBottom);
    Writer.WriteInteger(Animation.FImageWidth);
    Writer.WriteInteger(Animation.FImageHeight);
    Animation.UniformsToFiler(Writer);
  end;
  Writer.WriteInteger(FSprite.FInterval);
  Writer.WriteInteger(FSprite.FAnimationIndex);
  Writer.WriteInteger(Ord(FSprite.FAnimationMode));
  Writer.WriteInteger(FSprite.FPixelRatio);
  Writer.WriteSingle(FSprite.FRotation);
  Writer.WriteBoolean(FSprite.FMirrorU);
  Writer.WriteBoolean(FSprite.FMirrorV);
  Writer.WriteSingle(FSprite.GetFrameRate);
  FSprite.FPosition.WriteToFiler(Writer);
  FSprite.FScale.WriteToFiler(Writer);
  FSprite.FDirection.WriteToFiler(Writer);
  FSprite.FUp.WriteToFiler(Writer);
  Writer.WriteBoolean(FSprite.FVisible);
  Writer.WriteString(FOnFrameState);
  Writer.WriteString(FOnEndFrameState);
  Writer.WriteString(FOnStartFrameState);
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
  Writer.WriteBoolean(FUseTLF);
  Writer.WriteBoolean(FUseAnim);
  Writer.WriteBoolean(FAnimIgnoreBlend);
  Writer.WriteString(FAnimNameOnly);
  Writer.WriteInteger(FAnimIndOnly);
  Writer.WriteInteger(FAnimStartFrame);
  Writer.WriteInteger(FAnimEndFrame);
  Writer.WriteSingle(FAnimFadeTime);
  Writer.WriteBoolean(FSprite.FNoZWrite);
  Writer.WriteBoolean(FSprite.FNoZTest);
  Writer.WriteBoolean(FSprite.FUseLifeColor);
  FSprite.FStartColor.WriteToFiler(Writer);
  Writer.WriteSingle(FSprite.FStartTime);
  FSprite.FLifeColor.WriteToFiler(Writer);
  Writer.WriteSingle(FSprite.FLifeTime);
  FSprite.FEndColor.WriteToFiler(Writer);
  Writer.WriteSingle(FSprite.FEndTime);
  Writer.WriteSingle(FSprite.FBirthTime);
  Writer.WriteSingle(FSprite.FCurrTime);
  Writer.WriteString(FOnEndTimeState);
  Writer.WriteBoolean(FSprite.FTimeLoop);
  Writer.WriteBoolean(FSprite.FTimeLoopBackward);
  Writer.WriteBoolean(FSprite.FTimeBounceBackward);
  Writer.WriteBoolean(FOnEndTimeFree);
  Writer.WriteBoolean(FOnEndTimeHide);
  Writer.WriteBoolean(FOnEndTimeDisable);
  Writer.WriteBoolean(FOnEndTimeFreeOwner);
  Writer.WriteBoolean(FOnEndFrameFree);
  Writer.WriteBoolean(FOnEndFrameHide);
  Writer.WriteBoolean(FOnEndFrameDisable);
  Writer.WriteBoolean(FOnEndFrameFreeOwner);
  Writer.WriteSingle(FSprite.FStartPower);
  Writer.WriteSingle(FSprite.FEndPower);
  Writer.WriteSingle(FSprite.FTurn);
  Writer.WriteBoolean(FSprite.FLerpScale);
  Writer.WriteBoolean(FSprite.FLerpRotation);
  Writer.WriteSingle(FSprite.FStartScale);
  Writer.WriteSingle(FSprite.FStartRotation);
  Writer.WriteSingle(FSprite.FEndScale);
  Writer.WriteSingle(FSprite.FEndRotation);
  Writer.WriteSingle(FSprite.FSleepTime);
  Writer.Write(FSprite.FStartPosition, SizeOf(FSprite.FStartPosition));
  Writer.Write(FSprite.FEndPosition, SizeOf(FSprite.FEndPosition));
  Writer.WriteBoolean(FSprite.FLerpPosition);
  Writer.WriteBoolean(FSprite.FLerpAround);
  Writer.WriteSingle(FSprite.FTurnTime);
  Writer.WriteSingle(FSprite.FTurnDelta);
  Writer.WriteSingle(FSprite.FAlphaStartFactor);
  Writer.WriteSingle(FSprite.FAlphaEndFactor);
  Writer.WriteSingle(FSprite.FAlphaTime);
  Writer.WriteSingle(FSprite.FAlphaDelta);
  Writer.WriteSingle(FSprite.FAlphaPower);
  Writer.WriteBoolean(FSprite.FAlphaReset);
  Writer.WriteBoolean(FSprite.FAlphaDisabled);
  Writer.WriteBoolean(FSprite.FAlphaInvisible);
  Writer.WriteBoolean(FSprite.FEnabled);
  Writer.WriteBoolean(FSprite.FAxisAligned);
  Writer.Write(FSprite.FAxisAlignedX, SizeOf(FSprite.FAxisAlignedX));
  Writer.Write(FSprite.FAxisAlignedY, SizeOf(FSprite.FAxisAlignedY));
  Writer.WriteBoolean(FSprite.FAxisAlignedToCamera);
  Writer.Write(FSprite.FAxisAlignedToCamDir, SizeOf(FSprite.FAxisAlignedToCamDir));
  Writer.Write(FSprite.FAxisAlignedToCamRot, SizeOf(FSprite.FAxisAlignedToCamRot));
  if Assigned(FSprite.FAxisAlignedToCamAngles) then
  begin
    Writer.WriteInteger(FSprite.FAxisAlignedToCamAngles.Count);
    for I := 0 to FSprite.FAxisAlignedToCamAngles.Count - 1 do
    begin
      Angle := FSprite.FAxisAlignedToCamAngles.Get(I);
      Writer.Write(Angle, SizeOf(Angle));
    end;
  end
  else
    Writer.WriteInteger(0);
  Writer.WriteInteger(FSprite.FAxisAlignedToCamEul);
  Writer.WriteSingle(FSprite.FPolygonOffsetFactor);
  Writer.WriteSingle(FSprite.FPolygonOffsetUnits);
end;
{ @end $7F0720 }

{ @routine $7F0E10 TOSWBAnimatedSpriteFX_ReadFromFiler }
procedure TOSWBAnimatedSpriteFX.ReadFromFiler(Reader: TReader);
var
  Angle: TVector;
  ElapsedTime: Double;
  Vector: TAffineVector;
  ManagerName: AnsiString;
  Item: TXPFXItem;
  Version, I, J, Count, FrameCount: Integer;
  Frame: TSpriteAnimFrame;
  Animation: TSpriteAnimation;
begin
  inherited;
  Version := Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxAnimatedSprite) then
      SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
  end;
  FSprite.FAnimations.Clear;
  Count := Reader.ReadInteger;
  for I := 0 to Count - 1 do
  begin
    Animation := FSprite.FAnimations.Add;
    Animation.SetCurrentFrame(Reader.ReadInteger);
    Animation.FStartFrame := Reader.ReadInteger;
    Animation.FEndFrame := Reader.ReadInteger;
    Animation.SetFrameWidth(Reader.ReadInteger);
    Animation.SetFrameHeight(Reader.ReadInteger);
    Animation.SetLibMaterialName(Reader.ReadString);
    Animation.FFrames.Clear;
    FrameCount := Reader.ReadInteger;
    for J := 0 to FrameCount - 1 do
    begin
      Frame := Animation.FFrames.Add;
      Frame.SetOffsetX(Reader.ReadInteger);
      Frame.SetOffsetY(Reader.ReadInteger);
      Frame.SetWidth(Reader.ReadInteger);
      Frame.SetHeight(Reader.ReadInteger);
    end;
    Animation.SetDimensions(TSpriteFrameDimensions(Reader.ReadInteger));
    Animation.SetInterval(Reader.ReadInteger);
    Animation.SetFrameRate(Reader.ReadSingle);
    Animation.FMargins.SetLeft(Reader.ReadInteger);
    Animation.FMargins.SetTop(Reader.ReadInteger);
    Animation.FMargins.SetRight(Reader.ReadInteger);
    Animation.FMargins.SetBottom(Reader.ReadInteger);
    Animation.FImageWidth := Reader.ReadInteger;
    Animation.FImageHeight := Reader.ReadInteger;
    if Version > 3 then
      Animation.UniformsFromFiler(Reader);
  end;
  FSprite.SetInterval(Reader.ReadInteger);
  FSprite.SetAnimationIndex(Reader.ReadInteger);
  FSprite.SetAnimationMode(TSpriteAnimationMode(Reader.ReadInteger));
  FSprite.SetPixelRatio(Reader.ReadInteger);
  FSprite.SetRotation(Reader.ReadSingle);
  FSprite.SetMirrorU(Reader.ReadBoolean);
  FSprite.SetMirrorV(Reader.ReadBoolean);
  FSprite.SetFrameRate(Reader.ReadSingle);
  FSprite.FPosition.ReadFromFiler(Reader);
  FSprite.FScale.ReadFromFiler(Reader);
  FSprite.FDirection.ReadFromFiler(Reader);
  FSprite.FUp.ReadFromFiler(Reader);
  FSprite.SetVisible(Reader.ReadBoolean);
  FOnFrameState := Reader.ReadString;
  FOnEndFrameState := Reader.ReadString;
  FOnStartFrameState := Reader.ReadString;
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
  FUseTLF := Reader.ReadBoolean;
  FUseAnim := Reader.ReadBoolean;
  FAnimIgnoreBlend := Reader.ReadBoolean;
  FAnimNameOnly := Reader.ReadString;
  FAnimIndOnly := Reader.ReadInteger;
  FAnimStartFrame := Reader.ReadInteger;
  FAnimEndFrame := Reader.ReadInteger;
  FAnimFadeTime := Reader.ReadSingle;
  FSprite.FNoZWrite := Reader.ReadBoolean;
  FSprite.FNoZTest := Reader.ReadBoolean;
  FSprite.FUseLifeColor := Reader.ReadBoolean;
  FSprite.FStartColor.ReadFromFiler(Reader);
  FSprite.FStartTime := Reader.ReadSingle;
  FSprite.FLifeColor.ReadFromFiler(Reader);
  FSprite.FLifeTime := Reader.ReadSingle;
  FSprite.FEndColor.ReadFromFiler(Reader);
  FSprite.FEndTime := Reader.ReadSingle;
  FSprite.FBirthTime := Reader.ReadSingle;
  FSprite.FCurrTime := Reader.ReadSingle;
  if OwnerBaseSceneObject <> nil then
  begin
    ElapsedTime := FSprite.FCurrTime - FSprite.FBirthTime;
    FSprite.FCurrTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
    FSprite.FBirthTime := FSprite.FCurrTime - ElapsedTime;
  end;
  FOnEndTimeState := Reader.ReadString;
  FSprite.FTimeLoop := Reader.ReadBoolean;
  FSprite.FTimeLoopBackward := Reader.ReadBoolean;
  FSprite.FTimeBounceBackward := Reader.ReadBoolean;
  FOnEndTimeFree := Reader.ReadBoolean;
  FOnEndTimeHide := Reader.ReadBoolean;
  FOnEndTimeDisable := Reader.ReadBoolean;
  FOnEndTimeFreeOwner := Reader.ReadBoolean;
  FOnEndFrameFree := Reader.ReadBoolean;
  FOnEndFrameHide := Reader.ReadBoolean;
  FOnEndFrameDisable := Reader.ReadBoolean;
  FOnEndFrameFreeOwner := Reader.ReadBoolean;
  FSprite.FStartPower := Reader.ReadSingle;
  FSprite.FEndPower := Reader.ReadSingle;
  FSprite.FTurn := Reader.ReadSingle;
  FSprite.FLerpScale := Reader.ReadBoolean;
  FSprite.FLerpRotation := Reader.ReadBoolean;
  FSprite.FStartScale := Reader.ReadSingle;
  FSprite.FStartRotation := Reader.ReadSingle;
  FSprite.FEndScale := Reader.ReadSingle;
  FSprite.FEndRotation := Reader.ReadSingle;
  FSprite.FSleepTime := Reader.ReadSingle;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FStartPosition := Vector;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FEndPosition := Vector;
  FSprite.FLerpPosition := Reader.ReadBoolean;
  FSprite.FLerpAround := Reader.ReadBoolean;
  FSprite.FTurnTime := Reader.ReadSingle;
  FSprite.FTurnDelta := Reader.ReadSingle;
  FSprite.FAlphaStartFactor := Reader.ReadSingle;
  FSprite.FAlphaEndFactor := Reader.ReadSingle;
  FSprite.FAlphaTime := Reader.ReadSingle;
  FSprite.FAlphaDelta := Reader.ReadSingle;
  FSprite.FAlphaPower := Reader.ReadSingle;
  FSprite.FAlphaReset := Reader.ReadBoolean;
  FSprite.FAlphaDisabled := Reader.ReadBoolean;
  FSprite.FAlphaInvisible := Reader.ReadBoolean;
  FSprite.FEnabled := Reader.ReadBoolean;
  if Version > 0 then
  begin
    FSprite.FAxisAligned := Reader.ReadBoolean;
    Reader.Read(FSprite.FAxisAlignedX, SizeOf(FSprite.FAxisAlignedX));
    Reader.Read(FSprite.FAxisAlignedY, SizeOf(FSprite.FAxisAlignedY));
    FSprite.FAxisAlignedToCamera := Reader.ReadBoolean;
    Reader.Read(FSprite.FAxisAlignedToCamDir, SizeOf(FSprite.FAxisAlignedToCamDir));
    Reader.Read(Vector, SizeOf(Vector));
    FSprite.FAxisAlignedToCamRot := Vector;
    if Version > 1 then
    begin
      Count := Reader.ReadInteger;
      if Count = 0 then
        FSprite.FreeAxisAlignedToCamAng
      else
      begin
        FSprite.GetOrCreateAxisAlignedToCamAng;
        for I := 0 to Count - 1 do
        begin
          Reader.Read(Angle, SizeOf(Angle));
          FSprite.FAxisAlignedToCamAngles.Add(Angle);
        end;
      end;
      if Version > 2 then
      begin
        FSprite.FAxisAlignedToCamEul := Reader.ReadInteger;
        if Version > 4 then
        begin
          FSprite.FPolygonOffsetFactor := Reader.ReadSingle;
          FSprite.FPolygonOffsetUnits := Reader.ReadSingle;
        end;
      end;
    end;
  end;
end;
{ @end $7F0E10 }

{ @routine $7F16C8 TOSWBAnimatedSpriteFX_DoParseKeyIndices }
function TOSWBAnimatedSpriteFX.DoParseKeyIndices(const Key: AnsiString; var Name, Remaining: AnsiString): Integer;
var
  AnimationPart, IndexText: AnsiString;
  I, J, Count, Index, SectionCount: Integer;
  Indices: array of Integer;
begin
  if IsDelimiterCharExists(Key, '[') and (GetDelimiterStringCount(Key, '[', '"') > 1) then
  begin
    Name := GetDelimiterStringByIndex(Key, '[', '"', 0);
    SectionCount := GetDelimiterStringCount(Key, '[', '"');
    SetLength(Indices, SectionCount - 1);
    Index := 0;
    for I := 1 to SectionCount - 1 do
    begin
      AnimationPart := GetDelimiterStringByIndex(Key, '[', '"', I);
      AnimationPart := StringReplace(AnimationPart, ']', '', [rfReplaceAll]);
      AnimationPart := Trim(AnimationPart);
      if IsDelimiterCharExists(AnimationPart, ',') then
      begin
        Count := GetDelimiterStringCount(AnimationPart, ',', '"');
        if Count > 1 then
          SetLength(Indices, Length(Indices) + Count - 1);
        for J := 0 to Count - 1 do
        begin
          IndexText := GetDelimiterStringByIndex(AnimationPart, ',', '"', J);
          IndexText := Trim(IndexText);
          Indices[Index] := StrToIntDef(IndexText, 0);
          Index := Index + 1;
        end;
      end
      else
      begin
        Indices[Index] := StrToIntDef(AnimationPart, 0);
        Index := Index + 1;
      end;
    end;
  end
  else
  begin
    Name := Key;
    SetLength(Indices, 1);
    Indices[0] := 0;
  end;
  if Length(Indices) > 1 then
  begin
    Remaining := '';
    for I := 1 to Length(Indices) - 1 do
      if Remaining = '' then
        Remaining := IntToStr(Indices[I])
      else
        Remaining := Remaining + ',' + IntToStr(Indices[I]);
    Remaining := Name + '[' + Remaining + ']';
  end
  else
    Remaining := Name;
  Result := Indices[0];
  Indices := nil;
end;
{ @end $7F16C8 }

{ @routine $7F19D0 TOSWBAnimatedSpriteFX_SetManager }
procedure TOSWBAnimatedSpriteFX.SetManager(Value: TOSWAnimatedSpriteFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
    ClearDynamicUniforms;
  end;
end;
{ @end $7F19D0 }

{$IFDEF FPC}
const
  cAnimSpritePoolCap = 64;
var
  gAnimSpritePool: array[0..cAnimSpritePoolCap - 1] of TOSWAnimatedSprite;
  gAnimSpritePoolCount: Integer = 0;

function AcquirePooledAnimatedSprite: TOSWAnimatedSprite; inline;
begin
  if gAnimSpritePoolCount > 0 then
  begin
    Dec(gAnimSpritePoolCount);
    Result := gAnimSpritePool[gAnimSpritePoolCount];
    gAnimSpritePool[gAnimSpritePoolCount] := nil;
    Result.FAlphaFactor := 1.0;
  end
  else
    Result := TOSWAnimatedSprite.Create(nil);
end;

procedure ReleasePooledAnimatedSprite(var Sprite: TOSWAnimatedSprite); inline;
begin
  if Sprite = nil then Exit;
  if (gAnimSpritePoolCount < cAnimSpritePoolCap) and
     (Sprite.FParent = nil) and (Sprite.GetCount = 0) and (Sprite.Owner = nil) then
  begin
    Sprite.FSpatialData := nil;
    Sprite.FOnEndTimeReached := nil;
    Sprite.FOnFrameChanged := nil;
    Sprite.FOnEndFrameReached := nil;
    Sprite.FOnStartFrameReached := nil;
    Sprite.FAlphaFactor := 1.0;
    gAnimSpritePool[gAnimSpritePoolCount] := Sprite;
    Inc(gAnimSpritePoolCount);
    Sprite := nil;
  end
  else
  begin
    Sprite.Free;
    Sprite := nil;
  end;
end;
{$ENDIF}

{ @routine $7F1A00 TOSWBAnimatedSpriteFX_Create }
constructor TOSWBAnimatedSpriteFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  {$IFDEF FPC}
  FClientListIndex := -1;
  FSprite := AcquirePooledAnimatedSprite;
  {$ELSE}
  FSprite := TOSWAnimatedSprite.Create(nil);
  {$ENDIF}
  FSprite.FSpatialData := Self;
  FOnEndTimeFree := False;
  FOnEndTimeHide := False;
  FOnEndTimeDisable := False;
  FOnEndTimeFreeOwner := False;
  FOnEndFrameFree := False;
  FOnEndFrameHide := False;
  FOnEndFrameDisable := False;
  FOnEndFrameFreeOwner := False;
  FOnEndTimeState := '';
  FOnFrameState := '';
  FOnEndFrameState := '';
  FOnStartFrameState := '';
  FUnscale := True;
  FUnrotate := False;
  FUnposition := False;
  FUseTLF := False;
  FUseAnim := False;
  FAnimIgnoreBlend := True;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FAnimFadeTime := 0.5;
  FShaderUniforms := nil;
end;
{ @end $7F1A00 }

{ @routine $7F1AE0 TOSWBAnimatedSpriteFX_Destroy }
destructor TOSWBAnimatedSpriteFX.Destroy;
begin
  SetManager(nil);
  {$IFDEF FPC}
  ReleasePooledAnimatedSprite(FSprite);
  {$ELSE}
  FSprite.Free;
  {$ENDIF}
  ClearDynamicUniforms;
  inherited Destroy;
end;
{ @end $7F1AE0 }

{ @routine $7F1B20 TOSWBAnimatedSpriteFX_AssignData }
procedure TOSWBAnimatedSpriteFX.AssignData(Source: TPersistent);
{$IFDEF FPC}
var
  I: Integer;
  TargetAnimList: Pointer;
  MatchSprite, OldSprite: TOSWAnimatedSprite;
  SavedEndTime, SavedFrame, SavedEndFrame, SavedStartFrame: TNotifyEvent;
  SavedMatLib: TOSWMaterialLibrary;
{$ENDIF}
begin
  if Source is TOSWBAnimatedSpriteFX then
    with TOSWBAnimatedSpriteFX(Source) do
    begin
      {$IFDEF FPC}
      TargetAnimList := Pointer(FSprite.FAnimations);
      if (gAnimSpritePoolCount > 0) and (Self.FSprite <> nil) and
         (Self.FSprite.FLastAssignedAnimList <> TargetAnimList) and
         (Self.FSprite.FParent = nil) and (Self.FSprite.GetCount = 0) and (Self.FSprite.Owner = nil) then
      begin
        for I := gAnimSpritePoolCount - 1 downto 0 do
        begin
          MatchSprite := gAnimSpritePool[I];
          if (MatchSprite <> nil) and (MatchSprite.FLastAssignedAnimList = TargetAnimList) then
          begin
            OldSprite := Self.FSprite;
            SavedEndTime := OldSprite.FOnEndTimeReached;
            SavedFrame := OldSprite.FOnFrameChanged;
            SavedEndFrame := OldSprite.FOnEndFrameReached;
            SavedStartFrame := OldSprite.FOnStartFrameReached;
            SavedMatLib := OldSprite.FMaterialLibrary;
            OldSprite.FSpatialData := nil;
            OldSprite.FOnEndTimeReached := nil;
            OldSprite.FOnFrameChanged := nil;
            OldSprite.FOnEndFrameReached := nil;
            OldSprite.FOnStartFrameReached := nil;
            gAnimSpritePool[I] := OldSprite;
            MatchSprite.FSpatialData := Self;
            MatchSprite.FOnEndTimeReached := SavedEndTime;
            MatchSprite.FOnFrameChanged := SavedFrame;
            MatchSprite.FOnEndFrameReached := SavedEndFrame;
            MatchSprite.FOnStartFrameReached := SavedStartFrame;
            if MatchSprite.FMaterialLibrary <> SavedMatLib then
              MatchSprite.SetMaterialLibrary(SavedMatLib);
            Self.FSprite := MatchSprite;
            Break;
          end;
        end;
      end;
      {$ENDIF}
      Self.FSprite.AssignData(FSprite);
      Self.FOnEndTimeFree := FOnEndTimeFree;
      Self.FOnEndTimeHide := FOnEndTimeHide;
      Self.FOnEndTimeDisable := FOnEndTimeDisable;
      Self.FOnEndTimeFreeOwner := FOnEndTimeFreeOwner;
      Self.FOnEndFrameFree := FOnEndFrameFree;
      Self.FOnEndFrameHide := FOnEndFrameHide;
      Self.FOnEndFrameDisable := FOnEndFrameDisable;
      Self.FOnEndFrameFreeOwner := FOnEndFrameFreeOwner;
      Self.FOnEndTimeState := FOnEndTimeState;
      Self.FOnFrameState := FOnFrameState;
      Self.FOnEndFrameState := FOnEndFrameState;
      Self.FOnStartFrameState := FOnStartFrameState;
      Self.FUnscale := FUnscale;
      Self.FUnrotate := FUnrotate;
      Self.FUnposition := FUnposition;
      Self.FUseTLF := FUseTLF;
      Self.FUseAnim := FUseAnim;
      Self.FAnimIgnoreBlend := FAnimIgnoreBlend;
      Self.FAnimNameOnly := FAnimNameOnly;
      Self.FAnimIndOnly := FAnimIndOnly;
      Self.FAnimStartFrame := FAnimStartFrame;
      Self.FAnimEndFrame := FAnimEndFrame;
      Self.FAnimFadeTime := FAnimFadeTime;
    end;
end;
{ @end $7F1B20 }

{ @routine $7F1BF0 TOSWBAnimatedSpriteFX_Assign }
procedure TOSWBAnimatedSpriteFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBAnimatedSpriteFX then
  begin
    SetManager(TOSWBAnimatedSpriteFX(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $7F1BF0 }

{ @routine $7F1C28 TOSWBAnimatedSpriteFX_IsNeedAnimatedSprite }
function TOSWBAnimatedSpriteFX.IsNeedAnimatedSprite: Boolean;
var
  GameObject: TXGameObject;
begin
  if OwnerBaseSceneObject is TXGameObject then
  begin
    GameObject := TXGameObject(OwnerBaseSceneObject);
    Result := (GameObject.GetEndFrame > GameObject.GetStartFrame) and
      ((not FAnimIgnoreBlend) or (GameObject.FActor.FTransitionFrame = -1)) and
      ((FAnimNameOnly = '') or SameText(GameObject.FActor.GetFrameAnimationName, FAnimNameOnly)) and
      ((FAnimIndOnly = -1) or (FAnimIndOnly = GameObject.FActor.CurrentAnimationIndex)) and
      ((FAnimStartFrame = -1) or (GameObject.FActor.FCurrentFrame >= FAnimStartFrame)) and
      ((FAnimEndFrame = -1) or (GameObject.FActor.FCurrentFrame <= FAnimEndFrame));
  end
  else
    Result := False;
end;
{ @end $7F1C28 }

{ @routine $7F1D24 TOSWBAnimatedSpriteFX_DoProgress }
procedure TOSWBAnimatedSpriteFX.DoProgress(const ProgressTime: TProgressTimes);
begin
  inherited DoProgress(ProgressTime);
  if FUseAnim then
  begin
    if IsNeedAnimatedSprite then
    begin
      if not FSprite.FVisible then
      begin
        FSprite.SetVisible(True);
        if OwnerBaseSceneObject <> nil then
        begin
          FSprite.FCurrTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
          FSprite.FBirthTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
        end;
        if FAnimFadeTime > 0 then
        begin
          FSprite.FAlphaStartFactor := 0;
          FSprite.FAlphaEndFactor := 1;
          FSprite.FAlphaTime := FAnimFadeTime;
          FSprite.FAlphaDelta := 0;
          FSprite.FAlphaReset := True;
          FSprite.FAlphaInvisible := False;
        end;
      end;
    end
    else if FSprite.FVisible then
    begin
      if FAnimFadeTime > 0 then
      begin
        if (FSprite.FAlphaTime = 0) or not FSprite.FAlphaInvisible or
          (FSprite.FAlphaEndFactor <> 0) then
        begin
          FSprite.FAlphaStartFactor := 1;
          FSprite.FAlphaEndFactor := 0;
          FSprite.FAlphaTime := FAnimFadeTime;
          FSprite.FAlphaDelta := 0;
          FSprite.FAlphaReset := True;
          FSprite.FAlphaInvisible := True;
        end;
      end
      else
        FSprite.SetVisible(False);
    end;
  end;
  FSprite.DoProgress(ProgressTime);
  if FPendingFree then
    Free;
end;
{ @end $7F1D24 }

{ @routine $7F1E8C TOSWBAnimatedSpriteFX_FriendlyName }
class function TOSWBAnimatedSpriteFX.FriendlyName: AnsiString;
begin
  Result := 'AnimatedSpriteFX';
end;
{ @end $7F1E8C }

{ @routine $7F1EBC TOSWBAnimatedSpriteFX_FriendlyDescription }
class function TOSWBAnimatedSpriteFX.FriendlyDescription: AnsiString;
begin
  Result := 'AnimatedSprite FX';
end;
{ @end $7F1EBC }

{ @routine $7F1EEC TOSWBAnimatedSpriteFX_UniqueItem }
class function TOSWBAnimatedSpriteFX.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $7F1EEC }

{ @routine $7F1EF0 TOSWBAnimatedSpriteFX_SetBoolProperty }
procedure TOSWBAnimatedSpriteFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'NoZWrite') then
    FSprite.FNoZWrite := Value
  else if SameText(Key, 'NoZTest') then
    FSprite.FNoZTest := Value
  else if SameText(Key, 'MirrorU') then
    FSprite.SetMirrorU(Value)
  else if SameText(Key, 'MirrorV') then
    FSprite.SetMirrorV(Value)
  else if SameText(Key, 'UseLifeColor') then
    FSprite.FUseLifeColor := Value
  else if SameText(Key, 'OnEndTimeFree') then
    FOnEndTimeFree := Value
  else if SameText(Key, 'OnEndTimeHide') then
    FOnEndTimeHide := Value
  else if SameText(Key, 'OnEndTimeDisable') then
    FOnEndTimeDisable := Value
  else if SameText(Key, 'OnEndTimeFreeOwner') then
    FOnEndTimeFreeOwner := Value
  else if SameText(Key, 'OnEndFrameFree') then
    FOnEndFrameFree := Value
  else if SameText(Key, 'OnEndFrameHide') then
    FOnEndFrameHide := Value
  else if SameText(Key, 'OnEndFrameDisable') then
    FOnEndFrameDisable := Value
  else if SameText(Key, 'OnEndFrameFreeOwner') then
    FOnEndFrameFreeOwner := Value
  else if SameText(Key, 'TimeLoop') then
    FSprite.FTimeLoop := Value
  else if SameText(Key, 'TimeLoopBackward') then
    FSprite.FTimeLoopBackward := Value
  else if SameText(Key, 'TimeBounceBackward') then
    FSprite.FTimeBounceBackward := Value
  else if SameText(Key, 'Visible') then
    FSprite.SetVisible(Value)
  else if SameText(Key, 'LerpScale') then
    FSprite.FLerpScale := Value
  else if SameText(Key, 'LerpRotation') then
    FSprite.FLerpRotation := Value
  else if SameText(Key, 'LerpPosition') then
    FSprite.FLerpPosition := Value
  else if SameText(Key, 'LerpAround') then
    FSprite.FLerpAround := Value
  else if SameText(Key, 'AlphaReset') then
    FSprite.FAlphaReset := Value
  else if SameText(Key, 'AlphaDisabled') then
    FSprite.FAlphaDisabled := Value
  else if SameText(Key, 'AlphaInvisible') then
    FSprite.FAlphaInvisible := Value
  else if SameText(Key, 'Enabled') then
    FSprite.FEnabled := Value
  else if SameText(Key, 'Unscale') then
    FUnscale := Value
  else if SameText(Key, 'Unrotate') then
    FUnrotate := Value
  else if SameText(Key, 'Unposition') then
    FUnposition := Value
  else if SameText(Key, 'UseTLF') then
    FUseTLF := Value
  else if SameText(Key, 'UseAnim') then
    FUseAnim := Value
  else if SameText(Key, 'AnimIgnoreBlend') then
    FAnimIgnoreBlend := Value
  else if SameText(Key, 'AxisAligned') then
    FSprite.FAxisAligned := Value
  else if SameText(Key, 'AxisAlignedToCamera') then
    FSprite.FAxisAlignedToCamera := Value;
end;
{ @end $7F1EF0 }

{ @routine $7F254C TOSWBAnimatedSpriteFX_SetIntProperty }
procedure TOSWBAnimatedSpriteFX.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Index: Integer;
  Name, Remaining: AnsiString;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
begin
  if SameText(Key, 'Interval') then
    begin
      if FSprite.GetAnimation <> nil then
        FSprite.GetAnimation.SetInterval(Value)
      else
        FSprite.SetInterval(Value);
    end
  else if SameText(Key, 'AnimationIndex') then
    FSprite.SetAnimationIndex(Value)
  else if SameText(Key, 'PixelRatio') then
    FSprite.SetPixelRatio(Value)
  else if SameText(Key, 'Rotation') then
    FSprite.SetRotation(Value)
  else if SameText(Key, 'AnimIndOnly') then
    FAnimIndOnly := Value
  else if SameText(Key, 'AnimStartFrame') then
    FAnimStartFrame := Value
  else if SameText(Key, 'AnimEndFrame') then
    FAnimEndFrame := Value
  else if SameText(Key, 'AxisAlignedX') then
    FSprite.FAxisAlignedX := Value
  else if SameText(Key, 'AxisAlignedY') then
    FSprite.FAxisAlignedY := Value
  else if SameText(Key, 'AxisAlignedToCamDir') then
    FSprite.FAxisAlignedToCamDir := Value
  else if SameText(Key, 'AxisAlignedToCamEul') then
    FSprite.FAxisAlignedToCamEul := Value
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if (Index >= 0) and (FSprite.FAnimations.FCount > Index) then
    begin
      Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(Index));
      if SameText(Name, 'AnimationsCurrentFrame') then
        Animation.SetCurrentFrame(Value)
      else if SameText(Name, 'AnimationsStartFrame') then
        Animation.FStartFrame := Value
      else if SameText(Name, 'AnimationsEndFrame') then
        Animation.FEndFrame := Value
      else if SameText(Name, 'AnimationsFrameWidth') then
        Animation.SetFrameWidth(Value)
      else if SameText(Name, 'AnimationsFrameHeight') then
        Animation.SetFrameHeight(Value)
      else if SameText(Name, 'AnimationsInterval') then
        Animation.SetInterval(Value)
      else if SameText(Name, 'AnimationsMarginsLeft') then
        Animation.FMargins.SetLeft(Value)
      else if SameText(Name, 'AnimationsMarginsTop') then
        Animation.FMargins.SetTop(Value)
      else if SameText(Name, 'AnimationsMarginsRight') then
        Animation.FMargins.SetRight(Value)
      else if SameText(Name, 'AnimationsMarginsBottom') then
        Animation.FMargins.SetBottom(Value)
      else if SameText(Name, 'AnimationsImageWidth') then
        Animation.FImageWidth := Value
      else if SameText(Name, 'AnimationsImageHeight') then
        Animation.FImageHeight := Value
      else
      begin
        Index := DoParseKeyIndices(Remaining, Name, Remaining);
        if (Index >= 0) and (Animation.FFrames.FCount > Index) then
        begin
          Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(Index));
          if SameText(Name, 'AnimationsFramesOffsetX') then
            Frame.SetOffsetX(Value)
          else if SameText(Name, 'AnimationsFramesOffsetY') then
            Frame.SetOffsetY(Value)
          else if SameText(Name, 'AnimationsFramesWidth') then
            Frame.SetWidth(Value)
          else if SameText(Name, 'AnimationsFramesHeight') then
            Frame.SetHeight(Value);
        end;
      end;
    end;
  end;
end;
{ @end $7F254C }

{ @routine $7F2C48 TOSWBAnimatedSpriteFX_SetFloatProperty }
procedure TOSWBAnimatedSpriteFX.SetFloatProperty(const Key: AnsiString; Value: Single);
var
  Index: Integer;
  Name, Remaining: AnsiString;
begin
  if SameText(Key, 'Rotation') then
    FSprite.SetRotation(Value)
  else if SameText(Key, 'FrameRate') then
    begin
      if FSprite.GetAnimation <> nil then
        FSprite.GetAnimation.SetFrameRate(Value)
      else
        FSprite.SetFrameRate(Value);
    end
  else if SameText(Key, 'StartTime') then
    FSprite.FStartTime := Value
  else if SameText(Key, 'LifeTime') then
    FSprite.FLifeTime := Value
  else if SameText(Key, 'EndTime') then
    FSprite.FEndTime := Value
  else if SameText(Key, 'BirthTime') then
    FSprite.FBirthTime := Value
  else if SameText(Key, 'CurrTime') then
    FSprite.FCurrTime := Value
  else if SameText(Key, 'StartPower') then
    FSprite.FStartPower := Value
  else if SameText(Key, 'EndPower') then
    FSprite.FEndPower := Value
  else if SameText(Key, 'Turn') then
    FSprite.FTurn := Value
  else if SameText(Key, 'StartScale') then
    FSprite.FStartScale := Value
  else if SameText(Key, 'StartRotation') then
    FSprite.FStartRotation := Value
  else if SameText(Key, 'EndScale') then
    FSprite.FEndScale := Value
  else if SameText(Key, 'EndRotation') then
    FSprite.FEndRotation := Value
  else if SameText(Key, 'SleepTime') then
    FSprite.FSleepTime := Value
  else if SameText(Key, 'TurnTime') then
    FSprite.FTurnTime := Value
  else if SameText(Key, 'TurnDelta') then
    FSprite.FTurnDelta := Value
  else if SameText(Key, 'AlphaStartFactor') then
    FSprite.FAlphaStartFactor := Value
  else if SameText(Key, 'AlphaEndFactor') then
    FSprite.FAlphaEndFactor := Value
  else if SameText(Key, 'AlphaTime') then
    FSprite.FAlphaTime := Value
  else if SameText(Key, 'AlphaDelta') then
    FSprite.FAlphaDelta := Value
  else if SameText(Key, 'AlphaPower') then
    FSprite.FAlphaPower := Value
  else if SameText(Key, 'AnimFadeTime') then
    FAnimFadeTime := Value
  else if SameText(Key, 'PolygonOffsetFactor') then
    FSprite.FPolygonOffsetFactor := Value
  else if SameText(Key, 'PolygonOffsetUnits') then
    FSprite.FPolygonOffsetUnits := Value
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if SameText(Name, 'AnimationsFrameRate') and (Index >= 0) and (Index < FSprite.FAnimations.FCount) then
      TSpriteAnimation(FSprite.FAnimations.GetItems(Index)).SetFrameRate(Value);
  end;
end;
{ @end $7F2C48 }

{ @routine $7F3254 TOSWBAnimatedSpriteFX_SetStringProperty }
procedure TOSWBAnimatedSpriteFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var
  Index: Integer;
  Name, Remaining: AnsiString;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
begin
  if SameText(Key, 'AnimationMode') then
    FSprite.SetAnimationMode(TSpriteAnimationMode(GetEnumByName(cTSpriteAnimationMode, Value, Ord(FSprite.FAnimationMode))))
  else if SameText(Key, 'OnFrameState') then
    FOnFrameState := Value
  else if SameText(Key, 'OnEndFrameState') then
    FOnEndFrameState := Value
  else if SameText(Key, 'OnStartFrameState') then
    FOnStartFrameState := Value
  else if SameText(Key, 'OnEndTimeState') then
    FOnEndTimeState := Value
  else if SameText(Key, 'AnimationsAdd') then
    FSprite.FAnimations.Add
  else if SameText(Key, 'AnimationsClear') then
    FSprite.FAnimations.Clear
  else if SameText(Key, 'AnimNameOnly') then
    FAnimNameOnly := Value
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if (Index >= 0) and (Index < FSprite.FAnimations.FCount) then
    begin
      Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(Index));
      if SameText(Name, 'LibMaterialName') then
        Animation.SetLibMaterialName(Value)
      else if SameText(Name, 'AnimationsDimensions') then
        Animation.SetDimensions(TSpriteFrameDimensions(GetEnumByName(cTSpriteFrameDimensions, Value, Ord(Animation.FDimensions))))
      else if SameText(Name, 'AnimationsDelete') then
        Animation.Free
      else if SameText(Name, 'AnimationsFramesAdd') then
        Animation.FFrames.Add
      else if SameText(Name, 'AnimationsFramesClear') then
        Animation.FFrames.Clear
      else
      begin
        Index := DoParseKeyIndices(Remaining, Name, Remaining);
        if (Index >= 0) and (Index < Animation.FFrames.FCount) then
        begin
          Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(Index));
          if SameText(Name, 'AnimationsFramesDelete') then
            Frame.Free;
        end;
      end;
    end;
  end;
end;
{ @end $7F3254 }

{ @routine $7F3664 TOSWBAnimatedSpriteFX_SetVectorProperty }
procedure TOSWBAnimatedSpriteFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'StartColor') then
    FSprite.FStartColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'LifeColor') then
    FSprite.FLifeColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'EndColor') then
    FSprite.FEndColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'AxisAlignedToCamAng') then
  begin
    FSprite.GetOrCreateAxisAlignedToCamAng;
    FSprite.FAxisAlignedToCamAngles.Add(X, Y, Z, W);
  end
  else
    SetDynamicUniform(Key, X, Y, Z, W);
end;
{ @end $7F3664 }

{ @routine $7F379C TOSWBAnimatedSpriteFX_SetAffineVectorProperty }
procedure TOSWBAnimatedSpriteFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
    FSprite.FPosition.SetPoint(X, Y, Z)
  else if SameText(Key, 'Scale') then
    FSprite.FScale.SetVector(X, Y, Z)
  else if SameText(Key, 'Direction') then
    FSprite.FDirection.SetVector(X, Y, Z)
  else if SameText(Key, 'Up') then
    FSprite.FUp.SetVector(X, Y, Z)
  else if SameText(Key, 'StartPosition') then
    FSprite.FStartPosition := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'EndPosition') then
    FSprite.FEndPosition := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'AxisAlignedToCamRot') then
    FSprite.FAxisAlignedToCamRot := AffineVectorMake(X, Y, Z);
end;
{ @end $7F379C }

{ @routine $7F39A4 TOSWBAnimatedSpriteFX_GetBoolProperty }
function TOSWBAnimatedSpriteFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'NoZWrite') then
    Result := FSprite.FNoZWrite
  else if SameText(Key, 'NoZTest') then
    Result := FSprite.FNoZTest
  else if SameText(Key, 'MirrorU') then
    Result := FSprite.FMirrorU
  else if SameText(Key, 'MirrorV') then
    Result := FSprite.FMirrorV
  else if SameText(Key, 'UseLifeColor') then
    Result := FSprite.FUseLifeColor
  else if SameText(Key, 'OnEndTimeFree') then
    Result := FOnEndTimeFree
  else if SameText(Key, 'OnEndTimeHide') then
    Result := FOnEndTimeHide
  else if SameText(Key, 'OnEndTimeDisable') then
    Result := FOnEndTimeDisable
  else if SameText(Key, 'OnEndTimeFreeOwner') then
    Result := FOnEndTimeFreeOwner
  else if SameText(Key, 'OnEndFrameFree') then
    Result := FOnEndFrameFree
  else if SameText(Key, 'OnEndFrameHide') then
    Result := FOnEndFrameHide
  else if SameText(Key, 'OnEndFrameDisable') then
    Result := FOnEndFrameDisable
  else if SameText(Key, 'OnEndFrameFreeOwner') then
    Result := FOnEndFrameFreeOwner
  else if SameText(Key, 'TimeLoop') then
    Result := FSprite.FTimeLoop
  else if SameText(Key, 'TimeLoopBackward') then
    Result := FSprite.FTimeLoopBackward
  else if SameText(Key, 'TimeBounceBackward') then
    Result := FSprite.FTimeBounceBackward
  else if SameText(Key, 'Visible') then
    Result := FSprite.FVisible
  else if SameText(Key, 'LerpScale') then
    Result := FSprite.FLerpScale
  else if SameText(Key, 'LerpRotation') then
    Result := FSprite.FLerpRotation
  else if SameText(Key, 'LerpPosition') then
    Result := FSprite.FLerpPosition
  else if SameText(Key, 'LerpAround') then
    Result := FSprite.FLerpAround
  else if SameText(Key, 'AlphaReset') then
    Result := FSprite.FAlphaReset
  else if SameText(Key, 'AlphaDisabled') then
    Result := FSprite.FAlphaDisabled
  else if SameText(Key, 'AlphaInvisible') then
    Result := FSprite.FAlphaInvisible
  else if SameText(Key, 'Enabled') then
    Result := FSprite.FEnabled
  else if SameText(Key, 'Unscale') then
    Result := FUnscale
  else if SameText(Key, 'Unrotate') then
    Result := FUnrotate
  else if SameText(Key, 'Unposition') then
    Result := FUnposition
  else if SameText(Key, 'UseTLF') then
    Result := FUseTLF
  else if SameText(Key, 'UseAnim') then
    Result := FUseAnim
  else if SameText(Key, 'AnimIgnoreBlend') then
    Result := FAnimIgnoreBlend
  else if SameText(Key, 'AxisAligned') then
    Result := FSprite.FAxisAligned
  else if SameText(Key, 'AxisAlignedToCamera') then
    Result := FSprite.FAxisAlignedToCamera
  else
    Result := False;
end;
{ @end $7F39A4 }

{ @routine $7F3FF8 TOSWBAnimatedSpriteFX_GetIntProperty }
function TOSWBAnimatedSpriteFX.GetIntProperty(const Key: AnsiString): Integer;
var
  Index: Integer;
  Name, Remaining: AnsiString;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
begin
  Result := 0;
  if SameText(Key, 'Interval') then
    begin
      if FSprite.GetAnimation <> nil then
        Result := FSprite.GetAnimation.FInterval
      else
        Result := FSprite.FInterval;
    end
  else if SameText(Key, 'AnimationIndex') then
    Result := FSprite.FAnimationIndex
  else if SameText(Key, 'PixelRatio') then
    Result := FSprite.FPixelRatio
  else if SameText(Key, 'Rotation') then
    Result := OSWGeometry.Round(FSprite.FRotation)
  else if SameText(Key, 'AnimationsCount') then
    Result := FSprite.FAnimations.FCount
  else if SameText(Key, 'AnimIndOnly') then
    Result := FAnimIndOnly
  else if SameText(Key, 'AnimStartFrame') then
    Result := FAnimStartFrame
  else if SameText(Key, 'AnimEndFrame') then
    Result := FAnimEndFrame
  else if SameText(Key, 'AxisAlignedX') then
    Result := FSprite.FAxisAlignedX
  else if SameText(Key, 'AxisAlignedY') then
    Result := FSprite.FAxisAlignedY
  else if SameText(Key, 'AxisAlignedToCamDir') then
    Result := FSprite.FAxisAlignedToCamDir
  else if SameText(Key, 'AxisAlignedToCamEul') then
    Result := FSprite.FAxisAlignedToCamEul
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if (Index >= 0) and (FSprite.FAnimations.FCount > Index) then
    begin
      Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(Index));
      if SameText(Name, 'AnimationsCurrentFrame') then
        Result := Animation.FCurrentFrame
      else if SameText(Name, 'AnimationsStartFrame') then
        Result := Animation.FStartFrame
      else if SameText(Name, 'AnimationsEndFrame') then
        Result := Animation.FEndFrame
      else if SameText(Name, 'AnimationsFrameWidth') then
        Result := Animation.FFrameWidth
      else if SameText(Name, 'AnimationsFrameHeight') then
        Result := Animation.FFrameHeight
      else if SameText(Name, 'AnimationsInterval') then
        Result := Animation.FInterval
      else if SameText(Name, 'AnimationsMarginsLeft') then
        Result := Animation.FMargins.FLeft
      else if SameText(Name, 'AnimationsMarginsTop') then
        Result := Animation.FMargins.FTop
      else if SameText(Name, 'AnimationsMarginsRight') then
        Result := Animation.FMargins.FRight
      else if SameText(Name, 'AnimationsMarginsBottom') then
        Result := Animation.FMargins.FBottom
      else if SameText(Name, 'AnimationsImageWidth') then
        Result := Animation.FImageWidth
      else if SameText(Name, 'AnimationsImageHeight') then
        Result := Animation.FImageHeight
      else if SameText(Name, 'AnimationsFramesCount') then
        Result := Animation.FFrames.FCount
      else
      begin
        Index := DoParseKeyIndices(Remaining, Name, Remaining);
        if (Index >= 0) and (Animation.FFrames.FCount > Index) then
        begin
          Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(Index));
          if SameText(Name, 'AnimationsFramesOffsetX') then
            Result := Frame.FOffsetX
          else if SameText(Name, 'AnimationsFramesOffsetY') then
            Result := Frame.FOffsetY
          else if SameText(Name, 'AnimationsFramesWidth') then
            Result := Frame.FWidth
          else if SameText(Name, 'AnimationsFramesHeight') then
            Result := Frame.FHeight;
        end;
      end;
    end;
  end;
end;
{ @end $7F3FF8 }

{ @routine $7F4714 TOSWBAnimatedSpriteFX_GetFloatProperty }
function TOSWBAnimatedSpriteFX.GetFloatProperty(const Key: AnsiString): Single;
var
  Index: Integer;
  Name, Remaining: AnsiString;
begin
  Result := 0;
  if SameText(Key, 'Rotation') then
    Result := FSprite.FRotation
  else if SameText(Key, 'FrameRate') then
    begin
      if FSprite.GetAnimation <> nil then
        Result := FSprite.GetAnimation.GetFrameRate
      else
        Result := FSprite.GetFrameRate;
    end
  else if SameText(Key, 'StartTime') then
    Result := FSprite.FStartTime
  else if SameText(Key, 'LifeTime') then
    Result := FSprite.FLifeTime
  else if SameText(Key, 'EndTime') then
    Result := FSprite.FEndTime
  else if SameText(Key, 'BirthTime') then
    Result := FSprite.FBirthTime
  else if SameText(Key, 'CurrTime') then
    Result := FSprite.FCurrTime
  else if SameText(Key, 'StartPower') then
    Result := FSprite.FStartPower
  else if SameText(Key, 'EndPower') then
    Result := FSprite.FEndPower
  else if SameText(Key, 'Turn') then
    Result := FSprite.FTurn
  else if SameText(Key, 'StartScale') then
    Result := FSprite.FStartScale
  else if SameText(Key, 'StartRotation') then
    Result := FSprite.FStartRotation
  else if SameText(Key, 'EndScale') then
    Result := FSprite.FEndScale
  else if SameText(Key, 'EndRotation') then
    Result := FSprite.FEndRotation
  else if SameText(Key, 'SleepTime') then
    Result := FSprite.FSleepTime
  else if SameText(Key, 'TurnTime') then
    Result := FSprite.FTurnTime
  else if SameText(Key, 'TurnDelta') then
    Result := FSprite.FTurnDelta
  else if SameText(Key, 'AlphaStartFactor') then
    Result := FSprite.FAlphaStartFactor
  else if SameText(Key, 'AlphaEndFactor') then
    Result := FSprite.FAlphaEndFactor
  else if SameText(Key, 'AlphaTime') then
    Result := FSprite.FAlphaTime
  else if SameText(Key, 'AlphaDelta') then
    Result := FSprite.FAlphaDelta
  else if SameText(Key, 'AlphaPower') then
    Result := FSprite.FAlphaPower
  else if SameText(Key, 'AnimFadeTime') then
    Result := FAnimFadeTime
  else if SameText(Key, 'PolygonOffsetFactor') then
    Result := FSprite.FPolygonOffsetFactor
  else if SameText(Key, 'PolygonOffsetUnits') then
    Result := FSprite.FPolygonOffsetUnits
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if SameText(Name, 'AnimationsFrameRate') and (Index >= 0) and (Index < FSprite.FAnimations.FCount) then
      Result := TSpriteAnimation(FSprite.FAnimations.GetItems(Index)).GetFrameRate;
  end;
end;
{ @end $7F4714 }

{ @routine $7F4D2C TOSWBAnimatedSpriteFX_GetStringProperty }
function TOSWBAnimatedSpriteFX.GetStringProperty(const Key: AnsiString): AnsiString;
var
  Index: Integer;
  Name, Remaining: AnsiString;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
begin
  Result := '';
  if SameText(Key, 'AnimationMode') then
    Result := cTSpriteAnimationMode[FSprite.FAnimationMode]
  else if SameText(Key, 'OnFrameState') then
    Result := FOnFrameState
  else if SameText(Key, 'OnEndFrameState') then
    Result := FOnEndFrameState
  else if SameText(Key, 'OnStartFrameState') then
    Result := FOnStartFrameState
  else if SameText(Key, 'OnEndTimeState') then
    Result := FOnEndTimeState
  else if SameText(Key, 'AnimationsAdd') then
    FSprite.FAnimations.Add
  else if SameText(Key, 'AnimationsClear') then
    FSprite.FAnimations.Clear
  else if SameText(Key, 'AnimNameOnly') then
    Result := FAnimNameOnly
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Remaining);
    if (Index >= 0) and (Index < FSprite.FAnimations.FCount) then
    begin
      Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(Index));
      if SameText(Name, 'LibMaterialName') then
        Result := Animation.FLibMaterialName
      else if SameText(Name, 'AnimationsDimensions') then
        Result := cTSpriteFrameDimensions[Animation.FDimensions]
      else if SameText(Name, 'AnimationsDelete') then
        Animation.Free
      else if SameText(Name, 'AnimationsFramesAdd') then
        Animation.FFrames.Add
      else if SameText(Name, 'AnimationsFramesClear') then
        Animation.FFrames.Clear
      else
      begin
        Index := DoParseKeyIndices(Remaining, Name, Remaining);
        if (Index >= 0) and (Index < Animation.FFrames.FCount) then
        begin
          Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(Index));
          if SameText(Name, 'AnimationsFramesDelete') then
            Frame.Free;
        end;
      end;
    end;
  end;
end;
{ @end $7F4D2C }

{ @routine $7F5130 TOSWBAnimatedSpriteFX_GetVectorProperty }
procedure TOSWBAnimatedSpriteFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'StartColor') then
  begin
    X := FSprite.FStartColor.Channels[0];
    Y := FSprite.FStartColor.Channels[1];
    Z := FSprite.FStartColor.Channels[2];
    W := FSprite.FStartColor.Channels[3];
  end
  else if SameText(Key, 'LifeColor') then
  begin
    X := FSprite.FLifeColor.Channels[0];
    Y := FSprite.FLifeColor.Channels[1];
    Z := FSprite.FLifeColor.Channels[2];
    W := FSprite.FLifeColor.Channels[3];
  end
  else if SameText(Key, 'EndColor') then
  begin
    X := FSprite.FEndColor.Channels[0];
    Y := FSprite.FEndColor.Channels[1];
    Z := FSprite.FEndColor.Channels[2];
    W := FSprite.FEndColor.Channels[3];
  end
  else
    GetDynamicUniform(Key, X, Y, Z, W);
end;
{ @end $7F5130 }

{ @routine $7F524C TOSWBAnimatedSpriteFX_GetAffineVectorProperty }
procedure TOSWBAnimatedSpriteFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
  begin
    X := FSprite.FPosition.FCoords[0];
    Y := FSprite.FPosition.FCoords[1];
    Z := FSprite.FPosition.FCoords[2];
  end
  else if SameText(Key, 'Scale') then
  begin
    X := FSprite.FScale.FCoords[0];
    Y := FSprite.FScale.FCoords[1];
    Z := FSprite.FScale.FCoords[2];
  end
  else if SameText(Key, 'Direction') then
  begin
    X := FSprite.FDirection.FCoords[0];
    Y := FSprite.FDirection.FCoords[1];
    Z := FSprite.FDirection.FCoords[2];
  end
  else if SameText(Key, 'Up') then
  begin
    X := FSprite.FUp.FCoords[0];
    Y := FSprite.FUp.FCoords[1];
    Z := FSprite.FUp.FCoords[2];
  end
  else if SameText(Key, 'StartPosition') then
  begin
    X := FSprite.FStartPosition[0];
    Y := FSprite.FStartPosition[1];
    Z := FSprite.FStartPosition[2];
  end
  else if SameText(Key, 'EndPosition') then
  begin
    X := FSprite.FEndPosition[0];
    Y := FSprite.FEndPosition[1];
    Z := FSprite.FEndPosition[2];
  end
  else if SameText(Key, 'AxisAlignedToCamRot') then
  begin
    X := FSprite.FAxisAlignedToCamRot[0];
    Y := FSprite.FAxisAlignedToCamRot[1];
    Z := FSprite.FAxisAlignedToCamRot[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $7F524C }

{ @routine $7F5474 TOSWBAnimatedSpriteFX_LoadFromStruct }
function TOSWBAnimatedSpriteFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  ManagerName: AnsiString;
  Item: TXPFXItem;
  AnimationsNode, AnimationNode: TOSWParserStruct;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
  MarginsNode, AnglesNode, FramesNode, FrameNode, UniformsNode, AngleNode: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxAnimatedSprite) then
        SetManager(TOSWAnimatedSpriteFXManager(Item.FManager));
    end;
    FSprite.FAnimations.Clear;
    AnimationsNode := Node.GetChild('Animations');
    if Assigned(AnimationsNode) then
      for I := 0 to AnimationsNode.GetCount - 1 do
      begin
        AnimationNode := AnimationsNode.GetChildByIndex(I);
        Animation := FSprite.FAnimations.Add;
        Animation.SetCurrentFrame(AnimationNode.ReadAsInteger('CurrentFrame', Animation.FCurrentFrame));
        Animation.FStartFrame := AnimationNode.ReadAsInteger('StartFrame', Animation.FStartFrame);
        Animation.FEndFrame := AnimationNode.ReadAsInteger('EndFrame', Animation.FEndFrame);
        Animation.SetFrameWidth(AnimationNode.ReadAsInteger('FrameWidth', Animation.FFrameWidth));
        Animation.SetFrameHeight(AnimationNode.ReadAsInteger('FrameHeight', Animation.FFrameHeight));
        Animation.SetLibMaterialName(AnimationNode.ReadAsString('LibMaterialName', Animation.FLibMaterialName));
        Animation.FFrames.Clear;
        FramesNode := AnimationNode.GetChild('Frames');
        if Assigned(FramesNode) then
          for J := 0 to FramesNode.GetCount - 1 do
          begin
            FrameNode := FramesNode.GetChildByIndex(J);
            Frame := Animation.FFrames.Add;
            Frame.SetOffsetX(FrameNode.ReadAsInteger('OffsetX', Frame.FOffsetX));
            Frame.SetOffsetY(FrameNode.ReadAsInteger('OffsetY', Frame.FOffsetY));
            Frame.SetWidth(FrameNode.ReadAsInteger('Width', Frame.FWidth));
            Frame.SetHeight(FrameNode.ReadAsInteger('Height', Frame.FHeight));
          end;
        Animation.SetDimensions(TSpriteFrameDimensions(GetEnumByName(cTSpriteFrameDimensions, AnimationNode.ReadAsString('Dimensions',
          cTSpriteFrameDimensions[Animation.FDimensions]), Ord(Animation.FDimensions))));
        Animation.SetInterval(AnimationNode.ReadAsInteger('Interval', Animation.FInterval));
        Animation.SetFrameRate(AnimationNode.ReadAsSingle('FrameRate', Animation.GetFrameRate));
        MarginsNode := AnimationNode.GetChild('Margins');
        if Assigned(MarginsNode) then
        begin
          Animation.FMargins.SetLeft(MarginsNode.ReadAsInteger('Left', Animation.FMargins.FLeft));
          Animation.FMargins.SetTop(MarginsNode.ReadAsInteger('Top', Animation.FMargins.FTop));
          Animation.FMargins.SetRight(MarginsNode.ReadAsInteger('Right', Animation.FMargins.FRight));
          Animation.FMargins.SetBottom(MarginsNode.ReadAsInteger('Bottom', Animation.FMargins.FBottom));
        end;
        Animation.FImageWidth := AnimationNode.ReadAsInteger('ImageWidth', Animation.FImageWidth);
        Animation.FImageHeight := AnimationNode.ReadAsInteger('ImageHeight', Animation.FImageHeight);
        UniformsNode := AnimationNode.GetChild('Uniforms');
        if Assigned(UniformsNode) then
        begin
          Animation.CreateUniforms;
          Animation.FUniforms.LoadFromStruct(UniformsNode);
        end
        else
          Animation.DestroyUniforms;
      end;
    FSprite.SetInterval(Node.ReadAsInteger('Interval', FSprite.FInterval));
    FSprite.SetAnimationIndex(Node.ReadAsInteger('AnimationIndex', FSprite.FAnimationIndex));
    FSprite.SetAnimationMode(TSpriteAnimationMode(GetEnumByName(cTSpriteAnimationMode, Node.ReadAsString('AnimationMode', cTSpriteAnimationMode[FSprite.FAnimationMode]), Ord(FSprite.FAnimationMode))));
    FSprite.SetPixelRatio(Node.ReadAsInteger('PixelRatio', FSprite.FPixelRatio));
    FSprite.SetRotation(Node.ReadAsSingle('Rotation', FSprite.FRotation));
    FSprite.SetMirrorU(Node.ReadAsBoolean('MirrorU', FSprite.FMirrorU));
    FSprite.SetMirrorV(Node.ReadAsBoolean('MirrorV', FSprite.FMirrorV));
    FSprite.SetFrameRate(Node.ReadAsSingle('FrameRate', FSprite.GetFrameRate));
    FSprite.FPosition.SetAsAffineVector(Node.ReadAsAffineVector('Position', FSprite.FPosition.GetAsAffineVector, 3));
    FSprite.FScale.SetAsAffineVector(Node.ReadAsAffineVector('Scale', FSprite.FScale.GetAsAffineVector, 3));
    FSprite.FDirection.SetAsAffineVector(Node.ReadAsAffineVector('Direction', FSprite.FDirection.GetAsAffineVector, 3));
    FSprite.FUp.SetAsAffineVector(Node.ReadAsAffineVector('Up', FSprite.FUp.GetAsAffineVector, 3));
    FSprite.SetVisible(Node.ReadAsBoolean('Visible', FSprite.FVisible));
    FOnFrameState := Node.ReadAsString('OnFrameState', FOnFrameState);
    FOnEndFrameState := Node.ReadAsString('OnEndFrameState', FOnEndFrameState);
    FOnStartFrameState := Node.ReadAsString('OnStartFrameState', FOnStartFrameState);
    FUnscale := Node.ReadAsBoolean('Unscale', FUnscale);
    FUnrotate := Node.ReadAsBoolean('Unrotate', FUnrotate);
    FUnposition := Node.ReadAsBoolean('Unposition', FUnposition);
    FUseTLF := Node.ReadAsBoolean('UseTLF', FUseTLF);
    FUseAnim := Node.ReadAsBoolean('UseAnim', FUseAnim);
    FAnimIgnoreBlend := Node.ReadAsBoolean('AnimIgnoreBlend', FAnimIgnoreBlend);
    FAnimNameOnly := Node.ReadAsString('AnimNameOnly', FAnimNameOnly);
    FAnimIndOnly := Node.ReadAsInteger('AnimIndOnly', FAnimIndOnly);
    FAnimStartFrame := Node.ReadAsInteger('AnimStartFrame', FAnimStartFrame);
    FAnimEndFrame := Node.ReadAsInteger('AnimEndFrame', FAnimEndFrame);
    FAnimFadeTime := Node.ReadAsSingle('AnimFadeTime', FAnimFadeTime);
    FSprite.FNoZWrite := Node.ReadAsBoolean('NoZWrite', FSprite.FNoZWrite);
    FSprite.FNoZTest := Node.ReadAsBoolean('NoZTest', FSprite.FNoZTest);
    FSprite.FUseLifeColor := Node.ReadAsBoolean('UseLifeColor', FSprite.FUseLifeColor);
    FSprite.FStartColor.Channels := Node.ReadAsVector('StartColor', FSprite.FStartColor.Channels, 4);
    FSprite.FStartTime := Node.ReadAsSingle('StartTime', FSprite.FStartTime);
    FSprite.FLifeColor.Channels := Node.ReadAsVector('LifeColor', FSprite.FLifeColor.Channels, 4);
    FSprite.FLifeTime := Node.ReadAsSingle('LifeTime', FSprite.FLifeTime);
    FSprite.FEndColor.Channels := Node.ReadAsVector('EndColor', FSprite.FEndColor.Channels, 4);
    FSprite.FEndTime := Node.ReadAsSingle('EndTime', FSprite.FEndTime);
    FSprite.FBirthTime := Node.ReadAsSingle('BirthTime', FSprite.FBirthTime);
    FSprite.FCurrTime := Node.ReadAsSingle('CurrTime', FSprite.FCurrTime);
    FOnEndTimeState := Node.ReadAsString('OnEndTimeState', FOnEndTimeState);
    FSprite.FTimeLoop := Node.ReadAsBoolean('TimeLoop', FSprite.FTimeLoop);
    FSprite.FTimeLoopBackward := Node.ReadAsBoolean('TimeLoopBackward', FSprite.FTimeLoopBackward);
    FSprite.FTimeBounceBackward := Node.ReadAsBoolean('TimeBounceBackward', FSprite.FTimeBounceBackward);
    FOnEndTimeFree := Node.ReadAsBoolean('OnEndTimeFree', FOnEndTimeFree);
    FOnEndTimeHide := Node.ReadAsBoolean('OnEndTimeHide', FOnEndTimeHide);
    FOnEndTimeDisable := Node.ReadAsBoolean('OnEndTimeDisable', FOnEndTimeDisable);
    FOnEndTimeFreeOwner := Node.ReadAsBoolean('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
    FOnEndFrameFree := Node.ReadAsBoolean('OnEndFrameFree', FOnEndFrameFree);
    FOnEndFrameHide := Node.ReadAsBoolean('OnEndFrameHide', FOnEndFrameHide);
    FOnEndFrameDisable := Node.ReadAsBoolean('OnEndFrameDisable', FOnEndFrameDisable);
    FOnEndFrameFreeOwner := Node.ReadAsBoolean('OnEndFrameFreeOwner', FOnEndFrameFreeOwner);
    FSprite.FStartPower := Node.ReadAsSingle('StartPower', FSprite.FStartPower);
    FSprite.FEndPower := Node.ReadAsSingle('EndPower', FSprite.FEndPower);
    FSprite.FTurn := Node.ReadAsSingle('Turn', FSprite.FTurn);
    FSprite.FLerpScale := Node.ReadAsBoolean('LerpScale', FSprite.FLerpScale);
    FSprite.FLerpRotation := Node.ReadAsBoolean('LerpRotation', FSprite.FLerpRotation);
    FSprite.FStartScale := Node.ReadAsSingle('StartScale', FSprite.FStartScale);
    FSprite.FStartRotation := Node.ReadAsSingle('StartRotation', FSprite.FStartRotation);
    FSprite.FEndScale := Node.ReadAsSingle('EndScale', FSprite.FEndScale);
    FSprite.FEndRotation := Node.ReadAsSingle('EndRotation', FSprite.FEndRotation);
    FSprite.FSleepTime := Node.ReadAsSingle('SleepTime', FSprite.FSleepTime);
    FSprite.FStartPosition := Node.ReadAsAffineVector('StartPosition', FSprite.FStartPosition, 3);
    FSprite.FEndPosition := Node.ReadAsAffineVector('EndPosition', FSprite.FEndPosition, 3);
    FSprite.FLerpPosition := Node.ReadAsBoolean('LerpPosition', FSprite.FLerpPosition);
    FSprite.FLerpAround := Node.ReadAsBoolean('LerpAround', FSprite.FLerpAround);
    FSprite.FTurnTime := Node.ReadAsSingle('TurnTime', FSprite.FTurnTime);
    FSprite.FTurnDelta := Node.ReadAsSingle('TurnDelta', FSprite.FTurnDelta);
    FSprite.FAlphaStartFactor := Node.ReadAsSingle('AlphaStartFactor', FSprite.FAlphaStartFactor);
    FSprite.FAlphaEndFactor := Node.ReadAsSingle('AlphaEndFactor', FSprite.FAlphaEndFactor);
    FSprite.FAlphaTime := Node.ReadAsSingle('AlphaTime', FSprite.FAlphaTime);
    FSprite.FAlphaDelta := Node.ReadAsSingle('AlphaDelta', FSprite.FAlphaDelta);
    FSprite.FAlphaPower := Node.ReadAsSingle('AlphaPower', FSprite.FAlphaPower);
    FSprite.FAlphaReset := Node.ReadAsBoolean('AlphaReset', FSprite.FAlphaReset);
    FSprite.FAlphaDisabled := Node.ReadAsBoolean('AlphaDisabled', FSprite.FAlphaDisabled);
    FSprite.FAlphaInvisible := Node.ReadAsBoolean('AlphaInvisible', FSprite.FAlphaInvisible);
    FSprite.FEnabled := Node.ReadAsBoolean('Enabled', FSprite.FEnabled);
    FSprite.FAxisAligned := Node.ReadAsBoolean('AxisAligned', FSprite.FAxisAligned);
    FSprite.FAxisAlignedX := Node.ReadAsInteger('AxisAlignedX', FSprite.FAxisAlignedX);
    FSprite.FAxisAlignedY := Node.ReadAsInteger('AxisAlignedY', FSprite.FAxisAlignedY);
    FSprite.FAxisAlignedToCamera := Node.ReadAsBoolean('AxisAlignedToCamera', FSprite.FAxisAlignedToCamera);
    FSprite.FAxisAlignedToCamDir := Node.ReadAsInteger('AxisAlignedToCamDir', FSprite.FAxisAlignedToCamDir);
    FSprite.FAxisAlignedToCamRot := Node.ReadAsAffineVector('AxisAlignedToCamRot', FSprite.FAxisAlignedToCamRot, 3);
    FSprite.FreeAxisAlignedToCamAng;
    AnglesNode := Node.GetChild('AxisAlignedToCamAng');
    if Assigned(AnglesNode) and (AnglesNode.GetCount > 0) then
    begin
      FSprite.GetOrCreateAxisAlignedToCamAng;
      for I := 0 to AnglesNode.GetCount - 1 do
      begin
        AngleNode := AnglesNode.GetChildByIndex(I);
        FSprite.FAxisAlignedToCamAngles.Add(AngleNode.ReadAsSingle('x', 0),
          AngleNode.ReadAsSingle('y', 0), AngleNode.ReadAsSingle('z', 0), AngleNode.ReadAsSingle('w', 0));
      end;
    end;
    FSprite.FAxisAlignedToCamEul := Node.ReadAsInteger('AxisAlignedToCamEul', FSprite.FAxisAlignedToCamEul);
    FSprite.FPolygonOffsetFactor := Node.ReadAsSingle('PolygonOffsetFactor', FSprite.FPolygonOffsetFactor);
    FSprite.FPolygonOffsetUnits := Node.ReadAsSingle('PolygonOffsetUnits', FSprite.FPolygonOffsetUnits);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $7F5474 }

{ @routine $7F6CE0 TOSWBAnimatedSpriteFX_SaveToStruct }
function TOSWBAnimatedSpriteFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  AnimationsNode, AnimationNode, FramesNode, FrameNode: TOSWParserStruct;
  Frame: TSpriteAnimFrame;
  MarginsNode, AnglesNode, AngleNode: TOSWParserStruct;
  Animation: TSpriteAnimation;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    AnimationsNode := Node.AddChild('Animations');
    for I := 0 to FSprite.FAnimations.FCount - 1 do
    begin
      AnimationNode := AnimationsNode.AddChild('*');
      Animation := TSpriteAnimation(FSprite.FAnimations.GetItems(I));
      AnimationNode.WriteAsInteger('CurrentFrame', Animation.FCurrentFrame);
      AnimationNode.WriteAsInteger('StartFrame', Animation.FStartFrame);
      AnimationNode.WriteAsInteger('EndFrame', Animation.FEndFrame);
      AnimationNode.WriteAsInteger('FrameWidth', Animation.FFrameWidth);
      AnimationNode.WriteAsInteger('FrameHeight', Animation.FFrameHeight);
      AnimationNode.WriteAsString('LibMaterialName', Animation.FLibMaterialName);
      FramesNode := AnimationNode.AddChild('Frames');
      for J := 0 to Animation.FFrames.FCount - 1 do
      begin
        FrameNode := FramesNode.AddChild('*');
        Frame := TSpriteAnimFrame(Animation.FFrames.GetItems(J));
        FrameNode.WriteAsInteger('OffsetX', Frame.FOffsetX);
        FrameNode.WriteAsInteger('OffsetY', Frame.FOffsetY);
        FrameNode.WriteAsInteger('Width', Frame.FWidth);
        FrameNode.WriteAsInteger('Height', Frame.FHeight);
      end;
      AnimationNode.WriteAsString('Dimensions', cTSpriteFrameDimensions[Animation.FDimensions]);
      AnimationNode.WriteAsInteger('Interval', Animation.FInterval);
      AnimationNode.WriteAsSingle('FrameRate', Animation.GetFrameRate);
      MarginsNode := AnimationNode.AddChild('Margins');
      MarginsNode.WriteAsInteger('Left', Animation.FMargins.FLeft);
      MarginsNode.WriteAsInteger('Top', Animation.FMargins.FTop);
      MarginsNode.WriteAsInteger('Right', Animation.FMargins.FRight);
      MarginsNode.WriteAsInteger('Bottom', Animation.FMargins.FBottom);
      AnimationNode.WriteAsInteger('ImageWidth', Animation.FImageWidth);
      AnimationNode.WriteAsInteger('ImageHeight', Animation.FImageHeight);
      if Assigned(Animation.FUniforms) then
        Animation.FUniforms.SaveToStruct(AnimationNode.AddChild('Uniforms'));
    end;
    Node.WriteAsInteger('Interval', FSprite.FInterval);
    Node.WriteAsInteger('AnimationIndex', FSprite.FAnimationIndex);
    Node.WriteAsString('AnimationMode', cTSpriteAnimationMode[FSprite.FAnimationMode]);
    Node.WriteAsInteger('PixelRatio', FSprite.FPixelRatio);
    Node.WriteAsSingle('Rotation', FSprite.FRotation);
    Node.WriteAsBoolean('MirrorU', FSprite.FMirrorU);
    Node.WriteAsBoolean('MirrorV', FSprite.FMirrorV);
    Node.WriteAsSingle('FrameRate', FSprite.GetFrameRate);
    Node.WriteAsAffineVector('Position', FSprite.FPosition.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Scale', FSprite.FScale.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Direction', FSprite.FDirection.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Up', FSprite.FUp.GetAsAffineVector, 3);
    Node.WriteAsBoolean('Visible', FSprite.FVisible);
    Node.WriteAsString('OnFrameState', FOnFrameState);
    Node.WriteAsString('OnEndFrameState', FOnEndFrameState);
    Node.WriteAsString('OnStartFrameState', FOnStartFrameState);
    Node.WriteAsBoolean('Unscale', FUnscale);
    Node.WriteAsBoolean('Unrotate', FUnrotate);
    Node.WriteAsBoolean('Unposition', FUnposition);
    Node.WriteAsBoolean('UseTLF', FUseTLF);
    Node.WriteAsBoolean('UseAnim', FUseAnim);
    Node.WriteAsBoolean('AnimIgnoreBlend', FAnimIgnoreBlend);
    Node.WriteAsString('AnimNameOnly', FAnimNameOnly);
    Node.WriteAsInteger('AnimIndOnly', FAnimIndOnly);
    Node.WriteAsInteger('AnimStartFrame', FAnimStartFrame);
    Node.WriteAsInteger('AnimEndFrame', FAnimEndFrame);
    Node.WriteAsSingle('AnimFadeTime', FAnimFadeTime);
    Node.WriteAsBoolean('NoZWrite', FSprite.FNoZWrite);
    Node.WriteAsBoolean('NoZTest', FSprite.FNoZTest);
    Node.WriteAsBoolean('UseLifeColor', FSprite.FUseLifeColor);
    Node.WriteAsVector('StartColor', FSprite.FStartColor.Channels, 4);
    Node.WriteAsSingle('StartTime', FSprite.FStartTime);
    Node.WriteAsVector('LifeColor', FSprite.FLifeColor.Channels, 4);
    Node.WriteAsSingle('LifeTime', FSprite.FLifeTime);
    Node.WriteAsVector('EndColor', FSprite.FEndColor.Channels, 4);
    Node.WriteAsSingle('EndTime', FSprite.FEndTime);
    Node.WriteAsSingle('BirthTime', FSprite.FBirthTime);
    Node.WriteAsSingle('CurrTime', FSprite.FCurrTime);
    Node.WriteAsString('OnEndTimeState', FOnEndTimeState);
    Node.WriteAsBoolean('TimeLoop', FSprite.FTimeLoop);
    Node.WriteAsBoolean('TimeLoopBackward', FSprite.FTimeLoopBackward);
    Node.WriteAsBoolean('TimeBounceBackward', FSprite.FTimeBounceBackward);
    Node.WriteAsBoolean('OnEndTimeFree', FOnEndTimeFree);
    Node.WriteAsBoolean('OnEndTimeHide', FOnEndTimeHide);
    Node.WriteAsBoolean('OnEndTimeDisable', FOnEndTimeDisable);
    Node.WriteAsBoolean('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
    Node.WriteAsBoolean('OnEndFrameFree', FOnEndFrameFree);
    Node.WriteAsBoolean('OnEndFrameHide', FOnEndFrameHide);
    Node.WriteAsBoolean('OnEndFrameDisable', FOnEndFrameDisable);
    Node.WriteAsBoolean('OnEndFrameFreeOwner', FOnEndFrameFreeOwner);
    Node.WriteAsSingle('StartPower', FSprite.FStartPower);
    Node.WriteAsSingle('EndPower', FSprite.FEndPower);
    Node.WriteAsSingle('Turn', FSprite.FTurn);
    Node.WriteAsBoolean('LerpScale', FSprite.FLerpScale);
    Node.WriteAsBoolean('LerpRotation', FSprite.FLerpRotation);
    Node.WriteAsSingle('StartScale', FSprite.FStartScale);
    Node.WriteAsSingle('StartRotation', FSprite.FStartRotation);
    Node.WriteAsSingle('EndScale', FSprite.FEndScale);
    Node.WriteAsSingle('EndRotation', FSprite.FEndRotation);
    Node.WriteAsSingle('SleepTime', FSprite.FSleepTime);
    Node.WriteAsAffineVector('StartPosition', FSprite.FStartPosition, 3);
    Node.WriteAsAffineVector('EndPosition', FSprite.FEndPosition, 3);
    Node.WriteAsBoolean('LerpPosition', FSprite.FLerpPosition);
    Node.WriteAsBoolean('LerpAround', FSprite.FLerpAround);
    Node.WriteAsSingle('TurnTime', FSprite.FTurnTime);
    Node.WriteAsSingle('TurnDelta', FSprite.FTurnDelta);
    Node.WriteAsSingle('AlphaStartFactor', FSprite.FAlphaStartFactor);
    Node.WriteAsSingle('AlphaEndFactor', FSprite.FAlphaEndFactor);
    Node.WriteAsSingle('AlphaTime', FSprite.FAlphaTime);
    Node.WriteAsSingle('AlphaDelta', FSprite.FAlphaDelta);
    Node.WriteAsSingle('AlphaPower', FSprite.FAlphaPower);
    Node.WriteAsBoolean('AlphaReset', FSprite.FAlphaReset);
    Node.WriteAsBoolean('AlphaDisabled', FSprite.FAlphaDisabled);
    Node.WriteAsBoolean('AlphaInvisible', FSprite.FAlphaInvisible);
    Node.WriteAsBoolean('Enabled', FSprite.FEnabled);
    Node.WriteAsBoolean('AxisAligned', FSprite.FAxisAligned);
    Node.WriteAsInteger('AxisAlignedX', FSprite.FAxisAlignedX);
    Node.WriteAsInteger('AxisAlignedY', FSprite.FAxisAlignedY);
    Node.WriteAsBoolean('AxisAlignedToCamera', FSprite.FAxisAlignedToCamera);
    Node.WriteAsInteger('AxisAlignedToCamDir', FSprite.FAxisAlignedToCamDir);
    Node.WriteAsAffineVector('AxisAlignedToCamRot', FSprite.FAxisAlignedToCamRot, 3);
    if Assigned(FSprite.FAxisAlignedToCamAngles) and (FSprite.FAxisAlignedToCamAngles.Count > 0) then
    begin
      AnglesNode := Node.AddChild('AxisAlignedToCamAng');
      for I := 0 to FSprite.FAxisAlignedToCamAngles.Count - 1 do
      begin
        AngleNode := AnglesNode.AddChild('*');
        AngleNode.WriteAsSingle('x', FSprite.FAxisAlignedToCamAngles.Get(I)[0]);
        AngleNode.WriteAsSingle('y', FSprite.FAxisAlignedToCamAngles.Get(I)[1]);
        AngleNode.WriteAsSingle('z', FSprite.FAxisAlignedToCamAngles.Get(I)[2]);
        AngleNode.WriteAsSingle('w', FSprite.FAxisAlignedToCamAngles.Get(I)[3]);
      end;
    end;
    Node.WriteAsInteger('AxisAlignedToCamEul', FSprite.FAxisAlignedToCamEul);
    Node.WriteAsSingle('PolygonOffsetFactor', FSprite.FPolygonOffsetFactor);
    Node.WriteAsSingle('PolygonOffsetUnits', FSprite.FPolygonOffsetUnits);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $7F6CE0 }

{ @routine $7F80EC TOSWBAnimatedSpriteFX_Render }
procedure TOSWBAnimatedSpriteFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if FSprite.FVisible and OwnerHierarchicalVisibility then
  begin
    FSprite.FAlphaFactor := ClampValue(GetOwnerAlphaBlend, 0, 1);
    FSprite.DoRender(RCI, True, False);
    FSprite.FAlphaFactor := 1;
  end;
end;
{ @end $7F80EC }

{ @routine $7F814C TOSWBAnimatedSpriteFX_PostRender }
procedure TOSWBAnimatedSpriteFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $7F814C }

{ @routine $7F8170 TOSWBAnimatedSpriteFX_BuildMatrix }
procedure TOSWBAnimatedSpriteFX.BuildMatrix(var RCI: TRenderContextInfo);
var
  ModelMatrix, ActorMatrix: TMatrix;
begin
  glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
  if FUnrotate or FUnposition then
    ModelMatrix := OwnerBaseSceneObject.BuildAbsoluteMatrix(FUnscale, FUnrotate, FUnposition)
  else if FUnscale then
    ModelMatrix := OwnerBaseSceneObject.UnscaleAbsoluteMatrix
  else
    ModelMatrix := OwnerBaseSceneObject.AbsoluteMatrixAsAddress^;
  if FUseTLF and (OwnerBaseSceneObject is TXGameObject) then
    if TXGameObject(OwnerBaseSceneObject).GetTransformationFrameMatrix(ActorMatrix) then
      MatrixMultiply(ActorMatrix, ModelMatrix, ModelMatrix);
  MatrixMultiply(FSprite.MatrixAsAddress^, ModelMatrix, ModelMatrix);
  glMultMatrixf(@ModelMatrix);
  if FSprite.FAxisAligned and FSprite.FAxisAlignedToCamera then
    FSprite.FAxisAlignedToCamMatrix := ModelMatrix;
end;
{ @end $7F8170 }

{ @routine $7F825C TOSWBAnimatedSpriteFX_SetDynamicUniform }
procedure TOSWBAnimatedSpriteFX.SetDynamicUniform(const Key: AnsiString; X: Single; Y: Single; Z: Single; W: Single);
var
  Index: Integer;
  Shader: TXCustomShader;
  Uniform: TXShaderUniform;
  DynamicUniform: TXDynamicUniform;
  Vector: TVector4f;
begin
  if Assigned(FManager) then
  begin
    Shader := gProject.GetRender.Tree.FShadowMap.LightShader.GetShaderByID(FManager.FShaderID);
    if Assigned(Shader) then
    begin
      Index := Shader.GetUniformIndexByName(Key);
      Uniform := Shader.GetUniformByIndex(Index);
      if Assigned(Uniform) and not Uniform.IsStatic then
      begin
        PrepareUniforms(Shader);
        DynamicUniform := FShaderUniforms.UniformOf(Index);
        if DynamicUniform <> nil then
        begin
          Vector := VectorMake(X, Y, Z, W);
          DynamicUniform.Set4f(Vector);
        end;
      end;
    end;
  end;
end;
{ @end $7F825C }

{ @routine $7F8300 TOSWBAnimatedSpriteFX_GetDynamicUniform }
procedure TOSWBAnimatedSpriteFX.GetDynamicUniform(const Key: AnsiString; var X, Y, Z, W: Single);
var
  Shader: TXCustomShader;
  Index: Integer;
  Uniform: TXShaderUniform;
  DynamicUniform: TXDynamicUniform;
begin
  X := 0;
  Y := 0;
  Z := 0;
  W := 0;
  if Assigned(FManager) and Assigned(FShaderUniforms) then
  begin
    Shader := gProject.GetRender.Tree.FShadowMap.LightShader.GetShaderByID(FManager.FShaderID);
    if Assigned(Shader) then
    begin
      Index := Shader.GetUniformIndexByName(Key);
      Uniform := Shader.GetUniformByIndex(Index);
      if Assigned(Uniform) and not Uniform.IsStatic then
      begin
        DynamicUniform := FShaderUniforms.UniformOf(Index);
        if Assigned(DynamicUniform) then
          with DynamicUniform do
          begin
            X := Components[0, 0];
            Y := Components[0, 1];
            Z := Components[0, 2];
            W := Components[0, 3];
          end;
      end;
    end;
  end;
end;
{ @end $7F8300 }

{ @routine $7F83B8 TOSWBAnimatedSpriteFX_ClearDynamicUniforms }
procedure TOSWBAnimatedSpriteFX.ClearDynamicUniforms;
begin
  if Assigned(FShaderUniforms) then
    OSWCrossPlatform.FreeAndNil(FShaderUniforms);
end;
{ @end $7F83B8 }

{ @routine $7F83C8 TOSWBAnimatedSpriteFX_PrepareUniforms }
procedure TOSWBAnimatedSpriteFX.PrepareUniforms(Shader: TXCustomShader);
var
  I: Integer;
  Uniform: TXDynamicUniform;
begin
  if not Assigned(FShaderUniforms) and Assigned(Shader) then
  begin
    FShaderUniforms := TXDynamicUniforms.Create;
    FShaderUniforms.SourceObject := OwnerBaseSceneObject;
    for I := 0 to Shader.GetUniformsCount - 1 do
      if not Shader.GetUniformByIndex(I).IsStatic then
      begin
        Uniform := FShaderUniforms.Add;
        Uniform.UniformIndex := I;
        if Shader.GetUniformByIndex(I).RandomValue then
          Uniform.Random
        else
          Uniform.Components := Shader.GetUniformByIndex(I).Value;
      end;
  end;
end;
{ @end $7F83C8 }

{ @routine $7F8470 TOSWBAnimatedSpriteFX_BuildUniforms }
procedure TOSWBAnimatedSpriteFX.BuildUniforms(var RCI: TRenderContextInfo; Shader: TXCustomShader);
var
  I: Integer;
  Source, Dest: TXDynamicUniform;
begin
  if Assigned(Shader) and (stagDynamicUniforms in RCI.States.ShaderOptions) then
  begin
    if not Assigned(FShaderUniforms) then
      PrepareUniforms(Shader);
    if (FSprite.GetAnimation <> nil) and Assigned(FSprite.GetAnimation.FUniforms) then
      for I := 0 to FSprite.GetAnimation.FUniforms.Count - 1 do
      begin
        Source := FSprite.GetAnimation.FUniforms.Get(I);
        Dest := FShaderUniforms.UniformOf(Source.UniformIndex);
        if Assigned(Dest) then
          Dest.Components := Source.Components;
      end;
    Shader.ApplyDynamicUniforms(FShaderUniforms);
  end;
end;
{ @end $7F8470 }

{ @routine $7F852C TOSWAnimatedSpriteFXRenderer_RegisterManager }
procedure TOSWAnimatedSpriteFXRenderer.RegisterManager(Manager: TOSWAnimatedSpriteFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $7F852C }

{ @routine $7F8554 TOSWAnimatedSpriteFXRenderer_UnRegisterManager }
procedure TOSWAnimatedSpriteFXRenderer.UnRegisterManager(Manager: TOSWAnimatedSpriteFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $7F8554 }

{ @routine $7F8560 TOSWAnimatedSpriteFXRenderer_UnRegisterAll }
procedure TOSWAnimatedSpriteFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWAnimatedSpriteFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $7F8560 }

{ @routine $7F858C TOSWAnimatedSpriteFXRenderer_Create }
constructor TOSWAnimatedSpriteFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
  FLightShader := nil;
end;
{ @end $7F858C }

{ @routine $7F85EC TOSWAnimatedSpriteFXRenderer_Destroy }
destructor TOSWAnimatedSpriteFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $7F85EC }

{ @routine $7F8624 TOSWAnimatedSpriteFXRenderer_BuildList }
procedure TOSWAnimatedSpriteFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I: Integer;
  Manager: TOSWAnimatedSpriteFXManager;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWAnimatedSpriteFXManager(FManagers.List^[I]);
    Manager.DoRender(RCI);
  end;
  glPopMatrix;
end;
{ @end $7F8624 }

{ @routine $7F866C GetOrCreateSpriteEffectInCollection }
function GetOrCreateAnimatedSpriteFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAnimatedSpriteFX; // @identity GetOrCreateSpriteEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBAnimatedSpriteFX);
    if Index >= 0 then
      Result := TOSWBAnimatedSpriteFX(Effects.GetEffect(Index))
    else
      Result := TOSWBAnimatedSpriteFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBAnimatedSpriteFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBAnimatedSpriteFX
    else
    begin
      Result := TOSWBAnimatedSpriteFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $7F866C }

{ @routine $7F86F8 GetOrCreateAnimatedSpriteFX }
function GetOrCreateAnimatedSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;
begin
  Result := GetOrCreateAnimatedSpriteFX(Owner.Effects, Name);
end;
{ @end $7F86F8 }

{ @routine $7F8710 GetAnimatedSpriteFX }
function GetAnimatedSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBAnimatedSpriteFX);
    if Index >= 0 then
      Result := TOSWBAnimatedSpriteFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBAnimatedSpriteFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBAnimatedSpriteFX
    else
      Result := nil;
  end;
end;
{ @end $7F8710 }

// @unit-initialization $7F8800
initialization
  RegisterOSWCollectionItemClass(TOSWBAnimatedSpriteFX);

finalization
  {$IFDEF FPC}
  while gAnimSpritePoolCount > 0 do
  begin
    Dec(gAnimSpritePoolCount);
    gAnimSpritePool[gAnimSpritePoolCount].Free;
    gAnimSpritePool[gAnimSpritePoolCount] := nil;
  end;
  {$ENDIF}
  UnregisterOSWCollectionItemClass(TOSWBAnimatedSpriteFX);
end.
