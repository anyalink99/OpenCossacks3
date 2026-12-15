unit OSWAnimatedSprite;

{ Declarations of the native unit OSWAnimatedSprite (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes, OSWCollection, OSWMisc, OSWScene, OSWPersistentClasses, OSWCadencer, OSWTexture, OSWVectorTypes, OSWGeometry, OSWVectorLists;

type
  TSpriteAnimFrame = class(TOSWCollectionItem)
  private
    FOffsetX: Integer;
    FOffsetY: Integer;
    FWidth: Integer;
    FHeight: Integer;
    procedure dep_007ED094(Value: Integer);
    procedure dep_007ED0A4(Value: Integer);
    procedure dep_007ED0B4(Value: Integer);
    procedure dep_007ED0C4(Value: Integer);
  published
    property OffsetX: Integer read FOffsetX write dep_007ED094;
    property OffsetY: Integer read FOffsetY write dep_007ED0A4;
    property Width: Integer read FWidth write dep_007ED0B4;
    property Height: Integer read FHeight write dep_007ED0C4;
  end;

  TSpriteAnimFrameList = class(TOSWCollection);

  TSpriteAnimationList = class(TOSWCollection);

  { Eighth route (class-metadata-witness-8): GLScene GLAnimatedSprite layout; FOwner typed with its nearest
    declarable ancestor (owner decision B2); setters are dep_<VA> boundaries of installed bodies. }
  TSpriteAnimMargins = class(TPersistent)
  private
    FOwner: TOSWCollectionItem;
    FLeft: Integer;
    FTop: Integer;
    FRight: Integer;
    FBottom: Integer;
    procedure dep_007ED19C(Value: Integer);
    procedure dep_007ED1AC(Value: Integer);
    procedure dep_007ED1BC(Value: Integer);
    procedure dep_007ED1CC(Value: Integer);
  published
    property Left: Integer read FLeft write dep_007ED19C;
    property Top: Integer read FTop write dep_007ED1AC;
    property Right: Integer read FRight write dep_007ED1BC;
    property Bottom: Integer read FBottom write dep_007ED1CC;
  end;

  { the sprite sorting mode (native TypeInfo 0x7EC868, EnumUnitName OSWAnimatedSprite) }
  TAnimatedSpriteFXSorting = (assBackward, assForward, assMaterial);

  { Thirty-sixth route: the animated sprite effect renderer (FLightShader is a descriptive name). }
  TOSWAnimatedSpriteFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
    FLightShader: TOSWShader;                    { A4 TXLightShader }
  end;

  { Thirty-sixth route: the animated sprite effect manager (FMaterialLists is a descriptive name). }
  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TPersistentObjectList;             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWAnimatedSpriteFXRenderer;     { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FMaterialLists: TPersistentObjectList;       { 44 }
    FOnEndTimeReached: TNotifyEvent;             { 48 }
    FOnFrameChanged: TNotifyEvent;               { 50 }
    FOnEndFrameReached: TNotifyEvent;            { 58 }
    FOnStartFrameReached: TNotifyEvent;          { 60 }
    FSorting: TAnimatedSpriteFXSorting;          { 68 }
    FShaderID: Integer;                          { 6C }
    FVisibilityCulling: Boolean;                 { 70 }
    procedure dep_007EFE0C(Value: TOSWCadencer);
    procedure dep_007EFCC0(Value: TOSWAnimatedSpriteFXRenderer);
    procedure dep_007EFE38(Value: TOSWMaterialLibrary);
    procedure dep_007EFEC8(Value: Integer);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_007EFE0C;
    property Renderer: TOSWAnimatedSpriteFXRenderer read FRenderer write dep_007EFCC0;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_007EFE38;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Sorting: TAnimatedSpriteFXSorting read FSorting write FSorting;
    property ShaderID: Integer read FShaderID write dep_007EFEC8;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

  { Type reference for TOSWAnimatedSprite.Animation published PropType; TSpriteAnimation itself is not declared in declarations.json. }
  TSpriteAnimation = class(TOSWCollectionItem);

  { the sprite animation mode (native TypeInfo 0x7EBE80, EnumUnitName OSWAnimatedSprite) }
  TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward);

  { Wave 3 Batch 4 (Niotid): RTTI unit name OSWAnimatedSprite. }
  TOSWAnimatedSprite = class(TOSWBaseSceneObject)
  private
    FAnimations: TSpriteAnimationList; { A0 }
    FMaterialLibrary: TOSWMaterialLibrary; { A4 }
    FAnimationIndex: Integer; { A8 }
    FInterval: Integer; { AC }
    FPixelRatio: Integer; { B0 }
    FRotation: Single; { B4 }
    FMirrorU: Boolean; { B8 }
    FMirrorV: Boolean; { B9 }
    FAnimationMode: TSpriteAnimationMode; { BA }
    FCurrentFrameDelta: Double; { C0 }
    FOnFrameChanged: TNotifyEvent; { C8 }
    FOnEndFrameReached: TNotifyEvent; { D0 }
    FOnStartFrameReached: TNotifyEvent; { D8 }
    FNoZWrite: Boolean; { E0 }
    FNoZTest: Boolean; { E1 }
    FUseLifeColor: Boolean; { E2 }
    FStartColor: TOSWColor; { E4 }
    FStartTime: Single; { E8 }
    FLifeColor: TOSWColor; { EC }
    FLifeTime: Single; { F0 }
    FEndColor: TOSWColor; { F4 }
    FEndTime: Single; { F8 }
    FBirthTime: Single; { FC }
    FCurrTime: Single; { 100 }
    FOnEndTimeReached: TNotifyEvent; { 108 }
    FTimeLoop: Boolean; { 110 }
    FTimeLoopBackward: Boolean; { 111 }
    FTimeBounceBackward: Boolean; { 112 }
    FStartPower: Single; { 114 }
    FEndPower: Single; { 118 }
    FTurn: Single; { 11C }
    FLerpScale: Boolean; { 120 }
    FLerpRotation: Boolean; { 121 }
    FStartScale: Single; { 124 }
    FStartRotation: Single; { 128 }
    FEndScale: Single; { 12C }
    FEndRotation: Single; { 130 }
    FSleepTime: Single; { 134 }
    FStartPosition: TAffineVector; { 138 }
    FEndPosition: TAffineVector; { 144 }
    FLerpPosition: Boolean; { 150 }
    FLerpAround: Boolean; { 151 }
    FTurnTime: Single; { 154 }
    FTurnDelta: Single; { 158 }
    FAlphaStartFactor: Single; { 15C }
    FAlphaEndFactor: Single; { 160 }
    FAlphaTime: Single; { 164 }
    FAlphaDelta: Single; { 168 }
    FAlphaPower: Single; { 16C }
    FAlphaReset: Boolean; { 170 }
    FAlphaDisabled: Boolean; { 171 }
    FAlphaInvisible: Boolean; { 172 }
    FEnabled: Boolean; { 173 }
    FAlphaFactor: Single; { 174 }
    FAxisAligned: Boolean; { 178 }
    FAxisAlignedX: Byte; { 179 }
    FAxisAlignedY: Byte; { 17A }
    FAxisAlignedToCamera: Boolean; { 17B }
    FAxisAlignedToCamMatrix: TMatrix; { 17C }
    FAxisAlignedToCamDir: Byte; { 1BC }
    FAxisAlignedToCamRot: TAffineVector; { 1C0 }
    FAxisAlignedToCamAngles: TBaseVectorList; { 1CC TVectorList }
    FAxisAlignedToCamEul: Integer; { 1D0 }
    FPolygonOffsetFactor: Single; { 1D4 }
    FPolygonOffsetUnits: Single; { 1D8 }
    function dep_007EF9DC: TSpriteAnimation;
    procedure dep_007EF8AC(Value: TOSWMaterialLibrary);
    procedure dep_007EF780(Value: Integer);
    procedure dep_007EF830(Value: Integer);
    procedure dep_007EF89C(Value: TSpriteAnimationMode);
    procedure dep_007EF91C(Value: Integer);
    procedure dep_007EF930(Value: Single);
    procedure dep_007EF950(Value: Boolean);
    procedure dep_007EF960(Value: Boolean);
    function dep_007EF7DC: Single;
    procedure dep_007EF790(Value: Single);
    procedure dep_007EF80C(Value: TOSWColor);
    procedure dep_007EF818(Value: TOSWColor);
    procedure dep_007EF824(Value: TOSWColor);
    function dep_007EF970: TOSWLibMaterial;
    function dep_007EF9A4: Integer;
  published
    property Animations: TSpriteAnimationList read FAnimations;
    property Animation: TSpriteAnimation read dep_007EF9DC;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_007EF8AC;
    property Interval: Integer read FInterval write dep_007EF780;
    property AnimationIndex: Integer read FAnimationIndex write dep_007EF830;
    property AnimationMode: TSpriteAnimationMode read FAnimationMode write dep_007EF89C;
    property PixelRatio: Integer read FPixelRatio write dep_007EF91C;
    property Rotation: Single read FRotation write dep_007EF930;
    property MirrorU: Boolean read FMirrorU write dep_007EF950;
    property MirrorV: Boolean read FMirrorV write dep_007EF960;
    property FrameRate: Single read dep_007EF7DC write dep_007EF790;
    property Position;
    property Scale;
    property Visible;
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property NoZTest: Boolean read FNoZTest write FNoZTest;
    property UseLifeColor: Boolean read FUseLifeColor write FUseLifeColor;
    property StartColor: TOSWColor read FStartColor write dep_007EF80C;
    property StartTime: Single read FStartTime write FStartTime;
    property LifeColor: TOSWColor read FLifeColor write dep_007EF818;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property EndColor: TOSWColor read FEndColor write dep_007EF824;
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
    property AnimationLibMaterial: TOSWLibMaterial read dep_007EF970;
    property AnimationIndMaterial: Integer read dep_007EF9A4;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TOSWBAnimatedSpriteFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWAnimatedSpriteFXManager; { 10 }
    FSprite: TOSWAnimatedSprite; { 14 }
    FOnEndTimeFree: Boolean; { 18 }
    FOnEndTimeHide: Boolean; { 19 }
    FOnEndTimeDisable: Boolean; { 1A }
    FOnEndTimeFreeOwner: Boolean; { 1B }
    FOnEndFrameFree: Boolean; { 1C }
    FOnEndFrameHide: Boolean; { 1D }
    FOnEndFrameDisable: Boolean; { 1E }
    FOnEndFrameFreeOwner: Boolean; { 1F }
    FOnEndTimeState: String; { 20 }
    FOnFrameState: String; { 24 }
    FOnEndFrameState: String; { 28 }
    FOnStartFrameState: String; { 2C }
    FUnscale: Boolean; { 30 }
    FUnrotate: Boolean; { 31 }
    FUnposition: Boolean; { 32 }
    FUseTLF: Boolean; { 33 }
    FUseAnim: Boolean; { 34 }
    FAnimIgnoreBlend: Boolean; { 35 }
    FAnimNameOnly: String; { 38 }
    FAnimIndOnly: Integer; { 3C }
    FAnimStartFrame: Integer; { 40 }
    FAnimEndFrame: Integer; { 44 }
    FAnimFadeTime: Single; { 48 }
    FShaderUniforms: TObject; { 4C }
    FPendingFree: Boolean; { 50 }
  end;


implementation

procedure TOSWAnimatedSpriteFXManager.dep_007EFE0C(Value: TOSWCadencer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFCC0(Value: TOSWAnimatedSpriteFXRenderer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFE38(Value: TOSWMaterialLibrary); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFEC8(Value: Integer); begin end;

procedure TSpriteAnimFrame.dep_007ED094(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0A4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0B4(Value: Integer); begin end;
procedure TSpriteAnimFrame.dep_007ED0C4(Value: Integer); begin end;

procedure TSpriteAnimMargins.dep_007ED19C(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1AC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1BC(Value: Integer); begin end;
procedure TSpriteAnimMargins.dep_007ED1CC(Value: Integer); begin end;

function TOSWAnimatedSprite.dep_007EF9DC: TSpriteAnimation; begin Result := nil; end;
procedure TOSWAnimatedSprite.dep_007EF8AC(Value: TOSWMaterialLibrary); begin end;
procedure TOSWAnimatedSprite.dep_007EF780(Value: Integer); begin end;
procedure TOSWAnimatedSprite.dep_007EF830(Value: Integer); begin end;
procedure TOSWAnimatedSprite.dep_007EF89C(Value: TSpriteAnimationMode); begin end;
procedure TOSWAnimatedSprite.dep_007EF91C(Value: Integer); begin end;
procedure TOSWAnimatedSprite.dep_007EF930(Value: Single); begin end;
procedure TOSWAnimatedSprite.dep_007EF950(Value: Boolean); begin end;
procedure TOSWAnimatedSprite.dep_007EF960(Value: Boolean); begin end;
function TOSWAnimatedSprite.dep_007EF7DC: Single; begin Result := 0; end;
procedure TOSWAnimatedSprite.dep_007EF790(Value: Single); begin end;
procedure TOSWAnimatedSprite.dep_007EF80C(Value: TOSWColor); begin end;
procedure TOSWAnimatedSprite.dep_007EF818(Value: TOSWColor); begin end;
procedure TOSWAnimatedSprite.dep_007EF824(Value: TOSWColor); begin end;
function TOSWAnimatedSprite.dep_007EF970: TOSWLibMaterial; begin Result := nil; end;
function TOSWAnimatedSprite.dep_007EF9A4: Integer; begin Result := 0; end;

end.
