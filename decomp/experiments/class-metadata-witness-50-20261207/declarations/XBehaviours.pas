unit XBehaviours;

{ Declarations of the native unit XBehaviours (RTTI unit name): behaviours whose own fields are evidenced by the
  game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the names are the value names the class's own XML value reader passes for each field, the types those
  of the filer and value-reader calls). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWVectorTypes, OSWPersistentClasses;

type
  TXPoolBehaviour = class(TOSWBehaviour)
  private
    FTimeOut: Single;
    FPlayerRace: String;
    FPlayerName: String;
  end;

  TXThrowUpBehaviour = class(TOSWBehaviour)
  private
    FVelocity: TAffineVector;
    FGravity: TAffineVector;
    FTime: Single;
    FSpeedFactor: Single;
  end;

  TXDelayDestroyBehaviour = class(TOSWBehaviour)
  private
    FDelayTime: Single;
  end;

type
  TXTurnObjectBehaviour = class(TOSWBehaviour)
  private
    FTurnAngle: Single;
    FCurrentAngle: Single;
    FTimeInterval: Single;
    FEnabled: Boolean;
    procedure dep_0062183C(Value: Boolean);
  published
    property TurnAngle: Single read FTurnAngle write FTurnAngle;
    property CurrentAngle: Single read FCurrentAngle write FCurrentAngle;
    property TimeInterval: Single read FTimeInterval write FTimeInterval;
    property Enabled: Boolean read FEnabled write dep_0062183C;
  end;

type
  { Sixth route (class-metadata-witness-6): behaviours holding a list of game objects. The list is the OSW fork's
    TPersistentObjectList that the installed constructor creates (seventh route: its real class; the sixth route
    declared it with its nearest declarable ancestor,
    owner decision B2); the Boolean's name is the value name the class's own XML value reader (slot 26) passes for it,
    the list's name the reader's sub-command name. }
  TXProgressChildrenBehaviour = class(TOSWBehaviour)
  private
    FFullProgress: Boolean;
    FProgressObjects: TPersistentObjectList;
  end;

  TXDecalChildrenBehaviour = class(TOSWBehaviour)
  private
    FDecals: TPersistentObjectList;
    FDoCleanOnDestroy: Boolean;
  end;

  TXDelayDestroyListBehaviour = class(TOSWBehaviour)
  private
    FDestroyList: TPersistentObjectList;
    FCleanOnDestroy: Boolean;
  end;

  { Eighth route (class-metadata-witness-8): fields named by the game's value-name strings (the XML value reader
    of the class); published properties from the RTTI with setters bound to installed bodies. Methods are
    outside this description. }
  { TXRotationBehaviour: the mode enumeration is named by the game's value-name table 0x8FA310 (rbmNone ..
    rbmToPosition; no TypeInfo); the two object fields are typed with their nearest declarable ancestor (B2). }
  TXRotationBehaviourMode = (rbmNone, rbmLoop, rbmToDirection, rbmToPosition);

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
    FTargetObject: TOSWBaseSceneObject;
    FReachedEvent: String;
    FReachedObject: TOSWBaseSceneObject;
    FReachedEpsilon: Single;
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
    procedure dep_0062064C(Value: Single);
    procedure dep_00620640(Value: Boolean);
  published
    property Speed: Single read FSpeed write FSpeed;
    property Deceleration: Single read FDeceleration write FDeceleration;
    property VSpeed: Single read FVSpeed write FVSpeed;
    property VSpeedSign: Integer read FVSpeedSign write FVSpeedSign;
    property VDeceleration: Single read FVDeceleration write FVDeceleration;
    property Height: Single read FHeight write FHeight;
    property HSign: Integer read FHSign write FHSign;
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property ProgressDeltaTime: Single read FProgressDeltaTime write dep_0062064C;
    property Gravity: Single read FGravity write FGravity;
    property EnergyLoss: Single read FEnergyLoss write FEnergyLoss;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property Rotate: Boolean read FRotate write FRotate;
    property Enabled: Boolean read FEnabled write dep_00620640;
    property FreeWhenDone: Boolean read FFreeWhenDone write FFreeWhenDone;
  end;

  { TXThrowBehaviour: fields named by the value-name strings of its XML value reader; published properties from
    the RTTI. }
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

type
  { Eighteenth route (class-metadata-witness-18): data classes whose fields only the installed code of their unit (or
    of the class that owns them) touches; names from the property / XML attribute literals that code uses with each
    field, else descriptive after its role (declarations.json: name_evidence); undeclared class types as their
    nearest declarable ancestor (B2, the real class in the field comment). }
  TXRayCastBehaviourWheel = class(TObject)
  private
    FPosition: TAffineVector;                    { 04 }
    FAbsolutePosition: TAffineVector;            { 10 }
    FMin: Single;                                { 1C }
    FMax: Single;                                { 20 }
    FStiffness: Single;                          { 24 }
  end;

  TXRayCastBehaviourAxis = class(TObject)
  private
    FOwner: TOSWBehaviour;                       { 04 TXRayCastBehaviour }
    FDir: TAffineVector;                         { 08 }
    FWheelLeft: TXRayCastBehaviourWheel;         { 14 }
    FWheelRight: TXRayCastBehaviourWheel;        { 18 }
  end;

type
  { Eighteenth route (class-metadata-witness-18), second batch: data classes whose fields only the installed code of
    their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
    its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
    real class in the field comment). }
  TXDecalChild = class(TObject)
  private
    FDecal: TOSWCustomSceneObject;               { 04 TXDecal }
    FPosition: TAffineVector;                    { 08 }
  end;

  { Fiftieth route: the roll behaviour (descriptive names). }
  TXRollBehaviour = class(TOSWBehaviour)
  private
    FSpeed: Single;                              { 0C }
    FAxis: TAffineVector;                        { 10 }
    FUpAxis: TAffineVector;                      { 1C }
    FStartDirection: TAffineVector;              { 28 }
    FEnabled: Boolean;                           { 34 }
    FAngle: Single;                              { 38 }
  end;

  { Fiftieth route: the mini-map primitive behaviour (descriptive names). }
  TXMiniMapPrimitiveBehaviour = class(TOSWBehaviour)
  private
    FVisible: Boolean;                           { 0C }
    FShowOnMiniMap: Boolean;                     { 0D }
    FSize: Integer;                              { 10 }
    FPrimitiveIndex: Integer;                    { 14 }
    FPrimitiveID: Integer;                       { 18 }
    FTime: Single;                               { 1C }
    FLastTime: Double;                           { 20 }
    FBlink: Boolean;                             { 28 }
    FBlinking: Boolean;                          { 29 }
    FColor: TAffineVector;                       { 2C }
    FIsGameObject: Boolean;                      { 38 }
  end;

  { Fiftieth route: the state machine progress behaviour (descriptive names). }
  TXProgressStateMachineBehaviour = class(TOSWBehaviour)
  private
    FStateMachine: TObject;                      { 0C }
    FState: Integer;                             { 10 }
    FInterval: Integer;                          { 14 }
    FTime: Single;                               { 18 }
    FEnabled: Boolean;                           { 1C }
    FActive: Boolean;                            { 1D }
    FLastTime: Double;                           { 20 }
  end;

  TXConditionMachineBehaviour = class;

  { Fiftieth route: the list of condition behaviour nodes (descriptive names). }
  TXCondBehavList = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TXConditionMachineBehaviour;         { 08 }
  end;

  { Fiftieth route: a node of the condition behaviour tree (descriptive names). }
  TXCondBehavNode = class(TObject)
  private
    FSelector1: Byte;                            { 04 }
    FSelector2: Byte;                            { 05 }
    FSelector3: Byte;                            { 06 }
    FSelector4: Byte;                            { 07 }
    FSelector5: Byte;                            { 08 }
    FSelector6: Byte;                            { 09 }
    FName: String;                               { 0C }
    FIndex: Integer;                             { 10 }
    FFirstValue: Pointer;                        { 14 }
    FSecondValue: Pointer;                       { 18 }
    FEnabled: Boolean;                           { 1C }
    FValue: String;                              { 20 }
    FParentList: TXCondBehavList;                { 24 }
    FChildren: TXCondBehavList;                  { 28 }
  end;

  { Fiftieth route: the condition machine behaviour (names of its SetProperty literals, else descriptive). }
  TXConditionMachineBehaviour = class(TOSWBehaviour)
  private
    FStateMachine: TObject;                      { 0C TXStateMachine }
    FStateIndex: Integer;                        { 10 }
    FInterval: Integer;                          { 14 }
    FTime: Single;                               { 18 }
    FEnabled: Boolean;                           { 1C }
    FConditions: TXCondBehavList;                { 20 }
    FLastTime: Double;                           { 28 }
  end;

implementation

procedure TXTurnObjectBehaviour.dep_0062183C(Value: Boolean); begin end;

procedure TXPhysicalFallBehaviour.dep_0062064C(Value: Single); begin end;
procedure TXPhysicalFallBehaviour.dep_00620640(Value: Boolean); begin end;

end.
