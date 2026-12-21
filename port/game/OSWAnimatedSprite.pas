unit OSWAnimatedSprite;
{$I oc3.inc}

{ The animated sprite of the game engine (native unit OSWAnimatedSprite, code 0x7ECF1C..0x7F8813): sprite
  animations (frames, margins, per-animation shader uniforms), the animated sprite scene object (frame stepping,
  life/alpha/turn timing), the animated sprite effect of a scene object, its manager (cadencer, renderer,
  material library, sorting, shader) and the renderer object that draws all registered managers.
  Translated from this repository's decomp/ recovery and the disassembly of the game binary; the layout comes from
  port/decl (RTTI) and the installed code.

  Layout (32-bit game offsets): TSpriteAnimFrame $1C (VMT 0x7EB7B8), TSpriteAnimFrameList $10, TSpriteAnimMargins
  $18, TSpriteAnimation $48 (VMT 0x7EBB30), TSpriteAnimationList $10, TOSWAnimatedSprite $1DC (VMT 0x7EBF50),
  TOSWAnimatedSpriteFXManager $74 (VMT 0x7EC910), TOSWBAnimatedSpriteFX $54 (VMT 0x7ECBB4),
  TOSWAnimatedSpriteFXRenderer $A8 (VMT 0x7ECD28).

  Streamed data: TSpriteAnimFrame / TSpriteAnimation / TOSWBAnimatedSpriteFX filer data (WriteToFiler /
  ReadFromFiler, versions 0 / 3 / 5) and the 'SpriteAnimations' binary property keep the game's order and types.

  TOSWAnimatedSprite.Sub_004C9A0C (BuildList, 0x7EE0FC with the nested 0x7EE04C) is written from the disassembly
  (the bundle body for it is not usable). }

interface

uses Classes, SysUtils, OSWCollection, OSWMisc, OSWScene, OSWPersistentClasses, OSWCadencer, OSWTexture,
  OSWVectorTypes, OSWGeometry, OSWVectorLists, OSWSerializer;

type
  TOSWAnimatedSprite = class;
  TOSWAnimatedSpriteFXManager = class;
  TOSWBAnimatedSpriteFX = class;
  TOSWAnimatedSpriteFXRenderer = class;

  TSpriteAnimFrame = class(TOSWCollectionItem)
  private
    FOffsetX: Integer;                           { 0C }
    FOffsetY: Integer;                           { 10 }
    FWidth: Integer;                             { 14 }
    FHeight: Integer;                            { 18 }
    procedure dep_007ED094(Value: Integer);
    procedure dep_007ED0A4(Value: Integer);
    procedure dep_007ED0B4(Value: Integer);
    procedure dep_007ED0C4(Value: Integer);
  public
    procedure Assign(Source: TPersistent); override;                           { 0x7ECF4C }
    procedure WriteToFiler(Writer: TWriter); override;                         { 0x7ECFF4 }
    procedure ReadFromFiler(Reader: TReader); override;                        { 0x7ED038 }
    class function FriendlyName: AnsiString; override;                         { 0x7ECF9C }
    class function FriendlyDescription: AnsiString; override;                  { 0x7ECFC0 }
    procedure Sub_007ECF1C;                                                    { notify the owner animation }
  published
    property OffsetX: Integer read FOffsetX write dep_007ED094;
    property OffsetY: Integer read FOffsetY write dep_007ED0A4;
    property Width: Integer read FWidth write dep_007ED0B4;
    property Height: Integer read FHeight write dep_007ED0C4;
  end;

  TSpriteAnimFrameList = class(TOSWCollection)
  public
    constructor Create(AOwner: TPersistent); override;                         { 0x7ED0D4 }
    class function ItemsClass: TOSWCollectionItemClass; override;              { 0x7ED10C }
    function Sub_007ED114: TSpriteAnimFrame;                                   { add a frame }
  end;

  { the frame layout of an animation (native TypeInfo, names at 0x8FA5F0) }
  TSpriteFrameDimensions = (sfdAuto, sfdManual);

  TSpriteAnimMargins = class(TPersistent)
  private
    FOwner: TOSWCollectionItem;                  { 04 TSpriteAnimation }
    FLeft: Integer;                              { 08 }
    FTop: Integer;                               { 0C }
    FRight: Integer;                             { 10 }
    FBottom: Integer;                            { 14 }
    procedure dep_007ED19C(Value: Integer);
    procedure dep_007ED1AC(Value: Integer);
    procedure dep_007ED1BC(Value: Integer);
    procedure dep_007ED1CC(Value: Integer);
  public
    constructor Create(AOwner: TOSWCollectionItem);                            { 0x7ED124 }
    procedure Assign(Source: TPersistent); override;                           { 0x7ED160 }
    procedure Sub_007ED1DC;                                                    { notify the owner animation }
  published
    property Left: Integer read FLeft write dep_007ED19C;
    property Top: Integer read FTop write dep_007ED1AC;
    property Right: Integer read FRight write dep_007ED1BC;
    property Bottom: Integer read FBottom write dep_007ED1CC;
  end;

  { the sprite sorting mode (native TypeInfo 0x7EC868, EnumUnitName OSWAnimatedSprite) }
  TAnimatedSpriteFXSorting = (assBackward, assForward, assMaterial);

  { the animated sprite effect renderer }
  TOSWAnimatedSpriteFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
    FLightShader: TOSWShader;                    { A4 TXLightShader }
  public
    constructor Create(AOwner: TComponent); override;                          { 0x7F858C }
    destructor Destroy; override;                                              { 0x7F85EC }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;             { 0x7F8624 BuildList }
    procedure Sub_007F852C(Manager: TOSWAnimatedSpriteFXManager);              { RegisterManager }
    procedure Sub_007F8554(Manager: TOSWAnimatedSpriteFXManager);              { UnRegisterManager }
    procedure Sub_007F8560;                                                    { UnRegisterAll }
    property ManagerList: TPersistentObjectList read FManagerList;
    property LightShader: TOSWShader read FLightShader write FLightShader;
  end;

  { the animated sprite effect manager }
  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TPersistentObjectList;             { 30 TOSWBAnimatedSpriteFX }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWAnimatedSpriteFXRenderer;     { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FMaterialLists: TPersistentObjectList;       { 44 per library material: list of clients (assMaterial) }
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
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x7EFEFC }
  public
    constructor Create(AOwner: TComponent); override;                          { 0x7EFF38 }
    destructor Destroy; override;                                              { 0x7EFFF0 }
    procedure Assign(Source: TPersistent); override;                           { 0x7F0048 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;      { 0x7F00D8 (empty) }
    procedure Sub_007EFA50(Sender: TObject);                                   { sprite end of time }
    procedure Sub_007EFB2C(Sender: TObject);                                   { sprite frame changed }
    procedure Sub_007EFB88(Sender: TObject);                                   { sprite end frame }
    procedure Sub_007EFC64(Sender: TObject);                                   { sprite start frame }
    procedure Sub_007EFCEC(Client: TOSWBAnimatedSpriteFX);                     { RegisterClient }
    procedure Sub_007EFDB8(Client: TOSWBAnimatedSpriteFX);                     { UnRegisterClient }
    procedure Sub_007EFDD8;                                                    { UnRegisterAll }
    function Sub_007F00DC(Node: TOSWParserStruct): Boolean;                    { LoadFromStruct }
    function Sub_007F01BC(Node: TOSWParserStruct): Boolean;                    { SaveToStruct }
    procedure Sub_007F0244(var rci: TRenderContextInfo);                       { render the clients }
    property Clients: TPersistentObjectList read FClients;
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

  TSpriteAnimFrameListAccess = TSpriteAnimFrameList;

  TSpriteAnimation = class(TOSWCollectionItem)
  private
    FCurrentFrame: Integer;                      { 0C }
    FStartFrame: Integer;                        { 10 }
    FEndFrame: Integer;                          { 14 }
    FFrameWidth: Integer;                        { 18 }
    FFrameHeight: Integer;                       { 1C }
    FInterval: Integer;                          { 20 }
    FFrames: TSpriteAnimFrameList;               { 24 }
    FLibMaterialName: AnsiString;                { 28 }
    FLibMaterialIndex: Integer;                  { 2C cached index, -1 = not resolved }
    FLibMaterialCached: TOSWLibMaterial;         { 30 }
    FDimensions: TSpriteFrameDimensions;         { 34 }
    FMargins: TSpriteAnimMargins;                { 38 }
    FImageWidth: Integer;                        { 3C }
    FImageHeight: Integer;                       { 40 }
    FUniforms: TObject;                          { 44 TXDynamicUniforms }
  public
    constructor Create(AOwner: TOSWCollection); override;                      { 0x7ED1EC }
    destructor Destroy; override;                                              { 0x7ED248 }
    procedure Assign(Source: TPersistent); override;                           { 0x7ED284 }
    procedure WriteToFiler(Writer: TWriter); override;                         { 0x7ED444 }
    procedure ReadFromFiler(Reader: TReader); override;                        { 0x7ED580 }
    class function FriendlyName: AnsiString; override;                         { 0x7ED378 }
    class function FriendlyDescription: AnsiString; override;                  { 0x7ED3A0 }
    function Sub_007ED338: TOSWMaterialLibrary; virtual;                       { slot 13: library of the sprite }
    procedure Sub_007ED3D0(Writer: TWriter);                                   { write the uniforms }
    procedure Sub_007ED510(Reader: TReader);                                   { read the uniforms }
    procedure Sub_007ED6C4;                                                    { changed (empty) }
    procedure Sub_007ED6C8(Value: Integer);                                    { SetCurrentFrame }
    procedure Sub_007ED6E4(Value: Integer);                                    { SetFrameWidth }
    procedure Sub_007ED6F4(Value: Integer);                                    { SetFrameHeight }
    procedure Sub_007ED704(Value: TSpriteFrameDimensions);                     { SetDimensions }
    procedure Sub_007ED714(const Value: AnsiString);                           { SetLibMaterialName }
    function Sub_007ED740: Integer;                                            { library material index }
    function Sub_007ED758: TOSWLibMaterial;                                    { library material (cached) }
    procedure Sub_007ED7B0(Value: Integer);                                    { SetInterval }
    procedure Sub_007ED7C0(Value: Single);                                     { SetFrameRate }
    function Sub_007ED80C: Single;                                             { GetFrameRate }
    procedure Sub_007ED83C;                                                    { create the uniforms }
    procedure Sub_007ED858;                                                    { free the uniforms }
  published
    property CurrentFrame: Integer read FCurrentFrame write Sub_007ED6C8;
    property StartFrame: Integer read FStartFrame write FStartFrame;
    property EndFrame: Integer read FEndFrame write FEndFrame;
    property FrameWidth: Integer read FFrameWidth write Sub_007ED6E4;
    property FrameHeight: Integer read FFrameHeight write Sub_007ED6F4;
    property LibMaterialName: AnsiString read FLibMaterialName write Sub_007ED714;
    property Frames: TSpriteAnimFrameList read FFrames;
    property Dimensions: TSpriteFrameDimensions read FDimensions write Sub_007ED704;
    property Interval: Integer read FInterval write Sub_007ED7B0;
    property Margins: TSpriteAnimMargins read FMargins;
    property ImageWidth: Integer read FImageWidth write FImageWidth;
    property ImageHeight: Integer read FImageHeight write FImageHeight;
    property Uniforms: TObject read FUniforms;
  published
    property FrameRate: Single read Sub_007ED80C write Sub_007ED7C0;
  end;

  TSpriteAnimationList = class(TOSWCollection)
  public
    constructor Create(AOwner: TPersistent); override;                         { 0x7ED868 }
    class function ItemsClass: TOSWCollectionItemClass; override;              { 0x7ED8A0 }
    function Sub_007ED8A8: TSpriteAnimation;                                   { add an animation }
  end;

  { the sprite animation mode (native TypeInfo 0x7EBE80, EnumUnitName OSWAnimatedSprite) }
  TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward);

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
    FField0103: Single; { 174 }
    FAxisAligned: Boolean; { 178 }
    FAxisAlignedX: Byte; { 179 }
    FAxisAlignedY: Byte; { 17A }
    FAxisAlignedToCamera: Boolean; { 17B }
    FField0123: TMatrix; { 17C }
    FAxisAlignedToCamDir: Byte; { 1BC }
    FAxisAlignedToCamRot: TAffineVector; { 1C0 }
    FField0122: TBaseVectorList; { 1CC TVectorList: AxisAlignedToCamAng }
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
    procedure Sub_007EF58C(Stream: TStream);                                   { write 'SpriteAnimations' }
    procedure Sub_007EF5E8(Stream: TStream);                                   { read 'SpriteAnimations' }
  protected
    procedure DefineProperties(Filer: TFiler); override;                       { 0x7EF538 }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x7EF518 }
  public
    constructor Create(AOwner: TComponent); override;                          { 0x7ED8B8 }
    destructor Destroy; override;                                              { 0x7EDB7C }
    procedure Assign(Source: TPersistent); override;                           { 0x7EDF78 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;      { 0x7EF13C DoProgress }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;             { 0x7EE0FC BuildList }
    procedure Sub_007EDBD0(Source: TOSWAnimatedSprite);                        { copy the parameters }
    function Sub_007EE008: Boolean;                                            { has a frame to draw }
    procedure Sub_007EF644;                                                    { NextFrame }
    function Sub_007EFA0C: TVectorList;                                        { AxisAlignedToCamAng list (created) }
    procedure Sub_007EFA3C;                                                    { free that list }
    property AnimationsAccess: TSpriteAnimationList read FAnimations;
  published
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
  published
    property Animations: TSpriteAnimationList read FAnimations;
  end;

  { the animated sprite effect of a scene object }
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
  public { t7: used by XParticleFX }
    FOnEndTimeState: String; { 20 }
    FOnFrameState: String; { 24 }
    FOnEndFrameState: String; { 28 }
    FOnStartFrameState: String; { 2C }
  private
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
    FShaderUniforms: TObject; { 4C TXDynamicUniforms }
    FField0591: Boolean; { 50 free on the next progress }
  public
    constructor Create(AOwner: TOSWCollection); override;                      { 0x7F1A00 }
    destructor Destroy; override;                                              { 0x7F1AE0 }
    procedure Assign(Source: TPersistent); override;                           { 0x7F1BF0 }
    procedure WriteToFiler(Writer: TWriter); override;                         { 0x7F0720 }
    procedure ReadFromFiler(Reader: TReader); override;                        { 0x7F0E10 }
    class function FriendlyName: AnsiString; override;                         { 0x7F1E8C }
    class function FriendlyDescription: AnsiString; override;                  { 0x7F1EBC }
    class function UniqueItem: Boolean; override;                              { 0x7F1EEC }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;      { 0x7F1D24 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;        { 0x7F1EF0 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;        { 0x7F254C }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;         { 0x7F2C48 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x7F3254 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;    { 0x7F3664 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;       { 0x7F379C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                { 0x7F39A4 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;                { 0x7F3FF8 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                 { 0x7F4714 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;             { 0x7F4D2C }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x7F5130 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override;   { 0x7F524C }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                 { 0x7F5474 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                 { 0x7F6CE0 SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x7F80EC Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x7F814C PostRender }
    function Sub_007F16C8(const S: AnsiString; var Name, Rest: AnsiString): Integer;  { split 'Name[i,j]' }
    procedure Sub_007F19D0(Value: TOSWAnimatedSpriteFXManager);                { SetManager }
    procedure Sub_007F1B20(Source: TOSWBAnimatedSpriteFX);                     { copy the parameters }
    function Sub_007F1C28: Boolean;                                            { owner animation matches }
    procedure Sub_007F8170(var rci: TRenderContextInfo);                       { load the model matrix }
    procedure Sub_007F825C(const AName: AnsiString; X, Y, Z, W: Single);       { set a shader uniform }
    procedure Sub_007F8300(const AName: AnsiString; var X, Y, Z, W: Single);   { get a shader uniform }
    procedure Sub_007F83B8;                                                    { free the shader uniforms }
    procedure Sub_007F83C8(Shader: TObject);                                   { create the shader uniforms }
    procedure Sub_007F8470(var rci: TRenderContextInfo; Shader: TObject);      { push the shader uniforms }
    property Sprite: TOSWAnimatedSprite read FSprite;
  published
    property Manager: TOSWAnimatedSpriteFXManager read FManager write Sub_007F19D0;
  end;

const
  { 0x8FA5F0, 0x8FA5F8, 0x8FA610 }
  cSpriteFrameDimensionsNames: array[0..1] of AnsiString = ('sfdAuto', 'sfdManual');
  cSpriteAnimationModeNames: array[0..5] of AnsiString = ('samNone', 'samPlayOnce', 'samLoop',
    'samBounceForward', 'samBounceBackward', 'samLoopBackward');
  cAnimatedSpriteFXSortingNames: array[0..2] of AnsiString = ('assBackward', 'assForward', 'assMaterial');

function Sub_007F866C(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAnimatedSpriteFX;  { get or create }
function Sub_007F86F8(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;   { get or create }
function Sub_007F8710(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;   { find }

implementation

uses
  D7StrFloat, OSWOpenGL, OSWState, OSWCrossPlatform, OSWUtils, XLightShader, XParticleFX, XGameObject, XProject,
  XSpacePartition, XLODProxyActor, XDateTimeManager, XRenderer, XShadowMap;

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

function Sub_007F866C(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAnimatedSpriteFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBAnimatedSpriteFX);
    if I >= 0 then
      Result := TOSWBAnimatedSpriteFX(Effects.Items[I])
    else
      Result := TOSWBAnimatedSpriteFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBAnimatedSpriteFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBAnimatedSpriteFX
    else
    begin
      Result := TOSWBAnimatedSpriteFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

function Sub_007F86F8(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;
begin
  Result := Sub_007F866C(Obj.Effects, Name);
end;

function Sub_007F8710(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAnimatedSpriteFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBAnimatedSpriteFX);
    if I >= 0 then
      Result := TOSWBAnimatedSpriteFX(Obj.Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBAnimatedSpriteFX);
    if I >= 0 then
      Result := Obj.Effects.Items[I] as TOSWBAnimatedSpriteFX
    else
      Result := nil;
  end;
end;

{ the uniform list of a custom shader (TXCustomShader 0x859E08 / 0x859E50 / 0x859E74) }
function ShaderUniformIndex(Shader: TXCustomShader; const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Shader.FUniforms.Count - 1 do
    if SameText(TXShaderUniform(Shader.FUniforms.Sub_0089DF30(I)).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

function ShaderUniform(Shader: TXCustomShader; Index: Integer): TXShaderUniform;
begin
  if (Index >= 0) and (Index < Shader.FUniforms.Count) then
    Result := TXShaderUniform(Shader.FUniforms.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ the shader library of the game renderer (TXProject.GetRender.FRenderTree.FShadowMap.FLightShader) }
function GameLightShader: TXLightShader;
begin
  Result := GProject.GetRender.FRenderTree.FShadowMap.FLightShader;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TSpriteAnimFrame                                                                                          }
{ ---------------------------------------------------------------------------------------------------------- }

procedure TSpriteAnimFrame.Sub_007ECF1C;
var
  C: TOSWCollection;
begin
  C := Owner;
  if (C <> nil) and (C.Owner <> nil) and (C.Owner is TSpriteAnimation) then
    TSpriteAnimation(C.Owner).Sub_007ED6C4;
end;

procedure TSpriteAnimFrame.Assign(Source: TPersistent);
begin
  if Source is TSpriteAnimFrame then
  begin
    dep_007ED094(TSpriteAnimFrame(Source).FOffsetX);
    dep_007ED0A4(TSpriteAnimFrame(Source).FOffsetY);
    dep_007ED0B4(TSpriteAnimFrame(Source).FWidth);
    dep_007ED0C4(TSpriteAnimFrame(Source).FHeight);
  end;
  inherited Assign(Source);
end;

class function TSpriteAnimFrame.FriendlyName: AnsiString;
begin
  Result := 'Frame';
end;

class function TSpriteAnimFrame.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite Animation Frame';
end;

procedure TSpriteAnimFrame.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FOffsetX);
  Writer.WriteInteger(FOffsetY);
  Writer.WriteInteger(FWidth);
  Writer.WriteInteger(FHeight);
end;

procedure TSpriteAnimFrame.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  dep_007ED094(Reader.ReadInteger);
  dep_007ED0A4(Reader.ReadInteger);
  dep_007ED0B4(Reader.ReadInteger);
  dep_007ED0C4(Reader.ReadInteger);
end;

procedure TSpriteAnimFrame.dep_007ED094(Value: Integer);
begin
  if Value <> FOffsetX then begin FOffsetX := Value; Sub_007ECF1C; end;
end;

procedure TSpriteAnimFrame.dep_007ED0A4(Value: Integer);
begin
  if Value <> FOffsetY then begin FOffsetY := Value; Sub_007ECF1C; end;
end;

procedure TSpriteAnimFrame.dep_007ED0B4(Value: Integer);
begin
  if Value <> FWidth then begin FWidth := Value; Sub_007ECF1C; end;
end;

procedure TSpriteAnimFrame.dep_007ED0C4(Value: Integer);
begin
  if Value <> FHeight then begin FHeight := Value; Sub_007ECF1C; end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TSpriteAnimFrameList                                                                                      }
{ ---------------------------------------------------------------------------------------------------------- }

constructor TSpriteAnimFrameList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

class function TSpriteAnimFrameList.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TSpriteAnimFrame;
end;

function TSpriteAnimFrameList.Sub_007ED114: TSpriteAnimFrame;
begin
  Result := TSpriteAnimFrame.Create(Self);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TSpriteAnimMargins                                                                                        }
{ ---------------------------------------------------------------------------------------------------------- }

constructor TSpriteAnimMargins.Create(AOwner: TOSWCollectionItem);
begin
  inherited Create;
  FOwner := AOwner;
end;

procedure TSpriteAnimMargins.Assign(Source: TPersistent);
begin
  if Source is TSpriteAnimMargins then
  begin
    FLeft := TSpriteAnimMargins(Source).FLeft;
    FTop := TSpriteAnimMargins(Source).FTop;
    FRight := TSpriteAnimMargins(Source).FRight;
    FBottom := TSpriteAnimMargins(Source).FBottom;
    Sub_007ED1DC;
  end;
end;

procedure TSpriteAnimMargins.Sub_007ED1DC;
begin
  if FOwner <> nil then
    TSpriteAnimation(FOwner).Sub_007ED6C4;
end;

procedure TSpriteAnimMargins.dep_007ED19C(Value: Integer);
begin
  if Value <> FLeft then begin FLeft := Value; Sub_007ED1DC; end;
end;

procedure TSpriteAnimMargins.dep_007ED1AC(Value: Integer);
begin
  if Value <> FTop then begin FTop := Value; Sub_007ED1DC; end;
end;

procedure TSpriteAnimMargins.dep_007ED1BC(Value: Integer);
begin
  if Value <> FRight then begin FRight := Value; Sub_007ED1DC; end;
end;

procedure TSpriteAnimMargins.dep_007ED1CC(Value: Integer);
begin
  if Value <> FBottom then begin FBottom := Value; Sub_007ED1DC; end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TSpriteAnimation                                                                                          }
{ ---------------------------------------------------------------------------------------------------------- }

constructor TSpriteAnimation.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FFrames := TSpriteAnimFrameList.Create(Self);
  FMargins := TSpriteAnimMargins.Create(Self);
  FUniforms := nil;
end;

destructor TSpriteAnimation.Destroy;
begin
  FFrames.Free;
  FMargins.Free;
  Sub_007ED858;
  inherited Destroy;
end;

procedure TSpriteAnimation.Assign(Source: TPersistent);
var
  S: TSpriteAnimation;
begin
  if Source is TSpriteAnimation then
  begin
    S := TSpriteAnimation(Source);
    Sub_007ED714(S.FLibMaterialName);
    FFrames.Assign(S.FFrames);
    FStartFrame := S.FStartFrame;
    FEndFrame := S.FEndFrame;
    Sub_007ED6C8(S.FCurrentFrame);
    Sub_007ED6E4(S.FFrameWidth);
    Sub_007ED6F4(S.FFrameHeight);
    Sub_007ED7B0(S.FInterval);
    Sub_007ED704(S.FDimensions);
    FImageWidth := S.FImageWidth;
    FImageHeight := S.FImageHeight;
    FMargins.Assign(S.FMargins);
    Sub_007ED858;
    if S.FUniforms <> nil then
    begin
      Sub_007ED83C;
      TXDynamicUniforms(FUniforms).Sub_00858E88(TXDynamicUniforms(S.FUniforms));
    end;
  end;
  inherited Assign(Source);
end;

function TSpriteAnimation.Sub_007ED338: TOSWMaterialLibrary;
var
  L: TOSWCollection;
begin
  L := Owner;
  if not (L is TSpriteAnimationList) then
    Result := nil
  else if not (L.Owner is TOSWAnimatedSprite) then
    Result := nil
  else
    Result := TOSWAnimatedSprite(L.Owner).FMaterialLibrary;
end;

class function TSpriteAnimation.FriendlyName: AnsiString;
begin
  Result := 'Animation';
end;

class function TSpriteAnimation.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite Animation';
end;

procedure TSpriteAnimation.Sub_007ED3D0(Writer: TWriter);
var
  I: Integer;
  U: TXDynamicUniforms;
begin
  U := TXDynamicUniforms(FUniforms);
  if U = nil then
    Writer.WriteInteger(0)
  else
  begin
    Writer.WriteInteger(U.Sub_00859110);
    for I := 0 to U.Sub_00859110 - 1 do
    begin
      Writer.WriteInteger(U.Sub_008590E0(I).FIndex);
      Writer.Write(U.Sub_008590E0(I).FValue, $40);
    end;
  end;
end;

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
  Sub_007ED3D0(Writer);
end;

procedure TSpriteAnimation.Sub_007ED510(Reader: TReader);
var
  N, I: Integer;
  R: TXDynamicUniform;
begin
  Sub_007ED858;
  N := Reader.ReadInteger;
  if N > 0 then
  begin
    Sub_007ED83C;
    for I := 0 to N - 1 do
    begin
      R := TXDynamicUniforms(FUniforms).Sub_008590EC;
      R.FIndex := Reader.ReadInteger;
      Reader.Read(R.FValue, $40);
    end;
  end;
end;

procedure TSpriteAnimation.ReadFromFiler(Reader: TReader);
var
  Version: Integer;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  FFrames.ReadFromFiler(Reader);
  FLibMaterialName := Reader.ReadString;
  Sub_007ED6C8(Reader.ReadInteger);
  FStartFrame := Reader.ReadInteger;
  FEndFrame := Reader.ReadInteger;
  Sub_007ED6E4(Reader.ReadInteger);
  Sub_007ED6F4(Reader.ReadInteger);
  Sub_007ED704(TSpriteFrameDimensions(Byte(Reader.ReadInteger)));
  if Version >= 1 then
    Sub_007ED7B0(Reader.ReadInteger);
  if Version >= 2 then
  begin
    FMargins.dep_007ED19C(Reader.ReadInteger);
    FMargins.dep_007ED1AC(Reader.ReadInteger);
    FMargins.dep_007ED1BC(Reader.ReadInteger);
    FMargins.dep_007ED1CC(Reader.ReadInteger);
    FImageWidth := Reader.ReadInteger;
    FImageHeight := Reader.ReadInteger;
  end;
  if Version >= 3 then
    Sub_007ED510(Reader);
end;

procedure TSpriteAnimation.Sub_007ED6C4;
begin
end;

procedure TSpriteAnimation.Sub_007ED6C8(Value: Integer);
begin
  if Value <> FCurrentFrame then
  begin
    FCurrentFrame := Value;
    if FCurrentFrame < 0 then
      FCurrentFrame := -1;
    Sub_007ED6C4;
  end;
end;

procedure TSpriteAnimation.Sub_007ED6E4(Value: Integer);
begin
  if Value <> FFrameWidth then begin FFrameWidth := Value; Sub_007ED6C4; end;
end;

procedure TSpriteAnimation.Sub_007ED6F4(Value: Integer);
begin
  if Value <> FFrameHeight then begin FFrameHeight := Value; Sub_007ED6C4; end;
end;

procedure TSpriteAnimation.Sub_007ED704(Value: TSpriteFrameDimensions);
begin
  if Value <> FDimensions then begin FDimensions := Value; Sub_007ED6C4; end;
end;

procedure TSpriteAnimation.Sub_007ED714(const Value: AnsiString);
begin
  if Value <> FLibMaterialName then
  begin
    FLibMaterialName := Value;
    FLibMaterialIndex := -1;
    FLibMaterialCached := nil;
  end;
end;

function TSpriteAnimation.Sub_007ED740: Integer;
begin
  if Sub_007ED758 <> nil then
    Result := FLibMaterialIndex
  else
    Result := -1;
end;

function TSpriteAnimation.Sub_007ED758: TOSWLibMaterial;
var
  L: TOSWCollection;
  O: TPersistent;
  ML: TOSWMaterialLibrary;
begin
  Result := nil;
  if FLibMaterialName = '' then Exit;
  if FLibMaterialCached = nil then
  begin
    L := Owner;
    if L <> nil then
    begin
      O := L.Owner;
      if (O <> nil) and (O is TOSWAnimatedSprite) then
      begin
        ML := TOSWAnimatedSprite(O).FMaterialLibrary;
        if ML <> nil then
          ML.FMaterials.Sub_004F0CBC(FLibMaterialName, FLibMaterialIndex, FLibMaterialCached);
      end;
    end;
  end;
  Result := FLibMaterialCached;
end;

procedure TSpriteAnimation.Sub_007ED7B0(Value: Integer);
begin
  if Value <> FInterval then begin FInterval := Value; Sub_007ED6C4; end;
end;

procedure TSpriteAnimation.Sub_007ED7C0(Value: Single);
begin
  if Value > 0 then
    Sub_007ED7B0(Sub_004A6A5C(1000 / Value))
  else
    Sub_007ED7B0(0);
end;

function TSpriteAnimation.Sub_007ED80C: Single;
begin
  if FInterval > 0 then
    Result := 1000 / FInterval
  else
    Result := 0;
end;

procedure TSpriteAnimation.Sub_007ED83C;
begin
  if FUniforms = nil then
    FUniforms := TXDynamicUniforms.Create;
end;

procedure TSpriteAnimation.Sub_007ED858;
begin
  if FUniforms <> nil then
    Sub_0089151C(FUniforms);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TSpriteAnimationList                                                                                      }
{ ---------------------------------------------------------------------------------------------------------- }

constructor TSpriteAnimationList.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

class function TSpriteAnimationList.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TSpriteAnimation;
end;

function TSpriteAnimationList.Sub_007ED8A8: TSpriteAnimation;
begin
  Result := TSpriteAnimation.Create(Self);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWAnimatedSprite                                                                                        }
{ ---------------------------------------------------------------------------------------------------------- }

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
  FStartColor := TOSWColor.Create(Self, clrWhite);
  FStartTime := 0;
  FLifeColor := TOSWColor.Create(Self, clrWhite);
  FLifeTime := 0;
  FEndColor := TOSWColor.Create(Self, clrWhite);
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
  FField0103 := 1;
  FAxisAligned := False;
  FAxisAlignedX := 0;
  FAxisAlignedY := 1;
  FAxisAlignedToCamera := True;
  FField0123 := IdentityHmgMatrix;
  FAxisAlignedToCamDir := 0;
  FAxisAlignedToCamRot := YVector;
  FField0122 := nil;
  FAxisAlignedToCamEul := -1;
  FPolygonOffsetFactor := 0;
  FPolygonOffsetUnits := 0;
end;

destructor TOSWAnimatedSprite.Destroy;
begin
  FAnimations.Free;
  FStartColor.Free;
  FLifeColor.Free;
  FEndColor.Free;
  inherited Destroy;
end;

procedure TOSWAnimatedSprite.Sub_007EDBD0(Source: TOSWAnimatedSprite);
var
  S: TOSWAnimatedSprite;
begin
  if not (Source is TOSWAnimatedSprite) then Exit;
  S := Source;
  FAnimations.Assign(S.FAnimations);
  dep_007EF830(S.FAnimationIndex);
  dep_007EF780(S.FInterval);
  dep_007EF89C(S.FAnimationMode);
  dep_007EF91C(S.FPixelRatio);
  dep_007EF930(S.FRotation);
  dep_007EF950(S.FMirrorU);
  dep_007EF960(S.FMirrorV);
  FCurrentFrameDelta := S.FCurrentFrameDelta;
  FNoZWrite := S.FNoZWrite;
  FNoZTest := S.FNoZTest;
  FUseLifeColor := S.FUseLifeColor;
  dep_007EF80C(S.FStartColor);
  FStartTime := S.FStartTime;
  dep_007EF818(S.FLifeColor);
  FLifeTime := S.FLifeTime;
  dep_007EF824(S.FEndColor);
  FEndTime := S.FEndTime;
  FBirthTime := S.FBirthTime;
  FCurrTime := S.FCurrTime;
  FTimeLoop := S.FTimeLoop;
  FTimeLoopBackward := S.FTimeLoopBackward;
  FTimeBounceBackward := S.FTimeBounceBackward;
  FStartPower := S.FStartPower;
  FEndPower := S.FEndPower;
  FTurn := S.FTurn;
  FLerpScale := S.FLerpScale;
  FLerpRotation := S.FLerpRotation;
  FStartScale := S.FStartScale;
  FStartRotation := S.FStartRotation;
  FEndScale := S.FEndScale;
  FEndRotation := S.FEndRotation;
  FSleepTime := S.FSleepTime;
  FStartPosition := S.FStartPosition;
  FEndPosition := S.FEndPosition;
  FLerpPosition := S.FLerpPosition;
  FLerpAround := S.FLerpAround;
  FTurnTime := S.FTurnTime;
  FTurnDelta := S.FTurnDelta;
  FAlphaStartFactor := S.FAlphaStartFactor;
  FAlphaEndFactor := S.FAlphaEndFactor;
  FAlphaTime := S.FAlphaTime;
  FAlphaDelta := S.FAlphaDelta;
  FAlphaPower := S.FAlphaPower;
  FAlphaReset := S.FAlphaReset;
  FAlphaDisabled := S.FAlphaDisabled;
  FAlphaInvisible := S.FAlphaInvisible;
  FEnabled := S.FEnabled;
  FAxisAligned := S.FAxisAligned;
  FAxisAlignedX := S.FAxisAlignedX;
  FAxisAlignedY := S.FAxisAlignedY;
  FAxisAlignedToCamera := S.FAxisAlignedToCamera;
  FField0123 := S.FField0123;
  FAxisAlignedToCamDir := S.FAxisAlignedToCamDir;
  FAxisAlignedToCamRot := S.FAxisAlignedToCamRot;
  if S.FField0122 = nil then
    Sub_007EFA3C
  else
  begin
    Sub_007EFA0C;
    FField0122.Assign(S.FField0122);
  end;
  FAxisAlignedToCamEul := S.FAxisAlignedToCamEul;
  FPolygonOffsetFactor := S.FPolygonOffsetFactor;
  FPolygonOffsetUnits := S.FPolygonOffsetUnits;
  Position.Assign(S.Position);
  Scale.Assign(S.Scale);
  Direction.Assign(S.Direction);
  Up.Assign(S.Up);
  SetVisible(S.Visible);
end;

procedure TOSWAnimatedSprite.Assign(Source: TPersistent);
begin
  if Source is TOSWAnimatedSprite then
  begin
    Sub_007EDBD0(TOSWAnimatedSprite(Source));
    FOnFrameChanged := TOSWAnimatedSprite(Source).FOnFrameChanged;
    FOnEndFrameReached := TOSWAnimatedSprite(Source).FOnEndFrameReached;
    FOnStartFrameReached := TOSWAnimatedSprite(Source).FOnStartFrameReached;
    FOnEndTimeReached := TOSWAnimatedSprite(Source).FOnEndTimeReached;
  end;
  inherited Assign(Source);
end;

function TOSWAnimatedSprite.Sub_007EE008: Boolean;
begin
  Result := Visible and (FAnimationIndex >= 0) and (FAnimations.Count > FAnimationIndex) and
    (TSpriteAnimation(Sub_004C49A8(FAnimations, FAnimationIndex)).FCurrentFrame >= 0);
end;

{ 0x7EE0FC BuildList: one quad of the current animation frame; the nested routine 0x7EE04C maps an angle through
  the AxisAlignedToCamAng ranges (x..y -> lerp z..w) }
procedure TOSWAnimatedSprite.Sub_004C9A0C(var rci: TRenderContextInfo);

  function MapAngle(Angle: Single): Single;
  var
    I: Integer;
    V: TVector;
    F: Single;
  begin
    Result := Angle;
    if FField0122 = nil then
      Exit;
    for I := 0 to FField0122.Count - 1 do
    begin
      V := TVectorList(FField0122).Sub_004AA220(I);
      if (Result >= V[0]) and (Result < V[1]) then
      begin
        if V[1] = V[0] then
          F := 1
        else
          F := (Result - V[0]) / (V[1] - V[0]);
        Result := Sub_004A2B6C(V[2], V[3], F);
        Exit;
      end;
    end;
  end;

var
  Anim: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
  LibMat: TOSWLibMaterial;
  HalfW, HalfH, U0, V0, U1, V1, Rot, Angle, T, A, Tmp: Single;
  W, H, X0, Y0, X1, Y1, Cols: Integer;
  Color, OldColor: TVector;
  MV, M: TMatrix;
  VX, VY, P1, P2, P3, P4, N, RelStart, RelEnd, Pos, D, Dir: TAffineVector;
  Eul: TAffineVector;
  OldFactor, OldUnits: Single;
  OldOffsetFill, OldDepthTest, OldDepthWrite: Boolean;
begin
  if (FAnimationIndex < 0) or (FAnimationIndex >= FAnimations.Count) then
    Exit;
  Anim := TSpriteAnimation(Sub_004C49A8(FAnimations, FAnimationIndex));
  if Anim.FCurrentFrame < 0 then
    Exit;
  if (Anim.FDimensions = sfdManual) and (Anim.FFrames.Count > Anim.FCurrentFrame) then
    Frame := TSpriteAnimFrame(Sub_004C49A8(Anim.FFrames, Anim.FCurrentFrame))
  else
    Frame := nil;
  if not (((Anim.FCurrentFrame <= Anim.FEndFrame) and (Anim.FCurrentFrame >= Anim.FStartFrame) and
    (Anim.FDimensions = sfdAuto)) or (Frame <> nil)) then
    Exit;
  LibMat := Anim.Sub_007ED758;
  HalfH := 0.5;
  HalfW := 0.5;
  U0 := 0;
  V0 := 0;
  U1 := 0;
  V1 := 0;
  Rot := FRotation;
  Angle := 0;
  if LibMat <> nil then
  begin
    W := LibMat.FMaterial.Texture.FImage.GetWidth;
    H := LibMat.FMaterial.Texture.FImage.GetHeight;
    if W = 0 then
      W := Anim.FImageWidth;
    if H = 0 then
      H := Anim.FImageHeight;
    if Anim.FDimensions = sfdManual then
    begin
      X0 := Frame.FOffsetX;
      Y0 := Frame.FOffsetY;
      X1 := Frame.FWidth + X0 - 1;
      Y1 := Frame.FHeight + Y0 - 1;
    end
    else
    begin
      if (W > 0) and (Anim.FFrameWidth > 0) and (H > 0) and (Anim.FFrameHeight > 0) then
      begin
        Cols := W div Anim.FFrameWidth;
        X0 := (Anim.FCurrentFrame mod Cols) * Anim.FFrameWidth;
        Y0 := (Anim.FCurrentFrame div Cols) * Anim.FFrameHeight;
      end
      else
      begin
        X0 := 0;
        Y0 := 0;
      end;
      X1 := X0 + Anim.FFrameWidth - 1;
      Y1 := Anim.FFrameHeight + Y0 - 1;
      Inc(X0, Anim.FMargins.FLeft);
      Inc(Y0, Anim.FMargins.FTop);
      Dec(X1, Anim.FMargins.FRight);
      Dec(Y1, Anim.FMargins.FBottom);
    end;
    if (W > 0) and (H > 0) and (X0 <> X1) and (Y0 <> Y1) then
    begin
      U0 := X0 / W;
      V0 := 1 - Y1 / H;
      U1 := X1 / W;
      V1 := 1 - Y0 / H;
      HalfW := (X1 - X0) * 0.5 / FPixelRatio;
      HalfH := (Y1 - Y0) * 0.5 / FPixelRatio;
    end;
  end;
  if FUseLifeColor then
    Color := FLifeColor.FColor
  else if LibMat <> nil then
    Color := LibMat.FMaterial.FFrontProperties.FDiffuse.FColor;
  if FLerpPosition then
  begin
    Sub_004A2504(FStartPosition, Position.AsAffineVector, RelStart);
    Sub_004A2504(FEndPosition, Position.AsAffineVector, RelEnd);
    Pos := NullVector;
  end;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    Color := Sub_004A2DB0(FStartColor.FColor, Color, T);
    if FLerpScale and (FStartScale <> 1) then
    begin
      HalfW := Sub_004A2B6C(HalfW * FStartScale, HalfW, T);
      HalfH := Sub_004A2B6C(HalfH * FStartScale, HalfH, T);
    end;
    if FLerpRotation and (FStartRotation <> Rot) then
      Rot := Sub_004A2B6C(FStartRotation, Rot, T);
    if FLerpPosition then
      Pos := Sub_004A2C00(RelStart, Pos, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    Color := Sub_004A2DB0(Color, FEndColor.FColor, T);
    if FLerpScale and (FEndScale <> 1) then
    begin
      HalfW := Sub_004A2B6C(HalfW, HalfW * FEndScale, T);
      HalfH := Sub_004A2B6C(HalfH, HalfH * FEndScale, T);
    end;
    if FLerpRotation and (FEndRotation <> Rot) then
      Rot := Sub_004A2B6C(Rot, FEndRotation, T);
    if FLerpPosition then
      Pos := Sub_004A2C00(Pos, RelEnd, T);
  end;
  if FAlphaTime > 0 then
  begin
    A := Sub_004A2B6C(FAlphaStartFactor, FAlphaEndFactor,
      Sub_004A6410(Sub_004A6E64(FAlphaDelta, 0, 1), FAlphaPower));
    Color[3] := Color[3] * A;
  end;
  Color[3] := Color[3] * FField0103;
  glGetFloatv(GL_MODELVIEW_MATRIX, @MV);
  if FAxisAligned then
  begin
    VX := NullVector;
    VY := NullVector;
    VX[FAxisAlignedX] := -HalfH * Scale.FCoords[1];
    VX[FAxisAlignedY] := -HalfW * Scale.FCoords[2];
    VY[FAxisAlignedX] := HalfH * Scale.FCoords[1];
    VY[FAxisAlignedY] := HalfW * Scale.FCoords[2];
    Sub_004A3648(VX, Scale.AsAffineVector);
    Sub_004A3648(VY, Scale.AsAffineVector);
    if FAxisAlignedToCamera then
    begin
      if FAxisAlignedToCamEul >= 0 then
      begin
        if Parent = nil then
          M := FField0123
        else
          M := Sub_004CA154^;
        Sub_004A5048(M);
        Sub_004A70FC(M, Eul, TEulerOrder(Byte(FAxisAlignedToCamEul)));
        Angle := MapAngle(Sub_004A6520(Eul[FAxisAlignedToCamDir]));
      end
      else
      begin
        Sub_004A2520(PAffineVector(@rci.cameraPosition)^, Sub_004A215C(FField0123[3]), D);
        if Parent = nil then
          Dir := Sub_004A215C(Sub_004A34A0(FField0123[FAxisAlignedToCamDir]))
        else
          Dir := Sub_004A215C(Sub_004A34A0(Sub_004CA154^[FAxisAlignedToCamDir]));
        if Sub_004A3858(D, NullVector) then
          D := Dir;
        Angle := Sub_004A6520(Sub_004A67B8(Sub_004A6E64(Sub_004A3528(D, Dir), -1, 1)));
        Angle := MapAngle(Angle);
      end;
    end;
  end
  else
  begin
    VX[0] := MV[0][0];
    VY[0] := MV[0][1];
    VX[1] := MV[1][0];
    VY[1] := MV[1][1];
    VX[2] := MV[2][0];
    VY[2] := MV[2][1];
    Sub_004A35D4(VX, Sub_004A31FC(VX) * HalfW);
    Sub_004A35D4(VY, Sub_004A31FC(VY) * HalfH);
  end;
  if FMirrorU then
  begin
    Tmp := U0;
    U0 := U1;
    U1 := Tmp;
  end;
  if FMirrorV then
  begin
    Tmp := V0;
    V0 := V1;
    V1 := Tmp;
  end;
  if (LibMat <> nil) and not rci.ignoreMaterials then
  begin
    LibMat.Sub_004F00DC(rci);
    if 2 in rci.GLStates.SpecialTags then
      LibMat.FShaderTexEx.Sub_004EEC6C(rci);
  end;
  if FNoZWrite then
  begin
    OldDepthWrite := rci.GLStates.DepthWriteMask;
    rci.GLStates.Sub_0088FAF8(False);
  end;
  if FNoZTest then
  begin
    OldDepthTest := stDepthTest in rci.GLStates.States;
    rci.GLStates.Sub_0088F148(stDepthTest);
  end;
  glGetFloatv(GL_CURRENT_COLOR, @OldColor);
  if stLighting in rci.GLStates.States then
  begin
    { 0x7EEC6C: the front face only (the state cache indexes its colours by Face - GL_FRONT) }
    rci.GLStates.Sub_0088F650(GL_FRONT, Color);
    rci.GLStates.Sub_0088F5C0(GL_FRONT, Color);
  end
  else
    glColor4fv(@Color);
  if (Rot <> 0) or (Angle <> 0) or FLerpPosition then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
  end;
  if FLerpAround then
  begin
    if Rot <> 0 then
      glRotatef(Rot, MV[0][2], MV[1][2], MV[2][2]);
    if FLerpPosition then
      glTranslatef(Pos[0], Pos[1], Pos[2]);
  end
  else
  begin
    if FLerpPosition then
      glTranslatef(Pos[0], Pos[1], Pos[2]);
    if Rot <> 0 then
      glRotatef(Rot, MV[0][2], MV[1][2], MV[2][2]);
  end;
  if Angle <> 0 then
    glRotatef(Angle, FAxisAlignedToCamRot[0], FAxisAlignedToCamRot[1], FAxisAlignedToCamRot[2]);
  if FAxisAligned then
  begin
    Sub_004A2144(P1, VX[0], VY[1], VY[2]);
    Sub_004A2144(P2, VX[0], VX[1], VX[2]);
    Sub_004A2144(P3, VY[0], VX[1], VX[2]);
    Sub_004A2144(P4, VY[0], VY[1], VY[2]);
  end
  else
  begin
    Sub_004A2144(P1, VX[0] + VY[0], VX[1] + VY[1], VX[2] + VY[2]);
    Sub_004A2144(P2, -VX[0] + VY[0], -VX[1] + VY[1], -VX[2] + VY[2]);
    Sub_004A2144(P3, -VX[0] - VY[0], -VX[1] - VY[1], -VX[2] - VY[2]);
    Sub_004A2144(P4, VX[0] - VY[0], VX[1] - VY[1], VX[2] - VY[2]);
  end;
  Sub_004A569C(P1, P2, P3, N);
  if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
  begin
    OldFactor := rci.GLStates.PolygonOffsetFactor;
    OldUnits := rci.GLStates.PolygonOffsetUnits;
    OldOffsetFill := stPolygonOffsetFill in rci.GLStates.States;
    rci.GLStates.Sub_0088EF90(stPolygonOffsetFill);
    rci.GLStates.Sub_0088FC48(FPolygonOffsetFactor, FPolygonOffsetUnits);
  end;
  glBegin(GL_QUADS);
  glTexCoord2f(U1, V1);
  glNormal3fv(@N);
  glVertex3fv(@P1);
  glTexCoord2f(U0, V1);
  glNormal3fv(@N);
  glVertex3fv(@P2);
  glTexCoord2f(U0, V0);
  glNormal3fv(@N);
  glVertex3fv(@P3);
  glTexCoord2f(U1, V0);
  glNormal3fv(@N);
  glVertex3fv(@P4);
  glEnd;
  if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
  begin
    rci.GLStates.Sub_0088FC48(OldFactor, OldUnits);
    rci.GLStates.Sub_0088F0E0(stPolygonOffsetFill, OldOffsetFill);
  end;
  if (Rot <> 0) or (Angle <> 0) or FLerpPosition then
    glPopMatrix;
  glColor4fv(@OldColor);
  if FNoZTest then
    rci.GLStates.Sub_0088F0E0(stDepthTest, OldDepthTest);
  if FNoZWrite then
    rci.GLStates.Sub_0088FAF8(OldDepthWrite);
  if LibMat <> nil then
  begin
    if not rci.ignoreMaterials then
    begin
      if 2 in rci.GLStates.SpecialTags then
        LibMat.FShaderTexEx.Sub_004EECC8(rci);
      LibMat.Sub_004F025C(rci);
    end;
    glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
  end;
end;

procedure TOSWAnimatedSprite.Sub_00890850(const ProgressTime: TProgressTimes);
var
  N, I, Count: Integer;
  S: Double;
begin
  inherited Sub_00890850(ProgressTime);
  if not FEnabled or (FAnimationIndex = -1) then Exit;
  N := TSpriteAnimation(Sub_004C49A8(FAnimations, FAnimationIndex)).FInterval;
  if N = 0 then
    N := FInterval;
  if (FAnimationMode <> samNone) and (N > 0) then
  begin
    if (FBirthTime > 0) and not Visible then
    begin
      FBirthTime := FBirthTime - Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime;
      if FBirthTime < 0 then
      begin
        FCurrentFrameDelta := Abs(FBirthTime) * 1000 / N + FCurrentFrameDelta;
        FBirthTime := 0;
        SetVisible(True);
      end;
    end
    else
      FCurrentFrameDelta := Sub_00872CE4.GetCurrentIntervalFactor * (ProgressTime.deltaTime * 1000) / N +
        FCurrentFrameDelta;
    if FCurrentFrameDelta >= 1 then
    begin
      Count := Sub_004A6AA0(FCurrentFrameDelta);
      for I := 0 to Count - 1 do
      begin
        Sub_007EF644;
        FCurrentFrameDelta := FCurrentFrameDelta - 1;
      end;
    end;
  end;
  if not Visible then Exit;
  if FTurn <> 0 then
  begin
    if FTurnTime > 0 then
      FTurnDelta := ProgressTime.deltaTime / FTurnTime + FTurnDelta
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
    FAlphaDelta := ProgressTime.deltaTime / FAlphaTime + FAlphaDelta;
    if FAlphaDelta > 1 then
    begin
      if FAlphaReset then
      begin
        FAlphaTime := 0;
        FAlphaDelta := 0;
      end;
      if FAlphaEndFactor = 0 then
      begin
        if FAlphaInvisible and Visible then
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
      FBirthTime := (ProgressTime.newTime - FCurrTime) * 2 + FBirthTime;
      if FBirthTime > FCurrTime then
      begin
        FBirthTime := ProgressTime.newTime;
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
      FBirthTime := ProgressTime.newTime;
    S := FStartTime + FLifeTime + FEndTime + FBirthTime;
    if S + FSleepTime < ProgressTime.newTime then
    begin
      FCurrTime := ProgressTime.newTime;
      if Assigned(FOnEndTimeReached) then
        FOnEndTimeReached(Self);
      if FTimeLoop then
      begin
        if FTimeLoopBackward then
          FTimeBounceBackward := True
        else
        begin
          FTimeBounceBackward := False;
          FBirthTime := ProgressTime.newTime;
        end;
      end
      else
      begin
        FStartTime := 0;
        FLifeTime := 0;
        FEndTime := 0;
      end;
    end
    else if ProgressTime.newTime <= S then
      FCurrTime := ProgressTime.newTime;
  end;
end;

procedure TOSWAnimatedSprite.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMaterialLibrary) then
    FMaterialLibrary := nil;
  inherited Notification(AComponent, Operation);
end;

procedure TOSWAnimatedSprite.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('SpriteAnimations', Sub_007EF5E8, Sub_007EF58C, FAnimations.Count > 0);
end;

procedure TOSWAnimatedSprite.Sub_007EF58C(Stream: TStream);
var
  W: TWriter;
begin
  W := TWriter.Create(Stream, $4000);
  try
    FAnimations.WriteToFiler(W);
  finally
    W.Free;
  end;
end;

procedure TOSWAnimatedSprite.Sub_007EF5E8(Stream: TStream);
var
  R: TReader;
begin
  R := TReader.Create(Stream, $4000);
  try
    FAnimations.ReadFromFiler(R);
  finally
    R.Free;
  end;
end;

procedure TOSWAnimatedSprite.Sub_007EF644;
var
  CurrentFrame, StartFrame, EndFrame: Integer;
  Anim: TSpriteAnimation;
begin
  if (FAnimationIndex = -1) or (FAnimationIndex >= FAnimations.Count) then Exit;
  Anim := TSpriteAnimation(Sub_004C49A8(FAnimations, FAnimationIndex));
  CurrentFrame := Anim.FCurrentFrame;
  if Anim.FDimensions = sfdManual then
  begin
    StartFrame := 0;
    EndFrame := Anim.FFrames.Count - 1;
  end
  else
  begin
    StartFrame := Anim.FStartFrame;
    EndFrame := Anim.FEndFrame;
  end;
  case FAnimationMode of
    samPlayOnce, samLoop, samBounceForward:
      begin
        if (EndFrame = CurrentFrame) and Assigned(FOnEndFrameReached) then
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
      if EndFrame < CurrentFrame then dep_007EF89C(samNone);
    samLoop:
      if EndFrame < CurrentFrame then CurrentFrame := StartFrame;
    samBounceForward:
      if EndFrame = CurrentFrame then dep_007EF89C(samBounceBackward);
    samBounceBackward:
      if CurrentFrame = StartFrame then dep_007EF89C(samBounceForward);
    samLoopBackward:
      if CurrentFrame < StartFrame then CurrentFrame := EndFrame;
  end;
  Anim.Sub_007ED6C8(CurrentFrame);
end;

procedure TOSWAnimatedSprite.dep_007EF780(Value: Integer);
begin
  if Value <> FInterval then
    FInterval := Value;
end;

procedure TOSWAnimatedSprite.dep_007EF790(Value: Single);
begin
  if Value > 0 then
    dep_007EF780(Sub_004A6A5C(1000 / Value))
  else
    dep_007EF780(0);
end;

function TOSWAnimatedSprite.dep_007EF7DC: Single;
begin
  if FInterval > 0 then
    Result := 1000 / FInterval
  else
    Result := 0;
end;

procedure TOSWAnimatedSprite.dep_007EF80C(Value: TOSWColor);
begin
  FStartColor.Assign(Value);
end;

procedure TOSWAnimatedSprite.dep_007EF818(Value: TOSWColor);
begin
  FLifeColor.Assign(Value);
end;

procedure TOSWAnimatedSprite.dep_007EF824(Value: TOSWColor);
begin
  FEndColor.Assign(Value);
end;

procedure TOSWAnimatedSprite.dep_007EF830(Value: Integer);
var
  A: TSpriteAnimation;
begin
  if Value = FAnimationIndex then Exit;
  FAnimationIndex := Value;
  if FAnimationIndex < 0 then
    FAnimationIndex := -1;
  if (FAnimationIndex <> -1) and (FAnimationIndex < FAnimations.Count) then
  begin
    A := TSpriteAnimation(Sub_004C49A8(FAnimations, FAnimationIndex));
    case FAnimationMode of
      samNone, samPlayOnce, samLoop, samBounceForward: A.Sub_007ED6C8(A.FStartFrame);
      samBounceBackward, samLoopBackward: A.Sub_007ED6C8(A.FEndFrame);
    end;
  end;
end;

procedure TOSWAnimatedSprite.dep_007EF89C(Value: TSpriteAnimationMode);
begin
  if Value <> FAnimationMode then
    FAnimationMode := Value;
end;

procedure TOSWAnimatedSprite.dep_007EF8AC(Value: TOSWMaterialLibrary);
var
  I: Integer;
  A: TSpriteAnimation;
begin
  if FMaterialLibrary = Value then Exit;
  if FMaterialLibrary <> nil then
    Sub_00890844(FMaterialLibrary, Self);
  FMaterialLibrary := Value;
  if FMaterialLibrary <> nil then
    FMaterialLibrary.FreeNotification(Self);
  for I := 0 to FAnimations.Count - 1 do
  begin
    A := TSpriteAnimation(Sub_004C49A8(FAnimations, I));
    A.FLibMaterialIndex := -1;
    A.FLibMaterialCached := nil;
  end;
end;

procedure TOSWAnimatedSprite.dep_007EF91C(Value: Integer);
begin
  if (Value <> FPixelRatio) and (Value > 0) then
    FPixelRatio := Value;
end;

procedure TOSWAnimatedSprite.dep_007EF930(Value: Single);
begin
  if Value <> FRotation then
    FRotation := Value;
end;

procedure TOSWAnimatedSprite.dep_007EF950(Value: Boolean);
begin
  if Value <> FMirrorU then
    FMirrorU := Value;
end;

procedure TOSWAnimatedSprite.dep_007EF960(Value: Boolean);
begin
  if Value <> FMirrorV then
    FMirrorV := Value;
end;

function TOSWAnimatedSprite.dep_007EF970: TOSWLibMaterial;
var
  I: Integer;
begin
  I := FAnimationIndex;
  if (I <> -1) and (I < FAnimations.Count) then
    Result := TSpriteAnimation(Sub_004C49A8(FAnimations, I)).Sub_007ED758
  else
    Result := nil;
end;

function TOSWAnimatedSprite.dep_007EF9A4: Integer;
var
  I: Integer;
begin
  I := FAnimationIndex;
  if (I <> -1) and (I < FAnimations.Count) then
    Result := TSpriteAnimation(Sub_004C49A8(FAnimations, I)).Sub_007ED740
  else
    Result := -1;
end;

function TOSWAnimatedSprite.dep_007EF9DC: TSpriteAnimation;
var
  I: Integer;
begin
  I := FAnimationIndex;
  if (I <> -1) and (I < FAnimations.Count) then
    Result := TSpriteAnimation(Sub_004C49A8(FAnimations, I))
  else
    Result := nil;
end;

function TOSWAnimatedSprite.Sub_007EFA0C: TVectorList;
begin
  if FField0122 = nil then
  begin
    FField0122 := TVectorList.Create;
    FField0122.FClearReleasesMemory := False;
  end;
  Result := TVectorList(FField0122);
end;

procedure TOSWAnimatedSprite.Sub_007EFA3C;
begin
  if FField0122 <> nil then
    Sub_0089151C(FField0122);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWAnimatedSpriteFXManager                                                                               }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7EFA50: end of time of a client's sprite (Sender is the sprite, its TagObject the effect) }
procedure TOSWAnimatedSpriteFXManager.Sub_007EFA50(Sender: TObject);
var
  S: TOSWAnimatedSprite;
  FX: TOSWBAnimatedSpriteFX;
begin
  S := TOSWAnimatedSprite(Sender);
  if (S.TagObject = nil) or not (S.TagObject is TOSWBAnimatedSpriteFX) then Exit;
  FX := TOSWBAnimatedSpriteFX(S.TagObject);
  if (FX.FOnEndTimeState <> '') and (FX.Sub_004CC5C8 is TXGameObject) then
    TXGameObject(FX.Sub_004CC5C8).Sub_007CA310(FX.FOnEndTimeState);
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndTimeHide then
    S.SetVisible(False);
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndTimeDisable then
    S.FEnabled := False;
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndTimeFree then
    TOSWBAnimatedSpriteFX(S.TagObject).FField0591 := True
  else if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndTimeFreeOwner and (GProject <> nil) then
    GProject.GetSpacePartition.QueueFree(TOSWBAnimatedSpriteFX(S.TagObject).Sub_004CC5C8);
end;

{ 0x7EFB2C: frame changed }
procedure TOSWAnimatedSpriteFXManager.Sub_007EFB2C(Sender: TObject);
var
  S: TOSWAnimatedSprite;
  FX: TObject;
begin
  S := TOSWAnimatedSprite(Sender);
  FX := S.TagObject;
  if (FX <> nil) and (FX is TOSWBAnimatedSpriteFX) and (TOSWBAnimatedSpriteFX(FX).FOnFrameState <> '') and
    (TOSWBAnimatedSpriteFX(FX).Sub_004CC5C8 is TXGameObject) then
    TXGameObject(TOSWBAnimatedSpriteFX(S.TagObject).Sub_004CC5C8).Sub_007CA310(
      TOSWBAnimatedSpriteFX(S.TagObject).FOnFrameState);
end;

{ 0x7EFB88: end frame reached }
procedure TOSWAnimatedSpriteFXManager.Sub_007EFB88(Sender: TObject);
var
  S: TOSWAnimatedSprite;
  FX: TOSWBAnimatedSpriteFX;
begin
  S := TOSWAnimatedSprite(Sender);
  if (S.TagObject = nil) or not (S.TagObject is TOSWBAnimatedSpriteFX) then Exit;
  FX := TOSWBAnimatedSpriteFX(S.TagObject);
  if (FX.FOnEndFrameState <> '') and (FX.Sub_004CC5C8 is TXGameObject) then
    TXGameObject(FX.Sub_004CC5C8).Sub_007CA310(FX.FOnEndFrameState);
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndFrameHide then
    S.SetVisible(False);
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndFrameDisable then
    S.FEnabled := False;
  if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndFrameFree then
    TOSWBAnimatedSpriteFX(S.TagObject).FField0591 := True
  else if TOSWBAnimatedSpriteFX(S.TagObject).FOnEndFrameFreeOwner and (GProject <> nil) then
    GProject.GetSpacePartition.QueueFree(TOSWBAnimatedSpriteFX(S.TagObject).Sub_004CC5C8);
end;

{ 0x7EFC64: start frame reached }
procedure TOSWAnimatedSpriteFXManager.Sub_007EFC64(Sender: TObject);
var
  S: TOSWAnimatedSprite;
  FX: TObject;
begin
  S := TOSWAnimatedSprite(Sender);
  FX := S.TagObject;
  if (FX <> nil) and (FX is TOSWBAnimatedSpriteFX) and (TOSWBAnimatedSpriteFX(FX).FOnStartFrameState <> '') and
    (TOSWBAnimatedSpriteFX(FX).Sub_004CC5C8 is TXGameObject) then
    TXGameObject(TOSWBAnimatedSpriteFX(S.TagObject).Sub_004CC5C8).Sub_007CA310(
      TOSWBAnimatedSpriteFX(S.TagObject).FOnStartFrameState);
end;

procedure TOSWAnimatedSpriteFXManager.dep_007EFCC0(Value: TOSWAnimatedSpriteFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if Assigned(FRenderer) then
      FRenderer.Sub_007F8554(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.Sub_007F852C(Self);
  end;
end;

procedure TOSWAnimatedSpriteFXManager.Sub_007EFCEC(Client: TOSWBAnimatedSpriteFX);
var
  I: Integer;
  A: TSpriteAnimation;
begin
  if (Client = nil) or (FClients.Sub_0089DF38(Client) >= 0) then Exit;
  FClients.Sub_0089DD90(Client);
  Client.FManager := Self;
  Client.FSprite.dep_007EF8AC(FMaterialLibrary);
  for I := 0 to Client.FSprite.FAnimations.Count - 1 do
  begin
    A := TSpriteAnimation(Sub_004C49A8(Client.FSprite.FAnimations, I));
    A.Sub_007ED714(A.FLibMaterialName);
  end;
  Client.FSprite.FOnEndTimeReached := Sub_007EFA50;
  Client.FSprite.FOnFrameChanged := Sub_007EFB2C;
  Client.FSprite.FOnEndFrameReached := Sub_007EFB88;
  Client.FSprite.FOnStartFrameReached := Sub_007EFC64;
  Client.Sub_007F83B8;
end;

procedure TOSWAnimatedSpriteFXManager.Sub_007EFDB8(Client: TOSWBAnimatedSpriteFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Sub_0089E038(Client);
  Client.Sub_007F83B8;
end;

procedure TOSWAnimatedSpriteFXManager.Sub_007EFDD8;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I)).FManager := nil;
  FClients.Clear;
end;

procedure TOSWAnimatedSpriteFXManager.dep_007EFE0C(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABAC(Self);
  end;
end;

procedure TOSWAnimatedSpriteFXManager.dep_007EFE38(Value: TOSWMaterialLibrary);
var
  I, J: Integer;
  C: TOSWBAnimatedSpriteFX;
  A: TSpriteAnimation;
begin
  FMaterialLibrary := Value;
  for I := 0 to FClients.Count - 1 do
  begin
    C := TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I));
    C.FSprite.dep_007EF8AC(FMaterialLibrary);
    for J := 0 to C.FSprite.FAnimations.Count - 1 do
    begin
      A := TSpriteAnimation(Sub_004C49A8(C.FSprite.FAnimations, J));
      A.Sub_007ED714(A.FLibMaterialName);
    end;
  end;
end;

procedure TOSWAnimatedSpriteFXManager.dep_007EFEC8(Value: Integer);
var
  I: Integer;
begin
  if Value = FShaderID then Exit;
  FShaderID := Value;
  for I := 0 to FClients.Count - 1 do
    TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I)).Sub_007F83B8;
end;

procedure TOSWAnimatedSpriteFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      dep_007EFE0C(nil)
    else if AComponent = FRenderer then
      dep_007EFCC0(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

constructor TOSWAnimatedSpriteFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TPersistentObjectList.Create;
  FClients.OwnsItems := False;
  Sub_0089072C(Self);
  FCadencer := nil;
  FRenderer := nil;
  FManagerName := '';
  FMaterialLibrary := nil;
  FOnEndTimeReached := nil;
  FOnFrameChanged := nil;
  FOnEndFrameReached := nil;
  FOnStartFrameReached := nil;
  FSorting := assBackward;
  FMaterialLists := TPersistentObjectList.Create;
  FMaterialLists.OwnsItems := False;
  FShaderID := -2;
  FVisibilityCulling := False;
end;

destructor TOSWAnimatedSpriteFXManager.Destroy;
begin
  dep_007EFE0C(nil);
  dep_007EFCC0(nil);
  Sub_007EFDD8;
  Sub_00890768(Self);
  FClients.Free;
  FMaterialLists.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TOSWAnimatedSpriteFXManager.Assign(Source: TPersistent);
var
  S: TOSWAnimatedSpriteFXManager;
begin
  if not (Source is TOSWAnimatedSpriteFXManager) then Exit;
  S := TOSWAnimatedSpriteFXManager(Source);
  dep_007EFE0C(S.FCadencer);
  dep_007EFCC0(S.FRenderer);
  FManagerName := S.FManagerName;
  dep_007EFE38(S.FMaterialLibrary);
  FOnEndTimeReached := S.FOnEndTimeReached;
  FOnFrameChanged := S.FOnFrameChanged;
  FOnEndFrameReached := S.FOnEndFrameReached;
  FOnStartFrameReached := S.FOnStartFrameReached;
  FSorting := S.FSorting;
  dep_007EFEC8(S.FShaderID);
  FVisibilityCulling := S.FVisibilityCulling;
end;

procedure TOSWAnimatedSpriteFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

function TOSWAnimatedSpriteFXManager.Sub_007F00DC(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    FSorting := TAnimatedSpriteFXSorting(Byte(Sub_00895358(cAnimatedSpriteFXSortingNames,
      Node.Sub_00896BAC('Sorting', ''), Ord(FSorting))));
    dep_007EFEC8(Node.Sub_00896A8C('ShaderID', FShaderID));
    FVisibilityCulling := Node.Sub_008967B4('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;

function TOSWAnimatedSpriteFXManager.Sub_007F01BC(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.Sub_008971C4('Sorting', cAnimatedSpriteFXSortingNames[Ord(FSorting)]);
    Node.Sub_008970B0('ShaderID', FShaderID);
    Node.Sub_00896E90('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;

{ one client of 0x7F0244 }
procedure RenderAnimatedClient(C: TOSWBAnimatedSpriteFX; var rci: TRenderContextInfo; Shader: TObject);
begin
  C.Sub_007F8170(rci);
  C.Sub_007F8470(rci, Shader);
  C.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
end;

function ClientInView(M: TOSWAnimatedSpriteFXManager; C: TOSWBAnimatedSpriteFX;
  var rci: TRenderContextInfo): Boolean;
var
  P: TVector;
begin
  if not M.FVisibilityCulling then
  begin
    Result := True;
    Exit;
  end;
  P := C.Sub_004CC5C8.Sub_004CA428;
  Result := Sub_004A7E28(PAffineVector(@P)^, rci.rcci, 0);
end;

{ 0x7F0244 }
procedure TOSWAnimatedSpriteFXManager.Sub_007F0244(var rci: TRenderContextInfo);
var
  I, J, K: Integer;
  L: TPersistentObjectList;
  LS: TXLightShader;
  Shader: TXCustomShader;
  Applied: TXCustomShader;
  SavedShaderID: Integer;
  SavedTarget: Byte;
  SavedIgnore: Boolean;
  C: TOSWBAnimatedSpriteFX;
  Mat: TOSWLibMaterial;
begin
  if FClients.Count = 0 then Exit;
  if (Ord(FSorting) = 2) and (FMaterialLibrary <> nil) and
    (FMaterialLibrary.FMaterials.Count <> FMaterialLists.Count) then
  begin
    FMaterialLists.Clean;
    FMaterialLists.Sub_0089E0F0(FMaterialLibrary.FMaterials.Count);
    for I := 0 to FMaterialLists.Count - 1 do
    begin
      FMaterialLists.Sub_0089E030(I, TPersistentObjectList.Create);
      TPersistentObjectList(FMaterialLists.Sub_0089DF30(I)).OwnsItems := False;
    end;
  end;
  Shader := nil;
  Applied := nil;
  SavedShaderID := 0;
  SavedTarget := 0;
  if (FRenderer <> nil) and (FRenderer.FLightShader <> nil) and TXLightShader(FRenderer.FLightShader).F30 and
    TXLightShader(FRenderer.FLightShader).GetGLSLSupport then
  begin
    LS := TXLightShader(FRenderer.FLightShader);
    Shader := LS.Sub_0085AF74(FShaderID);
    if Shader <> nil then
    begin
      Applied := TXLightShader(FRenderer.FLightShader).GetAppliedShader;
      LS := TXLightShader(FRenderer.FLightShader);
      SavedShaderID := LS.FShaderID;
      SavedTarget := Byte(LS.FShaderTarget);
      if Applied <> nil then
        rci.GLStates.Sub_0088F244(LS, rci);
      TXLightShader(FRenderer.FLightShader).Sub_0085B184(FShaderID);
      rci.GLStates.Sub_0088F1B8(FRenderer.FLightShader, rci, Self);
    end;
  end;
  case Ord(FSorting) of
    0:
      for I := FClients.Count - 1 downto 0 do
      begin
        C := TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I));
        if ClientInView(Self, C, rci) then
          RenderAnimatedClient(C, rci, Shader);
      end;
    1:
      for I := 0 to FClients.Count - 1 do
      begin
        C := TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I));
        if ClientInView(Self, C, rci) then
          RenderAnimatedClient(C, rci, Shader);
      end;
    2:
      begin
        SavedIgnore := rci.ignoreMaterials;
        for I := 0 to FClients.Count - 1 do
        begin
          C := TOSWBAnimatedSpriteFX(FClients.Sub_0089DF30(I));
          if C.FSprite.Sub_007EE008 and C.Sub_004CC5D8 and ClientInView(Self, C, rci) then
          begin
            K := C.FSprite.dep_007EF9A4;
            if (K >= 0) and (K < FMaterialLists.Count) then
              TPersistentObjectList(FMaterialLists.List^[K]).Sub_0089DD90(C);
          end;
        end;
        for I := 0 to FMaterialLists.Count - 1 do
        begin
          L := TPersistentObjectList(FMaterialLists.List^[I]);
          if L.Count > 0 then
          begin
            rci.GLStates.Sub_0088F088(Byte(2));
            rci.GLStates.Sub_0088F088(Byte(0));
            rci.GLStates.Sub_0088FB78(1, 0);
            Mat := FMaterialLibrary.FMaterials.Sub_004F0BE4(I);
            Mat.FMaterial.Sub_004EF810(rci);
            if 2 in rci.GLStates.SpecialTags then
              FMaterialLibrary.FMaterials.Sub_004F0BE4(I).FShaderTexEx.Sub_004EEC6C(rci);
            rci.ignoreMaterials := True;
            for J := 0 to L.Count - 1 do
              RenderAnimatedClient(TOSWBAnimatedSpriteFX(L.List^[J]), rci, Shader);
            rci.ignoreMaterials := SavedIgnore;
            if 2 in rci.GLStates.SpecialTags then
              FMaterialLibrary.FMaterials.Sub_004F0BE4(I).FShaderTexEx.Sub_004EECC8(rci);
            FMaterialLibrary.FMaterials.Sub_004F0BE4(I).FMaterial.Sub_004EFAFC(rci);
            TPersistentObjectList(FMaterialLists.List^[I]).Clear;
          end;
        end;
        rci.ignoreMaterials := SavedIgnore;
      end;
  end;
  if Shader <> nil then
  begin
    rci.GLStates.Sub_0088F244(FRenderer.FLightShader, rci);
    if Applied <> nil then
    begin
      TXLightShader(FRenderer.FLightShader).FShaderID := SavedShaderID;
      TXLightShader(FRenderer.FLightShader).SetShaderTarget(SavedTarget);
      rci.GLStates.Sub_0088F1B8(FRenderer.FLightShader, rci, Self);
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWAnimatedSpriteFXRenderer                                                                              }
{ ---------------------------------------------------------------------------------------------------------- }

procedure TOSWAnimatedSpriteFXRenderer.Sub_007F852C(Manager: TOSWAnimatedSpriteFXManager);
begin
  if FManagerList.Sub_0089DF38(Manager) = -1 then
    FManagerList.Sub_0089DD90(Manager);
end;

procedure TOSWAnimatedSpriteFXRenderer.Sub_007F8554(Manager: TOSWAnimatedSpriteFXManager);
begin
  FManagerList.Sub_0089E038(Manager);
end;

procedure TOSWAnimatedSpriteFXRenderer.Sub_007F8560;
begin
  while FManagerList.Count > 0 do
    TOSWAnimatedSpriteFXManager(FManagerList.Sub_0089DF30(FManagerList.Count - 1)).dep_007EFCC0(nil);
end;

constructor TOSWAnimatedSpriteFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
  FLightShader := nil;
end;

destructor TOSWAnimatedSpriteFXRenderer.Destroy;
begin
  Sub_007F8560;
  FManagerList.Free;
  inherited Destroy;
end;

procedure TOSWAnimatedSpriteFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
    TOSWAnimatedSpriteFXManager(FManagerList.List^[I]).Sub_007F0244(rci);
  glPopMatrix;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBAnimatedSpriteFX                                                                                     }
{ ---------------------------------------------------------------------------------------------------------- }

{ the manager of the effect library item AName (the animated sprite type) }
procedure AttachToLibManager(FX: TOSWBAnimatedSpriteFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = pfxAnimatedSprite) then
      FX.Sub_007F19D0(TOSWAnimatedSpriteFXManager(Item.Manager));
  end;
end;

function SceneCurrentTime(FX: TOSWBAnimatedSpriteFX): Double;
begin
  Result := TOSWCadencer(FX.Sub_004CC5C8.Scene.Cadencer).CurrentTime;
end;

{ 0x7F0720 }
procedure TOSWBAnimatedSpriteFX.WriteToFiler(Writer: TWriter);
var
  I, J: Integer;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
  V: TVector;
  S: TOSWAnimatedSprite;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(5);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  S := FSprite;
  Writer.WriteInteger(S.FAnimations.Count);
  for I := 0 to S.FAnimations.Count - 1 do
  begin
    A := TSpriteAnimation(Sub_004C49A8(S.FAnimations, I));
    Writer.WriteInteger(A.FCurrentFrame);
    Writer.WriteInteger(A.FStartFrame);
    Writer.WriteInteger(A.FEndFrame);
    Writer.WriteInteger(A.FFrameWidth);
    Writer.WriteInteger(A.FFrameHeight);
    Writer.WriteString(A.FLibMaterialName);
    Writer.WriteInteger(A.FFrames.Count);
    for J := 0 to A.FFrames.Count - 1 do
    begin
      F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, J));
      Writer.WriteInteger(F.FOffsetX);
      Writer.WriteInteger(F.FOffsetY);
      Writer.WriteInteger(F.FWidth);
      Writer.WriteInteger(F.FHeight);
    end;
    Writer.WriteInteger(Ord(A.FDimensions));
    Writer.WriteInteger(A.FInterval);
    Writer.WriteSingle(A.Sub_007ED80C);
    Writer.WriteInteger(A.FMargins.FLeft);
    Writer.WriteInteger(A.FMargins.FTop);
    Writer.WriteInteger(A.FMargins.FRight);
    Writer.WriteInteger(A.FMargins.FBottom);
    Writer.WriteInteger(A.FImageWidth);
    Writer.WriteInteger(A.FImageHeight);
    A.Sub_007ED3D0(Writer);
  end;
  Writer.WriteInteger(S.FInterval);
  Writer.WriteInteger(S.FAnimationIndex);
  Writer.WriteInteger(Ord(S.FAnimationMode));
  Writer.WriteInteger(S.FPixelRatio);
  Writer.WriteSingle(S.FRotation);
  Writer.WriteBoolean(S.FMirrorU);
  Writer.WriteBoolean(S.FMirrorV);
  Writer.WriteSingle(S.dep_007EF7DC);
  S.Position.Sub_00890980(Writer);
  S.Scale.Sub_00890980(Writer);
  S.Direction.Sub_00890980(Writer);
  S.Up.Sub_00890980(Writer);
  Writer.WriteBoolean(S.Visible);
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
  Writer.WriteBoolean(S.FNoZWrite);
  Writer.WriteBoolean(S.FNoZTest);
  Writer.WriteBoolean(S.FUseLifeColor);
  S.FStartColor.Sub_004E9AF0(Writer);
  Writer.WriteSingle(S.FStartTime);
  S.FLifeColor.Sub_004E9AF0(Writer);
  Writer.WriteSingle(S.FLifeTime);
  S.FEndColor.Sub_004E9AF0(Writer);
  Writer.WriteSingle(S.FEndTime);
  Writer.WriteSingle(S.FBirthTime);
  Writer.WriteSingle(S.FCurrTime);
  Writer.WriteString(FOnEndTimeState);
  Writer.WriteBoolean(S.FTimeLoop);
  Writer.WriteBoolean(S.FTimeLoopBackward);
  Writer.WriteBoolean(S.FTimeBounceBackward);
  Writer.WriteBoolean(FOnEndTimeFree);
  Writer.WriteBoolean(FOnEndTimeHide);
  Writer.WriteBoolean(FOnEndTimeDisable);
  Writer.WriteBoolean(FOnEndTimeFreeOwner);
  Writer.WriteBoolean(FOnEndFrameFree);
  Writer.WriteBoolean(FOnEndFrameHide);
  Writer.WriteBoolean(FOnEndFrameDisable);
  Writer.WriteBoolean(FOnEndFrameFreeOwner);
  Writer.WriteSingle(S.FStartPower);
  Writer.WriteSingle(S.FEndPower);
  Writer.WriteSingle(S.FTurn);
  Writer.WriteBoolean(S.FLerpScale);
  Writer.WriteBoolean(S.FLerpRotation);
  Writer.WriteSingle(S.FStartScale);
  Writer.WriteSingle(S.FStartRotation);
  Writer.WriteSingle(S.FEndScale);
  Writer.WriteSingle(S.FEndRotation);
  Writer.WriteSingle(S.FSleepTime);
  Writer.Write(S.FStartPosition, 12);
  Writer.Write(S.FEndPosition, 12);
  Writer.WriteBoolean(S.FLerpPosition);
  Writer.WriteBoolean(S.FLerpAround);
  Writer.WriteSingle(S.FTurnTime);
  Writer.WriteSingle(S.FTurnDelta);
  Writer.WriteSingle(S.FAlphaStartFactor);
  Writer.WriteSingle(S.FAlphaEndFactor);
  Writer.WriteSingle(S.FAlphaTime);
  Writer.WriteSingle(S.FAlphaDelta);
  Writer.WriteSingle(S.FAlphaPower);
  Writer.WriteBoolean(S.FAlphaReset);
  Writer.WriteBoolean(S.FAlphaDisabled);
  Writer.WriteBoolean(S.FAlphaInvisible);
  Writer.WriteBoolean(S.FEnabled);
  Writer.WriteBoolean(S.FAxisAligned);
  Writer.Write(S.FAxisAlignedX, 1);
  Writer.Write(S.FAxisAlignedY, 1);
  Writer.WriteBoolean(S.FAxisAlignedToCamera);
  Writer.Write(S.FAxisAlignedToCamDir, 1);
  Writer.Write(S.FAxisAlignedToCamRot, 12);
  if S.FField0122 <> nil then
  begin
    Writer.WriteInteger(S.FField0122.Count);
    for I := 0 to S.FField0122.Count - 1 do
    begin
      V := TVectorList(S.FField0122).Sub_004AA220(I);
      Writer.Write(V, 16);
    end;
  end
  else
    Writer.WriteInteger(0);
  Writer.WriteInteger(S.FAxisAlignedToCamEul);
  Writer.WriteSingle(S.FPolygonOffsetFactor);
  Writer.WriteSingle(S.FPolygonOffsetUnits);
end;

{ 0x7F0E10 }
procedure TOSWBAnimatedSpriteFX.ReadFromFiler(Reader: TReader);
var
  Version, N, I, J, K: Integer;
  Str: AnsiString;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
  S: TOSWAnimatedSprite;
  D: Double;
  V12: TAffineVector;
  V16: TVector;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  Str := Reader.ReadString;
  AttachToLibManager(Self, Str);
  S := FSprite;
  Sub_004C4B00(S.FAnimations);
  N := Reader.ReadInteger;
  for I := 0 to N - 1 do
  begin
    A := S.FAnimations.Sub_007ED8A8;
    A.Sub_007ED6C8(Reader.ReadInteger);
    A.FStartFrame := Reader.ReadInteger;
    A.FEndFrame := Reader.ReadInteger;
    A.Sub_007ED6E4(Reader.ReadInteger);
    A.Sub_007ED6F4(Reader.ReadInteger);
    A.Sub_007ED714(Reader.ReadString);
    Sub_004C4B00(A.FFrames);
    K := Reader.ReadInteger;
    for J := 0 to K - 1 do
    begin
      F := A.FFrames.Sub_007ED114;
      F.dep_007ED094(Reader.ReadInteger);
      F.dep_007ED0A4(Reader.ReadInteger);
      F.dep_007ED0B4(Reader.ReadInteger);
      F.dep_007ED0C4(Reader.ReadInteger);
    end;
    A.Sub_007ED704(TSpriteFrameDimensions(Byte(Reader.ReadInteger)));
    A.Sub_007ED7B0(Reader.ReadInteger);
    A.Sub_007ED7C0(Reader.ReadSingle);
    A.FMargins.dep_007ED19C(Reader.ReadInteger);
    A.FMargins.dep_007ED1AC(Reader.ReadInteger);
    A.FMargins.dep_007ED1BC(Reader.ReadInteger);
    A.FMargins.dep_007ED1CC(Reader.ReadInteger);
    A.FImageWidth := Reader.ReadInteger;
    A.FImageHeight := Reader.ReadInteger;
    if Version > 3 then
      A.Sub_007ED510(Reader);
  end;
  S.dep_007EF780(Reader.ReadInteger);
  S.dep_007EF830(Reader.ReadInteger);
  S.dep_007EF89C(TSpriteAnimationMode(Byte(Reader.ReadInteger)));
  S.dep_007EF91C(Reader.ReadInteger);
  S.dep_007EF930(Reader.ReadSingle);
  S.dep_007EF950(Reader.ReadBoolean);
  S.dep_007EF960(Reader.ReadBoolean);
  S.dep_007EF790(Reader.ReadSingle);
  S.Position.Sub_008909D0(Reader);
  S.Scale.Sub_008909D0(Reader);
  S.Direction.Sub_008909D0(Reader);
  S.Up.Sub_008909D0(Reader);
  S.SetVisible(Reader.ReadBoolean);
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
  S.FNoZWrite := Reader.ReadBoolean;
  S.FNoZTest := Reader.ReadBoolean;
  S.FUseLifeColor := Reader.ReadBoolean;
  S.FStartColor.Sub_004E9B14(Reader);
  S.FStartTime := Reader.ReadSingle;
  S.FLifeColor.Sub_004E9B14(Reader);
  S.FLifeTime := Reader.ReadSingle;
  S.FEndColor.Sub_004E9B14(Reader);
  S.FEndTime := Reader.ReadSingle;
  S.FBirthTime := Reader.ReadSingle;
  S.FCurrTime := Reader.ReadSingle;
  if Sub_004CC5C8 <> nil then
  begin
    D := S.FCurrTime - S.FBirthTime;
    S.FCurrTime := SceneCurrentTime(Self);
    S.FBirthTime := S.FCurrTime - D;
  end;
  FOnEndTimeState := Reader.ReadString;
  S.FTimeLoop := Reader.ReadBoolean;
  S.FTimeLoopBackward := Reader.ReadBoolean;
  S.FTimeBounceBackward := Reader.ReadBoolean;
  FOnEndTimeFree := Reader.ReadBoolean;
  FOnEndTimeHide := Reader.ReadBoolean;
  FOnEndTimeDisable := Reader.ReadBoolean;
  FOnEndTimeFreeOwner := Reader.ReadBoolean;
  FOnEndFrameFree := Reader.ReadBoolean;
  FOnEndFrameHide := Reader.ReadBoolean;
  FOnEndFrameDisable := Reader.ReadBoolean;
  FOnEndFrameFreeOwner := Reader.ReadBoolean;
  S.FStartPower := Reader.ReadSingle;
  S.FEndPower := Reader.ReadSingle;
  S.FTurn := Reader.ReadSingle;
  S.FLerpScale := Reader.ReadBoolean;
  S.FLerpRotation := Reader.ReadBoolean;
  S.FStartScale := Reader.ReadSingle;
  S.FStartRotation := Reader.ReadSingle;
  S.FEndScale := Reader.ReadSingle;
  S.FEndRotation := Reader.ReadSingle;
  S.FSleepTime := Reader.ReadSingle;
  Reader.Read(V12, 12);
  S.FStartPosition := V12;
  Reader.Read(V12, 12);
  S.FEndPosition := V12;
  S.FLerpPosition := Reader.ReadBoolean;
  S.FLerpAround := Reader.ReadBoolean;
  S.FTurnTime := Reader.ReadSingle;
  S.FTurnDelta := Reader.ReadSingle;
  S.FAlphaStartFactor := Reader.ReadSingle;
  S.FAlphaEndFactor := Reader.ReadSingle;
  S.FAlphaTime := Reader.ReadSingle;
  S.FAlphaDelta := Reader.ReadSingle;
  S.FAlphaPower := Reader.ReadSingle;
  S.FAlphaReset := Reader.ReadBoolean;
  S.FAlphaDisabled := Reader.ReadBoolean;
  S.FAlphaInvisible := Reader.ReadBoolean;
  S.FEnabled := Reader.ReadBoolean;
  if Version > 0 then
  begin
    S.FAxisAligned := Reader.ReadBoolean;
    Reader.Read(S.FAxisAlignedX, 1);
    Reader.Read(S.FAxisAlignedY, 1);
    S.FAxisAlignedToCamera := Reader.ReadBoolean;
    Reader.Read(S.FAxisAlignedToCamDir, 1);
    Reader.Read(V12, 12);
    S.FAxisAlignedToCamRot := V12;
    if Version > 1 then
    begin
      N := Reader.ReadInteger;
      if N = 0 then
        S.Sub_007EFA3C
      else
      begin
        S.Sub_007EFA0C;
        for I := 0 to N - 1 do
        begin
          Reader.Read(V16, 16);
          TVectorList(S.FField0122).Sub_004AA168(V16);
        end;
      end;
      if Version > 2 then
      begin
        S.FAxisAlignedToCamEul := Reader.ReadInteger;
        if Version > 4 then
        begin
          S.FPolygonOffsetFactor := Reader.ReadSingle;
          S.FPolygonOffsetUnits := Reader.ReadSingle;
        end;
      end;
    end;
  end;
end;

{ 0x7F16C8: 'Name[i]' / 'Name[i,j,...]' -> Name, the first index (0 without brackets) and the rest as 'Name[j,...]' }
function TOSWBAnimatedSpriteFX.Sub_007F16C8(const S: AnsiString; var Name, Rest: AnsiString): Integer;
var
  W, W2: AnsiString;
  I, J, K, N, M: Integer;
  A: array of Integer;
begin
  if Sub_0089AF80(S, '[') and (Sub_0089AFC0(S, '[', '"') > 1) then
  begin
    Name := Sub_0089B0B8(S, '[', '"', 0);
    N := Sub_0089AFC0(S, '[', '"');
    SetLength(A, N - 1);
    K := 0;
    for I := 1 to N - 1 do
    begin
      W := Sub_0089B0B8(S, '[', '"', I);
      W := StringReplace(W, ']', '', [rfReplaceAll]);
      W := Trim(W);
      if Sub_0089AF80(W, ',') then
      begin
        M := Sub_0089AFC0(W, ',', '"');
        if M > 1 then
          SetLength(A, Length(A) + M - 1);
        for J := 0 to M - 1 do
        begin
          W2 := Sub_0089B0B8(W, ',', '"', J);
          W2 := Trim(W2);
          A[K] := D7StrToIntDef(W2, 0);
          Inc(K);
        end;
      end
      else
      begin
        A[K] := D7StrToIntDef(W, 0);
        Inc(K);
      end;
    end;
  end
  else
  begin
    Name := S;
    SetLength(A, 1);
    A[0] := 0;
  end;
  if Length(A) > 1 then
  begin
    Rest := '';
    for I := 1 to Length(A) - 1 do
      if Rest = '' then
        Rest := IntToStr(A[I])
      else
        Rest := Rest + ',' + IntToStr(A[I]);
    Rest := Name + '[' + Rest + ']';
  end
  else
    Rest := Name;
  Result := A[0];
  A := nil;
end;

procedure TOSWBAnimatedSpriteFX.Sub_007F19D0(Value: TOSWAnimatedSpriteFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then
    FManager.Sub_007EFDB8(Self);
  if Value <> nil then
    Value.Sub_007EFCEC(Self);
  Sub_007F83B8;
end;

constructor TOSWBAnimatedSpriteFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  FSprite := TOSWAnimatedSprite.Create(nil);
  FSprite.TagObject := Self;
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

destructor TOSWBAnimatedSpriteFX.Destroy;
begin
  Sub_007F19D0(nil);
  FSprite.Free;
  Sub_007F83B8;
  inherited Destroy;
end;

procedure TOSWBAnimatedSpriteFX.Sub_007F1B20(Source: TOSWBAnimatedSpriteFX);
var
  S: TOSWBAnimatedSpriteFX;
begin
  if not (Source is TOSWBAnimatedSpriteFX) then Exit;
  S := Source;
  FSprite.Sub_007EDBD0(S.FSprite);
  FOnEndTimeFree := S.FOnEndTimeFree;
  FOnEndTimeHide := S.FOnEndTimeHide;
  FOnEndTimeDisable := S.FOnEndTimeDisable;
  FOnEndTimeFreeOwner := S.FOnEndTimeFreeOwner;
  FOnEndFrameFree := S.FOnEndFrameFree;
  FOnEndFrameHide := S.FOnEndFrameHide;
  FOnEndFrameDisable := S.FOnEndFrameDisable;
  FOnEndFrameFreeOwner := S.FOnEndFrameFreeOwner;
  FOnEndTimeState := S.FOnEndTimeState;
  FOnFrameState := S.FOnFrameState;
  FOnEndFrameState := S.FOnEndFrameState;
  FOnStartFrameState := S.FOnStartFrameState;
  FUnscale := S.FUnscale;
  FUnrotate := S.FUnrotate;
  FUnposition := S.FUnposition;
  FUseTLF := S.FUseTLF;
  FUseAnim := S.FUseAnim;
  FAnimIgnoreBlend := S.FAnimIgnoreBlend;
  FAnimNameOnly := S.FAnimNameOnly;
  FAnimIndOnly := S.FAnimIndOnly;
  FAnimStartFrame := S.FAnimStartFrame;
  FAnimEndFrame := S.FAnimEndFrame;
  FAnimFadeTime := S.FAnimFadeTime;
end;

procedure TOSWBAnimatedSpriteFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBAnimatedSpriteFX then
  begin
    Sub_007F19D0(TOSWBAnimatedSpriteFX(Source).FManager);
    Sub_007F1B20(TOSWBAnimatedSpriteFX(Source));
  end;
  inherited Assign(Source);
end;

{ 0x7F1C28: the owner's actor plays the animation this effect is bound to }
function TOSWBAnimatedSpriteFX.Sub_007F1C28: Boolean;
var
  O: TXGameObject;
begin
  if Sub_004CC5C8 is TXGameObject then
  begin
    O := TXGameObject(Sub_004CC5C8);
    Result := (O.Sub_007C770C > O.Sub_007C76EC)
      and (not FAnimIgnoreBlend or (O.Actor.FField0959 = -1))
      and ((FAnimNameOnly = '') or SameText(O.Actor.Sub_0056A5A0, FAnimNameOnly))
      and ((FAnimIndOnly = -1) or (FAnimIndOnly = O.Actor.Member0060))
      and ((FAnimStartFrame = -1) or (O.Actor.FCurrentFrame >= FAnimStartFrame))
      and ((FAnimEndFrame = -1) or (O.Actor.FCurrentFrame <= FAnimEndFrame));
  end
  else
    Result := False;
end;

{ 0x7F1D24 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
  inherited Sub_004CC5F8(ProgressTime);
  if FUseAnim then
  begin
    if Sub_007F1C28 then
    begin
      if not FSprite.Visible then
      begin
        FSprite.SetVisible(True);
        if Sub_004CC5C8 <> nil then
        begin
          FSprite.FCurrTime := SceneCurrentTime(Self);
          FSprite.FBirthTime := SceneCurrentTime(Self);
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
    else if FSprite.Visible then
    begin
      if FAnimFadeTime > 0 then
      begin
        if (FSprite.FAlphaTime = 0) or not FSprite.FAlphaInvisible or (FSprite.FAlphaEndFactor <> 0) then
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
  FSprite.Sub_00890850(ProgressTime);
  if FField0591 then
    Free;
end;

class function TOSWBAnimatedSpriteFX.FriendlyName: AnsiString;
begin
  Result := 'AnimatedSpriteFX';
end;

class function TOSWBAnimatedSpriteFX.FriendlyDescription: AnsiString;
begin
  Result := 'AnimatedSprite FX';
end;

class function TOSWBAnimatedSpriteFX.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x7F1EF0 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'NoZWrite') then FSprite.FNoZWrite := Value
  else if SameText(AName, 'NoZTest') then FSprite.FNoZTest := Value
  else if SameText(AName, 'MirrorU') then FSprite.dep_007EF950(Value)
  else if SameText(AName, 'MirrorV') then FSprite.dep_007EF960(Value)
  else if SameText(AName, 'UseLifeColor') then FSprite.FUseLifeColor := Value
  else if SameText(AName, 'OnEndTimeFree') then FOnEndTimeFree := Value
  else if SameText(AName, 'OnEndTimeHide') then FOnEndTimeHide := Value
  else if SameText(AName, 'OnEndTimeDisable') then FOnEndTimeDisable := Value
  else if SameText(AName, 'OnEndTimeFreeOwner') then FOnEndTimeFreeOwner := Value
  else if SameText(AName, 'OnEndFrameFree') then FOnEndFrameFree := Value
  else if SameText(AName, 'OnEndFrameHide') then FOnEndFrameHide := Value
  else if SameText(AName, 'OnEndFrameDisable') then FOnEndFrameDisable := Value
  else if SameText(AName, 'OnEndFrameFreeOwner') then FOnEndFrameFreeOwner := Value
  else if SameText(AName, 'TimeLoop') then FSprite.FTimeLoop := Value
  else if SameText(AName, 'TimeLoopBackward') then FSprite.FTimeLoopBackward := Value
  else if SameText(AName, 'TimeBounceBackward') then FSprite.FTimeBounceBackward := Value
  else if SameText(AName, 'Visible') then FSprite.SetVisible(Value)
  else if SameText(AName, 'LerpScale') then FSprite.FLerpScale := Value
  else if SameText(AName, 'LerpRotation') then FSprite.FLerpRotation := Value
  else if SameText(AName, 'LerpPosition') then FSprite.FLerpPosition := Value
  else if SameText(AName, 'LerpAround') then FSprite.FLerpAround := Value
  else if SameText(AName, 'AlphaReset') then FSprite.FAlphaReset := Value
  else if SameText(AName, 'AlphaDisabled') then FSprite.FAlphaDisabled := Value
  else if SameText(AName, 'AlphaInvisible') then FSprite.FAlphaInvisible := Value
  else if SameText(AName, 'Enabled') then FSprite.FEnabled := Value
  else if SameText(AName, 'Unscale') then FUnscale := Value
  else if SameText(AName, 'Unrotate') then FUnrotate := Value
  else if SameText(AName, 'Unposition') then FUnposition := Value
  else if SameText(AName, 'UseTLF') then FUseTLF := Value
  else if SameText(AName, 'UseAnim') then FUseAnim := Value
  else if SameText(AName, 'AnimIgnoreBlend') then FAnimIgnoreBlend := Value
  else if SameText(AName, 'AxisAligned') then FSprite.FAxisAligned := Value
  else if SameText(AName, 'AxisAlignedToCamera') then FSprite.FAxisAlignedToCamera := Value;
end;

{ 0x7F254C }
procedure TOSWBAnimatedSpriteFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
var
  I: Integer;
  S1, S2: AnsiString;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
begin
  if SameText(AName, 'Interval') then
  begin
    if FSprite.dep_007EF9DC <> nil then
      FSprite.dep_007EF9DC.Sub_007ED7B0(Value)
    else
      FSprite.dep_007EF780(Value);
  end
  else if SameText(AName, 'AnimationIndex') then FSprite.dep_007EF830(Value)
  else if SameText(AName, 'PixelRatio') then FSprite.dep_007EF91C(Value)
  else if SameText(AName, 'Rotation') then FSprite.dep_007EF930(Value)
  else if SameText(AName, 'AnimIndOnly') then FAnimIndOnly := Value
  else if SameText(AName, 'AnimStartFrame') then FAnimStartFrame := Value
  else if SameText(AName, 'AnimEndFrame') then FAnimEndFrame := Value
  else if SameText(AName, 'AxisAlignedX') then FSprite.FAxisAlignedX := Byte(Value)
  else if SameText(AName, 'AxisAlignedY') then FSprite.FAxisAlignedY := Byte(Value)
  else if SameText(AName, 'AxisAlignedToCamDir') then FSprite.FAxisAlignedToCamDir := Byte(Value)
  else if SameText(AName, 'AxisAlignedToCamEul') then FSprite.FAxisAlignedToCamEul := Value
  else
  begin
    I := Sub_007F16C8(AName, S1, S2);
    if (I >= 0) and (I < FSprite.FAnimations.Count) then
    begin
      A := TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I));
      if SameText(S1, 'AnimationsCurrentFrame') then A.Sub_007ED6C8(Value)
      else if SameText(S1, 'AnimationsStartFrame') then A.FStartFrame := Value
      else if SameText(S1, 'AnimationsEndFrame') then A.FEndFrame := Value
      else if SameText(S1, 'AnimationsFrameWidth') then A.Sub_007ED6E4(Value)
      else if SameText(S1, 'AnimationsFrameHeight') then A.Sub_007ED6F4(Value)
      else if SameText(S1, 'AnimationsInterval') then A.Sub_007ED7B0(Value)
      else if SameText(S1, 'AnimationsMarginsLeft') then A.FMargins.dep_007ED19C(Value)
      else if SameText(S1, 'AnimationsMarginsTop') then A.FMargins.dep_007ED1AC(Value)
      else if SameText(S1, 'AnimationsMarginsRight') then A.FMargins.dep_007ED1BC(Value)
      else if SameText(S1, 'AnimationsMarginsBottom') then A.FMargins.dep_007ED1CC(Value)
      else if SameText(S1, 'AnimationsImageWidth') then A.FImageWidth := Value
      else if SameText(S1, 'AnimationsImageHeight') then A.FImageHeight := Value
      else
      begin
        I := Sub_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < A.FFrames.Count) then
        begin
          F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, I));
          if SameText(S1, 'AnimationsFramesOffsetX') then F.dep_007ED094(Value)
          else if SameText(S1, 'AnimationsFramesOffsetY') then F.dep_007ED0A4(Value)
          else if SameText(S1, 'AnimationsFramesWidth') then F.dep_007ED0B4(Value)
          else if SameText(S1, 'AnimationsFramesHeight') then F.dep_007ED0C4(Value);
        end;
      end;
    end;
  end;
end;

{ 0x7F2C48 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC788(const AName: AnsiString; Value: Single);
var
  S1, S2: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'Rotation') then FSprite.dep_007EF930(Value)
  else if SameText(AName, 'FrameRate') then
  begin
    if FSprite.dep_007EF9DC <> nil then
      FSprite.dep_007EF9DC.Sub_007ED7C0(Value)
    else
      FSprite.dep_007EF790(Value);
  end
  else if SameText(AName, 'StartTime') then FSprite.FStartTime := Value
  else if SameText(AName, 'LifeTime') then FSprite.FLifeTime := Value
  else if SameText(AName, 'EndTime') then FSprite.FEndTime := Value
  else if SameText(AName, 'BirthTime') then FSprite.FBirthTime := Value
  else if SameText(AName, 'CurrTime') then FSprite.FCurrTime := Value
  else if SameText(AName, 'StartPower') then FSprite.FStartPower := Value
  else if SameText(AName, 'EndPower') then FSprite.FEndPower := Value
  else if SameText(AName, 'Turn') then FSprite.FTurn := Value
  else if SameText(AName, 'StartScale') then FSprite.FStartScale := Value
  else if SameText(AName, 'StartRotation') then FSprite.FStartRotation := Value
  else if SameText(AName, 'EndScale') then FSprite.FEndScale := Value
  else if SameText(AName, 'EndRotation') then FSprite.FEndRotation := Value
  else if SameText(AName, 'SleepTime') then FSprite.FSleepTime := Value
  else if SameText(AName, 'TurnTime') then FSprite.FTurnTime := Value
  else if SameText(AName, 'TurnDelta') then FSprite.FTurnDelta := Value
  else if SameText(AName, 'AlphaStartFactor') then FSprite.FAlphaStartFactor := Value
  else if SameText(AName, 'AlphaEndFactor') then FSprite.FAlphaEndFactor := Value
  else if SameText(AName, 'AlphaTime') then FSprite.FAlphaTime := Value
  else if SameText(AName, 'AlphaDelta') then FSprite.FAlphaDelta := Value
  else if SameText(AName, 'AlphaPower') then FSprite.FAlphaPower := Value
  else if SameText(AName, 'AnimFadeTime') then FAnimFadeTime := Value
  else if SameText(AName, 'PolygonOffsetFactor') then FSprite.FPolygonOffsetFactor := Value
  else if SameText(AName, 'PolygonOffsetUnits') then FSprite.FPolygonOffsetUnits := Value
  else
  begin
    I := Sub_007F16C8(AName, S1, S2);
    if SameText(S1, 'AnimationsFrameRate') and (I >= 0) and (I < FSprite.FAnimations.Count) then
      TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I)).Sub_007ED7C0(Value);
  end;
end;

{ 0x7F3254 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
var
  Prop, Rest: AnsiString;
  I: Integer;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
begin
  if SameText(AName, 'AnimationMode') then
    FSprite.dep_007EF89C(TSpriteAnimationMode(Byte(Sub_00895358(cSpriteAnimationModeNames, Value,
      Ord(FSprite.FAnimationMode)))))
  else if SameText(AName, 'OnFrameState') then FOnFrameState := Value
  else if SameText(AName, 'OnEndFrameState') then FOnEndFrameState := Value
  else if SameText(AName, 'OnStartFrameState') then FOnStartFrameState := Value
  else if SameText(AName, 'OnEndTimeState') then FOnEndTimeState := Value
  else if SameText(AName, 'AnimationsAdd') then FSprite.FAnimations.Sub_007ED8A8
  else if SameText(AName, 'AnimationsClear') then Sub_004C4B00(FSprite.FAnimations)
  else if SameText(AName, 'AnimNameOnly') then FAnimNameOnly := Value
  else
  begin
    I := Sub_007F16C8(AName, Prop, Rest);
    if (I >= 0) and (I < FSprite.FAnimations.Count) then
    begin
      A := TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I));
      if SameText(Prop, 'LibMaterialName') then A.Sub_007ED714(Value)
      else if SameText(Prop, 'AnimationsDimensions') then
        A.Sub_007ED704(TSpriteFrameDimensions(Byte(Sub_00895358(cSpriteFrameDimensionsNames, Value,
          Ord(A.FDimensions)))))
      else if SameText(Prop, 'AnimationsDelete') then A.Free
      else if SameText(Prop, 'AnimationsFramesAdd') then A.FFrames.Sub_007ED114
      else if SameText(Prop, 'AnimationsFramesClear') then Sub_004C4B00(A.FFrames)
      else
      begin
        I := Sub_007F16C8(Rest, Prop, Rest);
        if (I >= 0) and (I < A.FFrames.Count) then
        begin
          F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, I));
          if SameText(Prop, 'AnimationsFramesDelete') then F.Free;
        end;
      end;
    end;
  end;
end;

{ 0x7F3664 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'StartColor') then FSprite.FStartColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'LifeColor') then FSprite.FLifeColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'EndColor') then FSprite.FEndColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'AxisAlignedToCamAng') then
  begin
    FSprite.Sub_007EFA0C;
    TVectorList(FSprite.FField0122).Sub_004AA1CC(X, Y, Z, W);
  end
  else
    Sub_007F825C(AName, X, Y, Z, W);
end;

{ 0x7F379C }
procedure TOSWBAnimatedSpriteFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Position') then FSprite.Position.Sub_00890CA4(X, Y, Z)
  else if SameText(AName, 'Scale') then FSprite.Scale.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'Direction') then FSprite.Direction.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'Up') then FSprite.Up.Sub_00890C10(X, Y, Z)
  else if SameText(AName, 'StartPosition') then FSprite.FStartPosition := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'EndPosition') then FSprite.FEndPosition := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'AxisAlignedToCamRot') then FSprite.FAxisAlignedToCamRot := Sub_004A2144(X, Y, Z);
end;

{ 0x7F39A4 }
function TOSWBAnimatedSpriteFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'NoZWrite') then Result := FSprite.FNoZWrite
  else if SameText(AName, 'NoZTest') then Result := FSprite.FNoZTest
  else if SameText(AName, 'MirrorU') then Result := FSprite.FMirrorU
  else if SameText(AName, 'MirrorV') then Result := FSprite.FMirrorV
  else if SameText(AName, 'UseLifeColor') then Result := FSprite.FUseLifeColor
  else if SameText(AName, 'OnEndTimeFree') then Result := FOnEndTimeFree
  else if SameText(AName, 'OnEndTimeHide') then Result := FOnEndTimeHide
  else if SameText(AName, 'OnEndTimeDisable') then Result := FOnEndTimeDisable
  else if SameText(AName, 'OnEndTimeFreeOwner') then Result := FOnEndTimeFreeOwner
  else if SameText(AName, 'OnEndFrameFree') then Result := FOnEndFrameFree
  else if SameText(AName, 'OnEndFrameHide') then Result := FOnEndFrameHide
  else if SameText(AName, 'OnEndFrameDisable') then Result := FOnEndFrameDisable
  else if SameText(AName, 'OnEndFrameFreeOwner') then Result := FOnEndFrameFreeOwner
  else if SameText(AName, 'TimeLoop') then Result := FSprite.FTimeLoop
  else if SameText(AName, 'TimeLoopBackward') then Result := FSprite.FTimeLoopBackward
  else if SameText(AName, 'TimeBounceBackward') then Result := FSprite.FTimeBounceBackward
  else if SameText(AName, 'Visible') then Result := FSprite.Visible
  else if SameText(AName, 'LerpScale') then Result := FSprite.FLerpScale
  else if SameText(AName, 'LerpRotation') then Result := FSprite.FLerpRotation
  else if SameText(AName, 'LerpPosition') then Result := FSprite.FLerpPosition
  else if SameText(AName, 'LerpAround') then Result := FSprite.FLerpAround
  else if SameText(AName, 'AlphaReset') then Result := FSprite.FAlphaReset
  else if SameText(AName, 'AlphaDisabled') then Result := FSprite.FAlphaDisabled
  else if SameText(AName, 'AlphaInvisible') then Result := FSprite.FAlphaInvisible
  else if SameText(AName, 'Enabled') then Result := FSprite.FEnabled
  else if SameText(AName, 'Unscale') then Result := FUnscale
  else if SameText(AName, 'Unrotate') then Result := FUnrotate
  else if SameText(AName, 'Unposition') then Result := FUnposition
  else if SameText(AName, 'UseTLF') then Result := FUseTLF
  else if SameText(AName, 'UseAnim') then Result := FUseAnim
  else if SameText(AName, 'AnimIgnoreBlend') then Result := FAnimIgnoreBlend
  else if SameText(AName, 'AxisAligned') then Result := FSprite.FAxisAligned
  else if SameText(AName, 'AxisAlignedToCamera') then Result := FSprite.FAxisAlignedToCamera
  else Result := False;
end;

{ 0x7F3FF8 }
function TOSWBAnimatedSpriteFX.Sub_004CC738(const AName: AnsiString): Integer;
var
  I: Integer;
  S1, S2: AnsiString;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
begin
  Result := 0;
  if SameText(AName, 'Interval') then
  begin
    if FSprite.dep_007EF9DC <> nil then
      Result := FSprite.dep_007EF9DC.FInterval
    else
      Result := FSprite.FInterval;
  end
  else if SameText(AName, 'AnimationIndex') then Result := FSprite.FAnimationIndex
  else if SameText(AName, 'PixelRatio') then Result := FSprite.FPixelRatio
  else if SameText(AName, 'Rotation') then Result := Sub_004A6A5C(FSprite.FRotation)
  else if SameText(AName, 'AnimationsCount') then Result := FSprite.FAnimations.Count
  else if SameText(AName, 'AnimIndOnly') then Result := FAnimIndOnly
  else if SameText(AName, 'AnimStartFrame') then Result := FAnimStartFrame
  else if SameText(AName, 'AnimEndFrame') then Result := FAnimEndFrame
  else if SameText(AName, 'AxisAlignedX') then Result := FSprite.FAxisAlignedX
  else if SameText(AName, 'AxisAlignedY') then Result := FSprite.FAxisAlignedY
  else if SameText(AName, 'AxisAlignedToCamDir') then Result := FSprite.FAxisAlignedToCamDir
  else if SameText(AName, 'AxisAlignedToCamEul') then Result := FSprite.FAxisAlignedToCamEul
  else
  begin
    I := Sub_007F16C8(AName, S1, S2);
    if (I >= 0) and (I < FSprite.FAnimations.Count) then
    begin
      A := TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I));
      if SameText(S1, 'AnimationsCurrentFrame') then Result := A.FCurrentFrame
      else if SameText(S1, 'AnimationsStartFrame') then Result := A.FStartFrame
      else if SameText(S1, 'AnimationsEndFrame') then Result := A.FEndFrame
      else if SameText(S1, 'AnimationsFrameWidth') then Result := A.FFrameWidth
      else if SameText(S1, 'AnimationsFrameHeight') then Result := A.FFrameHeight
      else if SameText(S1, 'AnimationsInterval') then Result := A.FInterval
      else if SameText(S1, 'AnimationsMarginsLeft') then Result := A.FMargins.FLeft
      else if SameText(S1, 'AnimationsMarginsTop') then Result := A.FMargins.FTop
      else if SameText(S1, 'AnimationsMarginsRight') then Result := A.FMargins.FRight
      else if SameText(S1, 'AnimationsMarginsBottom') then Result := A.FMargins.FBottom
      else if SameText(S1, 'AnimationsImageWidth') then Result := A.FImageWidth
      else if SameText(S1, 'AnimationsImageHeight') then Result := A.FImageHeight
      else if SameText(S1, 'AnimationsFramesCount') then Result := A.FFrames.Count
      else
      begin
        I := Sub_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < A.FFrames.Count) then
        begin
          F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, I));
          if SameText(S1, 'AnimationsFramesOffsetX') then Result := F.FOffsetX
          else if SameText(S1, 'AnimationsFramesOffsetY') then Result := F.FOffsetY
          else if SameText(S1, 'AnimationsFramesWidth') then Result := F.FWidth
          else if SameText(S1, 'AnimationsFramesHeight') then Result := F.FHeight;
        end;
      end;
    end;
  end;
end;

{ 0x7F4714 }
function TOSWBAnimatedSpriteFX.Sub_004CC72C(const AName: AnsiString): Single;
var
  S1, S2: AnsiString;
  I: Integer;
begin
  Result := 0;
  if SameText(AName, 'Rotation') then Result := FSprite.FRotation
  else if SameText(AName, 'FrameRate') then
  begin
    if FSprite.dep_007EF9DC <> nil then
      Result := FSprite.dep_007EF9DC.Sub_007ED80C
    else
      Result := FSprite.dep_007EF7DC;
  end
  else if SameText(AName, 'StartTime') then Result := FSprite.FStartTime
  else if SameText(AName, 'LifeTime') then Result := FSprite.FLifeTime
  else if SameText(AName, 'EndTime') then Result := FSprite.FEndTime
  else if SameText(AName, 'BirthTime') then Result := FSprite.FBirthTime
  else if SameText(AName, 'CurrTime') then Result := FSprite.FCurrTime
  else if SameText(AName, 'StartPower') then Result := FSprite.FStartPower
  else if SameText(AName, 'EndPower') then Result := FSprite.FEndPower
  else if SameText(AName, 'Turn') then Result := FSprite.FTurn
  else if SameText(AName, 'StartScale') then Result := FSprite.FStartScale
  else if SameText(AName, 'StartRotation') then Result := FSprite.FStartRotation
  else if SameText(AName, 'EndScale') then Result := FSprite.FEndScale
  else if SameText(AName, 'EndRotation') then Result := FSprite.FEndRotation
  else if SameText(AName, 'SleepTime') then Result := FSprite.FSleepTime
  else if SameText(AName, 'TurnTime') then Result := FSprite.FTurnTime
  else if SameText(AName, 'TurnDelta') then Result := FSprite.FTurnDelta
  else if SameText(AName, 'AlphaStartFactor') then Result := FSprite.FAlphaStartFactor
  else if SameText(AName, 'AlphaEndFactor') then Result := FSprite.FAlphaEndFactor
  else if SameText(AName, 'AlphaTime') then Result := FSprite.FAlphaTime
  else if SameText(AName, 'AlphaDelta') then Result := FSprite.FAlphaDelta
  else if SameText(AName, 'AlphaPower') then Result := FSprite.FAlphaPower
  else if SameText(AName, 'AnimFadeTime') then Result := FAnimFadeTime
  else if SameText(AName, 'PolygonOffsetFactor') then Result := FSprite.FPolygonOffsetFactor
  else if SameText(AName, 'PolygonOffsetUnits') then Result := FSprite.FPolygonOffsetUnits
  else
  begin
    I := Sub_007F16C8(AName, S1, S2);
    if SameText(S1, 'AnimationsFrameRate') and (I >= 0) and (I < FSprite.FAnimations.Count) then
      Result := TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I)).Sub_007ED80C;
  end;
end;

{ 0x7F4D2C: the 'Add' / 'Clear' / 'Delete' names act here too (quirk of the game) }
function TOSWBAnimatedSpriteFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
var
  I: Integer;
  S1, S2: AnsiString;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
begin
  Result := '';
  if SameText(AName, 'AnimationMode') then Result := cSpriteAnimationModeNames[Ord(FSprite.FAnimationMode)]
  else if SameText(AName, 'OnFrameState') then Result := FOnFrameState
  else if SameText(AName, 'OnEndFrameState') then Result := FOnEndFrameState
  else if SameText(AName, 'OnStartFrameState') then Result := FOnStartFrameState
  else if SameText(AName, 'OnEndTimeState') then Result := FOnEndTimeState
  else if SameText(AName, 'AnimationsAdd') then FSprite.FAnimations.Sub_007ED8A8
  else if SameText(AName, 'AnimationsClear') then Sub_004C4B00(FSprite.FAnimations)
  else if SameText(AName, 'AnimNameOnly') then Result := FAnimNameOnly
  else
  begin
    I := Sub_007F16C8(AName, S1, S2);
    if (I >= 0) and (I < FSprite.FAnimations.Count) then
    begin
      A := TSpriteAnimation(Sub_004C49A8(FSprite.FAnimations, I));
      if SameText(S1, 'LibMaterialName') then Result := A.FLibMaterialName
      else if SameText(S1, 'AnimationsDimensions') then Result := cSpriteFrameDimensionsNames[Ord(A.FDimensions)]
      else if SameText(S1, 'AnimationsDelete') then A.Free
      else if SameText(S1, 'AnimationsFramesAdd') then A.FFrames.Sub_007ED114
      else if SameText(S1, 'AnimationsFramesClear') then Sub_004C4B00(A.FFrames)
      else
      begin
        I := Sub_007F16C8(S2, S1, S2);
        if (I >= 0) and (I < A.FFrames.Count) then
        begin
          F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, I));
          if SameText(S1, 'AnimationsFramesDelete') then F.Free;
        end;
      end;
    end;
  end;
end;

{ 0x7F5130 }
procedure TOSWBAnimatedSpriteFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'StartColor') then
  begin
    X := FSprite.FStartColor.FColor[0]; Y := FSprite.FStartColor.FColor[1];
    Z := FSprite.FStartColor.FColor[2]; W := FSprite.FStartColor.FColor[3];
  end
  else if SameText(AName, 'LifeColor') then
  begin
    X := FSprite.FLifeColor.FColor[0]; Y := FSprite.FLifeColor.FColor[1];
    Z := FSprite.FLifeColor.FColor[2]; W := FSprite.FLifeColor.FColor[3];
  end
  else if SameText(AName, 'EndColor') then
  begin
    X := FSprite.FEndColor.FColor[0]; Y := FSprite.FEndColor.FColor[1];
    Z := FSprite.FEndColor.FColor[2]; W := FSprite.FEndColor.FColor[3];
  end
  else
    Sub_007F8300(AName, X, Y, Z, W);
end;

{ 0x7F524C }
procedure TOSWBAnimatedSpriteFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
var
  V: TVector;
begin
  if SameText(AName, 'Position') then
  begin
    V := FSprite.Position.FCoords; X := V[0]; Y := V[1]; Z := V[2];
  end
  else if SameText(AName, 'Scale') then
  begin
    V := FSprite.Scale.FCoords; X := V[0]; Y := V[1]; Z := V[2];
  end
  else if SameText(AName, 'Direction') then
  begin
    V := FSprite.Direction.FCoords; X := V[0]; Y := V[1]; Z := V[2];
  end
  else if SameText(AName, 'Up') then
  begin
    V := FSprite.Up.FCoords; X := V[0]; Y := V[1]; Z := V[2];
  end
  else if SameText(AName, 'StartPosition') then
  begin
    X := FSprite.FStartPosition[0]; Y := FSprite.FStartPosition[1]; Z := FSprite.FStartPosition[2];
  end
  else if SameText(AName, 'EndPosition') then
  begin
    X := FSprite.FEndPosition[0]; Y := FSprite.FEndPosition[1]; Z := FSprite.FEndPosition[2];
  end
  else if SameText(AName, 'AxisAlignedToCamRot') then
  begin
    X := FSprite.FAxisAlignedToCamRot[0]; Y := FSprite.FAxisAlignedToCamRot[1];
    Z := FSprite.FAxisAlignedToCamRot[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ 0x7F5474 }
function TOSWBAnimatedSpriteFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  Anims, AN, Frames, FN, M, U, AX, It: TOSWParserStruct;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
  S: TOSWAnimatedSprite;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Name := Node.Sub_00896BAC('LibSourceName', Name);
  AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
  S := FSprite;
  Sub_004C4B00(S.FAnimations);
  Anims := Node.Sub_008959F8('Animations');
  if Anims <> nil then
    for I := 0 to Anims.Sub_008959B0 - 1 do
    begin
      AN := Anims.Sub_00895D5C(I);
      A := S.FAnimations.Sub_007ED8A8;
      A.Sub_007ED6C8(AN.Sub_00896A8C('CurrentFrame', A.FCurrentFrame));
      A.FStartFrame := AN.Sub_00896A8C('StartFrame', A.FStartFrame);
      A.FEndFrame := AN.Sub_00896A8C('EndFrame', A.FEndFrame);
      A.Sub_007ED6E4(AN.Sub_00896A8C('FrameWidth', A.FFrameWidth));
      A.Sub_007ED6F4(AN.Sub_00896A8C('FrameHeight', A.FFrameHeight));
      A.Sub_007ED714(AN.Sub_00896BAC('LibMaterialName', A.FLibMaterialName));
      Sub_004C4B00(A.FFrames);
      Frames := AN.Sub_008959F8('Frames');
      if Frames <> nil then
        for J := 0 to Frames.Sub_008959B0 - 1 do
        begin
          FN := Frames.Sub_00895D5C(J);
          F := A.FFrames.Sub_007ED114;
          F.dep_007ED094(FN.Sub_00896A8C('OffsetX', F.FOffsetX));
          F.dep_007ED0A4(FN.Sub_00896A8C('OffsetY', F.FOffsetY));
          F.dep_007ED0B4(FN.Sub_00896A8C('Width', F.FWidth));
          F.dep_007ED0C4(FN.Sub_00896A8C('Height', F.FHeight));
        end;
      A.Sub_007ED704(TSpriteFrameDimensions(Byte(Sub_00895358(cSpriteFrameDimensionsNames,
        AN.Sub_00896BAC('Dimensions', cSpriteFrameDimensionsNames[Ord(A.FDimensions)]), Ord(A.FDimensions)))));
      A.Sub_007ED7B0(AN.Sub_00896A8C('Interval', A.FInterval));
      A.Sub_007ED7C0(AN.Sub_00896B1C('FrameRate', A.Sub_007ED80C));
      M := AN.Sub_008959F8('Margins');
      if M <> nil then
      begin
        A.FMargins.dep_007ED19C(M.Sub_00896A8C('Left', A.FMargins.FLeft));
        A.FMargins.dep_007ED1AC(M.Sub_00896A8C('Top', A.FMargins.FTop));
        A.FMargins.dep_007ED1BC(M.Sub_00896A8C('Right', A.FMargins.FRight));
        A.FMargins.dep_007ED1CC(M.Sub_00896A8C('Bottom', A.FMargins.FBottom));
      end;
      A.FImageWidth := AN.Sub_00896A8C('ImageWidth', A.FImageWidth);
      A.FImageHeight := AN.Sub_00896A8C('ImageHeight', A.FImageHeight);
      U := AN.Sub_008959F8('Uniforms');
      if U <> nil then
      begin
        A.Sub_007ED83C;
        TXDynamicUniforms(A.FUniforms).Sub_00859044(U);
      end
      else
        A.Sub_007ED858;
    end;
  S.dep_007EF780(Node.Sub_00896A8C('Interval', S.FInterval));
  S.dep_007EF830(Node.Sub_00896A8C('AnimationIndex', S.FAnimationIndex));
  S.dep_007EF89C(TSpriteAnimationMode(Byte(Sub_00895358(cSpriteAnimationModeNames,
    Node.Sub_00896BAC('AnimationMode', cSpriteAnimationModeNames[Ord(S.FAnimationMode)]),
    Ord(S.FAnimationMode)))));
  S.dep_007EF91C(Node.Sub_00896A8C('PixelRatio', S.FPixelRatio));
  S.dep_007EF930(Node.Sub_00896B1C('Rotation', S.FRotation));
  S.dep_007EF950(Node.Sub_008967B4('MirrorU', S.FMirrorU));
  S.dep_007EF960(Node.Sub_008967B4('MirrorV', S.FMirrorV));
  S.dep_007EF790(Node.Sub_00896B1C('FrameRate', S.dep_007EF7DC));
  S.Position.Sub_00890D00(Node.Sub_008974F4('Position', S.Position.Sub_00890D28, 3));
  S.Scale.Sub_00890D00(Node.Sub_008974F4('Scale', S.Scale.Sub_00890D28, 3));
  S.Direction.Sub_00890D00(Node.Sub_008974F4('Direction', S.Direction.Sub_00890D28, 3));
  S.Up.Sub_00890D00(Node.Sub_008974F4('Up', S.Up.Sub_00890D28, 3));
  S.SetVisible(Node.Sub_008967B4('Visible', S.Visible));
  FOnFrameState := Node.Sub_00896BAC('OnFrameState', FOnFrameState);
  FOnEndFrameState := Node.Sub_00896BAC('OnEndFrameState', FOnEndFrameState);
  FOnStartFrameState := Node.Sub_00896BAC('OnStartFrameState', FOnStartFrameState);
  FUnscale := Node.Sub_008967B4('Unscale', FUnscale);
  FUnrotate := Node.Sub_008967B4('Unrotate', FUnrotate);
  FUnposition := Node.Sub_008967B4('Unposition', FUnposition);
  FUseTLF := Node.Sub_008967B4('UseTLF', FUseTLF);
  FUseAnim := Node.Sub_008967B4('UseAnim', FUseAnim);
  FAnimIgnoreBlend := Node.Sub_008967B4('AnimIgnoreBlend', FAnimIgnoreBlend);
  FAnimNameOnly := Node.Sub_00896BAC('AnimNameOnly', FAnimNameOnly);
  FAnimIndOnly := Node.Sub_00896A8C('AnimIndOnly', FAnimIndOnly);
  FAnimStartFrame := Node.Sub_00896A8C('AnimStartFrame', FAnimStartFrame);
  FAnimEndFrame := Node.Sub_00896A8C('AnimEndFrame', FAnimEndFrame);
  FAnimFadeTime := Node.Sub_00896B1C('AnimFadeTime', FAnimFadeTime);
  S.FNoZWrite := Node.Sub_008967B4('NoZWrite', S.FNoZWrite);
  S.FNoZTest := Node.Sub_008967B4('NoZTest', S.FNoZTest);
  S.FUseLifeColor := Node.Sub_008967B4('UseLifeColor', S.FUseLifeColor);
  S.FStartColor.FColor := Node.Sub_00896CD4('StartColor', S.FStartColor.FColor, 4);
  S.FStartTime := Node.Sub_00896B1C('StartTime', S.FStartTime);
  S.FLifeColor.FColor := Node.Sub_00896CD4('LifeColor', S.FLifeColor.FColor, 4);
  S.FLifeTime := Node.Sub_00896B1C('LifeTime', S.FLifeTime);
  S.FEndColor.FColor := Node.Sub_00896CD4('EndColor', S.FEndColor.FColor, 4);
  S.FEndTime := Node.Sub_00896B1C('EndTime', S.FEndTime);
  S.FBirthTime := Node.Sub_00896B1C('BirthTime', S.FBirthTime);
  S.FCurrTime := Node.Sub_00896B1C('CurrTime', S.FCurrTime);
  FOnEndTimeState := Node.Sub_00896BAC('OnEndTimeState', FOnEndTimeState);
  S.FTimeLoop := Node.Sub_008967B4('TimeLoop', S.FTimeLoop);
  S.FTimeLoopBackward := Node.Sub_008967B4('TimeLoopBackward', S.FTimeLoopBackward);
  S.FTimeBounceBackward := Node.Sub_008967B4('TimeBounceBackward', S.FTimeBounceBackward);
  FOnEndTimeFree := Node.Sub_008967B4('OnEndTimeFree', FOnEndTimeFree);
  FOnEndTimeHide := Node.Sub_008967B4('OnEndTimeHide', FOnEndTimeHide);
  FOnEndTimeDisable := Node.Sub_008967B4('OnEndTimeDisable', FOnEndTimeDisable);
  FOnEndTimeFreeOwner := Node.Sub_008967B4('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
  FOnEndFrameFree := Node.Sub_008967B4('OnEndFrameFree', FOnEndFrameFree);
  FOnEndFrameHide := Node.Sub_008967B4('OnEndFrameHide', FOnEndFrameHide);
  FOnEndFrameDisable := Node.Sub_008967B4('OnEndFrameDisable', FOnEndFrameDisable);
  FOnEndFrameFreeOwner := Node.Sub_008967B4('OnEndFrameFreeOwner', FOnEndFrameFreeOwner);
  S.FStartPower := Node.Sub_00896B1C('StartPower', S.FStartPower);
  S.FEndPower := Node.Sub_00896B1C('EndPower', S.FEndPower);
  S.FTurn := Node.Sub_00896B1C('Turn', S.FTurn);
  S.FLerpScale := Node.Sub_008967B4('LerpScale', S.FLerpScale);
  S.FLerpRotation := Node.Sub_008967B4('LerpRotation', S.FLerpRotation);
  S.FStartScale := Node.Sub_00896B1C('StartScale', S.FStartScale);
  S.FStartRotation := Node.Sub_00896B1C('StartRotation', S.FStartRotation);
  S.FEndScale := Node.Sub_00896B1C('EndScale', S.FEndScale);
  S.FEndRotation := Node.Sub_00896B1C('EndRotation', S.FEndRotation);
  S.FSleepTime := Node.Sub_00896B1C('SleepTime', S.FSleepTime);
  S.FStartPosition := Node.Sub_008974F4('StartPosition', S.FStartPosition, 3);
  S.FEndPosition := Node.Sub_008974F4('EndPosition', S.FEndPosition, 3);
  S.FLerpPosition := Node.Sub_008967B4('LerpPosition', S.FLerpPosition);
  S.FLerpAround := Node.Sub_008967B4('LerpAround', S.FLerpAround);
  S.FTurnTime := Node.Sub_00896B1C('TurnTime', S.FTurnTime);
  S.FTurnDelta := Node.Sub_00896B1C('TurnDelta', S.FTurnDelta);
  S.FAlphaStartFactor := Node.Sub_00896B1C('AlphaStartFactor', S.FAlphaStartFactor);
  S.FAlphaEndFactor := Node.Sub_00896B1C('AlphaEndFactor', S.FAlphaEndFactor);
  S.FAlphaTime := Node.Sub_00896B1C('AlphaTime', S.FAlphaTime);
  S.FAlphaDelta := Node.Sub_00896B1C('AlphaDelta', S.FAlphaDelta);
  S.FAlphaPower := Node.Sub_00896B1C('AlphaPower', S.FAlphaPower);
  S.FAlphaReset := Node.Sub_008967B4('AlphaReset', S.FAlphaReset);
  S.FAlphaDisabled := Node.Sub_008967B4('AlphaDisabled', S.FAlphaDisabled);
  S.FAlphaInvisible := Node.Sub_008967B4('AlphaInvisible', S.FAlphaInvisible);
  S.FEnabled := Node.Sub_008967B4('Enabled', S.FEnabled);
  S.FAxisAligned := Node.Sub_008967B4('AxisAligned', S.FAxisAligned);
  S.FAxisAlignedX := Byte(Node.Sub_00896A8C('AxisAlignedX', S.FAxisAlignedX));
  S.FAxisAlignedY := Byte(Node.Sub_00896A8C('AxisAlignedY', S.FAxisAlignedY));
  S.FAxisAlignedToCamera := Node.Sub_008967B4('AxisAlignedToCamera', S.FAxisAlignedToCamera);
  S.FAxisAlignedToCamDir := Byte(Node.Sub_00896A8C('AxisAlignedToCamDir', S.FAxisAlignedToCamDir));
  S.FAxisAlignedToCamRot := Node.Sub_008974F4('AxisAlignedToCamRot', S.FAxisAlignedToCamRot, 3);
  S.Sub_007EFA3C;
  AX := Node.Sub_008959F8('AxisAlignedToCamAng');
  if (AX <> nil) and (AX.Sub_008959B0 > 0) then
  begin
    S.Sub_007EFA0C;
    for I := 0 to AX.Sub_008959B0 - 1 do
    begin
      It := AX.Sub_00895D5C(I);
      TVectorList(S.FField0122).Sub_004AA1CC(It.Sub_00896B1C('x', 0), It.Sub_00896B1C('y', 0),
        It.Sub_00896B1C('z', 0), It.Sub_00896B1C('w', 0));
    end;
  end;
  S.FAxisAlignedToCamEul := Node.Sub_00896A8C('AxisAlignedToCamEul', S.FAxisAlignedToCamEul);
  S.FPolygonOffsetFactor := Node.Sub_00896B1C('PolygonOffsetFactor', S.FPolygonOffsetFactor);
  S.FPolygonOffsetUnits := Node.Sub_00896B1C('PolygonOffsetUnits', S.FPolygonOffsetUnits);
  Result := True;
end;

{ 0x7F6CE0 }
function TOSWBAnimatedSpriteFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  Root, AN, Sub, FN, M, N4, N5: TOSWParserStruct;
  A: TSpriteAnimation;
  F: TSpriteAnimFrame;
  S: TOSWAnimatedSprite;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  S := FSprite;
  Node.Sub_008971C4('ClassName', ClassName);
  Node.Sub_008971C4('Name', Name);
  Node.Sub_008971C4('LibSourceName', Name);
  if FManager <> nil then
    Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
  Root := Node.Sub_00895430('Animations');
  for I := 0 to S.FAnimations.Count - 1 do
  begin
    AN := Root.Sub_00895430('*');
    A := TSpriteAnimation(Sub_004C49A8(S.FAnimations, I));
    AN.Sub_008970B0('CurrentFrame', A.FCurrentFrame);
    AN.Sub_008970B0('StartFrame', A.FStartFrame);
    AN.Sub_008970B0('EndFrame', A.FEndFrame);
    AN.Sub_008970B0('FrameWidth', A.FFrameWidth);
    AN.Sub_008970B0('FrameHeight', A.FFrameHeight);
    AN.Sub_008971C4('LibMaterialName', A.FLibMaterialName);
    Sub := AN.Sub_00895430('Frames');
    for J := 0 to A.FFrames.Count - 1 do
    begin
      FN := Sub.Sub_00895430('*');
      F := TSpriteAnimFrame(Sub_004C49A8(A.FFrames, J));
      FN.Sub_008970B0('OffsetX', F.FOffsetX);
      FN.Sub_008970B0('OffsetY', F.FOffsetY);
      FN.Sub_008970B0('Width', F.FWidth);
      FN.Sub_008970B0('Height', F.FHeight);
    end;
    AN.Sub_008971C4('Dimensions', cSpriteFrameDimensionsNames[Ord(A.FDimensions)]);
    AN.Sub_008970B0('Interval', A.FInterval);
    AN.Sub_0089713C('FrameRate', A.Sub_007ED80C);
    M := AN.Sub_00895430('Margins');
    M.Sub_008970B0('Left', A.FMargins.FLeft);
    M.Sub_008970B0('Top', A.FMargins.FTop);
    M.Sub_008970B0('Right', A.FMargins.FRight);
    M.Sub_008970B0('Bottom', A.FMargins.FBottom);
    AN.Sub_008970B0('ImageWidth', A.FImageWidth);
    AN.Sub_008970B0('ImageHeight', A.FImageHeight);
    if A.FUniforms <> nil then
      TXDynamicUniforms(A.FUniforms).Sub_00859088(AN.Sub_00895430('Uniforms'));
  end;
  Node.Sub_008970B0('Interval', S.FInterval);
  Node.Sub_008970B0('AnimationIndex', S.FAnimationIndex);
  Node.Sub_008971C4('AnimationMode', cSpriteAnimationModeNames[Ord(S.FAnimationMode)]);
  Node.Sub_008970B0('PixelRatio', S.FPixelRatio);
  Node.Sub_0089713C('Rotation', S.FRotation);
  Node.Sub_00896E90('MirrorU', S.FMirrorU);
  Node.Sub_00896E90('MirrorV', S.FMirrorV);
  Node.Sub_0089713C('FrameRate', S.dep_007EF7DC);
  Node.Sub_00897600('Position', S.Position.Sub_00890D28, 3);
  Node.Sub_00897600('Scale', S.Scale.Sub_00890D28, 3);
  Node.Sub_00897600('Direction', S.Direction.Sub_00890D28, 3);
  Node.Sub_00897600('Up', S.Up.Sub_00890D28, 3);
  Node.Sub_00896E90('Visible', S.Visible);
  Node.Sub_008971C4('OnFrameState', FOnFrameState);
  Node.Sub_008971C4('OnEndFrameState', FOnEndFrameState);
  Node.Sub_008971C4('OnStartFrameState', FOnStartFrameState);
  Node.Sub_00896E90('Unscale', FUnscale);
  Node.Sub_00896E90('Unrotate', FUnrotate);
  Node.Sub_00896E90('Unposition', FUnposition);
  Node.Sub_00896E90('UseTLF', FUseTLF);
  Node.Sub_00896E90('UseAnim', FUseAnim);
  Node.Sub_00896E90('AnimIgnoreBlend', FAnimIgnoreBlend);
  Node.Sub_008971C4('AnimNameOnly', FAnimNameOnly);
  Node.Sub_008970B0('AnimIndOnly', FAnimIndOnly);
  Node.Sub_008970B0('AnimStartFrame', FAnimStartFrame);
  Node.Sub_008970B0('AnimEndFrame', FAnimEndFrame);
  Node.Sub_0089713C('AnimFadeTime', FAnimFadeTime);
  Node.Sub_00896E90('NoZWrite', S.FNoZWrite);
  Node.Sub_00896E90('NoZTest', S.FNoZTest);
  Node.Sub_00896E90('UseLifeColor', S.FUseLifeColor);
  Node.Sub_008972DC('StartColor', S.FStartColor.FColor, 4);
  Node.Sub_0089713C('StartTime', S.FStartTime);
  Node.Sub_008972DC('LifeColor', S.FLifeColor.FColor, 4);
  Node.Sub_0089713C('LifeTime', S.FLifeTime);
  Node.Sub_008972DC('EndColor', S.FEndColor.FColor, 4);
  Node.Sub_0089713C('EndTime', S.FEndTime);
  Node.Sub_0089713C('BirthTime', S.FBirthTime);
  Node.Sub_0089713C('CurrTime', S.FCurrTime);
  Node.Sub_008971C4('OnEndTimeState', FOnEndTimeState);
  Node.Sub_00896E90('TimeLoop', S.FTimeLoop);
  Node.Sub_00896E90('TimeLoopBackward', S.FTimeLoopBackward);
  Node.Sub_00896E90('TimeBounceBackward', S.FTimeBounceBackward);
  Node.Sub_00896E90('OnEndTimeFree', FOnEndTimeFree);
  Node.Sub_00896E90('OnEndTimeHide', FOnEndTimeHide);
  Node.Sub_00896E90('OnEndTimeDisable', FOnEndTimeDisable);
  Node.Sub_00896E90('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
  Node.Sub_00896E90('OnEndFrameFree', FOnEndFrameFree);
  Node.Sub_00896E90('OnEndFrameHide', FOnEndFrameHide);
  Node.Sub_00896E90('OnEndFrameDisable', FOnEndFrameDisable);
  Node.Sub_00896E90('OnEndFrameFreeOwner', FOnEndFrameFreeOwner);
  Node.Sub_0089713C('StartPower', S.FStartPower);
  Node.Sub_0089713C('EndPower', S.FEndPower);
  Node.Sub_0089713C('Turn', S.FTurn);
  Node.Sub_00896E90('LerpScale', S.FLerpScale);
  Node.Sub_00896E90('LerpRotation', S.FLerpRotation);
  Node.Sub_0089713C('StartScale', S.FStartScale);
  Node.Sub_0089713C('StartRotation', S.FStartRotation);
  Node.Sub_0089713C('EndScale', S.FEndScale);
  Node.Sub_0089713C('EndRotation', S.FEndRotation);
  Node.Sub_0089713C('SleepTime', S.FSleepTime);
  Node.Sub_00897600('StartPosition', S.FStartPosition, 3);
  Node.Sub_00897600('EndPosition', S.FEndPosition, 3);
  Node.Sub_00896E90('LerpPosition', S.FLerpPosition);
  Node.Sub_00896E90('LerpAround', S.FLerpAround);
  Node.Sub_0089713C('TurnTime', S.FTurnTime);
  Node.Sub_0089713C('TurnDelta', S.FTurnDelta);
  Node.Sub_0089713C('AlphaStartFactor', S.FAlphaStartFactor);
  Node.Sub_0089713C('AlphaEndFactor', S.FAlphaEndFactor);
  Node.Sub_0089713C('AlphaTime', S.FAlphaTime);
  Node.Sub_0089713C('AlphaDelta', S.FAlphaDelta);
  Node.Sub_0089713C('AlphaPower', S.FAlphaPower);
  Node.Sub_00896E90('AlphaReset', S.FAlphaReset);
  Node.Sub_00896E90('AlphaDisabled', S.FAlphaDisabled);
  Node.Sub_00896E90('AlphaInvisible', S.FAlphaInvisible);
  Node.Sub_00896E90('Enabled', S.FEnabled);
  Node.Sub_00896E90('AxisAligned', S.FAxisAligned);
  Node.Sub_008970B0('AxisAlignedX', S.FAxisAlignedX);
  Node.Sub_008970B0('AxisAlignedY', S.FAxisAlignedY);
  Node.Sub_00896E90('AxisAlignedToCamera', S.FAxisAlignedToCamera);
  Node.Sub_008970B0('AxisAlignedToCamDir', S.FAxisAlignedToCamDir);
  Node.Sub_00897600('AxisAlignedToCamRot', S.FAxisAlignedToCamRot, 3);
  if (S.FField0122 <> nil) and (S.FField0122.Count > 0) then
  begin
    N4 := Node.Sub_00895430('AxisAlignedToCamAng');
    for I := 0 to S.FField0122.Count - 1 do
    begin
      N5 := N4.Sub_00895430('*');
      N5.Sub_0089713C('x', TVectorList(S.FField0122).Sub_004AA220(I)[0]);
      N5.Sub_0089713C('y', TVectorList(S.FField0122).Sub_004AA220(I)[1]);
      N5.Sub_0089713C('z', TVectorList(S.FField0122).Sub_004AA220(I)[2]);
      N5.Sub_0089713C('w', TVectorList(S.FField0122).Sub_004AA220(I)[3]);
    end;
  end;
  Node.Sub_008970B0('AxisAlignedToCamEul', S.FAxisAlignedToCamEul);
  Node.Sub_0089713C('PolygonOffsetFactor', S.FPolygonOffsetFactor);
  Node.Sub_0089713C('PolygonOffsetUnits', S.FPolygonOffsetUnits);
  Result := True;
end;

{ 0x7F80EC }
procedure TOSWBAnimatedSpriteFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FSprite.Visible and Sub_004CC5D8 then
  begin
    FSprite.FField0103 := Sub_004A6E64(Sub_004CCB68, 0, 1);
    FSprite.Sub_004CBF58(rci, True, False);
    FSprite.FField0103 := 1;
  end;
end;

{ 0x7F814C: renders here only when the manager has no renderer }
procedure TOSWBAnimatedSpriteFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ 0x7F8170 }
procedure TOSWBAnimatedSpriteFX.Sub_007F8170(var rci: TRenderContextInfo);
var
  M, N: TMatrix;
begin
  glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
  if FUnrotate or FUnposition then
    M := Sub_004CC5C8.Sub_004CA08C(FUnscale, FUnrotate, FUnposition)
  else if FUnscale then
    Sub_004CC5C8.Sub_004CA1E0(M)
  else
    M := Sub_004CC5C8.Sub_004CA154^;
  if FUseTLF then
    if Sub_004CC5C8 is TXGameObject then
      if TXGameObject(Sub_004CC5C8).Sub_007D00F0(N) then
        Sub_004A4438(N, M, M);
  Sub_004A4438(FSprite.Sub_004CC288^, M, M);
  glMultMatrixf(@M);
  if FSprite.FAxisAligned and FSprite.FAxisAlignedToCamera then
    FSprite.FField0123 := M;
end;

{ 0x7F825C }
procedure TOSWBAnimatedSpriteFX.Sub_007F825C(const AName: AnsiString; X, Y, Z, W: Single);
var
  Shader: TXCustomShader;
  I: Integer;
  SU: TXShaderUniform;
  U: TXDynamicUniform;
  V: TVector;
begin
  if FManager = nil then Exit;
  Shader := GameLightShader.Sub_0085AF74(FManager.FShaderID);
  if Shader = nil then Exit;
  I := ShaderUniformIndex(Shader, AName);
  SU := ShaderUniform(Shader, I);
  if SU = nil then Exit;
  if SU.F50 then Exit;
  Sub_007F83C8(Shader);
  U := TXDynamicUniforms(FShaderUniforms).Sub_00859148(I);
  if U = nil then Exit;
  Sub_004A21E8(V, X, Y, Z, W);
  U.FValue[0] := V;
end;

{ 0x7F8300 }
procedure TOSWBAnimatedSpriteFX.Sub_007F8300(const AName: AnsiString; var X, Y, Z, W: Single);
var
  Shader: TXCustomShader;
  I: Integer;
  SU: TXShaderUniform;
  U: TXDynamicUniform;
begin
  X := 0;
  Y := 0;
  Z := 0;
  W := 0;
  if (FManager = nil) or (FShaderUniforms = nil) then Exit;
  Shader := GameLightShader.Sub_0085AF74(FManager.FShaderID);
  if Shader = nil then Exit;
  I := ShaderUniformIndex(Shader, AName);
  SU := ShaderUniform(Shader, I);
  if (SU = nil) or SU.F50 then Exit;
  U := TXDynamicUniforms(FShaderUniforms).Sub_00859148(I);
  if U = nil then Exit;
  X := U.FValue[0][0];
  Y := U.FValue[0][1];
  Z := U.FValue[0][2];
  W := U.FValue[0][3];
end;

procedure TOSWBAnimatedSpriteFX.Sub_007F83B8;
begin
  if FShaderUniforms <> nil then
    Sub_0089151C(FShaderUniforms);
end;

{ 0x7F83C8 }
procedure TOSWBAnimatedSpriteFX.Sub_007F83C8(Shader: TObject);
var
  I: Integer;
  U: TXDynamicUniform;
  Src: TXCustomShader;
begin
  Src := TXCustomShader(Shader);
  if (FShaderUniforms = nil) and (Src <> nil) then
  begin
    FShaderUniforms := TXDynamicUniforms.Create;
    TXDynamicUniforms(FShaderUniforms).FOwner := Sub_004CC5C8;
    for I := 0 to Src.FUniforms.Count - 1 do
      if not ShaderUniform(Src, I).F50 then
      begin
        U := TXDynamicUniforms(FShaderUniforms).Sub_008590EC;
        U.FIndex := I;
        if ShaderUniform(Src, I).F51 then
          U.Sub_00858D84
        else
          U.FValue := ShaderUniform(Src, I).FValue;
      end;
  end;
end;

{ 0x7F8470 }
procedure TOSWBAnimatedSpriteFX.Sub_007F8470(var rci: TRenderContextInfo; Shader: TObject);
var
  I: Integer;
  E, D: TXDynamicUniform;
  AU: TXDynamicUniforms;
begin
  if (Shader <> nil) and (3 in rci.GLStates.SpecialTags) then
  begin
    if FShaderUniforms = nil then
      Sub_007F83C8(Shader);
    if (FSprite.dep_007EF9DC <> nil) and (FSprite.dep_007EF9DC.FUniforms <> nil) then
    begin
      AU := TXDynamicUniforms(FSprite.dep_007EF9DC.FUniforms);
      for I := 0 to AU.Sub_00859110 - 1 do
      begin
        E := AU.Sub_008590E0(I);
        D := TXDynamicUniforms(FShaderUniforms).Sub_00859148(E.FIndex);
        if D <> nil then
          D.FValue := E.FValue;
      end;
    end;
    TXCustomShader(Shader).Sub_0085A694(TXDynamicUniforms(FShaderUniforms));
  end;
end;

initialization
  RegisterOSWCollectionItemClass(TOSWBAnimatedSpriteFX);

finalization
  UnregisterOSWCollectionItemClass(TOSWBAnimatedSpriteFX);

end.
