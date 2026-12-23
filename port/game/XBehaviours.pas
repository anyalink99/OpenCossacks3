unit XBehaviours;
{$I oc3.inc}

{ Behaviours of the game objects (native unit XBehaviours): pool timeout, progress of children / state machines /
  condition machines, minimap primitives, multi-point ray cast, move-rotate-wave paths, rotation, tilt, physical
  fall, throw, throw-up, turn, roll, TLF animation, decal transform/children and delayed destruction. Every routine
  is translated from the recovered game code; the field layouts are those of the game (32-bit offsets in the
  comments of the classes declared here). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWCollection, OSWPersistentClasses, OSWScene, OSWSerializer,
  OSWMovement, OSWVectorLists, XGameObject, XStateMachine, XMiniMap;

type
  TXRotationBehaviour = class;
  TXThrowBehaviour = class;
  TXRayCastBehaviour = class;
  TXCondBehavList = class;
  TXConditionMachineBehaviour = class;

  TXPoolBehaviour = class(TOSWBehaviour)
  public { private in the native class; read by XDScriptGameObject }
    FTimeOut: Single;
    FPlayerRace: String;
    FPlayerName: String;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXThrowUpBehaviour = class(TOSWBehaviour)
  private
    FVelocity: TAffineVector;
    FGravity: TAffineVector;
    FTime: Single;
    FSpeedFactor: Single;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC72C(const AName: string): Single; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    class function UniqueItem: Boolean; override;
  end;

  TXDelayDestroyBehaviour = class(TOSWBehaviour)
  private
    FDelayTime: Single;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXTurnObjectBehaviour = class(TOSWBehaviour)
  private
    FTurnAngle: Single;
    FCurrentAngle: Single;
    FTimeInterval: Single;
    FEnabled: Boolean;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure SetEnabled(Value: Boolean);
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  published
    property TurnAngle: Single read FTurnAngle write FTurnAngle;
    property CurrentAngle: Single read FCurrentAngle write FCurrentAngle;
    property TimeInterval: Single read FTimeInterval write FTimeInterval;
    property Enabled: Boolean read FEnabled write SetEnabled;
  end;

  TXProgressChildrenBehaviour = class(TOSWBehaviour)
  public { t1b: read by XDScriptGameObject }
    FFullProgress: Boolean;
    FProgressObjects: TPersistentObjectList;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    function Sub_006148CC(I: Integer): TXGameObject;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_00614EA0(AObject: TObject);
    procedure Sub_00614EAC(AIndex: Integer);
    procedure Sub_00614EB8(AObject: TObject);
    procedure Sub_00614EC4;
    function Sub_00614ED0: Integer;
    function Sub_00614ED8(AObject: TObject): Integer;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXDecalChild = class(TObject)
  private
    FDecal: TOSWCustomSceneObject;               { 04 TXDecal }
    FPosition: TAffineVector;                    { 08 }
  public
    procedure Sub_00628784(AObject: TOSWBaseSceneObject);
  end;

  TXDecalChildrenBehaviour = class(TOSWBehaviour)
  private
    FDecals: TPersistentObjectList;
    FDoCleanOnDestroy: Boolean;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    function Sub_00629C20: TXDecalChild;
    function Sub_00629C44(ADecal: TOSWCustomSceneObject): TXDecalChild;
    function Sub_00629C6C(ADecal: TOSWCustomSceneObject; const APosition: TAffineVector): TXDecalChild;
    function Sub_00629C8C(const ALibName: AnsiString; const APosition: TAffineVector): TXDecalChild;
    procedure Sub_00629CE4(ADecal: TOSWCustomSceneObject);
    procedure Sub_00629D00(AIndex: Integer);
    procedure Sub_00629D24;
    procedure Sub_00629D30(ADecal: TOSWCustomSceneObject);
    procedure Sub_00629D4C(AIndex: Integer);
    procedure Sub_00629D7C;
    function Sub_00629DB8(ADecal: TOSWCustomSceneObject): Integer;
    function Sub_00629DF8(const AName: AnsiString): Integer;
    function Sub_00629E8C(AIndex: Integer): TXDecalChild;
    function Sub_00629EA8(const AName: AnsiString): TXDecalChild;
    function Sub_00629F00: Integer;
  end;

  { the item of the destroy list (class 0x613794) }
  TXDelayDestroyObject = class(TObject)
  private
    FDelay: Single;                              { 04 }
    FObject: TObject;                            { 08 }
  end;

  TXDelayDestroyListBehaviour = class(TOSWBehaviour)
  private
    FDestroyList: TPersistentObjectList;
    FCleanOnDestroy: Boolean;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    function Sub_0062B5B8: TXDelayDestroyObject;
    function Sub_0062B5DC(AObject: TObject): TXDelayDestroyObject;
    procedure Sub_0062B604(AObject: TObject);
    procedure Sub_0062B620(AIndex: Integer);
    procedure Sub_0062B644(AObject: TObject);
    procedure Sub_0062B660(AIndex: Integer);
    procedure Sub_0062B6B4;
    procedure Sub_0062B6C0;
    function Sub_0062B714(AObject: TObject): Integer;
    function Sub_0062B754(AIndex: Integer): TXDelayDestroyObject;
    function Sub_0062B77C: Integer;
  end;

  { the mode names are the game's table 0x8FA310 (five entries; rbmTargetObject follows the object) }
  TXRotationBehaviourMode = (rbmNone, rbmLoop, rbmToDirection, rbmToPosition, rbmTargetObject);

  TXRotationBehaviour = class(TOSWBehaviour)
  private
    FSpeed: Single;
    FUpVector: TAffineVector;
    FDirVector: TAffineVector;
    FLeftAngle: Single;
    FRightAngle: Single;
    FMode: TXRotationBehaviourMode;
    FTargetDir: TAffineVector;
    FTargetPos: TAffineVector;
    FTargetObject: TXGameObject;
    FReachedEvent: String;
    FReachedObject: TXGameObject;
    FReachedEpsilon: Single;
  public
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_0061DCB4(const ADir: TAffineVector): TAffineVector;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    class function UniqueItem: Boolean; override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure WriteToFiler(Writer: TWriter); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
  end;

  TXDecalTransformBehaviour = class(TOSWBehaviour)
  private
    FStartTime: Single;
    FStartScale: TAffineVector;
    FStartWidth: Single;
    FStartHeight: Single;
    FStartTexRoll: Single;
    FLifeTime: Single;
    FLifeScale: TAffineVector;
    FLifeWidth: Single;
    FLifeHeight: Single;
    FLifeTexRoll: Single;
    FEndTime: Single;
    FEndScale: TAffineVector;
    FEndWidth: Single;
    FEndHeight: Single;
    FEndTexRoll: Single;
    FTimeBegin: Single;
    FTimeCurr: Single;
    FLoop: Boolean;
    FDestroyOnEnd: Boolean;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC72C(const AName: string): Single; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXPhysicalFallBehaviour = class(TOSWBehaviour)
  private
    FSpeed: Single;
    FDeceleration: Single;
    FVSpeed: Single;
    FVSpeedSign: Integer;
    FVDeceleration: Single;
    FHeight: Single;
    FHSign: Integer;
    FDirection: TAffineVector;
    FDeltaTime: Single;
    FProgressDeltaTime: Single;
    FGravity: Single;
    FEnergyLoss: Single;
    FRotationSpeed: Single;
    FRotate: Boolean;
    FEnabled: Boolean;
    FFreeWhenDone: Boolean;
    FRadius: Single;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CC720; override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure SetEnabled(Value: Boolean);
    procedure SetProgressDeltaTime(Value: Single);
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  published
    property Speed: Single read FSpeed write FSpeed;
    property Deceleration: Single read FDeceleration write FDeceleration;
    property VSpeed: Single read FVSpeed write FVSpeed;
    property VSpeedSign: Integer read FVSpeedSign write FVSpeedSign;
    property VDeceleration: Single read FVDeceleration write FVDeceleration;
    property Height: Single read FHeight write FHeight;
    property HSign: Integer read FHSign write FHSign;
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property ProgressDeltaTime: Single read FProgressDeltaTime write SetProgressDeltaTime;
    property Gravity: Single read FGravity write FGravity;
    property EnergyLoss: Single read FEnergyLoss write FEnergyLoss;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property Rotate: Boolean read FRotate write FRotate;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property FreeWhenDone: Boolean read FFreeWhenDone write FFreeWhenDone;
  end;

  TXThrowBehaviour = class(TXPhysicalFallBehaviour)
  private
    FHSpeed: Single;
    FHDeceleration: Single;
    FIsThrown: Boolean;
    FFallen: Boolean;
    FRotateToTangent: Boolean;
    FTargetPosition: TAffineVector;
    FOnTerrainCollideEvent: String;
    FOnStopEvent: String;
    FOnceEnergyLoss: Single;
    FDecFactor: Single;
    FRayCastWater: Boolean;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CC720; override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC72C(const AName: string): Single; override;
    procedure Sub_004CC748(const AName: string; var X, Y, Z, W: Single); override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_0062404C;
    procedure Sub_0062415C;
    function Sub_006241E8: Boolean;
    function Sub_00624398: Boolean;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  published
    property HSpeed: Single read FHSpeed write FHSpeed;
    property HDeceleration: Single read FHDeceleration write FHDeceleration;
    property IsThrown: Boolean read FIsThrown write FIsThrown;
    property Fallen: Boolean read FFallen write FFallen;
    property RotateToTangent: Boolean read FRotateToTangent write FRotateToTangent;
    property DecFactor: Single read FDecFactor write FDecFactor;
    property RayCastWater: Boolean read FRayCastWater write FRayCastWater;
  end;

  TXTiltBehaviour = class(TOSWBehaviour)
  private
    FDeltaTime: Single;
    FProgressTime: Single;
    FMaxAngle: Single;
    FTiltKoef: Single;
    FPreviousDirection: TAffineVector;
    FReachHeight: Boolean;
    FHeight: Single;
    FReachHeightSpeed: Single;
    FLeftBorder: TAffineVector;
    FRightBorder: TAffineVector;
    FCalculatedBorders: Boolean;
    FSpeedDir: Integer;
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC72C(const AName: string): Single; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  published
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property MaxAngle: Single read FMaxAngle write FMaxAngle;
    property TiltKoef: Single read FTiltKoef write FTiltKoef;
    property ReachHeight: Boolean read FReachHeight write FReachHeight;
    property Height: Single read FHeight write FHeight;
    property ReachHeightSpeed: Single read FReachHeightSpeed write FReachHeightSpeed;
    property CalculatedBorders: Boolean read FCalculatedBorders write FCalculatedBorders;
    property SpeedDir: Integer read FSpeedDir write FSpeedDir;
  end;

  TXRayCastBehaviourWheel = class(TObject)
  private
    FPosition: TAffineVector;                    { 04 }
    FAbsolutePosition: TAffineVector;            { 10 }
    FMin: Single;                                { 1C }
    FMax: Single;                                { 20 }
    FStiffness: Single;                          { 24 }
  public
    function Sub_006142E4(AStruct: TOSWParserStruct): Boolean;
    function Sub_006143A0(AStruct: TOSWParserStruct): Boolean;
    procedure Sub_00614430(ASource: TXRayCastBehaviourWheel);
    procedure Sub_0061445C(Reader: TReader);
    procedure Sub_00614498(Writer: TWriter);
  end;

  TXRayCastBehaviourAxis = class(TObject)
  private
    FOwner: TXRayCastBehaviour;                  { 04 }
    FDir: TAffineVector;                         { 08 }
    FWheelLeft: TXRayCastBehaviourWheel;         { 14 }
    FWheelRight: TXRayCastBehaviourWheel;        { 18 }
  public
    constructor Create(AOwner: TXRayCastBehaviour);
    destructor Destroy; override;
    procedure Sub_00614578;
    function Sub_00614628(AStruct: TOSWParserStruct): Boolean;
    function Sub_00614690(AStruct: TOSWParserStruct): Boolean;
    procedure Sub_006146F8(ASource: TXRayCastBehaviourAxis);
    procedure Sub_00614730(Reader: TReader);
    procedure Sub_00614750(Writer: TWriter);
  end;

  { the height query of the ray cast: X and Z in, Y (the height) out; called through the method pointer at +$18 }
  TXRayCastGetHeightEvent = procedure(X: Single; var Y: Single; Z: Single) of object;

  TXRayCastBehaviour = class(TOSWBehaviour)
  private
    FAxis1: TXRayCastBehaviourAxis;              { 0C }
    FAxis2: TXRayCastBehaviourAxis;              { 10 }
    FOnGetHeight: TXRayCastGetHeightEvent;       { 18 }
  public
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure WriteToFiler(Writer: TWriter); override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    property OnGetHeight: TXRayCastGetHeightEvent read FOnGetHeight write FOnGetHeight;
  end;

  TXMiniMapPrimitiveBehaviour = class(TOSWBehaviour)
  private
    FEnabled: Boolean;                           { 0C }
    FAutoDestroy: Boolean;                       { 0D }
    FInterval: Integer;                          { 10 }
    FMMPrimitiveItemIndex: Integer;              { 14 }
    FPrimitiveIndex: Integer;                    { 18 }
    FProgress: Single;                           { 1C }
    FLastTime: Double;                           { 20 }
    FUpdateDirection: Boolean;                   { 28 }
    FUseCustomDir: Boolean;                      { 29 }
    FCustomDir: TAffineVector;                   { 2C }
    FIsGameObject: Boolean;                      { 38 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    function Sub_006150DC: TXPrimitive;
    procedure Sub_00615150(AIndex: Integer);
    procedure Sub_006151E4(AItem: TCollectionItem);
    function Sub_00615218: AnsiString;
    procedure Sub_00615270(const AName: AnsiString);
    procedure Sub_006152A4;
    function Sub_006152D8(const AName: AnsiString): TXPrimitive;
    function Sub_0061535C: TXPrimitive;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_00615DE0(ACreate: Boolean);
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXCondBehavNode = class(TObject)
  private
    FCondEval: Byte;                             { 04 }
    FCondTyp: Byte;                              { 05 }
    FCondComp: Byte;                             { 06 }
    FCondNeg: Byte;                              { 07 }
    FCondLogNext: Byte;                          { 08 }
    FCondLogChildren: Byte;                      { 09 }
    FStackKey: String;                           { 0C }
    FStackInd: Integer;                          { 10 }
    FValInt: Integer;                            { 14 }
    FValFloat: Single;                           { 18 }
    FValBool: Boolean;                           { 1C }
    FValStr: String;                             { 20 }
    FOwner: TXCondBehavList;                     { 24 }
    FChildren: TXCondBehavList;                  { 28 }
  public
    procedure Sub_00615F04(Writer: TWriter);
    procedure Sub_00615FB0(Reader: TReader);
    function Sub_006160B0: TXGameObject;
    function Sub_006160C4: TXStateMachine;
    procedure Sub_006160D8(const AKey: AnsiString);
    procedure Sub_00616118(AIndex: Integer);
    constructor Create(AOwner: TXCondBehavList);
    destructor Destroy; override;
    procedure Sub_0061625C(ASource: TXCondBehavNode);
    procedure Sub_006162C8(const AName: AnsiString; AValue: Boolean);
    procedure Sub_00616308(const AName: AnsiString; AValue: PtrInt);
    procedure Sub_00616378(const AName: AnsiString; AValue: Single);
    procedure Sub_006163C0(const AName, AValue: AnsiString);
    function Sub_006165BC(const AName: AnsiString): Boolean;
    function Sub_006165F8(const AName: AnsiString): PtrInt;
    function Sub_0061665C(const AName: AnsiString): Single;
    function Sub_006166A4(const AName: AnsiString): AnsiString;
    function Sub_00616878(AStruct: TOSWParserStruct): Boolean;
    function Sub_00616BC0(AStruct: TOSWParserStruct): Boolean;
    function Sub_00616DD8: Boolean;
  end;

  TXCondBehavList = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TXConditionMachineBehaviour;         { 08 }
  public
    procedure Sub_006172A4(Writer: TWriter);
    procedure Sub_006172E8(Reader: TReader);
    function Sub_0061731C: TXGameObject;
    function Sub_00617330: TXStateMachine;
    constructor Create(AOwner: TXConditionMachineBehaviour);
    destructor Destroy; override;
    procedure Sub_006173B8(ASource: TXCondBehavList);
    procedure Sub_00617404(var AIndex: Integer);
    procedure Sub_00617434(const AName: AnsiString; AValue: Boolean);
    procedure Sub_006174CC(const AName: AnsiString; AValue: PtrInt);
    procedure Sub_0061758C(const AName: AnsiString; AValue: Single);
    procedure Sub_00617628(const AName, AValue: AnsiString);
    function Sub_00617894(const AName: AnsiString): Boolean;
    function Sub_00617930(const AName: AnsiString): PtrInt;
    function Sub_006179F4(const AName: AnsiString): Single;
    function Sub_00617AA0(const AName: AnsiString): AnsiString;
    procedure Sub_00617CDC(AStruct: TOSWParserStruct);
    procedure Sub_00617D30(AStruct: TOSWParserStruct);
    function Sub_00617D90: Boolean;
    function Sub_00617E14(I: Integer): TXCondBehavNode;
    function Sub_00617E38: TXCondBehavNode;
    procedure Sub_00617E5C(I: Integer);
    procedure Sub_00617E74;
    function Sub_00617E80: Integer;
  end;

  TXConditionMachineBehaviour = class(TOSWBehaviour)
  private
    FCustomMachine: TXStateMachine;              { 0C }
    FStateIndex: Integer;                        { 10 }
    FInterval: Integer;                          { 14 }
    FDeltaTime: Single;                          { 18 }
    FEnabled: Boolean;                           { 1C }
    FConditions: TXCondBehavList;                { 20 }
    FProgressLastTime: Double;                   { 28 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    function Sub_00617FCC: AnsiString;
    procedure Sub_00617FFC(const AStateName: AnsiString);
    function Sub_00618024: TXGameObject;
    function Sub_0061804C: TXStateMachine;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_0061899C: Boolean;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXProgressStateMachineBehaviour = class(TOSWBehaviour)
  public { private in the native class; read by XDScriptGameObject }
    FStateMachine: TXStateMachine;               { 0C }
    FStateIndex: Integer;                        { 10 }
    FInterval: Integer;                          { 14 }
    FProgress: Single;                           { 18 }
    FStatic: Boolean;                            { 1C }
    FEnabled: Boolean;                           { 1D }
    FLastTime: Double;                           { 20 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Sub_00618C00;
    procedure Sub_00618C1C(AMachine: TXStateMachine);
    procedure Sub_00618C34(AMachine: TXStateMachine);
    function Sub_00618C64: AnsiString;
    procedure Sub_00618CA8(const AStateName: AnsiString);
    procedure Sub_00618CC8(AStatic: Boolean);
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXMoveRotateWaveBehaviour = class(TOSWMovement)
  private
    FPitchAngle: Single;                         { 30 }
    FRollAngle: Single;                          { 34 }
    FTurnAngle: Single;                          { 38 }
    FWavingAmpX: Single;                         { 3C }
    FWavingAmpY: Single;                         { 40 }
    FWavingAmpZ: Single;                         { 44 }
    FWavingFreqX: Single;                        { 48 }
    FWavingFreqY: Single;                        { 4C }
    FWavingFreqZ: Single;                        { 50 }
    FWaveTimeX: Single;                          { 54 }
    FWaveTimeY: Single;                          { 58 }
    FWaveTimeZ: Single;                          { 5C }
    FWaveSinCosX: Byte;                          { 60 }
    FWaveSinCosY: Byte;                          { 61 }
    FWaveSinCosZ: Byte;                          { 62 }
    FEnabled: Boolean;                           { 63 }
    FForceMatrixOnDestroy: Boolean;              { 64 }
    FOnStatePathTravelStart: String;             { 68 }
    FOnStatePathTravelStop: String;              { 6C }
    FOnStateAllPathTravelledOver: String;        { 70 }
    FMovementPathPosition: Byte;                 { 74 }
    FMovementPathScale: Byte;                    { 75 }
    FMovementPathRotate: Byte;                   { 76 }
    FOffsetTime: Single;                         { 78 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Sub_0061A854(Sender: TObject; Path: TOSWMovementPath);
    procedure Sub_0061A87C(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean);
    procedure Sub_0061A8A8(Sender: TObject);
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC72C(const AName: string): Single; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
  end;

  TXTLFAnimationBehaviour = class(TOSWBehaviour)
  public { private in the native class; read by XDScriptGameObject }
    FObjects: TPersistentObjectList;             { 0C }
    FMatrices: TMatrixList;                      { 10 }
    FTLFObject: TXGameObject;                    { 14 }
    FLastFrame: Integer;                         { 18 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Sub_00622194(AObject: TOSWBaseSceneObject);
    procedure Sub_006221C8(AObject: TOSWBaseSceneObject);
    procedure Sub_006221FC(AIndex: Integer);
    procedure Sub_00622230;
    procedure Sub_0062224C(AObject: TOSWBaseSceneObject);
    procedure Sub_0062228C(AIndex: Integer);
    procedure Sub_006222D0;
    procedure Assign(Source: TPersistent); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_00622818(AIndex: Integer): TXGameObject;
    function Sub_00622824: Integer;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
  published
    property TLFObject: TXGameObject read FTLFObject write FTLFObject;
  end;

  TXTLFAnimationChildrenBehaviour = class(TOSWBehaviour)
  public { private in the native class; read by XDScriptGameObject }
    FObjects: TPersistentObjectList;             { 0C }
    FMatrices: TMatrixList;                      { 10 }
    FTLFObject: TXGameObject;                    { 14 }
    FLastFrame: Integer;                         { 18 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Sub_0062504C(AObject: TOSWBaseSceneObject);
    procedure Sub_00625080(AObject: TOSWBaseSceneObject);
    procedure Sub_006250B4(AIndex: Integer);
    procedure Sub_006250E8;
    procedure Sub_00625104(AObject: TOSWBaseSceneObject);
    procedure Sub_00625144(AIndex: Integer);
    procedure Sub_00625188;
    procedure Assign(Source: TPersistent); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC790(const AName: string; AValue: PtrInt); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC738(const AName: string): PtrInt; override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_006256E0(AIndex: Integer): TXGameObject;
    function Sub_006256EC: Integer;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
  published
    property TLFObject: TXGameObject read FTLFObject write FTLFObject;
  end;

  TXRollBehaviour = class(TOSWBehaviour)
  private
    FRadius: Single;                             { 0C }
    FMoveDir: TAffineVector;                     { 10 }
    FRollDir: TAffineVector;                     { 1C }
    FLastPosition: TAffineVector;                { 28 }
    FOverrideTLFAnimation: Boolean;              { 34 }
    FAngle: Single;                              { 38 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CC5F8(const progressTime: TProgressTimes); override;
    class function FriendlyDescription: AnsiString; override;
    class function FriendlyName: AnsiString; override;
    class function UniqueItem: Boolean; override;
    procedure Sub_004CC784(const AName: string; AValue: Boolean); override;
    procedure Sub_004CC7C4(const AName: string; X, Y, Z: Single); override;
    procedure Sub_004CC788(const AName: string; AValue: Single); override;
    procedure Sub_004CC794(const AName: string; const AValue: string); override;
    function Sub_004CC728(const AName: string): Boolean; override;
    function Sub_004CC72C(const AName: string): Single; override;
    procedure Sub_004CC768(const AName: string; var X, Y, Z: Single); override;
    function Sub_004CC73C(const AName: string): string; override;
    function Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean; override;
    function Sub_004CC670(AStruct: TOSWParserStruct): Boolean; override;
  end;

const
  { value-name tables of the game (0x8FA310 .. 0x8FA398) }
  cRotationModeNames: array[0..4] of AnsiString =
    ('rbmNone', 'rbmLoop', 'rbmToDirection', 'rbmToPosition', 'rbmTargetObject');
  cCondEvalNames: array[0..2] of AnsiString = ('cbeAlways', 'cbeEvaluateStack', 'cbeEvaluateSTO');
  cCondTypNames: array[0..3] of AnsiString = ('cbtInteger', 'cbtFloat', 'cbtBoolean', 'cbtString');
  cCondCompNames: array[0..5] of AnsiString =
    ('cbcEqual', 'cbcLequal', 'cbcGequal', 'cbcLess', 'cbcGreater', 'cbcNotequal');
  cCondNegNames: array[0..1] of AnsiString = ('cbnPositive', 'cbnNegative');
  cCondLogNames: array[0..1] of AnsiString = ('cblAnd', 'cblOr');
  cWaveSinCosNames: array[0..2] of AnsiString = ('wscNone', 'wscSin', 'wscCos');
  cMovementPathPositionNames: array[0..2] of AnsiString = ('mppNone', 'mppUse', 'mppTranslate');
  cMovementPathScaleNames: array[0..2] of AnsiString = ('mpsNone', 'mpsUse', 'mpsScale');
  cMovementPathRotateNames: array[0..2] of AnsiString = ('mprNone', 'mprUse', 'mprAdd');
  cLineSplineModeNames: array[0..5] of AnsiString =
    ('lsmLines', 'lsmCubicSpline', 'lsmBezierSpline', 'lsmNURBSCurve', 'lsmSegments', 'lsmLoop');

implementation

uses
  D7Compare, OSWGeometry, OSWUtils, OSWVectorFileObjects, XMath, XProject, XPlayer, XGroup, XRace, XMMPrimitives,
  XStateMachineLibrary, XDateTimeManager, XSpacePartition, XTerrain, XTrackPoint, XDecal, XBaseActor, XDMScript,
  XLODProxyActor, XDScriptMisc;

type
  PAffineVector = ^TAffineVector;

function XBehavioursFindTLFObject(AOwner: TXGameObject; AIsChild: Boolean; AUID: Integer;
  const ACustomName, APlayerName: AnsiString): TXGameObject; forward;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPoolBehaviour                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x613C1C }
procedure TXPoolBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(FPlayerRace);
  Writer.WriteString(FPlayerName);
  Writer.WriteSingle(FTimeOut);
end;

{ 0x613C58 }
procedure TXPoolBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FPlayerRace := Reader.ReadString;
  FPlayerName := Reader.ReadString;
  FTimeOut := Reader.ReadSingle;
end;

{ 0x613CE0 }
constructor TXPoolBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTimeOut := 0;
  FPlayerRace := 'misc';
  FPlayerName := '@pool';
end;

{ 0x613D54 }
procedure TXPoolBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXPoolBehaviour then
  begin
    FTimeOut := TXPoolBehaviour(Source).FTimeOut;
    FPlayerRace := TXPoolBehaviour(Source).FPlayerRace;
    FPlayerName := TXPoolBehaviour(Source).FPlayerName;
  end;
  inherited Assign(Source);
end;

{ 0x613D98 }
class function TXPoolBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXPoolBehaviour';
end;

{ 0x613DC4 }
class function TXPoolBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXPoolBehaviour';
end;

{ 0x613DF0 }
class function TXPoolBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x613DF4 }
procedure TXPoolBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if not SameText(AName, 'TimeOut') then Exit;
  FTimeOut := AValue;
end;

{ 0x613E2C }
procedure TXPoolBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if SameText(AName, 'PlayerRace') then
    FPlayerRace := AValue
  else
  begin
    if not SameText(AName, 'PlayerName') then Exit;
    FPlayerName := AValue;
  end;
end;

{ 0x613ED4 }
function TXPoolBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'TimeOut') then
    Result := FTimeOut
  else
    Result := 0;
end;

{ 0x613F10 }
function TXPoolBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'PlayerRace') then
    Result := FPlayerRace
  else if SameText(AName, 'PlayerName') then
    Result := FPlayerName
  else
    Result := '';
end;

{ 0x613F84 }
function TXPoolBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FPlayerRace := AStruct.Sub_00896BAC('PlayerRace', FPlayerRace);
    FPlayerName := AStruct.Sub_00896BAC('PlayerName', FPlayerName);
    FTimeOut := AStruct.Sub_00896B1C('TimeOut', FTimeOut);
    Result := True;
  end;
end;

{ 0x61408C }
function TXPoolBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_008971C4('PlayerRace', FPlayerRace);
    AStruct.Sub_008971C4('PlayerName', FPlayerName);
    AStruct.Sub_0089713C('TimeOut', FTimeOut);
    Result := True;
  end;
end;

{ 0x6141A0: when the time-out runs out, the owner game object joins the group named like itself of the player
  FPlayerName (created with race FPlayerRace if missing), then the behaviour frees itself. }
procedure TXPoolBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  GO: TXGameObject;
  Players: TXPlayers;
  Player: TXPlayer;
  Group: TXGroup;
begin
  FTimeOut := FTimeOut - progressTime.deltaTime;
  if FTimeOut < 0 then
  begin
    if OwnerBaseSceneObject is TXGameObject then
    begin
      GO := TXGameObject(OwnerBaseSceneObject);
      Players := TXPlayer(GO.FOwnerPlayer).FOwner;
      Player := Players.Sub_0078F90C(FPlayerName);
      if Player = nil then
      begin
        Player := Players.Sub_0078FE38;
        Player.Sub_0078E320(TXRaces(Players.Sub_0078F8BC).Sub_00572DF0(FPlayerRace));
        Player.FName := FPlayerName;
        Player.Sub_0078E444(2);
        Player.FEnabled := True;
        Player.FStatic := True;
      end;
      Group := TXGroups(Player.FGroups).Sub_007C0104(GO.Sub_007C7DB8);
      if Group = nil then
      begin
        Group := Player.Sub_0078EE04;
        Group.FName := GO.Sub_007C7DB8;
        Group.FEnabled := False;
      end;
      Group.Sub_007B1D74(GO);
    end;
    Free;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXProgressChildrenBehaviour                                                                                      }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x614770 }
procedure TXProgressChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FFullProgress);
  Writer.WriteInteger(Sub_00614ED0);
  for I := 0 to Sub_00614ED0 - 1 do
    Writer.WriteString(Sub_006148CC(I).Sub_007C7D48);
end;

{ 0x614818 }
procedure TXProgressChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  S: AnsiString;
  N, I: Integer;
  O: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FFullProgress := Reader.ReadBoolean;
  N := Reader.ReadInteger;
  Sub_00614EC4;
  for I := 0 to N - 1 do
  begin
    S := Reader.ReadString;
    if OwnerBaseSceneObject <> nil then
      O := TXGameObject(OwnerBaseSceneObject).Sub_007CCD38(S, True)
    else
      O := nil;
    if O <> nil then
      Sub_00614EA0(O);
  end;
end;

{ 0x6148CC }
function TXProgressChildrenBehaviour.Sub_006148CC(I: Integer): TXGameObject;
begin
  if (I >= 0) and (I < FProgressObjects.Count) then
    Result := TXGameObject(FProgressObjects.Items[I])
  else
    Result := nil;
end;

{ 0x6148F0 }
constructor TXProgressChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FProgressObjects := TPersistentObjectList.Create;
  FFullProgress := True;
end;

{ 0x614938 }
destructor TXProgressChildrenBehaviour.Destroy;
begin
  FProgressObjects.Free;
  inherited Destroy;
end;

{ 0x614968 }
procedure TXProgressChildrenBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXProgressChildrenBehaviour then
  begin
    FProgressObjects.Assign(TXProgressChildrenBehaviour(Source).FProgressObjects);
    FFullProgress := TXProgressChildrenBehaviour(Source).FFullProgress;
  end;
  inherited Assign(Source);
end;

{ 0x6149A0 }
class function TXProgressChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXProgressChildrenBehaviour Description';
end;

{ 0x6149E4 }
class function TXProgressChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXProgressChildrenBehaviour';
end;

{ 0x614A1C }
class function TXProgressChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x614A20 }
procedure TXProgressChildrenBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if not SameText(AName, 'FullProgress') then Exit;
  FFullProgress := AValue;
end;

{ 0x614A58 }
procedure TXProgressChildrenBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'Add') then
    Sub_00614EA0(TObject(AValue))
  else if SameText(AName, 'Delete') then
    Sub_00614EAC(Integer(AValue))
  else if SameText(AName, 'Remove') then
    Sub_00614EB8(TObject(AValue))
  else
  begin
    if not SameText(AName, 'Clear') then Exit;
    Sub_00614EC4;
  end;
end;

{ 0x614B0C }
function TXProgressChildrenBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'FullProgress') then
  begin
    Result := FFullProgress;
    Exit;
  end;
  Result := False;
end;

{ 0x614B48: 'Clear' returns an undefined value in the game (EAX after the call); 0 here. }
function TXProgressChildrenBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'Clear') then
  begin
    Sub_00614EC4;
    Result := 0;
  end
  else if SameText(AName, 'Count') then
    Result := Sub_00614ED0
  else
    Result := -1;
end;

{ 0x614BAC }
function TXProgressChildrenBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  Arr, Item: TOSWParserStruct;
  O: TXGameObject;
  S2: AnsiString;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FFullProgress := AStruct.Sub_008967B4('FullProgress', FFullProgress);
    Arr := AStruct.Sub_008959F8('ProgressObjects');
    if (Arr <> nil) and (OwnerBaseSceneObject <> nil) then
    begin
      Sub_00614EC4;
      for I := 0 to Arr.Sub_008959B0 - 1 do
      begin
        Item := Arr.Sub_00895D5C(I);
        S2 := Item.Sub_00896BAC('CustomName', '');
        O := TXGameObject(OwnerBaseSceneObject).Sub_007CCD38(S2, True);
        if O <> nil then
          Sub_00614EA0(O);
      end;
    end;
    Result := True;
  end;
end;

{ 0x614D10 }
function TXProgressChildrenBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  Node, Child: TOSWParserStruct;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_00896E90('FullProgress', FFullProgress);
    if Sub_00614ED0 > 0 then
    begin
      Node := AStruct.Sub_00895430('ProgressObjects');
      for I := 0 to Sub_00614ED0 - 1 do
      begin
        Child := Node.Sub_00895430('*');
        Child.Sub_008971C4('CustomName', Sub_006148CC(I).Sub_007C7D48);
      end;
    end;
    Result := True;
  end;
end;

{ 0x614EA0 }
procedure TXProgressChildrenBehaviour.Sub_00614EA0(AObject: TObject);
begin
  FProgressObjects.Add(AObject);
end;

{ 0x614EAC }
procedure TXProgressChildrenBehaviour.Sub_00614EAC(AIndex: Integer);
begin
  FProgressObjects.Delete(AIndex);
end;

{ 0x614EB8 }
procedure TXProgressChildrenBehaviour.Sub_00614EB8(AObject: TObject);
begin
  FProgressObjects.Remove(AObject);
end;

{ 0x614EC4 }
procedure TXProgressChildrenBehaviour.Sub_00614EC4;
begin
  FProgressObjects.Clear;
end;

{ 0x614ED0 }
function TXProgressChildrenBehaviour.Sub_00614ED0: Integer;
begin
  Result := FProgressObjects.Count;
end;

{ 0x614ED8 }
function TXProgressChildrenBehaviour.Sub_00614ED8(AObject: TObject): Integer;
begin
  Result := FProgressObjects.IndexOf(AObject);
end;

{ 0x614F44 (with the nested routine 0x614EE4, written from the disassembly): with FFullProgress every game object
  below the owner (depth first, last child first) progresses, else only the listed objects. }
procedure TXProgressChildrenBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);

  procedure ProgressChildren(AObject: TOSWBaseSceneObject);
  var
    I: Integer;
  begin
    for I := AObject.Count - 1 downto 0 do
      if AObject.Children[I] is TXGameObject then
      begin
        TXGameObject(AObject.Children[I]).Sub_007C4DB0(progressTime);
        ProgressChildren(AObject.Children[I]);
      end;
  end;

var
  I: Integer;
begin
  if FFullProgress then
    ProgressChildren(OwnerBaseSceneObject)
  else
    for I := FProgressObjects.Count - 1 downto 0 do
      TXGameObject(FProgressObjects.Items[I]).Sub_007C4DB0(progressTime);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXMiniMapPrimitiveBehaviour                                                                                      }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x614F90 }
procedure TXMiniMapPrimitiveBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(Sub_00615218);
  Writer.WriteInteger(FInterval);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteBoolean(FAutoDestroy);
  Writer.WriteBoolean(FUpdateDirection);
  Writer.WriteBoolean(FUseCustomDir);
  Writer.Write(FCustomDir, 12);
end;

{ 0x615034 }
procedure TXMiniMapPrimitiveBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Sub_00615270(Reader.ReadString);
  FInterval := Reader.ReadInteger;
  FEnabled := Reader.ReadBoolean;
  FAutoDestroy := Reader.ReadBoolean;
  FUpdateDirection := Reader.ReadBoolean;
  FUseCustomDir := Reader.ReadBoolean;
  Reader.Read(FCustomDir, 12);
  Sub_0061535C;
end;

{ 0x6150DC: the mini-map primitive item this behaviour owns, or nil (FPrimitiveIndex is reset when the item does
  not belong to the owner any more). }
function TXMiniMapPrimitiveBehaviour.Sub_006150DC: TXPrimitive;
var
  L: TXMiniMap;
begin
  L := TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap);
  if FPrimitiveIndex = -1 then
  begin
    Result := nil;
    Exit;
  end;
  if (FPrimitiveIndex >= 0) and (FPrimitiveIndex < L.Sub_007745D0) and (L.Sub_007745B0(FPrimitiveIndex) <> nil) and
     (L.Sub_007745B0(FPrimitiveIndex).Member1097 = OwnerBaseSceneObject) then
    Result := L.Sub_007745B0(FPrimitiveIndex)
  else
  begin
    Result := nil;
    FPrimitiveIndex := -1;
  end;
end;

{ 0x615150 }
procedure TXMiniMapPrimitiveBehaviour.Sub_00615150(AIndex: Integer);
var
  L: TXMiniMap;
  It: TXPrimitive;
begin
  L := TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap);
  It := Sub_006150DC;
  if It <> nil then
    L.Sub_00774644(FPrimitiveIndex);
  if (AIndex >= 0) and (AIndex < L.Sub_007745D0) then
  begin
    FPrimitiveIndex := AIndex;
    It := L.Sub_007745B0(FPrimitiveIndex);
    if It <> nil then
    begin
      It.Member1097 := OwnerBaseSceneObject;
      if (FMMPrimitiveItemIndex >= 0) and (FMMPrimitiveItemIndex < L.FPrimitives.Count) then
        It.PrimitiveIndex := FMMPrimitiveItemIndex
      else
        FMMPrimitiveItemIndex := It.PrimitiveIndex;
      FEnabled := True;
    end;
  end
  else
    FPrimitiveIndex := -1;
end;

{ 0x6151E4 }
procedure TXMiniMapPrimitiveBehaviour.Sub_006151E4(AItem: TCollectionItem);
var
  It: TXPrimitive;
begin
  TXProject(GProject).GetGuiBaseControl;
  if AItem = nil then Exit;
  FMMPrimitiveItemIndex := AItem.Index;
  It := Sub_006150DC;
  if It = nil then Exit;
  It.PrimitiveIndex := FMMPrimitiveItemIndex;
end;

{ 0x615218 }
function TXMiniMapPrimitiveBehaviour.Sub_00615218: AnsiString;
var
  L: TXMiniMap;
begin
  L := TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap);
  if (FMMPrimitiveItemIndex >= 0) and (FMMPrimitiveItemIndex < L.FPrimitives.Count) then
    Result := L.FPrimitives.Sub_005A1F60(FMMPrimitiveItemIndex).Name
  else
    Result := '';
end;

{ 0x615270 }
procedure TXMiniMapPrimitiveBehaviour.Sub_00615270(const AName: AnsiString);
begin
  Sub_006151E4(TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap).FPrimitives.Sub_005A1F74(AName));
end;

{ 0x6152A4 }
procedure TXMiniMapPrimitiveBehaviour.Sub_006152A4;
begin
  if Sub_006150DC <> nil then
    TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap).Sub_00774644(FPrimitiveIndex);
  FPrimitiveIndex := -1;
end;

{ 0x6152D8 }
function TXMiniMapPrimitiveBehaviour.Sub_006152D8(const AName: AnsiString): TXPrimitive;
var
  L: TXMiniMap;
  P: TCollectionItem;
  I: Integer;
begin
  L := TXMiniMap(TXProject(GProject).GetGuiBaseControl.FMiniMap);
  Result := Sub_006150DC;
  if Result = nil then
  begin
    Result := L.Sub_007744CC(AName);
    if Result <> nil then
    begin
      FMMPrimitiveItemIndex := Result.PrimitiveIndex;
      FPrimitiveIndex := Result.ListIndex;
      Result.Member1097 := OwnerBaseSceneObject;
      FEnabled := True;
      Sub_00615DE0(False);
    end;
  end
  else
  begin
    P := L.FPrimitives.Sub_005A1F74(AName);
    if P <> nil then
    begin
      I := P.Index;
      FMMPrimitiveItemIndex := I;
      Result.PrimitiveIndex := I;
    end;
  end;
end;

{ 0x61535C }
function TXMiniMapPrimitiveBehaviour.Sub_0061535C: TXPrimitive;
begin
  Result := Sub_006152D8(Sub_00615218);
end;

{ 0x6153AC }
constructor TXMiniMapPrimitiveBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FEnabled := False;
  FInterval := 250;
  FMMPrimitiveItemIndex := -1;
  FPrimitiveIndex := -1;
  FProgress := 0;
  FLastTime := 0;
  FAutoDestroy := True;
  FUpdateDirection := True;
  FUseCustomDir := False;
  FCustomDir := XVector;
  FIsGameObject := OwnerBaseSceneObject is TXGameObject;
end;

{ 0x615440 }
destructor TXMiniMapPrimitiveBehaviour.Destroy;
begin
  Sub_006152A4;
  inherited Destroy;
end;

{ 0x61546C }
procedure TXMiniMapPrimitiveBehaviour.Assign(Source: TPersistent);
var
  S: TXMiniMapPrimitiveBehaviour;
begin
  if Source is TXMiniMapPrimitiveBehaviour then
  begin
    S := TXMiniMapPrimitiveBehaviour(Source);
    Sub_006152D8(S.Sub_00615218);
    FInterval := S.FInterval;
    FAutoDestroy := S.FAutoDestroy;
    FEnabled := S.FEnabled;
    FUpdateDirection := S.FUpdateDirection;
    FUseCustomDir := S.FUseCustomDir;
    FCustomDir := S.FCustomDir;
  end;
  inherited Assign(Source);
end;

{ 0x61550C }
class function TXMiniMapPrimitiveBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXMiniMapPrimitiveBehaviour';
end;

{ 0x615544 }
class function TXMiniMapPrimitiveBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXMiniMapPrimitiveBehaviour Description';
end;

{ 0x615588 }
class function TXMiniMapPrimitiveBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x61558C }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Enabled') then
    FEnabled := AValue
  else if SameText(AName, 'AutoDestroy') then
    FAutoDestroy := AValue
  else if SameText(AName, 'UpdateDirection') then
    FUpdateDirection := AValue
  else
  begin
    if not SameText(AName, 'UseCustomDir') then Exit;
    FUseCustomDir := AValue;
  end;
end;

{ 0x615640 }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'Interval') then
    FInterval := AValue
  else
  begin
    if not SameText(AName, 'PrimitiveIndex') then Exit;
    Sub_00615150(AValue);
  end;
end;

{ 0x6156A8 }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if SameText(AName, 'MMPrimitiveItemName') or SameText(AName, 'Name') then
    Sub_00615270(AValue)
  else if SameText(AName, 'ReleasePrimitive') or SameText(AName, 'Release') then
    Sub_006152A4
  else if SameText(AName, 'GetOrCreatePrimitive') or SameText(AName, 'GetOrCreate') then
    if AValue = '' then
      Sub_0061535C
    else
      Sub_006152D8(AValue);
end;

{ 0x615808 }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'CustomDir') then
    FCustomDir := AffineVectorMake(X, Y, Z);
end;

{ 0x615864 }
function TXMiniMapPrimitiveBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Enabled') then
    Result := FEnabled
  else if SameText(AName, 'AutoDestroy') then
    Result := FAutoDestroy
  else if SameText(AName, 'UpdateDirection') then
    Result := FUpdateDirection
  else if SameText(AName, 'UseCustomDir') then
    Result := FUseCustomDir
  else
    Result := False;
end;

{ 0x615918 }
function TXMiniMapPrimitiveBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'Interval') then
  begin
    Result := FInterval;
    Exit;
  end;
  if SameText(AName, 'PrimitiveIndex') then
    Result := FPrimitiveIndex
  else
    Result := 0;
end;

{ 0x61597C }
function TXMiniMapPrimitiveBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'MMPrimitiveItemName') or SameText(AName, 'Name') then
    Result := Sub_00615218
  else
    Result := '';
end;

{ 0x6159E8 }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if not SameText(AName, 'CustomDir') then Exit;
  X := FCustomDir[0];
  Y := FCustomDir[1];
  Z := FCustomDir[2];
end;

{ 0x615A34 }
function TXMiniMapPrimitiveBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    Sub_00615270(AStruct.Sub_00896BAC('MMPrimitiveItemName', Sub_00615218));
    FInterval := AStruct.Sub_00896A8C('Interval', FInterval);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    FAutoDestroy := AStruct.Sub_008967B4('AutoDestroy', FAutoDestroy);
    FUpdateDirection := AStruct.Sub_008967B4('UpdateDirection', FUpdateDirection);
    FUseCustomDir := AStruct.Sub_008967B4('UseCustomDir', FUseCustomDir);
    FCustomDir := AStruct.Sub_008974F4('CustomDir', FCustomDir, 3);
    Sub_0061535C;
    Result := True;
  end;
end;

{ 0x615C08 }
function TXMiniMapPrimitiveBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_008971C4('MMPrimitiveItemName', Sub_00615218);
    AStruct.Sub_008970B0('Interval', FInterval);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    AStruct.Sub_00896E90('AutoDestroy', FAutoDestroy);
    AStruct.Sub_00896E90('UpdateDirection', FUpdateDirection);
    AStruct.Sub_00896E90('UseCustomDir', FUseCustomDir);
    AStruct.Sub_00897600('CustomDir', FCustomDir, 3);
    Result := True;
  end;
end;

{ 0x615DE0: moves the primitive item to the owner's position and turns it after the owner's direction (or the
  custom direction). }
procedure TXMiniMapPrimitiveBehaviour.Sub_00615DE0(ACreate: Boolean);
var
  It: TXPrimitive;
  O: TOSWBaseSceneObject;
begin
  It := Sub_006150DC;
  if (It = nil) and ACreate then
    It := Sub_0061535C;
  if It <> nil then
  begin
    O := OwnerBaseSceneObject;
    It.Sub_00776464(O.Position.X, O.Position.Z);
    if FUpdateDirection then
    begin
      if FIsGameObject then
        It.Sub_00776478(TXGameObject(O).Sub_007CC45C[0], TXGameObject(O).Sub_007CC45C[2])
      else
        It.Sub_00776478(O.Direction.X, O.Direction.Z);
    end
    else if FUseCustomDir then
      It.Sub_00776478(FCustomDir[0], FCustomDir[2]);
  end;
end;

{ 0x615E84 }
procedure TXMiniMapPrimitiveBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
begin
  if (progressTime.newTime > FLastTime) and (FInterval > 0) and FEnabled then
  begin
    FProgress := TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * (progressTime.deltaTime * 1000) /
      FInterval + FProgress;
    if FProgress > 1 then
    begin
      T := Sub_004A69FC(FProgress);
      Sub_00615DE0(True);
      FProgress := T;
    end;
    FLastTime := progressTime.newTime;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXCondBehavNode                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x615F04 }
procedure TXCondBehavNode.Sub_00615F04(Writer: TWriter);
begin
  Writer.Write(FCondEval, 1);
  Writer.Write(FCondTyp, 1);
  Writer.Write(FCondComp, 1);
  Writer.Write(FCondNeg, 1);
  Writer.Write(FCondLogNext, 1);
  Writer.Write(FCondLogChildren, 1);
  Writer.WriteString(FStackKey);
  Writer.WriteInteger(FStackInd);
  Writer.WriteInteger(FValInt);
  Writer.WriteSingle(FValFloat);
  Writer.WriteBoolean(FValBool);
  Writer.WriteString(FValStr);
  FChildren.Sub_006172A4(Writer);
end;

{ 0x615FB0 }
procedure TXCondBehavNode.Sub_00615FB0(Reader: TReader);
begin
  Reader.Read(FCondEval, 1);
  Reader.Read(FCondTyp, 1);
  Reader.Read(FCondComp, 1);
  Reader.Read(FCondNeg, 1);
  Reader.Read(FCondLogNext, 1);
  Reader.Read(FCondLogChildren, 1);
  Sub_006160D8(Reader.ReadString);
  Sub_00616118(Reader.ReadInteger);
  FValInt := Reader.ReadInteger;
  FValFloat := Reader.ReadSingle;
  FValBool := Reader.ReadBoolean;
  FValStr := Reader.ReadString;
  FChildren.Sub_006172E8(Reader);
end;

{ 0x6160B0 }
function TXCondBehavNode.Sub_006160B0: TXGameObject;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_0061731C
  else
    Result := nil;
end;

{ 0x6160C4 }
function TXCondBehavNode.Sub_006160C4: TXStateMachine;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_00617330
  else
    Result := nil;
end;

{ 0x6160D8 }
procedure TXCondBehavNode.Sub_006160D8(const AKey: AnsiString);
begin
  FStackKey := AKey;
  if Sub_006160C4 <> nil then
  begin
    FStackInd := Sub_006160C4.FStack.Sub_00865338(FStackKey);
    Exit;
  end;
  FStackInd := -1;
end;

{ 0x616118 }
procedure TXCondBehavNode.Sub_00616118(AIndex: Integer);
begin
  FStackInd := AIndex;
  if Sub_006160C4 <> nil then
    FStackKey := Sub_006160C4.FStack.Sub_00865374(FStackInd)
  else
    FStackKey := '';
end;

{ 0x616188 }
constructor TXCondBehavNode.Create(AOwner: TXCondBehavList);
begin
  inherited Create;
  FCondEval := 0;
  FCondTyp := 0;
  FCondComp := 0;
  FCondNeg := 0;
  FCondLogNext := 0;
  FCondLogChildren := 0;
  FStackKey := '';
  FStackInd := -1;
  FValInt := 0;
  FValFloat := 0;
  FValBool := True;
  FValStr := '';
  FOwner := AOwner;
  if FOwner <> nil then
    FChildren := TXCondBehavList.Create(FOwner.FOwner)
  else
    FChildren := TXCondBehavList.Create(nil);
end;

{ 0x61622C (written from the disassembly) }
destructor TXCondBehavNode.Destroy;
begin
  FChildren.Free;
  inherited Destroy;
end;

{ 0x61625C }
procedure TXCondBehavNode.Sub_0061625C(ASource: TXCondBehavNode);
begin
  if ASource = nil then Exit;
  FCondEval := ASource.FCondEval;
  FCondTyp := ASource.FCondTyp;
  FCondComp := ASource.FCondComp;
  FCondNeg := ASource.FCondNeg;
  FCondLogNext := ASource.FCondLogNext;
  FCondLogChildren := ASource.FCondLogChildren;
  FStackKey := ASource.FStackKey;
  FStackInd := ASource.FStackInd;
  FValInt := ASource.FValInt;
  FValFloat := ASource.FValFloat;
  FValBool := ASource.FValBool;
  FValStr := ASource.FValStr;
  FChildren.Sub_006173B8(ASource.FChildren);
end;

{ 0x6162C8 }
procedure TXCondBehavNode.Sub_006162C8(const AName: AnsiString; AValue: Boolean);
begin
  if SameText(AName, 'ValBool') then
    FValBool := AValue
  else
    FChildren.Sub_00617434(AName, AValue);
end;

{ 0x616308 }
procedure TXCondBehavNode.Sub_00616308(const AName: AnsiString; AValue: PtrInt);
begin
  if SameText(AName, 'StackInd') then
    Sub_00616118(AValue)
  else if SameText(AName, 'ValInt') then
    FValInt := AValue
  else
    FChildren.Sub_006174CC(AName, AValue);
end;

{ 0x616378 }
procedure TXCondBehavNode.Sub_00616378(const AName: AnsiString; AValue: Single);
begin
  if SameText(AName, 'ValFloat') then
    FValFloat := AValue
  else
    FChildren.Sub_0061758C(AName, AValue);
end;

{ 0x6163C0 }
procedure TXCondBehavNode.Sub_006163C0(const AName, AValue: AnsiString);
begin
  if SameText(AName, 'CondEval') then
    FCondEval := Sub_00895358(cCondEvalNames, AValue, FCondEval)
  else if SameText(AName, 'CondTyp') then
    FCondTyp := Sub_00895358(cCondTypNames, AValue, FCondTyp)
  else if SameText(AName, 'CondComp') then
    FCondComp := Sub_00895358(cCondCompNames, AValue, FCondComp)
  else if SameText(AName, 'CondNeg') then
    FCondNeg := Sub_00895358(cCondNegNames, AValue, FCondNeg)
  else if SameText(AName, 'CondLogNext') then
    FCondLogNext := Sub_00895358(cCondLogNames, AValue, FCondLogNext)
  else if SameText(AName, 'CondLogChildren') then
    FCondLogChildren := Sub_00895358(cCondLogNames, AValue, FCondLogChildren)
  else if SameText(AName, 'StackKey') then
    Sub_006160D8(AValue)
  else if SameText(AName, 'ValStr') then
    FValStr := AValue
  else
    FChildren.Sub_00617628(AName, AValue);
end;

{ 0x6165BC }
function TXCondBehavNode.Sub_006165BC(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'ValBool') then
    Result := FValBool
  else
    Result := FChildren.Sub_00617894(AName);
end;

{ 0x6165F8 }
function TXCondBehavNode.Sub_006165F8(const AName: AnsiString): PtrInt;
begin
  if SameText(AName, 'StackInd') then
  begin
    Result := FStackInd;
    Exit;
  end;
  if SameText(AName, 'ValInt') then
    Result := FValInt
  else
    Result := FChildren.Sub_00617930(AName);
end;

{ 0x61665C }
function TXCondBehavNode.Sub_0061665C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'ValFloat') then
    Result := FValFloat
  else
    Result := FChildren.Sub_006179F4(AName);
end;

{ 0x6166A4 }
function TXCondBehavNode.Sub_006166A4(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'CondEval') then
    Result := cCondEvalNames[FCondEval]
  else if SameText(AName, 'CondTyp') then
    Result := cCondTypNames[FCondTyp]
  else if SameText(AName, 'CondComp') then
    Result := cCondCompNames[FCondComp]
  else if SameText(AName, 'CondNeg') then
    Result := cCondNegNames[FCondNeg]
  else if SameText(AName, 'CondLogNext') then
    Result := cCondLogNames[FCondLogNext]
  else if SameText(AName, 'CondLogChildren') then
    Result := cCondLogNames[FCondLogChildren]
  else if SameText(AName, 'StackKey') then
    Result := FStackKey
  else if SameText(AName, 'ValStr') then
    Result := FValStr
  else
    Result := FChildren.Sub_00617AA0(AName);
end;

{ 0x616878 }
function TXCondBehavNode.Sub_00616878(AStruct: TOSWParserStruct): Boolean;
var
  N: TOSWParserStruct;
begin
  if AStruct <> nil then
  begin
    FCondEval := Sub_00895358(cCondEvalNames, AStruct.Sub_00896BAC('CondEval', cCondEvalNames[FCondEval]), FCondEval);
    FCondTyp := Sub_00895358(cCondTypNames, AStruct.Sub_00896BAC('CondTyp', cCondTypNames[FCondTyp]), FCondTyp);
    FCondComp := Sub_00895358(cCondCompNames, AStruct.Sub_00896BAC('CondComp', cCondCompNames[FCondComp]), FCondComp);
    FCondNeg := Sub_00895358(cCondNegNames, AStruct.Sub_00896BAC('CondNeg', cCondNegNames[FCondNeg]), FCondNeg);
    FCondLogNext := Sub_00895358(cCondLogNames, AStruct.Sub_00896BAC('CondLogNext', cCondLogNames[FCondLogNext]),
      FCondLogNext);
    FCondLogChildren := Sub_00895358(cCondLogNames, AStruct.Sub_00896BAC('CondLogChildren',
      cCondLogNames[FCondLogChildren]), FCondLogChildren);
    Sub_006160D8(AStruct.Sub_00896BAC('StackKey', FStackKey));
    Sub_00616118(AStruct.Sub_00896A8C('StackInd', FStackInd));
    FValInt := AStruct.Sub_00896A8C('ValInt', FValInt);
    FValFloat := AStruct.Sub_00896B1C('ValFloat', FValFloat);
    FValBool := AStruct.Sub_008967B4('ValBool', FValBool);
    FValStr := AStruct.Sub_00896BAC('ValStr', FValStr);
    N := AStruct.Sub_008959F8('Children');
    if N <> nil then
      FChildren.Sub_00617CDC(N)
    else
      FChildren.Sub_00617E74;
    Result := True;
  end
  else
    Result := False;
end;

{ 0x616BC0 }
function TXCondBehavNode.Sub_00616BC0(AStruct: TOSWParserStruct): Boolean;
begin
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('CondEval', cCondEvalNames[FCondEval]);
    AStruct.Sub_008971C4('CondTyp', cCondTypNames[FCondTyp]);
    AStruct.Sub_008971C4('CondComp', cCondCompNames[FCondComp]);
    AStruct.Sub_008971C4('CondNeg', cCondNegNames[FCondNeg]);
    AStruct.Sub_008971C4('CondLogNext', cCondLogNames[FCondLogNext]);
    AStruct.Sub_008971C4('CondLogChildren', cCondLogNames[FCondLogChildren]);
    AStruct.Sub_008971C4('StackKey', FStackKey);
    AStruct.Sub_008970B0('StackInd', FStackInd);
    AStruct.Sub_008970B0('ValInt', FValInt);
    AStruct.Sub_0089713C('ValFloat', FValFloat);
    AStruct.Sub_00896E90('ValBool', FValBool);
    AStruct.Sub_008971C4('ValStr', FValStr);
    if FChildren.Sub_00617E80 > 0 then
      FChildren.Sub_00617D30(AStruct.Sub_00895430('Children'));
    Result := True;
  end
  else
    Result := False;
end;

{ 0x616DD8: evaluates the condition: cbeAlways is true; cbeEvaluateStack compares the state machine stack value
  FStackInd (typed after FCondTyp) with the node value; cbeEvaluateSTO compares the owner game object's integer at
  +$B0 with FValInt. The children combine after FCondLogChildren, cbnNegative negates. (Comparison ordinals, from
  the disassembly: 0 =, 1 >=, 2 <=, 3 >, 4 <, 5 <>, stack value on the left.) }
function TXCondBehavNode.Sub_00616DD8: Boolean;
var
  M: TXStateMachine;
  O: TXGameObject;
  IV: Integer;
  FV: Single;
  BV: Byte;
  SV: AnsiString;
begin
  Result := False;
  if FCondEval = 0 then
    Result := True
  else if FCondEval = 1 then
  begin
    M := Sub_006160C4;
    if M <> nil then
    begin
      case FCondTyp of
        0:
          begin
            IV := M.Sub_008642F8(FStackInd);
            case FCondComp of
              0: Result := IV = FValInt;
              1: Result := IV >= FValInt;
              2: Result := IV <= FValInt;
              3: Result := IV > FValInt;
              4: Result := IV < FValInt;
              5: Result := IV <> FValInt;
            end;
          end;
        1:
          begin
            FV := M.Sub_00864238(FStackInd);
            case FCondComp of
              0: Result := not ((FV < FValFloat) or (FV > FValFloat));  { 616F27 }
              1: Result := FV >= FValFloat;
              2: Result := NotTrue(FV > FValFloat);  { 616F57 }
              3: Result := FV > FValFloat;
              4: Result := NotTrue(FV >= FValFloat);  { 616F87 }
              5: Result := (FV < FValFloat) or (FV > FValFloat);  { 616F9F }
            end;
          end;
        2:
          begin
            BV := Byte(M.Sub_008643A8(FStackInd));
            case FCondComp of
              0: Result := BV = Byte(FValBool);
              1: Result := BV >= Byte(FValBool);
              2: Result := BV <= Byte(FValBool);
              3: Result := BV > Byte(FValBool);
              4: Result := BV < Byte(FValBool);
              5: Result := BV <> Byte(FValBool);
            end;
          end;
        3:
          begin
            SV := M.Sub_00864210(FStackInd);
            case FCondComp of
              0: Result := FValStr = SV;
              1: Result := FValStr <= SV;
              2: Result := FValStr >= SV;
              3: Result := FValStr < SV;
              4: Result := FValStr > SV;
              5: Result := FValStr <> SV;
            end;
          end;
      end;
      if FChildren.Sub_00617E80 > 0 then
        case FCondLogChildren of
          0: Result := Result and FChildren.Sub_00617D90;
          1: Result := Result or FChildren.Sub_00617D90;
        end;
      if FCondNeg = 1 then
        Result := not Result;
    end
    else
      Result := False;
  end
  else if FCondEval = 2 then
  begin
    O := Sub_006160B0;
    if O <> nil then
    begin
      IV := Integer(PtrInt(O.FStateTargetObject));
      case FCondComp of
        0: Result := IV = FValInt;
        1: Result := IV >= FValInt;
        2: Result := IV <= FValInt;
        3: Result := IV > FValInt;
        4: Result := IV < FValInt;
        5: Result := IV <> FValInt;
      end;
      if FChildren.Sub_00617E80 > 0 then
        case FCondLogChildren of
          0: Result := Result and FChildren.Sub_00617D90;
          1: Result := Result or FChildren.Sub_00617D90;
        end;
      if FCondNeg = 1 then
        Result := not Result;
    end
    else
      Result := False;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXCondBehavList                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x6172A4 }
procedure TXCondBehavList.Sub_006172A4(Writer: TWriter);
var
  N, I: Integer;
begin
  Writer.WriteInteger(Sub_00617E80);
  N := Sub_00617E80;
  for I := 0 to N - 1 do
    Sub_00617E14(I).Sub_00615F04(Writer);
end;

{ 0x6172E8 }
procedure TXCondBehavList.Sub_006172E8(Reader: TReader);
var
  N, I: Integer;
begin
  Sub_00617E74;
  N := Reader.ReadInteger;
  for I := 0 to N - 1 do
    Sub_00617E38.Sub_00615FB0(Reader);
end;

{ 0x61731C }
function TXCondBehavList.Sub_0061731C: TXGameObject;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_00618024
  else
    Result := nil;
end;

{ 0x617330 }
function TXCondBehavList.Sub_00617330: TXStateMachine;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_0061804C
  else
    Result := nil;
end;

{ 0x617344 }
constructor TXCondBehavList.Create(AOwner: TXConditionMachineBehaviour);
begin
  inherited Create;
  FOwner := AOwner;
  FItems := TPersistentObjectList.Create;
end;

{ 0x617384 (written from the disassembly) }
destructor TXCondBehavList.Destroy;
begin
  Sub_00617E74;
  FItems.Free;
  inherited Destroy;
end;

{ 0x6173B8 }
procedure TXCondBehavList.Sub_006173B8(ASource: TXCondBehavList);
var
  N, I: Integer;
begin
  if ASource = nil then Exit;
  FOwner := ASource.FOwner;
  Sub_00617E74;
  N := ASource.Sub_00617E80;
  for I := 0 to N - 1 do
    Sub_00617E38.Sub_0061625C(ASource.Sub_00617E14(I));
end;

{ 0x617404: makes sure the node AIndex exists (appending one node when AIndex is the count). }
procedure TXCondBehavList.Sub_00617404(var AIndex: Integer);
begin
  if AIndex < 0 then
    AIndex := 0;
  if Sub_00617E80 > AIndex then Exit;
  AIndex := Sub_00617E80;
  Sub_00617E38;
end;

{ 0x617434 }
procedure TXCondBehavList.Sub_00617434(const AName: AnsiString; AValue: Boolean);
var
  S1, S2: AnsiString;
  N: Integer;
begin
  N := Sub_0089B208(AName, S1, S2);
  if SameText(S1, 'ValBool') then
  begin
    Sub_00617404(N);
    Sub_00617E14(N).Sub_006162C8(S2, AValue);
  end;
end;

{ 0x6174CC }
procedure TXCondBehavList.Sub_006174CC(const AName: AnsiString; AValue: PtrInt);
var
  S1, S2: AnsiString;
  N: Integer;
begin
  N := Sub_0089B208(AName, S1, S2);
  if SameText(S1, 'StackInd') or SameText(S1, 'ValInt') then
  begin
    Sub_00617404(N);
    Sub_00617E14(N).Sub_00616308(S2, AValue);
  end;
end;

{ 0x61758C }
procedure TXCondBehavList.Sub_0061758C(const AName: AnsiString; AValue: Single);
var
  S1, S2: AnsiString;
  N: Integer;
begin
  N := Sub_0089B208(AName, S1, S2);
  if SameText(S1, 'ValFloat') then
  begin
    Sub_00617404(N);
    Sub_00617E14(N).Sub_00616378(S2, AValue);
  end;
end;

{ 0x617628 }
procedure TXCondBehavList.Sub_00617628(const AName, AValue: AnsiString);
var
  P, S: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'Clear') then
    Sub_00617E74
  else
  begin
    I := Sub_0089B208(AName, P, S);
    if SameText(P, 'CondEval') or SameText(P, 'CondTyp') or SameText(P, 'CondComp') or SameText(P, 'CondNeg') or
       SameText(P, 'CondLogNext') or SameText(P, 'CondLogChildren') or SameText(P, 'StackKey') or
       SameText(P, 'ValStr') or SameText(P, 'Clear') or SameText(P, 'Delete') then
    begin
      if SameText(S, 'Clear') then
      begin
        if (I >= 0) and (I < Sub_00617E80) then
          Sub_00617E14(I).Sub_006163C0(S, AValue);
      end
      else if SameText(S, 'Delete') then
      begin
        if (I >= 0) and (I < Sub_00617E80) then
          Sub_00617E5C(I);
      end
      else
      begin
        Sub_00617404(I);
        Sub_00617E14(I).Sub_006163C0(S, AValue);
      end;
    end;
  end;
end;

{ 0x617894 }
function TXCondBehavList.Sub_00617894(const AName: AnsiString): Boolean;
var
  N: Integer;
  A, B: AnsiString;
begin
  N := Sub_0089B208(AName, A, B);
  if SameText(A, 'ValBool') then
  begin
    if (N >= 0) and (N < Sub_00617E80) then
      Result := Sub_00617E14(N).Sub_006165BC(B)
    else
      Result := False;
  end
  else
    Result := False;
end;

{ 0x617930 }
function TXCondBehavList.Sub_00617930(const AName: AnsiString): PtrInt;
var
  S1, S2: AnsiString;
begin
  Result := Sub_0089B208(AName, S1, S2);
  if SameText(S1, 'StackInd') or SameText(S1, 'ValInt') then
  begin
    if (Result >= 0) and (Result < Sub_00617E80) then
      Result := Sub_00617E14(Result).Sub_006165F8(S2)
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x6179F4 }
function TXCondBehavList.Sub_006179F4(const AName: AnsiString): Single;
var
  I: Integer;
  S1, S2: AnsiString;
begin
  I := Sub_0089B208(AName, S1, S2);
  if SameText(S1, 'ValFloat') then
  begin
    if (I >= 0) and (I < Sub_00617E80) then
      Result := Sub_00617E14(I).Sub_0061665C(S2)
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x617AA0 }
function TXCondBehavList.Sub_00617AA0(const AName: AnsiString): AnsiString;
var
  S1, S2: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'Clear') then
  begin
    Sub_00617E74;
    Result := '';
  end
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if SameText(S1, 'CondEval') or SameText(S1, 'CondTyp') or SameText(S1, 'CondComp') or SameText(S1, 'CondNeg') or
       SameText(S1, 'CondLogNext') or SameText(S1, 'CondLogChildren') or SameText(S1, 'StackKey') or
       SameText(S1, 'ValStr') or SameText(S1, 'Clear') or SameText(S1, 'Delete') then
    begin
      if (I >= 0) and (I < Sub_00617E80) then
      begin
        if SameText(S2, 'Delete') then
        begin
          Sub_00617E5C(I);
          Result := '';
        end
        else
          Result := Sub_00617E14(I).Sub_006166A4(S2);
      end
      else
        Result := '';
    end
    else
      Result := '';
  end;
end;

{ 0x617CDC }
procedure TXCondBehavList.Sub_00617CDC(AStruct: TOSWParserStruct);
var
  N, I: Integer;
begin
  Sub_00617E74;
  if AStruct = nil then Exit;
  N := AStruct.Sub_008959B0;
  for I := 0 to N - 1 do
    Sub_00617E38.Sub_00616878(AStruct.Sub_00895D5C(I));
end;

{ 0x617D30 }
procedure TXCondBehavList.Sub_00617D30(AStruct: TOSWParserStruct);
var
  N, I: Integer;
begin
  if AStruct = nil then Exit;
  N := Sub_00617E80;
  for I := 0 to N - 1 do
    Sub_00617E14(I).Sub_00616BC0(AStruct.Sub_00895430('*'));
end;

{ 0x617D90: the nodes combined left to right, each with the operator FCondLogNext of the node before it. }
function TXCondBehavList.Sub_00617D90: Boolean;
var
  Op: Byte;
  I: Integer;
  C: TXCondBehavNode;
begin
  Result := True;
  Op := 0;
  for I := 0 to Sub_00617E80 - 1 do
  begin
    C := Sub_00617E14(I);
    case Op of
      0: Result := Result and C.Sub_00616DD8;
      1: Result := Result or C.Sub_00616DD8;
    end;
    Op := C.FCondLogNext;
  end;
end;

{ 0x617E14 }
function TXCondBehavList.Sub_00617E14(I: Integer): TXCondBehavNode;
begin
  if (I >= 0) and (I < FItems.Count) then
    Result := TXCondBehavNode(FItems.Items[I])
  else
    Result := nil;
end;

{ 0x617E38 }
function TXCondBehavList.Sub_00617E38: TXCondBehavNode;
begin
  Result := TXCondBehavNode.Create(Self);
  FItems.Add(Result);
end;

{ 0x617E5C }
procedure TXCondBehavList.Sub_00617E5C(I: Integer);
begin
  if (I >= 0) and (I < FItems.Count) then
    FItems.DeleteAndFree(I);
end;

{ 0x617E74 }
procedure TXCondBehavList.Sub_00617E74;
begin
  FItems.Clean;
end;

{ 0x617E80 }
function TXCondBehavList.Sub_00617E80: Integer;
begin
  Result := FItems.Count;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXConditionMachineBehaviour                                                                                      }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x617E88 (written from the disassembly) }
procedure TXConditionMachineBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FStateIndex);
  Writer.WriteString(Sub_00617FCC);
  Writer.WriteInteger(FInterval);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteSingle(FProgressLastTime);
  FConditions.Sub_006172A4(Writer);
end;

{ 0x617F2C }
procedure TXConditionMachineBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStateIndex := Reader.ReadInteger;
  Sub_00617FFC(Reader.ReadString);
  FInterval := Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FEnabled := Reader.ReadBoolean;
  FProgressLastTime := Reader.ReadSingle;
  FConditions.Sub_006172E8(Reader);
end;

{ 0x617FCC }
function TXConditionMachineBehaviour.Sub_00617FCC: AnsiString;
begin
  if Sub_0061804C <> nil then
    Result := Sub_0061804C.Sub_00863E74(FStateIndex)
  else
    Result := '';
end;

{ 0x617FFC }
procedure TXConditionMachineBehaviour.Sub_00617FFC(const AStateName: AnsiString);
begin
  if Sub_0061804C = nil then Exit;
  FStateIndex := Sub_0061804C.Sub_00863C3C(AStateName);
end;

{ 0x618024 }
function TXConditionMachineBehaviour.Sub_00618024: TXGameObject;
begin
  if OwnerBaseSceneObject is TXGameObject then
  begin
    Result := TXGameObject(OwnerBaseSceneObject);
    Exit;
  end;
  Result := nil;
end;

{ 0x61804C: the custom state machine, else the owner game object's one. }
function TXConditionMachineBehaviour.Sub_0061804C: TXStateMachine;
begin
  Result := FCustomMachine;
  if Result <> nil then Exit;
  if OwnerBaseSceneObject is TXGameObject then
    Result := TXGameObject(OwnerBaseSceneObject).Sub_007C32EC
  else
    Result := nil;
end;

{ 0x618080 }
constructor TXConditionMachineBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FCustomMachine := nil;
  FStateIndex := -1;
  FInterval := 500;
  FDeltaTime := 0;
  FEnabled := True;
  FConditions := TXCondBehavList.Create(Self);
  FProgressLastTime := 0;
end;

{ 0x6180EC }
destructor TXConditionMachineBehaviour.Destroy;
begin
  FConditions.Destroy;
  inherited Destroy;
end;

{ 0x61811C }
procedure TXConditionMachineBehaviour.Assign(Source: TPersistent);
var
  S: TXConditionMachineBehaviour;
begin
  if Source is TXConditionMachineBehaviour then
  begin
    S := TXConditionMachineBehaviour(Source);
    FCustomMachine := S.FCustomMachine;
    FStateIndex := S.FStateIndex;
    FInterval := S.FInterval;
    FDeltaTime := S.FDeltaTime;
    FEnabled := S.FEnabled;
    FConditions.Sub_006173B8(S.FConditions);
    FProgressLastTime := S.FProgressLastTime;
  end;
  inherited Assign(Source);
end;

{ 0x618178 }
class function TXConditionMachineBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXConditionMachineBehaviour';
end;

{ 0x6181B0 }
class function TXConditionMachineBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXConditionMachineBehaviour Description';
end;

{ 0x6181F4 }
class function TXConditionMachineBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x6181F8 }
procedure TXConditionMachineBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Enabled') then
    FEnabled := AValue
  else
    FConditions.Sub_00617434(AName, AValue);
end;

{ 0x618238 }
procedure TXConditionMachineBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
var
  O: TObject;
begin
  if SameText(AName, 'CustomMachine') or SameText(AName, 'StateMachine') then
  begin
    O := TObject(AValue);
    if O is TXStateMachine then
      FCustomMachine := TXStateMachine(O)
    else
      FCustomMachine := nil;
  end
  else if SameText(AName, 'StateIndex') then
    FStateIndex := AValue
  else if SameText(AName, 'Interval') then
    FInterval := AValue
  else
    FConditions.Sub_006174CC(AName, AValue);
end;

{ 0x618314 }
procedure TXConditionMachineBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'DeltaTime') then
    FDeltaTime := AValue
  else if SameText(AName, 'ProgressLastTime') then
    FProgressLastTime := AValue
  else
    FConditions.Sub_0061758C(AName, AValue);
end;

{ 0x618394 }
procedure TXConditionMachineBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if SameText(AName, 'StateName') then
    Sub_00617FFC(AValue)
  else
    FConditions.Sub_00617628(AName, AValue);
end;

{ 0x618418 }
function TXConditionMachineBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Enabled') then
  begin
    Result := FEnabled;
    Exit;
  end;
  if SameText(AName, 'Evaluate') then
    Result := Sub_0061899C
  else
    Result := FConditions.Sub_00617894(AName);
end;

{ 0x618480 }
function TXConditionMachineBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'CustomMachine') or SameText(AName, 'StateMachine') then
    Result := PtrInt(Sub_0061804C)
  else if SameText(AName, 'StateIndex') then
    Result := FStateIndex
  else if SameText(AName, 'Interval') then
    Result := FInterval
  else
    Result := FConditions.Sub_00617930(AName);
end;

{ 0x618540 }
function TXConditionMachineBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'DeltaTime') then
    Result := FDeltaTime
  else if SameText(AName, 'ProgressLastTime') then
    Result := FProgressLastTime
  else
    Result := FConditions.Sub_006179F4(AName);
end;

{ 0x6185C0 }
function TXConditionMachineBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'StateName') then
    Result := Sub_00617FCC
  else
    Result := FConditions.Sub_00617AA0(AName);
end;

{ 0x618608 }
function TXConditionMachineBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FStateIndex := AStruct.Sub_00896A8C('StateIndex', FStateIndex);
    Sub_00617FFC(AStruct.Sub_00896BAC('StateName', Sub_00617FCC));
    FInterval := AStruct.Sub_00896A8C('Interval', FInterval);
    FDeltaTime := AStruct.Sub_00896B1C('DeltaTime', FDeltaTime);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    FProgressLastTime := AStruct.Sub_00896B1C('ProgressLastTime', FProgressLastTime);
    FConditions.Sub_00617CDC(AStruct.Sub_008959F8('Conditions'));
    Result := True;
  end;
end;

{ 0x6187C0 }
function TXConditionMachineBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_008970B0('StateIndex', FStateIndex);
    AStruct.Sub_008971C4('StateName', Sub_00617FCC);
    AStruct.Sub_008970B0('Interval', FInterval);
    AStruct.Sub_0089713C('DeltaTime', FDeltaTime);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    AStruct.Sub_0089713C('ProgressLastTime', FProgressLastTime);
    FConditions.Sub_00617D30(AStruct.Sub_00895430('Conditions'));
    Result := True;
  end;
end;

{ 0x61899C }
function TXConditionMachineBehaviour.Sub_0061899C: Boolean;
begin
  Result := FConditions.Sub_00617D90;
end;

{ 0x6189A8 (written from the disassembly): every Interval milliseconds of game time, when the conditions hold, the
  state FStateIndex of the state machine runs for the owner. }
procedure TXConditionMachineBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
  M: TXStateMachine;
begin
  if (progressTime.newTime > FProgressLastTime) and (Sub_0061804C <> nil) and (FInterval > 0) and FEnabled and
     (FStateIndex >= 0) and (Sub_0061804C.Sub_00863B54 > FStateIndex) then
  begin
    FDeltaTime := TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * (progressTime.deltaTime * 1000) /
      FInterval + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      T := Sub_004A69FC(FDeltaTime);
      if Sub_0061899C then
      begin
        M := Sub_0061804C;
        M.Sub_00863AF4(FStateIndex);
        M.FField0842 := OwnerBaseSceneObject;
        M.Sub_008639CC;
      end;
      FDeltaTime := T;
    end;
    FProgressLastTime := progressTime.newTime;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXProgressStateMachineBehaviour                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x618A88 }
procedure TXProgressStateMachineBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FStatic);
  if FStateMachine <> nil then
    Writer.WriteString(FStateMachine.FFileScript)
  else
    Writer.WriteString('');
  Writer.WriteString(Sub_00618C64);
  Writer.WriteInteger(FInterval);
  Writer.WriteBoolean(FEnabled);
end;

{ 0x618B24 (written from the disassembly) }
procedure TXProgressStateMachineBehaviour.ReadFromFiler(Reader: TReader);
var
  MachineName, StateName: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStatic := Reader.ReadBoolean;
  MachineName := Reader.ReadString;
  if OwnerBaseSceneObject <> nil then
  begin
    if FStatic then
      Sub_00618C1C(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(MachineName))
    else
      Sub_00618C34(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(MachineName));
  end;
  StateName := Reader.ReadString;
  Sub_00618CA8(StateName);
  FInterval := Reader.ReadInteger;
  FEnabled := Reader.ReadBoolean;
end;

{ 0x618C00 }
procedure TXProgressStateMachineBehaviour.Sub_00618C00;
begin
  if FStateMachine <> nil then
  begin
    if not FStatic then
      FStateMachine.Free;
    FStateMachine := nil;
  end;
end;

{ 0x618C1C: uses the library machine itself. }
procedure TXProgressStateMachineBehaviour.Sub_00618C1C(AMachine: TXStateMachine);
begin
  Sub_00618C00;
  FStateMachine := AMachine;
  FStatic := True;
end;

{ 0x618C34: uses a private copy of the machine. }
procedure TXProgressStateMachineBehaviour.Sub_00618C34(AMachine: TXStateMachine);
begin
  Sub_00618C00;
  FStateMachine := TXStateMachine.Create;
  FStateMachine.Sub_00863EB8(AMachine);
  FStatic := False;
end;

{ 0x618C64 }
function TXProgressStateMachineBehaviour.Sub_00618C64: AnsiString;
var
  M: TXStateMachine;
begin
  M := FStateMachine;
  if (M <> nil) and (FStateIndex >= 0) and (M.Sub_00863B54 > FStateIndex) then
    Result := FStateMachine.Sub_00863AA0(FStateIndex).FName
  else
    Result := '';
end;

{ 0x618CA8 }
procedure TXProgressStateMachineBehaviour.Sub_00618CA8(const AStateName: AnsiString);
var
  M: TXStateMachine;
begin
  M := FStateMachine;
  if M = nil then Exit;
  FStateIndex := M.Sub_00863C3C(AStateName);
end;

{ 0x618CC8 }
procedure TXProgressStateMachineBehaviour.Sub_00618CC8(AStatic: Boolean);
begin
  if AStatic = FStatic then Exit;
  if FStateMachine = nil then Exit;
  if not (OwnerBaseSceneObject is TXGameObject) then Exit;
  if AStatic then
    Sub_00618C1C(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(FStateMachine.FFileScript))
  else
    Sub_00618C34(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(FStateMachine.FFileScript));
end;

{ 0x618D38 }
constructor TXProgressStateMachineBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FStateMachine := nil;
  FStateIndex := -1;
  FInterval := 1000;
  FProgress := 0;
  FStatic := True;
  FEnabled := True;
end;

{ 0x618D90 }
destructor TXProgressStateMachineBehaviour.Destroy;
begin
  Sub_00618C00;
  inherited Destroy;
end;

{ 0x618DBC }
procedure TXProgressStateMachineBehaviour.Assign(Source: TPersistent);
var
  S: TXProgressStateMachineBehaviour;
begin
  if Source is TXProgressStateMachineBehaviour then
  begin
    S := TXProgressStateMachineBehaviour(Source);
    Sub_00618C00;
    FStatic := S.FStatic;
    FStateIndex := S.FStateIndex;
    FInterval := S.FInterval;
    FProgress := S.FProgress;
    FEnabled := S.FEnabled;
    if FStatic then
      Sub_00618C1C(S.FStateMachine)
    else
      Sub_00618C34(S.FStateMachine);
  end;
  inherited Assign(Source);
end;

{ 0x618E24 }
class function TXProgressStateMachineBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXProgressStateMachineBehaviour';
end;

{ 0x618E60 }
class function TXProgressStateMachineBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXProgressStateMachineBehaviour Description';
end;

{ 0x618EA8 }
class function TXProgressStateMachineBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x618EAC }
procedure TXProgressStateMachineBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Enabled') then
    FEnabled := AValue
  else
  begin
    if not SameText(AName, 'Static') then Exit;
    Sub_00618CC8(AValue);
  end;
end;

{ 0x618F08 }
procedure TXProgressStateMachineBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'StateIndex') then
    FStateIndex := AValue
  else
  begin
    if not SameText(AName, 'Interval') then Exit;
    FInterval := AValue;
  end;
end;

{ 0x618FB8 (with the nested routine 0x618F68, written from the disassembly) }
procedure TXProgressStateMachineBehaviour.Sub_004CC794(const AName: string; const AValue: string);

  function FindMachine: TXStateMachine;
  begin
    if (AValue = '') and (TXGameObject(OwnerBaseSceneObject).Sub_007C32EC <> nil) then
      Result := TXGameObject(OwnerBaseSceneObject).Sub_007C32EC
    else
      Result := TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(AValue);
  end;

begin
  if OwnerBaseSceneObject is TXGameObject then
    if SameText(AName, 'StateMachineAsStatic') then
      Sub_00618C1C(FindMachine)
    else if SameText(AName, 'StateMachineAsDynamic') then
      Sub_00618C34(FindMachine)
    else if SameText(AName, 'StateName') then
      Sub_00618CA8(AValue);
end;

{ 0x6190CC }
function TXProgressStateMachineBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Enabled') then
  begin
    Result := FEnabled;
    Exit;
  end;
  if SameText(AName, 'Static') then
    Result := FStatic
  else
    Result := False;
end;

{ 0x619124 }
function TXProgressStateMachineBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'StateIndex') then
    Result := FStateIndex
  else if SameText(AName, 'Interval') then
    Result := FInterval
  else if SameText(AName, 'StateMachine') then
    Result := PtrInt(FStateMachine)
  else
    Result := 0;
end;

{ 0x6191B0 }
function TXProgressStateMachineBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'StateName') then
    Result := Sub_00618C64
  else if (SameText(AName, 'StateMachineAsStatic') or SameText(AName, 'StateMachineAsDynamic') or
    SameText(AName, 'StateMachine')) and (FStateMachine <> nil) then
    Result := FStateMachine.FFileScript
  else
    Result := '';
end;

{ 0x619290 }
function TXProgressStateMachineBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if (AStruct <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    if AStruct.Sub_008967B4('Static', False) then
      Sub_00618C1C(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(
        AStruct.Sub_00896BAC('StateMachine', '')))
    else
      Sub_00618C34(TXGameObject(OwnerBaseSceneObject).Sub_007D0280.Sub_0056A838(
        AStruct.Sub_00896BAC('StateMachine', '')));
    Sub_00618CA8(AStruct.Sub_00896BAC('StateName', Sub_00618C64));
    FInterval := AStruct.Sub_00896A8C('Interval', FInterval);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    Result := True;
  end;
end;

{ 0x619454 }
function TXProgressStateMachineBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_00896E90('Static', FStatic);
    if FStateMachine <> nil then
      AStruct.Sub_008971C4('StateMachine', FStateMachine.FFileScript);
    AStruct.Sub_008971C4('StateName', Sub_00618C64);
    AStruct.Sub_008970B0('Interval', FInterval);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    Result := True;
  end;
end;

{ 0x6195DC }
procedure TXProgressStateMachineBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
  M: TXStateMachine;
  DTM: TObject;
begin
  if (progressTime.newTime > FLastTime) and (FStateMachine <> nil) and (FInterval > 0) and FEnabled and
     (FStateIndex >= 0) and (FStateMachine.Sub_00863B54 > FStateIndex) then
  begin
    DTM := Sub_00872CE4;
    FProgress := FProgress + TXDateTimeManager(DTM).GetCurrentIntervalFactor * (progressTime.deltaTime * 1000) /
      FInterval;
    if FProgress > 1 then
    begin
      T := Sub_004A69FC(FProgress);
      M := FStateMachine;
      M.Sub_00863AF4(FStateIndex);
      M.FField0842 := OwnerBaseSceneObject;
      M.Sub_008639CC;
      FProgress := T;
    end;
    FLastTime := progressTime.newTime;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXRayCastBehaviourWheel, TXRayCastBehaviourAxis                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x6142E4 (written from the disassembly) }
function TXRayCastBehaviourWheel.Sub_006142E4(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    FPosition := AStruct.Sub_008974F4('Position', FPosition, 3);
    FMin := AStruct.Sub_00896B1C('Min', FMin);
    FMax := AStruct.Sub_00896B1C('Max', FMax);
    FStiffness := AStruct.Sub_00896B1C('Stiffness', FStiffness);
    Result := True;
  end;
end;

{ 0x6143A0 }
function TXRayCastBehaviourWheel.Sub_006143A0(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_00897600('Position', FPosition, 3);
    AStruct.Sub_0089713C('Min', FMin);
    AStruct.Sub_0089713C('Max', FMax);
    AStruct.Sub_0089713C('Stiffness', FStiffness);
    Result := True;
  end;
end;

{ 0x614430 }
procedure TXRayCastBehaviourWheel.Sub_00614430(ASource: TXRayCastBehaviourWheel);
begin
  if ASource = nil then Exit;
  FPosition := ASource.FPosition;
  FMin := ASource.FMin;
  FMax := ASource.FMax;
  FStiffness := ASource.FStiffness;
end;

{ 0x61445C }
procedure TXRayCastBehaviourWheel.Sub_0061445C(Reader: TReader);
begin
  Reader.Read(FPosition, 12);
  FMin := Reader.ReadSingle;
  FMax := Reader.ReadSingle;
  FStiffness := Reader.ReadSingle;
end;

{ 0x614498 }
procedure TXRayCastBehaviourWheel.Sub_00614498(Writer: TWriter);
begin
  Writer.Write(FPosition, 12);
  Writer.WriteSingle(FMin);
  Writer.WriteSingle(FMax);
  Writer.WriteSingle(FStiffness);
end;

{ 0x6144D0 (written from the disassembly) }
constructor TXRayCastBehaviourAxis.Create(AOwner: TXRayCastBehaviour);
begin
  inherited Create;
  FOwner := AOwner;
  FDir := ZVector;
  FWheelLeft := TXRayCastBehaviourWheel.Create;
  FWheelRight := TXRayCastBehaviourWheel.Create;
end;

{ 0x614540 }
destructor TXRayCastBehaviourAxis.Destroy;
begin
  FWheelLeft.Free;
  FWheelRight.Free;
  inherited Destroy;
end;

{ 0x614578 (written from the disassembly): the wheels' absolute positions, their heights from the owner's height
  query, the axis direction from the left to the right wheel. }
procedure TXRayCastBehaviourAxis.Sub_00614578;
begin
  FWheelLeft.FAbsolutePosition := FOwner.OwnerBaseSceneObject.Sub_004CA538(FWheelLeft.FPosition);
  FOwner.FOnGetHeight(FWheelLeft.FAbsolutePosition[0], FWheelLeft.FAbsolutePosition[1],
    FWheelLeft.FAbsolutePosition[2]);
  FWheelRight.FAbsolutePosition := FOwner.OwnerBaseSceneObject.Sub_004CA538(FWheelRight.FPosition);
  FOwner.FOnGetHeight(FWheelRight.FAbsolutePosition[0], FWheelRight.FAbsolutePosition[1],
    FWheelRight.FAbsolutePosition[2]);
  FDir := Sub_00510528(FWheelRight.FAbsolutePosition, FWheelLeft.FAbsolutePosition);
end;

{ 0x614628 }
function TXRayCastBehaviourAxis.Sub_00614628(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    FWheelLeft.Sub_006142E4(AStruct.Sub_008959F8('WheelLeft'));
    FWheelRight.Sub_006142E4(AStruct.Sub_008959F8('WheelRight'));
    Result := True;
  end;
end;

{ 0x614690 }
function TXRayCastBehaviourAxis.Sub_00614690(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    FWheelLeft.Sub_006143A0(AStruct.Sub_00895430('WheelLeft'));
    FWheelRight.Sub_006143A0(AStruct.Sub_00895430('WheelRight'));
    Result := True;
  end;
end;

{ 0x6146F8 }
procedure TXRayCastBehaviourAxis.Sub_006146F8(ASource: TXRayCastBehaviourAxis);
begin
  if ASource = nil then Exit;
  FWheelLeft.Sub_00614430(ASource.FWheelLeft);
  FWheelRight.Sub_00614430(ASource.FWheelRight);
  FDir := ASource.FDir;
end;

{ 0x614730 }
procedure TXRayCastBehaviourAxis.Sub_00614730(Reader: TReader);
begin
  FWheelLeft.Sub_0061445C(Reader);
  FWheelRight.Sub_0061445C(Reader);
end;

{ 0x614750 }
procedure TXRayCastBehaviourAxis.Sub_00614750(Writer: TWriter);
begin
  FWheelLeft.Sub_00614498(Writer);
  FWheelRight.Sub_00614498(Writer);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXRayCastBehaviour                                                                                               }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x619698 }
constructor TXRayCastBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FAxis1 := TXRayCastBehaviourAxis.Create(Self);
  FAxis2 := TXRayCastBehaviourAxis.Create(Self);
end;

{ 0x6196F0 }
destructor TXRayCastBehaviour.Destroy;
begin
  FAxis1.Free;
  FAxis2.Free;
  inherited Destroy;
end;

{ 0x619728 }
procedure TXRayCastBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXRayCastBehaviour then
  begin
    FAxis1.Sub_006146F8(TXRayCastBehaviour(Source).FAxis1);
    FAxis2.Sub_006146F8(TXRayCastBehaviour(Source).FAxis2);
  end;
  inherited Assign(Source);
end;

{ 0x619768: places the owner on the four wheels (position = mean of the wheel points, up/direction from the axes). }
procedure TXRayCastBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  A, B, C, D, E: TAffineVector;
begin
  if Assigned(FOnGetHeight) then
  begin
    FAxis1.Sub_00614578;
    FAxis2.Sub_00614578;
    A := OwnerBaseSceneObject.Up.Sub_00890D28;
    B := OwnerBaseSceneObject.Direction.Sub_00890D28;
    C := Sub_004A2A60(B, A);
    NormalizeVector3(C);
    B := Sub_004A2A60(FAxis2.FDir, FAxis1.FDir);
    A := Sub_004A2A60(C, B);
    D := VectorAdd3(FAxis1.FWheelLeft.FAbsolutePosition, FAxis1.FWheelRight.FAbsolutePosition);
    E := VectorAdd3(FAxis2.FWheelLeft.FAbsolutePosition, FAxis2.FWheelRight.FAbsolutePosition);
    D := VectorAdd3(D, E);
    OwnerBaseSceneObject.Position.Sub_00890D00(VectorScale3(D, 0.25));
    OwnerBaseSceneObject.Up.Sub_00890D00(A);
    OwnerBaseSceneObject.Direction.Sub_00890D00(B);
    if OwnerBaseSceneObject is TXGameObject then
      TXGameObject(OwnerBaseSceneObject).FField0226 := True;
  end;
end;

{ 0x6198C0 }
class function TXRayCastBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Multiple points raycast behaviour';
end;

{ 0x619900 }
class function TXRayCastBehaviour.FriendlyName: AnsiString;
begin
  Result := 'MultipleRayCast';
end;

{ 0x61992C }
class function TXRayCastBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x619930 }
procedure TXRayCastBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FAxis1.Sub_00614730(Reader);
  FAxis2.Sub_00614730(Reader);
end;

{ 0x619960 }
procedure TXRayCastBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FAxis1.Sub_00614750(Writer);
  FAxis2.Sub_00614750(Writer);
end;

{ 0x619990 }
function TXRayCastBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FAxis1.Sub_00614628(AStruct.Sub_008959F8('Axis1'));
    FAxis2.Sub_00614628(AStruct.Sub_008959F8('Axis2'));
    Result := True;
  end;
end;

{ 0x619A5C }
function TXRayCastBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    FAxis1.Sub_00614690(AStruct.Sub_00895430('Axis1'));
    FAxis2.Sub_00614690(AStruct.Sub_00895430('Axis2'));
    Result := True;
  end;
end;

{ 0x619B58 }
procedure TXRayCastBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'Axis1WheelLeftMin') then FAxis1.FWheelLeft.FMin := AValue
  else if SameText(AName, 'Axis1WheelLeftMax') then FAxis1.FWheelLeft.FMax := AValue
  else if SameText(AName, 'Axis1WheelLeftStiffness') then FAxis1.FWheelLeft.FStiffness := AValue
  else if SameText(AName, 'Axis1WheelRightMin') then FAxis1.FWheelRight.FMin := AValue
  else if SameText(AName, 'Axis1WheelRightMax') then FAxis1.FWheelRight.FMax := AValue
  else if SameText(AName, 'Axis1WheelRightStiffness') then FAxis1.FWheelRight.FStiffness := AValue
  else if SameText(AName, 'Axis2WheelLeftMin') then FAxis2.FWheelLeft.FMin := AValue
  else if SameText(AName, 'Axis2WheelLeftMax') then FAxis2.FWheelLeft.FMax := AValue
  else if SameText(AName, 'Axis2WheelLeftStiffness') then FAxis2.FWheelLeft.FStiffness := AValue
  else if SameText(AName, 'Axis2WheelRightMin') then FAxis2.FWheelRight.FMin := AValue
  else if SameText(AName, 'Axis2WheelRightMax') then FAxis2.FWheelRight.FMax := AValue
  else if SameText(AName, 'Axis2WheelRightStiffness') then FAxis2.FWheelRight.FStiffness := AValue;
end;

{ 0x619E4C }
procedure TXRayCastBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x619EBC }
procedure TXRayCastBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'Axis1Dir') then
    Sub_004A2188(FAxis1.FDir, X, Y, Z)
  else if SameText(AName, 'Axis1WheelLeftPosition') then
    Sub_004A2188(FAxis1.FWheelLeft.FPosition, X, Y, Z)
  else if SameText(AName, 'Axis1WheelRightPosition') then
    Sub_004A2188(FAxis1.FWheelRight.FPosition, X, Y, Z)
  else if SameText(AName, 'Axis2Dir') then
    Sub_004A2188(FAxis2.FDir, X, Y, Z)
  else if SameText(AName, 'Axis2WheelLeftPosition') then
    Sub_004A2188(FAxis2.FWheelLeft.FPosition, X, Y, Z)
  else
  begin
    if not SameText(AName, 'Axis2WheelRightPosition') then Exit;
    Sub_004A2188(FAxis2.FWheelRight.FPosition, X, Y, Z);
  end;
end;

{ 0x61A068 }
function TXRayCastBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'Axis1WheelLeftMin') then Result := FAxis1.FWheelLeft.FMin
  else if SameText(AName, 'Axis1WheelLeftMax') then Result := FAxis1.FWheelLeft.FMax
  else if SameText(AName, 'Axis1WheelLeftStiffness') then Result := FAxis1.FWheelLeft.FStiffness
  else if SameText(AName, 'Axis1WheelRightMin') then Result := FAxis1.FWheelRight.FMin
  else if SameText(AName, 'Axis1WheelRightMax') then Result := FAxis1.FWheelRight.FMax
  else if SameText(AName, 'Axis1WheelRightStiffness') then Result := FAxis1.FWheelRight.FStiffness
  else if SameText(AName, 'Axis2WheelLeftMin') then Result := FAxis2.FWheelLeft.FMin
  else if SameText(AName, 'Axis2WheelLeftMax') then Result := FAxis2.FWheelLeft.FMax
  else if SameText(AName, 'Axis2WheelLeftStiffness') then Result := FAxis2.FWheelLeft.FStiffness
  else if SameText(AName, 'Axis2WheelRightMin') then Result := FAxis2.FWheelRight.FMin
  else if SameText(AName, 'Axis2WheelRightMax') then Result := FAxis2.FWheelRight.FMax
  else if SameText(AName, 'Axis2WheelRightStiffness') then Result := FAxis2.FWheelRight.FStiffness
  else Result := 0;
end;

{ 0x61A360 }
function TXRayCastBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x61A3A0 }
procedure TXRayCastBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'Axis1Dir') then
  begin
    X := FAxis1.FDir[0]; Y := FAxis1.FDir[1]; Z := FAxis1.FDir[2];
  end
  else if SameText(AName, 'Axis1WheelLeftPosition') then
  begin
    X := FAxis1.FWheelLeft.FPosition[0]; Y := FAxis1.FWheelLeft.FPosition[1]; Z := FAxis1.FWheelLeft.FPosition[2];
  end
  else if SameText(AName, 'Axis1WheelRightPosition') then
  begin
    X := FAxis1.FWheelRight.FPosition[0]; Y := FAxis1.FWheelRight.FPosition[1]; Z := FAxis1.FWheelRight.FPosition[2];
  end
  else if SameText(AName, 'Axis2Dir') then
  begin
    X := FAxis2.FDir[0]; Y := FAxis2.FDir[1]; Z := FAxis2.FDir[2];
  end
  else if SameText(AName, 'Axis2WheelLeftPosition') then
  begin
    X := FAxis2.FWheelLeft.FPosition[0]; Y := FAxis2.FWheelLeft.FPosition[1]; Z := FAxis2.FWheelLeft.FPosition[2];
  end
  else if SameText(AName, 'Axis2WheelRightPosition') then
  begin
    X := FAxis2.FWheelRight.FPosition[0]; Y := FAxis2.FWheelRight.FPosition[1]; Z := FAxis2.FWheelRight.FPosition[2];
  end
  else
  begin
    X := 0; Y := 0; Z := 0;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXMoveRotateWaveBehaviour                                                                                        }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x61A594 }
procedure TXMoveRotateWaveBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FPitchAngle);
  Writer.WriteSingle(FRollAngle);
  Writer.WriteSingle(FTurnAngle);
  Writer.WriteSingle(FWavingAmpX);
  Writer.WriteSingle(FWavingAmpY);
  Writer.WriteSingle(FWavingAmpZ);
  Writer.WriteSingle(FWavingFreqX);
  Writer.WriteSingle(FWavingFreqY);
  Writer.WriteSingle(FWavingFreqZ);
  Writer.WriteSingle(FWaveTimeX);
  Writer.WriteSingle(FWaveTimeY);
  Writer.WriteSingle(FWaveTimeZ);
  Writer.Write(FWaveSinCosX, 1);
  Writer.Write(FWaveSinCosY, 1);
  Writer.Write(FWaveSinCosZ, 1);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteBoolean(FForceMatrixOnDestroy);
  Writer.WriteString(FOnStatePathTravelStart);
  Writer.WriteString(FOnStatePathTravelStop);
  Writer.WriteString(FOnStateAllPathTravelledOver);
  Writer.Write(FMovementPathPosition, 1);
  Writer.Write(FMovementPathScale, 1);
  Writer.Write(FMovementPathRotate, 1);
  Writer.WriteSingle(FOffsetTime);
end;

{ 0x61A6C0 }
procedure TXMoveRotateWaveBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FPitchAngle := Reader.ReadSingle;
  FRollAngle := Reader.ReadSingle;
  FTurnAngle := Reader.ReadSingle;
  FWavingAmpX := Reader.ReadSingle;
  FWavingAmpY := Reader.ReadSingle;
  FWavingAmpZ := Reader.ReadSingle;
  FWavingFreqX := Reader.ReadSingle;
  FWavingFreqY := Reader.ReadSingle;
  FWavingFreqZ := Reader.ReadSingle;
  FWaveTimeX := Reader.ReadSingle;
  FWaveTimeY := Reader.ReadSingle;
  FWaveTimeZ := Reader.ReadSingle;
  Reader.Read(FWaveSinCosX, 1);
  Reader.Read(FWaveSinCosY, 1);
  Reader.Read(FWaveSinCosZ, 1);
  FEnabled := Reader.ReadBoolean;
  FForceMatrixOnDestroy := Reader.ReadBoolean;
  FOnStatePathTravelStart := Reader.ReadString;
  FOnStatePathTravelStop := Reader.ReadString;
  FOnStateAllPathTravelledOver := Reader.ReadString;
  Reader.Read(FMovementPathPosition, 1);
  Reader.Read(FMovementPathScale, 1);
  Reader.Read(FMovementPathRotate, 1);
  FOffsetTime := Reader.ReadSingle;
end;

{ 0x61A854: OnPathTravelStart handler of the movement. }
procedure TXMoveRotateWaveBehaviour.Sub_0061A854(Sender: TObject; Path: TOSWMovementPath);
begin
  if FOnStatePathTravelStart = '' then Exit;
  if OwnerBaseSceneObject = nil then Exit;
  TXGameObject(OwnerBaseSceneObject).Sub_007CA310(FOnStatePathTravelStart);
end;

{ 0x61A87C: OnPathTravelStop handler of the movement. }
procedure TXMoveRotateWaveBehaviour.Sub_0061A87C(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean);
begin
  if FOnStatePathTravelStop = '' then Exit;
  if OwnerBaseSceneObject = nil then Exit;
  TXGameObject(OwnerBaseSceneObject).Sub_007CA310(FOnStatePathTravelStop);
end;

{ 0x61A8A8: OnAllPathTravelledOver handler of the movement. }
procedure TXMoveRotateWaveBehaviour.Sub_0061A8A8(Sender: TObject);
begin
  if (FOnStateAllPathTravelledOver <> '') and (OwnerBaseSceneObject <> nil) then
    TXGameObject(OwnerBaseSceneObject).Sub_007CA310(FOnStateAllPathTravelledOver);
end;

{ 0x61A8D0 }
constructor TXMoveRotateWaveBehaviour.Create(AOwner: TOSWCollection);
begin
  FPitchAngle := 0;
  FRollAngle := 0;
  FTurnAngle := 0;
  FWavingAmpX := 0;
  FWavingAmpY := 0;
  FWavingAmpZ := 0;
  FWavingFreqX := 0;
  FWavingFreqY := 0;
  FWavingFreqZ := 0;
  FWaveTimeX := 0;
  FWaveTimeY := 0;
  FWaveTimeZ := 0;
  FWaveSinCosX := 0;
  FWaveSinCosY := 0;
  FWaveSinCosZ := 0;
  FEnabled := False;
  FForceMatrixOnDestroy := True;
  inherited Create(AOwner);
  OnPathTravelStart := Sub_0061A854;
  OnPathTravelStop := Sub_0061A87C;
  OnAllPathTravelledOver := Sub_0061A8A8;
  FOnStatePathTravelStart := '';
  FOnStatePathTravelStop := '';
  FOnStateAllPathTravelledOver := '';
  FMovementPathPosition := 1;
  FMovementPathScale := 2;
  FMovementPathRotate := 0;
  FOffsetTime := 0;
end;

{ 0x61A99C }
destructor TXMoveRotateWaveBehaviour.Destroy;
begin
  if FForceMatrixOnDestroy and (OwnerBaseSceneObject <> nil) then
    OwnerBaseSceneObject.Position.Sub_00890CD0(OwnerBaseSceneObject.Sub_004CC268[3]);
  inherited Destroy;
end;

{ 0x61A9FC }
procedure TXMoveRotateWaveBehaviour.Assign(Source: TPersistent);
var
  S: TXMoveRotateWaveBehaviour;
begin
  if Source is TXMoveRotateWaveBehaviour then
  begin
    S := TXMoveRotateWaveBehaviour(Source);
    FPitchAngle := S.FPitchAngle;
    FRollAngle := S.FRollAngle;
    FTurnAngle := S.FTurnAngle;
    FWavingAmpX := S.FWavingAmpX;
    FWavingAmpY := S.FWavingAmpY;
    FWavingAmpZ := S.FWavingAmpZ;
    FWavingFreqX := S.FWavingFreqX;
    FWavingFreqY := S.FWavingFreqY;
    FWavingFreqZ := S.FWavingFreqZ;
    FWaveTimeX := S.FWaveTimeX;
    FWaveTimeY := S.FWaveTimeY;
    FWaveTimeZ := S.FWaveTimeZ;
    FWaveSinCosX := S.FWaveSinCosX;
    FWaveSinCosY := S.FWaveSinCosY;
    FWaveSinCosZ := S.FWaveSinCosZ;
    FEnabled := S.FEnabled;
    FForceMatrixOnDestroy := S.FForceMatrixOnDestroy;
    FOnStatePathTravelStart := S.FOnStatePathTravelStart;
    FOnStatePathTravelStop := S.FOnStatePathTravelStop;
    FOnStateAllPathTravelledOver := S.FOnStateAllPathTravelledOver;
    FMovementPathPosition := S.FMovementPathPosition;
    FMovementPathScale := S.FMovementPathScale;
    FMovementPathRotate := S.FMovementPathRotate;
    FOffsetTime := S.FOffsetTime;
  end;
  inherited Assign(Source);
end;

{ 0x61AAC8 }
class function TXMoveRotateWaveBehaviour.FriendlyName: AnsiString;
begin
  Result := 'MoveRotateWaveBehaviour';
end;

{ 0x61AAFC }
class function TXMoveRotateWaveBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Move Rotate Wave behaviour';
end;

{ 0x61AB34 }
class function TXMoveRotateWaveBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x61AB38 }
procedure TXMoveRotateWaveBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
var
  Head, Tail: AnsiString;
  N: Integer;
begin
  if SameText(AName, 'Enabled') then FEnabled := AValue
  else if SameText(AName, 'ForceMatrixOnDestroy') then FForceMatrixOnDestroy := AValue
  else if SameText(AName, 'AutoStartNextPath') then AutoStartNextPath := AValue
  else
  begin
    N := Sub_0089B208(AName, Head, Tail);
    if SameText(Head, 'PathsLooped') and (N >= 0) and (N < Sub_00605D68) then
      Paths.Sub_0060590C(N).Looped := AValue
    else if SameText(Head, 'PathsShowPath') and (N >= 0) and (N < Sub_00605D68) then
      Paths.Sub_0060590C(N).SetShowPath(AValue);
  end;
end;

{ 0x61ACAC }
procedure TXMoveRotateWaveBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
var
  A, B: AnsiString;
  N: Integer;
begin
  if SameText(AName, 'ActivePathIndex') then
    SetActivePathIndex(AValue)
  else
  begin
    N := Sub_0089B208(AName, A, B);
    if SameText(A, 'PathsCurrentNodeIndex') and (N >= 0) and (N < Sub_00605D68) then
      Paths.Sub_0060590C(N).Sub_0060500C(AValue);
  end;
end;

{ 0x61AD88 }
procedure TXMoveRotateWaveBehaviour.Sub_004CC788(const AName: string; AValue: Single);
var
  S1, S2, S3, S4: AnsiString;
  I, J: Integer;
  Path: TOSWMovementPath;
  Node: TOSWPathNode;
begin
  if SameText(AName, 'PitchAngle') then FPitchAngle := AValue
  else if SameText(AName, 'RollAngle') then FRollAngle := AValue
  else if SameText(AName, 'TurnAngle') then FTurnAngle := AValue
  else if SameText(AName, 'WavingAmpX') then FWavingAmpX := AValue
  else if SameText(AName, 'WavingAmpY') then FWavingAmpY := AValue
  else if SameText(AName, 'WavingAmpZ') then FWavingAmpZ := AValue
  else if SameText(AName, 'WavingFreqX') then FWavingFreqX := AValue
  else if SameText(AName, 'WavingFreqY') then FWavingFreqY := AValue
  else if SameText(AName, 'WavingFreqZ') then FWavingFreqZ := AValue
  else if SameText(AName, 'WaveTimeX') then FWaveTimeX := AValue
  else if SameText(AName, 'WaveTimeY') then FWaveTimeY := AValue
  else if SameText(AName, 'WaveTimeZ') then FWaveTimeZ := AValue
  else if SameText(AName, 'OffsetTime') then FOffsetTime := AValue
  else if SameText(AName, 'StartPathTravel') then Sub_00605E48(AValue)
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if (I >= 0) and (I < Sub_00605D68) then
    begin
      Path := Paths.Sub_0060590C(I);
      if SameText(S1, 'StartTime') then
        Path.SetStartTime(AValue)
      else
      begin
        J := Sub_0089B208(S2, S3, S4);
        if (J >= 0) and (J < Path.Sub_006057E8) then
        begin
          Node := Path.Nodes.Sub_00604B34(J);
          if SameText(S1, 'PathsNodesX') then Node.X := AValue
          else if SameText(S1, 'PathsNodesY') then Node.Y := AValue
          else if SameText(S1, 'PathsNodesZ') then Node.Z := AValue
          else if SameText(S1, 'PathsNodesPitchAngle') then Node.PitchAngle := AValue
          else if SameText(S1, 'PathsNodesTurnAngle') then Node.TurnAngle := AValue
          else if SameText(S1, 'PathsNodesRollAngle') then Node.RollAngle := AValue
          else if SameText(S1, 'PathsNodesScaleX') then Node.ScaleX := AValue
          else if SameText(S1, 'PathsNodesScaleY') then Node.ScaleY := AValue
          else if SameText(S1, 'PathsNodesScaleZ') then Node.ScaleZ := AValue
          else if SameText(S1, 'PathsNodesSpeed') then Node.Speed := AValue;
        end;
      end;
    end;
  end;
end;

{ 0x61B364 }
procedure TXMoveRotateWaveBehaviour.Sub_004CC794(const AName: string; const AValue: string);
var
  A, B, A2, B2: AnsiString;
  I, J: Integer;
  It: TOSWMovementPath;
begin
  if SameText(AName, 'WaveSinCosX') then FWaveSinCosX := Sub_00895358(cWaveSinCosNames, AValue, FWaveSinCosX)
  else if SameText(AName, 'WaveSinCosY') then FWaveSinCosY := Sub_00895358(cWaveSinCosNames, AValue, FWaveSinCosY)
  else if SameText(AName, 'WaveSinCosZ') then FWaveSinCosZ := Sub_00895358(cWaveSinCosNames, AValue, FWaveSinCosZ)
  else if SameText(AName, 'OnStatePathTravelStart') then FOnStatePathTravelStart := AValue
  else if SameText(AName, 'OnStatePathTravelStop') then FOnStatePathTravelStop := AValue
  else if SameText(AName, 'OnStateAllPathTravelledOver') then FOnStateAllPathTravelledOver := AValue
  else if SameText(AName, 'MovementPathPosition') then
    FMovementPathPosition := Sub_00895358(cMovementPathPositionNames, AValue, FMovementPathPosition)
  else if SameText(AName, 'MovementPathScale') then
    FMovementPathScale := Sub_00895358(cMovementPathScaleNames, AValue, FMovementPathScale)
  else if SameText(AName, 'MovementPathRotate') then
    FMovementPathRotate := Sub_00895358(cMovementPathRotateNames, AValue, FMovementPathRotate)
  else if SameText(AName, 'StartPathTravel') then Sub_00605E80
  else if SameText(AName, 'StopPathTravel') then Sub_00605EB0
  else if SameText(AName, 'AddPath') then Sub_00605B94
  else if SameText(AName, 'ClearPaths') then Sub_00605B08
  else if SameText(AName, 'DeletePath') then Sub_00605BB8
  else
  begin
    I := Sub_0089B208(AName, A, B);
    if (I >= 0) and (I < Sub_00605D68) then
    begin
      It := Paths.Sub_0060590C(I);
      if SameText(A, 'DeletePath') then
        Sub_00605BC4(I)
      else if SameText(A, 'PathsName') then
        It.Name := AValue
      else if SameText(A, 'PathsPathSplineMode') then
        It.SetPathSplineMode(TLineSplineMode(Sub_00895358(cLineSplineModeNames, AValue,
          Ord(Paths.Sub_0060590C(I).PathSplineMode))))
      else if SameText(A, 'PathsAddNode') then
        It.Sub_0060588C
      else if SameText(A, 'PathsClearNodes') then
        It.Sub_00604FD4
      else if SameText(A, 'PathsDeleteNode') then
      begin
        J := Sub_0089B208(B, A2, B2);
        if (J >= 0) and (J < It.Sub_006057E8) then
          It.Sub_00605074(J);
      end;
    end;
  end;
end;

{ 0x61B8BC }
function TXMoveRotateWaveBehaviour.Sub_004CC728(const AName: string): Boolean;
var
  S1, S2: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'Enabled') then Result := FEnabled
  else if SameText(AName, 'ForceMatrixOnDestroy') then Result := FForceMatrixOnDestroy
  else if SameText(AName, 'AutoStartNextPath') then Result := AutoStartNextPath
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if SameText(S1, 'PathsLooped') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).Looped
    else if SameText(S1, 'PathsShowPath') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).ShowPath
    else if SameText(S1, 'PathsInTravel') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).InTravel
    else
      Result := False;
  end;
end;

{ 0x61BA78 }
function TXMoveRotateWaveBehaviour.Sub_004CC738(const AName: string): PtrInt;
var
  S1, S2: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'NextPath') then Result := Sub_00605C8C
  else if SameText(AName, 'PrevPath') then Result := Sub_00605CA0
  else if SameText(AName, 'FirstPath') then Result := Sub_00605CCC
  else if SameText(AName, 'LastPath') then Result := Sub_00605CE8
  else if SameText(AName, 'PathCount') then Result := Sub_00605D68
  else if SameText(AName, 'ActivePathIndex') then Result := ActivePathIndex
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if SameText(S1, 'PathsCurrentNodeIndex') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).CurrentNodeIndex
    else if SameText(S1, 'PathsNodeCount') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).Sub_006057E8
    else if SameText(S1, 'PathsPrevNode') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).Sub_006050F0
    else if SameText(S1, 'PathsNextNode') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).Sub_00605128
    else
      Result := 0;
  end;
end;

{ 0x61BD2C }
function TXMoveRotateWaveBehaviour.Sub_004CC72C(const AName: string): Single;
var
  I: Integer;
  S1, S2, S3, S4: AnsiString;
  P: TOSWMovementPath;
  N: TOSWPathNode;
begin
  if SameText(AName, 'PitchAngle') then Result := FPitchAngle
  else if SameText(AName, 'RollAngle') then Result := FRollAngle
  else if SameText(AName, 'TurnAngle') then Result := FTurnAngle
  else if SameText(AName, 'WavingAmpX') then Result := FWavingAmpX
  else if SameText(AName, 'WavingAmpY') then Result := FWavingAmpY
  else if SameText(AName, 'WavingAmpZ') then Result := FWavingAmpZ
  else if SameText(AName, 'WavingFreqX') then Result := FWavingFreqX
  else if SameText(AName, 'WavingFreqY') then Result := FWavingFreqY
  else if SameText(AName, 'WavingFreqZ') then Result := FWavingFreqZ
  else if SameText(AName, 'WaveTimeX') then Result := FWaveTimeX
  else if SameText(AName, 'WaveTimeY') then Result := FWaveTimeY
  else if SameText(AName, 'WaveTimeZ') then Result := FWaveTimeZ
  else if SameText(AName, 'OffsetTime') then Result := FOffsetTime
  else
  begin
    Result := 0;
    I := Sub_0089B208(AName, S1, S2);
    if (I >= 0) and (I < Sub_00605D68) then
    begin
      P := Paths.Sub_0060590C(I);
      if SameText(S1, 'StartTime') then Result := P.StartTime
      else if SameText(S1, 'EstimateTime') then Result := P.EstimateTime
      else
      begin
        I := Sub_0089B208(S2, S3, S4);
        if (I >= 0) and (I < P.Sub_006057E8) then
        begin
          N := P.Nodes.Sub_00604B34(I);
          if SameText(S1, 'PathsNodesX') then Result := N.X
          else if SameText(S1, 'PathsNodesY') then Result := N.Y
          else if SameText(S1, 'PathsNodesZ') then Result := N.Z
          else if SameText(S1, 'PathsNodesPitchAngle') then Result := N.PitchAngle
          else if SameText(S1, 'PathsNodesTurnAngle') then Result := N.TurnAngle
          else if SameText(S1, 'PathsNodesRollAngle') then Result := N.RollAngle
          else if SameText(S1, 'PathsNodesScaleX') then Result := N.ScaleX
          else if SameText(S1, 'PathsNodesScaleY') then Result := N.ScaleY
          else if SameText(S1, 'PathsNodesScaleZ') then Result := N.ScaleZ
          else if SameText(S1, 'PathsNodesSpeed') then Result := N.Speed;
        end;
      end;
    end;
  end;
end;

{ 0x61C2AC }
function TXMoveRotateWaveBehaviour.Sub_004CC73C(const AName: string): string;
var
  S, T: AnsiString;
  I: Integer;
begin
  if SameText(AName, 'WaveSinCosX') then Result := cWaveSinCosNames[FWaveSinCosX]
  else if SameText(AName, 'WaveSinCosY') then Result := cWaveSinCosNames[FWaveSinCosY]
  else if SameText(AName, 'WaveSinCosZ') then Result := cWaveSinCosNames[FWaveSinCosZ]
  else if SameText(AName, 'OnStatePathTravelStart') then Result := FOnStatePathTravelStart
  else if SameText(AName, 'OnStatePathTravelStop') then Result := FOnStatePathTravelStop
  else if SameText(AName, 'OnStateAllPathTravelledOver') then Result := FOnStateAllPathTravelledOver
  else if SameText(AName, 'MovementPathPosition') then Result := cMovementPathPositionNames[FMovementPathPosition]
  else if SameText(AName, 'MovementPathScale') then Result := cMovementPathScaleNames[FMovementPathScale]
  else if SameText(AName, 'MovementPathRotate') then Result := cMovementPathRotateNames[FMovementPathRotate]
  else
  begin
    I := Sub_0089B208(AName, S, T);
    if SameText(S, 'PathsName') and (I >= 0) and (I < Sub_00605D68) then
      Result := Paths.Sub_0060590C(I).Name
    else if SameText(S, 'PathsPathSplineMode') and (I >= 0) and (I < Sub_00605D68) then
      Result := cLineSplineModeNames[Ord(Paths.Sub_0060590C(I).PathSplineMode)]
    else
      Result := '';
  end;
end;

{ 0x61C5F4 }
function TXMoveRotateWaveBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  PNode, PathsNode, NodesNode, NN: TOSWParserStruct;
  P: TOSWMovementPath;
  PN: TOSWPathNode;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FPitchAngle := AStruct.Sub_00896B1C('PitchAngle', FPitchAngle);
    FRollAngle := AStruct.Sub_00896B1C('RollAngle', FRollAngle);
    FTurnAngle := AStruct.Sub_00896B1C('TurnAngle', FTurnAngle);
    FWavingAmpX := AStruct.Sub_00896B1C('WavingAmpX', FWavingAmpX);
    FWavingAmpY := AStruct.Sub_00896B1C('WavingAmpY', FWavingAmpY);
    FWavingAmpZ := AStruct.Sub_00896B1C('WavingAmpZ', FWavingAmpZ);
    FWavingFreqX := AStruct.Sub_00896B1C('WavingFreqX', FWavingFreqX);
    FWavingFreqY := AStruct.Sub_00896B1C('WavingFreqY', FWavingFreqY);
    FWavingFreqZ := AStruct.Sub_00896B1C('WavingFreqZ', FWavingFreqZ);
    FWaveTimeX := AStruct.Sub_00896B1C('WaveTimeX', FWaveTimeX);
    FWaveTimeY := AStruct.Sub_00896B1C('WaveTimeY', FWaveTimeY);
    FWaveTimeZ := AStruct.Sub_00896B1C('WaveTimeZ', FWaveTimeZ);
    FWaveSinCosX := Sub_00895358(cWaveSinCosNames, AStruct.Sub_00896BAC('WaveSinCosX', cWaveSinCosNames[FWaveSinCosX]),
      FWaveSinCosX);
    FWaveSinCosY := Sub_00895358(cWaveSinCosNames, AStruct.Sub_00896BAC('WaveSinCosY', cWaveSinCosNames[FWaveSinCosY]),
      FWaveSinCosY);
    FWaveSinCosZ := Sub_00895358(cWaveSinCosNames, AStruct.Sub_00896BAC('WaveSinCosZ', cWaveSinCosNames[FWaveSinCosZ]),
      FWaveSinCosZ);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    FForceMatrixOnDestroy := AStruct.Sub_008967B4('ForceMatrixOnDestroy', FForceMatrixOnDestroy);
    FOnStatePathTravelStart := AStruct.Sub_00896BAC('OnStatePathTravelStart', FOnStatePathTravelStart);
    FOnStatePathTravelStop := AStruct.Sub_00896BAC('OnStatePathTravelStop', FOnStatePathTravelStop);
    FOnStateAllPathTravelledOver := AStruct.Sub_00896BAC('OnStateAllPathTravelledOver', FOnStateAllPathTravelledOver);
    FMovementPathPosition := Sub_00895358(cMovementPathPositionNames, AStruct.Sub_00896BAC('MovementPathPosition',
      cMovementPathPositionNames[FMovementPathPosition]), FMovementPathPosition);
    FMovementPathScale := Sub_00895358(cMovementPathScaleNames, AStruct.Sub_00896BAC('MovementPathScale',
      cMovementPathScaleNames[FMovementPathScale]), FMovementPathScale);
    FMovementPathRotate := Sub_00895358(cMovementPathRotateNames, AStruct.Sub_00896BAC('MovementPathRotate',
      cMovementPathRotateNames[FMovementPathRotate]), FMovementPathRotate);
    Sub_00605B08;
    PathsNode := AStruct.Sub_008959F8('Paths');
    if PathsNode <> nil then
      for I := 0 to PathsNode.Sub_008959B0 - 1 do
      begin
        P := Sub_00605B94;
        PNode := PathsNode.Sub_00895D5C(I);
        P.Name := PNode.Sub_00896BAC('Name', P.Name);
        P.SetPathSplineMode(TLineSplineMode(Sub_00895358(cLineSplineModeNames, PNode.Sub_00896BAC('PathSplineMode',
          cLineSplineModeNames[Ord(P.PathSplineMode)]), Ord(P.PathSplineMode))));
        P.SetStartTime(PNode.Sub_00896B1C('StartTime', P.StartTime));
        P.Looped := PNode.Sub_008967B4('looped', P.Looped);
        P.SetShowPath(PNode.Sub_008967B4('ShowPath', P.ShowPath));
        NodesNode := PNode.Sub_008959F8('Nodes');
        for J := 0 to NodesNode.Sub_008959B0 - 1 do
        begin
          PN := P.Sub_0060588C;
          NN := NodesNode.Sub_00895D5C(J);
          PN.X := NN.Sub_00896B1C('X', PN.X);
          PN.Y := NN.Sub_00896B1C('Y', PN.Y);
          PN.Z := NN.Sub_00896B1C('Z', PN.Z);
          PN.PitchAngle := NN.Sub_00896B1C('PitchAngle', PN.PitchAngle);
          PN.TurnAngle := NN.Sub_00896B1C('TurnAngle', PN.TurnAngle);
          PN.RollAngle := NN.Sub_00896B1C('RollAngle', PN.RollAngle);
          PN.ScaleX := NN.Sub_00896B1C('ScaleX', PN.ScaleX);
          PN.ScaleY := NN.Sub_00896B1C('ScaleY', PN.ScaleY);
          PN.ScaleZ := NN.Sub_00896B1C('ScaleZ', PN.ScaleZ);
          PN.Speed := NN.Sub_00896B1C('Speed', PN.Speed);
        end;
        P.Sub_0060500C(PNode.Sub_00896A8C('CurrentNodeIndex', P.CurrentNodeIndex));
      end;
    AutoStartNextPath := AStruct.Sub_008967B4('AutoStartNextPath', AutoStartNextPath);
    SetActivePathIndex(AStruct.Sub_00896A8C('ActivePathIndex', ActivePathIndex));
    FOffsetTime := AStruct.Sub_00896B1C('OffsetTime', FOffsetTime);
    if AStruct.Sub_008967B4('StartPathTravel', False) then
      Sub_00605E80;
    if AStruct.Sub_008967B4('StopPathTravel', False) then
      Sub_00605EB0;
    Result := True;
  end;
end;

{ 0x61D08C }
function TXMoveRotateWaveBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  PW, PathsW, NodesW, NW: TOSWParserStruct;
  Path: TOSWMovementPath;
  Node: TOSWPathNode;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('PitchAngle', FPitchAngle);
    AStruct.Sub_0089713C('RollAngle', FRollAngle);
    AStruct.Sub_0089713C('TurnAngle', FTurnAngle);
    AStruct.Sub_0089713C('WavingAmpX', FWavingAmpX);
    AStruct.Sub_0089713C('WavingAmpY', FWavingAmpY);
    AStruct.Sub_0089713C('WavingAmpZ', FWavingAmpZ);
    AStruct.Sub_0089713C('WavingFreqX', FWavingFreqX);
    AStruct.Sub_0089713C('WavingFreqY', FWavingFreqY);
    AStruct.Sub_0089713C('WavingFreqZ', FWavingFreqZ);
    AStruct.Sub_0089713C('WaveTimeX', FWaveTimeX);
    AStruct.Sub_0089713C('WaveTimeY', FWaveTimeY);
    AStruct.Sub_0089713C('WaveTimeZ', FWaveTimeZ);
    AStruct.Sub_008971C4('WaveSinCosX', cWaveSinCosNames[FWaveSinCosX]);
    AStruct.Sub_008971C4('WaveSinCosY', cWaveSinCosNames[FWaveSinCosY]);
    AStruct.Sub_008971C4('WaveSinCosZ', cWaveSinCosNames[FWaveSinCosZ]);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    AStruct.Sub_00896E90('ForceMatrixOnDestroy', FForceMatrixOnDestroy);
    AStruct.Sub_008971C4('OnStatePathTravelStart', FOnStatePathTravelStart);
    AStruct.Sub_008971C4('OnStatePathTravelStop', FOnStatePathTravelStop);
    AStruct.Sub_008971C4('OnStateAllPathTravelledOver', FOnStateAllPathTravelledOver);
    AStruct.Sub_008971C4('MovementPathPosition', cMovementPathPositionNames[FMovementPathPosition]);
    AStruct.Sub_008971C4('MovementPathScale', cMovementPathScaleNames[FMovementPathScale]);
    AStruct.Sub_008971C4('MovementPathRotate', cMovementPathRotateNames[FMovementPathRotate]);
    PathsW := AStruct.Sub_00895430('Paths');
    for I := 0 to Sub_00605D68 - 1 do
    begin
      Path := Paths.Sub_0060590C(I);
      PW := PathsW.Sub_00895430('*');
      PW.Sub_008971C4('Name', Path.Name);
      PW.Sub_008971C4('PathSplineMode', cLineSplineModeNames[Ord(Path.PathSplineMode)]);
      PW.Sub_0089713C('StartTime', Path.StartTime);
      PW.Sub_00896E90('looped', Path.Looped);
      PW.Sub_00896E90('ShowPath', Path.ShowPath);
      NodesW := PW.Sub_00895430('Nodes');
      for J := 0 to Path.Sub_006057E8 - 1 do
      begin
        Node := Path.Nodes.Sub_00604B34(J);
        NW := NodesW.Sub_00895430('*');
        NW.Sub_0089713C('X', Node.X);
        NW.Sub_0089713C('Y', Node.Y);
        NW.Sub_0089713C('Z', Node.Z);
        NW.Sub_0089713C('PitchAngle', Node.PitchAngle);
        NW.Sub_0089713C('TurnAngle', Node.TurnAngle);
        NW.Sub_0089713C('RollAngle', Node.RollAngle);
        NW.Sub_0089713C('ScaleX', Node.ScaleX);
        NW.Sub_0089713C('ScaleY', Node.ScaleY);
        NW.Sub_0089713C('ScaleZ', Node.ScaleZ);
        NW.Sub_0089713C('Speed', Node.Speed);
      end;
      PW.Sub_008970B0('CurrentNodeIndex', Path.CurrentNodeIndex);
    end;
    AStruct.Sub_00896E90('AutoStartNextPath', AutoStartNextPath);
    AStruct.Sub_008970B0('ActivePathIndex', ActivePathIndex);
    AStruct.Sub_0089713C('OffsetTime', FOffsetTime);
    Result := True;
  end;
end;

{ 0x61D878: travels the active path (position/scale/rotation after the Movement* modes), adds the waving offsets
  and the constant rotations, then sets the owner's matrix. }
procedure TXMoveRotateWaveBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
  M: TMatrix;
  V: TVector;
  Obj: TOSWBaseSceneObject;
  K: TOSWMovementPath;
begin
  if not FEnabled then Exit;
  Obj := OwnerBaseSceneObject;
  if Obj = nil then Exit;
  if (ActivePathIndex >= 0) and Paths.Sub_0060590C(ActivePathIndex).InTravel then
  begin
    K := Paths.Sub_0060590C(ActivePathIndex);
    K.Sub_0060529C(progressTime.newTime);
    if K.CurrentNode <> nil then
    begin
      if FMovementPathPosition = 1 then
        Obj.Position.Sub_00890CD0(K.CurrentNode.FPosition)
      else if FMovementPathPosition = 2 then
        Obj.Position.Sub_00890ACC(K.CurrentNode.FPosition);
      if FMovementPathScale = 1 then
        Obj.Scale.Sub_00890CD0(K.CurrentNode.FScale)
      else if FMovementPathScale = 2 then
        Obj.Scale.Sub_00890CD0(Sub_004A3740(Obj.Scale.AsVector, K.CurrentNode.FScale));
      if FMovementPathRotate = 1 then
      begin
        TOSWImmaterialSceneObject(Obj).SetPitchAngle(K.CurrentNode.PitchAngle);
        TOSWImmaterialSceneObject(Obj).SetTurnAngle(K.CurrentNode.TurnAngle);
        TOSWImmaterialSceneObject(Obj).SetRollAngle(K.CurrentNode.RollAngle);
      end
      else if FMovementPathRotate = 2 then
      begin
        TOSWImmaterialSceneObject(Obj).SetPitchAngle(TOSWImmaterialSceneObject(Obj).GetPitchAngle +
          K.CurrentNode.PitchAngle);
        TOSWImmaterialSceneObject(Obj).SetTurnAngle(TOSWImmaterialSceneObject(Obj).GetTurnAngle +
          K.CurrentNode.TurnAngle);
        TOSWImmaterialSceneObject(Obj).SetRollAngle(TOSWImmaterialSceneObject(Obj).GetRollAngle +
          K.CurrentNode.RollAngle);
      end;
    end;
  end;
  V := Obj.Position.AsVector;
  if (FWavingAmpX <> 0) and (FWaveSinCosX <> 0) then
  begin
    T := FWavingFreqX * FWaveTimeX * (progressTime.newTime + FOffsetTime);
    if FWaveSinCosX = 1 then
      T := Sin(T) * FWavingAmpX
    else
      T := Cos(T) * FWavingAmpX;
    V[0] := V[0] + T;
  end;
  if (FWavingAmpY <> 0) and (FWaveSinCosY <> 0) then
  begin
    T := FWavingFreqY * FWaveTimeY * (progressTime.newTime + FOffsetTime);
    if FWaveSinCosY = 1 then
      T := Sin(T) * FWavingAmpY
    else
      T := Cos(T) * FWavingAmpY;
    V[1] := V[1] + T;
  end;
  if (FWavingAmpZ <> 0) and (FWaveSinCosZ <> 0) then
  begin
    T := FWavingFreqZ * FWaveTimeZ * (progressTime.newTime + FOffsetTime);
    if FWaveSinCosZ = 1 then
      T := Sin(T) * FWavingAmpZ
    else
      T := Cos(T) * FWavingAmpZ;
    V[2] := V[2] + T;
  end;
  if FTurnAngle <> 0 then
    TOSWImmaterialSceneObject(Obj).SetTurnAngle((progressTime.newTime + FOffsetTime) * FTurnAngle);
  if FRollAngle <> 0 then
    TOSWImmaterialSceneObject(Obj).SetRollAngle((progressTime.newTime + FOffsetTime) * FRollAngle);
  if FPitchAngle <> 0 then
    TOSWImmaterialSceneObject(Obj).SetPitchAngle((progressTime.newTime + FOffsetTime) * FPitchAngle);
  M := Obj.LocalMatrix^;
  Sub_004A229C(M[3], V);
  Obj.Sub_004CA110(M);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXRotationBehaviour                                                                                              }
{ ---------------------------------------------------------------------------------------------------------------- }

{ PORT: the target object and the reached object are game objects given by the scripts (handles) and read at every
  progress (the position of the target, the event of the reached object); the game does not forget them when they
  are destroyed, so a destroyed target was read from freed memory (the original's heap kept the old contents).
  Every destroyed scene object is forgotten by every rotation behaviour (OSWScene.PortAddSceneObjectDestroyedHook). }
var
  PortRotationBehaviours: TList = nil;

procedure PortRotationForget(Obj: TObject);
var
  I: Integer;
  B: TXRotationBehaviour;
begin
  if PortRotationBehaviours <> nil then
    for I := 0 to PortRotationBehaviours.Count - 1 do
    begin
      B := TXRotationBehaviour(PortRotationBehaviours[I]);
      if Pointer(B.FTargetObject) = Pointer(Obj) then
        B.FTargetObject := nil;
      if Pointer(B.FReachedObject) = Pointer(Obj) then
        B.FReachedObject := nil;
    end;
end;

{ 0x61DB88 (written from the disassembly) }
constructor TXRotationBehaviour.Create(AOwner: TOSWCollection);
begin
  if PortRotationBehaviours = nil then
  begin
    PortRotationBehaviours := TList.Create;
    PortAddSceneObjectDestroyedHook(PortRotationForget);
  end;
  PortRotationBehaviours.Add(Self);
  FUpVector := ZVector;
  FDirVector := YVector;
  FLeftAngle := Pi;
  FRightAngle := Pi;
  FSpeed := 0.005;
  inherited Create(AOwner);
end;

{ 0x61DC04 }
destructor TXRotationBehaviour.Destroy;
begin
  if PortRotationBehaviours <> nil then
    PortRotationBehaviours.Remove(Self);
  inherited Destroy;
end;

{ 0x61DC2C (written from the disassembly: copies +$0C..+$4B) }
procedure TXRotationBehaviour.Assign(Source: TPersistent);
var
  S: TXRotationBehaviour;
begin
  if Source is TXRotationBehaviour then
  begin
    S := TXRotationBehaviour(Source);
    FSpeed := S.FSpeed;
    FUpVector := S.FUpVector;
    FDirVector := S.FDirVector;
    FLeftAngle := S.FLeftAngle;
    FRightAngle := S.FRightAngle;
    FMode := S.FMode;
    FTargetDir := S.FTargetDir;
    FTargetPos := S.FTargetPos;
  end;
  inherited Assign(Source);
end;

{ 0x61DCB4: the direction ADir expressed in the owner's frame (right = up x direction, up, direction). }
function TXRotationBehaviour.Sub_0061DCB4(const ADir: TAffineVector): TAffineVector;
var
  M: TMatrix;
begin
  Sub_004A229C(M[0], VectorCross4(OwnerBaseSceneObject.Up.AsVector, OwnerBaseSceneObject.Direction.AsVector));
  Sub_004A229C(M[1], OwnerBaseSceneObject.Up.AsVector);
  Sub_004A229C(M[2], OwnerBaseSceneObject.Direction.AsVector);
  Sub_004A225C(M[3], 0, 0, 0, 0);
  M[0][3] := 0;
  M[1][3] := 0;
  M[2][3] := 0;
  M[3][3] := 0;
  NormalizeVector4(M[0]);
  NormalizeVector4(M[1]);
  NormalizeVector4(M[2]);
  Result := VectorTransform3(ADir, M);
end;

{ 0x61DD68: turns the owner around FUpVector: rbmLoop continuously, the other modes towards the target direction
  (direction / position / object) within the left/right angle limits; fires ReachedEvent on ReachedObject when the
  remaining angle is below ReachedEpsilon degrees. }
procedure TXRotationBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  S0, S4, S8, SC: Single;
  V10: TVector;
  V20, V2C: TAffineVector;
  O: TOSWBaseSceneObject;
begin
  if FMode <> rbmNone then
  begin
    S8 := FSpeed * progressTime.deltaTime;
    if FMode = rbmLoop then
    begin
      O := OwnerBaseSceneObject;
      O.Up.Sub_00890CD0(Sub_004A3B00(O.Up.AsVector, FUpVector, S8));
      O.Direction.Sub_00890CD0(Sub_004A3B00(O.Direction.AsVector, FUpVector, S8));
      Exit;
    end;
    case FMode of
      rbmToDirection:
        V20 := FTargetDir;
      rbmToPosition:
        V20 := Sub_00510528(OwnerBaseSceneObject.Sub_004CA4F8(FTargetPos), NullVector);
      rbmTargetObject:
        begin
          if FTargetObject = nil then Exit;
          V20 := Sub_00510528(AffineVectorFromVector(OwnerBaseSceneObject.Sub_004CA4D8(FTargetObject.Sub_004CA428)),
            NullVector);
        end;
    else
      Exit;
    end;
    if FMode <> rbmToDirection then
    begin
      V10 := Sub_004A572C(NullVector, FUpVector);
      Sub_004A7C6C(V20, FUpVector, V10, @V20);
      SC := VectorNorm3(V20);
      if SC < 0.0001 then Exit;
      ScaleVectorScalar(V20, 1 / SC);
    end;
    S0 := Sub_004A67B8(Sub_004A6E64(Sub_004A3528(FDirVector, V20), -1, 1));
    V2C := Sub_0061DCB4(FDirVector);
    SC := VectorDot3(FUpVector, Sub_004A2A60(FDirVector, V20));
    if SC > 0.002 then
    begin
      if VectorDot3(FUpVector, Sub_004A2A60(FDirVector, V2C)) > 1E-6 then
      begin
        S4 := Sub_004A67B8(Sub_004A6E64(Sub_004A3528(FDirVector, V2C), -1, 1));
        if S4 + S0 > FLeftAngle then
          S0 := FLeftAngle - S4;
      end;
      SC := -1;
    end
    else if SC < -0.002 then
    begin
      if VectorDot3(FUpVector, Sub_004A2A60(FDirVector, V2C)) < -1E-6 then
      begin
        S4 := Sub_004A67B8(Sub_004A6E64(Sub_004A3528(FDirVector, V2C), -1, 1));
        if S4 + S0 > FRightAngle then
          S0 := FRightAngle - S4;
      end;
      SC := 1;
    end
    else
    begin
      SC := 0;
      S0 := 0;
    end;
    if FReachedEpsilon * cPIdiv180 > S0 then
    begin
      if (FReachedObject <> nil) and (FReachedEvent <> '') then
        FReachedObject.Sub_007CA310(FReachedEvent);
    end;
    if S8 > S0 then
      S8 := S0;
    O := OwnerBaseSceneObject;
    O.Up.Sub_00890CD0(Sub_004A3B00(O.Up.AsVector, FUpVector, SC * S8));
    O.Direction.Sub_00890CD0(Sub_004A3B00(O.Direction.AsVector, FUpVector, SC * S8));
  end;
end;

{ 0x61E158 }
class function TXRotationBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Rotation behaviour';
end;

{ 0x61E188 }
class function TXRotationBehaviour.FriendlyName: AnsiString;
begin
  Result := 'RotationBehaviour';
end;

{ Resolves a game object by unique id, else by player and custom name: the pattern inlined in 0x61E1B8, 0x61EB44
  and the TLF animation readers. }
function XBehavioursFindGameObject(AOwner: TOSWBaseSceneObject; AUID: Integer;
  const APlayerName, ACustomName: AnsiString): TXGameObject;
begin
  if (AOwner <> nil) and (AOwner is TXGameObject) then
  begin
    if AUID > 0 then
      Result := TXGameObject(TXProject(GProject).GetSpacePartition.Sub_00828528(AUID))
    else if ACustomName <> '' then
      Result := TXGameObject(TXProject(GProject).FPlayers.Sub_0078F998(APlayerName, ACustomName))
    else
      Result := nil;
  end
  else
    Result := nil;
end;

{ 0x61E1B8 }
function TXRotationBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  S1, S2: AnsiString;
  K: Integer;
begin
  Result := False;
  if AStruct = nil then Exit;
  SetName(AStruct.Sub_00896BAC('Name', Name));
  FSpeed := AStruct.Sub_00896B1C('Speed', FSpeed);
  FUpVector := AStruct.Sub_008974F4('UpVector', FUpVector, 3);
  FDirVector := AStruct.Sub_008974F4('DirVector', FDirVector, 3);
  FLeftAngle := Sub_004A64E4(AStruct.Sub_00896B1C('LeftAngle', FLeftAngle));
  FRightAngle := Sub_004A64E4(AStruct.Sub_00896B1C('RightAngle', FRightAngle));
  FTargetDir := AStruct.Sub_008974F4('TargetDir', FTargetDir, 3);
  FTargetPos := AStruct.Sub_008974F4('TargetPos', FTargetPos, 3);
  FMode := TXRotationBehaviourMode(Sub_00895358(cRotationModeNames, AStruct.Sub_00896BAC('Mode',
    cRotationModeNames[Ord(FMode)]), 0));
  if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
  begin
    K := FTargetObject.FUniqueID;
    S1 := FTargetObject.Sub_007C7E58;
    S2 := FTargetObject.Sub_007C7D48;
  end
  else
  begin
    K := 0;
    S1 := '';
    S2 := '';
  end;
  K := AStruct.Sub_00896A8C('TargetObjUID', K);
  S1 := AStruct.Sub_00896BAC('TargetObjPlayerName', S1);
  S2 := AStruct.Sub_00896BAC('TargetObjCustomName', S2);
  FTargetObject := XBehavioursFindGameObject(OwnerBaseSceneObject, K, S1, S2);
  FReachedEvent := AStruct.Sub_00896BAC('ReachedEvent', FReachedEvent);
  if (FReachedObject <> nil) and (FReachedObject is TXGameObject) then
  begin
    K := FReachedObject.FUniqueID;
    S1 := FReachedObject.Sub_007C7E58;
    S2 := FReachedObject.Sub_007C7D48;
  end
  else
  begin
    K := 0;
    S1 := '';
    S2 := '';
  end;
  K := AStruct.Sub_00896A8C('ReachedObjectUID', K);
  S1 := AStruct.Sub_00896BAC('ReachedObjectPlayerName', S1);
  S2 := AStruct.Sub_00896BAC('ReachedObjectCustomName', S2);
  FReachedObject := XBehavioursFindGameObject(OwnerBaseSceneObject, K, S1, S2);
  FReachedEpsilon := AStruct.Sub_00896B1C('ReachedEpsilon', 0);
  Result := True;
end;

{ 0x61E70C }
function TXRotationBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if AStruct <> nil then
  begin
    S := ClassName;
    AStruct.Sub_008971C4('ClassName', S);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('Speed', FSpeed);
    AStruct.Sub_00897600('UpVector', FUpVector, 3);
    AStruct.Sub_00897600('DirVector', FDirVector, 3);
    AStruct.Sub_0089713C('LeftAngle', Sub_004A6520(FLeftAngle));
    AStruct.Sub_0089713C('RightAngle', Sub_004A6520(FRightAngle));
    AStruct.Sub_00897600('TargetDir', FTargetDir, 3);
    AStruct.Sub_00897600('TargetPos', FTargetPos, 3);
    AStruct.Sub_008971C4('Mode', cRotationModeNames[Ord(FMode)]);
    if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
    begin
      AStruct.Sub_008970B0('TargetObjUID', FTargetObject.FUniqueID);
      AStruct.Sub_008971C4('TargetObjPlayerName', FTargetObject.Sub_007C7E58);
      AStruct.Sub_008971C4('TargetObjCustomName', FTargetObject.Sub_007C7D48);
    end
    else
    begin
      AStruct.Sub_008970B0('TargetObjUID', 0);
      AStruct.Sub_008971C4('TargetObjPlayerName', '');
      AStruct.Sub_008971C4('TargetObjCustomName', '');
    end;
    AStruct.Sub_008971C4('ReachedEvent', FReachedEvent);
    if FReachedObject <> nil then
    begin
      AStruct.Sub_008970B0('ReachedObjectUID', FReachedObject.FUniqueID);
      AStruct.Sub_008971C4('ReachedObjectPlayerName', FReachedObject.Sub_007C7E58);
      AStruct.Sub_008971C4('ReachedObjectCustomName', FReachedObject.Sub_007C7D48);
    end
    else
    begin
      AStruct.Sub_008970B0('ReachedObjectUID', 0);
      AStruct.Sub_008971C4('ReachedObjectPlayerName', '');
      AStruct.Sub_008971C4('ReachedObjectCustomName', '');
    end;
    AStruct.Sub_0089713C('ReachedEpsilon', FReachedEpsilon);
    Result := True;
  end;
end;

{ 0x61EB40 }
class function TXRotationBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x61EB44 }
procedure TXRotationBehaviour.ReadFromFiler(Reader: TReader);
var
  UID: Integer;
  S1, S2: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FSpeed := Reader.ReadSingle;
  Reader.Read(FUpVector, 12);
  Reader.Read(FDirVector, 12);
  FLeftAngle := Reader.ReadSingle;
  FRightAngle := Reader.ReadSingle;
  Reader.Read(FTargetDir, 12);
  Reader.Read(FTargetPos, 12);
  Reader.Read(FMode, 1);
  UID := Reader.ReadInteger;
  S1 := Reader.ReadString;
  S2 := Reader.ReadString;
  FTargetObject := XBehavioursFindGameObject(OwnerBaseSceneObject, UID, S1, S2);
  FReachedEvent := Reader.ReadString;
  UID := Reader.ReadInteger;
  S1 := Reader.ReadString;
  S2 := Reader.ReadString;
  FReachedObject := XBehavioursFindGameObject(OwnerBaseSceneObject, UID, S1, S2);
  FReachedEpsilon := Reader.ReadSingle;
end;

{ 0x61ED34 }
procedure TXRotationBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FSpeed);
  Writer.Write(FUpVector, 12);
  Writer.Write(FDirVector, 12);
  Writer.WriteSingle(FLeftAngle);
  Writer.WriteSingle(FRightAngle);
  Writer.Write(FTargetDir, 12);
  Writer.Write(FTargetPos, 12);
  Writer.Write(FMode, 1);
  if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
  begin
    Writer.WriteInteger(FTargetObject.FUniqueID);
    Writer.WriteString(FTargetObject.Sub_007C7E58);
    Writer.WriteString(FTargetObject.Sub_007C7D48);
  end
  else
  begin
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteString(FReachedEvent);
  if (FReachedObject <> nil) and (FReachedObject is TXGameObject) then
  begin
    Writer.WriteInteger(FReachedObject.FUniqueID);
    Writer.WriteString(FReachedObject.Sub_007C7E58);
    Writer.WriteString(FReachedObject.Sub_007C7D48);
  end
  else
  begin
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteSingle(FReachedEpsilon);
end;

{ 0x61EED8 }
function TXRotationBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  Result := False;
end;

{ 0x61EEDC }
function TXRotationBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'ReachedEpsilon') then
    Result := FReachedEpsilon
  else
    Result := 0;
end;

{ 0x61EF20 }
function TXRotationBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  Result := 0;
  if SameText(AName, 'TargetObj') then
    Result := PtrInt(FTargetObject)
  else if SameText(AName, 'ReachedObj') then
    Result := PtrInt(FReachedObject);
end;

{ 0x61EF80 (written from the disassembly) }
function TXRotationBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Mode') then
    Result := cRotationModeNames[Ord(FMode)]
  else if SameText(AName, 'ReachedEvent') then
    Result := FReachedEvent
  else
    Result := '';
end;

{ 0x61F000 }
procedure TXRotationBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
end;

{ 0x61F004 }
procedure TXRotationBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if not SameText(AName, 'ReachedEpsilon') then Exit;
  FReachedEpsilon := AValue;
end;

{ 0x61F044: the value is a script object handle. }
procedure TXRotationBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'TargetObj') then
    FTargetObject := TXGameObject(Sub_00705944.Sub_00706090(TObject(AValue)))
  else
  begin
    if not SameText('ReachedObj', AName) then Exit;
    FReachedObject := TXGameObject(Sub_00705944.Sub_00706090(TObject(AValue)));
  end;
end;

{ 0x61F0BC }
procedure TXRotationBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if SameText('Mode', AName) then
    FMode := TXRotationBehaviourMode(Sub_00895358(cRotationModeNames, AValue, 0))
  else if SameText('ReachedEvent', AName) then
    FReachedEvent := AValue;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXTiltBehaviour                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x61F170 }
procedure TXTiltBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteSingle(FProgressTime);
  Writer.WriteSingle(FMaxAngle);
  Writer.WriteSingle(FTiltKoef);
  Writer.Write(FPreviousDirection, 12);
  Writer.WriteBoolean(FReachHeight);
  Writer.WriteSingle(FHeight);
  Writer.WriteSingle(FReachHeightSpeed);
  Writer.Write(FLeftBorder, 12);
  Writer.Write(FRightBorder, 12);
  Writer.WriteBoolean(FCalculatedBorders);
  Writer.WriteInteger(FSpeedDir);
end;

{ 0x61F214 }
procedure TXTiltBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FProgressTime := Reader.ReadSingle;
  FMaxAngle := Reader.ReadSingle;
  FTiltKoef := Reader.ReadSingle;
  Reader.Read(FPreviousDirection, 12);
  FReachHeight := Reader.ReadBoolean;
  FHeight := Reader.ReadSingle;
  FReachHeightSpeed := Reader.ReadSingle;
  Reader.Read(FLeftBorder, 12);
  Reader.Read(FRightBorder, 12);
  FCalculatedBorders := Reader.ReadBoolean;
  FSpeedDir := Reader.ReadInteger;
end;

{ 0x61F2BC (written from the disassembly) }
constructor TXTiltBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FProgressTime := 1;
  FDeltaTime := 0;
  FMaxAngle := 0;
  FPreviousDirection := AffineVectorFromVector(NullHmgPoint);
  FTiltKoef := 0.4;
  FReachHeight := False;
  FHeight := 0;
  FLeftBorder := AffineVectorFromVector(NullHmgPoint);
  FRightBorder := AffineVectorFromVector(NullHmgPoint);
  FCalculatedBorders := False;
  FSpeedDir := 1;
  FReachHeightSpeed := 0;
end;

{ 0x61F364 }
destructor TXTiltBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x61F38C }
procedure TXTiltBehaviour.Assign(Source: TPersistent);
var
  S: TXTiltBehaviour;
begin
  if Source is TXTiltBehaviour then
  begin
    S := TXTiltBehaviour(Source);
    FPreviousDirection := S.FPreviousDirection;
    FLeftBorder := S.FLeftBorder;
    FRightBorder := S.FRightBorder;
    FProgressTime := S.FProgressTime;
    FDeltaTime := S.FDeltaTime;
    FMaxAngle := S.FMaxAngle;
    FTiltKoef := S.FTiltKoef;
    FReachHeight := S.FReachHeight;
    FHeight := S.FHeight;
    FReachHeightSpeed := S.FReachHeightSpeed;
    FCalculatedBorders := S.FCalculatedBorders;
    FSpeedDir := S.FSpeedDir;
  end;
  inherited Assign(Source);
end;

{ 0x61F420 }
class function TXTiltBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Tilt behaviour';
end;

{ 0x61F44C }
class function TXTiltBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Tilt';
end;

{ 0x61F470 }
class function TXTiltBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x61F474 }
procedure TXTiltBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'ReachHeight') then
    FReachHeight := AValue
  else
  begin
    if not SameText(AName, 'CalculatedBorders') then Exit;
    FCalculatedBorders := AValue;
  end;
end;

{ 0x61F4DC }
procedure TXTiltBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if not SameText(AName, 'SpeedDir') then Exit;
  FSpeedDir := AValue;
end;

{ 0x61F510 }
procedure TXTiltBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'DeltaTime') then FDeltaTime := AValue
  else if SameText(AName, 'ProgressTime') then FProgressTime := AValue
  else if SameText(AName, 'MaxAngle') then FMaxAngle := AValue
  else if SameText(AName, 'TiltKoef') then FTiltKoef := AValue
  else if SameText(AName, 'Height') then FHeight := AValue
  else if SameText(AName, 'ReachHeightSpeed') then FReachHeightSpeed := AValue;
end;

{ 0x61F630 }
procedure TXTiltBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'PreviousDirection') then
    Sub_004A2170(FPreviousDirection, X, Y, Z)
  else if SameText(AName, 'LeftBorder') then
    Sub_004A2170(FLeftBorder, X, Y, Z)
  else
  begin
    if not SameText(AName, 'RightBorder') then Exit;
    Sub_004A2170(FRightBorder, X, Y, Z);
  end;
end;

{ 0x61F6EC }
procedure TXTiltBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x61F75C (written from the disassembly) }
function TXTiltBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'ReachHeight') then
  begin
    Result := FReachHeight;
    Exit;
  end;
  if SameText(AName, 'CalculatedBorders') then
    Result := FCalculatedBorders
  else
    Result := False;
end;

{ 0x61F7C4 }
function TXTiltBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'SpeedDir') then
  begin
    Result := FSpeedDir;
    Exit;
  end;
  Result := 0;
end;

{ 0x61F7FC }
function TXTiltBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'DeltaTime') then Result := FDeltaTime
  else if SameText(AName, 'ProgressTime') then Result := FProgressTime
  else if SameText(AName, 'MaxAngle') then Result := FMaxAngle
  else if SameText(AName, 'TiltKoef') then Result := FTiltKoef
  else if SameText(AName, 'Height') then Result := FHeight
  else if SameText(AName, 'ReachHeightSpeed') then Result := FReachHeightSpeed
  else Result := 0;
end;

{ 0x61F920 }
procedure TXTiltBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'PreviousDirection') then
  begin
    X := FPreviousDirection[0]; Y := FPreviousDirection[1]; Z := FPreviousDirection[2];
  end
  else if SameText(AName, 'LeftBorder') then
  begin
    X := FLeftBorder[0]; Y := FLeftBorder[1]; Z := FLeftBorder[2];
  end
  else
  begin
    if not SameText(AName, 'RightBorder') then Exit;
    X := FRightBorder[0]; Y := FRightBorder[1]; Z := FRightBorder[2];
  end;
end;

{ 0x61F9EC }
function TXTiltBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x61FA2C }
function TXTiltBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FDeltaTime := AStruct.Sub_00896B1C('DeltaTime', FDeltaTime);
    FProgressTime := AStruct.Sub_00896B1C('ProgressTime', FProgressTime);
    FMaxAngle := AStruct.Sub_00896B1C('MaxAngle', FMaxAngle);
    FTiltKoef := AStruct.Sub_00896B1C('TiltKoef', FTiltKoef);
    FPreviousDirection := AStruct.Sub_008974F4('PreviousDirection', FPreviousDirection, 3);
    FReachHeight := AStruct.Sub_008967B4('ReachHeight', FReachHeight);
    FHeight := AStruct.Sub_00896B1C('Height', FHeight);
    FReachHeightSpeed := AStruct.Sub_00896B1C('ReachHeightSpeed', FReachHeightSpeed);
    FLeftBorder := AStruct.Sub_008974F4('LeftBorder', FLeftBorder, 3);
    FRightBorder := AStruct.Sub_008974F4('RightBorder', FRightBorder, 3);
    FCalculatedBorders := AStruct.Sub_008967B4('CalculatedBorders', FCalculatedBorders);
    FSpeedDir := AStruct.Sub_00896A8C('SpeedDir', FSpeedDir);
    Result := True;
  end;
end;

{ 0x61FCD4 }
function TXTiltBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('DeltaTime', FDeltaTime);
    AStruct.Sub_0089713C('ProgressTime', FProgressTime);
    AStruct.Sub_0089713C('MaxAngle', FMaxAngle);
    AStruct.Sub_0089713C('TiltKoef', FTiltKoef);
    AStruct.Sub_00897600('PreviousDirection', FPreviousDirection, 3);
    AStruct.Sub_00896E90('ReachHeight', FReachHeight);
    AStruct.Sub_0089713C('Height', FHeight);
    AStruct.Sub_0089713C('ReachHeightSpeed', FReachHeightSpeed);
    AStruct.Sub_00897600('LeftBorder', FLeftBorder, 3);
    AStruct.Sub_00897600('RightBorder', FRightBorder, 3);
    AStruct.Sub_00896E90('CalculatedBorders', FCalculatedBorders);
    AStruct.Sub_008970B0('SpeedDir', FSpeedDir);
    Result := True;
  end;
end;

{ 0x61FF48: tilts the owner game object after its track (heading change times TiltKoef, limited by MaxAngle) and,
  with ReachHeight, moves its height towards Height by ReachHeightSpeed per second. }
procedure TXTiltBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  S8, SC, S10, S14: Single;
  V20, V2C, V38, V44, V50, V5C: TAffineVector;
  O: TXGameObject;
  Track: TXTrackPoint;
begin
  O := TXGameObject(OwnerBaseSceneObject);
  Track := TXTrackPoint(O.FField0495);
  if Track.FField_44 < Track.Sub_007D1E20 then
  begin
    V44 := YVector;
    V2C := AffineVectorFromVector(O.Sub_004CA428);
    V20 := Track.Sub_007D5A2C(Track.FField_44).FPosition;
    V50 := AffineVectorFromVector(O.Sub_004CA3B8);
    V5C := VectorSubtract3(V2C, V20);
    NormalizeVector3(V5C);
    if not Sub_0050FD4C(V50, V5C) and not Sub_0050FD4C(FPreviousDirection, AffineVectorFromVector(O.Sub_004CA3B8)) then
    begin
      V38 := Sub_004A2A60(V50, V5C);
      SC := Sub_004A6AF8(V38[1]) * -Sub_004A31FC(V38);
      V38 := Sub_004A2A60(FPreviousDirection, AffineVectorFromVector(O.Sub_004CA3B8));
      S10 := Sub_004A31FC(V38);
      S8 := Sub_004A64E4(FMaxAngle) * FTiltKoef * SC * S10;
      S8 := S8 / progressTime.deltaTime;
      Sub_004A3A84(V44, V50, S8);
      O.Sub_004CA37C(VectorMake(V44, 0));
    end
    else
      O.Sub_004CA37C(VectorMake(YVector, 0));
    FPreviousDirection := AffineVectorFromVector(O.Sub_004CA3B8);
  end;
  if FReachHeight then
  begin
    if Abs(O.Position.Sub_00890D28[1] - FHeight) > FReachHeightSpeed * progressTime.deltaTime then
    begin
      S14 := O.Position.Sub_00890D28[1];
      if O.Position.Sub_00890D28[1] < FHeight then
        S14 := S14 + FReachHeightSpeed * progressTime.deltaTime
      else
        S14 := S14 - FReachHeightSpeed * progressTime.deltaTime;
      O.Position.Sub_00890D00(AffineVectorMake(O.Position.AsVector[0], S14, O.Position.AsVector[2]));
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPhysicalFallBehaviour                                                                                          }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x62025C }
procedure TXPhysicalFallBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FSpeed);
  Writer.WriteSingle(FDeceleration);
  Writer.WriteSingle(FVSpeed);
  Writer.WriteInteger(FVSpeedSign);
  Writer.WriteSingle(FVDeceleration);
  Writer.WriteSingle(FHeight);
  Writer.WriteInteger(FHSign);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteSingle(FProgressDeltaTime);
  Writer.WriteSingle(FGravity);
  Writer.WriteSingle(FEnergyLoss);
  Writer.WriteSingle(FRotationSpeed);
  Writer.WriteBoolean(FRotate);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteBoolean(FFreeWhenDone);
end;

{ 0x620310 }
procedure TXPhysicalFallBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FSpeed := Reader.ReadSingle;
  FDeceleration := Reader.ReadSingle;
  FVSpeed := Reader.ReadSingle;
  FVSpeedSign := Reader.ReadInteger;
  FVDeceleration := Reader.ReadSingle;
  FHeight := Reader.ReadSingle;
  FHSign := Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FProgressDeltaTime := Reader.ReadSingle;
  FGravity := Reader.ReadSingle;
  FEnergyLoss := Reader.ReadSingle;
  FRotationSpeed := Reader.ReadSingle;
  FRotate := Reader.ReadBoolean;
  FEnabled := Reader.ReadBoolean;
  FFreeWhenDone := Reader.ReadBoolean;
end;

{ 0x6203CC (written from the disassembly) }
constructor TXPhysicalFallBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FSpeed := 0.1;
  FDeceleration := 0.05;
  FHeight := 0;
  FVSpeed := 0;
  FVSpeedSign := 1;
  FVDeceleration := 0.01;
  FHSign := 1;
  FDirection := AffineVectorMake(1, 0, 0);
  NormalizeVector3(FDirection);
  FDeltaTime := 0;
  FProgressDeltaTime := 0.01;
  FGravity := 20;
  FEnergyLoss := 0.95;
  FRotationSpeed := 1;
  FRotate := True;
  FEnabled := True;
  FFreeWhenDone := True;
  FRadius := 0;
end;

{ 0x620494 }
destructor TXPhysicalFallBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x6204BC }
procedure TXPhysicalFallBehaviour.Assign(Source: TPersistent);
var
  S: TXPhysicalFallBehaviour;
begin
  if Source is TXPhysicalFallBehaviour then
  begin
    S := TXPhysicalFallBehaviour(Source);
    FSpeed := S.FSpeed;
    FDeceleration := S.FDeceleration;
    FHeight := S.FHeight;
    FVSpeed := S.FVSpeed;
    FVSpeedSign := S.FVSpeedSign;
    FVDeceleration := S.FVDeceleration;
    FHSign := S.FHSign;
    FDirection := S.FDirection;
    FDeltaTime := S.FDeltaTime;
    FProgressDeltaTime := S.FProgressDeltaTime;
    FGravity := S.FGravity;
    FEnergyLoss := S.FEnergyLoss;
    FRotationSpeed := S.FRotationSpeed;
    FRotate := S.FRotate;
    FEnabled := S.FEnabled;
    FFreeWhenDone := S.FFreeWhenDone;
    FRadius := S.FRadius;
  end;
  inherited Assign(Source);
end;

{ 0x620554 }
procedure TXPhysicalFallBehaviour.Sub_004CC720;
begin
  FEnabled := True;
  FSpeed := 0.1;
  FDeceleration := 0.05;
  FHeight := 0;
  FVSpeed := 0;
  FVSpeedSign := 1;
  FVDeceleration := 0.01;
  FHSign := 1;
  FDirection := AffineVectorMake(1, 0, 0);
  NormalizeVector3(FDirection);
  FGravity := 20;
  FEnergyLoss := 0.95;
  FRotationSpeed := 1;
  FRotate := True;
  FRadius := 0;
end;

{ 0x6205DC }
class function TXPhysicalFallBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Physical fall behaviour';
end;

{ 0x620610 }
class function TXPhysicalFallBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Physical fall';
end;

{ 0x62063C }
class function TXPhysicalFallBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x620640 (written from the disassembly) }
procedure TXPhysicalFallBehaviour.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
  FDeltaTime := 0;
end;

{ 0x62064C (written from the disassembly) }
procedure TXPhysicalFallBehaviour.SetProgressDeltaTime(Value: Single);
begin
  FProgressDeltaTime := Value;
  FDeltaTime := 0;
end;

{ 0x620660 }
procedure TXPhysicalFallBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Rotate') then
    FRotate := AValue
  else if SameText(AName, 'Enabled') then
    SetEnabled(AValue)
  else
  begin
    if not SameText(AName, 'FreeWhenDone') then Exit;
    FFreeWhenDone := AValue;
  end;
end;

{ 0x6206E8 }
procedure TXPhysicalFallBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'VSpeedSign') then
    FVSpeedSign := AValue
  else
  begin
    if not SameText(AName, 'HSign') then Exit;
    FHSign := AValue;
  end;
end;

{ 0x620744 }
procedure TXPhysicalFallBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'Speed') then FSpeed := AValue
  else if SameText(AName, 'Deceleration') then FDeceleration := AValue
  else if SameText(AName, 'VSpeed') then FVSpeed := AValue
  else if SameText(AName, 'VDeceleration') then FVDeceleration := AValue
  else if SameText(AName, 'Height') then FHeight := AValue
  else if SameText(AName, 'ProgressDeltaTime') then SetProgressDeltaTime(AValue)
  else if SameText(AName, 'Gravity') then FGravity := AValue
  else if SameText(AName, 'EnergyLoss') then FEnergyLoss := AValue
  else if SameText(AName, 'RotationSpeed') then FRotationSpeed := AValue
  else
  begin
    if not SameText(AName, 'Radius') then Exit;
    FRadius := AValue;
  end;
end;

{ 0x62091C }
procedure TXPhysicalFallBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x62098C }
procedure TXPhysicalFallBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if not SameText(AName, 'Direction') then Exit;
  FDirection[0] := X;
  FDirection[1] := Y;
  FDirection[2] := Z;
  NormalizeVector3(FDirection);
end;

{ 0x6209DC }
function TXPhysicalFallBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Rotate') then
    Result := FRotate
  else if SameText(AName, 'Enabled') then
    Result := FEnabled
  else if SameText(AName, 'FreeWhenDone') then
    Result := FFreeWhenDone
  else
    Result := False;
end;

{ 0x620A60 }
function TXPhysicalFallBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'VSpeedSign') then
  begin
    Result := FVSpeedSign;
    Exit;
  end;
  if SameText(AName, 'HSign') then
    Result := FHSign
  else
    Result := 0;
end;

{ 0x620ABC }
function TXPhysicalFallBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'Speed') then Result := FSpeed
  else if SameText(AName, 'Deceleration') then Result := FDeceleration
  else if SameText(AName, 'VSpeed') then Result := FVSpeed
  else if SameText(AName, 'VDeceleration') then Result := FVDeceleration
  else if SameText(AName, 'Height') then Result := FHeight
  else if SameText(AName, 'ProgressDeltaTime') then Result := FProgressDeltaTime
  else if SameText(AName, 'Gravity') then Result := FGravity
  else if SameText(AName, 'EnergyLoss') then Result := FEnergyLoss
  else if SameText(AName, 'RotationSpeed') then Result := FRotationSpeed
  else if SameText(AName, 'Radius') then Result := FRadius
  else Result := 0;
end;

{ 0x620C94 }
function TXPhysicalFallBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x620CD4 }
procedure TXPhysicalFallBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'Direction') then
  begin
    X := FDirection[0];
    Y := FDirection[1];
    Z := FDirection[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ 0x620D38 (written from the disassembly: the fields are read directly) }
function TXPhysicalFallBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FSpeed := AStruct.Sub_00896B1C('Speed', FSpeed);
    FDeceleration := AStruct.Sub_00896B1C('Deceleration', FDeceleration);
    FVSpeed := AStruct.Sub_00896B1C('VSpeed', FVSpeed);
    FVSpeedSign := AStruct.Sub_00896A8C('VSpeedSign', FVSpeedSign);
    FVDeceleration := AStruct.Sub_00896B1C('VDeceleration', FVDeceleration);
    FHeight := AStruct.Sub_00896B1C('Height', FHeight);
    FHSign := AStruct.Sub_00896A8C('HSign', FHSign);
    FProgressDeltaTime := AStruct.Sub_00896B1C('ProgressDeltaTime', FProgressDeltaTime);
    FGravity := AStruct.Sub_00896B1C('Gravity', FGravity);
    FEnergyLoss := AStruct.Sub_00896B1C('EnergyLoss', FEnergyLoss);
    FRotationSpeed := AStruct.Sub_00896B1C('RotationSpeed', FRotationSpeed);
    FRotate := AStruct.Sub_008967B4('Rotate', FRotate);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    FFreeWhenDone := AStruct.Sub_008967B4('FreeWhenDone', FFreeWhenDone);
    FDeltaTime := AStruct.Sub_00896B1C('DeltaTime', FDeltaTime);
    Result := True;
  end;
end;

{ 0x620FFC }
function TXPhysicalFallBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('Speed', FSpeed);
    AStruct.Sub_0089713C('Deceleration', FDeceleration);
    AStruct.Sub_0089713C('VSpeed', FVSpeed);
    AStruct.Sub_008970B0('VSpeedSign', FVSpeedSign);
    AStruct.Sub_0089713C('VDeceleration', FVDeceleration);
    AStruct.Sub_0089713C('Height', FHeight);
    AStruct.Sub_008970B0('HSign', FHSign);
    AStruct.Sub_0089713C('ProgressDeltaTime', FProgressDeltaTime);
    AStruct.Sub_0089713C('Gravity', FGravity);
    AStruct.Sub_0089713C('EnergyLoss', FEnergyLoss);
    AStruct.Sub_0089713C('RotationSpeed', FRotationSpeed);
    AStruct.Sub_00896E90('Rotate', FRotate);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    AStruct.Sub_00896E90('FreeWhenDone', FFreeWhenDone);
    AStruct.Sub_0089713C('DeltaTime', FDeltaTime);
    Result := True;
  end;
end;

{ 0x6212B8: ballistic fall over the terrain in fixed ProgressDeltaTime steps (energy kept across bounces minus the
  EnergyLoss share of the terrain normal), optional rolling; frees itself when at rest with FreeWhenDone. }
procedure TXPhysicalFallBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  Ang, H, Bv, C, K, E, A, L, D1, D2, T, Fr: Single;
  V2, Ax, P, Nrm: TAffineVector;
  Own: TOSWBaseSceneObject;
  B: Boolean;
begin
  if FEnabled then
  begin
    B := True;
    FDeltaTime := FDeltaTime + TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * progressTime.deltaTime /
      FProgressDeltaTime;
    if FDeltaTime > 1 then
    begin
      Own := OwnerBaseSceneObject;
      T := Sub_004A698C(FDeltaTime) * FProgressDeltaTime;
      P := Own.Position.Sub_00890D28;
      P := VectorAdd3(P, VectorScale3(FDirection, FSpeed * T));
      H := TXProject(GProject).GetTerrain.Sub_0080FFE0(P[0], -P[2]) + FRadius;
      if FSpeed > 0 then
        FSpeed := FSpeed - FDeceleration * T;
      if FSpeed < 0 then
        FSpeed := 0;
      A := Sqr(FSpeed) / 2;
      Bv := Sqr(FVSpeed) / 2;
      if FHeight < H then
        FHeight := H;
      if (A > 0) or (Bv > 0) or (FHeight > H) then
      begin
        B := False;
        C := FGravity * FHeight;
        FHeight := FHeight - FVSpeedSign * FVSpeed * T - Sqr(T) * FGravity / 2;
        FVSpeed := FVSpeed + FHSign * FGravity * T;
        Nrm := TXProject(GProject).GetTerrain.Sub_00811284(P[0], -P[2]);
        D1 := VectorDot3(FDirection, Nrm);
        D2 := VectorDot3(YVector, Nrm);
        D1 := Abs(D1);
        D2 := Abs(D2);
        if FHeight < H then
        begin
          FHeight := H;
          E := FGravity * FHeight;
          K := Bv + C - E;
          K := (1 - D2 * FEnergyLoss) * K;
          L := (1 - D1 * FEnergyLoss) * A;
          if L < 0 then
            L := 0;
          if K < 0 then
            K := 0;
          FVSpeed := Sqrt(2 * K);
          FSpeed := Sqrt(2 * L);
          FHSign := -FHSign;
          FVSpeedSign := -FVSpeedSign;
        end;
        if FVSpeed < 0 then
        begin
          FVSpeed := 0;
          E := Bv + C;
          FHeight := E / FGravity;
          FHSign := -FHSign;
          FVSpeedSign := -FVSpeedSign;
        end;
      end;
      P[1] := FHeight;
      Own.Position.Sub_00890D00(P);
      if FRotate and (FSpeed > 0) then
      begin
        B := False;
        Ax := Sub_004A2A60(FDirection, YVector);
        NormalizeVector3(Ax);
        Ang := FRotationSpeed * T;
        V2 := OwnerBaseSceneObject.Direction.Sub_00890D28;
        Sub_004A3A84(V2, Ax, Ang);
        OwnerBaseSceneObject.Direction.Sub_00890D00(V2);
        V2 := OwnerBaseSceneObject.Up.Sub_00890D28;
        Sub_004A3A84(V2, Ax, Ang);
        OwnerBaseSceneObject.Up.Sub_00890D00(V2);
      end;
      Fr := Sub_004A69FC(FDeltaTime);
      FDeltaTime := Fr;
      if B and FFreeWhenDone then
        Free;
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXTurnObjectBehaviour                                                                                            }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x62169C }
procedure TXTurnObjectBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FTurnAngle);
  Writer.WriteSingle(FCurrentAngle);
  Writer.WriteSingle(FTimeInterval);
  Writer.WriteBoolean(FEnabled);
end;

{ 0x6216E0 }
procedure TXTurnObjectBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FTurnAngle := Reader.ReadSingle;
  FCurrentAngle := Reader.ReadSingle;
  FTimeInterval := Reader.ReadSingle;
  FEnabled := Reader.ReadBoolean;
end;

{ 0x621724 }
constructor TXTurnObjectBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTurnAngle := 90;
  FCurrentAngle := 0;
  FTimeInterval := 1;
  FEnabled := True;
end;

{ 0x621770 }
destructor TXTurnObjectBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x621798 }
procedure TXTurnObjectBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXTurnObjectBehaviour then
  begin
    FTurnAngle := TXTurnObjectBehaviour(Source).FTurnAngle;
    FCurrentAngle := TXTurnObjectBehaviour(Source).FCurrentAngle;
    FTimeInterval := TXTurnObjectBehaviour(Source).FTimeInterval;
    SetEnabled(TXTurnObjectBehaviour(Source).FEnabled);
  end;
  inherited Assign(Source);
end;

{ 0x6217DC }
class function TXTurnObjectBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Turn object behaviour';
end;

{ 0x621810 }
class function TXTurnObjectBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Turn object';
end;

{ 0x621838 }
class function TXTurnObjectBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x62183C (written from the disassembly) }
procedure TXTurnObjectBehaviour.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
  FCurrentAngle := 0;
end;

{ 0x621848 }
procedure TXTurnObjectBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if not SameText(AName, 'Enabled') then Exit;
  SetEnabled(AValue);
end;

{ 0x621880 }
procedure TXTurnObjectBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'TurnAngle') then
    FTurnAngle := AValue
  else if SameText(AName, 'TimeInterval') then
    FTimeInterval := AValue
  else if SameText(AName, 'CurrentAngle') then
    FCurrentAngle := AValue;
end;

{ 0x62191C }
procedure TXTurnObjectBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x62198C }
function TXTurnObjectBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Enabled') then
    Result := FEnabled
  else
    Result := False;
end;

{ 0x6219C0 }
function TXTurnObjectBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'TurnAngle') then
    Result := FTurnAngle
  else if SameText(AName, 'TimeInterval') then
    Result := FTimeInterval
  else if SameText(AName, 'CurrentAngle') then
    Result := FCurrentAngle
  else
    Result := 0;
end;

{ 0x621A60 }
function TXTurnObjectBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x621AA0 }
function TXTurnObjectBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FTurnAngle := AStruct.Sub_00896B1C('TurnAngle', FTurnAngle);
    FCurrentAngle := AStruct.Sub_00896B1C('CurrentAngle', FCurrentAngle);
    FTimeInterval := AStruct.Sub_00896B1C('TimeInterval', FTimeInterval);
    FEnabled := AStruct.Sub_008967B4('Enabled', FEnabled);
    Result := True;
  end;
end;

{ 0x621BC0 }
function TXTurnObjectBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('TurnAngle', FTurnAngle);
    AStruct.Sub_0089713C('CurrentAngle', FCurrentAngle);
    AStruct.Sub_0089713C('TimeInterval', FTimeInterval);
    AStruct.Sub_00896E90('Enabled', FEnabled);
    Result := True;
  end;
end;

{ 0x621D00: turns the owner's up vector around its direction by TurnAngle degrees over TimeInterval seconds. }
procedure TXTurnObjectBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  D: Single;
  R: TAffineVector;
  O: TOSWBaseSceneObject;
begin
  if FEnabled then
  begin
    O := OwnerBaseSceneObject;
    R := O.Up.Sub_00890D28;
    D := FTurnAngle * progressTime.deltaTime / FTimeInterval;
    if Abs(FCurrentAngle + D) >= Abs(FTurnAngle) then
    begin
      D := FTurnAngle - FCurrentAngle;
      SetEnabled(False);
    end;
    FCurrentAngle := FCurrentAngle + D;
    Sub_004A3A84(R, O.Direction.Sub_00890D28, Pi * D / 180);
    O.Up.Sub_00890D00(R);
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXTLFAnimationBehaviour                                                                                          }
{ ---------------------------------------------------------------------------------------------------------------- }

{ PORT: the TLF object (SetTLFObject, GameObjectCreateTLFAnimationBehaviour 0x653548) and the added objects
  (AddObject) are game objects given by the scripts, read at every progress (0x6223E4 and 0x6250A4: the actor of the
  TLF object, the matrix of every object); the game does not forget them when they are destroyed (the scripts drop
  them only with RemoveObject/CleanObjects or GameObjectDestroyTLFAnimationBehaviour), so a destroyed one was read
  from freed memory (the original's heap kept the old contents). Every destroyed scene object is forgotten by every
  TLF animation behaviour (OSWScene.PortAddSceneObjectDestroyedHook): the TLF object becomes nil, an added object
  leaves the list with its matrix. }
var
  PortTLFBehaviours: TList = nil;

procedure PortTLFForgetIn(var ATLFObject: TXGameObject; AObjects: TPersistentObjectList; AMatrices: TMatrixList;
  Obj: TObject);
var
  I: Integer;
begin
  if Pointer(ATLFObject) = Pointer(Obj) then
    ATLFObject := nil;
  for I := AObjects.Count - 1 downto 0 do
    if Pointer(AObjects.List^[I]) = Pointer(Obj) then
    begin
      AObjects.Delete(I);
      AMatrices.Sub_004A96E8(I);
    end;
end;

procedure PortTLFForget(Obj: TObject);
var
  I: Integer;
  B: TObject;
begin
  if PortTLFBehaviours <> nil then
    for I := PortTLFBehaviours.Count - 1 downto 0 do
    begin
      B := TObject(PortTLFBehaviours[I]);
      if B is TXTLFAnimationBehaviour then
        with TXTLFAnimationBehaviour(B) do
          PortTLFForgetIn(FTLFObject, FObjects, FMatrices, Obj)
      else
        with TXTLFAnimationChildrenBehaviour(B) do
          PortTLFForgetIn(FTLFObject, FObjects, FMatrices, Obj);
    end;
end;

procedure PortTLFRegister(B: TObject);
begin
  if PortTLFBehaviours = nil then
  begin
    PortTLFBehaviours := TList.Create;
    PortAddSceneObjectDestroyedHook(PortTLFForget);
  end;
  PortTLFBehaviours.Add(B);
end;

procedure PortTLFUnregister(B: TObject);
begin
  if PortTLFBehaviours <> nil then
    PortTLFBehaviours.Remove(B);
end;

{ 0x621DC4 }
procedure TXTLFAnimationBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(Sub_00622824);
  for I := 0 to Sub_00622824 - 1 do
  begin
    Writer.WriteBoolean(not Sub_00622818(I).FActive);
    Writer.WriteInteger(Sub_00622818(I).FUniqueID);
    Writer.WriteString(Sub_00622818(I).Sub_007C7E58);
    Writer.WriteString(Sub_00622818(I).Sub_007C7D48);
  end;
  if FTLFObject <> nil then
  begin
    Writer.WriteBoolean(not FTLFObject.FActive);
    Writer.WriteInteger(FTLFObject.FUniqueID);
    Writer.WriteString(FTLFObject.Sub_007C7D48);
    Writer.WriteString(FTLFObject.Sub_007C7E58);
  end
  else
  begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
end;

{ 0x621F24 }
procedure TXTLFAnimationBehaviour.ReadFromFiler(Reader: TReader);
var
  B: Boolean;
  N, I: Integer;
  S1, S2: AnsiString;
  Obj: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Sub_00622230;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    Obj := nil;
    B := Reader.ReadBoolean;
    N := Reader.ReadInteger;
    S1 := Reader.ReadString;
    S2 := Reader.ReadString;
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      Obj := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
    if Obj <> nil then
      Sub_00622194(Obj);
  end;
  B := Reader.ReadBoolean;
  N := Reader.ReadInteger;
  S1 := Reader.ReadString;
  S2 := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    Obj := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
    if Obj <> nil then
      FTLFObject := Obj
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
  end
  else
    FTLFObject := TXGameObject(OwnerBaseSceneObject);
  FLastFrame := -1;
end;

{ 0x622194: adds an object with its current local matrix. }
procedure TXTLFAnimationBehaviour.Sub_00622194(AObject: TOSWBaseSceneObject);
var
  M: TMatrix;
begin
  FObjects.Add(AObject);
  M := AObject.Sub_004CC268;
  FMatrices.Sub_004AA38C(M);
  FLastFrame := -1;
end;

{ 0x6221C8 }
procedure TXTLFAnimationBehaviour.Sub_006221C8(AObject: TOSWBaseSceneObject);
var
  I: Integer;
begin
  I := FObjects.IndexOf(AObject);
  if I <> -1 then
  begin
    FObjects.Delete(I);
    FMatrices.Sub_004A96E8(I);
  end;
  FLastFrame := -1;
end;

{ 0x6221FC }
procedure TXTLFAnimationBehaviour.Sub_006221FC(AIndex: Integer);
begin
  if (AIndex > -1) and (AIndex < FObjects.Count) then
  begin
    FObjects.Delete(AIndex);
    FMatrices.Sub_004A96E8(AIndex);
  end;
  FLastFrame := -1;
end;

{ 0x622230 }
procedure TXTLFAnimationBehaviour.Sub_00622230;
begin
  FObjects.Clear;
  FMatrices.Sub_004A96C4;
  FLastFrame := -1;
end;

{ 0x62224C }
procedure TXTLFAnimationBehaviour.Sub_0062224C(AObject: TOSWBaseSceneObject);
var
  I: Integer;
begin
  I := FObjects.IndexOf(AObject);
  if I <> -1 then
  begin
    FObjects.Delete(I);
    FMatrices.Sub_004A96E8(I);
    AObject.Destroy;
  end;
  FLastFrame := -1;
end;

{ 0x62228C }
procedure TXTLFAnimationBehaviour.Sub_0062228C(AIndex: Integer);
var
  O: TObject;
begin
  if (AIndex > -1) and (AIndex < FObjects.Count) then
  begin
    O := FObjects.List^[AIndex];
    FObjects.Delete(AIndex);
    FMatrices.Sub_004A96E8(AIndex);
    O.Destroy;
  end;
  FLastFrame := -1;
end;

{ 0x6222D0 }
procedure TXTLFAnimationBehaviour.Sub_006222D0;
begin
  FObjects.Clean;
  FMatrices.Sub_004A96C4;
  FLastFrame := -1;
end;

{ 0x6222EC }
procedure TXTLFAnimationBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXTLFAnimationBehaviour then
  begin
    FObjects.Assign(TXTLFAnimationBehaviour(Source).FObjects);
    FMatrices.Assign(TXTLFAnimationBehaviour(Source).FMatrices);
    FTLFObject := TXTLFAnimationBehaviour(Source).FTLFObject;
    FLastFrame := -1;
  end;
  inherited Assign(Source);
end;

{ 0x622338 (written from the disassembly) }
constructor TXTLFAnimationBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTLFObject := nil;
  FObjects := TPersistentObjectList.Create;
  FObjects.OwnsItems := False;
  FMatrices := TMatrixList.Create;
  FMatrices.ClearReleasesMemory := False;
  FLastFrame := -1;
  PortTLFRegister(Self);
end;

{ 0x6223AC (written from the disassembly) }
destructor TXTLFAnimationBehaviour.Destroy;
begin
  PortTLFUnregister(Self);
  inherited Destroy;
  FObjects.Free;
  FMatrices.Free;
end;

{ 0x6223E4: when the TLF object's actor changed frame, moves the objects with the interpolated bone matrix of the
  current frame. }
procedure TXTLFAnimationBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
  A, B, C: TMatrix;
  D: TXLODProxyActor;
  I: Integer;
begin
  if (FTLFObject <> nil) and (FTLFObject.FActor.FCurrentFrame <> FLastFrame) then
  begin
    D := FTLFObject.FActor;
    FLastFrame := D.FCurrentFrame;
    if D.FField0959 > -1 then
    begin
      T := Sub_004A6E64((D.FEndFrame - (D.FField0959 + D.FFrameDelta)) / (D.FEndFrame - D.FStartFrame), 0, 1);
      A := TXBaseActor(D.FMasterObject).Sub_005530DC(FLastFrame);
      B := TXBaseActor(D.FMasterObject).Sub_005530DC(D.FField0959);
      C := Sub_004A2C34(A, B, T);
    end
    else
      C := TXBaseActor(D.FMasterObject).Sub_005530DC(FLastFrame);
    for I := FObjects.Count - 1 downto 0 do
      TOSWBaseSceneObject(FObjects.List^[I]).Sub_004CA110(Sub_004A405C(FMatrices.Sub_004AA3C8(I), C));
  end;
end;

{ 0x622534 }
class function TXTLFAnimationBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TLFAnimationBehaviour';
end;

{ 0x622568 }
class function TXTLFAnimationBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationBehaviour';
end;

{ 0x62259C }
class function TXTLFAnimationBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x6225A0: the value is an object (or an index); any other name clears the list, as in the game. }
procedure TXTLFAnimationBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'AddObject') then
    Sub_00622194(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'SetTLFObject') then
    FTLFObject := TXGameObject(AValue)
  else if SameText(AName, 'RemoveAndDestroyObject') then
    Sub_0062224C(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'DeleteAndDestroyObject') then
    Sub_0062228C(AValue)
  else if SameText(AName, 'CleanObjects') then
    Sub_006222D0
  else if SameText(AName, 'RemoveObject') then
    Sub_006221C8(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'DeleteObject') then
    Sub_006221FC(AValue)
  else
    Sub_00622230;
  FLastFrame := -1;
end;

{ 0x62272C }
procedure TXTLFAnimationBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x62279C }
function TXTLFAnimationBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'GetCount') then
  begin
    Result := Sub_00622824;
    Exit;
  end;
  Result := 0;
end;

{ 0x6227D8 }
function TXTLFAnimationBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x622818 }
function TXTLFAnimationBehaviour.Sub_00622818(AIndex: Integer): TXGameObject;
begin
  Result := TXGameObject(FObjects.List^[AIndex]);
end;

{ 0x622824 }
function TXTLFAnimationBehaviour.Sub_00622824: Integer;
begin
  Result := FObjects.Count;
end;

{ 0x62282C }
function TXTLFAnimationBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
  I, N: Integer;
  L, W: TOSWParserStruct;
  S1, S2: AnsiString;
  O: TXGameObject;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    Sub_00622230;
    L := AStruct.Sub_008959F8('Objects');
    if (L <> nil) and (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        W := L.Sub_00895D5C(I);
        B := W.Sub_008967B4('IsChild', False);
        N := W.Sub_00896A8C('UniqId', 0);
        S1 := W.Sub_00896BAC('CustomName', '');
        S2 := W.Sub_00896BAC('PlayerName', '');
        O := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
        if O <> nil then
          Sub_00622194(O);
      end;
    B := AStruct.Sub_008967B4('TLFObjectChild', False);
    N := AStruct.Sub_00896A8C('TLFObjectID', 0);
    S1 := AStruct.Sub_00896BAC('TLFObjectCustom', '');
    S2 := AStruct.Sub_00896BAC('TLFObjectPlayer', '');
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      O := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
      if O <> nil then
        FTLFObject := O
      else
        FTLFObject := TXGameObject(OwnerBaseSceneObject);
    end
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
    FLastFrame := -1;
    Result := True;
  end;
end;

{ 0x622C00 }
function TXTLFAnimationBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  E, N: TOSWParserStruct;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    if Sub_00622824 > 0 then
    begin
      N := AStruct.Sub_00895430('Objects');
      for I := 0 to Sub_00622824 - 1 do
      begin
        E := N.Sub_00895430('*');
        E.Sub_00896E90('IsChild', not Sub_00622818(I).FActive);
        E.Sub_008970B0('UniqId', Sub_00622818(I).FUniqueID);
        E.Sub_008971C4('PlayerName', Sub_00622818(I).Sub_007C7E58);
        E.Sub_008971C4('CustomName', Sub_00622818(I).Sub_007C7D48);
      end;
    end;
    if FTLFObject <> nil then
    begin
      AStruct.Sub_00896E90('TLFObjectChild', not FTLFObject.FActive);
      AStruct.Sub_008970B0('TLFObjectID', FTLFObject.FUniqueID);
      AStruct.Sub_008971C4('TLFObjectCustom', FTLFObject.Sub_007C7D48);
      AStruct.Sub_008971C4('TLFObjectPlayer', FTLFObject.Sub_007C7E58);
    end
    else
    begin
      AStruct.Sub_00896E90('TLFObjectChild', False);
      AStruct.Sub_008970B0('TLFObjectID', 0);
      AStruct.Sub_008971C4('TLFObjectCustom', '');
      AStruct.Sub_008971C4('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXTLFAnimationChildrenBehaviour                                                                                          }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x624C7C }
procedure TXTLFAnimationChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(Sub_006256EC);
  for I := 0 to Sub_006256EC - 1 do
  begin
    Writer.WriteBoolean(not Sub_006256E0(I).FActive);
    Writer.WriteInteger(Sub_006256E0(I).FUniqueID);
    Writer.WriteString(Sub_006256E0(I).Sub_007C7E58);
    Writer.WriteString(Sub_006256E0(I).Sub_007C7D48);
  end;
  if FTLFObject <> nil then
  begin
    Writer.WriteBoolean(not FTLFObject.FActive);
    Writer.WriteInteger(FTLFObject.FUniqueID);
    Writer.WriteString(FTLFObject.Sub_007C7D48);
    Writer.WriteString(FTLFObject.Sub_007C7E58);
  end
  else
  begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
end;

{ 0x624DDC }
procedure TXTLFAnimationChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  B: Boolean;
  N, I: Integer;
  S1, S2: AnsiString;
  Obj: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Sub_006250E8;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    Obj := nil;
    B := Reader.ReadBoolean;
    N := Reader.ReadInteger;
    S1 := Reader.ReadString;
    S2 := Reader.ReadString;
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      Obj := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
    if Obj <> nil then
      Sub_0062504C(Obj);
  end;
  B := Reader.ReadBoolean;
  N := Reader.ReadInteger;
  S1 := Reader.ReadString;
  S2 := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    Obj := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
    if Obj <> nil then
      FTLFObject := Obj
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
  end
  else
    FTLFObject := TXGameObject(OwnerBaseSceneObject);
  FLastFrame := -1;
end;

{ 0x62504C: adds an object with its current local matrix. }
procedure TXTLFAnimationChildrenBehaviour.Sub_0062504C(AObject: TOSWBaseSceneObject);
var
  M: TMatrix;
begin
  FObjects.Add(AObject);
  M := AObject.Sub_004CC268;
  FMatrices.Sub_004AA38C(M);
  FLastFrame := -1;
end;

{ 0x625080 }
procedure TXTLFAnimationChildrenBehaviour.Sub_00625080(AObject: TOSWBaseSceneObject);
var
  I: Integer;
begin
  I := FObjects.IndexOf(AObject);
  if I <> -1 then
  begin
    FObjects.Delete(I);
    FMatrices.Sub_004A96E8(I);
  end;
  FLastFrame := -1;
end;

{ 0x6250B4 }
procedure TXTLFAnimationChildrenBehaviour.Sub_006250B4(AIndex: Integer);
begin
  if (AIndex > -1) and (AIndex < FObjects.Count) then
  begin
    FObjects.Delete(AIndex);
    FMatrices.Sub_004A96E8(AIndex);
  end;
  FLastFrame := -1;
end;

{ 0x6250E8 }
procedure TXTLFAnimationChildrenBehaviour.Sub_006250E8;
begin
  FObjects.Clear;
  FMatrices.Sub_004A96C4;
  FLastFrame := -1;
end;

{ 0x625104 }
procedure TXTLFAnimationChildrenBehaviour.Sub_00625104(AObject: TOSWBaseSceneObject);
var
  I: Integer;
begin
  I := FObjects.IndexOf(AObject);
  if I <> -1 then
  begin
    FObjects.Delete(I);
    FMatrices.Sub_004A96E8(I);
    AObject.Destroy;
  end;
  FLastFrame := -1;
end;

{ 0x625144 }
procedure TXTLFAnimationChildrenBehaviour.Sub_00625144(AIndex: Integer);
var
  O: TObject;
begin
  if (AIndex > -1) and (AIndex < FObjects.Count) then
  begin
    O := FObjects.List^[AIndex];
    FObjects.Delete(AIndex);
    FMatrices.Sub_004A96E8(AIndex);
    O.Destroy;
  end;
  FLastFrame := -1;
end;

{ 0x625188 }
procedure TXTLFAnimationChildrenBehaviour.Sub_00625188;
begin
  FObjects.Clean;
  FMatrices.Sub_004A96C4;
  FLastFrame := -1;
end;

{ 0x6251A4 }
procedure TXTLFAnimationChildrenBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXTLFAnimationChildrenBehaviour then
  begin
    FObjects.Assign(TXTLFAnimationChildrenBehaviour(Source).FObjects);
    FMatrices.Assign(TXTLFAnimationChildrenBehaviour(Source).FMatrices);
    FTLFObject := TXTLFAnimationChildrenBehaviour(Source).FTLFObject;
    FLastFrame := -1;
  end;
  inherited Assign(Source);
end;

{ 0x6251F0 (written from the disassembly) }
constructor TXTLFAnimationChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTLFObject := nil;
  FObjects := TPersistentObjectList.Create;
  FObjects.OwnsItems := False;
  FMatrices := TMatrixList.Create;
  FMatrices.ClearReleasesMemory := False;
  FLastFrame := -1;
  PortTLFRegister(Self);
end;

{ 0x625264 (written from the disassembly) }
destructor TXTLFAnimationChildrenBehaviour.Destroy;
begin
  PortTLFUnregister(Self);
  inherited Destroy;
  FObjects.Free;
  FMatrices.Free;
end;

{ 0x62529C: when the TLF object's actor changed frame, moves the objects with the interpolated bone matrix of the
  current frame. }
procedure TXTLFAnimationChildrenBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  T: Single;
  A, B, C: TMatrix;
  D: TXLODProxyActor;
  I: Integer;
begin
  if (FTLFObject <> nil) and (FTLFObject.FActor.FCurrentFrame <> FLastFrame) then
  begin
    D := FTLFObject.FActor;
    FLastFrame := D.FCurrentFrame;
    if D.FField0959 > -1 then
    begin
      T := Sub_004A6E64((D.FEndFrame - (D.FField0959 + D.FFrameDelta)) / (D.FEndFrame - D.FStartFrame), 0, 1);
      A := TXBaseActor(D.FMasterObject).Sub_005530DC(FLastFrame);
      B := TXBaseActor(D.FMasterObject).Sub_005530DC(D.FField0959);
      C := Sub_004A2C34(A, B, T);
    end
    else
      C := TXBaseActor(D.FMasterObject).Sub_005530DC(FLastFrame);
    for I := FObjects.Count - 1 downto 0 do
      TOSWBaseSceneObject(FObjects.List^[I]).Sub_004CC298(Sub_004A405C(FMatrices.Sub_004AA3C8(I), C));
  end;
end;

{ 0x6253EC }
class function TXTLFAnimationChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TLFAnimationChildrenBehaviour';
end;

{ 0x625428 }
class function TXTLFAnimationChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationChildrenBehaviour';
end;

{ 0x625464 }
class function TXTLFAnimationChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;

{ 0x625468: the value is an object (or an index); any other name clears the list, as in the game. }
procedure TXTLFAnimationChildrenBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'AddObject') then
    Sub_0062504C(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'SetTLFObject') then
    FTLFObject := TXGameObject(AValue)
  else if SameText(AName, 'RemoveAndDestroyObject') then
    Sub_00625104(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'DeleteAndDestroyObject') then
    Sub_00625144(AValue)
  else if SameText(AName, 'CleanObjects') then
    Sub_00625188
  else if SameText(AName, 'RemoveObject') then
    Sub_00625080(TOSWBaseSceneObject(AValue))
  else if SameText(AName, 'DeleteObject') then
    Sub_006250B4(AValue)
  else
    Sub_006250E8;
  FLastFrame := -1;
end;

{ 0x6255F4 }
procedure TXTLFAnimationChildrenBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x625664 }
function TXTLFAnimationChildrenBehaviour.Sub_004CC738(const AName: string): PtrInt;
begin
  if SameText(AName, 'GetCount') then
  begin
    Result := Sub_006256EC;
    Exit;
  end;
  Result := 0;
end;

{ 0x6256A0 }
function TXTLFAnimationChildrenBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x6256E0 }
function TXTLFAnimationChildrenBehaviour.Sub_006256E0(AIndex: Integer): TXGameObject;
begin
  Result := TXGameObject(FObjects.List^[AIndex]);
end;

{ 0x6256EC }
function TXTLFAnimationChildrenBehaviour.Sub_006256EC: Integer;
begin
  Result := FObjects.Count;
end;

{ 0x6256F4 }
function TXTLFAnimationChildrenBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
  I, N: Integer;
  L, W: TOSWParserStruct;
  S1, S2: AnsiString;
  O: TXGameObject;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    Sub_006250E8;
    L := AStruct.Sub_008959F8('Objects');
    if (L <> nil) and (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      for I := 0 to L.Sub_008959B0 - 1 do
      begin
        W := L.Sub_00895D5C(I);
        B := W.Sub_008967B4('IsChild', False);
        N := W.Sub_00896A8C('UniqId', 0);
        S1 := W.Sub_00896BAC('CustomName', '');
        S2 := W.Sub_00896BAC('PlayerName', '');
        O := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
        if O <> nil then
          Sub_0062504C(O);
      end;
    B := AStruct.Sub_008967B4('TLFObjectChild', False);
    N := AStruct.Sub_00896A8C('TLFObjectID', 0);
    S1 := AStruct.Sub_00896BAC('TLFObjectCustom', '');
    S2 := AStruct.Sub_00896BAC('TLFObjectPlayer', '');
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      O := XBehavioursFindTLFObject(TXGameObject(OwnerBaseSceneObject), B, N, S1, S2);
      if O <> nil then
        FTLFObject := O
      else
        FTLFObject := TXGameObject(OwnerBaseSceneObject);
    end
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
    FLastFrame := -1;
    Result := True;
  end;
end;

{ 0x625AC8 }
function TXTLFAnimationChildrenBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  E, N: TOSWParserStruct;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    if Sub_006256EC > 0 then
    begin
      N := AStruct.Sub_00895430('Objects');
      for I := 0 to Sub_006256EC - 1 do
      begin
        E := N.Sub_00895430('*');
        E.Sub_00896E90('IsChild', not Sub_006256E0(I).FActive);
        E.Sub_008970B0('UniqId', Sub_006256E0(I).FUniqueID);
        E.Sub_008971C4('PlayerName', Sub_006256E0(I).Sub_007C7E58);
        E.Sub_008971C4('CustomName', Sub_006256E0(I).Sub_007C7D48);
      end;
    end;
    if FTLFObject <> nil then
    begin
      AStruct.Sub_00896E90('TLFObjectChild', not FTLFObject.FActive);
      AStruct.Sub_008970B0('TLFObjectID', FTLFObject.FUniqueID);
      AStruct.Sub_008971C4('TLFObjectCustom', FTLFObject.Sub_007C7D48);
      AStruct.Sub_008971C4('TLFObjectPlayer', FTLFObject.Sub_007C7E58);
    end
    else
    begin
      AStruct.Sub_00896E90('TLFObjectChild', False);
      AStruct.Sub_008970B0('TLFObjectID', 0);
      AStruct.Sub_008971C4('TLFObjectCustom', '');
      AStruct.Sub_008971C4('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXThrowBehaviour                                                                                                 }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x622F2C }
procedure TXThrowBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteSingle(FHSpeed);
  Writer.WriteSingle(FHDeceleration);
  Writer.WriteBoolean(FIsThrown);
  Writer.WriteBoolean(FFallen);
  Writer.WriteBoolean(FRotateToTangent);
  Writer.Write(FTargetPosition, 12);
  Writer.WriteString(FOnTerrainCollideEvent);
  Writer.WriteString(FOnStopEvent);
  Writer.WriteSingle(FOnceEnergyLoss);
  Writer.WriteSingle(FDecFactor);
  Writer.WriteBoolean(FRayCastWater);
end;

{ 0x622FC0 }
procedure TXThrowBehaviour.ReadFromFiler(Reader: TReader);
var
  V: Integer;
begin
  inherited ReadFromFiler(Reader);
  V := Reader.ReadInteger;
  FHSpeed := Reader.ReadSingle;
  FHDeceleration := Reader.ReadSingle;
  FIsThrown := Reader.ReadBoolean;
  FFallen := Reader.ReadBoolean;
  FRotateToTangent := Reader.ReadBoolean;
  Reader.Read(FTargetPosition, 12);
  FOnTerrainCollideEvent := Reader.ReadString;
  FOnStopEvent := Reader.ReadString;
  FOnceEnergyLoss := Reader.ReadSingle;
  FDecFactor := Reader.ReadSingle;
  if V <= 0 then Exit;
  FRayCastWater := Reader.ReadBoolean;
end;

{ 0x6230A8 (written from the disassembly) }
constructor TXThrowBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FHSpeed := 0;
  FHDeceleration := 0;
  FIsThrown := True;
  FFallen := False;
  FRotateToTangent := False;
  FTargetPosition := AffineVectorMake(0, 0, 0);
  FOnceEnergyLoss := -1;
  FDecFactor := 0;
  FRayCastWater := False;
end;

{ 0x62312C }
destructor TXThrowBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x623154 }
procedure TXThrowBehaviour.Assign(Source: TPersistent);
var
  S: TXThrowBehaviour;
begin
  if Source is TXThrowBehaviour then
  begin
    S := TXThrowBehaviour(Source);
    FHSpeed := S.FHSpeed;
    FHDeceleration := S.FHDeceleration;
    FIsThrown := S.FIsThrown;
    FFallen := S.FFallen;
    FRotateToTangent := S.FRotateToTangent;
    FTargetPosition := S.FTargetPosition;
    FOnTerrainCollideEvent := S.FOnTerrainCollideEvent;
    FOnStopEvent := S.FOnStopEvent;
    FOnceEnergyLoss := S.FOnceEnergyLoss;
    FDecFactor := S.FDecFactor;
    FRayCastWater := S.FRayCastWater;
  end;
  inherited Assign(Source);
end;

{ 0x6231D4 }
procedure TXThrowBehaviour.Sub_004CC720;
begin
  inherited Sub_004CC720;
  FHSpeed := 0;
  FHDeceleration := 0;
  FIsThrown := True;
  FFallen := False;
  FRotateToTangent := False;
  FTargetPosition := AffineVectorMake(0, 0, 0);
end;

{ 0x623220 }
procedure TXThrowBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'HSpeed') then FHSpeed := AValue
  else if SameText(AName, 'VSpeed') then FVSpeed := AValue
  else if SameText(AName, 'HDeceleration') then FHDeceleration := AValue
  else if SameText(AName, 'VDeceleration') then FVDeceleration := AValue
  else if SameText(AName, 'OnceEnergyLoss') then FOnceEnergyLoss := AValue
  else if SameText(AName, 'DecFactor') then FDecFactor := AValue
  else inherited Sub_004CC788(AName, AValue);
end;

{ 0x62334C }
procedure TXThrowBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Fallen') then FFallen := AValue
  else if SameText(AName, 'IsThrown') then FIsThrown := AValue
  else if SameText(AName, 'RotateToTangent') then FRotateToTangent := AValue
  else if SameText(AName, 'RayCastWater') then FRayCastWater := AValue
  else inherited Sub_004CC784(AName, AValue);
end;

{ 0x62340C }
procedure TXThrowBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'TargetPosition') then
  begin
    FTargetPosition[0] := X;
    FTargetPosition[1] := Y;
    FTargetPosition[2] := Z;
  end
  else if SameText(AName, 'Direction') then
  begin
    FDirection[0] := X;
    FDirection[1] := Y;
    FDirection[2] := Z;
  end
  else
    inherited Sub_004CC7C4(AName, X, Y, Z);
end;

{ 0x6234A4 }
procedure TXThrowBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if SameText(AName, 'OnTerrainCollideEvent') then FOnTerrainCollideEvent := AValue
  else if SameText(AName, 'OnStopEvent') then FOnStopEvent := AValue
  else if SameText(AName, 'GetDirectionBySpeedAndTrgPos') then Sub_0062404C
  else if SameText(AName, 'SetupSpeedByDirection') then Sub_0062415C
  else inherited Sub_004CC794(AName, AValue);
end;

{ 0x6235E0 }
function TXThrowBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Fallen') then Result := FFallen
  else if SameText(AName, 'IsThrown') then Result := FIsThrown
  else if SameText(AName, 'RotateToTangent') then Result := FRotateToTangent
  else if SameText(AName, 'CalcSpeedByDirAndTrgPos') then Result := Sub_006241E8
  else if SameText(AName, 'CalcDirByHSpeedAndTrgPos') then Result := Sub_00624398
  else if SameText(AName, 'RayCastWater') then Result := FRayCastWater
  else Result := inherited Sub_004CC728(AName);
end;

{ 0x623714 }
function TXThrowBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'HEnergy') then Result := Sqr(FHSpeed) / 2
  else if SameText(AName, 'VEnergy') then Result := Sqr(FVSpeed) / 2
  else if SameText(AName, 'Speed') then Result := FSpeed
  else if SameText(AName, 'HSpeed') then Result := FHSpeed
  else if SameText(AName, 'VSpeed') then Result := FVSpeed
  else if SameText(AName, 'HDeceleration') then Result := FHDeceleration
  else if SameText(AName, 'VDeceleration') then Result := FVDeceleration
  else if SameText(AName, 'OnceEnergyLoss') then Result := FOnceEnergyLoss
  else if SameText(AName, 'DecFactor') then Result := FDecFactor
  else Result := inherited Sub_004CC72C(AName);
end;

{ 0x6238D8: W is left untouched for the own names; the base slot (0x4CC748) of the behaviour otherwise. }
procedure TXThrowBehaviour.Sub_004CC748(const AName: string; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'Direction') then
  begin
    X := FDirection[0]; Y := FDirection[1]; Z := FDirection[2];
  end
  else if SameText(AName, 'TargetPosition') then
  begin
    X := FTargetPosition[0]; Y := FTargetPosition[1]; Z := FTargetPosition[2];
  end
  else
    inherited Sub_004CC748(AName, X, Y, Z, W);
end;

{ 0x62397C }
procedure TXThrowBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'Direction') then
  begin
    X := FDirection[0]; Y := FDirection[1]; Z := FDirection[2];
  end
  else if SameText(AName, 'TargetPosition') then
  begin
    X := FTargetPosition[0]; Y := FTargetPosition[1]; Z := FTargetPosition[2];
  end
  else
    inherited Sub_004CC768(AName, X, Y, Z);
end;

{ 0x623A1C }
function TXThrowBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'OnTerrainCollideEvent') then Result := FOnTerrainCollideEvent
  else if SameText(AName, 'OnStopEvent') then Result := FOnStopEvent
  else Result := inherited Sub_004CC73C(AName);
end;

{ 0x623AA0 (the key 'HDeceleration ' with the trailing blank is the game's) }
function TXThrowBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    inherited Sub_004CC5FC(AStruct);
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FHSpeed := AStruct.Sub_00896B1C('HSpeed', FHSpeed);
    FHDeceleration := AStruct.Sub_00896B1C('HDeceleration ', FHDeceleration);
    FIsThrown := AStruct.Sub_008967B4('IsThrown', FIsThrown);
    FFallen := AStruct.Sub_008967B4('Fallen', FFallen);
    FRotateToTangent := AStruct.Sub_008967B4('RotateToTangent', FRotateToTangent);
    FTargetPosition := AStruct.Sub_008974F4('TargetPosition', FTargetPosition, 3);
    FOnTerrainCollideEvent := AStruct.Sub_00896BAC('OnTerrainCollideEvent', FOnTerrainCollideEvent);
    FOnStopEvent := AStruct.Sub_00896BAC('OnStopEvent', FOnStopEvent);
    FOnceEnergyLoss := AStruct.Sub_00896B1C('OnceEnergyLoss', FOnceEnergyLoss);
    FDecFactor := AStruct.Sub_00896B1C('DecFactor', FDecFactor);
    FRayCastWater := AStruct.Sub_008967B4('RayCastWater', FRayCastWater);
    Result := True;
  end;
end;

{ 0x623D2C }
function TXThrowBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    inherited Sub_004CC670(AStruct);
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('HSpeed', FHSpeed);
    AStruct.Sub_0089713C('HDeceleration ', FHDeceleration);
    AStruct.Sub_00896E90('IsThrown', FIsThrown);
    AStruct.Sub_00896E90('Fallen', FFallen);
    AStruct.Sub_00896E90('RotateToTangent', FRotateToTangent);
    AStruct.Sub_00897600('TargetPosition', FTargetPosition, 3);
    AStruct.Sub_008971C4('OnTerrainCollideEvent', FOnTerrainCollideEvent);
    AStruct.Sub_008971C4('OnStopEvent', FOnStopEvent);
    AStruct.Sub_0089713C('OnceEnergyLoss', FOnceEnergyLoss);
    AStruct.Sub_0089713C('DecFactor', FDecFactor);
    AStruct.Sub_00896E90('RayCastWater', FRayCastWater);
    Result := True;
  end;
end;

{ 0x62404C: the lowest elevation angle (-90..90 degrees) that clears the target height; 0x623F84 (nested, written from
  the disassembly) sets the throw up for the angle. }
procedure TXThrowBehaviour.Sub_0062404C;

  procedure Sub_00623F84(Angle: Single);
  var
    P, D, Axis: TAffineVector;
  begin
    P := OwnerBaseSceneObject.Position.Sub_00890D28;
    D := VectorSubtract3(FTargetPosition, P);
    D[1] := 0;
    NormalizeVector3(D);
    Axis := Sub_004A2A60(D, YVector);
    Sub_004A3A84(D, Axis, -Angle);
    FDirection := D;
    FHSpeed := Cos(Angle) * FSpeed;
    FVSpeed := Sin(Angle) * FSpeed;
    FHDeceleration := 0;
    FVDeceleration := Abs(Sin(Angle) * FDeceleration);
    FIsThrown := True;
  end;

var
  A, Ang, V, D, H, Z: Single;
  I: Integer;
begin
  D := Sub_005103E0(OwnerBaseSceneObject.Position.Sub_00890D28, FTargetPosition);
  H := FTargetPosition[1] - OwnerBaseSceneObject.Position.Y;
  Z := 0;
  for I := -90 to 90 do
  begin
    Ang := Sub_004A64E4(I);
    if Sqr(Cos(Ang) * FSpeed) - 2 * Z * D >= 0 then
    begin
      V := D / (Cos(Ang) * FSpeed);
      A := Sin(Ang) * (V * FSpeed) - Sqr(V) * FGravity / 2;
      if A > H then
      begin
        Sub_00623F84(Ang);
        Exit;
      end;
    end;
  end;
  Sub_00623F84(Pi / 4);
end;

{ 0x62415C: splits Speed/Deceleration into the horizontal and vertical parts after the direction's elevation. }
procedure TXThrowBehaviour.Sub_0062415C;
var
  A: Single;
  V: TAffineVector;
begin
  V := Sub_004A3308(FDirection);
  A := Sub_004A67B8(VectorDot3(YVector, V));
  A := Pi / 2 - A;
  FHSpeed := Cos(A) * FSpeed;
  FVSpeed := Sin(A) * FSpeed;
  FHDeceleration := Cos(A) * FDeceleration;
  FVDeceleration := Abs(Sin(A) * FDeceleration);
end;

{ 0x6241E8: the speed that reaches the target position along the current direction. }
function TXThrowBehaviour.Sub_006241E8: Boolean;
var
  S, A, Dist, H1, H2: Single;
  P, Q, D: TAffineVector;
begin
  Result := False;
  P := OwnerBaseSceneObject.Position.Sub_00890D28;
  D := VectorSubtract3(FTargetPosition, P);
  D[1] := 0;
  if Sub_004A31FC(D) > 0 then
    if Sub_004A3214(FDirection) > 0 then
    begin
      Q := FDirection;
      Q[1] := 0;
      if Abs(Sub_004A3528(D, Q) - 1) < 1E-6 then
      begin
        A := Sub_00510BBC(YVector, FDirection);
        A := Sub_004A64B8(90 - A);
        Dist := Sub_005103E0(P, FTargetPosition);
        H1 := P[1];
        H2 := FTargetPosition[1];
        if FGravity > 0 then
          if (H2 - H1) / Dist < Sub_004A6924(A) then
          begin
            S := Sqrt((Sub_004A6924(A) * Dist + (H1 - H2)) * (2 / FGravity));
            FSpeed := Dist / (Cos(A) * S);
            FHSpeed := Cos(A) * FSpeed;
            FVSpeed := Sin(A) * FSpeed;
            FDeceleration := 0;
            FHDeceleration := 0;
            FVDeceleration := 0;
            Result := True;
          end;
      end;
    end;
end;

{ 0x624398: the direction and vertical speed that reach the target position with the current horizontal speed. }
function TXThrowBehaviour.Sub_00624398: Boolean;
var
  T, D, A, B: Single;
  V: TAffineVector;
begin
  Result := False;
  V := OwnerBaseSceneObject.Position.Sub_00890D28;
  D := Sub_005103E0(V, FTargetPosition);
  if (D > 0) and (FHSpeed > 0) then
  begin
    T := D / FHSpeed;
    A := V[1];
    B := FTargetPosition[1];
    FVSpeed := (Sqr(T) * FGravity / 2 + (B - A)) / T;
    FDeceleration := 0;
    FHDeceleration := 0;
    FVDeceleration := 0;
    FDirection := VectorSubtract3(FTargetPosition, V);
    FDirection[1] := D * FVSpeed / FHSpeed;
    NormalizeVector3(FDirection);
    Result := True;
  end;
end;

{ 0x624480: the throw in fixed ProgressDeltaTime steps: ballistic flight, terrain (and with RayCastWater the water)
  collision with energy loss, the collide/stop events, rolling or tangent orientation. }
procedure TXThrowBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  L00, L04, L08, L0C, L10, L14, L18, L1C, L20, L24, L28, L2C, L30, L34, L38: Single;
  B3C: Boolean;
  L40, L44, L48, L4C, L50: Single;
  V54, V60, V6C, V78, V84, V90: TAffineVector;
  Flag: Boolean;
  O: TOSWBaseSceneObject;
begin
  if not FEnabled then Exit;
  B3C := True;
  FDeltaTime := FDeltaTime + TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * progressTime.deltaTime /
    FProgressDeltaTime;
  if FDeltaTime <= 1 then Exit;
  O := OwnerBaseSceneObject;
  if not FIsThrown then Exit;
  L20 := Sub_004A698C(FDeltaTime) * FProgressDeltaTime;
  V84 := FDirection;
  V84[1] := 0;
  NormalizeVector3(V84);
  L34 := FHSpeed - FHDeceleration * L20 / 2;
  if L34 < 0 then L34 := 0;
  V90 := O.Position.Sub_00890D28;
  L40 := FHSpeed;
  V6C := O.Position.Sub_00890D28;
  V6C := VectorAdd3(V6C, VectorScale3(V84, L34 * L20));
  L14 := TXProject(GProject).GetTerrain.Sub_0080FFE0(V6C[0], -V6C[2]) + FRadius;
  if FRayCastWater then
  begin
    L50 := TXProject(GProject).GetTerrain.Sub_00811F68(V6C[0], L14, V6C[2], FRadius);
    if L50 > L14 then L14 := L50;
  end;
  if FFallen and (FHSpeed > 0) then FHSpeed := FHSpeed - FHDeceleration * L20;
  if FHSpeed < 0.01 then FHSpeed := 0;
  L08 := Sqr(FHSpeed) / 2;
  L18 := Sqr(FVSpeed) / 2;
  if FOnceEnergyLoss > 0 then
  begin
    if FHSpeed > 0 then
    begin
      L10 := ArcTan(Abs(FVSpeed / FHSpeed));
      L2C := Cos(L10);
      L30 := Sin(L10);
      L30 := 1;
    end
    else
    begin
      L2C := 0;
      L30 := 1;
    end;
    L00 := (1 - L30 * FOnceEnergyLoss) * L18;
    L0C := (1 - L2C * FOnceEnergyLoss) * L08;
    if L0C < 0.01 then L0C := 0;
    if L00 < 0.01 then L00 := 0;
    FVSpeed := Sqrt(2 * L00);
    FHSpeed := Sqrt(2 * L0C);
    FOnceEnergyLoss := -1;
  end;
  L28 := 0;
  if (L08 > 1E-6) or (L18 > 1E-6) then
  begin
    B3C := False;
    L1C := FGravity * FHeight;
    L38 := FVSpeed - FGravity * L20;
    L34 := (L38 - FVSpeed) / 2 + FVSpeed;
    if FFallen then
    begin
      L38 := L38 - FVDeceleration * L20;
      L34 := (L38 - FVSpeed) / 2 + FVSpeed;
    end;
    L28 := L20;
    if L34 * L20 + FHeight >= L14 then
    begin
      FHeight := L34 * L20 + FHeight;
      FVSpeed := FVSpeed - FGravity * L20;
      if FFallen then FVSpeed := FVSpeed - FVDeceleration * L20;
    end
    else
    begin
      L44 := FGravity / 2;
      L48 := -FVSpeed;
      L4C := -(FHeight - L14);
      L50 := Sqr(L48) - 4 * L44 * L4C;
      if L50 >= 0 then
        L28 := (Sqrt(L50) + -L48) / (2 * L44)
      else
        L28 := 0;
      L34 := L40 - FHDeceleration * L28 / 2;
      if L34 < 0 then L34 := 0;
      V6C := VectorAdd3(V90, VectorScale3(V84, L34 * L28));
      FVSpeed := FVSpeed - FGravity * L28;
      if FFallen then FVSpeed := FVSpeed - FVDeceleration * L28;
      if FOnTerrainCollideEvent <> '' then
      begin
        G00904464 := Self;
        G00904484 := FFallen;
        TXGameObject(O).Sub_007CA310(FOnTerrainCollideEvent);
      end;
      V78 := TXProject(GProject).GetTerrain.Sub_00811284(V6C[0], -V6C[2]);
      if FHSpeed > 0 then
      begin
        L10 := ArcTan(Abs(FVSpeed / FHSpeed));
        L2C := Cos(L10);
        L30 := Sin(L10);
        L30 := 1;
      end
      else
      begin
        L2C := 0;
        L30 := 1;
      end;
      FHeight := L14;
      L04 := FGravity * FHeight;
      L00 := L18 + L1C - L04;
      L00 := (1 - L30 * FEnergyLoss) * L00;
      L0C := (1 - L2C * FEnergyLoss) * L08;
      if L0C < 0.01 then L0C := 0;
      if L00 < 0.01 then L00 := 0;
      FVSpeed := Sqrt(2 * L00);
      FHSpeed := Sqrt(2 * L0C);
      if L00 > 0.001 then
        FHDeceleration := FHSpeed / FVSpeed * FDecFactor * ((FGravity + FVDeceleration) / 2)
      else
        FHSpeed := 0;
      FFallen := True;
    end;
  end;
  V6C[1] := FHeight;
  O.Position.Sub_00890C7C(V6C);
  Flag := True;
  if FRotate and (FHSpeed > 0) then
  begin
    if not FRotateToTangent then
    begin
      B3C := False;
      V60 := Sub_004A2A60(FDirection, YVector);
      NormalizeVector3(V60);
      L10 := FRotationSpeed * L20;
      V54 := O.Direction.Sub_00890D28;
      Sub_004A3A84(V54, V60, L10);
      O.Direction.Sub_00890D00(V54);
      V54 := O.Up.Sub_00890D28;
      Sub_004A3A84(V54, V60, L10);
      O.Up.Sub_00890D00(V54);
      Flag := False;
    end
    else
    begin
      V54 := VectorSubtract3(V90, V6C);
      if Sub_004A31FC(V54) > 1E-6 then
      begin
        NormalizeVector3(V54);
        O.Up.Sub_00890D00(V54);
        V60 := Sub_004A2A60(FDirection, YVector);
        NormalizeVector3(V60);
        O.Direction.Sub_00890D00(Sub_004A2A60(V54, V60));
        Flag := False;
      end;
    end;
  end;
  if Flag then
    O.Sub_004CB948(O.Position);
  L24 := Sub_004A69FC(FDeltaTime);
  FDeltaTime := L24;
  FDeltaTime := (L20 - L28) / FProgressDeltaTime + FDeltaTime;
  if B3C then
  begin
    inherited SetEnabled(False);
    if FOnStopEvent <> '' then
      TXGameObject(O).Sub_007CA310(FOnStopEvent);
    if FFreeWhenDone then
      Free;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXRollBehaviour                                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x625DF4 }
procedure TXRollBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FRadius);
  Writer.Write(FMoveDir, 12);
  Writer.Write(FRollDir, 12);
  Writer.WriteBoolean(FOverrideTLFAnimation);
  Writer.WriteSingle(FAngle);
end;

{ 0x625E4C }
procedure TXRollBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FRadius := Reader.ReadSingle;
  Reader.Read(FMoveDir, 12);
  Reader.Read(FRollDir, 12);
  FOverrideTLFAnimation := Reader.ReadBoolean;
  FAngle := Reader.ReadSingle;
end;

{ 0x625EA4 }
constructor TXRollBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FRadius := 1;
  FMoveDir := AffineVectorMake(1, 0, 0);
  FRollDir := AffineVectorMake(0, 1, 0);
  FLastPosition := AffineVectorFromVector(OwnerBaseSceneObject.Sub_004CA428);
  OwnerBaseSceneObject.Parent.Sub_004C9E38(False);
  OwnerBaseSceneObject.Sub_004C9DF0(False);
  FOverrideTLFAnimation := True;
end;

{ 0x625F80 }
destructor TXRollBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x625FA8 }
procedure TXRollBehaviour.Assign(Source: TPersistent);
var
  S: TXRollBehaviour;
begin
  if Source is TXRollBehaviour then
  begin
    S := TXRollBehaviour(Source);
    FRadius := S.FRadius;
    FMoveDir := S.FMoveDir;
    FRollDir := S.FRollDir;
    FLastPosition := S.FLastPosition;
    FOverrideTLFAnimation := S.FOverrideTLFAnimation;
    FAngle := S.FAngle;
  end;
  inherited Assign(Source);
end;

{ 0x626018 (checked against the disassembly): rolls the owner by the distance moved along the move direction. }
procedure TXRollBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  Old, D, V: TAffineVector;
  Q: TVector;
  M: TMatrix;
  O: TOSWBaseSceneObject;
  Master: TXBaseActor;
begin
  Old := FLastPosition;
  FLastPosition := AffineVectorFromVector(OwnerBaseSceneObject.Sub_004CA428);
  D := VectorSubtract3(FLastPosition, Old);
  if FOverrideTLFAnimation and (OwnerBaseSceneObject <> nil) and
    (TXBaseActor(TXGameObject(OwnerBaseSceneObject).FActor.FMasterObject).FTransformationFrameList.Sub_004F8010 > 0) then
  begin
    O := OwnerBaseSceneObject;
    Master := TXBaseActor(TXGameObject(O).FActor.FMasterObject);
    Q := Master.Sub_00553104(TXGameObject(O.Owner).Sub_007C772C);
    M := Master.Sub_00553138(TXGameObject(O.Owner).Sub_007C772C);
    V := AffineVectorFromVector(O.Parent.Sub_004CA3B8);
    FAngle := Sub_004A6530(VectorDot3(D, V) / FRadius + FAngle);
    M := Sub_004A405C(Sub_004A3F34(FRollDir, FAngle), M);
    TranslateMatrix(M, PAffineVector(@Q)^);
    OwnerBaseSceneObject.Sub_004CC298(M);
  end
  else
  begin
    V := Sub_00510528(AffineVectorFromVector(OwnerBaseSceneObject.Sub_004CA428),
      OwnerBaseSceneObject.Parent.Sub_004CA538(FMoveDir));
    FAngle := VectorDot3(D, V) / FRadius;
    OwnerBaseSceneObject.Sub_004CC298(Sub_004A405C(Sub_004A3F34(FRollDir, FAngle),
      OwnerBaseSceneObject.Sub_004CC268));
  end;
end;

{ 0x626284 (the spelling is the game's) }
class function TXRollBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Rool Behaviour';
end;

{ 0x6262B0 }
class function TXRollBehaviour.FriendlyName: AnsiString;
begin
  Result := 'RollBehaviour';
end;

{ 0x6262DC }
class function TXRollBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6262E0 }
procedure TXRollBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if not SameText('OverrideTLFAnimation', AName) then Exit;
  FOverrideTLFAnimation := AValue;
end;

{ 0x626320 }
procedure TXRollBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText('MoveDir', AName) then
    FMoveDir := Sub_004A3308(AffineVectorMake(X, Y, Z))
  else if SameText('RollDir', AName) then
    FRollDir := Sub_004A3308(AffineVectorMake(X, Y, Z));
end;

{ 0x6263D4 }
procedure TXRollBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText('Radius', AName) then
    FRadius := AValue
  else if SameText('angle', AName) then
    FAngle := AValue;
end;

{ 0x626434 }
procedure TXRollBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x6264A4 }
function TXRollBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText('OverrideTLFAnimation', AName) then
  begin
    Result := FOverrideTLFAnimation;
    Exit;
  end;
  Result := False;
end;

{ 0x6264E8 }
function TXRollBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText('Radius', AName) then Result := FRadius
  else if SameText('angle', AName) then Result := FAngle
  else Result := 0;
end;

{ 0x62654C }
procedure TXRollBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText('MoveDir', AName) then
  begin
    X := FMoveDir[0]; Y := FMoveDir[1]; Z := FMoveDir[2];
  end
  else if SameText('RollDir', AName) then
  begin
    X := FRollDir[0]; Y := FRollDir[1]; Z := FRollDir[2];
  end
  else
  begin
    X := 0; Y := 0; Z := 0;
  end;
end;

{ 0x6265E0 }
function TXRollBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x626620 }
function TXRollBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FRadius := AStruct.Sub_00896B1C('Radius', FRadius);
    FMoveDir := AStruct.Sub_008974F4('MoveDir', FMoveDir, 3);
    FRollDir := AStruct.Sub_008974F4('RollDir', FRollDir, 3);
    FOverrideTLFAnimation := AStruct.Sub_008967B4('OverrideTLFAnimation', FOverrideTLFAnimation);
    FAngle := AStruct.Sub_00896B1C('angle', FAngle);
    Result := True;
  end;
end;

{ 0x626788 }
function TXRollBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if AStruct <> nil then
  begin
    S := ClassName;
    AStruct.Sub_008971C4('ClassName', S);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('Radius', FRadius);
    AStruct.Sub_00897600('MoveDir', FMoveDir, 3);
    AStruct.Sub_00897600('RollDir', FRollDir, 3);
    AStruct.Sub_00896E90('OverrideTLFAnimation', FOverrideTLFAnimation);
    AStruct.Sub_0089713C('angle', FAngle);
    Result := True;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXThrowUpBehaviour                                                                                               }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x6268EC }
procedure TXThrowUpBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.Write(FVelocity, 12);
  Writer.Write(FGravity, 12);
  Writer.WriteSingle(FTime);
  Writer.WriteSingle(FSpeedFactor);
end;

{ 0x62693C }
procedure TXThrowUpBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Reader.Read(FVelocity, 12);
  Reader.Read(FGravity, 12);
  FTime := Reader.ReadSingle;
  FSpeedFactor := Reader.ReadSingle;
end;

{ 0x62698C (written from the disassembly) }
constructor TXThrowUpBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FVelocity := AffineVectorFromVector(NullHmgPoint);
  FGravity := AffineVectorMake(0, -1, 0);
  FTime := 0;
  FSpeedFactor := 10;
end;

{ 0x626A10 }
destructor TXThrowUpBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x626A38 }
procedure TXThrowUpBehaviour.Assign(Source: TPersistent);
var
  S: TXThrowUpBehaviour;
begin
  if Source is TXThrowUpBehaviour then
  begin
    S := TXThrowUpBehaviour(Source);
    FVelocity := S.FVelocity;
    FGravity := S.FGravity;
    FTime := S.FTime;
    FSpeedFactor := S.FSpeedFactor;
  end;
  inherited Assign(Source);
end;

{ 0x626A90: flies the owner with Velocity under Gravity until it reaches the terrain, then frees itself. }
procedure TXThrowUpBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  H, N: Single;
  V: TAffineVector;
begin
  FTime := FTime + TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * progressTime.deltaTime * FSpeedFactor;
  if FTime > 1 then
  begin
    N := Sub_004A698C(FTime) / FSpeedFactor;
    FTime := Sub_004A69FC(FTime);
    V := OwnerBaseSceneObject.Position.Sub_00890D28;
    V := VectorAdd3(V, VectorScale3(FVelocity, N));
    FVelocity := Sub_004A27A4(FVelocity, FGravity, N);
    H := TXProject(GProject).GetTerrain.Sub_0080FFE0(V[0], -V[2]);
    if NotTrue(V[1] >= H) then  { 626B89 }
    begin
      V[1] := H;
      OwnerBaseSceneObject.Position.Sub_00890D00(V);
      Free;
    end
    else
    begin
      OwnerBaseSceneObject.Position.Sub_00890C7C(V);
      TXGameObject(OwnerBaseSceneObject).Sub_007CBA68(True);
    end;
  end;
end;

{ 0x626BDC }
class function TXThrowUpBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXThrowUpBehaviour';
end;

{ 0x626C0C }
class function TXThrowUpBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXThrowUpBehaviour';
end;

{ 0x626C3C }
procedure TXThrowUpBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'Velocity') then
    FVelocity := AffineVectorMake(X, Y, Z)
  else if SameText(AName, 'Gravity') then
    FGravity := AffineVectorMake(X, Y, Z);
end;

{ 0x626CDC }
procedure TXThrowUpBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'SpeedFactor') then
    FSpeedFactor := AValue
  else if SameText(AName, 'Time') then
    FTime := AValue;
end;

{ 0x626D40 }
procedure TXThrowUpBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x626DB0 }
function TXThrowUpBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'SpeedFactor') then
    Result := FSpeedFactor
  else if SameText(AName, 'Time') then
    Result := FTime
  else
    Result := 0;
end;

{ 0x626E18 }
procedure TXThrowUpBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'Velocity') then
  begin
    X := FVelocity[0]; Y := FVelocity[1]; Z := FVelocity[2];
  end
  else if SameText(AName, 'Gravity') then
  begin
    X := FGravity[0]; Y := FGravity[1]; Z := FGravity[2];
  end
  else
  begin
    X := 0; Y := 0; Z := 0;
  end;
end;

{ 0x626EB0 }
function TXThrowUpBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x626EF0 }
function TXThrowUpBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FVelocity := AStruct.Sub_008974F4('Velocity', FVelocity, 3);
    FGravity := AStruct.Sub_008974F4('Gravity', FGravity, 3);
    FTime := AStruct.Sub_00896B1C('Time', FTime);
    FSpeedFactor := AStruct.Sub_00896B1C('SpeedFactor', FSpeedFactor);
    Result := True;
  end;
end;

{ 0x627030 }
function TXThrowUpBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_00897600('Velocity', FVelocity, 3);
    AStruct.Sub_00897600('Gravity', FGravity, 3);
    AStruct.Sub_0089713C('Time', FTime);
    AStruct.Sub_0089713C('SpeedFactor', FSpeedFactor);
    Result := True;
  end;
end;

{ 0x627168 }
class function TXThrowUpBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXDecalTransformBehaviour                                                                                        }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x62716C }
procedure TXDecalTransformBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FStartTime);
  Writer.Write(FStartScale, 12);
  Writer.WriteSingle(FStartWidth);
  Writer.WriteSingle(FStartHeight);
  Writer.WriteSingle(FStartTexRoll);
  Writer.WriteSingle(FLifeTime);
  Writer.Write(FLifeScale, 12);
  Writer.WriteSingle(FLifeWidth);
  Writer.WriteSingle(FLifeHeight);
  Writer.WriteSingle(FLifeTexRoll);
  Writer.WriteSingle(FEndTime);
  Writer.Write(FEndScale, 12);
  Writer.WriteSingle(FEndWidth);
  Writer.WriteSingle(FEndHeight);
  Writer.WriteSingle(FEndTexRoll);
  Writer.WriteSingle(FTimeBegin);
  Writer.WriteSingle(FTimeCurr);
  Writer.WriteBoolean(FLoop);
  Writer.WriteBoolean(FDestroyOnEnd);
end;

{ 0x627254 }
procedure TXDecalTransformBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStartTime := Reader.ReadSingle;
  Reader.Read(FStartScale, 12);
  FStartWidth := Reader.ReadSingle;
  FStartHeight := Reader.ReadSingle;
  FStartTexRoll := Reader.ReadSingle;
  FLifeTime := Reader.ReadSingle;
  Reader.Read(FLifeScale, 12);
  FLifeWidth := Reader.ReadSingle;
  FLifeHeight := Reader.ReadSingle;
  FLifeTexRoll := Reader.ReadSingle;
  FEndTime := Reader.ReadSingle;
  Reader.Read(FEndScale, 12);
  FEndWidth := Reader.ReadSingle;
  FEndHeight := Reader.ReadSingle;
  FEndTexRoll := Reader.ReadSingle;
  FTimeBegin := Reader.ReadSingle;
  FTimeCurr := Reader.ReadSingle;
  FLoop := Reader.ReadBoolean;
  FDestroyOnEnd := Reader.ReadBoolean;
end;

{ 0x627348 }
constructor TXDecalTransformBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FStartTime := 0;
  FStartScale := AffineVectorMake(1, 1, 1);
  FStartWidth := 1;
  FStartHeight := 1;
  FStartTexRoll := 0;
  FLifeTime := 0;
  FLifeScale := AffineVectorMake(1, 1, 1);
  FLifeWidth := 1;
  FLifeHeight := 1;
  FLifeTexRoll := 0;
  FEndTime := 0;
  FEndScale := AffineVectorMake(1, 1, 1);
  FEndWidth := 1;
  FEndHeight := 1;
  FEndTexRoll := 0;
  FTimeBegin := 0;
  FTimeCurr := 0;
  FLoop := False;
  FDestroyOnEnd := False;
end;

{ 0x62745C }
destructor TXDecalTransformBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x627484 }
procedure TXDecalTransformBehaviour.Assign(Source: TPersistent);
var
  S: TXDecalTransformBehaviour;
begin
  if Source is TXDecalTransformBehaviour then
  begin
    S := TXDecalTransformBehaviour(Source);
    FStartTime := S.FStartTime;
    FStartScale := S.FStartScale;
    FStartWidth := S.FStartWidth;
    FStartHeight := S.FStartHeight;
    FStartTexRoll := S.FStartTexRoll;
    FLifeTime := S.FLifeTime;
    FLifeScale := S.FLifeScale;
    FLifeWidth := S.FLifeWidth;
    FLifeHeight := S.FLifeHeight;
    FLifeTexRoll := S.FLifeTexRoll;
    FEndTime := S.FEndTime;
    FEndScale := S.FEndScale;
    FEndWidth := S.FEndWidth;
    FEndHeight := S.FEndHeight;
    FEndTexRoll := S.FEndTexRoll;
    FTimeBegin := S.FTimeBegin;
    FTimeCurr := S.FTimeCurr;
    FLoop := S.FLoop;
    FDestroyOnEnd := S.FDestroyOnEnd;
  end;
  inherited Assign(Source);
end;

{ 0x627544 }
class function TXDecalTransformBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Decal Transformation Behaviour';
end;

{ 0x627580 }
class function TXDecalTransformBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DecalTransformBehaviour';
end;

{ 0x6275B4 }
class function TXDecalTransformBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x6275B8 }
procedure TXDecalTransformBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if SameText(AName, 'Loop') then
    FLoop := AValue
  else
  begin
    if not SameText(AName, 'DestroyOnEnd') then Exit;
    FDestroyOnEnd := AValue;
  end;
end;

{ 0x627618 }
procedure TXDecalTransformBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if SameText(AName, 'StartTime') then FStartTime := AValue
  else if SameText(AName, 'StartWidth') then FStartWidth := AValue
  else if SameText(AName, 'StartHeight') then FStartHeight := AValue
  else if SameText(AName, 'StartTexRoll') then FStartTexRoll := AValue
  else if SameText(AName, 'LifeTime') then FLifeTime := AValue
  else if SameText(AName, 'LifeWidth') then FLifeWidth := AValue
  else if SameText(AName, 'LifeHeight') then FLifeHeight := AValue
  else if SameText(AName, 'LifeTexRoll') then FLifeTexRoll := AValue
  else if SameText(AName, 'EndTime') then FEndTime := AValue
  else if SameText(AName, 'EndWidth') then FEndWidth := AValue
  else if SameText(AName, 'EndHeight') then FEndHeight := AValue
  else if SameText(AName, 'EndTexRoll') then FEndTexRoll := AValue
  else if SameText(AName, 'TimeBegin') then FTimeBegin := AValue
  else if SameText(AName, 'TimeCurr') then FTimeCurr := AValue;
end;

{ 0x6278A8 }
procedure TXDecalTransformBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
begin
  if SameText(AName, 'StartScale') then
    FStartScale := AffineVectorMake(X, Y, Z)
  else if SameText(AName, 'LifeScale') then
    FLifeScale := AffineVectorMake(X, Y, Z)
  else if SameText(AName, 'EndScale') then
    FEndScale := AffineVectorMake(X, Y, Z);
end;

{ 0x627998 }
procedure TXDecalTransformBehaviour.Sub_004CC794(const AName: string; const AValue: string);
begin
  if not SameText(AName, 'Name') then Exit;
  SetName(AValue);
end;

{ 0x627A08 }
function TXDecalTransformBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'Loop') then
  begin
    Result := FLoop;
    Exit;
  end;
  if SameText(AName, 'DestroyOnEnd') then
    Result := FDestroyOnEnd
  else
    Result := False;
end;

{ 0x627A68 }
function TXDecalTransformBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'StartTime') then Result := FStartTime
  else if SameText(AName, 'StartWidth') then Result := FStartWidth
  else if SameText(AName, 'StartHeight') then Result := FStartHeight
  else if SameText(AName, 'StartTexRoll') then Result := FStartTexRoll
  else if SameText(AName, 'LifeTime') then Result := FLifeTime
  else if SameText(AName, 'LifeWidth') then Result := FLifeWidth
  else if SameText(AName, 'LifeHeight') then Result := FLifeHeight
  else if SameText(AName, 'LifeTexRoll') then Result := FLifeTexRoll
  else if SameText(AName, 'EndTime') then Result := FEndTime
  else if SameText(AName, 'EndWidth') then Result := FEndWidth
  else if SameText(AName, 'EndHeight') then Result := FEndHeight
  else if SameText(AName, 'EndTexRoll') then Result := FEndTexRoll
  else if SameText(AName, 'TimeBegin') then Result := FTimeBegin
  else if SameText(AName, 'TimeCurr') then Result := FTimeCurr
  else Result := 0;
end;

{ 0x627CFC }
procedure TXDecalTransformBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
begin
  if SameText(AName, 'StartScale') then
  begin
    X := FStartScale[0]; Y := FStartScale[1]; Z := FStartScale[2];
  end
  else if SameText(AName, 'LifeScale') then
  begin
    X := FLifeScale[0]; Y := FLifeScale[1]; Z := FLifeScale[2];
  end
  else if SameText(AName, 'EndScale') then
  begin
    X := FEndScale[0]; Y := FEndScale[1]; Z := FEndScale[2];
  end
  else
  begin
    X := 0; Y := 0; Z := 0;
  end;
end;

{ 0x627DD4 }
function TXDecalTransformBehaviour.Sub_004CC73C(const AName: string): string;
begin
  if SameText(AName, 'Name') then
    Result := Name
  else
    Result := '';
end;

{ 0x627E14 }
function TXDecalTransformBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FStartTime := AStruct.Sub_00896B1C('StartTime', FStartTime);
    FStartScale := AStruct.Sub_008974F4('StartScale', FStartScale, 3);
    FStartWidth := AStruct.Sub_00896B1C('StartWidth', FStartWidth);
    FStartHeight := AStruct.Sub_00896B1C('StartHeight', FStartHeight);
    FStartTexRoll := AStruct.Sub_00896B1C('StartTexRoll', FStartTexRoll);
    FLifeTime := AStruct.Sub_00896B1C('LifeTime', FLifeTime);
    FLifeScale := AStruct.Sub_008974F4('LifeScale', FLifeScale, 3);
    FLifeWidth := AStruct.Sub_00896B1C('LifeWidth', FLifeWidth);
    FLifeHeight := AStruct.Sub_00896B1C('LifeHeight', FLifeHeight);
    FLifeTexRoll := AStruct.Sub_00896B1C('LifeTexRoll', FLifeTexRoll);
    FEndTime := AStruct.Sub_00896B1C('EndTime', FEndTime);
    FEndScale := AStruct.Sub_008974F4('EndScale', FEndScale, 3);
    FEndWidth := AStruct.Sub_00896B1C('EndWidth', FEndWidth);
    FEndHeight := AStruct.Sub_00896B1C('EndHeight', FEndHeight);
    FEndTexRoll := AStruct.Sub_00896B1C('EndTexRoll', FEndTexRoll);
    FTimeBegin := AStruct.Sub_00896B1C('TimeBegin', FTimeBegin);
    FTimeCurr := AStruct.Sub_00896B1C('TimeCurr', FTimeCurr);
    FLoop := AStruct.Sub_008967B4('Loop', FLoop);
    FDestroyOnEnd := AStruct.Sub_008967B4('DestroyOnEnd', FDestroyOnEnd);
    Result := True;
  end;
end;

{ 0x6281B8 }
function TXDecalTransformBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('StartTime', FStartTime);
    AStruct.Sub_00897600('StartScale', FStartScale, 3);
    AStruct.Sub_0089713C('StartWidth', FStartWidth);
    AStruct.Sub_0089713C('StartHeight', FStartHeight);
    AStruct.Sub_0089713C('StartTexRoll', FStartTexRoll);
    AStruct.Sub_0089713C('LifeTime', FLifeTime);
    AStruct.Sub_00897600('LifeScale', FLifeScale, 3);
    AStruct.Sub_0089713C('LifeWidth', FLifeWidth);
    AStruct.Sub_0089713C('LifeHeight', FLifeHeight);
    AStruct.Sub_0089713C('LifeTexRoll', FLifeTexRoll);
    AStruct.Sub_0089713C('EndTime', FEndTime);
    AStruct.Sub_00897600('EndScale', FEndScale, 3);
    AStruct.Sub_0089713C('EndWidth', FEndWidth);
    AStruct.Sub_0089713C('EndHeight', FEndHeight);
    AStruct.Sub_0089713C('EndTexRoll', FEndTexRoll);
    AStruct.Sub_0089713C('TimeBegin', FTimeBegin);
    AStruct.Sub_0089713C('TimeCurr', FTimeCurr);
    AStruct.Sub_00896E90('Loop', FLoop);
    AStruct.Sub_00896E90('DestroyOnEnd', FDestroyOnEnd);
    Result := True;
  end;
end;

{ 0x62850C: start -> life -> end interpolation of the owner decal's scale, size and texture roll. }
procedure TXDecalTransformBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  O: TXDecal;
  V: TAffineVector;
begin
  if OwnerBaseSceneObject is TXDecal then
  begin
    O := TXDecal(OwnerBaseSceneObject);
    if FStartTime + FLifeTime + FEndTime > 0 then
    begin
      if FTimeBegin = 0 then FTimeBegin := progressTime.newTime;
      FTimeCurr := progressTime.newTime;
      if (FStartTime > 0) and (FTimeCurr - FTimeBegin < FStartTime) then
      begin
        V := Sub_004A2C00(FStartScale, FLifeScale, (FTimeCurr - FTimeBegin) / FStartTime);
        O.Sub_0080B208(V);
        O.SetWidth(Sub_004A2B6C(FStartWidth, FLifeWidth, (FTimeCurr - FTimeBegin) / FStartTime));
        O.SetHeight(Sub_004A2B6C(FStartHeight, FLifeHeight, (FTimeCurr - FTimeBegin) / FStartTime));
        O.SetTexRollAngle(Sub_004A2B6C(FStartTexRoll, FLifeTexRoll, (FTimeCurr - FTimeBegin) / FStartTime));
      end
      else if (FEndTime > 0) and (FTimeCurr - FTimeBegin > FStartTime + FLifeTime) then
      begin
        V := Sub_004A2C00(FLifeScale, FEndScale, (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) / FEndTime);
        O.Sub_0080B208(V);
        O.SetWidth(Sub_004A2B6C(FLifeWidth, FEndWidth, (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) /
          FEndTime));
        O.SetHeight(Sub_004A2B6C(FLifeHeight, FEndHeight, (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) /
          FEndTime));
        O.SetTexRollAngle(Sub_004A2B6C(FLifeTexRoll, FEndTexRoll, (FTimeCurr - (FTimeBegin + FStartTime +
          FLifeTime)) / FEndTime));
      end
      else
      begin
        O.Sub_0080B208(FLifeScale);
        O.SetWidth(FLifeWidth);
        O.SetHeight(FLifeHeight);
        O.SetTexRollAngle(FLifeTexRoll);
      end;
      if FTimeBegin + FStartTime + FLifeTime + FEndTime <= FTimeCurr then
        if FLoop then
          FTimeBegin := progressTime.newTime
        else
        begin
          FStartTime := 0;
          FLifeTime := 0;
          FEndTime := 0;
        end;
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXDecalChild, TXDecalChildrenBehaviour                                                                           }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x628784: places the decal at the object's position plus the child offset. }
procedure TXDecalChild.Sub_00628784(AObject: TOSWBaseSceneObject);
begin
  if (AObject <> nil) and (FDecal <> nil) then
    FDecal.Position.Sub_00890D00(VectorAdd3(AObject.Position.Sub_00890D28, FPosition));
end;

{ 0x6287C4 (written from the disassembly) }
procedure TXDecalChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  C: TXDecalChild;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FDoCleanOnDestroy);
  Writer.WriteInteger(FDecals.Count);
  for I := 0 to FDecals.Count - 1 do
  begin
    C := TXDecalChild(FDecals.List^[I]);
    if C.FDecal <> nil then
      Writer.WriteString(TXDecal(C.FDecal).FName)
    else
      Writer.WriteString('');
    Writer.Write(C.FPosition, 12);
  end;
end;

{ 0x628850 }
procedure TXDecalChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  M: TXDecalManager;
  I: Integer;
  S: AnsiString;
  V: TAffineVector;
  X: TObject;
begin
  Sub_00629D7C;
  M := TXProject(GProject).GetDecalManager;
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDoCleanOnDestroy := Reader.ReadBoolean;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    S := Reader.ReadString;
    Reader.Read(V, 12);
    if (M <> nil) and (S <> '') then
    begin
      X := M.Sub_0080C874(S);
      if X <> nil then
        Sub_00629C6C(TOSWCustomSceneObject(X), V);
    end;
  end;
end;

{ 0x62891C }
constructor TXDecalChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDecals := TPersistentObjectList.Create;
  FDoCleanOnDestroy := True;
end;

{ 0x628964 }
destructor TXDecalChildrenBehaviour.Destroy;
begin
  if FDoCleanOnDestroy then
    Sub_00629D7C
  else
    Sub_00629D24;
  FDecals.Free;
  inherited Destroy;
end;

{ 0x6289A8 }
procedure TXDecalChildrenBehaviour.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXDecalChildrenBehaviour then
  begin
    Sub_00629D24;
    FDoCleanOnDestroy := TXDecalChildrenBehaviour(Source).FDoCleanOnDestroy;
    for I := 0 to TXDecalChildrenBehaviour(Source).Sub_00629F00 - 1 do
      Sub_00629C6C(TXDecalChildrenBehaviour(Source).Sub_00629E8C(I).FDecal,
        TXDecalChildrenBehaviour(Source).Sub_00629E8C(I).FPosition);
  end;
  inherited Assign(Source);
end;

{ 0x628A14 }
class function TXDecalChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DecalChildrenBehaviour';
end;

{ 0x628A48 }
class function TXDecalChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Decal Children Behaviour';
end;

{ 0x628A80 }
class function TXDecalChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x628A84 }
procedure TXDecalChildrenBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if not SameText(AName, 'DoCleanOnDestroy') then Exit;
  FDoCleanOnDestroy := AValue;
end;

{ 0x628AC0: the value is a decal object, or an index for 'Delete' and 'DeleteAndDestroy'. }
procedure TXDecalChildrenBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
begin
  if SameText(AName, 'Add') and (TObject(AValue) is TXDecal) then
    Sub_00629C44(TOSWCustomSceneObject(AValue))
  else if SameText(AName, 'Remove') and (TObject(AValue) is TXDecal) then
    Sub_00629CE4(TOSWCustomSceneObject(AValue))
  else if SameText(AName, 'Delete') then
    Sub_00629D00(AValue)
  else if SameText(AName, 'RemoveAndDestroy') and (TObject(AValue) is TXDecal) then
    Sub_00629D30(TOSWCustomSceneObject(AValue))
  else
  begin
    if not SameText(AName, 'DeleteAndDestroy') then Exit;
    Sub_00629D4C(AValue);
  end;
end;

{ 0x628BEC }
procedure TXDecalChildrenBehaviour.Sub_004CC794(const AName: string; const AValue: string);
var
  S1, S2: AnsiString;
  I: Integer;
  O: TXDecalChild;
begin
  if SameText(AName, 'AddNewDecal') then
    Sub_00629C8C(AValue, AffineVectorFromVector(NullHmgPoint))
  else if SameText(AName, 'Remove') or SameText(AName, 'Delete') then
    Sub_00629D00(Sub_00629DF8(AValue))
  else if SameText(AName, 'RemoveAndDestroy') or SameText(AName, 'DeleteAndDestroy') then
    Sub_00629D4C(Sub_00629DF8(AValue))
  else if SameText(AName, 'Clear') then
    Sub_00629D24
  else if SameText(AName, 'Clean') then
    Sub_00629D7C
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if (I >= 0) and (I < Sub_00629F00) then
    begin
      O := Sub_00629E8C(I);
      if (O <> nil) and (O.FDecal <> nil) and SameText(S1, 'Name') then
        TXDecal(O.FDecal).FName := AValue;
    end;
  end;
end;

{ 0x628DF4 }
procedure TXDecalChildrenBehaviour.Sub_004CC7C4(const AName: string; X, Y, Z: Single);
var
  A, B: AnsiString;
  N: Integer;
  Q: TXDecalChild;
begin
  N := Sub_0089B208(AName, A, B);
  if (N >= 0) and (N < Sub_00629F00) then
  begin
    Q := Sub_00629E8C(N);
    if (Q <> nil) and SameText(A, 'Position') then
      Q.FPosition := AffineVectorMake(X, Y, Z);
  end;
end;

{ 0x628EB4 }
function TXDecalChildrenBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'DoCleanOnDestroy') then
  begin
    Result := FDoCleanOnDestroy;
    Exit;
  end;
  Result := False;
end;

{ 0x628EF4 (written from the disassembly): for an index out of range the game takes the parsed number itself as a
  decal object for 'IndexOf' (the script passes the object handle there). }
function TXDecalChildrenBehaviour.Sub_004CC738(const AName: string): PtrInt;
var
  A, B: AnsiString;
  V: Integer;
  C: TXDecalChild;
begin
  Result := -1;
  if SameText(AName, 'Count') or SameText(AName, 'GetCount') then
    Result := Sub_00629F00
  else
  begin
    V := Sub_0089B208(AName, A, B);
    if (V >= 0) and (V < Sub_00629F00) then
    begin
      C := Sub_00629E8C(V);
      if C <> nil then
        if SameText(A, 'Get') or SameText(A, 'Decal') then
          Result := PtrInt(C.FDecal);
    end
    else if TObject(PtrInt(V)) is TXDecal then
      if SameText(A, 'IndexOf') then
        Result := Sub_00629DB8(TOSWCustomSceneObject(PtrInt(V)));
  end;
end;

{ 0x629040 }
function TXDecalChildrenBehaviour.Sub_004CC73C(const AName: string): string;
var
  A, B: AnsiString;
  I: Integer;
  O: TXDecalChild;
begin
  Result := '';
  if SameText(AName, 'Clear') then
    Sub_00629D24
  else if SameText(AName, 'Clean') then
    Sub_00629D7C
  else
  begin
    I := Sub_0089B208(AName, A, B);
    if (I >= 0) and (I < Sub_00629F00) then
    begin
      O := Sub_00629E8C(I);
      if ((O <> nil) or (O.FDecal <> nil)) and (SameText(A, 'Get') or SameText(A, 'Name')) then
        Result := TXDecal(O.FDecal).FName;
    end;
  end;
end;

{ 0x629164 }
procedure TXDecalChildrenBehaviour.Sub_004CC768(const AName: string; var X, Y, Z: Single);
var
  S, T: AnsiString;
  I: Integer;
  O: TXDecalChild;
begin
  I := Sub_0089B208(AName, S, T);
  if (I >= 0) and (I < Sub_00629F00) then
  begin
    O := Sub_00629E8C(I);
    if (O <> nil) and (SameText(S, 'Get') or SameText(S, 'Position')) then
    begin
      X := O.FPosition[0];
      Y := O.FPosition[1];
      Z := O.FPosition[2];
    end;
  end;
end;

{ 0x629234 }
function TXDecalChildrenBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  Cln, Clr, Get, New: Boolean;
  I: Integer;
  NameS, LibS, LM: AnsiString;
  M: TObject;
  Lib: TXDecalManager;
  W, H, PX, PZ, TO0, TO1, SF0, SF1, TS0, TS1, RA, Eps: Single;
  B1, B2, B3, B4: Boolean;
  DW, R: TOSWParserStruct;
  D: TXDecalChild;
  Dc: TXDecal;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FDoCleanOnDestroy := AStruct.Sub_008967B4('DoCleanOnDestroy', FDoCleanOnDestroy);
    Clr := AStruct.Sub_008967B4('Clear', False);
    Cln := AStruct.Sub_008967B4('Clean', True);
    if Clr then Sub_00629D24;
    if Cln then Sub_00629D7C;
    DW := AStruct.Sub_008959F8('Decals');
    if DW <> nil then
    begin
      Lib := TXProject(GProject).GetDecalManager;
      if Lib <> nil then
        for I := 0 to DW.Sub_008959B0 - 1 do
        begin
          R := DW.Sub_00895D5C(I);
          Get := R.Sub_008967B4('Get', False);
          New := R.Sub_008967B4('New', True);
          NameS := R.Sub_00896BAC('Name', '');
          LibS := R.Sub_00896BAC('Lib', '');
          D := nil;
          if Get and (NameS <> '') then
          begin
            D := Sub_00629EA8(NameS);
            if D = nil then
            begin
              M := Lib.Sub_0080C874(NameS);
              if M <> nil then
                D := Sub_00629C44(TOSWCustomSceneObject(M));
            end;
          end;
          if New and (D = nil) then
            D := Sub_00629C8C(LibS, AffineVectorFromVector(NullHmgPoint));
          if (D <> nil) and (D.FDecal <> nil) then
          begin
            Dc := TXDecal(D.FDecal);
            if NameS <> '' then Dc.FName := NameS;
            PX := R.Sub_00896B1C('PositionX', D.FPosition[0]);
            PZ := R.Sub_00896B1C('PositionZ', D.FPosition[2]);
            W := R.Sub_00896B1C('Width', Dc.FWidth);
            H := R.Sub_00896B1C('Height', Dc.FHeight);
            TO0 := R.Sub_00896B1C('TexOffset0', Dc.FTexOffset[0]);
            TO1 := R.Sub_00896B1C('TexOffset1', Dc.FTexOffset[1]);
            SF0 := R.Sub_00896B1C('ScaleFactor0', Dc.FScale[0]);
            SF1 := R.Sub_00896B1C('ScaleFactor1', Dc.FScale[1]);
            TS0 := R.Sub_00896B1C('TexScale0', Dc.FTexScale[0]);
            TS1 := R.Sub_00896B1C('TexScale1', Dc.FTexScale[1]);
            RA := R.Sub_00896B1C('TexRollAngle', Dc.GetTexRollAngle);
            Eps := R.Sub_00896B1C('Epsilon', Dc.FEpsilon);
            B1 := R.Sub_008967B4('TexRotateEnable', Dc.FTexRotateEnable);
            B2 := R.Sub_008967B4('TexScaleEnable', Dc.FTexScaleEnable);
            B3 := R.Sub_008967B4('TexOffsetEnable', Dc.FTexOffsetEnable);
            B4 := R.Sub_008967B4('TexOffsetByRotate', Dc.FTexOffsetByRotate);
            LM := R.Sub_00896BAC('LibMaterialName', Dc.Material.LibMaterialName);
            if D.FPosition[0] <> PX then D.FPosition[0] := PX;
            if D.FPosition[2] <> PZ then D.FPosition[2] := PZ;
            if Dc.FWidth <> W then Dc.SetWidth(W);
            if Dc.FHeight <> H then Dc.SetHeight(H);
            if (Dc.FTexOffset[0] <> TO0) or (Dc.FTexOffset[1] <> TO1) then
              Dc.FTexOffset := AffineVectorMake(TO0, TO1, Dc.FTexOffset[2]);
            if (Dc.FScale[0] <> SF0) or (Dc.FScale[1] <> SF1) then
              Dc.Sub_0080B208(AffineVectorMake(SF0, SF1, Dc.FScale[2]));
            if (Dc.FTexScale[0] <> TS0) or (Dc.FTexScale[1] <> TS1) then
              Dc.FTexScale := AffineVectorMake(TS0, TS1, Dc.FTexScale[2]);
            if Dc.GetTexRollAngle <> RA then Dc.SetTexRollAngle(RA);
            if Dc.FEpsilon <> Eps then Dc.SetEpsilon(Eps);
            if Dc.FTexRotateEnable <> B1 then Dc.FTexRotateEnable := B1;
            if Dc.FTexScaleEnable <> B2 then Dc.FTexScaleEnable := B2;
            if Dc.FTexOffsetEnable <> B3 then Dc.FTexOffsetEnable := B3;
            if Dc.FTexOffsetByRotate <> B4 then Dc.FTexOffsetByRotate := B4;
            if not SameText(Dc.Material.LibMaterialName, LM) then
              Dc.Material.SetLibMaterialName(LM);
            D.Sub_00628784(OwnerBaseSceneObject);
          end;
        end;
    end;
    Result := True;
  end;
end;

{ 0x6299E8 }
function TXDecalChildrenBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  Node, Child: TOSWParserStruct;
  It: TXDecalChild;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_00896E90('DoCleanOnDestroy', FDoCleanOnDestroy);
    if Sub_00629F00 > 0 then
    begin
      Node := AStruct.Sub_00895430('Decals');
      for I := 0 to Sub_00629F00 - 1 do
      begin
        It := Sub_00629E8C(I);
        Child := Node.Sub_00895430('*');
        Child.Sub_00896E90('Get', True);
        Child.Sub_00896E90('New', False);
        if It.FDecal <> nil then
          Child.Sub_008971C4('Name', TXDecal(It.FDecal).FName)
        else
          Child.Sub_008971C4('Name', '');
        Child.Sub_0089713C('PositionX', It.FPosition[0]);
        Child.Sub_0089713C('PositionZ', It.FPosition[2]);
      end;
    end;
    Result := True;
  end;
end;

{ 0x629BE4 (written from the disassembly) }
procedure TXDecalChildrenBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  O: TOSWBaseSceneObject;
  I: Integer;
begin
  O := OwnerBaseSceneObject;
  if O = nil then Exit;
  for I := 0 to FDecals.Count - 1 do
    TXDecalChild(FDecals.List^[I]).Sub_00628784(O);
end;

{ 0x629C20 }
function TXDecalChildrenBehaviour.Sub_00629C20: TXDecalChild;
begin
  Result := TXDecalChild.Create;
  FDecals.Add(Result);
end;

{ 0x629C44 }
function TXDecalChildrenBehaviour.Sub_00629C44(ADecal: TOSWCustomSceneObject): TXDecalChild;
begin
  if (ADecal <> nil) and (Sub_00629DB8(ADecal) = -1) then
  begin
    Result := Sub_00629C20;
    Result.FDecal := ADecal;
  end
  else
    Result := nil;
end;

{ 0x629C6C }
function TXDecalChildrenBehaviour.Sub_00629C6C(ADecal: TOSWCustomSceneObject;
  const APosition: TAffineVector): TXDecalChild;
begin
  Result := Sub_00629C44(ADecal);
  if Result = nil then Exit;
  Result.FPosition := APosition;
end;

{ 0x629C8C: creates a decal of the library entry and adds it. }
function TXDecalChildrenBehaviour.Sub_00629C8C(const ALibName: AnsiString;
  const APosition: TAffineVector): TXDecalChild;
var
  T0: TOSWCustomSceneObject;
begin
  if TXProject(GProject).GetDecalManager <> nil then
  begin
    T0 := TOSWCustomSceneObject(TXProject(GProject).GetDecalManager.Sub_0080C728(
      TXProject(GProject).GetSpacePartition, ALibName));
    if T0 <> nil then
    begin
      Result := Sub_00629C6C(T0, APosition);
      Exit;
    end;
    Result := nil;
  end
  else
    Result := nil;
end;

{ 0x629CE4 }
procedure TXDecalChildrenBehaviour.Sub_00629CE4(ADecal: TOSWCustomSceneObject);
begin
  Sub_00629D00(Sub_00629DB8(ADecal));
end;

{ 0x629D00 }
procedure TXDecalChildrenBehaviour.Sub_00629D00(AIndex: Integer);
begin
  if (AIndex >= 0) and (AIndex < Sub_00629F00) then
    FDecals.DeleteAndFree(AIndex);
end;

{ 0x629D24 }
procedure TXDecalChildrenBehaviour.Sub_00629D24;
begin
  FDecals.Clean;
end;

{ 0x629D30 }
procedure TXDecalChildrenBehaviour.Sub_00629D30(ADecal: TOSWCustomSceneObject);
begin
  Sub_00629D4C(Sub_00629DB8(ADecal));
end;

{ 0x629D4C }
procedure TXDecalChildrenBehaviour.Sub_00629D4C(AIndex: Integer);
var
  T0: TXDecalChild;
begin
  T0 := Sub_00629E8C(AIndex);
  if T0 = nil then Exit;
  if T0.FDecal <> nil then
    T0.FDecal.Free;
  FDecals.DeleteAndFree(AIndex);
end;

{ 0x629D7C: frees the decals and the children. }
procedure TXDecalChildrenBehaviour.Sub_00629D7C;
var
  I: Integer;
  T0: TXDecalChild;
begin
  for I := 0 to FDecals.Count - 1 do
  begin
    T0 := Sub_00629E8C(I);
    if T0.FDecal <> nil then
      T0.FDecal.Free;
  end;
  FDecals.Clean;
end;

{ 0x629DB8 }
function TXDecalChildrenBehaviour.Sub_00629DB8(ADecal: TOSWCustomSceneObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FDecals.Count - 1 do
    if Sub_00629E8C(I).FDecal = ADecal then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x629DF8 }
function TXDecalChildrenBehaviour.Sub_00629DF8(const AName: AnsiString): Integer;
var
  I: Integer;
  L2: TXDecalChild;
begin
  Result := -1;
  for I := 0 to FDecals.Count - 1 do
  begin
    L2 := Sub_00629E8C(I);
    if (L2.FDecal <> nil) and SameText(AName, TXDecal(L2.FDecal).FName) then
    begin
      Result := I;
      Break;
    end;
  end;
end;

{ 0x629E8C }
function TXDecalChildrenBehaviour.Sub_00629E8C(AIndex: Integer): TXDecalChild;
begin
  if (AIndex >= 0) and (AIndex < FDecals.Count) then
    Result := TXDecalChild(FDecals.List^[AIndex])
  else
    Result := nil;
end;

{ 0x629EA8 }
function TXDecalChildrenBehaviour.Sub_00629EA8(const AName: AnsiString): TXDecalChild;
begin
  Result := Sub_00629E8C(Sub_00629DF8(AName));
end;

{ 0x629F00 }
function TXDecalChildrenBehaviour.Sub_00629F00: Integer;
begin
  Result := FDecals.Count;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXDelayDestroyBehaviour                                                                                          }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x629F08 }
procedure TXDelayDestroyBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FDelayTime);
end;

{ 0x629F30 }
procedure TXDelayDestroyBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDelayTime := Reader.ReadSingle;
end;

{ 0x629F54 }
constructor TXDelayDestroyBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDelayTime := 0;
end;

{ 0x629F90 }
procedure TXDelayDestroyBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXDelayDestroyBehaviour then
    FDelayTime := TXDelayDestroyBehaviour(Source).FDelayTime;
  inherited Assign(Source);
end;

{ 0x629FBC }
class function TXDelayDestroyBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DelayDestroyBehaviour';
end;

{ 0x629FF0 }
class function TXDelayDestroyBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Delay Destroy Behaviour';
end;

{ 0x62A024 }
class function TXDelayDestroyBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x62A028 }
procedure TXDelayDestroyBehaviour.Sub_004CC788(const AName: string; AValue: Single);
begin
  if not SameText(AName, 'DelayTime') then Exit;
  FDelayTime := AValue;
end;

{ 0x62A064 }
function TXDelayDestroyBehaviour.Sub_004CC72C(const AName: string): Single;
begin
  if SameText(AName, 'DelayTime') then
    Result := FDelayTime
  else
    Result := 0;
end;

{ 0x62A0A4 }
function TXDelayDestroyBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    FDelayTime := AStruct.Sub_00896B1C('DelayTime', FDelayTime);
    Result := True;
  end;
end;

{ 0x62A14C }
function TXDelayDestroyBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if AStruct <> nil then
  begin
    S := ClassName;
    AStruct.Sub_008971C4('ClassName', S);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_0089713C('DelayTime', FDelayTime);
    Result := True;
  end;
end;

{ 0x62A220: removes the owner from the space partition when the delay ran out, then frees itself. }
procedure TXDelayDestroyBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  S0: Single;
begin
  S0 := TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * progressTime.deltaTime;
  FDelayTime := FDelayTime - S0;
  if FDelayTime > 0 then Exit;
  if GProject <> nil then
    TXProject(GProject).GetSpacePartition.QueueFree(OwnerBaseSceneObject);
  Free;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXDelayDestroyListBehaviour                                                                                      }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x62A284 }
procedure TXDelayDestroyListBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  E: TXDelayDestroyObject;
  G: TXGameObject;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FCleanOnDestroy);
  Writer.WriteInteger(Sub_0062B77C);
  for I := 0 to Sub_0062B77C - 1 do
  begin
    E := Sub_0062B754(I);
    if E.FObject is TXGameObject then
    begin
      G := TXGameObject(E.FObject);
      Writer.WriteInteger(0);
      Writer.WriteBoolean(G.FActive);
      Writer.WriteInteger(G.FUniqueID);
      Writer.WriteString(G.Sub_007C7E58);
      Writer.WriteString(G.Sub_007C7D48);
      Writer.WriteInteger(G.Sub_007CFD08.FUniqueID);
      Writer.WriteString(G.Sub_007CFD08.Sub_007C7E58);
      Writer.WriteString(G.Sub_007CFD08.Sub_007C7D48);
    end
    else if E.FObject is TXDecal then
    begin
      Writer.WriteInteger(1);
      Writer.WriteString(TXDecal(E.FObject).FName);
    end
    else
      Writer.WriteInteger(-1);
    Writer.WriteSingle(E.FDelay);
  end;
end;

{ 0x62A42C }
procedure TXDelayDestroyListBehaviour.ReadFromFiler(Reader: TReader);
var
  A8: TXDecalManager;
  AC: TXSpacePartition;
  A10: TXPlayers;
  S14, S28, S2C, S30, S34: AnsiString;
  B15: Boolean;
  O, O1C: TXGameObject;
  I20, I24, I, K: Integer;
  Item: TXDelayDestroyObject;
  T: TObject;
begin
  inherited ReadFromFiler(Reader);
  Sub_0062B6B4;
  if GProject <> nil then
  begin
    A8 := TXProject(GProject).GetDecalManager;
    AC := TXProject(GProject).GetSpacePartition;
    A10 := TXProject(GProject).FPlayers;
  end
  else
  begin
    A8 := nil;
    AC := nil;
    A10 := nil;
  end;
  Reader.ReadInteger;
  FCleanOnDestroy := Reader.ReadBoolean;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    Item := nil;
    K := Reader.ReadInteger;
    if K = 0 then
    begin
      O := nil;
      O1C := nil;
      B15 := Reader.ReadBoolean;
      I20 := Reader.ReadInteger;
      S28 := Reader.ReadString;
      S2C := Reader.ReadString;
      I24 := Reader.ReadInteger;
      S30 := Reader.ReadString;
      S34 := Reader.ReadString;
      if AC <> nil then
      begin
        if B15 then
        begin
          if I20 > 0 then O := TXGameObject(AC.Sub_00828528(I20));
          if (O = nil) and (A10 <> nil) then O := TXGameObject(A10.Sub_0078F998(S28, S2C));
        end
        else
        begin
          if I24 > 0 then O1C := TXGameObject(AC.Sub_00828528(I24));
          if (O1C = nil) and (A10 <> nil) then O1C := TXGameObject(A10.Sub_0078F998(S30, S34));
          if O1C <> nil then O := TXGameObject(O1C.Sub_007CCD38(S2C, True));
        end;
      end;
      if O <> nil then Item := Sub_0062B5DC(O);
    end
    else if K = 1 then
    begin
      S14 := Reader.ReadString;
      if (A8 <> nil) and (S14 <> '') then
      begin
        T := A8.Sub_0080C874(S14);
        if T <> nil then Item := Sub_0062B5DC(T);
      end;
    end;
    if Item = nil then
      Reader.ReadSingle
    else
      Item.FDelay := Reader.ReadSingle;
  end;
end;

{ 0x62A654 }
constructor TXDelayDestroyListBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDestroyList := TPersistentObjectList.Create;
  FCleanOnDestroy := False;
end;

{ 0x62A69C }
destructor TXDelayDestroyListBehaviour.Destroy;
var
  I: Integer;
begin
  if FCleanOnDestroy then
    for I := 0 to Sub_0062B77C - 1 do
      if Sub_0062B754(I).FObject <> nil then
        Sub_0062B754(I).FObject.Free;
  FDestroyList.CleanAndDestroy;
  inherited Destroy;
end;

{ 0x62A708 }
procedure TXDelayDestroyListBehaviour.Assign(Source: TPersistent);
var
  L0, I: Integer;
  L2: TXDelayDestroyObject;
begin
  if Source is TXDelayDestroyListBehaviour then
  begin
    FCleanOnDestroy := TXDelayDestroyListBehaviour(Source).FCleanOnDestroy;
    FDestroyList.Clean;
    L0 := TXDelayDestroyListBehaviour(Source).Sub_0062B77C;
    for I := 0 to L0 - 1 do
    begin
      L2 := Sub_0062B5B8;
      L2.FObject := TXDelayDestroyListBehaviour(Source).Sub_0062B754(I).FObject;
      L2.FDelay := TXDelayDestroyListBehaviour(Source).Sub_0062B754(I).FDelay;
    end;
  end;
  inherited Assign(Source);
end;

{ 0x62A788 }
class function TXDelayDestroyListBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DelayDestroyListBehaviour';
end;

{ 0x62A7C0 }
class function TXDelayDestroyListBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Delay DestroyList Behaviour';
end;

{ 0x62A7F8 }
class function TXDelayDestroyListBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;

{ 0x62A7FC }
procedure TXDelayDestroyListBehaviour.Sub_004CC784(const AName: string; AValue: Boolean);
begin
  if not SameText(AName, 'CleanOnDestroy') then Exit;
  FCleanOnDestroy := AValue;
end;

{ 0x62A834: the value is an object, or an index for 'Delete' and 'DeleteDestroy'. }
procedure TXDelayDestroyListBehaviour.Sub_004CC790(const AName: string; AValue: PtrInt);
var
  I: Integer;
  S1, S2: AnsiString;
begin
  if SameText(AName, 'Add') then Sub_0062B5DC(TObject(AValue))
  else if SameText(AName, 'Remove') then Sub_0062B604(TObject(AValue))
  else if SameText(AName, 'Delete') then Sub_0062B620(AValue)
  else if SameText(AName, 'RemoveDestroy') then Sub_0062B644(TObject(AValue))
  else if SameText(AName, 'DeleteDestroy') then Sub_0062B660(AValue)
  else if SameText(AName, 'Clear') then Sub_0062B6B4
  else if SameText(AName, 'Clean') then Sub_0062B6C0
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if (I >= 0) and (I < Sub_0062B77C) then
      if SameText(S1, 'Set') or SameText(S1, 'Object') then
        Sub_0062B754(I).FObject := TObject(AValue);
  end;
end;

{ 0x62AA24 }
procedure TXDelayDestroyListBehaviour.Sub_004CC788(const AName: string; AValue: Single);
var
  N, V: AnsiString;
  I: Integer;
begin
  I := Sub_0089B208(AName, N, V);
  if (I >= 0) and (I < Sub_0062B77C) then
    if SameText(N, 'Set') or SameText(N, 'Delay') then
      Sub_0062B754(I).FDelay := AValue;
end;

{ 0x62AAD4 }
function TXDelayDestroyListBehaviour.Sub_004CC728(const AName: string): Boolean;
begin
  if SameText(AName, 'CleanOnDestroy') then
  begin
    Result := FCleanOnDestroy;
    Exit;
  end;
  Result := False;
end;

{ 0x62AB10 }
function TXDelayDestroyListBehaviour.Sub_004CC738(const AName: string): PtrInt;
var
  S1, S2: AnsiString;
  I: Integer;
begin
  Result := 0;
  if SameText(AName, 'Count') or SameText(AName, 'GetCount') then
    Result := Sub_0062B77C
  else if SameText(AName, 'Clear') then
    Sub_0062B6B4
  else if SameText(AName, 'Clean') then
    Sub_0062B6C0
  else
  begin
    I := Sub_0089B208(AName, S1, S2);
    if (I >= 0) and (I < Sub_0062B77C) then
      if SameText(S1, 'Get') or SameText(S1, 'Object') then
        Result := PtrInt(Sub_0062B754(I).FObject);
  end;
end;

{ 0x62AC64 }
function TXDelayDestroyListBehaviour.Sub_004CC72C(const AName: string): Single;
var
  A, B: AnsiString;
  N: Integer;
begin
  Result := 0;
  N := Sub_0089B208(AName, A, B);
  if (N >= 0) and (N < Sub_0062B77C) and (SameText(A, 'Get') or SameText(A, 'Delay')) then
    Result := Sub_0062B754(N).FDelay;
end;

{ 0x62AD1C }
function TXDelayDestroyListBehaviour.Sub_004CC5FC(AStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  List, Node: TOSWParserStruct;
  A: TXDecalManager;
  B: TXSpacePartition;
  C: TXPlayers;
  S1, S2, OP, OC, RP, RC: AnsiString;
  Parent: Boolean;
  Obj, Root: TXGameObject;
  UID, RUID: Integer;
  Item: TXDelayDestroyObject;
  Tmp: TObject;
begin
  Result := False;
  if AStruct <> nil then
  begin
    SetName(AStruct.Sub_00896BAC('Name', Name));
    if GProject <> nil then
    begin
      A := TXProject(GProject).GetDecalManager;
      B := TXProject(GProject).GetSpacePartition;
      C := TXProject(GProject).FPlayers;
    end
    else
    begin
      A := nil;
      B := nil;
      C := nil;
    end;
    FCleanOnDestroy := AStruct.Sub_008967B4('CleanOnDestroy', FCleanOnDestroy);
    List := AStruct.Sub_008959F8('DestroyList');
    if List <> nil then
    begin
      Sub_0062B6B4;
      for I := 0 to List.Sub_008959B0 - 1 do
      begin
        Item := nil;
        Node := List.Sub_00895D5C(I);
        S1 := Node.Sub_00896BAC('ClassName', '');
        if SameText(S1, 'TXGameObject') then
        begin
          Obj := nil;
          Root := nil;
          Parent := Node.Sub_008967B4('Parent', False);
          UID := Node.Sub_00896A8C('ObjectUID', 0);
          OP := Node.Sub_00896BAC('ObjectPlayer', '');
          OC := Node.Sub_00896BAC('ObjectCustom', '');
          RUID := Node.Sub_00896A8C('RootUID', 0);
          RP := Node.Sub_00896BAC('RootPlayer', '');
          RC := Node.Sub_00896BAC('RootCustom', '');
          if B <> nil then
          begin
            if Parent then
            begin
              if UID > 0 then
                Obj := TXGameObject(B.Sub_00828528(UID));
              if (Obj = nil) and (C <> nil) then
                Obj := TXGameObject(C.Sub_0078F998(OP, OC));
            end
            else
            begin
              if RUID > 0 then
                Root := TXGameObject(B.Sub_00828528(RUID));
              if (Root = nil) and (C <> nil) then
                Root := TXGameObject(C.Sub_0078F998(RP, RC));
              if Root <> nil then
                Obj := TXGameObject(Root.Sub_007CCD38(OC, True));
            end;
          end;
          if Obj <> nil then
            Item := Sub_0062B5DC(Obj);
        end
        else if SameText(S1, 'TXDecal') then
        begin
          S2 := Node.Sub_00896BAC('Name', '');
          if (A <> nil) and (S2 <> '') then
          begin
            Tmp := A.Sub_0080C874(S2);
            if Tmp <> nil then
              Item := Sub_0062B5DC(Tmp);
          end;
        end;
        if Item <> nil then
          Item.FDelay := Node.Sub_00896B1C('Delay', 0);
      end;
    end;
    Result := True;
  end;
end;

{ 0x62B128 }
function TXDelayDestroyListBehaviour.Sub_004CC670(AStruct: TOSWParserStruct): Boolean;
var
  L, N: TOSWParserStruct;
  I: Integer;
  It: TXDelayDestroyObject;
  G: TXGameObject;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_008971C4('ClassName', ClassName);
    AStruct.Sub_008971C4('Name', Name);
    AStruct.Sub_00896E90('CleanOnDestroy', FCleanOnDestroy);
    if Sub_0062B77C > 0 then
    begin
      L := AStruct.Sub_00895430('DestroyList');
      for I := 0 to Sub_0062B77C - 1 do
        if Sub_0062B754(I).FObject <> nil then
          if (Sub_0062B754(I).FObject is TXGameObject) or (Sub_0062B754(I).FObject is TXDecal) then
          begin
            N := L.Sub_00895430('*');
            It := Sub_0062B754(I);
            if It.FObject is TXGameObject then
            begin
              G := TXGameObject(It.FObject);
              N.Sub_008971C4('ClassName', It.FObject.ClassName);
              N.Sub_00896E90('Parent', G.FActive);
              N.Sub_008970B0('ObjectUID', G.FUniqueID);
              N.Sub_008971C4('ObjectPlayer', G.Sub_007C7E58);
              N.Sub_008971C4('ObjectCustom', G.Sub_007C7D48);
              N.Sub_008970B0('RootUID', G.Sub_007CFD08.FUniqueID);
              N.Sub_008971C4('RootPlayer', G.Sub_007CFD08.Sub_007C7E58);
              N.Sub_008971C4('RootCustom', G.Sub_007CFD08.Sub_007C7D48);
            end
            else if It.FObject is TXDecal then
            begin
              N.Sub_008971C4('ClassName', It.FObject.ClassName);
              N.Sub_008971C4('Name', TXDecal(It.FObject).FName);
            end;
            N.Sub_0089713C('Delay', It.FDelay);
          end;
    end;
    Result := True;
  end;
end;

{ 0x62B52C: counts the delays down and removes the objects whose delay ran out from the space partition. }
procedure TXDelayDestroyListBehaviour.Sub_004CC5F8(const progressTime: TProgressTimes);
var
  S: Single;
  I: Integer;
  R: TXDelayDestroyObject;
begin
  S := TXDateTimeManager(Sub_00872CE4).GetCurrentIntervalFactor * progressTime.deltaTime;
  for I := FDestroyList.Count - 1 downto 0 do
  begin
    R := Sub_0062B754(I);
    R.FDelay := R.FDelay - S;
    if R.FDelay <= 0 then
    begin
      if (GProject <> nil) and (R.FObject <> nil) and (R.FObject <> nil) then
        TXProject(GProject).GetSpacePartition.QueueFree(R.FObject);
      Sub_0062B620(I);
    end;
  end;
end;

{ 0x62B5B8 }
function TXDelayDestroyListBehaviour.Sub_0062B5B8: TXDelayDestroyObject;
begin
  Result := TXDelayDestroyObject.Create;
  FDestroyList.Add(Result);
end;

{ 0x62B5DC }
function TXDelayDestroyListBehaviour.Sub_0062B5DC(AObject: TObject): TXDelayDestroyObject;
begin
  if (AObject <> nil) and (Sub_0062B714(AObject) = -1) then
  begin
    Result := Sub_0062B5B8;
    Result.FObject := AObject;
  end
  else
    Result := nil;
end;

{ 0x62B604 }
procedure TXDelayDestroyListBehaviour.Sub_0062B604(AObject: TObject);
begin
  Sub_0062B620(Sub_0062B714(AObject));
end;

{ 0x62B620 }
procedure TXDelayDestroyListBehaviour.Sub_0062B620(AIndex: Integer);
begin
  if (AIndex >= 0) and (AIndex < Sub_0062B77C) then
    FDestroyList.DeleteAndFree(AIndex);
end;

{ 0x62B644 }
procedure TXDelayDestroyListBehaviour.Sub_0062B644(AObject: TObject);
begin
  Sub_0062B660(Sub_0062B714(AObject));
end;

{ 0x62B660 }
procedure TXDelayDestroyListBehaviour.Sub_0062B660(AIndex: Integer);
begin
  if AIndex < 0 then Exit;
  if AIndex >= Sub_0062B77C then Exit;
  if (Sub_0062B754(AIndex).FObject <> nil) and (Sub_0062B754(AIndex).FObject <> nil) then
    Sub_0062B754(AIndex).FObject.Free;
  FDestroyList.DeleteAndFree(AIndex);
end;

{ 0x62B6B4 }
procedure TXDelayDestroyListBehaviour.Sub_0062B6B4;
begin
  FDestroyList.Clean;
end;

{ 0x62B6C0 }
procedure TXDelayDestroyListBehaviour.Sub_0062B6C0;
var
  I: Integer;
begin
  for I := 0 to FDestroyList.Count - 1 do
    if (Sub_0062B754(I).FObject <> nil) and (Sub_0062B754(I).FObject <> nil) then
      Sub_0062B754(I).FObject.Free;
  FDestroyList.Clean;
end;

{ 0x62B714 }
function TXDelayDestroyListBehaviour.Sub_0062B714(AObject: TObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FDestroyList.Count - 1 do
    if Sub_0062B754(I).FObject = AObject then
    begin
      Result := I;
      Exit;
    end;
end;

{ 0x62B754 }
function TXDelayDestroyListBehaviour.Sub_0062B754(AIndex: Integer): TXDelayDestroyObject;
begin
  if (AIndex >= 0) and (AIndex < FDestroyList.Count) then
  begin
    Result := TXDelayDestroyObject(FDestroyList.List^[AIndex]);
    Exit;
  end;
  Result := nil;
end;

{ 0x62B77C }
function TXDelayDestroyListBehaviour.Sub_0062B77C: Integer;
begin
  Result := FDestroyList.Count;
end;

{ Resolves a TLF animation object (0x621F24, 0x62282C and the children variant): a named child of the owner, the
  owner itself, by unique id, or by player and custom name. }
function XBehavioursFindTLFObject(AOwner: TXGameObject; AIsChild: Boolean; AUID: Integer;
  const ACustomName, APlayerName: AnsiString): TXGameObject;
begin
  Result := nil;
  if (ACustomName <> '') and AIsChild then
    Result := TXGameObject(AOwner.Sub_007CCD38(ACustomName, True))
  else if SameText(ACustomName, AOwner.Sub_007C7D48) then
    Result := AOwner
  else if AUID > 0 then
    Result := TXGameObject(TXProject(GProject).GetSpacePartition.Sub_00828528(AUID))
  else if ACustomName <> '' then
    Result := TXGameObject(TXProject(GProject).FPlayers.Sub_0078F998(APlayerName, ACustomName));
end;

initialization
  { 0x62B960 }
  RegisterOSWCollectionItemClass(TXRayCastBehaviour);
  RegisterOSWCollectionItemClass(TXRotationBehaviour);
  RegisterOSWCollectionItemClass(TXTiltBehaviour);
  RegisterOSWCollectionItemClass(TXProgressChildrenBehaviour);
  RegisterOSWCollectionItemClass(TXPhysicalFallBehaviour);
  RegisterOSWCollectionItemClass(TXTurnObjectBehaviour);
  RegisterOSWCollectionItemClass(TXTLFAnimationBehaviour);
  RegisterOSWCollectionItemClass(TXThrowBehaviour);
  RegisterOSWCollectionItemClass(TXTLFAnimationChildrenBehaviour);
  RegisterOSWCollectionItemClass(TXRollBehaviour);
  RegisterOSWCollectionItemClass(TXThrowUpBehaviour);
  RegisterOSWCollectionItemClass(TXProgressStateMachineBehaviour);
  RegisterOSWCollectionItemClass(TXMiniMapPrimitiveBehaviour);
  RegisterOSWCollectionItemClass(TXConditionMachineBehaviour);
  RegisterOSWCollectionItemClass(TXMoveRotateWaveBehaviour);
  RegisterOSWCollectionItemClass(TXDecalTransformBehaviour);
  RegisterOSWCollectionItemClass(TXDecalChildrenBehaviour);
  RegisterOSWCollectionItemClass(TXDelayDestroyBehaviour);
  RegisterOSWCollectionItemClass(TXDelayDestroyListBehaviour);

finalization
  { 0x62B784 }
  UnregisterOSWCollectionItemClass(TXRayCastBehaviour);
  UnregisterOSWCollectionItemClass(TXRotationBehaviour);
  UnregisterOSWCollectionItemClass(TXTiltBehaviour);
  UnregisterOSWCollectionItemClass(TXProgressChildrenBehaviour);
  UnregisterOSWCollectionItemClass(TXPhysicalFallBehaviour);
  UnregisterOSWCollectionItemClass(TXTurnObjectBehaviour);
  UnregisterOSWCollectionItemClass(TXTLFAnimationBehaviour);
  UnregisterOSWCollectionItemClass(TXThrowBehaviour);
  UnregisterOSWCollectionItemClass(TXTLFAnimationChildrenBehaviour);
  UnregisterOSWCollectionItemClass(TXRollBehaviour);
  UnregisterOSWCollectionItemClass(TXThrowUpBehaviour);
  UnregisterOSWCollectionItemClass(TXProgressStateMachineBehaviour);
  UnregisterOSWCollectionItemClass(TXMiniMapPrimitiveBehaviour);
  UnregisterOSWCollectionItemClass(TXConditionMachineBehaviour);
  UnregisterOSWCollectionItemClass(TXMoveRotateWaveBehaviour);
  UnregisterOSWCollectionItemClass(TXDecalTransformBehaviour);
  UnregisterOSWCollectionItemClass(TXDecalChildrenBehaviour);
  UnregisterOSWCollectionItemClass(TXDelayDestroyBehaviour);
  UnregisterOSWCollectionItemClass(TXDelayDestroyListBehaviour);

end.
