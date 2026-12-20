unit XBehaviours;

interface

uses OSWObjects, XDecal, OSWCollection, Classes, SysUtils, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWScene,
  OSWGeometry, OSWMovement, OSWSerializer, XGameObject, XProject, XMiniMap, XMMPrimitives, XStateMachine;

type
  TXRotationBehaviourMode = (rbmNone, rbmLoop, rbmToDirection, rbmToPosition, rbmTargetObject); // @size $01
  TXCondBehavEval = (cbeAlways, cbeEvaluateStack, cbeEvaluateSTO); // @size $01
  TXCondBehavType = (cbtInteger, cbtFloat, cbtBoolean, cbtString); // @size $01
  TXCondBehavComp = (cbcEqual, cbcLequal, cbcGequal, cbcLess, cbcGreater, cbcNotequal); // @size $01
  TXCondBehavNeg = (cbnPositive, cbnNegative); // @size $01
  TXCondBehavLog = (cblAnd, cblOr); // @size $01
  TXWaveSinCos = (wscNone, wscSin, wscCos); // @size $01
  TXMovementPathPosition = (mppNone, mppUse, mppTranslate); // @size $01
  TXMovementPathScale = (mpsNone, mpsUse, mpsScale); // @size $01
  TXMovementPathRotate = (mprNone, mprUse, mprAdd); // @size $01
  TXCondBehavList = class;
  TXConditionMachineBehaviour = class;
  TXRayCastBehaviour = class;

  TXPoolBehaviour = class(TOSWBehaviour) // @size $18
  protected
    FTimeOut: Single; // @offset $0C
    FPlayerRace: AnsiString; // @offset $10
    FPlayerName: AnsiString; // @offset $14
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6141A0 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $613C1C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $613C58 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $613D98 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $613DC4 @slot $24
    class function UniqueItem: Boolean; override; // @addr $613DF0 @slot $2C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $613DF4 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $613E2C @slot $44
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $613ED4 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $613F10 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $613F84 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61408C @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $613D54
    constructor Create(AOwner: TOSWCollection); override; // @addr $613CE0
    property TimeOut: Single read FTimeOut write FTimeOut;
  end;

  TXRayCastBehaviourWheel = class(TObject) // @size $28
  public
    FPosition: TAffineVector; // @offset $04
    FWorldPosition: TAffineVector; // @offset $10
    FMin: Single; // @offset $1C
    FMax: Single; // @offset $20
    FStiffness: Single; // @offset $24
    procedure Assign(Source: TXRayCastBehaviourWheel); // @addr $614430
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $6142E4
    procedure ReadFromFiler(Reader: TReader); // @addr $61445C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $6143A0
    procedure WriteToFiler(Writer: TWriter); // @addr $614498
  end;

  TXRayCastBehaviourAxis = class(TObject) // @size $1C
  public
    procedure ProcessAxis(const ProgressTime: TProgressTimes); // @addr $614578
  public
    FOwner: TXRayCastBehaviour; // @offset $04
    FDirection: TAffineVector; // @offset $08
    FWheelLeft: TXRayCastBehaviourWheel; // @offset $14
    FWheelRight: TXRayCastBehaviourWheel; // @offset $18
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $614628
    procedure ReadFromFiler(Reader: TReader); // @addr $614730
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $614690
    procedure WriteToFiler(Writer: TWriter); // @addr $614750
    procedure Assign(Source: TXRayCastBehaviourAxis); // @addr $6146F8
    constructor Create(AOwner: TXRayCastBehaviour); virtual; // @addr $6144D0 @slot $00
    destructor Destroy; override; // @addr $614540
  published
    property WheelLeft: TXRayCastBehaviourWheel read FWheelLeft;
    property WheelRight: TXRayCastBehaviourWheel read FWheelRight;
  end;

  TXProgressChildrenBehaviour = class(TOSWBehaviour) // @size $14
  protected
    FFullProgress: Boolean; // @offset $0C
    FObjects: TPersistentObjectList; // @offset $10
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $614F44 @slot $34
    function AddPO(Item: TXGameObject): Integer; // @addr $614EA0
    procedure DeletePO(Index: Integer); // @addr $614EAC
    function RemovePO(Item: TXGameObject): Integer; // @addr $614EB8
    procedure ClearPO; // @addr $614EC4
    function CountPO: Integer; // @addr $614ED0
    function IndexOfPO(Item: TXGameObject): Integer; // @addr $614ED8
    function GetPO(Index: Integer): TXGameObject; // @addr $6148CC
    procedure WriteToFiler(Writer: TWriter); override; // @addr $614770 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $614818 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $6149A0 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $6149E4 @slot $20
    class function UniqueItem: Boolean; override; // @addr $614A1C @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $614A20 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $614A58 @slot $3C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $614B0C @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $614B48 @slot $54
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $614BAC @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $614D10 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6148F0
    destructor Destroy; override; // @addr $614938
    procedure Assign(Source: TPersistent); override; // @addr $614968
    property FullProgress: Boolean read FFullProgress write FFullProgress;
  end;

  TXMiniMapPrimitiveBehaviour = class(TOSWBehaviour) // @size $3C
  protected
    FEnabled: Boolean; // @offset $0C
    FAutoDestroy: Boolean; // @offset $0D
    FInterval: Integer; // @offset $10
    FPrimitiveHandle: Integer; // @offset $14
    FPrimitiveIndex: Integer; // @offset $18
    FDeltaTime: Single; // @offset $1C
    FProgressLastTime: Double; // @offset $20
    FUpdateDirection: Boolean; // @offset $28
    FUseCustomDir: Boolean; // @offset $29
    FCustomDir: TAffineVector; // @offset $2C
    FOwnerIsGameObject: Boolean; // @offset $38
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $615E84 @slot $34
    {$IFDEF FPC}
    function TryDoProgressThreadSafe(const ProgressTime: TProgressTimes; TimeFactor: Single): Boolean;
    {$ENDIF}
    procedure SetPrimitiveIndex(Value: Integer); // @addr $615150
    function GetMMPrimitiveItemName: AnsiString; // @addr $615218
    procedure SetMMPrimitiveItemName(const Value: AnsiString); // @addr $615270
    procedure ReleasePrimitive; // @addr $6152A4
    function GetOrCreatePrimitive: TXPrimitive; overload; // @addr $61535C
    function GetOrCreatePrimitive(const Value: AnsiString): TXPrimitive; overload; // @addr $6152D8 @identity GetOrCreateNamedPrimitive
    function GetPrimitive: TXPrimitive; // @addr $6150DC
    function GetMMPrimitiveItem: TXMMPrimitiveItem; // @unbound
    procedure SetMMPrimitiveItem(Value: TXMMPrimitiveItem); // @addr $6151E4
    procedure DoTransform(CreateMissing: Boolean); // @addr $615DE0
    class function FriendlyName: AnsiString; override; // @addr $61550C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $615544 @slot $24
    class function UniqueItem: Boolean; override; // @addr $615588 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $61558C @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $615640 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6156A8 @slot $44
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $615808 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $615864 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $615918 @slot $54
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $61597C @slot $5C
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $6159E8 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $615A34 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $615C08 @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $61546C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6153AC
    destructor Destroy; override; // @addr $615440
    procedure WriteToFiler(Writer: TWriter); override; // @addr $614F90 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $615034 @slot $14
  end;

  TXCondBehavNode = class(TObject) // @size $2C
  public
    FCondEval: TXCondBehavEval; // @offset $04
    FCondTyp: TXCondBehavType; // @offset $05
    FCondComp: TXCondBehavComp; // @offset $06
    FCondNeg: TXCondBehavNeg; // @offset $07
    FCondLogNext: TXCondBehavLog; // @offset $08
    FCondLogChildren: TXCondBehavLog; // @offset $09
    FStackKey: AnsiString; // @offset $0C
    FStackInd: Integer; // @offset $10
    FValInt: Integer; // @offset $14
    FValFloat: Single; // @offset $18
    FValBool: Boolean; // @offset $1C
    FValStr: AnsiString; // @offset $20
    FOwnerList: TXCondBehavList; // @offset $24
    FChildren: TXCondBehavList; // @offset $28
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); // @addr $6162C8
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); // @addr $616308
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); // @addr $616378
    procedure SetStringProperty(const Key: AnsiString; const Value: AnsiString); // @addr $6163C0
    function GetBoolProperty(const Key: AnsiString): Boolean; // @addr $6165BC
    function GetIntProperty(const Key: AnsiString): Integer; // @addr $6165F8
    function GetFloatProperty(const Key: AnsiString): Single; // @addr $61665C
    function GetStringProperty(const Key: AnsiString): AnsiString; // @addr $6166A4
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $616BC0
    procedure WriteToFiler(Writer: TWriter); // @addr $615F04
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $616878
    procedure ReadFromFiler(Reader: TReader); // @addr $615FB0
    function GetGameObject: TXGameObject; // @addr $6160B0
    function GetStateMachine: TXStateMachine; // @addr $6160C4
    constructor Create(AOwner: TXCondBehavList); // @addr $616188
    destructor Destroy; override; // @addr $61622C
    procedure Assign(Source: TXCondBehavNode); // @addr $61625C
    procedure SetStackKey(const Value: AnsiString); // @addr $6160D8
    procedure SetStackInd(Value: Integer); // @addr $616118
    function Evaluate: Boolean; // @addr $616DD8
  end;

  TXCondBehavList = class(TObject) // @size $0C
  public
    FItems: TPersistentObjectList; // @offset $04
    FOwner: TXConditionMachineBehaviour; // @offset $08
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); // @addr $617434
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); // @addr $6174CC
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); // @addr $61758C
    procedure SetStringProperty(const Key: AnsiString; const Value: AnsiString); // @addr $617628
    function GetBoolProperty(const Key: AnsiString): Boolean; // @addr $617894
    function GetIntProperty(const Key: AnsiString): Integer; // @addr $617930
    function GetFloatProperty(const Key: AnsiString): Single; // @addr $6179F4
    function GetStringProperty(const Key: AnsiString): AnsiString; // @addr $617AA0
    procedure GetOrCreateIndex(var Index: Integer); // @addr $617404
    function Get(Index: Integer): TXCondBehavNode; // @addr $617E14
    function Add: TXCondBehavNode; // @addr $617E38
    procedure Delete(Index: Integer); // @addr $617E5C
    procedure Clear; // @addr $617E74
    function Remove(Item: TXCondBehavNode): Integer; // @unbound
    function IndexOf(Item: TXCondBehavNode): Integer; // @unbound
    function Count: Integer; // @addr $617E80
    function Evaluate: Boolean; // @addr $617D90
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $617D30
    procedure WriteToFiler(Writer: TWriter); // @addr $6172A4
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $617CDC
    procedure ReadFromFiler(Reader: TReader); // @addr $6172E8
    function GetGameObject: TXGameObject; // @addr $61731C
    function GetStateMachine: TXStateMachine; // @addr $617330
    constructor Create(AOwner: TXConditionMachineBehaviour); // @addr $617344
    destructor Destroy; override; // @addr $617384
    procedure Assign(Source: TXCondBehavList); // @addr $6173B8
  end;

  TXConditionMachineBehaviour = class(TOSWBehaviour) // @size $30
  protected
    FStateMachine: TXStateMachine; // @offset $0C
    FStateIndex: Integer; // @offset $10
    FInterval: Integer; // @offset $14
    FDeltaTime: Single; // @offset $18
    FEnabled: Boolean; // @offset $1C
    FConditions: TXCondBehavList; // @offset $20
    FProgressLastTime: Double; // @offset $28
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6189A8 @slot $34
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $618238 @slot $3C
    function GetGameObject: TXGameObject; // @addr $618024
    function GetStateName: AnsiString; // @addr $617FCC
    procedure SetStateName(const Value: AnsiString); // @addr $617FFC
    function Evaluate: Boolean; // @addr $61899C
    procedure SetCustomMachine(Machine: TXStateMachine); // @unbound
    function GetStateMachine: TXStateMachine; // @addr $61804C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $617E88 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $617F2C @slot $14
    class function FriendlyName: AnsiString; override; // @addr $618178 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $6181B0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $6181F4 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6181F8 @slot $38
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $618314 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $618394 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $618418 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $618480 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $618540 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6185C0 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $618608 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6187C0 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $618080
    destructor Destroy; override; // @addr $6180EC
    procedure Assign(Source: TPersistent); override; // @addr $61811C
  end;

  TXProgressStateMachineBehaviour = class(TOSWBehaviour) // @size $28
  protected
    FStateMachine: TXStateMachine; // @offset $0C
    FStateIndex: Integer; // @offset $10
    FInterval: Integer; // @offset $14
    FDeltaTime: Single; // @offset $18
    FStatic: Boolean; // @offset $1C
    FEnabled: Boolean; // @offset $1D
    FProgressLastTime: Double; // @offset $20
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6195DC @slot $34
    class function FriendlyName: AnsiString; override; // @addr $618E24 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $618E60 @slot $24
    class function UniqueItem: Boolean; override; // @addr $618EA8 @slot $2C
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $618F08 @slot $3C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6190CC @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $619124 @slot $54
    constructor Create(AOwner: TOSWCollection); override; // @addr $618D38
    procedure ReleaseStateMachine; // @addr $618C00
    procedure SetStateMachineAsStatic(Machine: TXStateMachine); // @addr $618C1C
    procedure SetStateMachineAsDynamic(Machine: TXStateMachine); // @addr $618C34
    destructor Destroy; override; // @addr $618D90
    procedure Assign(Source: TPersistent); override; // @addr $618DBC
    function GetStateName: AnsiString; // @addr $618C64
    procedure SetStateName(const Value: AnsiString); // @addr $618CA8
    procedure SetStatic(Value: Boolean); // @addr $618CC8
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $618EAC @slot $38
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6191B0 @slot $5C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $618A88 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $618B24 @slot $14
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $619290 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $619454 @slot $6C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $618FB8 @slot $44
    property Interval: Integer read FInterval write FInterval;
    property Enabled: Boolean read FEnabled write FEnabled;
  end;

  TXRayCastBehaviourFunction = procedure(const x, y: Single; var z: Single) of object;
  TXRayCastBehaviour = class(TOSWBehaviour) // @size $20
  protected
    FAxis1: TXRayCastBehaviourAxis; // @offset $0C
    FAxis2: TXRayCastBehaviourAxis; // @offset $10
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $619768 @slot $34
  public
    FOnTerrainHeight: TXRayCastBehaviourFunction; // @offset $18
    class function FriendlyDescription: AnsiString; override; // @addr $6198C0 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $619900 @slot $20
    class function UniqueItem: Boolean; override; // @addr $61992C @slot $2C
    procedure ReadFromFiler(Reader: TReader); override; // @addr $619930 @slot $14
    procedure WriteToFiler(Writer: TWriter); override; // @addr $619960 @slot $10
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $619990 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $619A5C @slot $6C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $619B58 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $619E4C @slot $44
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $619EBC @slot $4C
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $61A068 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $61A360 @slot $5C
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $61A3A0 @slot $64
    procedure Assign(Source: TPersistent); override; // @addr $619728
    constructor Create(AOwner: TOSWCollection); override; // @addr $619698
    destructor Destroy; override; // @addr $6196F0
  end;

  TXMoveRotateWaveBehaviour = class(TOSWMovement) // @size $7C
  protected
    FPitchAngle: Single; // @offset $30
    FRollAngle: Single; // @offset $34
    FTurnAngle: Single; // @offset $38
    FWavingAmpX: Single; // @offset $3C
    FWavingAmpY: Single; // @offset $40
    FWavingAmpZ: Single; // @offset $44
    FWavingFreqX: Single; // @offset $48
    FWavingFreqY: Single; // @offset $4C
    FWavingFreqZ: Single; // @offset $50
    FWaveTimeX: Single; // @offset $54
    FWaveTimeY: Single; // @offset $58
    FWaveTimeZ: Single; // @offset $5C
    FWaveSinCosX: TXWaveSinCos; // @offset $60
    FWaveSinCosY: TXWaveSinCos; // @offset $61
    FWaveSinCosZ: TXWaveSinCos; // @offset $62
    FEnabled: Boolean; // @offset $63
    FForceMatrixOnDestroy: Boolean; // @offset $64
    FOnStatePathTravelStart: AnsiString; // @offset $68
    FOnStatePathTravelStop: AnsiString; // @offset $6C
    FOnStateAllPathTravelledOver: AnsiString; // @offset $70
    FMovementPathPosition: TXMovementPathPosition; // @offset $74
    FMovementPathScale: TXMovementPathScale; // @offset $75
    FMovementPathRotate: TXMovementPathRotate; // @offset $76
    FOffsetTime: Single; // @offset $78
  public
    destructor Destroy; override; // @addr $61A99C
    constructor Create(AOwner: TOSWCollection); override; // @addr $61A8D0 @slot $1C
    procedure DoAllPathTravelledOver(Sender: TObject); // @addr $61A8A8
    procedure DoPathTravelStop(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean); // @addr $61A87C
    procedure DoPathTravelStart(Sender: TObject; Path: TOSWMovementPath); // @addr $61A854
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $61D878 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $61A594 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $61A6C0 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $61AAC8 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $61AAFC @slot $24
    class function UniqueItem: Boolean; override; // @addr $61AB34 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $61AB38 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $61ACAC @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $61AD88 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $61B364 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $61B8BC @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $61BA78 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $61BD2C @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $61C2AC @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61C5F4 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61D08C @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $61A9FC
  end;

  TXRotationBehaviour = class(TOSWBehaviour) // @size $5C
  protected
    FSpeed: Single; // @offset $0C
    FUpVector: TAffineVector; // @offset $10
    FDirVector: TAffineVector; // @offset $1C
    FLeftAngle: Single; // @offset $28
    FRightAngle: Single; // @offset $2C
    FTargetMode: TXRotationBehaviourMode; // @offset $30
    FTargetDir: TAffineVector; // @offset $34
    FTargetPos: TAffineVector; // @offset $40
    FTargetObj: TXGameObject; // @offset $4C
    FReachedEvent: AnsiString; // @offset $50
    FReachedObj: TXGameObject; // @offset $54
    FReachedEpsilon: Single; // @offset $58
  public
    function GetVirtualDirection: TAffineVector; // @addr $61DCB4 @ida "void __usercall $name(TXRotationBehaviour *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $61DD68 @slot $34
    class function FriendlyDescription: AnsiString; override; // @addr $61E158 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $61E188 @slot $20
    class function UniqueItem: Boolean; override; // @addr $61EB40 @slot $2C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $61EED8 @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $61EEDC @slot $58
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $61EF20 @slot $54
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $61F000 @slot $38
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $61F004 @slot $40
    procedure Assign(Source: TPersistent); override; // @addr $61DC2C
    destructor Destroy; override; // @addr $61DC04
    constructor Create(AOwner: TOSWCollection); override; // @addr $61DB88
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $61F044 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $61F0BC @slot $44
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $61EF80 @slot $5C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $61ED34 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $61EB44 @slot $14
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61E70C @slot $6C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61E1B8 @slot $68
  end;

  TXTiltBehaviour = class(TOSWBehaviour) // @size $54
  protected
    FDeltaTime: Single; // @offset $0C
    FProgressTime: Single; // @offset $10
    FMaxAngle: Single; // @offset $14
    FTiltKoef: Single; // @offset $18
    FPreviousDirection: TAffineVector; // @offset $1C
    FReachHeight: Boolean; // @offset $28
    FHeight: Single; // @offset $2C
    FReachHeightSpeed: Single; // @offset $30
    FLeftBorder: TAffineVector; // @offset $34
    FRightBorder: TAffineVector; // @offset $40
    FCalculatedBorders: Boolean; // @offset $4C
    FSpeedDir: Integer; // @offset $50
  public
    procedure Assign(Source: TPersistent); override; // @addr $61F38C @slot $08
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $61FF48 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $61F170 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $61F214 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $61F420 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $61F44C @slot $20
    class function UniqueItem: Boolean; override; // @addr $61F470 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $61F474 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $61F4DC @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $61F510 @slot $40
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $61F630 @slot $4C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $61F6EC @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $61F75C @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $61F7C4 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $61F7FC @slot $58
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $61F920 @slot $64
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $61F9EC @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61FA2C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $61FCD4 @slot $6C
    destructor Destroy; override; // @addr $61F364
    constructor Create(AOwner: TOSWCollection); override; // @addr $61F2BC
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

  TXPhysicalFallBehaviour = class(TOSWBehaviour) // @size $50
  protected
    FSpeed: Single; // @offset $0C
    FDeceleration: Single; // @offset $10
    FVSpeed: Single; // @offset $14
    FVSpeedSign: Integer; // @offset $18
    FVDeceleration: Single; // @offset $1C
    FHeight: Single; // @offset $20
    FHSign: Integer; // @offset $24
    FDirection: TAffineVector; // @offset $28
    FDeltaTime: Single; // @offset $34
    FProgressDeltaTime: Single; // @offset $38
    FGravity: Single; // @offset $3C
    FEnergyLoss: Single; // @offset $40
    FRotationSpeed: Single; // @offset $44
    FRotate: Boolean; // @offset $48
    FEnabled: Boolean; // @offset $49
    FFreeWhenDone: Boolean; // @offset $4A
    FRadius: Single; // @offset $4C
  public
    procedure Reset; override; // @addr $620554 @slot $70
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6212B8 @slot $34
    procedure SetEnabled(Value: Boolean); // @addr $620640
    procedure SetProgressDeltaTime(Value: Single); // @addr $62064C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $62025C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $620310 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $6205DC @slot $24
    class function FriendlyName: AnsiString; override; // @addr $620610 @slot $20
    class function UniqueItem: Boolean; override; // @addr $62063C @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $620660 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6206E8 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $620744 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $62091C @slot $44
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $62098C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6209DC @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $620A60 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $620ABC @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $620C94 @slot $5C
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $620CD4 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $620D38 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $620FFC @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $6204BC
    destructor Destroy; override; // @addr $620494
    constructor Create(AOwner: TOSWCollection); override; // @addr $6203CC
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

  TXTurnObjectBehaviour = class(TOSWBehaviour) // @size $1C
  protected
    FTurnAngle: Single; // @offset $0C
    FCurrentAngle: Single; // @offset $10
    FTimeInterval: Single; // @offset $14
    FEnabled: Boolean; // @offset $18
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $621D00 @slot $34
    procedure SetEnabled(Value: Boolean); // @addr $62183C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $62169C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $6216E0 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $6217DC @slot $24
    class function FriendlyName: AnsiString; override; // @addr $621810 @slot $20
    class function UniqueItem: Boolean; override; // @addr $621838 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $621848 @slot $38
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $621880 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $62191C @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $62198C @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6219C0 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $621A60 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $621AA0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $621BC0 @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $621798
    destructor Destroy; override; // @addr $621770
    constructor Create(AOwner: TOSWCollection); override; // @addr $621724
  published
    property TurnAngle: Single read FTurnAngle write FTurnAngle;
    property CurrentAngle: Single read FCurrentAngle write FCurrentAngle;
    property TimeInterval: Single read FTimeInterval write FTimeInterval;
    property Enabled: Boolean read FEnabled write SetEnabled;
  end;

  TXTLFAnimationBehaviour = class(TOSWBehaviour) // @size $1C
  protected
    FObjects: TPersistentObjectList; // @offset $0C
    FMatrices: TMatrixList; // @offset $10
    FTLFObject: TXGameObject; // @offset $14
    FLastFrame: Integer; // @offset $18
  public
    function GetObject(Index: Integer): TXGameObject; // @addr $622818
    function GetCount: Integer; // @addr $622824
    procedure AddObject(Item: TXGameObject); // @addr $622194
    procedure RemoveObject(Item: TXGameObject); // @addr $6221C8
    procedure DeleteObject(Index: Integer); // @addr $6221FC
    procedure RemoveAndDestroyObject(Item: TXGameObject); // @addr $62224C
    procedure DeleteAndDestroyObject(Index: Integer); // @addr $62228C
    procedure ClearObjects; // @addr $622230
    procedure CleanObjects; // @addr $6222D0
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $6223E4 @slot $34
    procedure Assign(Source: TPersistent); override; // @addr $6222EC @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $621DC4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $621F24 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $622534 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $622568 @slot $20
    class function UniqueItem: Boolean; override; // @addr $62259C @slot $2C
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $6225A0 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $62272C @slot $44
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $62279C @slot $54
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6227D8 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $62282C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $622C00 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $622338
    destructor Destroy; override; // @addr $6223AC
  published
    property TLFObject: TXGameObject read FTLFObject write FTLFObject;
  end;

  TXThrowBehaviour = class(TXPhysicalFallBehaviour) // @size $7C
  protected
    FHSpeed: Single; // @offset $50
    FHDeceleration: Single; // @offset $54
    FIsThrown: Boolean; // @offset $58
    FFallen: Boolean; // @offset $59
    FRotateToTangent: Boolean; // @offset $5A
    FTargetPosition: TAffineVector; // @offset $5C
    FOnTerrainCollideEvent: AnsiString; // @offset $68
    FOnStopEvent: AnsiString; // @offset $6C
    FOnceEnergyLoss: Single; // @offset $70
    FDecFactor: Single; // @offset $74
    FRayCastWater: Boolean; // @offset $78
  public
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $6238D8 @slot $60
    procedure Reset; override; // @addr $6231D4 @slot $70
    procedure WriteToFiler(Writer: TWriter); override; // @addr $622F2C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $622FC0 @slot $14
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $624480 @slot $34
    procedure GetDirectionBySpeedAndTrgPos; // @addr $62404C
    procedure SetupSpeedByDirection; // @addr $62415C
    function CalcSpeedByDirAndTrgPos: Boolean; // @addr $6241E8
    function CalcDirByHSpeedAndTrgPos: Boolean; // @addr $624398
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $623220 @slot $40
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $62334C @slot $38
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $62340C @slot $4C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6234A4 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6235E0 @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $623714 @slot $58
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $62397C @slot $64
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $623A1C @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $623AA0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $623D2C @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $623154
    destructor Destroy; override; // @addr $62312C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6230A8
  published
    property HSpeed: Single read FHSpeed write FHSpeed;
    property HDeceleration: Single read FHDeceleration write FHDeceleration;
    property IsThrown: Boolean read FIsThrown write FIsThrown;
    property Fallen: Boolean read FFallen write FFallen;
    property RotateToTangent: Boolean read FRotateToTangent write FRotateToTangent;
    property DecFactor: Single read FDecFactor write FDecFactor;
    property RayCastWater: Boolean read FRayCastWater write FRayCastWater;
  end;

  TXTLFAnimationChildrenBehaviour = class(TOSWBehaviour) // @size $1C
  protected
    FObjects: TPersistentObjectList; // @offset $0C
    FMatrices: TMatrixList; // @offset $10
    FTLFObject: TXGameObject; // @offset $14
    FLastFrame: Integer; // @offset $18
  public
    function GetObject(Index: Integer): TXGameObject; // @addr $6256E0
    function GetCount: Integer; // @addr $6256EC
    procedure AddObject(Item: TXGameObject); // @addr $62504C
    procedure RemoveObject(Item: TXGameObject); // @addr $625080
    procedure DeleteObject(Index: Integer); // @addr $6250B4
    procedure RemoveAndDestroyObject(Item: TXGameObject); // @addr $625104
    procedure DeleteAndDestroyObject(Index: Integer); // @addr $625144
    procedure ClearObjects; // @addr $6250E8
    procedure CleanObjects; // @addr $625188
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $62529C @slot $34
    procedure Assign(Source: TPersistent); override; // @addr $6251A4 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $624C7C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $624DDC @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $6253EC @slot $24
    class function FriendlyName: AnsiString; override; // @addr $625428 @slot $20
    class function UniqueItem: Boolean; override; // @addr $625464 @slot $2C
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $625468 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $6255F4 @slot $44
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $625664 @slot $54
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6256A0 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6256F4 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $625AC8 @slot $6C
    constructor Create(AOwner: TOSWCollection); override; // @addr $6251F0
    destructor Destroy; override; // @addr $625264
  published
    property TLFObject: TXGameObject read FTLFObject write FTLFObject;
  end;

  TXRollBehaviour = class(TOSWBehaviour) // @size $3C
  protected
    FRadius: Single; // @offset $0C
    FMoveDir: TAffineVector; // @offset $10
    FRollDir: TAffineVector; // @offset $1C
    FPreviousPosition: TAffineVector; // @offset $28
    FOverrideTLFAnimation: Boolean; // @offset $34
    Fangle: Single; // @offset $38
  public
    constructor Create(AOwner: TOSWCollection); override; // @addr $625EA4 @slot $1C
    procedure Assign(Source: TPersistent); override; // @addr $625FA8 @slot $08
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $626018 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $625DF4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $625E4C @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $626284 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $6262B0 @slot $20
    class function UniqueItem: Boolean; override; // @addr $6262DC @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6262E0 @slot $38
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $626320 @slot $4C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $6263D4 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $626434 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $6264A4 @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $6264E8 @slot $58
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $62654C @slot $64
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $6265E0 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $626620 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $626788 @slot $6C
    destructor Destroy; override; // @addr $625F80
  end;

  TXThrowUpBehaviour = class(TOSWBehaviour) // @size $2C
  protected
    FVelocity: TAffineVector; // @offset $0C
    FGravity: TAffineVector; // @offset $18
    FTime: Single; // @offset $24
    FSpeedFactor: Single; // @offset $28
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $626A90 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6268EC @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $62693C @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $626BDC @slot $24
    class function FriendlyName: AnsiString; override; // @addr $626C0C @slot $20
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $626C3C @slot $4C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $626CDC @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $626D40 @slot $44
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $626DB0 @slot $58
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $626E18 @slot $64
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $626EB0 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $626EF0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $627030 @slot $6C
    class function UniqueItem: Boolean; override; // @addr $627168 @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $626A38
    destructor Destroy; override; // @addr $626A10
    constructor Create(AOwner: TOSWCollection); override; // @addr $62698C
  end;

  TXDecalTransformBehaviour = class(TOSWBehaviour) // @size $6C
  protected
    FStartTime: Single; // @offset $0C
    FStartScale: TAffineVector; // @offset $10
    FStartWidth: Single; // @offset $1C
    FStartHeight: Single; // @offset $20
    FStartTexRoll: Single; // @offset $24
    FLifeTime: Single; // @offset $28
    FLifeScale: TAffineVector; // @offset $2C
    FLifeWidth: Single; // @offset $38
    FLifeHeight: Single; // @offset $3C
    FLifeTexRoll: Single; // @offset $40
    FEndTime: Single; // @offset $44
    FEndScale: TAffineVector; // @offset $48
    FEndWidth: Single; // @offset $54
    FEndHeight: Single; // @offset $58
    FEndTexRoll: Single; // @offset $5C
    FTimeBegin: Single; // @offset $60
    FTimeCurr: Single; // @offset $64
    FLoop: Boolean; // @offset $68
    FDestroyOnEnd: Boolean; // @offset $69
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $62850C @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $62716C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $627254 @slot $14
    class function FriendlyDescription: AnsiString; override; // @addr $627544 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $627580 @slot $20
    class function UniqueItem: Boolean; override; // @addr $6275B4 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $6275B8 @slot $38
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $627618 @slot $40
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $6278A8 @slot $4C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $627998 @slot $44
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $627A08 @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $627A68 @slot $58
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $627CFC @slot $64
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $627DD4 @slot $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $627E14 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6281B8 @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $627484
    destructor Destroy; override; // @addr $62745C
    constructor Create(AOwner: TOSWCollection); override; // @addr $627348
  end;

  TXDecalChild = class(TObject) // @size $14
  public
    Decal: TXDecal; // @offset $04
    Position: TAffineVector; // @offset $08
    procedure PositionChanged(Parent: TOSWBaseSceneObject); // @addr $628784
  end;

  TXDecalChildrenBehaviour = class(TOSWBehaviour) // @size $14
  protected
    FDecals: TPersistentObjectList; // @offset $0C
    FDoCleanOnDestroy: Boolean; // @offset $10
  public
    class function FriendlyName: AnsiString; override; // @addr $628A14 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $628A48 @slot $24
    class function UniqueItem: Boolean; override; // @addr $628A80 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $628A84 @slot $38
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $628EB4 @slot $50
    constructor Create(AOwner: TOSWCollection); override; // @addr $62891C
    function GetDecalChild(Index: Integer): TXDecalChild; // @addr $629E8C
    function GetCount: Integer; // @addr $629F00
    function IndexOf(Entry: TXDecalChild): Integer; overload; // @unbound @identity IndexOfChild
    function IndexOf(Decal: TXDecal): Integer; overload; // @addr $629DB8
    function IndexOf(Name: AnsiString): Integer; overload; // @addr $629DF8 @identity IndexOf_AnsiString
    function GetDecalByIndex(Index: Integer): TXDecal; // @unbound
    function GetDecalByName(Name: AnsiString): TXDecal; // @unbound
    function GetDecalChildByName(Name: AnsiString): TXDecalChild; // @addr $629EA8
    function Add: TXDecalChild; overload; // @addr $629C20
    function Add(Decal: TXDecal): TXDecalChild; overload; // @addr $629C44 @identity Add_TXDecal
    function Add(Decal: TXDecal; const Position: TAffineVector): TXDecalChild; overload; // @addr $629C6C @identity Add_TXDecal_TVector3f
    function AddNewDecal(const LibraryName: AnsiString; const Position: TAffineVector): TXDecalChild; // @addr $629C8C
    procedure Remove(Entry: TXDecalChild); overload; // @unbound @identity RemoveChild
    procedure Remove(Decal: TXDecal); overload; // @addr $629CE4
    procedure Delete(Index: Integer); // @addr $629D00
    procedure Clear; // @addr $629D24
    procedure RemoveAndDestroy(Entry: TXDecalChild); overload; // @unbound @identity RemoveAndDestroyChild
    procedure RemoveAndDestroy(Decal: TXDecal); overload; // @addr $629D30
    procedure DeleteAndDestroy(Index: Integer); // @addr $629D4C
    procedure Clean; // @addr $629D7C
    destructor Destroy; override; // @addr $628964
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $629BE4 @slot $34
    procedure Assign(Source: TPersistent); override; // @addr $6289A8 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $6287C4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $628850 @slot $14
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $628AC0 @slot $3C
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $628BEC @slot $44
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $628EF4 @slot $54
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $629040 @slot $5C
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $628DF4 @slot $4C
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $629164 @slot $64
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $6299E8 @slot $6C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $629234 @slot $68
  end;

  TXDelayDestroyBehaviour = class(TOSWBehaviour) // @size $10
  protected
    FDelayTime: Single; // @offset $0C
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $62A220 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $629F08 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $629F30 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $629FBC @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $629FF0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $62A024 @slot $2C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $62A028 @slot $40
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $62A064 @slot $58
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $62A0A4 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $62A14C @slot $6C
    procedure Assign(Source: TPersistent); override; // @addr $629F90
    constructor Create(AOwner: TOSWCollection); override; // @addr $629F54
  end;

  TXDelayDestroyObject = class(TObject) // @size $0C
  public
    Delay: Single; // @offset $04
    Target: TObject; // @offset $08
  end;

  TXDelayDestroyListBehaviour = class(TOSWBehaviour) // @size $14
  protected
    FObjects: TPersistentObjectList; // @offset $0C
    FCleanOnDestroy: Boolean; // @offset $10
  public
    class function FriendlyName: AnsiString; override; // @addr $62A788 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $62A7C0 @slot $24
    class function UniqueItem: Boolean; override; // @addr $62A7F8 @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $62A7FC @slot $38
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $62AAD4 @slot $50
    constructor Create(AOwner: TOSWCollection); override; // @addr $62A654
    function Get(Index: Integer): TXDelayDestroyObject; // @addr $62B754
    function GetCount: Integer; // @addr $62B77C
    function IndexOf(Target: TObject): Integer; // @addr $62B714
    function Add: TXDelayDestroyObject; overload; // @addr $62B5B8
    function Add(Target: TObject): TXDelayDestroyObject; overload; // @addr $62B5DC @identity Add_TObject
    procedure Remove(Target: TObject); // @addr $62B604
    procedure RemoveDestroy(Target: TObject); // @addr $62B644
    procedure Delete(Index: Integer); // @addr $62B620
    procedure DeleteDestroy(Index: Integer); // @addr $62B660
    procedure Clear; // @addr $62B6B4
    procedure Clean; // @addr $62B6C0
    destructor Destroy; override; // @addr $62A69C
    procedure Assign(Source: TPersistent); override; // @addr $62A708 @slot $08
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $62B52C @slot $34
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $62A834 @slot $3C
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $62AB10 @slot $54
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $62AA24 @slot $40
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $62AC64 @slot $58
    procedure WriteToFiler(Writer: TWriter); override; // @addr $62A284 @slot $10
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $62B128 @slot $6C
    procedure ReadFromFiler(Reader: TReader); override; // @addr $62A42C @slot $14
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $62AD1C @slot $68
  end;

  TXOverrideBehaviour = class(TOSWBehaviour) // @size $0C
  end;

const
  cTXRotationBehaviourMode: array[TXRotationBehaviourMode] of AnsiString = ('rbmNone', 'rbmLoop', 'rbmToDirection', 'rbmToPosition', 'rbmTargetObject'); // @addr $8FA310
  cTXCondBehavEval: array[TXCondBehavEval] of AnsiString = ('cbeAlways', 'cbeEvaluateStack', 'cbeEvaluateSTO'); // @addr $8FA324
  cTXCondBehavType: array[TXCondBehavType] of AnsiString = ('cbtInteger', 'cbtFloat', 'cbtBoolean', 'cbtString'); // @addr $8FA330
  cTXCondBehavComp: array[TXCondBehavComp] of AnsiString = ('cbcEqual', 'cbcLequal', 'cbcGequal', 'cbcLess', 'cbcGreater', 'cbcNotequal'); // @addr $8FA340
  cTXCondBehavNeg: array[TXCondBehavNeg] of AnsiString = ('cbnPositive', 'cbnNegative'); // @addr $8FA358
  cTXCondBehavLog: array[TXCondBehavLog] of AnsiString = ('cblAnd', 'cblOr'); // @addr $8FA360
  cTXWaveSinCos: array[TXWaveSinCos] of AnsiString = ('wscNone', 'wscSin', 'wscCos'); // @addr $8FA368
  cTXMovementPathPosition: array[TXMovementPathPosition] of AnsiString = ('mppNone', 'mppUse', 'mppTranslate'); // @addr $8FA374
  cTXMovementPathScale: array[TXMovementPathScale] of AnsiString = ('mpsNone', 'mpsUse', 'mpsScale'); // @addr $8FA380
  cTXMovementPathRotate: array[TXMovementPathRotate] of AnsiString = ('mprNone', 'mprUse', 'mprAdd'); // @addr $8FA38C
  cTLineSplineMode: array[TLineSplineMode] of AnsiString = ('lsmLines', 'lsmCubicSpline', 'lsmBezierSpline', 'lsmNURBSCurve', 'lsmSegments', 'lsmLoop'); // @addr $8FA398

implementation

uses XTypes, XDMScript, XPlayer, XSpacePartition, XDateTimeManager, XMath, XGui, XTrackPoint, XDScriptMisc, XGroup, OSWUtils{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

function BehaviourObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(Obj);
  {$ENDIF}
end;

function BehaviourScriptHandleToObj(Handle: Integer; ExpectedClass: TClass = nil): TObject; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}
  Result := ScriptHandleToObj(TScriptHandle(Handle), ExpectedClass);
  {$ELSE}
  Result := TObject(Handle);
  if (ExpectedClass <> nil) and (Result <> nil) and not (Result is ExpectedClass) then
    Result := nil;
  {$ENDIF}
end;

{ @routine $613C1C TXPoolBehaviour_WriteToFiler }
procedure TXPoolBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(FPlayerRace);
  Writer.WriteString(FPlayerName);
  Writer.WriteSingle(FTimeOut);
end;
{ @end $613C1C }

{ @routine $613C58 TXPoolBehaviour_ReadFromFiler }
procedure TXPoolBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FPlayerRace := Reader.ReadString;
  FPlayerName := Reader.ReadString;
  FTimeOut := Reader.ReadSingle;
end;
{ @end $613C58 }

{ @routine $613CE0 TXPoolBehaviour_Create }
constructor TXPoolBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTimeOut := 0;
  FPlayerRace := 'misc';
  FPlayerName := '@pool';
end;
{ @end $613CE0 }

{ @routine $613D54 TXPoolBehaviour_Assign }
procedure TXPoolBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXPoolBehaviour then
    with TXPoolBehaviour(Source) do
    begin
      Self.FTimeOut := FTimeOut;
      Self.FPlayerRace := FPlayerRace;
      Self.FPlayerName := FPlayerName;
    end;
  inherited Assign(Source);
end;
{ @end $613D54 }

{ @routine $613D98 TXPoolBehaviour_FriendlyName }
class function TXPoolBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXPoolBehaviour';
end;
{ @end $613D98 }

{ @routine $613DC4 TXPoolBehaviour_FriendlyDescription }
class function TXPoolBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXPoolBehaviour';
end;
{ @end $613DC4 }

{ @routine $613DF0 TXPoolBehaviour_UniqueItem }
class function TXPoolBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $613DF0 }

{ @routine $613DF4 TXPoolBehaviour_SetFloatProperty }
procedure TXPoolBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'TimeOut') then
    FTimeOut := Value;
end;
{ @end $613DF4 }

{ @routine $613E2C TXPoolBehaviour_SetStringProperty }
procedure TXPoolBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'PlayerRace') then
    FPlayerRace := Value
  else if SameText(Key, 'PlayerName') then
    FPlayerName := Value;
end;
{ @end $613E2C }

{ @routine $613ED4 TXPoolBehaviour_GetFloatProperty }
function TXPoolBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'TimeOut') then
    Result := FTimeOut
  else
    Result := 0;
end;
{ @end $613ED4 }

{ @routine $613F10 TXPoolBehaviour_GetStringProperty }
function TXPoolBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'PlayerRace') then
    Result := FPlayerRace
  else if SameText(Key, 'PlayerName') then
    Result := FPlayerName
  else
    Result := '';
end;
{ @end $613F10 }

{ @routine $613F84 TXPoolBehaviour_LoadFromStruct }
function TXPoolBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FPlayerRace := Node.ReadAsString('PlayerRace', FPlayerRace);
    FPlayerName := Node.ReadAsString('PlayerName', FPlayerName);
    FTimeOut := Node.ReadAsSingle('TimeOut', FTimeOut);
    Result := True;
  end;
end;
{ @end $613F84 }

{ @routine $61408C TXPoolBehaviour_SaveToStruct }
function TXPoolBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('PlayerRace', FPlayerRace);
    Node.WriteAsString('PlayerName', FPlayerName);
    Node.WriteAsSingle('TimeOut', FTimeOut);
    Result := True;
  end;
end;
{ @end $61408C }

{ @routine $6141A0 TXPoolBehaviour_DoProgress }
procedure TXPoolBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Obj: TXGameObject;
  Player: TXPlayer;
  Group: TXGroup;
begin
  FTimeOut := FTimeOut - ProgressTime.DeltaTime;
  if FTimeOut < 0 then
  begin
    if OwnerBaseSceneObject is TXGameObject then
    begin
      Obj := TXGameObject(OwnerBaseSceneObject);
      Player := TXPlayer(TXPlayer(Obj.FOwnerPlayer).FOwner.GetPlayerByName(FPlayerName));
      if Player = nil then
      begin
        Player := TXPlayer(Obj.FOwnerPlayer).FOwner.Add;
        Player.SetPlayerRace(TXPlayer(Obj.FOwnerPlayer).FOwner.GetRaces.GetRaceByName(FPlayerRace));
        Player.FCurrentPlayerName := FPlayerName;
        Player.SetControlMode(cmPlayer);
        Player.FEnabled := True;
        Player.FSkipSave := True;
      end;
      Group := TXGroups(Player.FGroups).GetGroupByName(Obj.GetBaseName);
      if Group = nil then
      begin
        Group := TXGroup(Player.AddNewGroup);
        Group.GroupName := Obj.GetBaseName;
        Group.Enabled := False;
      end;
      Group.AddGameObject(Obj);
    end;
    Free;
  end;
end;
{ @end $6141A0 }

{ @routine $6142E4 TXRayCastBehaviourWheel_LoadFromStruct }
function TXRayCastBehaviourWheel.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  FPosition := Node.ReadAsAffineVector('Position', FPosition, 3);
  FMin := Node.ReadAsSingle('Min', FMin);
  FMax := Node.ReadAsSingle('Max', FMax);
  FStiffness := Node.ReadAsSingle('Stiffness', FStiffness);
  Result := True;
end;
{ @end $6142E4 }

{ @routine $6143A0 TXRayCastBehaviourWheel_SaveToStruct }
function TXRayCastBehaviourWheel.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.WriteAsAffineVector('Position', FPosition, 3);
  Node.WriteAsSingle('Min', FMin);
  Node.WriteAsSingle('Max', FMax);
  Node.WriteAsSingle('Stiffness', FStiffness);
  Result := True;
end;
{ @end $6143A0 }

{ @routine $614430 TXRayCastBehaviourWheel_Assign }
procedure TXRayCastBehaviourWheel.Assign(Source: TXRayCastBehaviourWheel);
begin
  if Source <> nil then
  begin
    FPosition := Source.FPosition;
    FMin := Source.FMin;
    FMax := Source.FMax;
    FStiffness := Source.FStiffness;
  end;
end;
{ @end $614430 }

{ @routine $61445C TXRayCastBehaviourWheel_ReadFromFiler }
procedure TXRayCastBehaviourWheel.ReadFromFiler(Reader: TReader);
begin
  Reader.Read(FPosition, SizeOf(FPosition));
  FMin := Reader.ReadSingle;
  FMax := Reader.ReadSingle;
  FStiffness := Reader.ReadSingle;
end;
{ @end $61445C }

{ @routine $614498 TXRayCastBehaviourWheel_WriteToFiler }
procedure TXRayCastBehaviourWheel.WriteToFiler(Writer: TWriter);
begin
  Writer.Write(FPosition, SizeOf(FPosition));
  Writer.WriteSingle(FMin);
  Writer.WriteSingle(FMax);
  Writer.WriteSingle(FStiffness);
end;
{ @end $614498 }

{ @routine $6144D0 TXRayCastBehaviourAxis_Create }
constructor TXRayCastBehaviourAxis.Create(AOwner: TXRayCastBehaviour);
begin
  inherited Create;
  FOwner := AOwner;
  FDirection := ZVector;
  FWheelLeft := TXRayCastBehaviourWheel.Create;
  FWheelRight := TXRayCastBehaviourWheel.Create;
end;
{ @end $6144D0 }

{ @routine $614540 TXRayCastBehaviourAxis_Destroy }
destructor TXRayCastBehaviourAxis.Destroy;
begin
  FWheelLeft.Free;
  FWheelRight.Free;
  inherited Destroy;
end;
{ @end $614540 }

{ @routine $614578 TXRayCastBehaviourAxis_ProcessAxis }
procedure TXRayCastBehaviourAxis.ProcessAxis(const ProgressTime: TProgressTimes);
begin
  FWheelLeft.FWorldPosition := FOwner.OwnerBaseSceneObject.LocalToAbsolute(FWheelLeft.FPosition);
  FOwner.FOnTerrainHeight(FWheelLeft.FWorldPosition[0], FWheelLeft.FWorldPosition[2], FWheelLeft.FWorldPosition[1]);
  FWheelRight.FWorldPosition := FOwner.OwnerBaseSceneObject.LocalToAbsolute(FWheelRight.FPosition);
  FOwner.FOnTerrainHeight(FWheelRight.FWorldPosition[0], FWheelRight.FWorldPosition[2], FWheelRight.FWorldPosition[1]);
  FDirection := VectorDirection(FWheelRight.FWorldPosition, FWheelLeft.FWorldPosition);
end;
{ @end $614578 }

{ @routine $614628 TXRayCastBehaviourAxis_LoadFromStruct }
function TXRayCastBehaviourAxis.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    FWheelLeft.LoadFromStruct(Node.GetChild('WheelLeft'));
    FWheelRight.LoadFromStruct(Node.GetChild('WheelRight'));
    Result := True;
  end;
end;
{ @end $614628 }

{ @routine $614690 TXRayCastBehaviourAxis_SaveToStruct }
function TXRayCastBehaviourAxis.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    FWheelLeft.SaveToStruct(Node.AddChild('WheelLeft'));
    FWheelRight.SaveToStruct(Node.AddChild('WheelRight'));
    Result := True;
  end;
end;
{ @end $614690 }

{ @routine $6146F8 TXRayCastBehaviourAxis_Assign }
procedure TXRayCastBehaviourAxis.Assign(Source: TXRayCastBehaviourAxis);
begin
  if Source <> nil then
  begin
    FWheelLeft.Assign(Source.FWheelLeft);
    FWheelRight.Assign(Source.FWheelRight);
    FDirection := Source.FDirection;
  end;
end;
{ @end $6146F8 }

{ @routine $614730 TXRayCastBehaviourAxis_ReadFromFiler }
procedure TXRayCastBehaviourAxis.ReadFromFiler(Reader: TReader);
begin
  FWheelLeft.ReadFromFiler(Reader);
  FWheelRight.ReadFromFiler(Reader);
end;
{ @end $614730 }

{ @routine $614750 TXRayCastBehaviourAxis_WriteToFiler }
procedure TXRayCastBehaviourAxis.WriteToFiler(Writer: TWriter);
begin
  FWheelLeft.WriteToFiler(Writer);
  FWheelRight.WriteToFiler(Writer);
end;
{ @end $614750 }

{ @routine $614770 TXProgressChildrenBehaviour_WriteToFiler }
procedure TXProgressChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  Index: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FFullProgress);
  Writer.WriteInteger(CountPO);
  for Index := 0 to CountPO - 1 do
    Writer.WriteString(GetPO(Index).GetCustomName);
end;
{ @end $614770 }

{ @routine $614818 TXProgressChildrenBehaviour_ReadFromFiler }
procedure TXProgressChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  Index, Count: Integer;
  ObjectName: AnsiString;
  Item: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FFullProgress := Reader.ReadBoolean;
  Count := Reader.ReadInteger;
  ClearPO;
  for Index := 0 to Count - 1 do
  begin
    ObjectName := Reader.ReadString;
    if OwnerBaseSceneObject <> nil then
      Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(ObjectName, True)
    else
      Item := nil;
    if Item <> nil then AddPO(Item);
  end;
end;
{ @end $614818 }

{ @routine $6148CC TXProgressChildrenBehaviour_GetPO }
function TXProgressChildrenBehaviour.GetPO(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
    Result := TXGameObject(FObjects.Get(Index))
  else
    Result := nil;
end;
{ @end $6148CC }

{ @routine $6148F0 TXProgressChildrenBehaviour_Create }
constructor TXProgressChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FObjects := TPersistentObjectList.Create;
  FFullProgress := True;
end;
{ @end $6148F0 }

{ @routine $614938 TXProgressChildrenBehaviour_Destroy }
destructor TXProgressChildrenBehaviour.Destroy;
begin
  FObjects.Free;
  inherited Destroy;
end;
{ @end $614938 }

{ @routine $614968 TXProgressChildrenBehaviour_Assign }
procedure TXProgressChildrenBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXProgressChildrenBehaviour then
    with TXProgressChildrenBehaviour(Source) do
    begin
      Self.FObjects.Assign(FObjects);
      Self.FFullProgress := FFullProgress;
    end;
  inherited Assign(Source);
end;
{ @end $614968 }

{ @routine $6149A0 TXProgressChildrenBehaviour_FriendlyDescription }
class function TXProgressChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXProgressChildrenBehaviour Description';
end;
{ @end $6149A0 }

{ @routine $6149E4 TXProgressChildrenBehaviour_FriendlyName }
class function TXProgressChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXProgressChildrenBehaviour';
end;
{ @end $6149E4 }

{ @routine $614A1C TXProgressChildrenBehaviour_UniqueItem }
class function TXProgressChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $614A1C }

{ @routine $614A20 TXProgressChildrenBehaviour_SetBoolProperty }
procedure TXProgressChildrenBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'FullProgress') then
    FFullProgress := Value;
end;
{ @end $614A20 }

{ @routine $614A58 TXProgressChildrenBehaviour_SetIntProperty }
procedure TXProgressChildrenBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Obj: TXGameObject;
begin
  if SameText(Key, 'Add') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then AddPO(Obj);
  end
  else if SameText(Key, 'Delete') then
    DeletePO(Value)
  else if SameText(Key, 'Remove') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then RemovePO(Obj);
  end
  else if SameText(Key, 'Clear') then
    ClearPO;
end;
{ @end $614A58 }

{ @routine $614B0C TXProgressChildrenBehaviour_GetBoolProperty }
function TXProgressChildrenBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'FullProgress') then
    Result := FFullProgress
  else
    Result := False;
end;
{ @end $614B0C }

{ @routine $614B48 TXProgressChildrenBehaviour_GetIntProperty }
function TXProgressChildrenBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'Clear') then
  begin
    ClearPO;
    Result := 0;
  end
  else if SameText(Key, 'Count') then
    Result := CountPO
  else
    Result := -1;
end;
{ @end $614B48 }

{ @routine $614BAC TXProgressChildrenBehaviour_LoadFromStruct }
function TXProgressChildrenBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Index: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
  ObjectName: AnsiString;
  Item: TXGameObject;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FFullProgress := Node.ReadAsBoolean('FullProgress', FFullProgress);
    ObjectsNode := Node.GetChild('ProgressObjects');
    if (ObjectsNode <> nil) and (OwnerBaseSceneObject <> nil) then
    begin
      ClearPO;
      for Index := 0 to ObjectsNode.GetCount - 1 do
      begin
        Entry := ObjectsNode.GetChildByIndex(Index);
        ObjectName := Entry.ReadAsString('CustomName', '');
        Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(ObjectName, True);
        if Item <> nil then AddPO(Item);
      end;
    end;
    Result := True;
  end;
end;
{ @end $614BAC }

{ @routine $614D10 TXProgressChildrenBehaviour_SaveToStruct }
function TXProgressChildrenBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Index: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('FullProgress', FFullProgress);
    if CountPO > 0 then
    begin
      ObjectsNode := Node.AddChild('ProgressObjects');
      for Index := 0 to CountPO - 1 do
      begin
        Entry := ObjectsNode.AddChild('*');
        Entry.WriteAsString('CustomName', GetPO(Index).GetCustomName);
      end;
    end;
    Result := True;
  end;
end;
{ @end $614D10 }

{ @routine $614EA0 TXProgressChildrenBehaviour_AddPO }
function TXProgressChildrenBehaviour.AddPO(Item: TXGameObject): Integer;
begin
  Result := FObjects.Add(Item);
end;
{ @end $614EA0 }

{ @routine $614EAC TXProgressChildrenBehaviour_DeletePO }
procedure TXProgressChildrenBehaviour.DeletePO(Index: Integer);
begin
  FObjects.Delete(Index);
end;
{ @end $614EAC }

{ @routine $614EB8 TXProgressChildrenBehaviour_RemovePO }
function TXProgressChildrenBehaviour.RemovePO(Item: TXGameObject): Integer;
begin
  Result := FObjects.Remove(Item);
end;
{ @end $614EB8 }

{ @routine $614EC4 TXProgressChildrenBehaviour_ClearPO }
procedure TXProgressChildrenBehaviour.ClearPO;
begin
  FObjects.Clear;
end;
{ @end $614EC4 }

{ @routine $614ED0 TXProgressChildrenBehaviour_CountPO }
function TXProgressChildrenBehaviour.CountPO: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $614ED0 }

{ @routine $614ED8 TXProgressChildrenBehaviour_IndexOfPO }
function TXProgressChildrenBehaviour.IndexOfPO(Item: TXGameObject): Integer;
begin
  Result := FObjects.IndexOf(Item);
end;
{ @end $614ED8 }

{ @routine $614F44 TXProgressChildrenBehaviour_DoProgress }
procedure TXProgressChildrenBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  I: Integer;

  // @nested $614EE4 ProgressHierarchy
  procedure ProgressHierarchy(Obj: TXGameObject); // @addr $614EE4
  var
    J: Integer;
  begin
    for J := Obj.GetCount - 1 downto 0 do
      if Obj.Get(J) is TXGameObject then
      begin
        TXGameObject(Obj.Get(J)).DoChildProgress(ProgressTime);
        ProgressHierarchy(TXGameObject(Obj.Get(J)));
      end;
  end;

begin
  if FFullProgress then ProgressHierarchy(TXGameObject(OwnerBaseSceneObject))
  else
    for I := FObjects.Count - 1 downto 0 do
      TXGameObject(FObjects.Get(I)).DoChildProgress(ProgressTime);
end;
{ @end $614F44 }

{ @routine $614F90 TXMiniMapPrimitiveBehaviour_WriteToFiler }
procedure TXMiniMapPrimitiveBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(GetMMPrimitiveItemName);
  Writer.WriteInteger(FInterval);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteBoolean(FAutoDestroy);
  Writer.WriteBoolean(FUpdateDirection);
  Writer.WriteBoolean(FUseCustomDir);
  Writer.Write(FCustomDir, SizeOf(FCustomDir));
end;
{ @end $614F90 }

{ @routine $615034 TXMiniMapPrimitiveBehaviour_ReadFromFiler }
procedure TXMiniMapPrimitiveBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  SetMMPrimitiveItemName(Reader.ReadString);
  FInterval := Reader.ReadInteger;
  FEnabled := Reader.ReadBoolean;
  FAutoDestroy := Reader.ReadBoolean;
  FUpdateDirection := Reader.ReadBoolean;
  FUseCustomDir := Reader.ReadBoolean;
  Reader.Read(FCustomDir, SizeOf(FCustomDir));
  GetOrCreatePrimitive;
end;
{ @end $615034 }

{ @routine $6150DC TXMiniMapPrimitiveBehaviour_GetPrimitive }
function TXMiniMapPrimitiveBehaviour.GetPrimitive: TXPrimitive;
var
  MiniMap: TXMiniMap;
  Prim: TXPrimitive;
begin
  if FPrimitiveIndex < 0 then
  begin
    Result := nil;
    Exit;
  end;
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  if FPrimitiveIndex < MiniMap.GetPrimitivesCount then
  begin
    Prim := MiniMap.GetPrimitive(FPrimitiveIndex);
    if (Prim <> nil) and (Prim.OwnerObject = OwnerBaseSceneObject) then
    begin
      Result := Prim;
      Exit;
    end;
  end;
  Result := nil;
  FPrimitiveIndex := -1;
end;
{ @end $6150DC }

{ @routine $615150 TXMiniMapPrimitiveBehaviour_SetPrimitiveIndex }
procedure TXMiniMapPrimitiveBehaviour.SetPrimitiveIndex(Value: Integer);
var
  Primitive: TXPrimitive;
  MiniMap: TXMiniMap;
begin
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  Primitive := GetPrimitive;
  if Primitive <> nil then MiniMap.DeletePrimitive(FPrimitiveIndex);
  if (Value >= 0) and (Value < MiniMap.GetPrimitivesCount) then
  begin
    FPrimitiveIndex := Value;
    Primitive := MiniMap.GetPrimitive(FPrimitiveIndex);
    if Primitive <> nil then
    begin
      Primitive.OwnerObject := OwnerBaseSceneObject;
      if (FPrimitiveHandle >= 0) and (FPrimitiveHandle < MiniMap.FPrimitiveCollection.Count) then
        Primitive.PrimitiveIndex := FPrimitiveHandle
      else FPrimitiveHandle := Primitive.PrimitiveIndex;
      FEnabled := True;
    end;
  end
  else FPrimitiveIndex := -1;
end;
{ @end $615150 }

function TXMiniMapPrimitiveBehaviour.GetMMPrimitiveItem: TXMMPrimitiveItem;
var
  MiniMap: TXMiniMap;
begin
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  if (FPrimitiveHandle >= 0) and (FPrimitiveHandle < MiniMap.FPrimitiveCollection.Count) then
    Result := MiniMap.FPrimitiveCollection.GetItem(FPrimitiveHandle)
  else Result := nil;
end;

{ @routine $6151E4 TXMiniMapPrimitiveBehaviour_SetMMPrimitiveItem }
procedure TXMiniMapPrimitiveBehaviour.SetMMPrimitiveItem(Value: TXMMPrimitiveItem);
var
  MiniMap: TXMiniMap;
  Primitive: TXPrimitive;
begin
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  if Value <> nil then
  begin
    FPrimitiveHandle := Value.Index;
    Primitive := GetPrimitive;
    if Primitive <> nil then Primitive.PrimitiveIndex := FPrimitiveHandle;
  end;
end;
{ @end $6151E4 }

{ @routine $615218 TXMiniMapPrimitiveBehaviour_GetMMPrimitiveItemName }
function TXMiniMapPrimitiveBehaviour.GetMMPrimitiveItemName: AnsiString;
var
  MiniMap: TXMiniMap;
begin
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  if (FPrimitiveHandle >= 0) and (FPrimitiveHandle < MiniMap.FPrimitiveCollection.Count) then
    Result := MiniMap.FPrimitiveCollection.GetItem(FPrimitiveHandle).Name
  else Result := '';
end;
{ @end $615218 }

{ @routine $615270 TXMiniMapPrimitiveBehaviour_SetMMPrimitiveItemName }
procedure TXMiniMapPrimitiveBehaviour.SetMMPrimitiveItemName(const Value: AnsiString);
begin
  SetMMPrimitiveItem(gProject.GetGuiBaseControl.FMiniMap.FPrimitiveCollection.GetItemByName(Value));
end;
{ @end $615270 }

{ @routine $6152A4 TXMiniMapPrimitiveBehaviour_ReleasePrimitive }
procedure TXMiniMapPrimitiveBehaviour.ReleasePrimitive;
begin
  if GetPrimitive <> nil then gProject.GetGuiBaseControl.FMiniMap.DeletePrimitive(FPrimitiveIndex);
  FPrimitiveIndex := -1;
end;
{ @end $6152A4 }

{ @routine $6152D8 TXMiniMapPrimitiveBehaviour_GetOrCreateNamedPrimitive }
function TXMiniMapPrimitiveBehaviour.GetOrCreatePrimitive(const Value: AnsiString): TXPrimitive; // @identity GetOrCreateNamedPrimitive
var
  MiniMap: TXMiniMap;
  Item: TXMMPrimitiveItem;
  Primitive: TXPrimitive;
begin
  MiniMap := gProject.GetGuiBaseControl.FMiniMap;
  Primitive := GetPrimitive;
  if Primitive = nil then
  begin
    Primitive := MiniMap.AddPrimitive(Value);
    if Primitive <> nil then
    begin
      FPrimitiveHandle := Primitive.PrimitiveIndex;
      FPrimitiveIndex := Primitive.ListIndex;
      Primitive.OwnerObject := OwnerBaseSceneObject;
      FEnabled := True;
      DoTransform(False);
    end;
  end
  else
  begin
    Item := MiniMap.FPrimitiveCollection.GetItemByName(Value);
    if Item <> nil then
    begin
      FPrimitiveHandle := Item.Index;
      Primitive.PrimitiveIndex := FPrimitiveHandle;
    end;
  end;
  Result := Primitive;
end;
{ @end $6152D8 }

{ @routine $61535C TXMiniMapPrimitiveBehaviour_GetOrCreatePrimitive }
function TXMiniMapPrimitiveBehaviour.GetOrCreatePrimitive: TXPrimitive;
begin
  Result := GetOrCreatePrimitive(GetMMPrimitiveItemName);
end;
{ @end $61535C }

{ @routine $6153AC TXMiniMapPrimitiveBehaviour_Create }
constructor TXMiniMapPrimitiveBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FEnabled := False;
  FInterval := 250;
  FPrimitiveHandle := -1;
  FPrimitiveIndex := -1;
  FDeltaTime := 0;
  FProgressLastTime := 0;
  FAutoDestroy := True;
  FUpdateDirection := True;
  FUseCustomDir := False;
  FCustomDir := XVector;
  FOwnerIsGameObject := OwnerBaseSceneObject is TXGameObject;
end;
{ @end $6153AC }

{ @routine $615440 TXMiniMapPrimitiveBehaviour_Destroy }
destructor TXMiniMapPrimitiveBehaviour.Destroy;
begin
  ReleasePrimitive;
  inherited Destroy;
end;
{ @end $615440 }

{ @routine $61546C TXMiniMapPrimitiveBehaviour_Assign }
procedure TXMiniMapPrimitiveBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXMiniMapPrimitiveBehaviour then
    with TXMiniMapPrimitiveBehaviour(Source) do
    begin
      Self.GetOrCreatePrimitive(GetMMPrimitiveItemName);
      Self.FInterval := FInterval;
      Self.FAutoDestroy := FAutoDestroy;
      Self.FEnabled := FEnabled;
      Self.FUpdateDirection := FUpdateDirection;
      Self.FUseCustomDir := FUseCustomDir;
      Self.FCustomDir := FCustomDir;
    end;
  inherited Assign(Source);
end;
{ @end $61546C }

{ @routine $61550C TXMiniMapPrimitiveBehaviour_FriendlyName }
class function TXMiniMapPrimitiveBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXMiniMapPrimitiveBehaviour';
end;
{ @end $61550C }

{ @routine $615544 TXMiniMapPrimitiveBehaviour_FriendlyDescription }
class function TXMiniMapPrimitiveBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXMiniMapPrimitiveBehaviour Description';
end;
{ @end $615544 }

{ @routine $615588 TXMiniMapPrimitiveBehaviour_UniqueItem }
class function TXMiniMapPrimitiveBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $615588 }

{ @routine $61558C TXMiniMapPrimitiveBehaviour_SetBoolProperty }
procedure TXMiniMapPrimitiveBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enabled') then
    FEnabled := Value
  else if SameText(Key, 'AutoDestroy') then
    FAutoDestroy := Value
  else if SameText(Key, 'UpdateDirection') then
    FUpdateDirection := Value
  else if SameText(Key, 'UseCustomDir') then
    FUseCustomDir := Value;
end;
{ @end $61558C }

{ @routine $615640 TXMiniMapPrimitiveBehaviour_SetIntProperty }
procedure TXMiniMapPrimitiveBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'Interval') then
    FInterval := Value
  else if SameText(Key, 'PrimitiveIndex') then
    SetPrimitiveIndex(Value);
end;
{ @end $615640 }

{ @routine $6156A8 TXMiniMapPrimitiveBehaviour_SetStringProperty }
procedure TXMiniMapPrimitiveBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'MMPrimitiveItemName') or SameText(Key, 'Name') then
    SetMMPrimitiveItemName(Value)
  else if SameText(Key, 'ReleasePrimitive') or SameText(Key, 'Release') then
    ReleasePrimitive
  else if SameText(Key, 'GetOrCreatePrimitive') or SameText(Key, 'GetOrCreate') then
  begin
    if Value = '' then
      GetOrCreatePrimitive
    else
      GetOrCreatePrimitive(Value);
  end;
end;
{ @end $6156A8 }

{ @routine $615808 TXMiniMapPrimitiveBehaviour_SetAffineVectorProperty }
procedure TXMiniMapPrimitiveBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'CustomDir') then
    FCustomDir := AffineVectorMake(X, Y, Z);
end;
{ @end $615808 }

{ @routine $615864 TXMiniMapPrimitiveBehaviour_GetBoolProperty }
function TXMiniMapPrimitiveBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'AutoDestroy') then
    Result := FAutoDestroy
  else if SameText(Key, 'UpdateDirection') then
    Result := FUpdateDirection
  else if SameText(Key, 'UseCustomDir') then
    Result := FUseCustomDir
  else
    Result := False;
end;
{ @end $615864 }

{ @routine $615918 TXMiniMapPrimitiveBehaviour_GetIntProperty }
function TXMiniMapPrimitiveBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'Interval') then
    Result := FInterval
  else if SameText(Key, 'PrimitiveIndex') then
    Result := FPrimitiveIndex
  else
    Result := 0;
end;
{ @end $615918 }

{ @routine $61597C TXMiniMapPrimitiveBehaviour_GetStringProperty }
function TXMiniMapPrimitiveBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'MMPrimitiveItemName') or SameText(Key, 'Name') then
    Result := GetMMPrimitiveItemName
  else
    Result := '';
end;
{ @end $61597C }

{ @routine $6159E8 TXMiniMapPrimitiveBehaviour_GetAffineVectorProperty }
procedure TXMiniMapPrimitiveBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'CustomDir') then
  begin
    X := FCustomDir[0];
    Y := FCustomDir[1];
    Z := FCustomDir[2];
  end;
end;
{ @end $6159E8 }

{ @routine $615A34 TXMiniMapPrimitiveBehaviour_LoadFromStruct }
function TXMiniMapPrimitiveBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    SetMMPrimitiveItemName(Node.ReadAsString('MMPrimitiveItemName', GetMMPrimitiveItemName));
    FInterval := Node.ReadAsInteger('Interval', FInterval);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    FAutoDestroy := Node.ReadAsBoolean('AutoDestroy', FAutoDestroy);
    FUpdateDirection := Node.ReadAsBoolean('UpdateDirection', FUpdateDirection);
    FUseCustomDir := Node.ReadAsBoolean('UseCustomDir', FUseCustomDir);
    FCustomDir := Node.ReadAsAffineVector('CustomDir', FCustomDir, 3);
    GetOrCreatePrimitive;
    Result := True;
  end;
end;
{ @end $615A34 }

{ @routine $615C08 TXMiniMapPrimitiveBehaviour_SaveToStruct }
function TXMiniMapPrimitiveBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('MMPrimitiveItemName', GetMMPrimitiveItemName);
    Node.WriteAsInteger('Interval', FInterval);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Node.WriteAsBoolean('AutoDestroy', FAutoDestroy);
    Node.WriteAsBoolean('UpdateDirection', FUpdateDirection);
    Node.WriteAsBoolean('UseCustomDir', FUseCustomDir);
    Node.WriteAsAffineVector('CustomDir', FCustomDir, 3);
    Result := True;
  end;
end;
{ @end $615C08 }

{ @routine $615DE0 TXMiniMapPrimitiveBehaviour_DoTransform }
procedure TXMiniMapPrimitiveBehaviour.DoTransform(CreateMissing: Boolean);
var
  Primitive: TXPrimitive;
  Owner: TOSWBaseSceneObject;
  VDir: TAffineVector;
begin
  Primitive := GetPrimitive;
  if (Primitive = nil) and CreateMissing then Primitive := GetOrCreatePrimitive;
  if Primitive <> nil then
  begin
    Owner := OwnerBaseSceneObject;
    Primitive.X := Owner.FPosition.FCoords[0];
    Primitive.Y := Owner.FPosition.FCoords[2];
    if FUpdateDirection then
    begin
      if FOwnerIsGameObject then
      begin
        VDir := TXGameObject(Owner).GetVirtualDirectionTransformed;
        Primitive.DirectionX := VDir[0];
        Primitive.DirectionY := VDir[2];
      end
      else
      begin
        Primitive.DirectionX := Owner.FDirection.FCoords[0];
        Primitive.DirectionY := Owner.FDirection.FCoords[2];
      end;
    end
    else if FUseCustomDir then
    begin
      Primitive.DirectionX := FCustomDir[0];
      Primitive.DirectionY := FCustomDir[2];
    end;
  end;
end;
{ @end $615DE0 }

{ @routine $615E84 TXMiniMapPrimitiveBehaviour_DoProgress }
procedure TXMiniMapPrimitiveBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  TimeLeft: Single;
begin
  if (ProgressTime.NewTime > FProgressLastTime) and (FInterval > 0) and FEnabled then
  begin
    FDeltaTime := ActiveManager.GetCurrentIntervalFactor * (ProgressTime.DeltaTime * 1000) / FInterval + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      TimeLeft := Frac(FDeltaTime);
      DoTransform(True);
      FDeltaTime := TimeLeft;
    end;
    FProgressLastTime := ProgressTime.NewTime;
  end;
end;
{ @end $615E84 }

{$IFDEF FPC}
function TXMiniMapPrimitiveBehaviour.TryDoProgressThreadSafe(const ProgressTime: TProgressTimes; TimeFactor: Single): Boolean;
var
  NextDelta: Single;
  Primitive: TXPrimitive;
  Owner: TOSWBaseSceneObject;
  VDir: TAffineVector;
begin
  if (ProgressTime.NewTime <= FProgressLastTime) or (FInterval <= 0) or (not FEnabled) then
  begin
    Result := True;
    Exit;
  end;
  NextDelta := TimeFactor * (ProgressTime.DeltaTime * 1000) / FInterval + FDeltaTime;
  if NextDelta <= 1 then
  begin
    FDeltaTime := NextDelta;
    FProgressLastTime := ProgressTime.NewTime;
    Result := True;
    Exit;
  end;
  Primitive := GetPrimitive;
  if Primitive = nil then
  begin
    Result := False;
    Exit;
  end;
  Owner := OwnerBaseSceneObject;
  Primitive.X := Owner.FPosition.FCoords[0];
  Primitive.Y := Owner.FPosition.FCoords[2];
  if FUpdateDirection then
  begin
    if FOwnerIsGameObject then
    begin
      VDir := TXGameObject(Owner).GetVirtualDirectionTransformed;
      Primitive.DirectionX := VDir[0];
      Primitive.DirectionY := VDir[2];
    end
    else
    begin
      Primitive.DirectionX := Owner.FDirection.FCoords[0];
      Primitive.DirectionY := Owner.FDirection.FCoords[2];
    end;
  end
  else if FUseCustomDir then
  begin
    Primitive.DirectionX := FCustomDir[0];
    Primitive.DirectionY := FCustomDir[2];
  end;
  FDeltaTime := Frac(NextDelta);
  FProgressLastTime := ProgressTime.NewTime;
  Result := True;
end;
{$ENDIF}

{ @routine $615F04 TXCondBehavNode_WriteToFiler }
procedure TXCondBehavNode.WriteToFiler(Writer: TWriter);
begin
  Writer.Write(FCondEval, SizeOf(FCondEval));
  Writer.Write(FCondTyp, SizeOf(FCondTyp));
  Writer.Write(FCondComp, SizeOf(FCondComp));
  Writer.Write(FCondNeg, SizeOf(FCondNeg));
  Writer.Write(FCondLogNext, SizeOf(FCondLogNext));
  Writer.Write(FCondLogChildren, SizeOf(FCondLogChildren));
  Writer.WriteString(FStackKey);
  Writer.WriteInteger(FStackInd);
  Writer.WriteInteger(FValInt);
  Writer.WriteSingle(FValFloat);
  Writer.WriteBoolean(FValBool);
  Writer.WriteString(FValStr);
  FChildren.WriteToFiler(Writer);
end;
{ @end $615F04 }

{ @routine $615FB0 TXCondBehavNode_ReadFromFiler }
procedure TXCondBehavNode.ReadFromFiler(Reader: TReader);
begin
  Reader.Read(FCondEval, SizeOf(FCondEval));
  Reader.Read(FCondTyp, SizeOf(FCondTyp));
  Reader.Read(FCondComp, SizeOf(FCondComp));
  Reader.Read(FCondNeg, SizeOf(FCondNeg));
  Reader.Read(FCondLogNext, SizeOf(FCondLogNext));
  Reader.Read(FCondLogChildren, SizeOf(FCondLogChildren));
  SetStackKey(Reader.ReadString);
  SetStackInd(Reader.ReadInteger);
  FValInt := Reader.ReadInteger;
  FValFloat := Reader.ReadSingle;
  FValBool := Reader.ReadBoolean;
  FValStr := Reader.ReadString;
  FChildren.ReadFromFiler(Reader);
end;
{ @end $615FB0 }

{ @routine $6160B0 TXCondBehavNode_GetGameObject }
function TXCondBehavNode.GetGameObject: TXGameObject;
begin
  if FOwnerList <> nil then
    Result := FOwnerList.GetGameObject
  else
    Result := nil;
end;
{ @end $6160B0 }

{ @routine $6160C4 TXCondBehavNode_GetStateMachine }
function TXCondBehavNode.GetStateMachine: TXStateMachine;
begin
  if FOwnerList <> nil then
    Result := FOwnerList.GetStateMachine
  else
    Result := nil;
end;
{ @end $6160C4 }

{ @routine $6160D8 TXCondBehavNode_SetStackKey }
procedure TXCondBehavNode.SetStackKey(const Value: AnsiString);
begin
  FStackKey := Value;
  if GetStateMachine <> nil then
    FStackInd := GetStateMachine.FStack.IndexOfName(FStackKey)
  else FStackInd := -1;
end;
{ @end $6160D8 }

{ @routine $616118 TXCondBehavNode_SetStackInd }
procedure TXCondBehavNode.SetStackInd(Value: Integer);
begin
  FStackInd := Value;
  if GetStateMachine <> nil then
    FStackKey := GetStateMachine.FStack.GetNameByIndex(FStackInd)
  else FStackKey := '';
end;
{ @end $616118 }

{ @routine $616188 TXCondBehavNode_Create }
constructor TXCondBehavNode.Create(AOwner: TXCondBehavList);
begin
  FCondEval := cbeAlways;
  FCondTyp := cbtInteger;
  FCondComp := cbcEqual;
  FCondNeg := cbnPositive;
  FCondLogNext := cblAnd;
  FCondLogChildren := cblAnd;
  FStackKey := '';
  FStackInd := -1;
  FValInt := 0;
  FValFloat := 0;
  FValBool := True;
  FValStr := '';
  FOwnerList := AOwner;
  if FOwnerList <> nil then
    FChildren := TXCondBehavList.Create(FOwnerList.FOwner)
  else
    FChildren := TXCondBehavList.Create(nil);
end;
{ @end $616188 }

{ @routine $61622C TXCondBehavNode_Destroy }
destructor TXCondBehavNode.Destroy;
begin
  FChildren.Destroy;
  inherited Destroy;
end;
{ @end $61622C }

{ @routine $61625C TXCondBehavNode_Assign }
procedure TXCondBehavNode.Assign(Source: TXCondBehavNode);
begin
  if Source <> nil then
  begin
    FCondEval := Source.FCondEval;
    FCondTyp := Source.FCondTyp;
    FCondComp := Source.FCondComp;
    FCondNeg := Source.FCondNeg;
    FCondLogNext := Source.FCondLogNext;
    FCondLogChildren := Source.FCondLogChildren;
    FStackKey := Source.FStackKey;
    FStackInd := Source.FStackInd;
    FValInt := Source.FValInt;
    FValFloat := Source.FValFloat;
    FValBool := Source.FValBool;
    FValStr := Source.FValStr;
    FChildren.Assign(Source.FChildren);
  end;
end;
{ @end $61625C }

{ @routine $6162C8 TXCondBehavNode_SetBoolProperty }
procedure TXCondBehavNode.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'ValBool') then
    FValBool := Value
  else
    FChildren.SetBoolProperty(Key, Value);
end;
{ @end $6162C8 }

{ @routine $616308 TXCondBehavNode_SetIntProperty }
procedure TXCondBehavNode.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'StackInd') then
    SetStackInd(Value)
  else if SameText(Key, 'ValInt') then
    FValInt := Value
  else
    FChildren.SetIntProperty(Key, Value);
end;
{ @end $616308 }

{ @routine $616378 TXCondBehavNode_SetFloatProperty }
procedure TXCondBehavNode.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'ValFloat') then
    FValFloat := Value
  else
    FChildren.SetFloatProperty(Key, Value);
end;
{ @end $616378 }

{ @routine $6163C0 TXCondBehavNode_SetStringProperty }
procedure TXCondBehavNode.SetStringProperty(const Key: AnsiString; const Value: AnsiString);
begin
  if SameText(Key, 'CondEval') then
    FCondEval := TXCondBehavEval(GetEnumByName(cTXCondBehavEval, Value, Ord(FCondEval)))
  else if SameText(Key, 'CondTyp') then
    FCondTyp := TXCondBehavType(GetEnumByName(cTXCondBehavType, Value, Ord(FCondTyp)))
  else if SameText(Key, 'CondComp') then
    FCondComp := TXCondBehavComp(GetEnumByName(cTXCondBehavComp, Value, Ord(FCondComp)))
  else if SameText(Key, 'CondNeg') then
    FCondNeg := TXCondBehavNeg(GetEnumByName(cTXCondBehavNeg, Value, Ord(FCondNeg)))
  else if SameText(Key, 'CondLogNext') then
    FCondLogNext := TXCondBehavLog(GetEnumByName(cTXCondBehavLog, Value, Ord(FCondLogNext)))
  else if SameText(Key, 'CondLogChildren') then
    FCondLogChildren := TXCondBehavLog(GetEnumByName(cTXCondBehavLog, Value, Ord(FCondLogChildren)))
  else if SameText(Key, 'StackKey') then
    SetStackKey(Value)
  else if SameText(Key, 'ValStr') then
    FValStr := Value
  else
    FChildren.SetStringProperty(Key, Value);
end;
{ @end $6163C0 }

{ @routine $6165BC TXCondBehavNode_GetBoolProperty }
function TXCondBehavNode.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'ValBool') then
    Result := FValBool
  else
    Result := FChildren.GetBoolProperty(Key);
end;
{ @end $6165BC }

{ @routine $6165F8 TXCondBehavNode_GetIntProperty }
function TXCondBehavNode.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'StackInd') then
    Result := FStackInd
  else if SameText(Key, 'ValInt') then
    Result := FValInt
  else
    Result := FChildren.GetIntProperty(Key);
end;
{ @end $6165F8 }

{ @routine $61665C TXCondBehavNode_GetFloatProperty }
function TXCondBehavNode.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'ValFloat') then
    Result := FValFloat
  else
    Result := FChildren.GetFloatProperty(Key);
end;
{ @end $61665C }

{ @routine $6166A4 TXCondBehavNode_GetStringProperty }
function TXCondBehavNode.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'CondEval') then
    Result := cTXCondBehavEval[FCondEval]
  else if SameText(Key, 'CondTyp') then
    Result := cTXCondBehavType[FCondTyp]
  else if SameText(Key, 'CondComp') then
    Result := cTXCondBehavComp[FCondComp]
  else if SameText(Key, 'CondNeg') then
    Result := cTXCondBehavNeg[FCondNeg]
  else if SameText(Key, 'CondLogNext') then
    Result := cTXCondBehavLog[FCondLogNext]
  else if SameText(Key, 'CondLogChildren') then
    Result := cTXCondBehavLog[FCondLogChildren]
  else if SameText(Key, 'StackKey') then
    Result := FStackKey
  else if SameText(Key, 'ValStr') then
    Result := FValStr
  else
    Result := FChildren.GetStringProperty(Key);
end;
{ @end $6166A4 }

{ @routine $616878 TXCondBehavNode_LoadFromStruct }
function TXCondBehavNode.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ChildNode: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    FCondEval := TXCondBehavEval(GetEnumByName(cTXCondBehavEval, Node.ReadAsString('CondEval', cTXCondBehavEval[FCondEval]), Ord(FCondEval)));
    FCondTyp := TXCondBehavType(GetEnumByName(cTXCondBehavType, Node.ReadAsString('CondTyp', cTXCondBehavType[FCondTyp]), Ord(FCondTyp)));
    FCondComp := TXCondBehavComp(GetEnumByName(cTXCondBehavComp, Node.ReadAsString('CondComp', cTXCondBehavComp[FCondComp]), Ord(FCondComp)));
    FCondNeg := TXCondBehavNeg(GetEnumByName(cTXCondBehavNeg, Node.ReadAsString('CondNeg', cTXCondBehavNeg[FCondNeg]), Ord(FCondNeg)));
    FCondLogNext := TXCondBehavLog(GetEnumByName(cTXCondBehavLog, Node.ReadAsString('CondLogNext', cTXCondBehavLog[FCondLogNext]), Ord(FCondLogNext)));
    FCondLogChildren := TXCondBehavLog(GetEnumByName(cTXCondBehavLog, Node.ReadAsString('CondLogChildren', cTXCondBehavLog[FCondLogChildren]), Ord(FCondLogChildren)));
    SetStackKey(Node.ReadAsString('StackKey', FStackKey));
    SetStackInd(Node.ReadAsInteger('StackInd', FStackInd));
    FValInt := Node.ReadAsInteger('ValInt', FValInt);
    FValFloat := Node.ReadAsSingle('ValFloat', FValFloat);
    FValBool := Node.ReadAsBoolean('ValBool', FValBool);
    FValStr := Node.ReadAsString('ValStr', FValStr);
    ChildNode := Node.GetChild('Children');
    if ChildNode <> nil then
      FChildren.LoadFromStruct(ChildNode)
    else
      FChildren.Clear;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $616878 }

{ @routine $616BC0 TXCondBehavNode_SaveToStruct }
function TXCondBehavNode.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.WriteAsString('CondEval', cTXCondBehavEval[FCondEval]);
    Node.WriteAsString('CondTyp', cTXCondBehavType[FCondTyp]);
    Node.WriteAsString('CondComp', cTXCondBehavComp[FCondComp]);
    Node.WriteAsString('CondNeg', cTXCondBehavNeg[FCondNeg]);
    Node.WriteAsString('CondLogNext', cTXCondBehavLog[FCondLogNext]);
    Node.WriteAsString('CondLogChildren', cTXCondBehavLog[FCondLogChildren]);
    Node.WriteAsString('StackKey', FStackKey);
    Node.WriteAsInteger('StackInd', FStackInd);
    Node.WriteAsInteger('ValInt', FValInt);
    Node.WriteAsSingle('ValFloat', FValFloat);
    Node.WriteAsBoolean('ValBool', FValBool);
    Node.WriteAsString('ValStr', FValStr);
    if FChildren.Count > 0 then
      FChildren.SaveToStruct(Node.AddChild('Children'));
    Result := True;
  end
  else
    Result := False;
end;
{ @end $616BC0 }

{ @routine $616DD8 TXCondBehavNode_Evaluate }
function TXCondBehavNode.Evaluate: Boolean;
var
  Machine: TXStateMachine;
  Obj: TXGameObject;
  TargetVal: PtrInt;
begin
  Result := False;
  if FCondEval = cbeAlways then Result := True
  else if FCondEval = cbeEvaluateStack then
  begin
    Machine := GetStateMachine;
    if Machine <> nil then
    begin
      case FCondTyp of
        cbtInteger:
          case FCondComp of
            cbcEqual: Result := Machine.GetIntValueByInd(FStackInd) = FValInt;
            cbcLequal: Result := Machine.GetIntValueByInd(FStackInd) >= FValInt;
            cbcGequal: Result := Machine.GetIntValueByInd(FStackInd) <= FValInt;
            cbcLess: Result := Machine.GetIntValueByInd(FStackInd) > FValInt;
            cbcGreater: Result := Machine.GetIntValueByInd(FStackInd) < FValInt;
            cbcNotequal: Result := Machine.GetIntValueByInd(FStackInd) <> FValInt;
          end;
        cbtFloat:
          case FCondComp of
            cbcEqual: Result := Machine.GetFloatValueByInd(FStackInd) = FValFloat;
            cbcLequal: Result := Machine.GetFloatValueByInd(FStackInd) >= FValFloat;
            cbcGequal: Result := Machine.GetFloatValueByInd(FStackInd) <= FValFloat;
            cbcLess: Result := Machine.GetFloatValueByInd(FStackInd) > FValFloat;
            cbcGreater: Result := Machine.GetFloatValueByInd(FStackInd) < FValFloat;
            cbcNotequal: Result := Machine.GetFloatValueByInd(FStackInd) <> FValFloat;
          end;
        cbtBoolean:
          case FCondComp of
            cbcEqual: Result := Machine.GetBoolValueByInd(FStackInd) = FValBool;
            cbcLequal: Result := Machine.GetBoolValueByInd(FStackInd) >= FValBool;
            cbcGequal: Result := Machine.GetBoolValueByInd(FStackInd) <= FValBool;
            cbcLess: Result := Machine.GetBoolValueByInd(FStackInd) > FValBool;
            cbcGreater: Result := Machine.GetBoolValueByInd(FStackInd) < FValBool;
            cbcNotequal: Result := Machine.GetBoolValueByInd(FStackInd) <> FValBool;
          end;
        cbtString:
          case FCondComp of
            cbcEqual: Result := FValStr = Machine.GetValueByInd(FStackInd);
            cbcLequal: Result := FValStr <= Machine.GetValueByInd(FStackInd);
            cbcGequal: Result := FValStr >= Machine.GetValueByInd(FStackInd);
            cbcLess: Result := FValStr < Machine.GetValueByInd(FStackInd);
            cbcGreater: Result := FValStr > Machine.GetValueByInd(FStackInd);
            cbcNotequal: Result := FValStr <> Machine.GetValueByInd(FStackInd);
          end;
      end;
      if FChildren.Count > 0 then
        case FCondLogChildren of
          cblAnd: Result := Result and FChildren.Evaluate;
          cblOr: Result := Result or FChildren.Evaluate;
        end;
      if FCondNeg = cbnNegative then Result := not Result;
    end
    else Result := False;
  end
  else if FCondEval = cbeEvaluateSTO then
  begin
    Obj := GetGameObject;
    if Obj <> nil then
    begin
      {$IFDEF CPUX86_64}
      if Obj.FStateTargetObject = nil then TargetVal := 0
      else if Obj.FStateTargetObject is TXGroup then TargetVal := GetScriptHandleByGroup(TXGroup(Obj.FStateTargetObject))
      else TargetVal := ScriptObjToHandle(Obj.FStateTargetObject);
      {$ELSE}
      TargetVal := PtrInt(Obj.FStateTargetObject);
      {$ENDIF}
      case FCondComp of
        cbcEqual: Result := FValInt = TargetVal;
        cbcLequal: Result := FValInt <= TargetVal;
        cbcGequal: Result := FValInt >= TargetVal;
        cbcLess: Result := FValInt < TargetVal;
        cbcGreater: Result := FValInt > TargetVal;
        cbcNotequal: Result := FValInt <> TargetVal;
      end;
      if FChildren.Count > 0 then
        case FCondLogChildren of
          cblAnd: Result := Result and FChildren.Evaluate;
          cblOr: Result := Result or FChildren.Evaluate;
        end;
      if FCondNeg = cbnNegative then Result := not Result;
    end
    else Result := False;
  end;
end;
{ @end $616DD8 }

{ @routine $6172A4 TXCondBehavList_WriteToFiler }
procedure TXCondBehavList.WriteToFiler(Writer: TWriter);
var
  Index: Integer;
  Item: TXCondBehavNode;
begin
  Writer.WriteInteger(Count);
  for Index := 0 to Count - 1 do
  begin
    Item := Get(Index);
    Item.WriteToFiler(Writer);
  end;
end;
{ @end $6172A4 }

{ @routine $6172E8 TXCondBehavList_ReadFromFiler }
procedure TXCondBehavList.ReadFromFiler(Reader: TReader);
var
  Index: Integer;
  Item: TXCondBehavNode;
begin
  Clear;
  for Index := 0 to Reader.ReadInteger - 1 do
  begin
    Item := Add;
    Item.ReadFromFiler(Reader);
  end;
end;
{ @end $6172E8 }

{ @routine $61731C TXCondBehavList_GetGameObject }
function TXCondBehavList.GetGameObject: TXGameObject;
begin
  if FOwner <> nil then
    Result := FOwner.GetGameObject
  else
    Result := nil;
end;
{ @end $61731C }

{ @routine $617330 TXCondBehavList_GetStateMachine }
function TXCondBehavList.GetStateMachine: TXStateMachine;
begin
  if FOwner <> nil then
    Result := FOwner.GetStateMachine
  else
    Result := nil;
end;
{ @end $617330 }

{ @routine $617344 TXCondBehavList_Create }
constructor TXCondBehavList.Create(AOwner: TXConditionMachineBehaviour);
begin
  FOwner := AOwner;
  FItems := TPersistentObjectList.Create;
end;
{ @end $617344 }

{ @routine $617384 TXCondBehavList_Destroy }
destructor TXCondBehavList.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;
{ @end $617384 }

{ @routine $6173B8 TXCondBehavList_Assign }
procedure TXCondBehavList.Assign(Source: TXCondBehavList);
var
  Index: Integer;
begin
  if Source <> nil then
  begin
    FOwner := Source.FOwner;
    Clear;
    for Index := 0 to Source.Count - 1 do
      Add.Assign(Source.Get(Index));
  end;
end;
{ @end $6173B8 }

{ @routine $617404 TXCondBehavList_GetOrCreateIndex }
procedure TXCondBehavList.GetOrCreateIndex(var Index: Integer);
begin
  if Index < 0 then Index := 0;
  if Count <= Index then
  begin
    Index := Count;
    Add;
  end;
end;
{ @end $617404 }

{ @routine $617434 TXCondBehavList_SetBoolProperty }
procedure TXCondBehavList.SetBoolProperty(const Key: AnsiString; Value: Boolean);
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'ValBool') then
  begin
    GetOrCreateIndex(Index);
    Get(Index).SetBoolProperty(Tail, Value);
  end;
end;
{ @end $617434 }

{ @routine $6174CC TXCondBehavList_SetIntProperty }
procedure TXCondBehavList.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'StackInd') or
       SameText(Name, 'ValInt') then
  begin
    GetOrCreateIndex(Index);
    Get(Index).SetIntProperty(Tail, Value);
  end;
end;
{ @end $6174CC }

{ @routine $61758C TXCondBehavList_SetFloatProperty }
procedure TXCondBehavList.SetFloatProperty(const Key: AnsiString; Value: Single);
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'ValFloat') then
  begin
    GetOrCreateIndex(Index);
    Get(Index).SetFloatProperty(Tail, Value);
  end;
end;
{ @end $61758C }

{ @routine $617628 TXCondBehavList_SetStringProperty }
procedure TXCondBehavList.SetStringProperty(const Key: AnsiString; const Value: AnsiString);
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  if SameText(Key, 'Clear') then
    Clear
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'CondEval') or
       SameText(Name, 'CondTyp') or
       SameText(Name, 'CondComp') or
       SameText(Name, 'CondNeg') or
       SameText(Name, 'CondLogNext') or
       SameText(Name, 'CondLogChildren') or
       SameText(Name, 'StackKey') or
       SameText(Name, 'ValStr') or
       SameText(Name, 'Clear') or
       SameText(Name, 'Delete') then
    begin
      if SameText(Tail, 'Clear') then
      begin
        if (Index >= 0) and (Index < Count) then
          Get(Index).SetStringProperty(Tail, Value);
      end
      else if SameText(Tail, 'Delete') then
      begin
        if (Index >= 0) and (Index < Count) then
          Delete(Index);
      end
      else
      begin
        GetOrCreateIndex(Index);
        Get(Index).SetStringProperty(Tail, Value);
      end;
    end;
  end;
end;
{ @end $617628 }

{ @routine $617894 TXCondBehavList_GetBoolProperty }
function TXCondBehavList.GetBoolProperty(const Key: AnsiString): Boolean;
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'ValBool') then
  begin
    if (Index >= 0) and (Index < Count) then
      Result := Get(Index).GetBoolProperty(Tail)
    else
      Result := False;
  end
  else
    Result := False;
end;
{ @end $617894 }

{ @routine $617930 TXCondBehavList_GetIntProperty }
function TXCondBehavList.GetIntProperty(const Key: AnsiString): Integer;
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'StackInd') or
       SameText(Name, 'ValInt') then
  begin
    if (Index >= 0) and (Index < Count) then
      Result := Get(Index).GetIntProperty(Tail)
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $617930 }

{ @routine $6179F4 TXCondBehavList_GetFloatProperty }
function TXCondBehavList.GetFloatProperty(const Key: AnsiString): Single;
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if SameText(Name, 'ValFloat') then
  begin
    if (Index >= 0) and (Index < Count) then
      Result := Get(Index).GetFloatProperty(Tail)
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $6179F4 }

{ @routine $617AA0 TXCondBehavList_GetStringProperty }
function TXCondBehavList.GetStringProperty(const Key: AnsiString): AnsiString;
var
  Name, Tail: AnsiString;
  Index: Integer;
begin
  if SameText(Key, 'Clear') then
  begin
    Clear;
    Result := '';
  end
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'CondEval') or
       SameText(Name, 'CondTyp') or
       SameText(Name, 'CondComp') or
       SameText(Name, 'CondNeg') or
       SameText(Name, 'CondLogNext') or
       SameText(Name, 'CondLogChildren') or
       SameText(Name, 'StackKey') or
       SameText(Name, 'ValStr') or
       SameText(Name, 'Clear') or
       SameText(Name, 'Delete') then
    begin
      if (Index >= 0) and (Index < Count) then
        begin
          if SameText(Tail, 'Delete') then
          begin
            Delete(Index);
            Result := '';
          end
          else
            Result := Get(Index).GetStringProperty(Tail);
        end
      else
        Result := '';
    end
    else
      Result := '';
  end;
end;
{ @end $617AA0 }

{ @routine $617CDC TXCondBehavList_LoadFromStruct }
function TXCondBehavList.LoadFromStruct(Node: TOSWParserStruct): Boolean;
// The native function leaves its result unassigned.
var
  Index: Integer;
  Entry: TOSWParserStruct;
  Item: TXCondBehavNode;
begin
  Clear;
  if Node <> nil then
    for Index := 0 to Node.GetCount - 1 do
    begin
      Entry := Node.GetChildByIndex(Index);
      Item := Add;
      Item.LoadFromStruct(Entry);
    end;
end;
{ @end $617CDC }

{ @routine $617D30 TXCondBehavList_SaveToStruct }
function TXCondBehavList.SaveToStruct(Node: TOSWParserStruct): Boolean;
// The native function leaves its result unassigned.
var
  Index: Integer;
  Entry: TOSWParserStruct;
  Item: TXCondBehavNode;
begin
  if Node <> nil then
    for Index := 0 to Count - 1 do
    begin
      Entry := Node.AddChild('*');
      Item := Get(Index);
      Item.SaveToStruct(Entry);
    end;
end;
{ @end $617D30 }

{ @routine $617D90 TXCondBehavList_Evaluate }
function TXCondBehavList.Evaluate: Boolean;
var
  Index: Integer;
  Logic: TXCondBehavLog;
  Node: TXCondBehavNode;
begin
  Result := True;
  Logic := cblAnd;
  for Index := 0 to Count - 1 do
  begin
    Node := Get(Index);
    case Logic of
      cblAnd: Result := Result and Node.Evaluate;
      cblOr: Result := Result or Node.Evaluate;
    end;
    Logic := Node.FCondLogNext;
  end;
end;
{ @end $617D90 }

{ @routine $617E14 TXCondBehavList_Get }
function TXCondBehavList.Get(Index: Integer): TXCondBehavNode;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXCondBehavNode(FItems.Get(Index))
  else
    Result := nil;
end;
{ @end $617E14 }

{ @routine $617E38 TXCondBehavList_Add }
function TXCondBehavList.Add: TXCondBehavNode;
begin
  Result := TXCondBehavNode.Create(Self);
  FItems.Add(Result);
end;
{ @end $617E38 }

{ @routine $617E5C TXCondBehavList_Delete }
procedure TXCondBehavList.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
    FItems.DeleteAndFree(Index);
end;
{ @end $617E5C }

function TXCondBehavList.Remove(Item: TXCondBehavNode): Integer;
begin
  Result := FItems.RemoveAndFree(Item);
end;

{ @routine $617E74 TXCondBehavList_Clear }
procedure TXCondBehavList.Clear;
begin
  FItems.Clean;
end;
{ @end $617E74 }

{ @routine $617E80 TXCondBehavList_Count }
function TXCondBehavList.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $617E80 }

function TXCondBehavList.IndexOf(Item: TXCondBehavNode): Integer;
begin
  Result := FItems.IndexOf(Item);
end;

{ @routine $617E88 TXConditionMachineBehaviour_WriteToFiler }
procedure TXConditionMachineBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FStateIndex);
  Writer.WriteString(GetStateName);
  Writer.WriteInteger(FInterval);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteBoolean(FEnabled);
  Writer.WriteSingle(FProgressLastTime);
  FConditions.WriteToFiler(Writer);
end;
{ @end $617E88 }

{ @routine $617F2C TXConditionMachineBehaviour_ReadFromFiler }
procedure TXConditionMachineBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStateIndex := Reader.ReadInteger;
  SetStateName(Reader.ReadString);
  FInterval := Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FEnabled := Reader.ReadBoolean;
  FProgressLastTime := Reader.ReadSingle;
  FConditions.ReadFromFiler(Reader);
end;
{ @end $617F2C }

procedure TXConditionMachineBehaviour.SetCustomMachine(Machine: TXStateMachine);
begin
  FStateMachine := Machine;
end;

{ @routine $617FCC TXConditionMachineBehaviour_GetStateName }
function TXConditionMachineBehaviour.GetStateName: AnsiString;
begin
  if GetStateMachine <> nil then
    Result := GetStateMachine.StateNameByIndex(FStateIndex)
  else Result := '';
end;
{ @end $617FCC }

{ @routine $617FFC TXConditionMachineBehaviour_SetStateName }
procedure TXConditionMachineBehaviour.SetStateName(const Value: AnsiString);
begin
  if GetStateMachine <> nil then
    FStateIndex := GetStateMachine.IndexOfState(Value);
end;
{ @end $617FFC }

{ @routine $618024 TXConditionMachineBehaviour_GetGameObject }
function TXConditionMachineBehaviour.GetGameObject: TXGameObject;
begin
  if OwnerBaseSceneObject is TXGameObject then
    Result := TXGameObject(OwnerBaseSceneObject)
  else
    Result := nil;
end;
{ @end $618024 }

{ @routine $61804C TXConditionMachineBehaviour_GetStateMachine }
function TXConditionMachineBehaviour.GetStateMachine: TXStateMachine;
begin
  if FStateMachine <> nil then Result := FStateMachine
  else
    if OwnerBaseSceneObject is TXGameObject then Result := TXGameObject(OwnerBaseSceneObject).GetStateMachine
    else Result := nil;
end;
{ @end $61804C }

{ @routine $618080 TXConditionMachineBehaviour_Create }
constructor TXConditionMachineBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FStateMachine := nil;
  FStateIndex := -1;
  FInterval := 500;
  FDeltaTime := 0;
  FEnabled := True;
  FConditions := TXCondBehavList.Create(Self);
  FProgressLastTime := 0;
end;
{ @end $618080 }

{ @routine $6180EC TXConditionMachineBehaviour_Destroy }
destructor TXConditionMachineBehaviour.Destroy;
begin
  FConditions.Destroy;
  inherited Destroy;
end;
{ @end $6180EC }

{ @routine $61811C TXConditionMachineBehaviour_Assign }
procedure TXConditionMachineBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXConditionMachineBehaviour then
    with TXConditionMachineBehaviour(Source) do
    begin
      Self.FStateMachine := FStateMachine;
      Self.FStateIndex := FStateIndex;
      Self.FInterval := FInterval;
      Self.FDeltaTime := FDeltaTime;
      Self.FEnabled := FEnabled;
      Self.FConditions.Assign(FConditions);
      Self.FProgressLastTime := FProgressLastTime;
    end;
  inherited Assign(Source);
end;
{ @end $61811C }

{ @routine $618178 TXConditionMachineBehaviour_FriendlyName }
class function TXConditionMachineBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXConditionMachineBehaviour';
end;
{ @end $618178 }

{ @routine $6181B0 TXConditionMachineBehaviour_FriendlyDescription }
class function TXConditionMachineBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXConditionMachineBehaviour Description';
end;
{ @end $6181B0 }

{ @routine $6181F4 TXConditionMachineBehaviour_UniqueItem }
class function TXConditionMachineBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $6181F4 }

{ @routine $6181F8 TXConditionMachineBehaviour_SetBoolProperty }
procedure TXConditionMachineBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enabled') then
    FEnabled := Value
  else
    FConditions.SetBoolProperty(Key, Value);
end;
{ @end $6181F8 }

{ @routine $618238 TXConditionMachineBehaviour_SetIntProperty }
procedure TXConditionMachineBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'CustomMachine') or SameText(Key, 'StateMachine') then
    FStateMachine := TXStateMachine(BehaviourScriptHandleToObj(Value, TXStateMachine))
  else if SameText(Key, 'StateIndex') then FStateIndex := Value
  else if SameText(Key, 'Interval') then FInterval := Value
  else FConditions.SetIntProperty(Key, Value);
end;
{ @end $618238 }

{ @routine $618314 TXConditionMachineBehaviour_SetFloatProperty }
procedure TXConditionMachineBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'DeltaTime') then
    FDeltaTime := Value
  else if SameText(Key, 'ProgressLastTime') then
    FProgressLastTime := Value
  else
    FConditions.SetFloatProperty(Key, Value);
end;
{ @end $618314 }

{ @routine $618394 TXConditionMachineBehaviour_SetStringProperty }
procedure TXConditionMachineBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'StateName') then
    SetStateName(Value)
  else
    FConditions.SetStringProperty(Key, Value);
end;
{ @end $618394 }

{ @routine $618418 TXConditionMachineBehaviour_GetBoolProperty }
function TXConditionMachineBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'Evaluate') then
    Result := Evaluate
  else
    Result := FConditions.GetBoolProperty(Key);
end;
{ @end $618418 }

{ @routine $618480 TXConditionMachineBehaviour_GetIntProperty }
function TXConditionMachineBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'CustomMachine') or SameText(Key, 'StateMachine') then
    Result := BehaviourObjToScriptHandle(GetStateMachine)
  else if SameText(Key, 'StateIndex') then
    Result := FStateIndex
  else if SameText(Key, 'Interval') then
    Result := FInterval
  else
    Result := FConditions.GetIntProperty(Key);
end;
{ @end $618480 }

{ @routine $618540 TXConditionMachineBehaviour_GetFloatProperty }
function TXConditionMachineBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'DeltaTime') then
    Result := FDeltaTime
  else if SameText(Key, 'ProgressLastTime') then
    Result := FProgressLastTime
  else
    Result := FConditions.GetFloatProperty(Key);
end;
{ @end $618540 }

{ @routine $6185C0 TXConditionMachineBehaviour_GetStringProperty }
function TXConditionMachineBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'StateName') then
    Result := GetStateName
  else
    Result := FConditions.GetStringProperty(Key);
end;
{ @end $6185C0 }

{ @routine $618608 TXConditionMachineBehaviour_LoadFromStruct }
function TXConditionMachineBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FStateIndex := Node.ReadAsInteger('StateIndex', FStateIndex);
    SetStateName(Node.ReadAsString('StateName', GetStateName));
    FInterval := Node.ReadAsInteger('Interval', FInterval);
    FDeltaTime := Node.ReadAsSingle('DeltaTime', FDeltaTime);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    FProgressLastTime := Node.ReadAsSingle('ProgressLastTime', FProgressLastTime);
    FConditions.LoadFromStruct(Node.GetChild('Conditions'));
    Result := True;
  end;
end;
{ @end $618608 }

{ @routine $6187C0 TXConditionMachineBehaviour_SaveToStruct }
function TXConditionMachineBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsInteger('StateIndex', FStateIndex);
    Node.WriteAsString('StateName', GetStateName);
    Node.WriteAsInteger('Interval', FInterval);
    Node.WriteAsSingle('DeltaTime', FDeltaTime);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Node.WriteAsSingle('ProgressLastTime', FProgressLastTime);
    FConditions.SaveToStruct(Node.AddChild('Conditions'));
    Result := True;
  end;
end;
{ @end $6187C0 }

{ @routine $61899C TXConditionMachineBehaviour_Evaluate }
function TXConditionMachineBehaviour.Evaluate: Boolean;
begin
  Result := FConditions.Evaluate;
end;
{ @end $61899C }

{ @routine $6189A8 TXConditionMachineBehaviour_DoProgress }
procedure TXConditionMachineBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  TimeLeft: Single;
begin
  if (ProgressTime.NewTime > FProgressLastTime) and (GetStateMachine <> nil) and
    (FInterval > 0) and FEnabled and (FStateIndex >= 0) and
    (GetStateMachine.StateCount > FStateIndex) then
  begin
    FDeltaTime := ActiveManager.GetCurrentIntervalFactor * (ProgressTime.DeltaTime * 1000) / FInterval + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      TimeLeft := Frac(FDeltaTime);
      if Evaluate then
      begin
        with GetStateMachine do
        begin
          SetCurrentIndex(Self.FStateIndex);
          FTagObjectByStateMachine := PtrInt(Self.OwnerBaseSceneObject);
          DirectEvaluate;
        end;
      end;
      FDeltaTime := TimeLeft;
    end;
    FProgressLastTime := ProgressTime.NewTime;
  end;
end;
{ @end $6189A8 }

{ @routine $618A88 TXProgressStateMachineBehaviour_WriteToFiler }
procedure TXProgressStateMachineBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FStatic);
  if Assigned(FStateMachine) then Writer.WriteString(FStateMachine.FFileScript) else Writer.WriteString('');
  Writer.WriteString(GetStateName);
  Writer.WriteInteger(FInterval);
  Writer.WriteBoolean(FEnabled);
end;
{ @end $618A88 }

{ @routine $618B24 TXProgressStateMachineBehaviour_ReadFromFiler }
procedure TXProgressStateMachineBehaviour.ReadFromFiler(Reader: TReader);
var
  FileName: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStatic := Reader.ReadBoolean;
  FileName := Reader.ReadString;
  if OwnerBaseSceneObject <> nil then
  begin
    if FStatic then SetStateMachineAsStatic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(FileName))
    else SetStateMachineAsDynamic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(FileName));
  end;
  SetStateName(Reader.ReadString);
  FInterval := Reader.ReadInteger;
  FEnabled := Reader.ReadBoolean;
end;
{ @end $618B24 }

{ @routine $618C00 TXProgressStateMachineBehaviour_ReleaseStateMachine }
procedure TXProgressStateMachineBehaviour.ReleaseStateMachine;
begin
  if Assigned(FStateMachine) then
  begin
    if not FStatic then
      FStateMachine.Free;
    FStateMachine := nil;
  end;
end;
{ @end $618C00 }

{ @routine $618C1C TXProgressStateMachineBehaviour_SetStateMachineAsStatic }
procedure TXProgressStateMachineBehaviour.SetStateMachineAsStatic(Machine: TXStateMachine);
begin
  ReleaseStateMachine;
  FStateMachine := Machine;
  FStatic := True;
end;
{ @end $618C1C }

{ @routine $618C34 TXProgressStateMachineBehaviour_SetStateMachineAsDynamic }
procedure TXProgressStateMachineBehaviour.SetStateMachineAsDynamic(Machine: TXStateMachine);
begin
  ReleaseStateMachine;
  FStateMachine := TXStateMachine.Create;
  FStateMachine.Assign(Machine);
  FStatic := False;
end;
{ @end $618C34 }

{ @routine $618C64 TXProgressStateMachineBehaviour_GetStateName }
function TXProgressStateMachineBehaviour.GetStateName: AnsiString;
begin
  if Assigned(FStateMachine) and (FStateIndex >= 0) and (FStateIndex < FStateMachine.StateCount) then
    Result := FStateMachine.GetStates(FStateIndex).FName
  else Result := '';
end;
{ @end $618C64 }

{ @routine $618CA8 TXProgressStateMachineBehaviour_SetStateName }
procedure TXProgressStateMachineBehaviour.SetStateName(const Value: AnsiString);
begin
  if Assigned(FStateMachine) then FStateIndex := FStateMachine.IndexOfState(Value);
end;
{ @end $618CA8 }

{ @routine $618CC8 TXProgressStateMachineBehaviour_SetStatic }
procedure TXProgressStateMachineBehaviour.SetStatic(Value: Boolean);
begin
  if (Value <> FStatic) and Assigned(FStateMachine) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if Value then SetStateMachineAsStatic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(FStateMachine.FFileScript))
    else SetStateMachineAsDynamic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(FStateMachine.FFileScript));
  end;
end;
{ @end $618CC8 }

{ @routine $618D38 TXProgressStateMachineBehaviour_Create }
constructor TXProgressStateMachineBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FStateMachine := nil;
  FStateIndex := -1;
  FInterval := 1000;
  FDeltaTime := 0;
  FStatic := True;
  FEnabled := True;
end;
{ @end $618D38 }

{ @routine $618D90 TXProgressStateMachineBehaviour_Destroy }
destructor TXProgressStateMachineBehaviour.Destroy;
begin
  ReleaseStateMachine;
  inherited Destroy;
end;
{ @end $618D90 }

{ @routine $618DBC TXProgressStateMachineBehaviour_Assign }
procedure TXProgressStateMachineBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXProgressStateMachineBehaviour then
  begin
    ReleaseStateMachine;
    with TXProgressStateMachineBehaviour(Source) do
    begin
      Self.FStatic := FStatic;
      Self.FStateIndex := FStateIndex;
      Self.FInterval := FInterval;
      Self.FDeltaTime := FDeltaTime;
      Self.FEnabled := FEnabled;
      if Self.FStatic then
        Self.SetStateMachineAsStatic(FStateMachine)
      else
        Self.SetStateMachineAsDynamic(FStateMachine);
    end;
  end;
  inherited Assign(Source);
end;
{ @end $618DBC }

{ @routine $618E24 TXProgressStateMachineBehaviour_FriendlyName }
class function TXProgressStateMachineBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXProgressStateMachineBehaviour';
end;
{ @end $618E24 }

{ @routine $618E60 TXProgressStateMachineBehaviour_FriendlyDescription }
class function TXProgressStateMachineBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXProgressStateMachineBehaviour Description';
end;
{ @end $618E60 }

{ @routine $618EA8 TXProgressStateMachineBehaviour_UniqueItem }
class function TXProgressStateMachineBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $618EA8 }

{ @routine $618EAC TXProgressStateMachineBehaviour_SetBoolProperty }
procedure TXProgressStateMachineBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enabled') then FEnabled := Value
  else if SameText(Key, 'Static') then SetStatic(Value);
end;
{ @end $618EAC }

{ @routine $618F08 TXProgressStateMachineBehaviour_SetIntProperty }
procedure TXProgressStateMachineBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'StateIndex') then
    FStateIndex := Value
  else if SameText(Key, 'Interval') then
    FInterval := Value;
end;
{ @end $618F08 }

{ @routine $618FB8 TXProgressStateMachineBehaviour_SetStringProperty }
procedure TXProgressStateMachineBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
  // @nested $618F68 GetStateMachineFromValue
  function GetStateMachineFromValue: TXStateMachine; // @addr $618F68
  begin
    if (Value = '') and (TXGameObject(OwnerBaseSceneObject).GetStateMachine <> nil) then Result := TXGameObject(OwnerBaseSceneObject).GetStateMachine
    else Result := TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(Value);
  end;
begin
  if OwnerBaseSceneObject is TXGameObject then
  begin
    if SameText(Key, 'StateMachineAsStatic') then SetStateMachineAsStatic(GetStateMachineFromValue)
    else if SameText(Key, 'StateMachineAsDynamic') then SetStateMachineAsDynamic(GetStateMachineFromValue)
    else if SameText(Key, 'StateName') then SetStateName(Value);
  end;
end;
{ @end $618FB8 }

{ @routine $6190CC TXProgressStateMachineBehaviour_GetBoolProperty }
function TXProgressStateMachineBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'Static') then
    Result := FStatic
  else
    Result := False;
end;
{ @end $6190CC }

{ @routine $619124 TXProgressStateMachineBehaviour_GetIntProperty }
function TXProgressStateMachineBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'StateIndex') then
    Result := FStateIndex
  else if SameText(Key, 'Interval') then
    Result := FInterval
  else if SameText(Key, 'StateMachine') then
    Result := BehaviourObjToScriptHandle(FStateMachine)
  else
    Result := 0;
end;
{ @end $619124 }

{ @routine $6191B0 TXProgressStateMachineBehaviour_GetStringProperty }
function TXProgressStateMachineBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'StateName') then Result := GetStateName
  else if (SameText(Key, 'StateMachineAsStatic') or SameText(Key, 'StateMachineAsDynamic') or SameText(Key, 'StateMachine')) and Assigned(FStateMachine) then
    Result := FStateMachine.FFileScript
  else Result := '';
end;
{ @end $6191B0 }

{ @routine $619290 TXProgressStateMachineBehaviour_LoadFromStruct }
function TXProgressStateMachineBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if (Node <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    if Node.ReadAsBoolean('Static', False) then SetStateMachineAsStatic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(Node.ReadAsString('StateMachine', '')))
    else SetStateMachineAsDynamic(TXGameObject(OwnerBaseSceneObject).GetStateMachineLibrary.GetOrAdd(Node.ReadAsString('StateMachine', '')));
    SetStateName(Node.ReadAsString('StateName', GetStateName));
    FInterval := Node.ReadAsInteger('Interval', FInterval);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    Result := True;
  end;
end;
{ @end $619290 }

{ @routine $619454 TXProgressStateMachineBehaviour_SaveToStruct }
function TXProgressStateMachineBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('Static', FStatic);
    if Assigned(FStateMachine) then Node.WriteAsString('StateMachine', FStateMachine.FFileScript);
    Node.WriteAsString('StateName', GetStateName);
    Node.WriteAsInteger('Interval', FInterval);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Result := True;
  end;
end;
{ @end $619454 }

{ @routine $6195DC TXProgressStateMachineBehaviour_DoProgress }
procedure TXProgressStateMachineBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  TimeLeft: Single;
  Machine: TXStateMachine;
begin
  if (ProgressTime.NewTime > FProgressLastTime) and (FStateMachine <> nil) and
    (FInterval > 0) and FEnabled and (FStateIndex >= 0) and
    (FStateMachine.StateCount > FStateIndex) then
  begin
    FDeltaTime := ActiveManager.GetCurrentIntervalFactor * (ProgressTime.DeltaTime * 1000) / FInterval + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      TimeLeft := Frac(FDeltaTime);
      Machine := FStateMachine;
      Machine.SetCurrentIndex(FStateIndex);
      Machine.FTagObjectByStateMachine := PtrInt(OwnerBaseSceneObject);
      Machine.DirectEvaluate;
      FDeltaTime := TimeLeft;
    end;
    FProgressLastTime := ProgressTime.NewTime;
  end;
end;
{ @end $6195DC }

{ @routine $619698 TXRayCastBehaviour_Create }
constructor TXRayCastBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FAxis1 := TXRayCastBehaviourAxis.Create(Self);
  FAxis2 := TXRayCastBehaviourAxis.Create(Self);
end;
{ @end $619698 }

{ @routine $6196F0 TXRayCastBehaviour_Destroy }
destructor TXRayCastBehaviour.Destroy;
begin
  FAxis1.Free;
  FAxis2.Free;
  inherited Destroy;
end;
{ @end $6196F0 }

{ @routine $619728 TXRayCastBehaviour_Assign }
procedure TXRayCastBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXRayCastBehaviour then
    with TXRayCastBehaviour(Source) do
    begin
      Self.FAxis1.Assign(FAxis1);
      Self.FAxis2.Assign(FAxis2);
    end;
  inherited Assign(Source);
end;
{ @end $619728 }

{ @routine $619768 TXRayCastBehaviour_DoProgress }
procedure TXRayCastBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Up, Direction, Across, Front, Rear: TAffineVector;
begin
  if Assigned(FOnTerrainHeight) then
  begin
    FAxis1.ProcessAxis(ProgressTime);
    FAxis2.ProcessAxis(ProgressTime);
    Up := OwnerBaseSceneObject.FUp.GetAsAffineVector;
    Direction := OwnerBaseSceneObject.FDirection.GetAsAffineVector;
    Across := VectorCrossProduct(Direction, Up);
    NormalizeVector(Across);
    Direction := VectorCrossProduct(FAxis2.FDirection, FAxis1.FDirection);
    Up := VectorCrossProduct(Across, Direction);
    Front := VectorAdd(FAxis1.FWheelLeft.FWorldPosition, FAxis1.FWheelRight.FWorldPosition);
    Rear := VectorAdd(FAxis2.FWheelLeft.FWorldPosition, FAxis2.FWheelRight.FWorldPosition);
    Front := VectorAdd(Front, Rear);
    OwnerBaseSceneObject.FPosition.SetAsAffineVector(VectorScale(Front, 0.25));
    OwnerBaseSceneObject.FUp.SetAsAffineVector(Up);
    OwnerBaseSceneObject.FDirection.SetAsAffineVector(Direction);
    if OwnerBaseSceneObject is TXGameObject then TXGameObject(OwnerBaseSceneObject).FDirectionCacheDirty := True;
  end;
end;
{ @end $619768 }

{ @routine $6198C0 TXRayCastBehaviour_FriendlyDescription }
class function TXRayCastBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Multiple points raycast behaviour';
end;
{ @end $6198C0 }

{ @routine $619900 TXRayCastBehaviour_FriendlyName }
class function TXRayCastBehaviour.FriendlyName: AnsiString;
begin
  Result := 'MultipleRayCast';
end;
{ @end $619900 }

{ @routine $61992C TXRayCastBehaviour_UniqueItem }
class function TXRayCastBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $61992C }

{ @routine $619930 TXRayCastBehaviour_ReadFromFiler }
procedure TXRayCastBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FAxis1.ReadFromFiler(Reader);
  FAxis2.ReadFromFiler(Reader);
end;
{ @end $619930 }

{ @routine $619960 TXRayCastBehaviour_WriteToFiler }
procedure TXRayCastBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FAxis1.WriteToFiler(Writer);
  FAxis2.WriteToFiler(Writer);
end;
{ @end $619960 }

{ @routine $619990 TXRayCastBehaviour_LoadFromStruct }
function TXRayCastBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FAxis1.LoadFromStruct(Node.GetChild('Axis1'));
    FAxis2.LoadFromStruct(Node.GetChild('Axis2'));
    Result := True;
  end;
end;
{ @end $619990 }

{ @routine $619A5C TXRayCastBehaviour_SaveToStruct }
function TXRayCastBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    FAxis1.SaveToStruct(Node.AddChild('Axis1'));
    FAxis2.SaveToStruct(Node.AddChild('Axis2'));
    Result := True;
  end;
end;
{ @end $619A5C }

{ @routine $619B58 TXRayCastBehaviour_SetFloatProperty }
procedure TXRayCastBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'Axis1WheelLeftMin') then
    FAxis1.FWheelLeft.FMin := Value
  else if SameText(Key, 'Axis1WheelLeftMax') then
    FAxis1.FWheelLeft.FMax := Value
  else if SameText(Key, 'Axis1WheelLeftStiffness') then
    FAxis1.FWheelLeft.FStiffness := Value
  else if SameText(Key, 'Axis1WheelRightMin') then
    FAxis1.FWheelRight.FMin := Value
  else if SameText(Key, 'Axis1WheelRightMax') then
    FAxis1.FWheelRight.FMax := Value
  else if SameText(Key, 'Axis1WheelRightStiffness') then
    FAxis1.FWheelRight.FStiffness := Value
  else if SameText(Key, 'Axis2WheelLeftMin') then
    FAxis2.FWheelLeft.FMin := Value
  else if SameText(Key, 'Axis2WheelLeftMax') then
    FAxis2.FWheelLeft.FMax := Value
  else if SameText(Key, 'Axis2WheelLeftStiffness') then
    FAxis2.FWheelLeft.FStiffness := Value
  else if SameText(Key, 'Axis2WheelRightMin') then
    FAxis2.FWheelRight.FMin := Value
  else if SameText(Key, 'Axis2WheelRightMax') then
    FAxis2.FWheelRight.FMax := Value
  else if SameText(Key, 'Axis2WheelRightStiffness') then
    FAxis2.FWheelRight.FStiffness := Value;
end;
{ @end $619B58 }

{ @routine $619E4C TXRayCastBehaviour_SetStringProperty }
procedure TXRayCastBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $619E4C }

{ @routine $619EBC TXRayCastBehaviour_SetAffineVectorProperty }
procedure TXRayCastBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Axis1Dir') then
    SetVector(FAxis1.FDirection, X, Y, Z)
  else if SameText(Key, 'Axis1WheelLeftPosition') then
    SetVector(FAxis1.FWheelLeft.FPosition, X, Y, Z)
  else if SameText(Key, 'Axis1WheelRightPosition') then
    SetVector(FAxis1.FWheelRight.FPosition, X, Y, Z)
  else if SameText(Key, 'Axis2Dir') then
    SetVector(FAxis2.FDirection, X, Y, Z)
  else if SameText(Key, 'Axis2WheelLeftPosition') then
    SetVector(FAxis2.FWheelLeft.FPosition, X, Y, Z)
  else if SameText(Key, 'Axis2WheelRightPosition') then
    SetVector(FAxis2.FWheelRight.FPosition, X, Y, Z);
end;
{ @end $619EBC }

{ @routine $61A068 TXRayCastBehaviour_GetFloatProperty }
function TXRayCastBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Axis1WheelLeftMin') then
    Result := FAxis1.FWheelLeft.FMin
  else if SameText(Key, 'Axis1WheelLeftMax') then
    Result := FAxis1.FWheelLeft.FMax
  else if SameText(Key, 'Axis1WheelLeftStiffness') then
    Result := FAxis1.FWheelLeft.FStiffness
  else if SameText(Key, 'Axis1WheelRightMin') then
    Result := FAxis1.FWheelRight.FMin
  else if SameText(Key, 'Axis1WheelRightMax') then
    Result := FAxis1.FWheelRight.FMax
  else if SameText(Key, 'Axis1WheelRightStiffness') then
    Result := FAxis1.FWheelRight.FStiffness
  else if SameText(Key, 'Axis2WheelLeftMin') then
    Result := FAxis2.FWheelLeft.FMin
  else if SameText(Key, 'Axis2WheelLeftMax') then
    Result := FAxis2.FWheelLeft.FMax
  else if SameText(Key, 'Axis2WheelLeftStiffness') then
    Result := FAxis2.FWheelLeft.FStiffness
  else if SameText(Key, 'Axis2WheelRightMin') then
    Result := FAxis2.FWheelRight.FMin
  else if SameText(Key, 'Axis2WheelRightMax') then
    Result := FAxis2.FWheelRight.FMax
  else if SameText(Key, 'Axis2WheelRightStiffness') then
    Result := FAxis2.FWheelRight.FStiffness
  else
    Result := 0;
end;
{ @end $61A068 }

{ @routine $61A360 TXRayCastBehaviour_GetStringProperty }
function TXRayCastBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $61A360 }

{ @routine $61A3A0 TXRayCastBehaviour_GetAffineVectorProperty }
procedure TXRayCastBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Axis1Dir') then
  begin
    X := FAxis1.FDirection[0];
    Y := FAxis1.FDirection[1];
    Z := FAxis1.FDirection[2];
  end
  else if SameText(Key, 'Axis1WheelLeftPosition') then
  begin
    X := FAxis1.FWheelLeft.FPosition[0];
    Y := FAxis1.FWheelLeft.FPosition[1];
    Z := FAxis1.FWheelLeft.FPosition[2];
  end
  else if SameText(Key, 'Axis1WheelRightPosition') then
  begin
    X := FAxis1.FWheelRight.FPosition[0];
    Y := FAxis1.FWheelRight.FPosition[1];
    Z := FAxis1.FWheelRight.FPosition[2];
  end
  else if SameText(Key, 'Axis2Dir') then
  begin
    X := FAxis2.FDirection[0];
    Y := FAxis2.FDirection[1];
    Z := FAxis2.FDirection[2];
  end
  else if SameText(Key, 'Axis2WheelLeftPosition') then
  begin
    X := FAxis2.FWheelLeft.FPosition[0];
    Y := FAxis2.FWheelLeft.FPosition[1];
    Z := FAxis2.FWheelLeft.FPosition[2];
  end
  else if SameText(Key, 'Axis2WheelRightPosition') then
  begin
    X := FAxis2.FWheelRight.FPosition[0];
    Y := FAxis2.FWheelRight.FPosition[1];
    Z := FAxis2.FWheelRight.FPosition[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $61A3A0 }

{ @routine $61A594 TXMoveRotateWaveBehaviour_WriteToFiler }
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
  Writer.Write(FWaveSinCosX, SizeOf(FWaveSinCosX));
  Writer.Write(FWaveSinCosY, SizeOf(FWaveSinCosY));
  Writer.Write(FWaveSinCosZ, SizeOf(FWaveSinCosZ));
  Writer.WriteBoolean(FEnabled);
  Writer.WriteBoolean(FForceMatrixOnDestroy);
  Writer.WriteString(FOnStatePathTravelStart);
  Writer.WriteString(FOnStatePathTravelStop);
  Writer.WriteString(FOnStateAllPathTravelledOver);
  Writer.Write(FMovementPathPosition, SizeOf(FMovementPathPosition));
  Writer.Write(FMovementPathScale, SizeOf(FMovementPathScale));
  Writer.Write(FMovementPathRotate, SizeOf(FMovementPathRotate));
  Writer.WriteSingle(FOffsetTime);
end;
{ @end $61A594 }

{ @routine $61A6C0 TXMoveRotateWaveBehaviour_ReadFromFiler }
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
  Reader.Read(FWaveSinCosX, SizeOf(FWaveSinCosX));
  Reader.Read(FWaveSinCosY, SizeOf(FWaveSinCosY));
  Reader.Read(FWaveSinCosZ, SizeOf(FWaveSinCosZ));
  FEnabled := Reader.ReadBoolean;
  FForceMatrixOnDestroy := Reader.ReadBoolean;
  FOnStatePathTravelStart := Reader.ReadString;
  FOnStatePathTravelStop := Reader.ReadString;
  FOnStateAllPathTravelledOver := Reader.ReadString;
  Reader.Read(FMovementPathPosition, SizeOf(FMovementPathPosition));
  Reader.Read(FMovementPathScale, SizeOf(FMovementPathScale));
  Reader.Read(FMovementPathRotate, SizeOf(FMovementPathRotate));
  FOffsetTime := Reader.ReadSingle;
end;
{ @end $61A6C0 }

{ @routine $61A854 TXMoveRotateWaveBehaviour_DoPathTravelStart }
procedure TXMoveRotateWaveBehaviour.DoPathTravelStart(Sender: TObject; Path: TOSWMovementPath);
begin
  if (FOnStatePathTravelStart <> '') and (OwnerBaseSceneObject <> nil) then
    TXGameObject(OwnerBaseSceneObject).ExecuteState(FOnStatePathTravelStart);
end;
{ @end $61A854 }

{ @routine $61A87C TXMoveRotateWaveBehaviour_DoPathTravelStop }
procedure TXMoveRotateWaveBehaviour.DoPathTravelStop(Sender: TObject; Path: TOSWMovementPath; var Looped: Boolean);
begin
  if (FOnStatePathTravelStop <> '') and (OwnerBaseSceneObject <> nil) then
    TXGameObject(OwnerBaseSceneObject).ExecuteState(FOnStatePathTravelStop);
end;
{ @end $61A87C }

{ @routine $61A8A8 TXMoveRotateWaveBehaviour_DoAllPathTravelledOver }
procedure TXMoveRotateWaveBehaviour.DoAllPathTravelledOver(Sender: TObject);
begin
  if (FOnStateAllPathTravelledOver <> '') and (OwnerBaseSceneObject <> nil) then
    TXGameObject(OwnerBaseSceneObject).ExecuteState(FOnStateAllPathTravelledOver);
end;
{ @end $61A8A8 }

{ @routine $61A8D0 TXMoveRotateWaveBehaviour_Create }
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
  FWaveSinCosX := wscNone;
  FWaveSinCosY := wscNone;
  FWaveSinCosZ := wscNone;
  FEnabled := False;
  FForceMatrixOnDestroy := True;
  inherited Create(AOwner);
  FOnPathTravelStart := DoPathTravelStart;
  FOnPathTravelStop := DoPathTravelStop;
  FOnAllPathTravelledOver := DoAllPathTravelledOver;
  FOnStatePathTravelStart := '';
  FOnStatePathTravelStop := '';
  FOnStateAllPathTravelledOver := '';
  FMovementPathPosition := mppUse;
  FMovementPathScale := mpsScale;
  FMovementPathRotate := mprNone;
  FOffsetTime := 0;
end;
{ @end $61A8D0 }

{ @routine $61A99C TXMoveRotateWaveBehaviour_Destroy }
destructor TXMoveRotateWaveBehaviour.Destroy;
begin
  if FForceMatrixOnDestroy and (OwnerBaseSceneObject <> nil) then
    OwnerBaseSceneObject.FPosition.SetAsVector(OwnerBaseSceneObject.GetMatrix[3]);
  inherited Destroy;
end;
{ @end $61A99C }

{ @routine $61A9FC TXMoveRotateWaveBehaviour_Assign }
procedure TXMoveRotateWaveBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXMoveRotateWaveBehaviour then
    with TXMoveRotateWaveBehaviour(Source) do
    begin
      Self.FPitchAngle := FPitchAngle;
      Self.FRollAngle := FRollAngle;
      Self.FTurnAngle := FTurnAngle;
      Self.FWavingAmpX := FWavingAmpX;
      Self.FWavingAmpY := FWavingAmpY;
      Self.FWavingAmpZ := FWavingAmpZ;
      Self.FWavingFreqX := FWavingFreqX;
      Self.FWavingFreqY := FWavingFreqY;
      Self.FWavingFreqZ := FWavingFreqZ;
      Self.FWaveTimeX := FWaveTimeX;
      Self.FWaveTimeY := FWaveTimeY;
      Self.FWaveTimeZ := FWaveTimeZ;
      Self.FWaveSinCosX := FWaveSinCosX;
      Self.FWaveSinCosY := FWaveSinCosY;
      Self.FWaveSinCosZ := FWaveSinCosZ;
      Self.FEnabled := FEnabled;
      Self.FForceMatrixOnDestroy := FForceMatrixOnDestroy;
      Self.FOnStatePathTravelStart := FOnStatePathTravelStart;
      Self.FOnStatePathTravelStop := FOnStatePathTravelStop;
      Self.FOnStateAllPathTravelledOver := FOnStateAllPathTravelledOver;
      Self.FMovementPathPosition := FMovementPathPosition;
      Self.FMovementPathScale := FMovementPathScale;
      Self.FMovementPathRotate := FMovementPathRotate;
      Self.FOffsetTime := FOffsetTime;
    end;
  inherited Assign(Source);
end;
{ @end $61A9FC }

{ @routine $61AAC8 TXMoveRotateWaveBehaviour_FriendlyName }
class function TXMoveRotateWaveBehaviour.FriendlyName: AnsiString;
begin
  Result := 'MoveRotateWaveBehaviour';
end;
{ @end $61AAC8 }

{ @routine $61AAFC TXMoveRotateWaveBehaviour_FriendlyDescription }
class function TXMoveRotateWaveBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Move Rotate Wave behaviour';
end;
{ @end $61AAFC }

{ @routine $61AB34 TXMoveRotateWaveBehaviour_UniqueItem }
class function TXMoveRotateWaveBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $61AB34 }

{ @routine $61AB38 TXMoveRotateWaveBehaviour_SetBoolProperty }
procedure TXMoveRotateWaveBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'Enabled') then
    FEnabled := Value
  else if SameText(Key, 'ForceMatrixOnDestroy') then
    FForceMatrixOnDestroy := Value
  else if SameText(Key, 'AutoStartNextPath') then
    FAutoStartNextPath := Value
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'PathsLooped') and (Index >= 0) and (Index < GetPathCount) then
      FPaths.GetItems(Index).FLooped := Value
    else if SameText(Name, 'PathsShowPath') and (Index >= 0) and (Index < GetPathCount) then
      FPaths.GetItems(Index).SetShowPath(Value);
  end;
end;
{ @end $61AB38 }

{ @routine $61ACAC TXMoveRotateWaveBehaviour_SetIntProperty }
procedure TXMoveRotateWaveBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'ActivePathIndex') then
    SetActivePathIndex(Value)
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'PathsCurrentNodeIndex') and (Index >= 0) and (Index < GetPathCount) then
      FPaths.GetItems(Index).SetCurrentNodeIndex(Value);
  end;
end;
{ @end $61ACAC }

{ @routine $61AD88 TXMoveRotateWaveBehaviour_SetFloatProperty }
procedure TXMoveRotateWaveBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
var
  Index, NodeIndex: Integer;
  Name, Tail: AnsiString;
  NodeName, Rest: AnsiString;
  Path: TOSWMovementPath;
  Node: TOSWPathNode;
begin
  if SameText(Key, 'PitchAngle') then
    FPitchAngle := Value
  else if SameText(Key, 'RollAngle') then
    FRollAngle := Value
  else if SameText(Key, 'TurnAngle') then
    FTurnAngle := Value
  else if SameText(Key, 'WavingAmpX') then
    FWavingAmpX := Value
  else if SameText(Key, 'WavingAmpY') then
    FWavingAmpY := Value
  else if SameText(Key, 'WavingAmpZ') then
    FWavingAmpZ := Value
  else if SameText(Key, 'WavingFreqX') then
    FWavingFreqX := Value
  else if SameText(Key, 'WavingFreqY') then
    FWavingFreqY := Value
  else if SameText(Key, 'WavingFreqZ') then
    FWavingFreqZ := Value
  else if SameText(Key, 'WaveTimeX') then
    FWaveTimeX := Value
  else if SameText(Key, 'WaveTimeY') then
    FWaveTimeY := Value
  else if SameText(Key, 'WaveTimeZ') then
    FWaveTimeZ := Value
  else if SameText(Key, 'OffsetTime') then
    FOffsetTime := Value
  else if SameText(Key, 'StartPathTravel') then
    StartPathTravel(Value)
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetPathCount) then
    begin
      Path := FPaths.GetItems(Index);
      if SameText(Name, 'StartTime') then
        Path.SetStartTime(Value)
      else
      begin
        NodeIndex := DoParseKeyIndices(Tail, NodeName, Rest);
        if (NodeIndex >= 0) and (NodeIndex < Path.GetNodeCount) then
        begin
          Node := Path.FNodes.GetItems(NodeIndex);
          if SameText(Name, 'PathsNodesX') then
            Node.SetPositionCoordinate(0, Value)
          else if SameText(Name, 'PathsNodesY') then
            Node.SetPositionCoordinate(1, Value)
          else if SameText(Name, 'PathsNodesZ') then
            Node.SetPositionCoordinate(2, Value)
          else if SameText(Name, 'PathsNodesPitchAngle') then
            Node.SetRotationCoordinate(0, Value)
          else if SameText(Name, 'PathsNodesTurnAngle') then
            Node.SetRotationCoordinate(1, Value)
          else if SameText(Name, 'PathsNodesRollAngle') then
            Node.SetRotationCoordinate(2, Value)
          else if SameText(Name, 'PathsNodesScaleX') then
            Node.SetScaleCoordinate(0, Value)
          else if SameText(Name, 'PathsNodesScaleY') then
            Node.SetScaleCoordinate(1, Value)
          else if SameText(Name, 'PathsNodesScaleZ') then
            Node.SetScaleCoordinate(2, Value)
          else if SameText(Name, 'PathsNodesSpeed') then
            Node.SetSpeed(Value);
        end;
      end;
    end;
  end;
end;
{ @end $61AD88 }

{ @routine $61B364 TXMoveRotateWaveBehaviour_SetStringProperty }
procedure TXMoveRotateWaveBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var
  Index, NodeIndex: Integer;
  Name, Tail: AnsiString;
  NodeName, Rest: AnsiString;
  Path: TOSWMovementPath;
begin
  if SameText(Key, 'WaveSinCosX') then
    FWaveSinCosX := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Value, Ord(FWaveSinCosX)))
  else if SameText(Key, 'WaveSinCosY') then
    FWaveSinCosY := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Value, Ord(FWaveSinCosY)))
  else if SameText(Key, 'WaveSinCosZ') then
    FWaveSinCosZ := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Value, Ord(FWaveSinCosZ)))
  else if SameText(Key, 'OnStatePathTravelStart') then
    FOnStatePathTravelStart := Value
  else if SameText(Key, 'OnStatePathTravelStop') then
    FOnStatePathTravelStop := Value
  else if SameText(Key, 'OnStateAllPathTravelledOver') then
    FOnStateAllPathTravelledOver := Value
  else if SameText(Key, 'MovementPathPosition') then
    FMovementPathPosition := TXMovementPathPosition(GetEnumByName(cTXMovementPathPosition, Value, Ord(FMovementPathPosition)))
  else if SameText(Key, 'MovementPathScale') then
    FMovementPathScale := TXMovementPathScale(GetEnumByName(cTXMovementPathScale, Value, Ord(FMovementPathScale)))
  else if SameText(Key, 'MovementPathRotate') then
    FMovementPathRotate := TXMovementPathRotate(GetEnumByName(cTXMovementPathRotate, Value, Ord(FMovementPathRotate)))
  else if SameText(Key, 'StartPathTravel') then
    StartPathTravel
  else if SameText(Key, 'StopPathTravel') then
    StopPathTravel
  else if SameText(Key, 'AddPath') then
    AddPath
  else if SameText(Key, 'ClearPaths') then
    ClearPaths
  else if SameText(Key, 'DeletePath') then
    DeletePath
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetPathCount) then
    begin
      Path := FPaths.GetItems(Index);
      if SameText(Name, 'DeletePath') then
        DeletePath(Index)
      else if SameText(Name, 'PathsName') then
        Path.FPathName := Value
      else if SameText(Name, 'PathsPathSplineMode') then
        Path.SetPathSplineMode(TLineSplineMode(GetEnumByName(cTLineSplineMode, Value, Ord(FPaths.GetItems(Index).FSplineMode))))
      else if SameText(Name, 'PathsAddNode') then
        Path.AddNode
      else if SameText(Name, 'PathsClearNodes') then
        Path.ClearNodes
      else if SameText(Name, 'PathsDeleteNode') then
      begin
        NodeIndex := DoParseKeyIndices(Tail, NodeName, Rest);
        if (NodeIndex >= 0) and (NodeIndex < Path.GetNodeCount) then
          Path.DeleteNode(NodeIndex);
      end;
    end;
  end;
end;
{ @end $61B364 }

{ @routine $61B8BC TXMoveRotateWaveBehaviour_GetBoolProperty }
function TXMoveRotateWaveBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'ForceMatrixOnDestroy') then
    Result := FForceMatrixOnDestroy
  else if SameText(Key, 'AutoStartNextPath') then
    Result := FAutoStartNextPath
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'PathsLooped') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).FLooped
    else if SameText(Name, 'PathsShowPath') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).FShowPath
    else if SameText(Name, 'PathsInTravel') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).FInTravel
    else
      Result := False;
  end;
end;
{ @end $61B8BC }

{ @routine $61BA78 TXMoveRotateWaveBehaviour_GetIntProperty }
function TXMoveRotateWaveBehaviour.GetIntProperty(const Key: AnsiString): Integer;
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'NextPath') then
    Result := NextPath
  else if SameText(Key, 'PrevPath') then
    Result := PrevPath
  else if SameText(Key, 'FirstPath') then
    Result := FirstPath
  else if SameText(Key, 'LastPath') then
    Result := LastPath
  else if SameText(Key, 'PathCount') then
    Result := GetPathCount
  else if SameText(Key, 'ActivePathIndex') then
    Result := FActivePathIndex
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'PathsCurrentNodeIndex') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).FCurrentNodeIndex
    else if SameText(Name, 'PathsNodeCount') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).GetNodeCount
    else if SameText(Name, 'PathsPrevNode') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).PrevNode
    else if SameText(Name, 'PathsNextNode') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).NextNode
    else
      Result := 0;
  end;
end;
{ @end $61BA78 }

{ @routine $61BD2C TXMoveRotateWaveBehaviour_GetFloatProperty }
function TXMoveRotateWaveBehaviour.GetFloatProperty(const Key: AnsiString): Single;
var
  Index, NodeIndex: Integer;
  Name, Tail: AnsiString;
  NodeName, Rest: AnsiString;
  Path: TOSWMovementPath;
  Node: TOSWPathNode;
begin
  if SameText(Key, 'PitchAngle') then
    Result := FPitchAngle
  else if SameText(Key, 'RollAngle') then
    Result := FRollAngle
  else if SameText(Key, 'TurnAngle') then
    Result := FTurnAngle
  else if SameText(Key, 'WavingAmpX') then
    Result := FWavingAmpX
  else if SameText(Key, 'WavingAmpY') then
    Result := FWavingAmpY
  else if SameText(Key, 'WavingAmpZ') then
    Result := FWavingAmpZ
  else if SameText(Key, 'WavingFreqX') then
    Result := FWavingFreqX
  else if SameText(Key, 'WavingFreqY') then
    Result := FWavingFreqY
  else if SameText(Key, 'WavingFreqZ') then
    Result := FWavingFreqZ
  else if SameText(Key, 'WaveTimeX') then
    Result := FWaveTimeX
  else if SameText(Key, 'WaveTimeY') then
    Result := FWaveTimeY
  else if SameText(Key, 'WaveTimeZ') then
    Result := FWaveTimeZ
  else if SameText(Key, 'OffsetTime') then
    Result := FOffsetTime
  else
  begin
    Result := 0;
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetPathCount) then
    begin
      Path := FPaths.GetItems(Index);
      if SameText(Name, 'StartTime') then
        Result := Path.FStartTime
      else if SameText(Name, 'EstimateTime') then
        Result := Path.FEstimateTime
      else
      begin
        NodeIndex := DoParseKeyIndices(Tail, NodeName, Rest);
        if (NodeIndex >= 0) and (NodeIndex < Path.GetNodeCount) then
        begin
          Node := Path.FNodes.GetItems(NodeIndex);
          if SameText(Name, 'PathsNodesX') then
            Result := Node.FPosition[0]
          else if SameText(Name, 'PathsNodesY') then
            Result := Node.FPosition[1]
          else if SameText(Name, 'PathsNodesZ') then
            Result := Node.FPosition[2]
          else if SameText(Name, 'PathsNodesPitchAngle') then
            Result := Node.FRotation[0]
          else if SameText(Name, 'PathsNodesTurnAngle') then
            Result := Node.FRotation[1]
          else if SameText(Name, 'PathsNodesRollAngle') then
            Result := Node.FRotation[2]
          else if SameText(Name, 'PathsNodesScaleX') then
            Result := Node.FScale[0]
          else if SameText(Name, 'PathsNodesScaleY') then
            Result := Node.FScale[1]
          else if SameText(Name, 'PathsNodesScaleZ') then
            Result := Node.FScale[2]
          else if SameText(Name, 'PathsNodesSpeed') then
            Result := Node.FSpeed;
        end;
      end;
    end;
  end;
end;
{ @end $61BD2C }

{ @routine $61C2AC TXMoveRotateWaveBehaviour_GetStringProperty }
function TXMoveRotateWaveBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'WaveSinCosX') then
    Result := cTXWaveSinCos[FWaveSinCosX]
  else if SameText(Key, 'WaveSinCosY') then
    Result := cTXWaveSinCos[FWaveSinCosY]
  else if SameText(Key, 'WaveSinCosZ') then
    Result := cTXWaveSinCos[FWaveSinCosZ]
  else if SameText(Key, 'OnStatePathTravelStart') then
    Result := FOnStatePathTravelStart
  else if SameText(Key, 'OnStatePathTravelStop') then
    Result := FOnStatePathTravelStop
  else if SameText(Key, 'OnStateAllPathTravelledOver') then
    Result := FOnStateAllPathTravelledOver
  else if SameText(Key, 'MovementPathPosition') then
    Result := cTXMovementPathPosition[FMovementPathPosition]
  else if SameText(Key, 'MovementPathScale') then
    Result := cTXMovementPathScale[FMovementPathScale]
  else if SameText(Key, 'MovementPathRotate') then
    Result := cTXMovementPathRotate[FMovementPathRotate]
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'PathsName') and (Index >= 0) and (Index < GetPathCount) then
      Result := FPaths.GetItems(Index).FPathName
    else if SameText(Name, 'PathsPathSplineMode') and (Index >= 0) and (Index < GetPathCount) then
      Result := cTLineSplineMode[FPaths.GetItems(Index).FSplineMode]
    else
      Result := '';
  end;
end;
{ @end $61C2AC }

{ @routine $61C5F4 TXMoveRotateWaveBehaviour_LoadFromStruct }
function TXMoveRotateWaveBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  PathEntry, Paths, Nodes: TOSWParserStruct;
  Point: TOSWPathNode;
  Entry: TOSWParserStruct;
  Path: TOSWMovementPath;
begin
  Result := False;
  if Node = nil then Exit;
  SetName(Node.ReadAsString('Name', FName));
  FPitchAngle := Node.ReadAsSingle('PitchAngle', FPitchAngle);
  FRollAngle := Node.ReadAsSingle('RollAngle', FRollAngle);
  FTurnAngle := Node.ReadAsSingle('TurnAngle', FTurnAngle);
  FWavingAmpX := Node.ReadAsSingle('WavingAmpX', FWavingAmpX);
  FWavingAmpY := Node.ReadAsSingle('WavingAmpY', FWavingAmpY);
  FWavingAmpZ := Node.ReadAsSingle('WavingAmpZ', FWavingAmpZ);
  FWavingFreqX := Node.ReadAsSingle('WavingFreqX', FWavingFreqX);
  FWavingFreqY := Node.ReadAsSingle('WavingFreqY', FWavingFreqY);
  FWavingFreqZ := Node.ReadAsSingle('WavingFreqZ', FWavingFreqZ);
  FWaveTimeX := Node.ReadAsSingle('WaveTimeX', FWaveTimeX);
  FWaveTimeY := Node.ReadAsSingle('WaveTimeY', FWaveTimeY);
  FWaveTimeZ := Node.ReadAsSingle('WaveTimeZ', FWaveTimeZ);
  FWaveSinCosX := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Node.ReadAsString('WaveSinCosX', cTXWaveSinCos[FWaveSinCosX]), Ord(FWaveSinCosX)));
  FWaveSinCosY := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Node.ReadAsString('WaveSinCosY', cTXWaveSinCos[FWaveSinCosY]), Ord(FWaveSinCosY)));
  FWaveSinCosZ := TXWaveSinCos(GetEnumByName(cTXWaveSinCos, Node.ReadAsString('WaveSinCosZ', cTXWaveSinCos[FWaveSinCosZ]), Ord(FWaveSinCosZ)));
  FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
  FForceMatrixOnDestroy := Node.ReadAsBoolean('ForceMatrixOnDestroy', FForceMatrixOnDestroy);
  FOnStatePathTravelStart := Node.ReadAsString('OnStatePathTravelStart', FOnStatePathTravelStart);
  FOnStatePathTravelStop := Node.ReadAsString('OnStatePathTravelStop', FOnStatePathTravelStop);
  FOnStateAllPathTravelledOver := Node.ReadAsString('OnStateAllPathTravelledOver', FOnStateAllPathTravelledOver);
  FMovementPathPosition := TXMovementPathPosition(GetEnumByName(cTXMovementPathPosition, Node.ReadAsString('MovementPathPosition', cTXMovementPathPosition[FMovementPathPosition]), Ord(FMovementPathPosition)));
  FMovementPathScale := TXMovementPathScale(GetEnumByName(cTXMovementPathScale, Node.ReadAsString('MovementPathScale', cTXMovementPathScale[FMovementPathScale]), Ord(FMovementPathScale)));
  FMovementPathRotate := TXMovementPathRotate(GetEnumByName(cTXMovementPathRotate, Node.ReadAsString('MovementPathRotate', cTXMovementPathRotate[FMovementPathRotate]), Ord(FMovementPathRotate)));
  ClearPaths;
  Paths := Node.GetChild('Paths');
  if Paths <> nil then
    for I := 0 to Paths.GetCount - 1 do
    begin
      Path := AddPath;
      PathEntry := Paths.GetChildByIndex(I);
      Path.FPathName := PathEntry.ReadAsString('Name', Path.FPathName);
      Path.SetPathSplineMode(TLineSplineMode(GetEnumByName(cTLineSplineMode, PathEntry.ReadAsString('PathSplineMode', cTLineSplineMode[Path.FSplineMode]), Ord(Path.FSplineMode))));
      Path.SetStartTime(PathEntry.ReadAsSingle('StartTime', Path.FStartTime));
      Path.FLooped := PathEntry.ReadAsBoolean('looped', Path.FLooped);
      Path.SetShowPath(PathEntry.ReadAsBoolean('ShowPath', Path.FShowPath));
      Nodes := PathEntry.GetChild('Nodes');
      for J := 0 to Nodes.GetCount - 1 do
      begin
        Point := Path.AddNode;
        Entry := Nodes.GetChildByIndex(J);
        Point.SetPositionCoordinate(0, Entry.ReadAsSingle('X', Point.FPosition[0]));
        Point.SetPositionCoordinate(1, Entry.ReadAsSingle('Y', Point.FPosition[1]));
        Point.SetPositionCoordinate(2, Entry.ReadAsSingle('Z', Point.FPosition[2]));
        Point.SetRotationCoordinate(0, Entry.ReadAsSingle('PitchAngle', Point.FRotation[0]));
        Point.SetRotationCoordinate(1, Entry.ReadAsSingle('TurnAngle', Point.FRotation[1]));
        Point.SetRotationCoordinate(2, Entry.ReadAsSingle('RollAngle', Point.FRotation[2]));
        Point.SetScaleCoordinate(0, Entry.ReadAsSingle('ScaleX', Point.FScale[0]));
        Point.SetScaleCoordinate(1, Entry.ReadAsSingle('ScaleY', Point.FScale[1]));
        Point.SetScaleCoordinate(2, Entry.ReadAsSingle('ScaleZ', Point.FScale[2]));
        Point.SetSpeed(Entry.ReadAsSingle('Speed', Point.FSpeed));
      end;
      Path.SetCurrentNodeIndex(PathEntry.ReadAsInteger('CurrentNodeIndex', Path.FCurrentNodeIndex));
    end;
  FAutoStartNextPath := Node.ReadAsBoolean('AutoStartNextPath', FAutoStartNextPath);
  SetActivePathIndex(Node.ReadAsInteger('ActivePathIndex', FActivePathIndex));
  FOffsetTime := Node.ReadAsSingle('OffsetTime', FOffsetTime);
  if Node.ReadAsBoolean('StartPathTravel', False) then
    StartPathTravel;
  if Node.ReadAsBoolean('StopPathTravel', False) then
    StopPathTravel;
  Result := True;
end;
{ @end $61C5F4 }

{ @routine $61D08C TXMoveRotateWaveBehaviour_SaveToStruct }
function TXMoveRotateWaveBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  PathEntry, Paths, Nodes: TOSWParserStruct;
  Point: TOSWPathNode;
  Entry: TOSWParserStruct;
  Path: TOSWMovementPath;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('PitchAngle', FPitchAngle);
    Node.WriteAsSingle('RollAngle', FRollAngle);
    Node.WriteAsSingle('TurnAngle', FTurnAngle);
    Node.WriteAsSingle('WavingAmpX', FWavingAmpX);
    Node.WriteAsSingle('WavingAmpY', FWavingAmpY);
    Node.WriteAsSingle('WavingAmpZ', FWavingAmpZ);
    Node.WriteAsSingle('WavingFreqX', FWavingFreqX);
    Node.WriteAsSingle('WavingFreqY', FWavingFreqY);
    Node.WriteAsSingle('WavingFreqZ', FWavingFreqZ);
    Node.WriteAsSingle('WaveTimeX', FWaveTimeX);
    Node.WriteAsSingle('WaveTimeY', FWaveTimeY);
    Node.WriteAsSingle('WaveTimeZ', FWaveTimeZ);
    Node.WriteAsString('WaveSinCosX', cTXWaveSinCos[FWaveSinCosX]);
    Node.WriteAsString('WaveSinCosY', cTXWaveSinCos[FWaveSinCosY]);
    Node.WriteAsString('WaveSinCosZ', cTXWaveSinCos[FWaveSinCosZ]);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Node.WriteAsBoolean('ForceMatrixOnDestroy', FForceMatrixOnDestroy);
    Node.WriteAsString('OnStatePathTravelStart', FOnStatePathTravelStart);
    Node.WriteAsString('OnStatePathTravelStop', FOnStatePathTravelStop);
    Node.WriteAsString('OnStateAllPathTravelledOver', FOnStateAllPathTravelledOver);
    Node.WriteAsString('MovementPathPosition', cTXMovementPathPosition[FMovementPathPosition]);
    Node.WriteAsString('MovementPathScale', cTXMovementPathScale[FMovementPathScale]);
    Node.WriteAsString('MovementPathRotate', cTXMovementPathRotate[FMovementPathRotate]);
    Paths := Node.AddChild('Paths');
    for I := 0 to GetPathCount - 1 do
    begin
      Path := FPaths.GetItems(I);
      PathEntry := Paths.AddChild('*');
      PathEntry.WriteAsString('Name', Path.FPathName);
      PathEntry.WriteAsString('PathSplineMode', cTLineSplineMode[Path.FSplineMode]);
      PathEntry.WriteAsSingle('StartTime', Path.FStartTime);
      PathEntry.WriteAsBoolean('looped', Path.FLooped);
      PathEntry.WriteAsBoolean('ShowPath', Path.FShowPath);
      Nodes := PathEntry.AddChild('Nodes');
      for J := 0 to Path.GetNodeCount - 1 do
      begin
        Point := Path.FNodes.GetItems(J);
        Entry := Nodes.AddChild('*');
        Entry.WriteAsSingle('X', Point.FPosition[0]);
        Entry.WriteAsSingle('Y', Point.FPosition[1]);
        Entry.WriteAsSingle('Z', Point.FPosition[2]);
        Entry.WriteAsSingle('PitchAngle', Point.FRotation[0]);
        Entry.WriteAsSingle('TurnAngle', Point.FRotation[1]);
        Entry.WriteAsSingle('RollAngle', Point.FRotation[2]);
        Entry.WriteAsSingle('ScaleX', Point.FScale[0]);
        Entry.WriteAsSingle('ScaleY', Point.FScale[1]);
        Entry.WriteAsSingle('ScaleZ', Point.FScale[2]);
        Entry.WriteAsSingle('Speed', Point.FSpeed);
      end;
      PathEntry.WriteAsInteger('CurrentNodeIndex', Path.FCurrentNodeIndex);
    end;
    Node.WriteAsBoolean('AutoStartNextPath', FAutoStartNextPath);
    Node.WriteAsInteger('ActivePathIndex', FActivePathIndex);
    Node.WriteAsSingle('OffsetTime', FOffsetTime);
    Result := True;
  end;
end;
{ @end $61D08C }

{ @routine $61D878 TXMoveRotateWaveBehaviour_DoProgress }
procedure TXMoveRotateWaveBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Phase: Single;
  Target: TOSWBaseSceneObject;
  Path: TOSWMovementPath;
  Matrix: TMatrix;
  Position: TVector;
begin
  if FEnabled then
  begin
    Target := OwnerBaseSceneObject;
    if Target = nil then Exit;
    if (FActivePathIndex >= 0) and FPaths.GetItems(FActivePathIndex).FInTravel then
    begin
      Path := FPaths.GetItems(FActivePathIndex);
      Path.CalculateState(ProgressTime.NewTime);
      if Path.FCurrentNode <> nil then
      begin
        if FMovementPathPosition = mppUse then Target.FPosition.SetAsVector(Path.FCurrentNode.FPosition)
        else if FMovementPathPosition = mppTranslate then Target.FPosition.Translate(Path.FCurrentNode.FPosition);
        if FMovementPathScale = mpsUse then Target.FScale.SetAsVector(Path.FCurrentNode.FScale)
        else if FMovementPathScale = mpsScale then Target.FScale.SetAsVector(VectorScale(Target.FScale.FCoords, Path.FCurrentNode.FScale));
        if FMovementPathRotate = mprUse then
        begin
          Target.SetPitchAngle(Path.FCurrentNode.FRotation[0]);
          Target.SetTurnAngle(Path.FCurrentNode.FRotation[1]);
          Target.SetRollAngle(Path.FCurrentNode.FRotation[2]);
        end
        else if FMovementPathRotate = mprAdd then
        begin
          Target.SetPitchAngle(Target.GetPitchAngle + Path.FCurrentNode.FRotation[0]);
          Target.SetTurnAngle(Target.GetTurnAngle + Path.FCurrentNode.FRotation[1]);
          Target.SetRollAngle(Target.GetRollAngle + Path.FCurrentNode.FRotation[2]);
        end;
      end;
    end;
    Position := Target.FPosition.FCoords;
    if (FWavingAmpX <> 0) and (FWaveSinCosX <> wscNone) then
    begin
      Phase := FWavingFreqX * FWaveTimeX * (ProgressTime.NewTime + FOffsetTime);
      if FWaveSinCosX = wscSin then Phase := FWavingAmpX * Sin(Phase)
      else Phase := FWavingAmpX * Cos(Phase);
      Position[0] := Position[0] + Phase;
    end;
    if (FWavingAmpY <> 0) and (FWaveSinCosY <> wscNone) then
    begin
      Phase := FWavingFreqY * FWaveTimeY * (ProgressTime.NewTime + FOffsetTime);
      if FWaveSinCosY = wscSin then Phase := FWavingAmpY * Sin(Phase)
      else Phase := FWavingAmpY * Cos(Phase);
      Position[1] := Position[1] + Phase;
    end;
    if (FWavingAmpZ <> 0) and (FWaveSinCosZ <> wscNone) then
    begin
      Phase := FWavingFreqZ * FWaveTimeZ * (ProgressTime.NewTime + FOffsetTime);
      if FWaveSinCosZ = wscSin then Phase := FWavingAmpZ * Sin(Phase)
      else Phase := FWavingAmpZ * Cos(Phase);
      Position[2] := Position[2] + Phase;
    end;
    if FTurnAngle <> 0 then Target.SetTurnAngle((ProgressTime.NewTime + FOffsetTime) * FTurnAngle);
    if FRollAngle <> 0 then Target.SetRollAngle((ProgressTime.NewTime + FOffsetTime) * FRollAngle);
    if FPitchAngle <> 0 then Target.SetPitchAngle((ProgressTime.NewTime + FOffsetTime) * FPitchAngle);
    Matrix := Target.FMatrix^;
    SetVector(Matrix[3], Position);
    Target.ForceLocalMatrix(Matrix);
  end;
end;
{ @end $61D878 }

{ @routine $61DB88 TXRotationBehaviour_Create }
constructor TXRotationBehaviour.Create(AOwner: TOSWCollection);
begin
  FUpVector := ZVector;
  FDirVector := YVector;
  FLeftAngle := Pi;
  FRightAngle := Pi;
  FSpeed := 0.005;
  inherited Create(AOwner);
end;
{ @end $61DB88 }

{ @routine $61DC04 TXRotationBehaviour_Destroy }
destructor TXRotationBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $61DC04 }

{ @routine $61DC2C TXRotationBehaviour_Assign }
procedure TXRotationBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXRotationBehaviour then
    with TXRotationBehaviour(Source) do
    begin
      Self.FSpeed := FSpeed;
      Self.FUpVector := FUpVector;
      Self.FDirVector := FDirVector;
      Self.FLeftAngle := FLeftAngle;
      Self.FRightAngle := FRightAngle;
      Self.FTargetMode := FTargetMode;
      Self.FTargetDir := FTargetDir;
      Self.FTargetPos := FTargetPos;
    end;
  inherited Assign(Source);
end;
{ @end $61DC2C }

{ @routine $61DCB4 TXRotationBehaviour_GetVirtualDirection }
function TXRotationBehaviour.GetVirtualDirection: TAffineVector;
var
  Matrix: TMatrix;
begin
  SetVector(Matrix[0], VectorCrossProduct(OwnerBaseSceneObject.FUp.FCoords, OwnerBaseSceneObject.FDirection.FCoords));
  SetVector(Matrix[1], OwnerBaseSceneObject.FUp.FCoords);
  SetVector(Matrix[2], OwnerBaseSceneObject.FDirection.FCoords);
  SetVector(Matrix[3], 0, 0, 0, 0);
  Matrix[0][3] := 0;
  Matrix[1][3] := 0;
  Matrix[2][3] := 0;
  Matrix[3][3] := 0;
  NormalizeVector(Matrix[0]);
  NormalizeVector(Matrix[1]);
  NormalizeVector(Matrix[2]);
  Result := VectorTransform(FDirVector, Matrix);
end;
{ @end $61DCB4 }

{ @routine $61DD68 TXRotationBehaviour_DoProgress }
procedure TXRotationBehaviour.DoProgress(const ProgressTime: TProgressTimes);
const
  MinTargetDistance = 0.01;
  MinTargetNorm = MinTargetDistance * MinTargetDistance;
  SideThreshold = 0.002;
  LimitEpsilon = 1e-6;
var
  ProjectionPlane: THmgPlane;
  Target: TAffineVector;
  NeededAngle: Single;
  Current: TAffineVector;
  CurrentAngle, Step, TurnDirection: Single;
begin
  if FTargetMode = rbmNone then Exit;
  Step := FSpeed * ProgressTime.DeltaTime;
  if FTargetMode = rbmLoop then
  begin
    with OwnerBaseSceneObject do
    begin
      FUp.SetAsVector(VectorRotate(FUp.FCoords, FUpVector, Step));
      FDirection.SetAsVector(VectorRotate(FDirection.FCoords, FUpVector, Step));
    end;
    Exit;
  end;
  case FTargetMode of
    rbmToDirection: Target := FTargetDir;
    rbmToPosition:
      begin
        Target := VectorDirection(OwnerBaseSceneObject.AbsoluteToLocal(FTargetPos), NullVector);
      end;
    rbmTargetObject:
      begin
        if FTargetObj = nil then Exit;
        Target := VectorDirection(
          AffineVectorMake(OwnerBaseSceneObject.AbsoluteToLocal(FTargetObj.GetAbsolutePosition)), NullVector);
      end;
  else
    Exit;
  end;
  if FTargetMode <> rbmToDirection then
  begin
    ProjectionPlane := PlaneMake(NullVector, FUpVector);
    IntersectLinePlane(Target, FUpVector, ProjectionPlane, @Target);
    TurnDirection := VectorNorm(Target);
    if TurnDirection < MinTargetNorm then Exit;
    ScaleVector(Target, 1 / TurnDirection);
  end;
  NeededAngle := ArcCos(ClampValue(VectorAngleCosine(FDirVector, Target), -1, 1));
  Current := GetVirtualDirection;
  TurnDirection := VectorDotProduct(FUpVector, VectorCrossProduct(FDirVector, Target));
  if TurnDirection > SideThreshold then
  begin
    if VectorDotProduct(FUpVector, VectorCrossProduct(FDirVector, Current)) > LimitEpsilon then
    begin
      CurrentAngle := ArcCos(ClampValue(VectorAngleCosine(FDirVector, Current), -1, 1));
      if CurrentAngle + NeededAngle > FLeftAngle then NeededAngle := FLeftAngle - CurrentAngle;
    end;
    TurnDirection := -1;
  end
  else if TurnDirection < -SideThreshold then
  begin
    if VectorDotProduct(FUpVector, VectorCrossProduct(FDirVector, Current)) < -LimitEpsilon then
    begin
      CurrentAngle := ArcCos(ClampValue(VectorAngleCosine(FDirVector, Current), -1, 1));
      if CurrentAngle + NeededAngle > FRightAngle then NeededAngle := FRightAngle - CurrentAngle;
    end;
    TurnDirection := 1;
  end
  else
  begin
    TurnDirection := 0;
    NeededAngle := 0;
  end;
  if FReachedEpsilon * cPIdiv180 > NeededAngle then
  begin
    if (FReachedObj <> nil) and (FReachedEvent <> '') then FReachedObj.ExecuteState(FReachedEvent);
  end;
  if Step > NeededAngle then Step := NeededAngle;
  with OwnerBaseSceneObject do
  begin
    FUp.SetAsVector(VectorRotate(FUp.FCoords, FUpVector, TurnDirection * Step));
    FDirection.SetAsVector(VectorRotate(FDirection.FCoords, FUpVector, TurnDirection * Step));
  end;
end;
{ @end $61DD68 }

{ @routine $61E158 TXRotationBehaviour_FriendlyDescription }
class function TXRotationBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Rotation behaviour';
end;
{ @end $61E158 }

{ @routine $61E188 TXRotationBehaviour_FriendlyName }
class function TXRotationBehaviour.FriendlyName: AnsiString;
begin
  Result := 'RotationBehaviour';
end;
{ @end $61E188 }

{ @routine $61E1B8 TXRotationBehaviour_LoadFromStruct }
function TXRotationBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ID: Integer;
  PlayerName, CustomName: AnsiString;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FSpeed := Node.ReadAsSingle('Speed', FSpeed);
    FUpVector := Node.ReadAsAffineVector('UpVector', FUpVector, 3);
    FDirVector := Node.ReadAsAffineVector('DirVector', FDirVector, 3);
    FLeftAngle := DegToRad(Node.ReadAsSingle('LeftAngle', FLeftAngle));
    FRightAngle := DegToRad(Node.ReadAsSingle('RightAngle', FRightAngle));
    FTargetDir := Node.ReadAsAffineVector('TargetDir', FTargetDir, 3);
    FTargetPos := Node.ReadAsAffineVector('TargetPos', FTargetPos, 3);
    FTargetMode := TXRotationBehaviourMode(GetEnumByName(cTXRotationBehaviourMode, Node.ReadAsString('Mode', cTXRotationBehaviourMode[FTargetMode]), 0));
    if Assigned(FTargetObj) and (TObject(FTargetObj) is TXGameObject) then
    begin
      ID := FTargetObj.FUniqueID;
      PlayerName := FTargetObj.GetPlayerName;
      CustomName := FTargetObj.GetCustomName;
    end
    else
    begin
      ID := 0;
      PlayerName := '';
      CustomName := '';
    end;
    ID := Node.ReadAsInteger('TargetObjUID', ID);
    PlayerName := Node.ReadAsString('TargetObjPlayerName', PlayerName);
    CustomName := Node.ReadAsString('TargetObjCustomName', CustomName);
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if ID > 0 then FTargetObj := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then FTargetObj := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName))
      else FTargetObj := nil;
    end
    else FTargetObj := nil;
    FReachedEvent := Node.ReadAsString('ReachedEvent', FReachedEvent);
    if Assigned(FReachedObj) and (FReachedObj is TXGameObject) then
    begin
      ID := FReachedObj.FUniqueID;
      PlayerName := FReachedObj.GetPlayerName;
      CustomName := FReachedObj.GetCustomName;
    end
    else
    begin
      ID := 0;
      PlayerName := '';
      CustomName := '';
    end;
    ID := Node.ReadAsInteger('ReachedObjectUID', ID);
    PlayerName := Node.ReadAsString('ReachedObjectPlayerName', PlayerName);
    CustomName := Node.ReadAsString('ReachedObjectCustomName', CustomName);
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if ID > 0 then FReachedObj := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then FReachedObj := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName))
      else FReachedObj := nil;
    end
    else FReachedObj := nil;
    FReachedEpsilon := Node.ReadAsSingle('ReachedEpsilon', 0);
    Result := True;
  end;
end;
{ @end $61E1B8 }

{ @routine $61E70C TXRotationBehaviour_SaveToStruct }
function TXRotationBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.WriteAsString('ClassName', ClassName);
  Node.WriteAsString('Name', FName);
  Node.WriteAsSingle('Speed', FSpeed);
  Node.WriteAsAffineVector('UpVector', FUpVector, 3);
  Node.WriteAsAffineVector('DirVector', FDirVector, 3);
  Node.WriteAsSingle('LeftAngle', RadToDeg(FLeftAngle));
  Node.WriteAsSingle('RightAngle', RadToDeg(FRightAngle));
  Node.WriteAsAffineVector('TargetDir', FTargetDir, 3);
  Node.WriteAsAffineVector('TargetPos', FTargetPos, 3);
  Node.WriteAsString('Mode', cTXRotationBehaviourMode[FTargetMode]);
  if (FTargetObj <> nil) and (TObject(FTargetObj) is TXGameObject) then
  begin
    Node.WriteAsInteger('TargetObjUID', FTargetObj.FUniqueID);
    Node.WriteAsString('TargetObjPlayerName', FTargetObj.GetPlayerName);
    Node.WriteAsString('TargetObjCustomName', FTargetObj.GetCustomName);
  end
  else
  begin
    Node.WriteAsInteger('TargetObjUID', 0);
    Node.WriteAsString('TargetObjPlayerName', '');
    Node.WriteAsString('TargetObjCustomName', '');
  end;
  Node.WriteAsString('ReachedEvent', FReachedEvent);
  if Assigned(FReachedObj) and (FReachedObj is TXGameObject) then
  begin
    Node.WriteAsInteger('ReachedObjectUID', FReachedObj.FUniqueID);
    Node.WriteAsString('ReachedObjectPlayerName', FReachedObj.GetPlayerName);
    Node.WriteAsString('ReachedObjectCustomName', FReachedObj.GetCustomName);
  end
  else
  begin
    Node.WriteAsInteger('ReachedObjectUID', 0);
    Node.WriteAsString('ReachedObjectPlayerName', '');
    Node.WriteAsString('ReachedObjectCustomName', '');
  end;
  Node.WriteAsSingle('ReachedEpsilon', FReachedEpsilon);
  Result := True;
end;
{ @end $61E70C }

{ @routine $61EB40 TXRotationBehaviour_UniqueItem }
class function TXRotationBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $61EB40 }

{ @routine $61EB44 TXRotationBehaviour_ReadFromFiler }
procedure TXRotationBehaviour.ReadFromFiler(Reader: TReader);
var
  ID: Integer;
  PlayerName, CustomName: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FSpeed := Reader.ReadSingle;
  Reader.Read(FUpVector, SizeOf(FUpVector));
  Reader.Read(FDirVector, SizeOf(FDirVector));
  FLeftAngle := Reader.ReadSingle;
  FRightAngle := Reader.ReadSingle;
  Reader.Read(FTargetDir, SizeOf(FTargetDir));
  Reader.Read(FTargetPos, SizeOf(FTargetPos));
  Reader.Read(FTargetMode, SizeOf(FTargetMode));
  ID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  CustomName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if ID > 0 then FTargetObj := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
    else if CustomName <> '' then FTargetObj := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName))
    else FTargetObj := nil;
  end
  else FTargetObj := nil;
  FReachedEvent := Reader.ReadString;
  ID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  CustomName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if ID > 0 then FReachedObj := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
    else if CustomName <> '' then FReachedObj := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName))
    else FReachedObj := nil;
  end
  else FReachedObj := nil;
  FReachedEpsilon := Reader.ReadSingle;
end;
{ @end $61EB44 }

{ @routine $61ED34 TXRotationBehaviour_WriteToFiler }
procedure TXRotationBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FSpeed);
  Writer.Write(FUpVector, SizeOf(FUpVector));
  Writer.Write(FDirVector, SizeOf(FDirVector));
  Writer.WriteSingle(FLeftAngle);
  Writer.WriteSingle(FRightAngle);
  Writer.Write(FTargetDir, SizeOf(FTargetDir));
  Writer.Write(FTargetPos, SizeOf(FTargetPos));
  Writer.Write(FTargetMode, SizeOf(FTargetMode));
  if Assigned(FTargetObj) and (TObject(FTargetObj) is TXGameObject) then
  begin
    Writer.WriteInteger(FTargetObj.FUniqueID);
    Writer.WriteString(FTargetObj.GetPlayerName);
    Writer.WriteString(FTargetObj.GetCustomName);
  end
  else
  begin
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteString(FReachedEvent);
  if Assigned(FReachedObj) and (FReachedObj is TXGameObject) then
  begin
    Writer.WriteInteger(FReachedObj.FUniqueID);
    Writer.WriteString(FReachedObj.GetPlayerName);
    Writer.WriteString(FReachedObj.GetCustomName);
  end
  else
  begin
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteSingle(FReachedEpsilon);
end;
{ @end $61ED34 }

{ @routine $61EED8 TXRotationBehaviour_GetBoolProperty }
function TXRotationBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  Result := False;
end;
{ @end $61EED8 }

{ @routine $61EEDC TXRotationBehaviour_GetFloatProperty }
function TXRotationBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'ReachedEpsilon') then
    Result := FReachedEpsilon
  else
    Result := 0;
end;
{ @end $61EEDC }

{ @routine $61EF20 TXRotationBehaviour_GetIntProperty }
function TXRotationBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  Result := 0;
  if SameText(Key, 'TargetObj') then
    Result := BehaviourObjToScriptHandle(FTargetObj)
  else if SameText(Key, 'ReachedObj') then
    Result := BehaviourObjToScriptHandle(FReachedObj);
end;
{ @end $61EF20 }

{ @routine $61EF80 TXRotationBehaviour_GetStringProperty }
function TXRotationBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText('Mode', Key) then Result := cTXRotationBehaviourMode[FTargetMode]
  else if SameText('ReachedEvent', Key) then Result := FReachedEvent
  else Result := '';
end;
{ @end $61EF80 }

{ @routine $61F000 TXRotationBehaviour_SetBoolProperty }
procedure TXRotationBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
end;
{ @end $61F000 }

{ @routine $61F004 TXRotationBehaviour_SetFloatProperty }
procedure TXRotationBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'ReachedEpsilon') then
    FReachedEpsilon := Value;
end;
{ @end $61F004 }

{ @routine $61F044 TXRotationBehaviour_SetIntProperty }
procedure TXRotationBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'TargetObj') then FTargetObj := DMScript.GetGameObjectByHandle(Value)
  else if SameText('ReachedObj', Key) then FReachedObj := DMScript.GetGameObjectByHandle(Value);
end;
{ @end $61F044 }

{ @routine $61F0BC TXRotationBehaviour_SetStringProperty }
procedure TXRotationBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText('Mode', Key) then FTargetMode := TXRotationBehaviourMode(GetEnumByName(cTXRotationBehaviourMode, Value, 0))
  else if SameText('ReachedEvent', Key) then FReachedEvent := Value;
end;
{ @end $61F0BC }

{ @routine $61F170 TXTiltBehaviour_WriteToFiler }
procedure TXTiltBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FDeltaTime);
  Writer.WriteSingle(FProgressTime);
  Writer.WriteSingle(FMaxAngle);
  Writer.WriteSingle(FTiltKoef);
  Writer.Write(FPreviousDirection, SizeOf(FPreviousDirection));
  Writer.WriteBoolean(FReachHeight);
  Writer.WriteSingle(FHeight);
  Writer.WriteSingle(FReachHeightSpeed);
  Writer.Write(FLeftBorder, SizeOf(FLeftBorder));
  Writer.Write(FRightBorder, SizeOf(FRightBorder));
  Writer.WriteBoolean(FCalculatedBorders);
  Writer.WriteInteger(FSpeedDir);
end;
{ @end $61F170 }

{ @routine $61F214 TXTiltBehaviour_ReadFromFiler }
procedure TXTiltBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDeltaTime := Reader.ReadSingle;
  FProgressTime := Reader.ReadSingle;
  FMaxAngle := Reader.ReadSingle;
  FTiltKoef := Reader.ReadSingle;
  Reader.Read(FPreviousDirection, SizeOf(FPreviousDirection));
  FReachHeight := Reader.ReadBoolean;
  FHeight := Reader.ReadSingle;
  FReachHeightSpeed := Reader.ReadSingle;
  Reader.Read(FLeftBorder, SizeOf(FLeftBorder));
  Reader.Read(FRightBorder, SizeOf(FRightBorder));
  FCalculatedBorders := Reader.ReadBoolean;
  FSpeedDir := Reader.ReadInteger;
end;
{ @end $61F214 }

{ @routine $61F2BC TXTiltBehaviour_Create }
constructor TXTiltBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FProgressTime := 1;
  FDeltaTime := 0;
  FMaxAngle := 0;
  FPreviousDirection := NullVector;
  FTiltKoef := 0.4;
  FReachHeight := False;
  FHeight := 0;
  FLeftBorder := NullVector;
  FRightBorder := NullVector;
  FCalculatedBorders := False;
  FSpeedDir := 1;
  FReachHeightSpeed := 0;
end;
{ @end $61F2BC }

{ @routine $61F364 TXTiltBehaviour_Destroy }
destructor TXTiltBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $61F364 }

{ @routine $61F38C TXTiltBehaviour_Assign }
procedure TXTiltBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXTiltBehaviour then
  begin
    FPreviousDirection := TXTiltBehaviour(Source).FPreviousDirection;
    FLeftBorder := TXTiltBehaviour(Source).FLeftBorder;
    FRightBorder := TXTiltBehaviour(Source).FRightBorder;
    FProgressTime := TXTiltBehaviour(Source).FProgressTime;
    FDeltaTime := TXTiltBehaviour(Source).FDeltaTime;
    FMaxAngle := TXTiltBehaviour(Source).FMaxAngle;
    FTiltKoef := TXTiltBehaviour(Source).FTiltKoef;
    FReachHeight := TXTiltBehaviour(Source).FReachHeight;
    FHeight := TXTiltBehaviour(Source).FHeight;
    FReachHeightSpeed := TXTiltBehaviour(Source).FReachHeightSpeed;
    FCalculatedBorders := TXTiltBehaviour(Source).FCalculatedBorders;
    FSpeedDir := TXTiltBehaviour(Source).FSpeedDir;
  end;
  inherited Assign(Source);
end;
{ @end $61F38C }

{ @routine $61F420 TXTiltBehaviour_FriendlyDescription }
class function TXTiltBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Tilt behaviour';
end;
{ @end $61F420 }

{ @routine $61F44C TXTiltBehaviour_FriendlyName }
class function TXTiltBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Tilt';
end;
{ @end $61F44C }

{ @routine $61F470 TXTiltBehaviour_UniqueItem }
class function TXTiltBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $61F470 }

{ @routine $61F474 TXTiltBehaviour_SetBoolProperty }
procedure TXTiltBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'ReachHeight') then
    FReachHeight := Value
  else if SameText(Key, 'CalculatedBorders') then
    FCalculatedBorders := Value;
end;
{ @end $61F474 }

{ @routine $61F4DC TXTiltBehaviour_SetIntProperty }
procedure TXTiltBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'SpeedDir') then
    FSpeedDir := Value;
end;
{ @end $61F4DC }

{ @routine $61F510 TXTiltBehaviour_SetFloatProperty }
procedure TXTiltBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'DeltaTime') then
    FDeltaTime := Value
  else if SameText(Key, 'ProgressTime') then
    FProgressTime := Value
  else if SameText(Key, 'MaxAngle') then
    FMaxAngle := Value
  else if SameText(Key, 'TiltKoef') then
    FTiltKoef := Value
  else if SameText(Key, 'Height') then
    FHeight := Value
  else if SameText(Key, 'ReachHeightSpeed') then
    FReachHeightSpeed := Value;
end;
{ @end $61F510 }

{ @routine $61F630 TXTiltBehaviour_SetAffineVectorProperty }
procedure TXTiltBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'PreviousDirection') then
    SetAffineVector(FPreviousDirection, X, Y, Z)
  else if SameText(Key, 'LeftBorder') then
    SetAffineVector(FLeftBorder, X, Y, Z)
  else if SameText(Key, 'RightBorder') then
    SetAffineVector(FRightBorder, X, Y, Z);
end;
{ @end $61F630 }

{ @routine $61F6EC TXTiltBehaviour_SetStringProperty }
procedure TXTiltBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $61F6EC }

{ @routine $61F75C TXTiltBehaviour_GetBoolProperty }
function TXTiltBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'ReachHeight') then
    Result := FReachHeight
  else if SameText(Key, 'CalculatedBorders') then
    Result := FCalculatedBorders
  else
    Result := False;
end;
{ @end $61F75C }

{ @routine $61F7C4 TXTiltBehaviour_GetIntProperty }
function TXTiltBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'SpeedDir') then
    Result := FSpeedDir
  else
    Result := 0;
end;
{ @end $61F7C4 }

{ @routine $61F7FC TXTiltBehaviour_GetFloatProperty }
function TXTiltBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'DeltaTime') then
    Result := FDeltaTime
  else if SameText(Key, 'ProgressTime') then
    Result := FProgressTime
  else if SameText(Key, 'MaxAngle') then
    Result := FMaxAngle
  else if SameText(Key, 'TiltKoef') then
    Result := FTiltKoef
  else if SameText(Key, 'Height') then
    Result := FHeight
  else if SameText(Key, 'ReachHeightSpeed') then
    Result := FReachHeightSpeed
  else
    Result := 0;
end;
{ @end $61F7FC }

{ @routine $61F920 TXTiltBehaviour_GetAffineVectorProperty }
procedure TXTiltBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'PreviousDirection') then
  begin
    X := FPreviousDirection[0];
    Y := FPreviousDirection[1];
    Z := FPreviousDirection[2];
  end
  else if SameText(Key, 'LeftBorder') then
  begin
    X := FLeftBorder[0];
    Y := FLeftBorder[1];
    Z := FLeftBorder[2];
  end
  else if SameText(Key, 'RightBorder') then
  begin
    X := FRightBorder[0];
    Y := FRightBorder[1];
    Z := FRightBorder[2];
  end;
end;
{ @end $61F920 }

{ @routine $61F9EC TXTiltBehaviour_GetStringProperty }
function TXTiltBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $61F9EC }

{ @routine $61FA2C TXTiltBehaviour_LoadFromStruct }
function TXTiltBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FDeltaTime := Node.ReadAsSingle('DeltaTime', FDeltaTime);
    FProgressTime := Node.ReadAsSingle('ProgressTime', FProgressTime);
    FMaxAngle := Node.ReadAsSingle('MaxAngle', FMaxAngle);
    FTiltKoef := Node.ReadAsSingle('TiltKoef', FTiltKoef);
    FPreviousDirection := Node.ReadAsAffineVector('PreviousDirection', FPreviousDirection, 3);
    FReachHeight := Node.ReadAsBoolean('ReachHeight', FReachHeight);
    FHeight := Node.ReadAsSingle('Height', FHeight);
    FReachHeightSpeed := Node.ReadAsSingle('ReachHeightSpeed', FReachHeightSpeed);
    FLeftBorder := Node.ReadAsAffineVector('LeftBorder', FLeftBorder, 3);
    FRightBorder := Node.ReadAsAffineVector('RightBorder', FRightBorder, 3);
    FCalculatedBorders := Node.ReadAsBoolean('CalculatedBorders', FCalculatedBorders);
    FSpeedDir := Node.ReadAsInteger('SpeedDir', FSpeedDir);
    Result := True;
  end;
end;
{ @end $61FA2C }

{ @routine $61FCD4 TXTiltBehaviour_SaveToStruct }
function TXTiltBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('DeltaTime', FDeltaTime);
    Node.WriteAsSingle('ProgressTime', FProgressTime);
    Node.WriteAsSingle('MaxAngle', FMaxAngle);
    Node.WriteAsSingle('TiltKoef', FTiltKoef);
    Node.WriteAsAffineVector('PreviousDirection', FPreviousDirection, 3);
    Node.WriteAsBoolean('ReachHeight', FReachHeight);
    Node.WriteAsSingle('Height', FHeight);
    Node.WriteAsSingle('ReachHeightSpeed', FReachHeightSpeed);
    Node.WriteAsAffineVector('LeftBorder', FLeftBorder, 3);
    Node.WriteAsAffineVector('RightBorder', FRightBorder, 3);
    Node.WriteAsBoolean('CalculatedBorders', FCalculatedBorders);
    Node.WriteAsInteger('SpeedDir', FSpeedDir);
    Result := True;
  end;
end;
{ @end $61FCD4 }

{ @routine $61FF48 TXTiltBehaviour_DoProgress }
procedure TXTiltBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  GameObject: TXGameObject;
  Waypoint, Position, Cross, Direction, Axis, ToTarget: TAffineVector;
  UnusedAfterVectors: array[0..51] of Byte;
  Angle, Tilt, Change, NewHeight: Single;
  UnusedBeforeMatrix: Single;
  UnusedManaged: AnsiString;
  Matrix, UnusedMatrix: TMatrix;
begin
  Matrix := OwnerBaseSceneObject.FMatrix^;
  GameObject := TXGameObject(OwnerBaseSceneObject);
  if Integer(GameObject.FMoveData.FCurrentIndex) < GameObject.FMoveData.GetPointCount then
  begin
    Direction := YVector;
    Position := AffineVectorMake(GameObject.GetAbsolutePosition);
    Waypoint := GameObject.FMoveData.GetPointsInfo(GameObject.FMoveData.FCurrentIndex).Position;
    Axis := AffineVectorMake(GameObject.GetAbsoluteUp);
    ToTarget := VectorSubtract(Position, Waypoint);
    NormalizeVector(ToTarget);
    if not VectorEqualsEpsilon(Axis, ToTarget) and
      not VectorEqualsEpsilon(FPreviousDirection, AffineVectorMake(GameObject.GetAbsoluteUp)) then
    begin
      Cross := VectorCrossProduct(Axis, ToTarget);
      Tilt := -VectorLength(Cross) * OSWGeometry.Sign(Cross[1]);
      Cross := VectorCrossProduct(FPreviousDirection, AffineVectorMake(GameObject.GetAbsoluteUp));
      Change := VectorLength(Cross);
      Angle := DegToRad(FMaxAngle) * FTiltKoef * Tilt * Change;
      Angle := Angle / ProgressTime.DeltaTime;
      RotateVector(Direction, Axis, Angle);
      GameObject.SetAbsoluteDirection(VectorMake(Direction, 0));
    end
    else
    begin
      Angle := 0;
      GameObject.SetAbsoluteDirection(VectorMake(YVector, 0));
    end;
    FPreviousDirection := AffineVectorMake(GameObject.GetAbsoluteUp);
  end;
  if FReachHeight then
    with OwnerBaseSceneObject do
    begin
      if FReachHeightSpeed * ProgressTime.DeltaTime < Abs(FPosition.GetAsAffineVector[1] - FHeight) then
      begin
        NewHeight := FPosition.GetAsAffineVector[1];
        if FPosition.GetAsAffineVector[1] < FHeight then NewHeight := NewHeight + FReachHeightSpeed * ProgressTime.DeltaTime
        else NewHeight := NewHeight - FReachHeightSpeed * ProgressTime.DeltaTime;
        FPosition.SetAsAffineVector(AffineVectorMake(FPosition.FCoords[0], NewHeight, FPosition.FCoords[2]));
      end;
    end;
end;
{ @end $61FF48 }

{ @routine $62025C TXPhysicalFallBehaviour_WriteToFiler }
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
{ @end $62025C }

{ @routine $620310 TXPhysicalFallBehaviour_ReadFromFiler }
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
{ @end $620310 }

{ @routine $6203CC TXPhysicalFallBehaviour_Create }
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
  NormalizeVector(FDirection);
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
{ @end $6203CC }

{ @routine $620494 TXPhysicalFallBehaviour_Destroy }
destructor TXPhysicalFallBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $620494 }

{ @routine $6204BC TXPhysicalFallBehaviour_Assign }
procedure TXPhysicalFallBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXPhysicalFallBehaviour then
    with TXPhysicalFallBehaviour(Source) do
    begin
      Self.FSpeed := FSpeed;
      Self.FDeceleration := FDeceleration;
      Self.FHeight := FHeight;
      Self.FVSpeed := FVSpeed;
      Self.FVSpeedSign := FVSpeedSign;
      Self.FVDeceleration := FVDeceleration;
      Self.FHSign := FHSign;
      Self.FDirection := FDirection;
      Self.FDeltaTime := FDeltaTime;
      Self.FProgressDeltaTime := FProgressDeltaTime;
      Self.FGravity := FGravity;
      Self.FEnergyLoss := FEnergyLoss;
      Self.FRotationSpeed := FRotationSpeed;
      Self.FRotate := FRotate;
      Self.FEnabled := FEnabled;
      Self.FFreeWhenDone := FFreeWhenDone;
      Self.FRadius := FRadius;
    end;
  inherited Assign(Source);
end;
{ @end $6204BC }

{ @routine $620554 TXPhysicalFallBehaviour_Reset }
procedure TXPhysicalFallBehaviour.Reset;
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
  NormalizeVector(FDirection);
  FGravity := 20;
  FEnergyLoss := 0.95;
  FRotationSpeed := 1;
  FRotate := True;
  FRadius := 0;
end;
{ @end $620554 }

{ @routine $6205DC TXPhysicalFallBehaviour_FriendlyDescription }
class function TXPhysicalFallBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Physical fall behaviour';
end;
{ @end $6205DC }

{ @routine $620610 TXPhysicalFallBehaviour_FriendlyName }
class function TXPhysicalFallBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Physical fall';
end;
{ @end $620610 }

{ @routine $62063C TXPhysicalFallBehaviour_UniqueItem }
class function TXPhysicalFallBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $62063C }

{ @routine $620640 TXPhysicalFallBehaviour_SetEnabled }
procedure TXPhysicalFallBehaviour.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
  FDeltaTime := 0;
end;
{ @end $620640 }

{ @routine $62064C TXPhysicalFallBehaviour_SetProgressDeltaTime }
procedure TXPhysicalFallBehaviour.SetProgressDeltaTime(Value: Single);
begin
  FProgressDeltaTime := Value;
  FDeltaTime := 0;
end;
{ @end $62064C }

{ @routine $620660 TXPhysicalFallBehaviour_SetBoolProperty }
procedure TXPhysicalFallBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Rotate') then
    FRotate := Value
  else if SameText(Key, 'Enabled') then
    SetEnabled(Value)
  else if SameText(Key, 'FreeWhenDone') then
    FFreeWhenDone := Value;
end;
{ @end $620660 }

{ @routine $6206E8 TXPhysicalFallBehaviour_SetIntProperty }
procedure TXPhysicalFallBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'VSpeedSign') then
    FVSpeedSign := Value
  else if SameText(Key, 'HSign') then
    FHSign := Value;
end;
{ @end $6206E8 }

{ @routine $620744 TXPhysicalFallBehaviour_SetFloatProperty }
procedure TXPhysicalFallBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'Speed') then
    FSpeed := Value
  else if SameText(Key, 'Deceleration') then
    FDeceleration := Value
  else if SameText(Key, 'VSpeed') then
    FVSpeed := Value
  else if SameText(Key, 'VDeceleration') then
    FVDeceleration := Value
  else if SameText(Key, 'Height') then
    FHeight := Value
  else if SameText(Key, 'ProgressDeltaTime') then
    SetProgressDeltaTime(Value)
  else if SameText(Key, 'Gravity') then
    FGravity := Value
  else if SameText(Key, 'EnergyLoss') then
    FEnergyLoss := Value
  else if SameText(Key, 'RotationSpeed') then
    FRotationSpeed := Value
  else if SameText(Key, 'Radius') then
    FRadius := Value;
end;
{ @end $620744 }

{ @routine $62091C TXPhysicalFallBehaviour_SetStringProperty }
procedure TXPhysicalFallBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $62091C }

{ @routine $62098C TXPhysicalFallBehaviour_SetAffineVectorProperty }
procedure TXPhysicalFallBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Direction') then
  begin
    FDirection[0] := X;
    FDirection[1] := Y;
    FDirection[2] := Z;
    NormalizeVector(FDirection);
  end;
end;
{ @end $62098C }

{ @routine $6209DC TXPhysicalFallBehaviour_GetBoolProperty }
function TXPhysicalFallBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Rotate') then
    Result := FRotate
  else if SameText(Key, 'Enabled') then
    Result := FEnabled
  else if SameText(Key, 'FreeWhenDone') then
    Result := FFreeWhenDone
  else
    Result := False;
end;
{ @end $6209DC }

{ @routine $620A60 TXPhysicalFallBehaviour_GetIntProperty }
function TXPhysicalFallBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'VSpeedSign') then
    Result := FVSpeedSign
  else if SameText(Key, 'HSign') then
    Result := FHSign
  else
    Result := 0;
end;
{ @end $620A60 }

{ @routine $620ABC TXPhysicalFallBehaviour_GetFloatProperty }
function TXPhysicalFallBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Speed') then
    Result := FSpeed
  else if SameText(Key, 'Deceleration') then
    Result := FDeceleration
  else if SameText(Key, 'VSpeed') then
    Result := FVSpeed
  else if SameText(Key, 'VDeceleration') then
    Result := FVDeceleration
  else if SameText(Key, 'Height') then
    Result := FHeight
  else if SameText(Key, 'ProgressDeltaTime') then
    Result := FProgressDeltaTime
  else if SameText(Key, 'Gravity') then
    Result := FGravity
  else if SameText(Key, 'EnergyLoss') then
    Result := FEnergyLoss
  else if SameText(Key, 'RotationSpeed') then
    Result := FRotationSpeed
  else if SameText(Key, 'Radius') then
    Result := FRadius
  else
    Result := 0;
end;
{ @end $620ABC }

{ @routine $620C94 TXPhysicalFallBehaviour_GetStringProperty }
function TXPhysicalFallBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $620C94 }

{ @routine $620CD4 TXPhysicalFallBehaviour_GetAffineVectorProperty }
procedure TXPhysicalFallBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Direction') then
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
{ @end $620CD4 }

{ @routine $620D38 TXPhysicalFallBehaviour_LoadFromStruct }
function TXPhysicalFallBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FSpeed := Node.ReadAsSingle('Speed', FSpeed);
    FDeceleration := Node.ReadAsSingle('Deceleration', FDeceleration);
    FVSpeed := Node.ReadAsSingle('VSpeed', FVSpeed);
    FVSpeedSign := Node.ReadAsInteger('VSpeedSign', FVSpeedSign);
    FVDeceleration := Node.ReadAsSingle('VDeceleration', FVDeceleration);
    FHeight := Node.ReadAsSingle('Height', FHeight);
    FHSign := Node.ReadAsInteger('HSign', FHSign);
    FProgressDeltaTime := Node.ReadAsSingle('ProgressDeltaTime', FProgressDeltaTime);
    FGravity := Node.ReadAsSingle('Gravity', FGravity);
    FEnergyLoss := Node.ReadAsSingle('EnergyLoss', FEnergyLoss);
    FRotationSpeed := Node.ReadAsSingle('RotationSpeed', FRotationSpeed);
    FRotate := Node.ReadAsBoolean('Rotate', FRotate);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    FFreeWhenDone := Node.ReadAsBoolean('FreeWhenDone', FFreeWhenDone);
    FDeltaTime := Node.ReadAsSingle('DeltaTime', FDeltaTime);
    Result := True;
  end;
end;
{ @end $620D38 }

{ @routine $620FFC TXPhysicalFallBehaviour_SaveToStruct }
function TXPhysicalFallBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('Speed', FSpeed);
    Node.WriteAsSingle('Deceleration', FDeceleration);
    Node.WriteAsSingle('VSpeed', FVSpeed);
    Node.WriteAsInteger('VSpeedSign', FVSpeedSign);
    Node.WriteAsSingle('VDeceleration', FVDeceleration);
    Node.WriteAsSingle('Height', FHeight);
    Node.WriteAsInteger('HSign', FHSign);
    Node.WriteAsSingle('ProgressDeltaTime', FProgressDeltaTime);
    Node.WriteAsSingle('Gravity', FGravity);
    Node.WriteAsSingle('EnergyLoss', FEnergyLoss);
    Node.WriteAsSingle('RotationSpeed', FRotationSpeed);
    Node.WriteAsBoolean('Rotate', FRotate);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Node.WriteAsBoolean('FreeWhenDone', FFreeWhenDone);
    Node.WriteAsSingle('DeltaTime', FDeltaTime);
    Result := True;
  end;
end;
{ @end $620FFC }

{ @routine $6212B8 TXPhysicalFallBehaviour_DoProgress }
procedure TXPhysicalFallBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Orientation, Axis, CurrentPosition, Normal: TAffineVector;
  Angle, Ground, KineticY, PotentialBefore, RemainingY, PotentialAfter, KineticX, RemainingX,
    HorizontalAlignment, VerticalAlignment, Elapsed, RemainingTime: Single;
  TickCount: Integer;
  Finished: Boolean;
begin
  if FEnabled then
  begin
    Finished := True;
    FDeltaTime := ActiveManager.GetCurrentIntervalFactor * ProgressTime.DeltaTime / FProgressDeltaTime + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      with OwnerBaseSceneObject do
      begin
        TickCount := OSWGeometry.Trunc(FDeltaTime);
        Elapsed := TickCount * FProgressDeltaTime;
        CurrentPosition := FPosition.GetAsAffineVector;
        CurrentPosition := VectorAdd(CurrentPosition, VectorScale(Self.FDirection, FSpeed * Elapsed));
        Ground := gProject.GetTerrain.RayCastIntersect(CurrentPosition[0], -CurrentPosition[2]) + FRadius;
        if FSpeed > 0 then FSpeed := FSpeed - FDeceleration * Elapsed;
        if FSpeed < 0 then FSpeed := 0;
        KineticX := Sqr(FSpeed) / 2;
        KineticY := Sqr(FVSpeed) / 2;
        if Self.FHeight < Ground then Self.FHeight := Ground;
        if (KineticX > 0) or (KineticY > 0) or (Self.FHeight > Ground) then
        begin
          Finished := False;
          PotentialBefore := FGravity * Self.FHeight;
          Self.FHeight := Self.FHeight - FVSpeedSign * FVSpeed * Elapsed - Sqr(Elapsed) * FGravity / 2;
          FVSpeed := FHSign * FGravity * Elapsed + FVSpeed;
          Normal := gProject.GetTerrain.GetNormal(CurrentPosition[0], -CurrentPosition[2]);
          HorizontalAlignment := VectorDotProduct(Self.FDirection, Normal);
          VerticalAlignment := VectorDotProduct(YVector, Normal);
          HorizontalAlignment := Abs(HorizontalAlignment);
          VerticalAlignment := Abs(VerticalAlignment);
          if Self.FHeight < Ground then
          begin
            Self.FHeight := Ground;
            PotentialAfter := FGravity * Self.FHeight;
            RemainingY := KineticY + PotentialBefore - PotentialAfter;
            RemainingY := (1 - VerticalAlignment * FEnergyLoss) * RemainingY;
            RemainingX := (1 - HorizontalAlignment * FEnergyLoss) * KineticX;
            if RemainingX < 0 then RemainingX := 0;
            if RemainingY < 0 then RemainingY := 0;
            FVSpeed := Sqrt(2 * RemainingY);
            FSpeed := Sqrt(2 * RemainingX);
            FHSign := -FHSign;
            FVSpeedSign := -FVSpeedSign;
          end;
          if FVSpeed < 0 then
          begin
            RemainingY := 0;
            FVSpeed := 0;
            PotentialAfter := KineticY + PotentialBefore;
            Self.FHeight := PotentialAfter / FGravity;
            FHSign := -FHSign;
            FVSpeedSign := -FVSpeedSign;
          end;
        end;
        CurrentPosition[1] := Self.FHeight;
        FPosition.SetAsAffineVector(CurrentPosition);
      end;
      if FRotate and (FSpeed > 0) then
      begin
        Finished := False;
        Axis := VectorCrossProduct(FDirection, YVector);
        NormalizeVector(Axis);
        Angle := FRotationSpeed * Elapsed;
        Orientation := OwnerBaseSceneObject.FDirection.GetAsAffineVector;
        RotateVector(Orientation, Axis, Angle);
        OwnerBaseSceneObject.FDirection.SetAsAffineVector(Orientation);
        Orientation := OwnerBaseSceneObject.FUp.GetAsAffineVector;
        RotateVector(Orientation, Axis, Angle);
        OwnerBaseSceneObject.FUp.SetAsAffineVector(Orientation);
      end;
      RemainingTime := Frac(FDeltaTime);
      FDeltaTime := RemainingTime;
      if Finished and FFreeWhenDone then Free;
    end;
  end;
end;
{ @end $6212B8 }

{ @routine $62169C TXTurnObjectBehaviour_WriteToFiler }
procedure TXTurnObjectBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FTurnAngle);
  Writer.WriteSingle(FCurrentAngle);
  Writer.WriteSingle(FTimeInterval);
  Writer.WriteBoolean(FEnabled);
end;
{ @end $62169C }

{ @routine $6216E0 TXTurnObjectBehaviour_ReadFromFiler }
procedure TXTurnObjectBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FTurnAngle := Reader.ReadSingle;
  FCurrentAngle := Reader.ReadSingle;
  FTimeInterval := Reader.ReadSingle;
  FEnabled := Reader.ReadBoolean;
end;
{ @end $6216E0 }

{ @routine $621724 TXTurnObjectBehaviour_Create }
constructor TXTurnObjectBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTurnAngle := 90;
  FCurrentAngle := 0;
  FTimeInterval := 1;
  FEnabled := True;
end;
{ @end $621724 }

{ @routine $621770 TXTurnObjectBehaviour_Destroy }
destructor TXTurnObjectBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $621770 }

{ @routine $621798 TXTurnObjectBehaviour_Assign }
procedure TXTurnObjectBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXTurnObjectBehaviour then
    with TXTurnObjectBehaviour(Source) do
    begin
      Self.FTurnAngle := FTurnAngle;
      Self.FCurrentAngle := FCurrentAngle;
      Self.FTimeInterval := FTimeInterval;
      Self.SetEnabled(FEnabled);
    end;
  inherited Assign(Source);
end;
{ @end $621798 }

{ @routine $6217DC TXTurnObjectBehaviour_FriendlyDescription }
class function TXTurnObjectBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Turn object behaviour';
end;
{ @end $6217DC }

{ @routine $621810 TXTurnObjectBehaviour_FriendlyName }
class function TXTurnObjectBehaviour.FriendlyName: AnsiString;
begin
  Result := 'Turn object';
end;
{ @end $621810 }

{ @routine $621838 TXTurnObjectBehaviour_UniqueItem }
class function TXTurnObjectBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $621838 }

{ @routine $62183C TXTurnObjectBehaviour_SetEnabled }
procedure TXTurnObjectBehaviour.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
  FCurrentAngle := 0;
end;
{ @end $62183C }

{ @routine $621848 TXTurnObjectBehaviour_SetBoolProperty }
procedure TXTurnObjectBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Enabled') then
    SetEnabled(Value);
end;
{ @end $621848 }

{ @routine $621880 TXTurnObjectBehaviour_SetFloatProperty }
procedure TXTurnObjectBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'TurnAngle') then
    FTurnAngle := Value
  else if SameText(Key, 'TimeInterval') then
    FTimeInterval := Value
  else if SameText(Key, 'CurrentAngle') then
    FCurrentAngle := Value;
end;
{ @end $621880 }

{ @routine $62191C TXTurnObjectBehaviour_SetStringProperty }
procedure TXTurnObjectBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $62191C }

{ @routine $62198C TXTurnObjectBehaviour_GetBoolProperty }
function TXTurnObjectBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Enabled') then
    Result := FEnabled
  else
    Result := False;
end;
{ @end $62198C }

{ @routine $6219C0 TXTurnObjectBehaviour_GetFloatProperty }
function TXTurnObjectBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'TurnAngle') then
    Result := FTurnAngle
  else if SameText(Key, 'TimeInterval') then
    Result := FTimeInterval
  else if SameText(Key, 'CurrentAngle') then
    Result := FCurrentAngle
  else
    Result := 0;
end;
{ @end $6219C0 }

{ @routine $621A60 TXTurnObjectBehaviour_GetStringProperty }
function TXTurnObjectBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $621A60 }

{ @routine $621AA0 TXTurnObjectBehaviour_LoadFromStruct }
function TXTurnObjectBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FTurnAngle := Node.ReadAsSingle('TurnAngle', FTurnAngle);
    FCurrentAngle := Node.ReadAsSingle('CurrentAngle', FCurrentAngle);
    FTimeInterval := Node.ReadAsSingle('TimeInterval', FTimeInterval);
    FEnabled := Node.ReadAsBoolean('Enabled', FEnabled);
    Result := True;
  end;
end;
{ @end $621AA0 }

{ @routine $621BC0 TXTurnObjectBehaviour_SaveToStruct }
function TXTurnObjectBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('TurnAngle', FTurnAngle);
    Node.WriteAsSingle('CurrentAngle', FCurrentAngle);
    Node.WriteAsSingle('TimeInterval', FTimeInterval);
    Node.WriteAsBoolean('Enabled', FEnabled);
    Result := True;
  end;
end;
{ @end $621BC0 }

{ @routine $621D00 TXTurnObjectBehaviour_DoProgress }
procedure TXTurnObjectBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Step: Single;
  UpDirection: TAffineVector;
begin
  if FEnabled then
  begin
    with OwnerBaseSceneObject do
    begin
      UpDirection := FUp.GetAsAffineVector;
      Step := FTurnAngle * ProgressTime.DeltaTime / FTimeInterval;
      if Abs(FCurrentAngle + Step) >= Abs(FTurnAngle) then
      begin
        Step := FTurnAngle - FCurrentAngle;
        SetEnabled(False);
      end;
      FCurrentAngle := FCurrentAngle + Step;
      RotateVector(UpDirection, FDirection.GetAsAffineVector, Step * Pi / 180);
      FUp.SetAsAffineVector(UpDirection);
    end;
  end;
end;
{ @end $621D00 }

{ @routine $621DC4 TXTLFAnimationBehaviour_WriteToFiler }
procedure TXTLFAnimationBehaviour.WriteToFiler(Writer: TWriter);
var
  Index: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(GetCount);
  for Index := 0 to GetCount - 1 do
  begin
    Writer.WriteBoolean(not GetObject(Index).FActive);
    Writer.WriteInteger(GetObject(Index).FUniqueID);
    Writer.WriteString(GetObject(Index).GetPlayerName);
    Writer.WriteString(GetObject(Index).GetCustomName);
  end;
  if FTLFObject <> nil then
  begin
    Writer.WriteBoolean(not FTLFObject.FActive);
    Writer.WriteInteger(FTLFObject.FUniqueID);
    Writer.WriteString(FTLFObject.GetCustomName);
    Writer.WriteString(FTLFObject.GetPlayerName);
  end
  else
  begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
end;
{ @end $621DC4 }

{ @routine $621F24 TXTLFAnimationBehaviour_ReadFromFiler }
procedure TXTLFAnimationBehaviour.ReadFromFiler(Reader: TReader);
var
  IsChild: Boolean;
  Index, ID: Integer;
  CustomName, PlayerName: AnsiString;
  Item: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  ClearObjects;
  for Index := 0 to Reader.ReadInteger - 1 do
  begin
    Item := nil;
    IsChild := Reader.ReadBoolean;
    ID := Reader.ReadInteger;
    CustomName := Reader.ReadString;
    PlayerName := Reader.ReadString;
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if (CustomName <> '') and IsChild then
        Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
      else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
        Item := TXGameObject(OwnerBaseSceneObject)
      else if ID > 0 then
        Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then
        Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
    end;
    if Item <> nil then
      AddObject(Item);
  end;
  IsChild := Reader.ReadBoolean;
  ID := Reader.ReadInteger;
  CustomName := Reader.ReadString;
  PlayerName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    Item := nil;
    if (CustomName <> '') and IsChild then
      Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
    else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
      Item := TXGameObject(OwnerBaseSceneObject)
    else if ID > 0 then
      Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
    else if CustomName <> '' then
      Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
    if Item <> nil then
      FTLFObject := Item
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
  end
  else
    FTLFObject := TXGameObject(OwnerBaseSceneObject);
  FLastFrame := -1;
end;
{ @end $621F24 }

{ @routine $622194 TXTLFAnimationBehaviour_AddObject }
procedure TXTLFAnimationBehaviour.AddObject(Item: TXGameObject);
begin
  FObjects.Add(Item);
  FMatrices.Add(Item.GetMatrix);
  FLastFrame := -1;
end;
{ @end $622194 }

{ @routine $6221C8 TXTLFAnimationBehaviour_RemoveObject }
procedure TXTLFAnimationBehaviour.RemoveObject(Item: TXGameObject);
var
  Index: Integer;
begin
  Index := FObjects.IndexOf(Item);
  if Index <> -1 then
  begin
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
  end;
  FLastFrame := -1;
end;
{ @end $6221C8 }

{ @routine $6221FC TXTLFAnimationBehaviour_DeleteObject }
procedure TXTLFAnimationBehaviour.DeleteObject(Index: Integer);
var
  Item: TXGameObject;
begin
  if (Index > -1) and (FObjects.Count > Index) then
  begin
    Item := TXGameObject(FObjects.List^[Index]);
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
  end;
  FLastFrame := -1;
end;
{ @end $6221FC }

{ @routine $622230 TXTLFAnimationBehaviour_ClearObjects }
procedure TXTLFAnimationBehaviour.ClearObjects;
begin
  FObjects.Clear;
  FMatrices.Clear;
  FLastFrame := -1;
end;
{ @end $622230 }

{ @routine $62224C TXTLFAnimationBehaviour_RemoveAndDestroyObject }
procedure TXTLFAnimationBehaviour.RemoveAndDestroyObject(Item: TXGameObject);
var
  Index: Integer;
begin
  Index := FObjects.IndexOf(Item);
  if Index <> -1 then
  begin
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
    Item.Destroy;
  end;
  FLastFrame := -1;
end;
{ @end $62224C }

{ @routine $62228C TXTLFAnimationBehaviour_DeleteAndDestroyObject }
procedure TXTLFAnimationBehaviour.DeleteAndDestroyObject(Index: Integer);
var
  Item: TXGameObject;
begin
  if (Index > -1) and (Index < FObjects.Count) then
  begin
    Item := TXGameObject(FObjects.List^[Index]);
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
    Item.Destroy;
  end;
  FLastFrame := -1;
end;
{ @end $62228C }

{ @routine $6222D0 TXTLFAnimationBehaviour_CleanObjects }
procedure TXTLFAnimationBehaviour.CleanObjects;
begin
  FObjects.Clean;
  FMatrices.Clear;
  FLastFrame := -1;
end;
{ @end $6222D0 }

{ @routine $6222EC TXTLFAnimationBehaviour_Assign }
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
{ @end $6222EC }

{ @routine $622338 TXTLFAnimationBehaviour_Create }
constructor TXTLFAnimationBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTLFObject := nil;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FMatrices := TMatrixList.Create;
  FMatrices.ReleaseOnClear := False;
  FLastFrame := -1;
end;
{ @end $622338 }

{ @routine $6223AC TXTLFAnimationBehaviour_Destroy }
destructor TXTLFAnimationBehaviour.Destroy;
begin
  inherited Destroy;
  FObjects.Free;
  FMatrices.Free;
end;
{ @end $6223AC }

{ @routine $6223E4 TXTLFAnimationBehaviour_DoProgress }
procedure TXTLFAnimationBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Index: Integer;
  First, Second, Matrix: TMatrix;
  T: Single;
begin
  if (FTLFObject <> nil) and (FTLFObject.FActor.FCurrentFrame <> FLastFrame) then
  begin
    with FTLFObject.FActor do
    begin
      Self.FLastFrame := FCurrentFrame;
      if FTransitionFrame > -1 then
      begin
        T := ClampValue((FEndFrame - (FTransitionFrame + FFrameDelta)) /
          (FEndFrame - FStartFrame), 0, 1);
        First := FMasterObject.GetTransformationFrameListMatrix(Self.FLastFrame);
        Second := FMasterObject.GetTransformationFrameListMatrix(FTransitionFrame);
        MatrixLerp(First, Second, T, Matrix);
      end
      else
        Matrix := FMasterObject.GetTransformationFrameListMatrix(Self.FLastFrame);
    end;
    for Index := FObjects.Count - 1 downto 0 do
      TXGameObject(FObjects.List^[Index]).ForceLocalMatrix(MatrixMultiply(FMatrices.Get(Index), Matrix));
  end;
end;
{ @end $6223E4 }

{ @routine $622534 TXTLFAnimationBehaviour_FriendlyDescription }
class function TXTLFAnimationBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TLFAnimationBehaviour';
end;
{ @end $622534 }

{ @routine $622568 TXTLFAnimationBehaviour_FriendlyName }
class function TXTLFAnimationBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationBehaviour';
end;
{ @end $622568 }

{ @routine $62259C TXTLFAnimationBehaviour_UniqueItem }
class function TXTLFAnimationBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $62259C }

{ @routine $6225A0 TXTLFAnimationBehaviour_SetIntProperty }
procedure TXTLFAnimationBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Obj: TXGameObject;
begin
  if SameText(Key, 'AddObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then AddObject(Obj);
  end
  else if SameText(Key, 'SetTLFObject') then
    FTLFObject := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject))
  else if SameText(Key, 'RemoveAndDestroyObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then RemoveAndDestroyObject(Obj);
  end
  else if SameText(Key, 'DeleteAndDestroyObject') then
    DeleteAndDestroyObject(Value)
  else if SameText(Key, 'CleanObjects') then
    CleanObjects
  else if SameText(Key, 'RemoveObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then RemoveObject(Obj);
  end
  else if SameText(Key, 'DeleteObject') then
    DeleteObject(Value)
  else
    ClearObjects;
  FLastFrame := -1;
end;
{ @end $6225A0 }

{ @routine $62272C TXTLFAnimationBehaviour_SetStringProperty }
procedure TXTLFAnimationBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $62272C }

{ @routine $62279C TXTLFAnimationBehaviour_GetIntProperty }
function TXTLFAnimationBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'GetCount') then
    Result := GetCount
  else
    Result := 0;
end;
{ @end $62279C }

{ @routine $6227D8 TXTLFAnimationBehaviour_GetStringProperty }
function TXTLFAnimationBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $6227D8 }

{ @routine $622818 TXTLFAnimationBehaviour_GetObject }
function TXTLFAnimationBehaviour.GetObject(Index: Integer): TXGameObject;
begin
  Result := TXGameObject(FObjects.List^[Index]);
end;
{ @end $622818 }

{ @routine $622824 TXTLFAnimationBehaviour_GetCount }
function TXTLFAnimationBehaviour.GetCount: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $622824 }

{ @routine $62282C TXTLFAnimationBehaviour_LoadFromStruct }
function TXTLFAnimationBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  IsChild: Boolean;
  Index, ID: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
  PlayerName, CustomName: AnsiString;
  Item: TXGameObject;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    ClearObjects;
    ObjectsNode := Node.GetChild('Objects');
    if (ObjectsNode <> nil) and (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      for Index := 0 to ObjectsNode.GetCount - 1 do
      begin
        Entry := ObjectsNode.GetChildByIndex(Index);
        Item := nil;
        IsChild := Entry.ReadAsBoolean('IsChild', False);
        ID := Entry.ReadAsInteger('UniqId', 0);
        CustomName := Entry.ReadAsString('CustomName', '');
        PlayerName := Entry.ReadAsString('PlayerName', '');
        if (CustomName <> '') and IsChild then
          Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
        else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
          Item := TXGameObject(OwnerBaseSceneObject)
        else if ID > 0 then
          Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
        else if CustomName <> '' then
          Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
        if Item <> nil then
          AddObject(Item);
      end;
    IsChild := Node.ReadAsBoolean('TLFObjectChild', False);
    ID := Node.ReadAsInteger('TLFObjectID', 0);
    CustomName := Node.ReadAsString('TLFObjectCustom', '');
    PlayerName := Node.ReadAsString('TLFObjectPlayer', '');
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      Item := nil;
      if (CustomName <> '') and IsChild then
        Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
      else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
        Item := TXGameObject(OwnerBaseSceneObject)
      else if ID > 0 then
        Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then
        Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
      if Item <> nil then
        FTLFObject := Item
      else
        FTLFObject := TXGameObject(OwnerBaseSceneObject);
    end
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
    FLastFrame := -1;
    Result := True;
  end;
end;
{ @end $62282C }

{ @routine $622C00 TXTLFAnimationBehaviour_SaveToStruct }
function TXTLFAnimationBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Index: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    if GetCount > 0 then
    begin
      ObjectsNode := Node.AddChild('Objects');
      for Index := 0 to GetCount - 1 do
      begin
        Entry := ObjectsNode.AddChild('*');
        Entry.WriteAsBoolean('IsChild', not GetObject(Index).FActive);
        Entry.WriteAsInteger('UniqId', GetObject(Index).FUniqueID);
        Entry.WriteAsString('PlayerName', GetObject(Index).GetPlayerName);
        Entry.WriteAsString('CustomName', GetObject(Index).GetCustomName);
      end;
    end;
    if FTLFObject <> nil then
    begin
      Node.WriteAsBoolean('TLFObjectChild', not FTLFObject.FActive);
      Node.WriteAsInteger('TLFObjectID', FTLFObject.FUniqueID);
      Node.WriteAsString('TLFObjectCustom', FTLFObject.GetCustomName);
      Node.WriteAsString('TLFObjectPlayer', FTLFObject.GetPlayerName);
    end
    else
    begin
      Node.WriteAsBoolean('TLFObjectChild', False);
      Node.WriteAsInteger('TLFObjectID', 0);
      Node.WriteAsString('TLFObjectCustom', '');
      Node.WriteAsString('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;
{ @end $622C00 }

{ @routine $622F2C TXThrowBehaviour_WriteToFiler }
procedure TXThrowBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteSingle(FHSpeed);
  Writer.WriteSingle(FHDeceleration);
  Writer.WriteBoolean(FIsThrown);
  Writer.WriteBoolean(FFallen);
  Writer.WriteBoolean(FRotateToTangent);
  Writer.Write(FTargetPosition, SizeOf(FTargetPosition));
  Writer.WriteString(FOnTerrainCollideEvent);
  Writer.WriteString(FOnStopEvent);
  Writer.WriteSingle(FOnceEnergyLoss);
  Writer.WriteSingle(FDecFactor);
  Writer.WriteBoolean(FRayCastWater);
end;
{ @end $622F2C }

{ @routine $622FC0 TXThrowBehaviour_ReadFromFiler }
procedure TXThrowBehaviour.ReadFromFiler(Reader: TReader);
var
  Version: Integer;
begin
  inherited ReadFromFiler(Reader);
  Version := Reader.ReadInteger;
  FHSpeed := Reader.ReadSingle;
  FHDeceleration := Reader.ReadSingle;
  FIsThrown := Reader.ReadBoolean;
  FFallen := Reader.ReadBoolean;
  FRotateToTangent := Reader.ReadBoolean;
  Reader.Read(FTargetPosition, SizeOf(FTargetPosition));
  FOnTerrainCollideEvent := Reader.ReadString;
  FOnStopEvent := Reader.ReadString;
  FOnceEnergyLoss := Reader.ReadSingle;
  FDecFactor := Reader.ReadSingle;
  if Version > 0 then FRayCastWater := Reader.ReadBoolean;
end;
{ @end $622FC0 }

{ @routine $6230A8 TXThrowBehaviour_Create }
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
{ @end $6230A8 }

{ @routine $62312C TXThrowBehaviour_Destroy }
destructor TXThrowBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $62312C }

{ @routine $623154 TXThrowBehaviour_Assign }
procedure TXThrowBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXThrowBehaviour then
    with TXThrowBehaviour(Source) do
    begin
      Self.FHSpeed := FHSpeed;
      Self.FHDeceleration := FHDeceleration;
      Self.FIsThrown := FIsThrown;
      Self.FFallen := FFallen;
      Self.FRotateToTangent := FRotateToTangent;
      Self.FTargetPosition := FTargetPosition;
      Self.FOnTerrainCollideEvent := FOnTerrainCollideEvent;
      Self.FOnStopEvent := FOnStopEvent;
      Self.FOnceEnergyLoss := FOnceEnergyLoss;
      Self.FDecFactor := FDecFactor;
      Self.FRayCastWater := FRayCastWater;
    end;
  inherited Assign(Source);
end;
{ @end $623154 }

{ @routine $6231D4 TXThrowBehaviour_Reset }
procedure TXThrowBehaviour.Reset;
begin
  inherited Reset;
  FHSpeed := 0;
  FHDeceleration := 0;
  FIsThrown := True;
  FFallen := False;
  FRotateToTangent := False;
  FTargetPosition := AffineVectorMake(0, 0, 0);
end;
{ @end $6231D4 }

{ @routine $623220 TXThrowBehaviour_SetFloatProperty }
procedure TXThrowBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'HSpeed') then
    FHSpeed := Value
  else if SameText(Key, 'VSpeed') then
    FVSpeed := Value
  else if SameText(Key, 'HDeceleration') then
    FHDeceleration := Value
  else if SameText(Key, 'VDeceleration') then
    FVDeceleration := Value
  else if SameText(Key, 'OnceEnergyLoss') then
    FOnceEnergyLoss := Value
  else if SameText(Key, 'DecFactor') then
    FDecFactor := Value
  else
    inherited SetFloatProperty(Key, Value);
end;
{ @end $623220 }

{ @routine $62334C TXThrowBehaviour_SetBoolProperty }
procedure TXThrowBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Fallen') then
    FFallen := Value
  else if SameText(Key, 'IsThrown') then
    FIsThrown := Value
  else if SameText(Key, 'RotateToTangent') then
    FRotateToTangent := Value
  else if SameText(Key, 'RayCastWater') then
    FRayCastWater := Value
  else
    inherited SetBoolProperty(Key, Value);
end;
{ @end $62334C }

{ @routine $62340C TXThrowBehaviour_SetAffineVectorProperty }
procedure TXThrowBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'TargetPosition') then
  begin
    FTargetPosition[0] := X;
    FTargetPosition[1] := Y;
    FTargetPosition[2] := Z;
  end
  else if SameText(Key, 'Direction') then
  begin
    FDirection[0] := X;
    FDirection[1] := Y;
    FDirection[2] := Z;
  end
  else
    inherited SetAffineVectorProperty(Key, X, Y, Z);
end;
{ @end $62340C }

{ @routine $6234A4 TXThrowBehaviour_SetStringProperty }
procedure TXThrowBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'OnTerrainCollideEvent') then
    FOnTerrainCollideEvent := Value
  else if SameText(Key, 'OnStopEvent') then
    FOnStopEvent := Value
  else if SameText(Key, 'GetDirectionBySpeedAndTrgPos') then
    GetDirectionBySpeedAndTrgPos
  else if SameText(Key, 'SetupSpeedByDirection') then
    SetupSpeedByDirection
  else
    inherited SetStringProperty(Key, Value);
end;
{ @end $6234A4 }

{ @routine $6235E0 TXThrowBehaviour_GetBoolProperty }
function TXThrowBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Fallen') then
    Result := FFallen
  else if SameText(Key, 'IsThrown') then
    Result := FIsThrown
  else if SameText(Key, 'RotateToTangent') then
    Result := FRotateToTangent
  else if SameText(Key, 'CalcSpeedByDirAndTrgPos') then
    Result := CalcSpeedByDirAndTrgPos
  else if SameText(Key, 'CalcDirByHSpeedAndTrgPos') then
    Result := CalcDirByHSpeedAndTrgPos
  else if SameText(Key, 'RayCastWater') then
    Result := FRayCastWater
  else
    Result := inherited GetBoolProperty(Key);
end;
{ @end $6235E0 }

{ @routine $623714 TXThrowBehaviour_GetFloatProperty }
function TXThrowBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'HEnergy') then
    Result := Sqr(FHSpeed) / 2
  else if SameText(Key, 'VEnergy') then
    Result := Sqr(FVSpeed) / 2
  else if SameText(Key, 'Speed') then
    Result := FSpeed
  else if SameText(Key, 'HSpeed') then
    Result := FHSpeed
  else if SameText(Key, 'VSpeed') then
    Result := FVSpeed
  else if SameText(Key, 'HDeceleration') then
    Result := FHDeceleration
  else if SameText(Key, 'VDeceleration') then
    Result := FVDeceleration
  else if SameText(Key, 'OnceEnergyLoss') then
    Result := FOnceEnergyLoss
  else if SameText(Key, 'DecFactor') then
    Result := FDecFactor
  else
    Result := inherited GetFloatProperty(Key);
end;
{ @end $623714 }

{ @routine $6238D8 TXThrowBehaviour_GetVectorProperty }
procedure TXThrowBehaviour.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'Direction') then
  begin
    X := FDirection[0];
    Y := FDirection[1];
    Z := FDirection[2];
  end
  else if SameText(Key, 'TargetPosition') then
  begin
    X := FTargetPosition[0];
    Y := FTargetPosition[1];
    Z := FTargetPosition[2];
  end
  else inherited GetVectorProperty(Key, X, Y, Z, W);
end;
{ @end $6238D8 }

{ @routine $62397C TXThrowBehaviour_GetAffineVectorProperty }
procedure TXThrowBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Direction') then
  begin
    X := FDirection[0];
    Y := FDirection[1];
    Z := FDirection[2];
  end
  else if SameText(Key, 'TargetPosition') then
  begin
    X := FTargetPosition[0];
    Y := FTargetPosition[1];
    Z := FTargetPosition[2];
  end
  else
    inherited GetAffineVectorProperty(Key, X, Y, Z);
end;
{ @end $62397C }

{ @routine $623A1C TXThrowBehaviour_GetStringProperty }
function TXThrowBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'OnTerrainCollideEvent') then
    Result := FOnTerrainCollideEvent
  else if SameText(Key, 'OnStopEvent') then
    Result := FOnStopEvent
  else
    Result := inherited GetStringProperty(Key);
end;
{ @end $623A1C }

{ @routine $623AA0 TXThrowBehaviour_LoadFromStruct }
function TXThrowBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Result := inherited LoadFromStruct(Node);
    SetName(Node.ReadAsString('Name', FName));
    FHSpeed := Node.ReadAsSingle('HSpeed', FHSpeed);
    FHDeceleration := Node.ReadAsSingle('HDeceleration ', FHDeceleration);
    FIsThrown := Node.ReadAsBoolean('IsThrown', FIsThrown);
    FFallen := Node.ReadAsBoolean('Fallen', FFallen);
    FRotateToTangent := Node.ReadAsBoolean('RotateToTangent', FRotateToTangent);
    FTargetPosition := Node.ReadAsAffineVector('TargetPosition', FTargetPosition, 3);
    FOnTerrainCollideEvent := Node.ReadAsString('OnTerrainCollideEvent', FOnTerrainCollideEvent);
    FOnStopEvent := Node.ReadAsString('OnStopEvent', FOnStopEvent);
    FOnceEnergyLoss := Node.ReadAsSingle('OnceEnergyLoss', FOnceEnergyLoss);
    FDecFactor := Node.ReadAsSingle('DecFactor', FDecFactor);
    FRayCastWater := Node.ReadAsBoolean('RayCastWater', FRayCastWater);
    Result := True;
  end;
end;
{ @end $623AA0 }

{ @routine $623D2C TXThrowBehaviour_SaveToStruct }
function TXThrowBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Result := inherited SaveToStruct(Node);
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('HSpeed', FHSpeed);
    Node.WriteAsSingle('HDeceleration ', FHDeceleration);
    Node.WriteAsBoolean('IsThrown', FIsThrown);
    Node.WriteAsBoolean('Fallen', FFallen);
    Node.WriteAsBoolean('RotateToTangent', FRotateToTangent);
    Node.WriteAsAffineVector('TargetPosition', FTargetPosition, 3);
    Node.WriteAsString('OnTerrainCollideEvent', FOnTerrainCollideEvent);
    Node.WriteAsString('OnStopEvent', FOnStopEvent);
    Node.WriteAsSingle('OnceEnergyLoss', FOnceEnergyLoss);
    Node.WriteAsSingle('DecFactor', FDecFactor);
    Node.WriteAsBoolean('RayCastWater', FRayCastWater);
    Result := True;
  end;
end;
{ @end $623D2C }

{ @routine $62404C TXThrowBehaviour_GetDirectionBySpeedAndTrgPos }
// @nested $623F84 SetParams
procedure TXThrowBehaviour.GetDirectionBySpeedAndTrgPos;
var
  Height, Angle, FlightTime, Distance, TargetHeight, Deceleration: Single;
  Index: Integer;
  procedure SetParams(Value: Single); // @addr $623F84
  var
    Direction, Axis: TAffineVector;
  begin
    Direction := VectorSubtract(FTargetPosition, OwnerBaseSceneObject.FPosition.GetAsAffineVector);
    Direction[1] := 0;
    NormalizeVector(Direction);
    Axis := VectorCrossProduct(Direction, YVector);
    RotateVector(Direction, Axis, -Value);
    FDirection := Direction;
    FHSpeed := Cos(Value) * FSpeed;
    FVSpeed := Sin(Value) * FSpeed;
    FHDeceleration := 0;
    FVDeceleration := Abs(Sin(Value) * FDeceleration);
    FIsThrown := True;
  end;
begin
  Distance := VectorDistance2D(OwnerBaseSceneObject.FPosition.GetAsAffineVector, FTargetPosition);
  TargetHeight := FTargetPosition[1] - OwnerBaseSceneObject.FPosition.FCoords[1];
  Deceleration := FDeceleration;
  Deceleration := 0;
  for Index := -90 to 90 do
  begin
    Angle := DegToRad(Index);
    if Sqr(FSpeed * Cos(Angle)) - 2 * Deceleration * Distance >= 0 then
    begin
      FlightTime := Distance / (FSpeed * Cos(Angle));
      Height := (FlightTime * FSpeed) * Sin(Angle) - Sqr(FlightTime) * FGravity / 2;
      if Height > TargetHeight then
      begin
        SetParams(Angle);
        Exit;
      end;
    end;
  end;
  SetParams(Pi / 4);
end;
{ @end $62404C }

{ @routine $62415C TXThrowBehaviour_SetupSpeedByDirection }
procedure TXThrowBehaviour.SetupSpeedByDirection;
var
  Angle: Single;
begin
  Angle := ArcCos(VectorDotProduct(YVector, VectorNormalize(FDirection)));
  Angle := Pi / 2 - Angle;
  FHSpeed := FSpeed * Cos(Angle);
  FVSpeed := FSpeed * Sin(Angle);
  FHDeceleration := FDeceleration * Cos(Angle);
  FVDeceleration := Abs(FDeceleration * Sin(Angle));
end;
{ @end $62415C }

{ @routine $6241E8 TXThrowBehaviour_CalcSpeedByDirAndTrgPos }
function TXThrowBehaviour.CalcSpeedByDirAndTrgPos: Boolean;
var
  Position, HorizontalDirection, Direction: TAffineVector;
  FlightTime, Angle, Distance, SourceHeight, TargetHeight: Single;
begin
  Result := False;
  Position := OwnerBaseSceneObject.FPosition.GetAsAffineVector;
  Direction := VectorSubtract(FTargetPosition, Position);
  Direction[1] := 0;
  if (VectorLength(Direction) > 0) and (VectorLengthXZ(FDirection) > 0) then
  begin
    HorizontalDirection := FDirection;
    HorizontalDirection[1] := 0;
    if Abs(VectorAngleCosine(Direction, HorizontalDirection) - 1) < 0.000001 then
    begin
      Angle := GetAngleBetweenVectors(YVector, FDirection);
      Angle := OSWGeometry.DegToRad(90 - Angle);
      Distance := VectorDistance2D(Position, FTargetPosition);
      SourceHeight := Position[1];
      TargetHeight := FTargetPosition[1];
      if (FGravity > 0) and ((TargetHeight - SourceHeight) / Distance < OSWGeometry.Tan(Angle)) then
      begin
        FlightTime := Sqrt((OSWGeometry.Tan(Angle) * Distance + (SourceHeight - TargetHeight)) * (2 / FGravity));
        FSpeed := Distance / (Cos(Angle) * FlightTime);
        FHSpeed := FSpeed * Cos(Angle);
        FVSpeed := FSpeed * Sin(Angle);
        FDeceleration := 0;
        FHDeceleration := 0;
        FVDeceleration := 0;
        Result := True;
      end;
    end;
  end;
end;
{ @end $6241E8 }

{ @routine $624398 TXThrowBehaviour_CalcDirByHSpeedAndTrgPos }
function TXThrowBehaviour.CalcDirByHSpeedAndTrgPos: Boolean;
var
  { The two trajectory solvers use the same local layout. }
  Position, HorizontalDirection, Direction: TAffineVector;
  FlightTime, Angle, Distance, SourceHeight, TargetHeight: Single;
begin
  Result := False;
  Position := OwnerBaseSceneObject.FPosition.GetAsAffineVector;
  Distance := VectorDistance2D(Position, FTargetPosition);
  if (Distance > 0) and (FHSpeed > 0) then
  begin
    FlightTime := Distance / FHSpeed;
    SourceHeight := Position[1];
    TargetHeight := FTargetPosition[1];
    FVSpeed := (Sqr(FlightTime) * FGravity / 2 + (TargetHeight - SourceHeight)) / FlightTime;
    FDeceleration := 0;
    FHDeceleration := 0;
    FVDeceleration := 0;
    FDirection := VectorSubtract(FTargetPosition, Position);
    FDirection[1] := Distance * FVSpeed / FHSpeed;
    NormalizeVector(FDirection);
    Result := True;
  end;
end;
{ @end $624398 }

{ @routine $624480 TXThrowBehaviour_DoProgress }
procedure TXThrowBehaviour.DoProgress(const ProgressTime: TProgressTimes);
const
  MinSpeed = 0.01;
  MinEnergy = 1e-6;
  StopEnergy = 0.001;
var
  VerticalEnergy, GroundPotential, HorizontalEnergy, RemainingHorizontal, Angle, Ground,
    KineticY, InitialPotential, Elapsed, RemainingTime, ImpactTime, HorizontalFactor,
    VerticalFactor, AverageSpeed, VerticalSpeed: Single;
  Finished: Boolean;
  Orientation, Axis, ThrowPosition, Normal: TAffineVector;
  Heading: TAffineVector;
  Start: TAffineVector;
  InitialSpeed, QuadraticA, QuadraticB, QuadraticC: Single;
  GroundTest: Single;
  Steps: Integer;
  NotifyPosition: Boolean;
begin
  if FEnabled then
  begin
    Finished := True;
    NotifyPosition := False;
    FDeltaTime := ActiveManager.GetCurrentIntervalFactor * ProgressTime.DeltaTime / FProgressDeltaTime + FDeltaTime;
    if FDeltaTime > 1 then
    begin
      with TXGameObject(OwnerBaseSceneObject) do
        if FIsThrown then
        begin
          Steps := OSWGeometry.Trunc(FDeltaTime);
          Elapsed := Steps * FProgressDeltaTime;
          Heading := Self.FDirection;
          Heading[1] := 0;
          NormalizeVector(Heading);
          AverageSpeed := FHSpeed - FHDeceleration * Elapsed / 2;
          if AverageSpeed < 0 then AverageSpeed := 0;
          Start := FPosition.GetAsAffineVector;
          InitialSpeed := FHSpeed;
          ThrowPosition := FPosition.GetAsAffineVector;
          ThrowPosition := VectorAdd(ThrowPosition, VectorScale(Heading, AverageSpeed * Elapsed));
          Ground := gProject.GetTerrain.RayCastIntersect(ThrowPosition[0], -ThrowPosition[2]) + FRadius;
          if FRayCastWater then
          begin
            GroundTest := gProject.GetTerrain.GetOnRayCastWater(ThrowPosition[0], Ground, ThrowPosition[2], FRadius);
            if GroundTest > Ground then Ground := GroundTest;
          end;
          if FFallen and (FHSpeed > 0) then FHSpeed := FHSpeed - FHDeceleration * Elapsed;
          if FHSpeed < MinSpeed then FHSpeed := 0;
          HorizontalEnergy := Sqr(FHSpeed) / 2;
          KineticY := Sqr(FVSpeed) / 2;
          if FOnceEnergyLoss > 0 then
          begin
            if FHSpeed > 0 then
            begin
              Angle := ArcTan(Abs(FVSpeed / FHSpeed));
              HorizontalFactor := Cos(Angle);
              VerticalFactor := Sin(Angle);
              VerticalFactor := 1;
            end
            else
            begin
              HorizontalFactor := 0;
              VerticalFactor := 1;
            end;
            VerticalEnergy := (1 - VerticalFactor * FOnceEnergyLoss) * KineticY;
            RemainingHorizontal := (1 - HorizontalFactor * FOnceEnergyLoss) * HorizontalEnergy;
            if RemainingHorizontal < MinSpeed then RemainingHorizontal := 0;
            if VerticalEnergy < MinSpeed then VerticalEnergy := 0;
            FVSpeed := Sqrt(2 * VerticalEnergy);
            FHSpeed := Sqrt(2 * RemainingHorizontal);
            FOnceEnergyLoss := -1;
          end;
          ImpactTime := Elapsed;
          if (HorizontalEnergy > MinEnergy) or (KineticY > MinEnergy) then
          begin
            Finished := False;
            InitialPotential := FGravity * FHeight;
            VerticalSpeed := FVSpeed - FGravity * Elapsed;
            AverageSpeed := (VerticalSpeed - FVSpeed) / 2 + FVSpeed;
            if FFallen then
            begin
              VerticalSpeed := VerticalSpeed - FVDeceleration * Elapsed;
              AverageSpeed := (VerticalSpeed - FVSpeed) / 2 + FVSpeed;
            end;
            ImpactTime := Elapsed;
            if AverageSpeed * Elapsed + FHeight >= Ground then
            begin
              FHeight := AverageSpeed * Elapsed + FHeight;
              FVSpeed := FVSpeed - FGravity * Elapsed;
              if FFallen then FVSpeed := FVSpeed - FVDeceleration * Elapsed;
            end
            else
            begin
              QuadraticA := FGravity / 2;
              QuadraticB := -FVSpeed;
              QuadraticC := -(FHeight - Ground);
              GroundTest := Sqr(QuadraticB) - 4 * QuadraticA * QuadraticC;
              if GroundTest >= 0 then ImpactTime := (-QuadraticB + Sqrt(GroundTest)) / (2 * QuadraticA)
              else ImpactTime := 0;
              AverageSpeed := InitialSpeed - FHDeceleration * ImpactTime / 2;
              if AverageSpeed < 0 then AverageSpeed := 0;
              ThrowPosition := VectorAdd(Start, VectorScale(Heading, AverageSpeed * ImpactTime));
              FVSpeed := FVSpeed - FGravity * ImpactTime;
              if FFallen then FVSpeed := FVSpeed - FVDeceleration * ImpactTime;
              if FOnTerrainCollideEvent <> '' then
              begin
                gIntRegister0 := BehaviourObjToScriptHandle(Self);
                gBoolRegister0 := FFallen;
                ExecuteState(FOnTerrainCollideEvent);
              end;
              Normal := gProject.GetTerrain.GetNormal(ThrowPosition[0], -ThrowPosition[2]);
              if FHSpeed > 0 then
              begin
                Angle := ArcTan(Abs(FVSpeed / FHSpeed));
                HorizontalFactor := Cos(Angle);
                VerticalFactor := Sin(Angle);
                VerticalFactor := 1;
              end
              else
              begin
                HorizontalFactor := 0;
                VerticalFactor := 1;
              end;
              FHeight := Ground;
              GroundPotential := FGravity * FHeight;
              VerticalEnergy := KineticY + InitialPotential - GroundPotential;
              VerticalEnergy := (1 - VerticalFactor * FEnergyLoss) * VerticalEnergy;
              RemainingHorizontal := (1 - HorizontalFactor * FEnergyLoss) * HorizontalEnergy;
              if RemainingHorizontal < MinSpeed then RemainingHorizontal := 0;
              if VerticalEnergy < MinSpeed then VerticalEnergy := 0;
              FVSpeed := Sqrt(2 * VerticalEnergy);
              FHSpeed := Sqrt(2 * RemainingHorizontal);
              if VerticalEnergy > StopEnergy then
                FHDeceleration := FHSpeed / FVSpeed * FDecFactor * ((FGravity + FVDeceleration) / 2)
              else FHSpeed := 0;
              FFallen := True;
            end;
          end;
          ThrowPosition[1] := FHeight;
          FPosition.SetDirectAffine(ThrowPosition);
          NotifyPosition := True;
          if FRotate and (FHSpeed > 0) then
          begin
            if not FRotateToTangent then
            begin
              Finished := False;
              Axis := VectorCrossProduct(Self.FDirection, YVector);
              NormalizeVector(Axis);
              Angle := FRotationSpeed * Elapsed;
              Orientation := FDirection.GetAsAffineVector;
              RotateVector(Orientation, Axis, Angle);
              FDirection.SetAsAffineVector(Orientation);
              Orientation := FUp.GetAsAffineVector;
              RotateVector(Orientation, Axis, Angle);
              FUp.SetAsAffineVector(Orientation);
              NotifyPosition := False;
            end
            else
            begin
              Orientation := VectorSubtract(Start, ThrowPosition);
              if VectorLength(Orientation) > MinEnergy then
              begin
                NormalizeVector(Orientation);
                FUp.SetAsAffineVector(Orientation);
                Axis := VectorCrossProduct(Self.FDirection, YVector);
                NormalizeVector(Axis);
                FDirection.SetAsAffineVector(VectorCrossProduct(Orientation, Axis));
                NotifyPosition := False;
              end;
            end;
          end;
          if NotifyPosition then CoordinateChanged(FPosition);
          RemainingTime := Frac(FDeltaTime);
          FDeltaTime := RemainingTime;
          FDeltaTime := (Elapsed - ImpactTime) / FProgressDeltaTime + FDeltaTime;
          if Finished then
          begin
            Self.SetEnabled(False);
            if FOnStopEvent <> '' then ExecuteState(FOnStopEvent);
            if FFreeWhenDone then Self.Free;
          end;
        end;
    end;
  end;
end;
{ @end $624480 }

{ @routine $624C7C TXTLFAnimationChildrenBehaviour_WriteToFiler }
procedure TXTLFAnimationChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  Index: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(GetCount);
  for Index := 0 to GetCount - 1 do
  begin
    Writer.WriteBoolean(not GetObject(Index).FActive);
    Writer.WriteInteger(GetObject(Index).FUniqueID);
    Writer.WriteString(GetObject(Index).GetPlayerName);
    Writer.WriteString(GetObject(Index).GetCustomName);
  end;
  if FTLFObject <> nil then
  begin
    Writer.WriteBoolean(not FTLFObject.FActive);
    Writer.WriteInteger(FTLFObject.FUniqueID);
    Writer.WriteString(FTLFObject.GetCustomName);
    Writer.WriteString(FTLFObject.GetPlayerName);
  end
  else
  begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
end;
{ @end $624C7C }

{ @routine $624DDC TXTLFAnimationChildrenBehaviour_ReadFromFiler }
procedure TXTLFAnimationChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  IsChild: Boolean;
  Index, ID: Integer;
  CustomName, PlayerName: AnsiString;
  Item: TXGameObject;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  ClearObjects;
  for Index := 0 to Reader.ReadInteger - 1 do
  begin
    Item := nil;
    IsChild := Reader.ReadBoolean;
    ID := Reader.ReadInteger;
    CustomName := Reader.ReadString;
    PlayerName := Reader.ReadString;
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if (CustomName <> '') and IsChild then
        Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
      else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
        Item := TXGameObject(OwnerBaseSceneObject)
      else if ID > 0 then
        Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then
        Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
    end;
    if Item <> nil then
      AddObject(Item);
  end;
  IsChild := Reader.ReadBoolean;
  ID := Reader.ReadInteger;
  CustomName := Reader.ReadString;
  PlayerName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    Item := nil;
    if (CustomName <> '') and IsChild then
      Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
    else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
      Item := TXGameObject(OwnerBaseSceneObject)
    else if ID > 0 then
      Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
    else if CustomName <> '' then
      Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
    if Item <> nil then
      FTLFObject := Item
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
  end
  else
    FTLFObject := TXGameObject(OwnerBaseSceneObject);
  FLastFrame := -1;
end;
{ @end $624DDC }

{ @routine $62504C TXTLFAnimationChildrenBehaviour_AddObject }
procedure TXTLFAnimationChildrenBehaviour.AddObject(Item: TXGameObject);
begin
  FObjects.Add(Item);
  FMatrices.Add(Item.GetMatrix);
  FLastFrame := -1;
end;
{ @end $62504C }

{ @routine $625080 TXTLFAnimationChildrenBehaviour_RemoveObject }
procedure TXTLFAnimationChildrenBehaviour.RemoveObject(Item: TXGameObject);
var
  Index: Integer;
begin
  Index := FObjects.IndexOf(Item);
  if Index <> -1 then
  begin
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
  end;
  FLastFrame := -1;
end;
{ @end $625080 }

{ @routine $6250B4 TXTLFAnimationChildrenBehaviour_DeleteObject }
procedure TXTLFAnimationChildrenBehaviour.DeleteObject(Index: Integer);
var
  Item: TXGameObject;
begin
  if (Index > -1) and (FObjects.Count > Index) then
  begin
    Item := TXGameObject(FObjects.List^[Index]);
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
  end;
  FLastFrame := -1;
end;
{ @end $6250B4 }

{ @routine $6250E8 TXTLFAnimationChildrenBehaviour_ClearObjects }
procedure TXTLFAnimationChildrenBehaviour.ClearObjects;
begin
  FObjects.Clear;
  FMatrices.Clear;
  FLastFrame := -1;
end;
{ @end $6250E8 }

{ @routine $625104 TXTLFAnimationChildrenBehaviour_RemoveAndDestroyObject }
procedure TXTLFAnimationChildrenBehaviour.RemoveAndDestroyObject(Item: TXGameObject);
var
  Index: Integer;
begin
  Index := FObjects.IndexOf(Item);
  if Index <> -1 then
  begin
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
    Item.Destroy;
  end;
  FLastFrame := -1;
end;
{ @end $625104 }

{ @routine $625144 TXTLFAnimationChildrenBehaviour_DeleteAndDestroyObject }
procedure TXTLFAnimationChildrenBehaviour.DeleteAndDestroyObject(Index: Integer);
var
  Item: TXGameObject;
begin
  if (Index > -1) and (Index < FObjects.Count) then
  begin
    Item := TXGameObject(FObjects.List^[Index]);
    FObjects.Delete(Index);
    FMatrices.Delete(Index);
    Item.Destroy;
  end;
  FLastFrame := -1;
end;
{ @end $625144 }

{ @routine $625188 TXTLFAnimationChildrenBehaviour_CleanObjects }
procedure TXTLFAnimationChildrenBehaviour.CleanObjects;
begin
  FObjects.Clean;
  FMatrices.Clear;
  FLastFrame := -1;
end;
{ @end $625188 }

{ @routine $6251A4 TXTLFAnimationChildrenBehaviour_Assign }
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
{ @end $6251A4 }

{ @routine $6251F0 TXTLFAnimationChildrenBehaviour_Create }
constructor TXTLFAnimationChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTLFObject := nil;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FMatrices := TMatrixList.Create;
  FMatrices.ReleaseOnClear := False;
  FLastFrame := -1;
end;
{ @end $6251F0 }

{ @routine $625264 TXTLFAnimationChildrenBehaviour_Destroy }
destructor TXTLFAnimationChildrenBehaviour.Destroy;
begin
  inherited Destroy;
  FObjects.Free;
  FMatrices.Free;
end;
{ @end $625264 }

{ @routine $62529C TXTLFAnimationChildrenBehaviour_DoProgress }
procedure TXTLFAnimationChildrenBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Index: Integer;
  First, Second, Matrix: TMatrix;
  T: Single;
begin
  if (FTLFObject <> nil) and (FTLFObject.FActor.FCurrentFrame <> FLastFrame) then
  begin
    with FTLFObject.FActor do
    begin
      Self.FLastFrame := FCurrentFrame;
      if FTransitionFrame > -1 then
      begin
        T := ClampValue((FEndFrame - (FTransitionFrame + FFrameDelta)) /
          (FEndFrame - FStartFrame), 0, 1);
        First := FMasterObject.GetTransformationFrameListMatrix(Self.FLastFrame);
        Second := FMasterObject.GetTransformationFrameListMatrix(FTransitionFrame);
        MatrixLerp(First, Second, T, Matrix);
      end
      else
        Matrix := FMasterObject.GetTransformationFrameListMatrix(Self.FLastFrame);
    end;
    for Index := FObjects.Count - 1 downto 0 do
      TXGameObject(FObjects.List^[Index]).SetMatrix(MatrixMultiply(FMatrices.Get(Index), Matrix));
  end;
end;
{ @end $62529C }

{ @routine $6253EC TXTLFAnimationChildrenBehaviour_FriendlyDescription }
class function TXTLFAnimationChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TLFAnimationChildrenBehaviour';
end;
{ @end $6253EC }

{ @routine $625428 TXTLFAnimationChildrenBehaviour_FriendlyName }
class function TXTLFAnimationChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TLFAnimationChildrenBehaviour';
end;
{ @end $625428 }

{ @routine $625464 TXTLFAnimationChildrenBehaviour_UniqueItem }
class function TXTLFAnimationChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $625464 }

{ @routine $625468 TXTLFAnimationChildrenBehaviour_SetIntProperty }
procedure TXTLFAnimationChildrenBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Obj: TXGameObject;
begin
  if SameText(Key, 'AddObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then AddObject(Obj);
  end
  else if SameText(Key, 'SetTLFObject') then
    FTLFObject := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject))
  else if SameText(Key, 'RemoveAndDestroyObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then RemoveAndDestroyObject(Obj);
  end
  else if SameText(Key, 'DeleteAndDestroyObject') then
    DeleteAndDestroyObject(Value)
  else if SameText(Key, 'CleanObjects') then
    CleanObjects
  else if SameText(Key, 'RemoveObject') then
  begin
    Obj := TXGameObject(BehaviourScriptHandleToObj(Value, TXGameObject));
    if Obj <> nil then RemoveObject(Obj);
  end
  else if SameText(Key, 'DeleteObject') then
    DeleteObject(Value)
  else
    ClearObjects;
  FLastFrame := -1;
end;
{ @end $625468 }

{ @routine $6255F4 TXTLFAnimationChildrenBehaviour_SetStringProperty }
procedure TXTLFAnimationChildrenBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $6255F4 }

{ @routine $625664 TXTLFAnimationChildrenBehaviour_GetIntProperty }
function TXTLFAnimationChildrenBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'GetCount') then
    Result := GetCount
  else
    Result := 0;
end;
{ @end $625664 }

{ @routine $6256A0 TXTLFAnimationChildrenBehaviour_GetStringProperty }
function TXTLFAnimationChildrenBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $6256A0 }

{ @routine $6256E0 TXTLFAnimationChildrenBehaviour_GetObject }
function TXTLFAnimationChildrenBehaviour.GetObject(Index: Integer): TXGameObject;
begin
  Result := TXGameObject(FObjects.List^[Index]);
end;
{ @end $6256E0 }

{ @routine $6256EC TXTLFAnimationChildrenBehaviour_GetCount }
function TXTLFAnimationChildrenBehaviour.GetCount: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $6256EC }

{ @routine $6256F4 TXTLFAnimationChildrenBehaviour_LoadFromStruct }
function TXTLFAnimationChildrenBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  IsChild: Boolean;
  Index, ID: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
  PlayerName, CustomName: AnsiString;
  Item: TXGameObject;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    ClearObjects;
    ObjectsNode := Node.GetChild('Objects');
    if (ObjectsNode <> nil) and (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      for Index := 0 to ObjectsNode.GetCount - 1 do
      begin
        Entry := ObjectsNode.GetChildByIndex(Index);
        Item := nil;
        IsChild := Entry.ReadAsBoolean('IsChild', False);
        ID := Entry.ReadAsInteger('UniqId', 0);
        CustomName := Entry.ReadAsString('CustomName', '');
        PlayerName := Entry.ReadAsString('PlayerName', '');
        if (CustomName <> '') and IsChild then
          Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
        else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
          Item := TXGameObject(OwnerBaseSceneObject)
        else if ID > 0 then
          Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
        else if CustomName <> '' then
          Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
        if Item <> nil then
          AddObject(Item);
      end;
    IsChild := Node.ReadAsBoolean('TLFObjectChild', False);
    ID := Node.ReadAsInteger('TLFObjectID', 0);
    CustomName := Node.ReadAsString('TLFObjectCustom', '');
    PlayerName := Node.ReadAsString('TLFObjectPlayer', '');
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      Item := nil;
      if (CustomName <> '') and IsChild then
        Item := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(CustomName, True)
      else if SameText(CustomName, TXGameObject(OwnerBaseSceneObject).GetCustomName) then
        Item := TXGameObject(OwnerBaseSceneObject)
      else if ID > 0 then
        Item := TXGameObject(gProject.GetSpacePartition.GetGameObjectByUniqueID(ID))
      else if CustomName <> '' then
        Item := TXGameObject(gProject.FPlayers.GetGameObject(PlayerName, CustomName));
      if Item <> nil then
        FTLFObject := Item
      else
        FTLFObject := TXGameObject(OwnerBaseSceneObject);
    end
    else
      FTLFObject := TXGameObject(OwnerBaseSceneObject);
    FLastFrame := -1;
    Result := True;
  end;
end;
{ @end $6256F4 }

{ @routine $625AC8 TXTLFAnimationChildrenBehaviour_SaveToStruct }
function TXTLFAnimationChildrenBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Index: Integer;
  ObjectsNode, Entry: TOSWParserStruct;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    if GetCount > 0 then
    begin
      ObjectsNode := Node.AddChild('Objects');
      for Index := 0 to GetCount - 1 do
      begin
        Entry := ObjectsNode.AddChild('*');
        Entry.WriteAsBoolean('IsChild', not GetObject(Index).FActive);
        Entry.WriteAsInteger('UniqId', GetObject(Index).FUniqueID);
        Entry.WriteAsString('PlayerName', GetObject(Index).GetPlayerName);
        Entry.WriteAsString('CustomName', GetObject(Index).GetCustomName);
      end;
    end;
    if FTLFObject <> nil then
    begin
      Node.WriteAsBoolean('TLFObjectChild', not FTLFObject.FActive);
      Node.WriteAsInteger('TLFObjectID', FTLFObject.FUniqueID);
      Node.WriteAsString('TLFObjectCustom', FTLFObject.GetCustomName);
      Node.WriteAsString('TLFObjectPlayer', FTLFObject.GetPlayerName);
    end
    else
    begin
      Node.WriteAsBoolean('TLFObjectChild', False);
      Node.WriteAsInteger('TLFObjectID', 0);
      Node.WriteAsString('TLFObjectCustom', '');
      Node.WriteAsString('TLFObjectPlayer', '');
    end;
    Result := True;
  end;
end;
{ @end $625AC8 }

{ @routine $625DF4 TXRollBehaviour_WriteToFiler }
procedure TXRollBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FRadius);
  Writer.Write(FMoveDir, SizeOf(FMoveDir));
  Writer.Write(FRollDir, SizeOf(FRollDir));
  Writer.WriteBoolean(FOverrideTLFAnimation);
  Writer.WriteSingle(Fangle);
end;
{ @end $625DF4 }

{ @routine $625E4C TXRollBehaviour_ReadFromFiler }
procedure TXRollBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FRadius := Reader.ReadSingle;
  Reader.Read(FMoveDir, SizeOf(FMoveDir));
  Reader.Read(FRollDir, SizeOf(FRollDir));
  FOverrideTLFAnimation := Reader.ReadBoolean;
  Fangle := Reader.ReadSingle;
end;
{ @end $625E4C }

{ @routine $625EA4 TXRollBehaviour_Create }
constructor TXRollBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FRadius := 1;
  FMoveDir := AffineVectorMake(1, 0, 0);
  FRollDir := AffineVectorMake(0, 1, 0);
  FPreviousPosition := AffineVectorMake(OwnerBaseSceneObject.GetAbsolutePosition);
  OwnerBaseSceneObject.FParent.SetUseNoChildrenRecTransformationChanged(False);
  OwnerBaseSceneObject.SetUseIdentityMatrix(False);
  FOverrideTLFAnimation := True;
end;
{ @end $625EA4 }

{ @routine $625F80 TXRollBehaviour_Destroy }
destructor TXRollBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $625F80 }

{ @routine $625FA8 TXRollBehaviour_Assign }
procedure TXRollBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXRollBehaviour then
  begin
    FRadius := TXRollBehaviour(Source).FRadius;
    FMoveDir := TXRollBehaviour(Source).FMoveDir;
    FRollDir := TXRollBehaviour(Source).FRollDir;
    FPreviousPosition := TXRollBehaviour(Source).FPreviousPosition;
    FOverrideTLFAnimation := TXRollBehaviour(Source).FOverrideTLFAnimation;
    FAngle := TXRollBehaviour(Source).FAngle;
  end;
  inherited Assign(Source);
end;
{ @end $625FA8 }

{ @routine $626018 TXRollBehaviour_DoProgress }
procedure TXRollBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Previous, Movement: TAffineVector;
  FramePosition: TVector;
  Axis: TAffineVector;
  FrameMatrix: TMatrix;
begin
  Previous := FPreviousPosition;
  FPreviousPosition := AffineVectorMake(OwnerBaseSceneObject.GetAbsolutePosition);
  Movement := VectorSubtract(FPreviousPosition, Previous);
  if FOverrideTLFAnimation and (OwnerBaseSceneObject <> nil)
    and (TXGameObject(OwnerBaseSceneObject).FActor.FMasterObject.FRootFrame.SkeletonCount > 0) then
  begin
    FramePosition := TXGameObject(OwnerBaseSceneObject).FActor.FMasterObject.GetTransformationFrameListPosition(
      TXGameObject(OwnerBaseSceneObject.Owner).GetCurrentFrame);
    FrameMatrix := TXGameObject(OwnerBaseSceneObject).FActor.FMasterObject.GetTransformationFrameListRotMat(
      TXGameObject(OwnerBaseSceneObject.Owner).GetCurrentFrame);
    Axis := AffineVectorMake(OwnerBaseSceneObject.FParent.GetAbsoluteUp);
    FAngle := NormalizeAngle(VectorDotProduct(Movement, Axis) / FRadius + FAngle);
    FrameMatrix := MatrixMultiply(CreateRotationMatrix(FRollDir, FAngle), FrameMatrix);
    TranslateMatrix(FrameMatrix, FramePosition);
    OwnerBaseSceneObject.SetMatrix(FrameMatrix);
  end
  else
  begin
    Axis := VectorDirection(AffineVectorMake(OwnerBaseSceneObject.GetAbsolutePosition),
      OwnerBaseSceneObject.FParent.LocalToAbsolute(FMoveDir));
    FAngle := VectorDotProduct(Movement, Axis) / FRadius;
    OwnerBaseSceneObject.SetMatrix(MatrixMultiply(CreateRotationMatrix(FRollDir, FAngle), OwnerBaseSceneObject.GetMatrix));
  end;
end;
{ @end $626018 }

{ @routine $626284 TXRollBehaviour_FriendlyDescription }
class function TXRollBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Rool Behaviour';
end;
{ @end $626284 }

{ @routine $6262B0 TXRollBehaviour_FriendlyName }
class function TXRollBehaviour.FriendlyName: AnsiString;
begin
  Result := 'RollBehaviour';
end;
{ @end $6262B0 }

{ @routine $6262DC TXRollBehaviour_UniqueItem }
class function TXRollBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6262DC }

{ @routine $6262E0 TXRollBehaviour_SetBoolProperty }
procedure TXRollBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText('OverrideTLFAnimation', Key) then
    FOverrideTLFAnimation := Value;
end;
{ @end $6262E0 }

{ @routine $626320 TXRollBehaviour_SetAffineVectorProperty }
procedure TXRollBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText('MoveDir', Key) then
    FMoveDir := VectorNormalize(AffineVectorMake(X, Y, Z))
  else if SameText('RollDir', Key) then
    FRollDir := VectorNormalize(AffineVectorMake(X, Y, Z));
end;
{ @end $626320 }

{ @routine $6263D4 TXRollBehaviour_SetFloatProperty }
procedure TXRollBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText('Radius', Key) then
    FRadius := Value
  else if SameText('angle', Key) then
    Fangle := Value;
end;
{ @end $6263D4 }

{ @routine $626434 TXRollBehaviour_SetStringProperty }
procedure TXRollBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $626434 }

{ @routine $6264A4 TXRollBehaviour_GetBoolProperty }
function TXRollBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText('OverrideTLFAnimation', Key) then
    Result := FOverrideTLFAnimation
  else
    Result := False;
end;
{ @end $6264A4 }

{ @routine $6264E8 TXRollBehaviour_GetFloatProperty }
function TXRollBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText('Radius', Key) then
    Result := FRadius
  else if SameText('angle', Key) then
    Result := Fangle
  else
    Result := 0;
end;
{ @end $6264E8 }

{ @routine $62654C TXRollBehaviour_GetAffineVectorProperty }
procedure TXRollBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText('MoveDir', Key) then
  begin
    X := FMoveDir[0];
    Y := FMoveDir[1];
    Z := FMoveDir[2];
  end
  else if SameText('RollDir', Key) then
  begin
    X := FRollDir[0];
    Y := FRollDir[1];
    Z := FRollDir[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $62654C }

{ @routine $6265E0 TXRollBehaviour_GetStringProperty }
function TXRollBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $6265E0 }

{ @routine $626620 TXRollBehaviour_LoadFromStruct }
function TXRollBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FRadius := Node.ReadAsSingle('Radius', FRadius);
    FMoveDir := Node.ReadAsAffineVector('MoveDir', FMoveDir, 3);
    FRollDir := Node.ReadAsAffineVector('RollDir', FRollDir, 3);
    FOverrideTLFAnimation := Node.ReadAsBoolean('OverrideTLFAnimation', FOverrideTLFAnimation);
    Fangle := Node.ReadAsSingle('angle', Fangle);
    Result := True;
  end;
end;
{ @end $626620 }

{ @routine $626788 TXRollBehaviour_SaveToStruct }
function TXRollBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('Radius', FRadius);
    Node.WriteAsAffineVector('MoveDir', FMoveDir, 3);
    Node.WriteAsAffineVector('RollDir', FRollDir, 3);
    Node.WriteAsBoolean('OverrideTLFAnimation', FOverrideTLFAnimation);
    Node.WriteAsSingle('angle', Fangle);
    Result := True;
  end;
end;
{ @end $626788 }

{ @routine $6268EC TXThrowUpBehaviour_WriteToFiler }
procedure TXThrowUpBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.Write(FVelocity, SizeOf(FVelocity));
  Writer.Write(FGravity, SizeOf(FGravity));
  Writer.WriteSingle(FTime);
  Writer.WriteSingle(FSpeedFactor);
end;
{ @end $6268EC }

{ @routine $62693C TXThrowUpBehaviour_ReadFromFiler }
procedure TXThrowUpBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  Reader.Read(FVelocity, SizeOf(FVelocity));
  Reader.Read(FGravity, SizeOf(FGravity));
  FTime := Reader.ReadSingle;
  FSpeedFactor := Reader.ReadSingle;
end;
{ @end $62693C }

{ @routine $62698C TXThrowUpBehaviour_Create }
constructor TXThrowUpBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FVelocity := NullVector;
  FGravity := AffineVectorMake(0, -1, 0);
  FTime := 0;
  FSpeedFactor := 10;
end;
{ @end $62698C }

{ @routine $626A10 TXThrowUpBehaviour_Destroy }
destructor TXThrowUpBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $626A10 }

{ @routine $626A38 TXThrowUpBehaviour_Assign }
procedure TXThrowUpBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXThrowUpBehaviour then
    with TXThrowUpBehaviour(Source) do
    begin
      Self.FVelocity := FVelocity;
      Self.FGravity := FGravity;
      Self.FTime := FTime;
      Self.FSpeedFactor := FSpeedFactor;
    end;
  inherited Assign(Source);
end;
{ @end $626A38 }

{ @routine $626A90 TXThrowUpBehaviour_DoProgress }
procedure TXThrowUpBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Position: TAffineVector;
  Ground, Elapsed: Single;
  Step: Integer;
begin
  FTime := ProgressTime.DeltaTime * ActiveManager.GetCurrentIntervalFactor * FSpeedFactor + FTime;
  if FTime > 1 then
  begin
    Step := OSWGeometry.Trunc(FTime);
    Elapsed := Step / FSpeedFactor;
    FTime := Frac(FTime);
    Position := OwnerBaseSceneObject.FPosition.GetAsAffineVector;
    Position := VectorAdd(Position, VectorScale(FVelocity, Elapsed));
    FVelocity := VectorCombine(FVelocity, FGravity, Elapsed);
    Ground := gProject.GetTerrain.RayCastIntersect(Position[0], -Position[2]);
    if Position[1] < Ground then
    begin
      Position[1] := Ground;
      OwnerBaseSceneObject.FPosition.SetAsAffineVector(Position);
      Free;
    end
    else
    begin
      OwnerBaseSceneObject.FPosition.SetDirectAffine(Position);
      TXGameObject(OwnerBaseSceneObject).DoRayCast(True);
    end;
  end;
end;
{ @end $626A90 }

{ @routine $626BDC TXThrowUpBehaviour_FriendlyDescription }
class function TXThrowUpBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'TXThrowUpBehaviour';
end;
{ @end $626BDC }

{ @routine $626C0C TXThrowUpBehaviour_FriendlyName }
class function TXThrowUpBehaviour.FriendlyName: AnsiString;
begin
  Result := 'TXThrowUpBehaviour';
end;
{ @end $626C0C }

{ @routine $626C3C TXThrowUpBehaviour_SetAffineVectorProperty }
procedure TXThrowUpBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Velocity') then
    FVelocity := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'Gravity') then
    FGravity := AffineVectorMake(X, Y, Z);
end;
{ @end $626C3C }

{ @routine $626CDC TXThrowUpBehaviour_SetFloatProperty }
procedure TXThrowUpBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'SpeedFactor') then
    FSpeedFactor := Value
  else if SameText(Key, 'Time') then
    FTime := Value;
end;
{ @end $626CDC }

{ @routine $626D40 TXThrowUpBehaviour_SetStringProperty }
procedure TXThrowUpBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $626D40 }

{ @routine $626DB0 TXThrowUpBehaviour_GetFloatProperty }
function TXThrowUpBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'SpeedFactor') then
    Result := FSpeedFactor
  else if SameText(Key, 'Time') then
    Result := FTime
  else
    Result := 0;
end;
{ @end $626DB0 }

{ @routine $626E18 TXThrowUpBehaviour_GetAffineVectorProperty }
procedure TXThrowUpBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Velocity') then
  begin
    X := FVelocity[0];
    Y := FVelocity[1];
    Z := FVelocity[2];
  end
  else if SameText(Key, 'Gravity') then
  begin
    X := FGravity[0];
    Y := FGravity[1];
    Z := FGravity[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $626E18 }

{ @routine $626EB0 TXThrowUpBehaviour_GetStringProperty }
function TXThrowUpBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $626EB0 }

{ @routine $626EF0 TXThrowUpBehaviour_LoadFromStruct }
function TXThrowUpBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FVelocity := Node.ReadAsAffineVector('Velocity', FVelocity, 3);
    FGravity := Node.ReadAsAffineVector('Gravity', FGravity, 3);
    FTime := Node.ReadAsSingle('Time', FTime);
    FSpeedFactor := Node.ReadAsSingle('SpeedFactor', FSpeedFactor);
    Result := True;
  end;
end;
{ @end $626EF0 }

{ @routine $627030 TXThrowUpBehaviour_SaveToStruct }
function TXThrowUpBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsAffineVector('Velocity', FVelocity, 3);
    Node.WriteAsAffineVector('Gravity', FGravity, 3);
    Node.WriteAsSingle('Time', FTime);
    Node.WriteAsSingle('SpeedFactor', FSpeedFactor);
    Result := True;
  end;
end;
{ @end $627030 }

{ @routine $627168 TXThrowUpBehaviour_UniqueItem }
class function TXThrowUpBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $627168 }

{ @routine $62716C TXDecalTransformBehaviour_WriteToFiler }
procedure TXDecalTransformBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FStartTime);
  Writer.Write(FStartScale, SizeOf(FStartScale));
  Writer.WriteSingle(FStartWidth);
  Writer.WriteSingle(FStartHeight);
  Writer.WriteSingle(FStartTexRoll);
  Writer.WriteSingle(FLifeTime);
  Writer.Write(FLifeScale, SizeOf(FLifeScale));
  Writer.WriteSingle(FLifeWidth);
  Writer.WriteSingle(FLifeHeight);
  Writer.WriteSingle(FLifeTexRoll);
  Writer.WriteSingle(FEndTime);
  Writer.Write(FEndScale, SizeOf(FEndScale));
  Writer.WriteSingle(FEndWidth);
  Writer.WriteSingle(FEndHeight);
  Writer.WriteSingle(FEndTexRoll);
  Writer.WriteSingle(FTimeBegin);
  Writer.WriteSingle(FTimeCurr);
  Writer.WriteBoolean(FLoop);
  Writer.WriteBoolean(FDestroyOnEnd);
end;
{ @end $62716C }

{ @routine $627254 TXDecalTransformBehaviour_ReadFromFiler }
procedure TXDecalTransformBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FStartTime := Reader.ReadSingle;
  Reader.Read(FStartScale, SizeOf(FStartScale));
  FStartWidth := Reader.ReadSingle;
  FStartHeight := Reader.ReadSingle;
  FStartTexRoll := Reader.ReadSingle;
  FLifeTime := Reader.ReadSingle;
  Reader.Read(FLifeScale, SizeOf(FLifeScale));
  FLifeWidth := Reader.ReadSingle;
  FLifeHeight := Reader.ReadSingle;
  FLifeTexRoll := Reader.ReadSingle;
  FEndTime := Reader.ReadSingle;
  Reader.Read(FEndScale, SizeOf(FEndScale));
  FEndWidth := Reader.ReadSingle;
  FEndHeight := Reader.ReadSingle;
  FEndTexRoll := Reader.ReadSingle;
  FTimeBegin := Reader.ReadSingle;
  FTimeCurr := Reader.ReadSingle;
  FLoop := Reader.ReadBoolean;
  FDestroyOnEnd := Reader.ReadBoolean;
end;
{ @end $627254 }

{ @routine $627348 TXDecalTransformBehaviour_Create }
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
{ @end $627348 }

{ @routine $62745C TXDecalTransformBehaviour_Destroy }
destructor TXDecalTransformBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $62745C }

{ @routine $627484 TXDecalTransformBehaviour_Assign }
procedure TXDecalTransformBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXDecalTransformBehaviour then
    with TXDecalTransformBehaviour(Source) do
    begin
      Self.FStartTime := FStartTime;
      Self.FStartScale := FStartScale;
      Self.FStartWidth := FStartWidth;
      Self.FStartHeight := FStartHeight;
      Self.FStartTexRoll := FStartTexRoll;
      Self.FLifeTime := FLifeTime;
      Self.FLifeScale := FLifeScale;
      Self.FLifeWidth := FLifeWidth;
      Self.FLifeHeight := FLifeHeight;
      Self.FLifeTexRoll := FLifeTexRoll;
      Self.FEndTime := FEndTime;
      Self.FEndScale := FEndScale;
      Self.FEndWidth := FEndWidth;
      Self.FEndHeight := FEndHeight;
      Self.FEndTexRoll := FEndTexRoll;
      Self.FTimeBegin := FTimeBegin;
      Self.FTimeCurr := FTimeCurr;
      Self.FLoop := FLoop;
      Self.FDestroyOnEnd := FDestroyOnEnd;
    end;
  inherited Assign(Source);
end;
{ @end $627484 }

{ @routine $627544 TXDecalTransformBehaviour_FriendlyDescription }
class function TXDecalTransformBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Decal Transformation Behaviour';
end;
{ @end $627544 }

{ @routine $627580 TXDecalTransformBehaviour_FriendlyName }
class function TXDecalTransformBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DecalTransformBehaviour';
end;
{ @end $627580 }

{ @routine $6275B4 TXDecalTransformBehaviour_UniqueItem }
class function TXDecalTransformBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $6275B4 }

{ @routine $6275B8 TXDecalTransformBehaviour_SetBoolProperty }
procedure TXDecalTransformBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Loop') then
    FLoop := Value
  else if SameText(Key, 'DestroyOnEnd') then
    FDestroyOnEnd := Value;
end;
{ @end $6275B8 }

{ @routine $627618 TXDecalTransformBehaviour_SetFloatProperty }
procedure TXDecalTransformBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'StartTime') then
    FStartTime := Value
  else if SameText(Key, 'StartWidth') then
    FStartWidth := Value
  else if SameText(Key, 'StartHeight') then
    FStartHeight := Value
  else if SameText(Key, 'StartTexRoll') then
    FStartTexRoll := Value
  else if SameText(Key, 'LifeTime') then
    FLifeTime := Value
  else if SameText(Key, 'LifeWidth') then
    FLifeWidth := Value
  else if SameText(Key, 'LifeHeight') then
    FLifeHeight := Value
  else if SameText(Key, 'LifeTexRoll') then
    FLifeTexRoll := Value
  else if SameText(Key, 'EndTime') then
    FEndTime := Value
  else if SameText(Key, 'EndWidth') then
    FEndWidth := Value
  else if SameText(Key, 'EndHeight') then
    FEndHeight := Value
  else if SameText(Key, 'EndTexRoll') then
    FEndTexRoll := Value
  else if SameText(Key, 'TimeBegin') then
    FTimeBegin := Value
  else if SameText(Key, 'TimeCurr') then
    FTimeCurr := Value;
end;
{ @end $627618 }

{ @routine $6278A8 TXDecalTransformBehaviour_SetAffineVectorProperty }
procedure TXDecalTransformBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'StartScale') then
    FStartScale := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'LifeScale') then
    FLifeScale := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'EndScale') then
    FEndScale := AffineVectorMake(X, Y, Z);
end;
{ @end $6278A8 }

{ @routine $627998 TXDecalTransformBehaviour_SetStringProperty }
procedure TXDecalTransformBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'Name') then
    SetName(Value);
end;
{ @end $627998 }

{ @routine $627A08 TXDecalTransformBehaviour_GetBoolProperty }
function TXDecalTransformBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Loop') then
    Result := FLoop
  else if SameText(Key, 'DestroyOnEnd') then
    Result := FDestroyOnEnd
  else
    Result := False;
end;
{ @end $627A08 }

{ @routine $627A68 TXDecalTransformBehaviour_GetFloatProperty }
function TXDecalTransformBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'StartTime') then
    Result := FStartTime
  else if SameText(Key, 'StartWidth') then
    Result := FStartWidth
  else if SameText(Key, 'StartHeight') then
    Result := FStartHeight
  else if SameText(Key, 'StartTexRoll') then
    Result := FStartTexRoll
  else if SameText(Key, 'LifeTime') then
    Result := FLifeTime
  else if SameText(Key, 'LifeWidth') then
    Result := FLifeWidth
  else if SameText(Key, 'LifeHeight') then
    Result := FLifeHeight
  else if SameText(Key, 'LifeTexRoll') then
    Result := FLifeTexRoll
  else if SameText(Key, 'EndTime') then
    Result := FEndTime
  else if SameText(Key, 'EndWidth') then
    Result := FEndWidth
  else if SameText(Key, 'EndHeight') then
    Result := FEndHeight
  else if SameText(Key, 'EndTexRoll') then
    Result := FEndTexRoll
  else if SameText(Key, 'TimeBegin') then
    Result := FTimeBegin
  else if SameText(Key, 'TimeCurr') then
    Result := FTimeCurr
  else
    Result := 0;
end;
{ @end $627A68 }

{ @routine $627CFC TXDecalTransformBehaviour_GetAffineVectorProperty }
procedure TXDecalTransformBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'StartScale') then
  begin
    X := FStartScale[0];
    Y := FStartScale[1];
    Z := FStartScale[2];
  end
  else if SameText(Key, 'LifeScale') then
  begin
    X := FLifeScale[0];
    Y := FLifeScale[1];
    Z := FLifeScale[2];
  end
  else if SameText(Key, 'EndScale') then
  begin
    X := FEndScale[0];
    Y := FEndScale[1];
    Z := FEndScale[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $627CFC }

{ @routine $627DD4 TXDecalTransformBehaviour_GetStringProperty }
function TXDecalTransformBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'Name') then
    Result := FName
  else
    Result := '';
end;
{ @end $627DD4 }

{ @routine $627E14 TXDecalTransformBehaviour_LoadFromStruct }
function TXDecalTransformBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FStartTime := Node.ReadAsSingle('StartTime', FStartTime);
    FStartScale := Node.ReadAsAffineVector('StartScale', FStartScale, 3);
    FStartWidth := Node.ReadAsSingle('StartWidth', FStartWidth);
    FStartHeight := Node.ReadAsSingle('StartHeight', FStartHeight);
    FStartTexRoll := Node.ReadAsSingle('StartTexRoll', FStartTexRoll);
    FLifeTime := Node.ReadAsSingle('LifeTime', FLifeTime);
    FLifeScale := Node.ReadAsAffineVector('LifeScale', FLifeScale, 3);
    FLifeWidth := Node.ReadAsSingle('LifeWidth', FLifeWidth);
    FLifeHeight := Node.ReadAsSingle('LifeHeight', FLifeHeight);
    FLifeTexRoll := Node.ReadAsSingle('LifeTexRoll', FLifeTexRoll);
    FEndTime := Node.ReadAsSingle('EndTime', FEndTime);
    FEndScale := Node.ReadAsAffineVector('EndScale', FEndScale, 3);
    FEndWidth := Node.ReadAsSingle('EndWidth', FEndWidth);
    FEndHeight := Node.ReadAsSingle('EndHeight', FEndHeight);
    FEndTexRoll := Node.ReadAsSingle('EndTexRoll', FEndTexRoll);
    FTimeBegin := Node.ReadAsSingle('TimeBegin', FTimeBegin);
    FTimeCurr := Node.ReadAsSingle('TimeCurr', FTimeCurr);
    FLoop := Node.ReadAsBoolean('Loop', FLoop);
    FDestroyOnEnd := Node.ReadAsBoolean('DestroyOnEnd', FDestroyOnEnd);
    Result := True;
  end;
end;
{ @end $627E14 }

{ @routine $6281B8 TXDecalTransformBehaviour_SaveToStruct }
function TXDecalTransformBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('StartTime', FStartTime);
    Node.WriteAsAffineVector('StartScale', FStartScale, 3);
    Node.WriteAsSingle('StartWidth', FStartWidth);
    Node.WriteAsSingle('StartHeight', FStartHeight);
    Node.WriteAsSingle('StartTexRoll', FStartTexRoll);
    Node.WriteAsSingle('LifeTime', FLifeTime);
    Node.WriteAsAffineVector('LifeScale', FLifeScale, 3);
    Node.WriteAsSingle('LifeWidth', FLifeWidth);
    Node.WriteAsSingle('LifeHeight', FLifeHeight);
    Node.WriteAsSingle('LifeTexRoll', FLifeTexRoll);
    Node.WriteAsSingle('EndTime', FEndTime);
    Node.WriteAsAffineVector('EndScale', FEndScale, 3);
    Node.WriteAsSingle('EndWidth', FEndWidth);
    Node.WriteAsSingle('EndHeight', FEndHeight);
    Node.WriteAsSingle('EndTexRoll', FEndTexRoll);
    Node.WriteAsSingle('TimeBegin', FTimeBegin);
    Node.WriteAsSingle('TimeCurr', FTimeCurr);
    Node.WriteAsBoolean('Loop', FLoop);
    Node.WriteAsBoolean('DestroyOnEnd', FDestroyOnEnd);
    Result := True;
  end;
end;
{ @end $6281B8 }

{ @routine $62850C TXDecalTransformBehaviour_DoProgress }
procedure TXDecalTransformBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Decal: TXDecal;
begin
  if OwnerBaseSceneObject is TXDecal then
  begin
    Decal := TXDecal(OwnerBaseSceneObject);
    if FStartTime + FLifeTime + FEndTime > 0 then
    begin
      if FTimeBegin = 0 then FTimeBegin := ProgressTime.NewTime;
      FTimeCurr := ProgressTime.NewTime;
      if (FStartTime > 0) and (FTimeCurr - FTimeBegin < FStartTime) then
      begin
        Decal.SetScaleFactor(VectorLerp(FStartScale, FLifeScale, (FTimeCurr - FTimeBegin) / FStartTime));
        Decal.SetWidth(OSWGeometry.Lerp(FStartWidth, FLifeWidth, (FTimeCurr - FTimeBegin) / FStartTime));
        Decal.SetHeight(OSWGeometry.Lerp(FStartHeight, FLifeHeight, (FTimeCurr - FTimeBegin) / FStartTime));
        Decal.SetTexRollAngle(OSWGeometry.Lerp(FStartTexRoll, FLifeTexRoll, (FTimeCurr - FTimeBegin) / FStartTime));
      end
      else if (FEndTime > 0) and (FTimeCurr - FTimeBegin > FStartTime + FLifeTime) then
      begin
        Decal.SetScaleFactor(VectorLerp(FLifeScale, FEndScale,
          (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) / FEndTime));
        Decal.SetWidth(OSWGeometry.Lerp(FLifeWidth, FEndWidth,
          (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) / FEndTime));
        Decal.SetHeight(OSWGeometry.Lerp(FLifeHeight, FEndHeight,
          (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) / FEndTime));
        Decal.SetTexRollAngle(OSWGeometry.Lerp(FLifeTexRoll, FEndTexRoll,
          (FTimeCurr - (FTimeBegin + FStartTime + FLifeTime)) / FEndTime));
      end
      else
      begin
        Decal.SetScaleFactor(FLifeScale);
        Decal.SetWidth(FLifeWidth);
        Decal.SetHeight(FLifeHeight);
        Decal.SetTexRollAngle(FLifeTexRoll);
      end;
      if FTimeBegin + FStartTime + FLifeTime + FEndTime <= FTimeCurr then
      begin
        if FLoop then FTimeBegin := ProgressTime.NewTime
        else
        begin
          FStartTime := 0;
          FLifeTime := 0;
          FEndTime := 0;
        end;
      end;
    end;
  end;
end;
{ @end $62850C }

{ @routine $628784 TXDecalChild_PositionChanged }
procedure TXDecalChild.PositionChanged(Parent: TOSWBaseSceneObject);
begin
  if Assigned(Parent) and Assigned(Decal) then
    Decal.FPosition.SetAsAffineVector(VectorAdd(Parent.FPosition.GetAsAffineVector, Position));
end;
{ @end $628784 }

{ @routine $6287C4 TXDecalChildrenBehaviour_WriteToFiler }
procedure TXDecalChildrenBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  Entry: TXDecalChild;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FDoCleanOnDestroy);
  Writer.WriteInteger(FDecals.Count);
  for I := 0 to FDecals.Count - 1 do
  begin
    Entry := TXDecalChild(FDecals.List^[I]);
    if Assigned(Entry.Decal) then Writer.WriteString(Entry.Decal.FName) else Writer.WriteString('');
    Writer.Write(Entry.Position, SizeOf(Entry.Position));
  end;
end;
{ @end $6287C4 }

{ @routine $628850 TXDecalChildrenBehaviour_ReadFromFiler }
procedure TXDecalChildrenBehaviour.ReadFromFiler(Reader: TReader);
var
  I: Integer;
  Manager: TXDecalManager;
  Name: AnsiString;
  Position: TAffineVector;
  Decal: TXDecal;
begin
  Clean;
  Manager := TXDecalManager(gProject.GetDecalManager);
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDoCleanOnDestroy := Reader.ReadBoolean;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    Name := Reader.ReadString;
    Reader.Read(Position, SizeOf(Position));
    if Assigned(Manager) and (Name <> '') then
    begin
      Decal := Manager.GetDecal(Name);
      if Assigned(Decal) then Add(Decal, Position);
    end;
  end;
end;
{ @end $628850 }

{ @routine $62891C TXDecalChildrenBehaviour_Create }
constructor TXDecalChildrenBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDecals := TPersistentObjectList.Create;
  FDoCleanOnDestroy := True;
end;
{ @end $62891C }

{ @routine $628964 TXDecalChildrenBehaviour_Destroy }
destructor TXDecalChildrenBehaviour.Destroy;
begin
  if FDoCleanOnDestroy then Clean else Clear;
  FDecals.Free;
  inherited Destroy;
end;
{ @end $628964 }

{ @routine $6289A8 TXDecalChildrenBehaviour_Assign }
procedure TXDecalChildrenBehaviour.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXDecalChildrenBehaviour then
    with TXDecalChildrenBehaviour(Source) do
    begin
      Self.Clear;
      Self.FDoCleanOnDestroy := FDoCleanOnDestroy;
      for I := 0 to GetCount - 1 do Self.Add(GetDecalChild(I).Decal, GetDecalChild(I).Position);
    end;
  inherited Assign(Source);
end;
{ @end $6289A8 }

{ @routine $628A14 TXDecalChildrenBehaviour_FriendlyName }
class function TXDecalChildrenBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DecalChildrenBehaviour';
end;
{ @end $628A14 }

{ @routine $628A48 TXDecalChildrenBehaviour_FriendlyDescription }
class function TXDecalChildrenBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Decal Children Behaviour';
end;
{ @end $628A48 }

{ @routine $628A80 TXDecalChildrenBehaviour_UniqueItem }
class function TXDecalChildrenBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $628A80 }

{ @routine $628A84 TXDecalChildrenBehaviour_SetBoolProperty }
procedure TXDecalChildrenBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'DoCleanOnDestroy') then
    FDoCleanOnDestroy := Value;
end;
{ @end $628A84 }

{ @routine $628AC0 TXDecalChildrenBehaviour_SetIntProperty }
procedure TXDecalChildrenBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  DecalObj: TXDecal;
begin
  if SameText(Key, 'Add') then
  begin
    DecalObj := TXDecal(BehaviourScriptHandleToObj(Value, TXDecal));
    if DecalObj <> nil then Add(DecalObj);
  end
  else if SameText(Key, 'Remove') then
  begin
    DecalObj := TXDecal(BehaviourScriptHandleToObj(Value, TXDecal));
    if DecalObj <> nil then Remove(DecalObj);
  end
  else if SameText(Key, 'Delete') then Delete(Value)
  else if SameText(Key, 'RemoveAndDestroy') then
  begin
    DecalObj := TXDecal(BehaviourScriptHandleToObj(Value, TXDecal));
    if DecalObj <> nil then RemoveAndDestroy(DecalObj);
  end
  else if SameText(Key, 'DeleteAndDestroy') then DeleteAndDestroy(Value);
end;
{ @end $628AC0 }

{ @routine $628BEC TXDecalChildrenBehaviour_SetStringProperty }
procedure TXDecalChildrenBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var
  Entry: TXDecalChild;
  Index: Integer;
  Name, Tail: AnsiString;
begin
  if SameText(Key, 'AddNewDecal') then AddNewDecal(Value, NullVector)
  else if SameText(Key, 'Remove') or SameText(Key, 'Delete') then Delete(IndexOf(Value))
  else if SameText(Key, 'RemoveAndDestroy') or SameText(Key, 'DeleteAndDestroy') then DeleteAndDestroy(IndexOf(Value))
  else if SameText(Key, 'Clear') then Clear
  else if SameText(Key, 'Clean') then Clean
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetCount) then
    begin
      Entry := GetDecalChild(Index);
      if Assigned(Entry) and Assigned(Entry.Decal) and SameText(Name, 'Name') then Entry.Decal.FName := Value;
    end;
  end;
end;
{ @end $628BEC }

{ @routine $628DF4 TXDecalChildrenBehaviour_SetAffineVectorProperty }
procedure TXDecalChildrenBehaviour.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
var
  Entry: TXDecalChild;
  Index: Integer;
  Name, Tail: AnsiString;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if (Index >= 0) and (Index < GetCount) then
  begin
    Entry := GetDecalChild(Index);
    if Assigned(Entry) and SameText(Name, 'Position') then Entry.Position := AffineVectorMake(X, Y, Z);
  end;
end;
{ @end $628DF4 }

{ @routine $628EB4 TXDecalChildrenBehaviour_GetBoolProperty }
function TXDecalChildrenBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'DoCleanOnDestroy') then
    Result := FDoCleanOnDestroy
  else
    Result := False;
end;
{ @end $628EB4 }

{ @routine $628EF4 TXDecalChildrenBehaviour_GetIntProperty }
function TXDecalChildrenBehaviour.GetIntProperty(const Key: AnsiString): Integer;
var
  Index: Integer;
  Name, Tail: AnsiString;
  Entry: TXDecalChild;
  DecalObj: TXDecal;
begin
  Result := -1;
  if SameText(Key, 'Count') or SameText(Key, 'GetCount') then Result := GetCount
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if SameText(Name, 'IndexOf') then
    begin
      DecalObj := TXDecal(BehaviourScriptHandleToObj(Index, TXDecal));
      if DecalObj <> nil then Result := IndexOf(DecalObj);
    end
    else if (Index >= 0) and (Index < GetCount) then
    begin
      Entry := GetDecalChild(Index);
      if Assigned(Entry) and (SameText(Name, 'Get') or SameText(Name, 'Decal')) then
        Result := BehaviourObjToScriptHandle(Entry.Decal);
    end;
  end;
end;
{ @end $628EF4 }

{ @routine $629040 TXDecalChildrenBehaviour_GetStringProperty }
function TXDecalChildrenBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
var
  Index: Integer;
  Name, Tail: AnsiString;
  Entry: TXDecalChild;
begin
  Result := '';
  if SameText(Key, 'Clear') then Clear
  else if SameText(Key, 'Clean') then Clean
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetCount) then
    begin
      Entry := GetDecalChild(Index);
      if (Assigned(Entry) or Assigned(Entry.Decal)) and (SameText(Name, 'Get') or SameText(Name, 'Name')) then Result := Entry.Decal.FName;
    end;
  end;
end;
{ @end $629040 }

{ @routine $629164 TXDecalChildrenBehaviour_GetAffineVectorProperty }
procedure TXDecalChildrenBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
var
  Index: Integer;
  Name, Tail: AnsiString;
  Entry: TXDecalChild;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if (Index >= 0) and (Index < GetCount) then
  begin
    Entry := GetDecalChild(Index);
    if Assigned(Entry) and (SameText(Name, 'Get') or SameText(Name, 'Position')) then
    begin
      X := Entry.Position[0];
      Y := Entry.Position[1];
      Z := Entry.Position[2];
    end;
  end;
end;
{ @end $629164 }

{ @routine $629234 TXDecalChildrenBehaviour_LoadFromStruct }
function TXDecalChildrenBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Name, LibraryName: AnsiString;
  Decal: TXDecal;
  Manager: TXDecalManager;
  CleanList, ClearList, GetExisting, CreateNew: Boolean;
  Reserved: array[0..11] of Byte; // Unreferenced frame storage.
  Width, Height, PositionX, PositionZ: Single;
  TexOffset0, TexOffset1, ScaleFactor0, ScaleFactor1, TexScale0, TexScale1: Single;
  TexRollAngle, Epsilon: Single;
  TexRotateEnable, TexScaleEnable, TexOffsetEnable, TexOffsetByRotate: Boolean;
  MaterialName: AnsiString;
  Items, Child: TOSWParserStruct;
  Entry: TXDecalChild;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FDoCleanOnDestroy := Node.ReadAsBoolean('DoCleanOnDestroy', FDoCleanOnDestroy);
    ClearList := Node.ReadAsBoolean('Clear', False);
    CleanList := Node.ReadAsBoolean('Clean', True);
    if ClearList then Clear;
    if CleanList then Clean;
    Items := Node.GetChild('Decals');
    if Assigned(Items) then
    begin
      Manager := TXDecalManager(gProject.GetDecalManager);
      if Assigned(Manager) then
        for I := 0 to Items.GetCount - 1 do
        begin
          Child := Items.GetChildByIndex(I);
          GetExisting := Child.ReadAsBoolean('Get', False);
          CreateNew := Child.ReadAsBoolean('New', True);
          Name := Child.ReadAsString('Name', '');
          LibraryName := Child.ReadAsString('Lib', '');
          Entry := nil;
          if GetExisting and (Name <> '') then
          begin
            Entry := GetDecalChildByName(Name);
            if Entry = nil then
            begin
              Decal := Manager.GetDecal(Name);
              if Assigned(Decal) then Entry := Add(Decal);
            end;
          end;
          if CreateNew and (Entry = nil) then Entry := AddNewDecal(LibraryName, NullVector);
          if Assigned(Entry) and Assigned(Entry.Decal) then
          begin
            if Name <> '' then Entry.Decal.FName := Name;
            PositionX := Child.ReadAsSingle('PositionX', Entry.Position[0]);
            PositionZ := Child.ReadAsSingle('PositionZ', Entry.Position[2]);
            Width := Child.ReadAsSingle('Width', Entry.Decal.Width);
            Height := Child.ReadAsSingle('Height', Entry.Decal.Height);
            TexOffset0 := Child.ReadAsSingle('TexOffset0', Entry.Decal.TexOffset[0]);
            TexOffset1 := Child.ReadAsSingle('TexOffset1', Entry.Decal.TexOffset[1]);
            ScaleFactor0 := Child.ReadAsSingle('ScaleFactor0', Entry.Decal.ScaleFactor[0]);
            ScaleFactor1 := Child.ReadAsSingle('ScaleFactor1', Entry.Decal.ScaleFactor[1]);
            TexScale0 := Child.ReadAsSingle('TexScale0', Entry.Decal.TexScale[0]);
            TexScale1 := Child.ReadAsSingle('TexScale1', Entry.Decal.TexScale[1]);
            TexRollAngle := Child.ReadAsSingle('TexRollAngle', Entry.Decal.GetTexRollAngle);
            Epsilon := Child.ReadAsSingle('Epsilon', Entry.Decal.Epsilon);
            TexRotateEnable := Child.ReadAsBoolean('TexRotateEnable', Entry.Decal.FTexRotateEnable);
            TexScaleEnable := Child.ReadAsBoolean('TexScaleEnable', Entry.Decal.FTexScaleEnable);
            TexOffsetEnable := Child.ReadAsBoolean('TexOffsetEnable', Entry.Decal.FTexOffsetEnable);
            TexOffsetByRotate := Child.ReadAsBoolean('TexOffsetByRotate', Entry.Decal.FTexOffsetByRotate);
            MaterialName := Child.ReadAsString('LibMaterialName', Entry.Decal.Material.LibMaterialName);
            if Entry.Position[0] <> PositionX then Entry.Position[0] := PositionX;
            if Entry.Position[2] <> PositionZ then Entry.Position[2] := PositionZ;
            if Entry.Decal.Width <> Width then Entry.Decal.SetWidth(Width);
            if Entry.Decal.Height <> Height then Entry.Decal.SetHeight(Height);
            if (Entry.Decal.TexOffset[0] <> TexOffset0) or (Entry.Decal.TexOffset[1] <> TexOffset1) then
              Entry.Decal.TexOffset := AffineVectorMake(TexOffset0, TexOffset1, Entry.Decal.TexOffset[2]);
            if (Entry.Decal.ScaleFactor[0] <> ScaleFactor0) or (Entry.Decal.ScaleFactor[1] <> ScaleFactor1) then
              Entry.Decal.SetScaleFactor(AffineVectorMake(ScaleFactor0, ScaleFactor1, Entry.Decal.ScaleFactor[2]));
            if (Entry.Decal.TexScale[0] <> TexScale0) or (Entry.Decal.TexScale[1] <> TexScale1) then
              Entry.Decal.TexScale := AffineVectorMake(TexScale0, TexScale1, Entry.Decal.TexScale[2]);
            if Entry.Decal.GetTexRollAngle <> TexRollAngle then Entry.Decal.SetTexRollAngle(TexRollAngle);
            if Entry.Decal.Epsilon <> Epsilon then Entry.Decal.SetEpsilon(Epsilon);
            if Entry.Decal.FTexRotateEnable <> TexRotateEnable then Entry.Decal.FTexRotateEnable := TexRotateEnable;
            if Entry.Decal.FTexScaleEnable <> TexScaleEnable then Entry.Decal.FTexScaleEnable := TexScaleEnable;
            if Entry.Decal.FTexOffsetEnable <> TexOffsetEnable then Entry.Decal.FTexOffsetEnable := TexOffsetEnable;
            if Entry.Decal.FTexOffsetByRotate <> TexOffsetByRotate then Entry.Decal.FTexOffsetByRotate := TexOffsetByRotate;
            if not SameText(Entry.Decal.Material.LibMaterialName, MaterialName) then Entry.Decal.Material.SetLibMaterialName(MaterialName);
            Entry.PositionChanged(OwnerBaseSceneObject);
          end;
        end;
    end;
    Result := True;
  end;
end;
{ @end $629234 }

{ @routine $6299E8 TXDecalChildrenBehaviour_SaveToStruct }
function TXDecalChildrenBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Items, Child: TOSWParserStruct;
  Entry: TXDecalChild;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('DoCleanOnDestroy', FDoCleanOnDestroy);
    if GetCount > 0 then
    begin
      Items := Node.AddChild('Decals');
      for I := 0 to GetCount - 1 do
      begin
        Entry := GetDecalChild(I);
        Child := Items.AddChild('*');
        Child.WriteAsBoolean('Get', True);
        Child.WriteAsBoolean('New', False);
        if Assigned(Entry.Decal) then Child.WriteAsString('Name', Entry.Decal.FName) else Child.WriteAsString('Name', '');
        Child.WriteAsSingle('PositionX', Entry.Position[0]);
        Child.WriteAsSingle('PositionZ', Entry.Position[2]);
      end;
    end;
    Result := True;
  end;
end;
{ @end $6299E8 }

{ @routine $629BE4 TXDecalChildrenBehaviour_DoProgress }
procedure TXDecalChildrenBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  I: Integer;
  Parent: TOSWBaseSceneObject;
begin
  Parent := OwnerBaseSceneObject;
  if Assigned(Parent) then
    for I := 0 to FDecals.Count - 1 do TXDecalChild(FDecals.List^[I]).PositionChanged(Parent);
end;
{ @end $629BE4 }

{ @routine $629C20 TXDecalChildrenBehaviour_Add }
function TXDecalChildrenBehaviour.Add: TXDecalChild;
begin
  Result := TXDecalChild.Create;
  FDecals.Add(Result);
end;
{ @end $629C20 }

{ @routine $629C44 TXDecalChildrenBehaviour_Add_TXDecal }
function TXDecalChildrenBehaviour.Add(Decal: TXDecal): TXDecalChild; // @identity Add_TXDecal
begin
  if Assigned(Decal) and (IndexOf(Decal) = -1) then
  begin
    Result := Add;
    Result.Decal := Decal;
  end
  else Result := nil;
end;
{ @end $629C44 }

{ @routine $629C6C TXDecalChildrenBehaviour_Add_TXDecal_TVector3f }
function TXDecalChildrenBehaviour.Add(Decal: TXDecal; const Position: TAffineVector): TXDecalChild; // @identity Add_TXDecal_TVector3f
begin
  Result := Add(Decal);
  if Assigned(Result) then Result.Position := Position;
end;
{ @end $629C6C }

{ @routine $629C8C TXDecalChildrenBehaviour_AddNewDecal }
function TXDecalChildrenBehaviour.AddNewDecal(const LibraryName: AnsiString; const Position: TAffineVector): TXDecalChild;
var
  Decal: TXDecal;
begin
  if gProject.GetDecalManager <> nil then
  begin
    Decal := TXDecalManager(gProject.GetDecalManager).AddNewDecal(gProject.GetSpacePartition, LibraryName);
    if Assigned(Decal) then Result := Add(Decal, Position) else Result := nil;
  end
  else Result := nil;
end;
{ @end $629C8C }

{ @routine $629CE4 TXDecalChildrenBehaviour_Remove }
procedure TXDecalChildrenBehaviour.Remove(Decal: TXDecal);
begin
  Delete(IndexOf(Decal));
end;
{ @end $629CE4 }

procedure TXDecalChildrenBehaviour.Remove(Entry: TXDecalChild); // @identity RemoveChild
begin
  FDecals.RemoveAndFree(Entry);
end;

{ @routine $629D00 TXDecalChildrenBehaviour_Delete }
procedure TXDecalChildrenBehaviour.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then FDecals.DeleteAndFree(Index);
end;
{ @end $629D00 }

{ @routine $629D24 TXDecalChildrenBehaviour_Clear }
procedure TXDecalChildrenBehaviour.Clear;
begin
  FDecals.Clean;
end;
{ @end $629D24 }

{ @routine $629D30 TXDecalChildrenBehaviour_RemoveAndDestroy }
procedure TXDecalChildrenBehaviour.RemoveAndDestroy(Decal: TXDecal);
begin
  DeleteAndDestroy(IndexOf(Decal));
end;
{ @end $629D30 }

procedure TXDecalChildrenBehaviour.RemoveAndDestroy(Entry: TXDecalChild); // @identity RemoveAndDestroyChild
begin
  DeleteAndDestroy(IndexOf(Entry));
end;

{ @routine $629D4C TXDecalChildrenBehaviour_DeleteAndDestroy }
procedure TXDecalChildrenBehaviour.DeleteAndDestroy(Index: Integer);
var
  Entry: TXDecalChild;
begin
  Entry := GetDecalChild(Index);
  if Assigned(Entry) then
  begin
    if Assigned(Entry.Decal) then Entry.Decal.Free;
    FDecals.DeleteAndFree(Index);
  end;
end;
{ @end $629D4C }

{ @routine $629D7C TXDecalChildrenBehaviour_Clean }
procedure TXDecalChildrenBehaviour.Clean;
var
  I: Integer;
  Entry: TXDecalChild;
begin
  for I := 0 to FDecals.Count - 1 do
  begin
    Entry := GetDecalChild(I);
    if Assigned(Entry.Decal) then Entry.Decal.Free;
  end;
  FDecals.Clean;
end;
{ @end $629D7C }

{ @routine $629DB8 TXDecalChildrenBehaviour_IndexOf }
function TXDecalChildrenBehaviour.IndexOf(Decal: TXDecal): Integer;
var
  I: Integer;
  Entry: TXDecalChild;
begin
  Result := -1;
  for I := 0 to FDecals.Count - 1 do
  begin
    Entry := GetDecalChild(I);
    if Entry.Decal = Decal then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $629DB8 }

function TXDecalChildrenBehaviour.IndexOf(Entry: TXDecalChild): Integer; // @identity IndexOfChild
begin
  Result := FDecals.IndexOf(Entry);
end;

{ @routine $629DF8 TXDecalChildrenBehaviour_IndexOf_AnsiString }
function TXDecalChildrenBehaviour.IndexOf(Name: AnsiString): Integer; // @identity IndexOf_AnsiString
var
  I: Integer;
  Entry: TXDecalChild;
begin
  Result := -1;
  for I := 0 to FDecals.Count - 1 do
  begin
    Entry := GetDecalChild(I);
    if Assigned(Entry.Decal) and SameText(Name, Entry.Decal.FName) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $629DF8 }

function TXDecalChildrenBehaviour.GetDecalByName(Name: AnsiString): TXDecal;
begin
  Result := GetDecalByIndex(IndexOf(Name));
end;

function TXDecalChildrenBehaviour.GetDecalByIndex(Index: Integer): TXDecal;
begin
  if Assigned(GetDecalChild(Index)) then Result := GetDecalChild(Index).Decal
  else Result := nil;
end;

{ @routine $629E8C TXDecalChildrenBehaviour_GetDecalChild }
function TXDecalChildrenBehaviour.GetDecalChild(Index: Integer): TXDecalChild;
begin
  if (Index >= 0) and (Index < FDecals.Count) then Result := TXDecalChild(FDecals.List^[Index]) else Result := nil;
end;
{ @end $629E8C }

{ @routine $629EA8 TXDecalChildrenBehaviour_GetDecalChildByName }
function TXDecalChildrenBehaviour.GetDecalChildByName(Name: AnsiString): TXDecalChild;
begin
  Result := GetDecalChild(IndexOf(Name));
end;
{ @end $629EA8 }

{ @routine $629F00 TXDecalChildrenBehaviour_GetCount }
function TXDecalChildrenBehaviour.GetCount: Integer;
begin
  Result := FDecals.Count;
end;
{ @end $629F00 }

{ @routine $629F08 TXDelayDestroyBehaviour_WriteToFiler }
procedure TXDelayDestroyBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteSingle(FDelayTime);
end;
{ @end $629F08 }

{ @routine $629F30 TXDelayDestroyBehaviour_ReadFromFiler }
procedure TXDelayDestroyBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FDelayTime := Reader.ReadSingle;
end;
{ @end $629F30 }

{ @routine $629F54 TXDelayDestroyBehaviour_Create }
constructor TXDelayDestroyBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDelayTime := 0;
end;
{ @end $629F54 }

{ @routine $629F90 TXDelayDestroyBehaviour_Assign }
procedure TXDelayDestroyBehaviour.Assign(Source: TPersistent);
begin
  if Source is TXDelayDestroyBehaviour then
    with TXDelayDestroyBehaviour(Source) do
    begin
      Self.FDelayTime := FDelayTime;
    end;
  inherited Assign(Source);
end;
{ @end $629F90 }

{ @routine $629FBC TXDelayDestroyBehaviour_FriendlyName }
class function TXDelayDestroyBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DelayDestroyBehaviour';
end;
{ @end $629FBC }

{ @routine $629FF0 TXDelayDestroyBehaviour_FriendlyDescription }
class function TXDelayDestroyBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Delay Destroy Behaviour';
end;
{ @end $629FF0 }

{ @routine $62A024 TXDelayDestroyBehaviour_UniqueItem }
class function TXDelayDestroyBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $62A024 }

{ @routine $62A028 TXDelayDestroyBehaviour_SetFloatProperty }
procedure TXDelayDestroyBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'DelayTime') then
    FDelayTime := Value;
end;
{ @end $62A028 }

{ @routine $62A064 TXDelayDestroyBehaviour_GetFloatProperty }
function TXDelayDestroyBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'DelayTime') then
    Result := FDelayTime
  else
    Result := 0;
end;
{ @end $62A064 }

{ @routine $62A0A4 TXDelayDestroyBehaviour_LoadFromStruct }
function TXDelayDestroyBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FDelayTime := Node.ReadAsSingle('DelayTime', FDelayTime);
    Result := True;
  end;
end;
{ @end $62A0A4 }

{ @routine $62A14C TXDelayDestroyBehaviour_SaveToStruct }
function TXDelayDestroyBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('DelayTime', FDelayTime);
    Result := True;
  end;
end;
{ @end $62A14C }

{ @routine $62A220 TXDelayDestroyBehaviour_DoProgress }
procedure TXDelayDestroyBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  Elapsed: Single;
begin
  Elapsed := ActiveManager.GetCurrentIntervalFactor * ProgressTime.DeltaTime;
  FDelayTime := FDelayTime - Elapsed;
  if FDelayTime <= 0 then
  begin
    if gProject <> nil then gProject.GetSpacePartition.AddToDestroyList(OwnerBaseSceneObject);
    Free;
  end;
end;
{ @end $62A220 }

{ @routine $62A284 TXDelayDestroyListBehaviour_WriteToFiler }
procedure TXDelayDestroyListBehaviour.WriteToFiler(Writer: TWriter);
var
  I: Integer;
  Entry: TXDelayDestroyObject;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FCleanOnDestroy);
  Writer.WriteInteger(GetCount);
  for I := 0 to GetCount - 1 do
  begin
    Entry := Get(I);
    if Entry.Target is TXGameObject then
    begin
      Writer.WriteInteger(0);
      Writer.WriteBoolean(TXGameObject(Entry.Target).FActive);
      Writer.WriteInteger(TXGameObject(Entry.Target).FUniqueID);
      Writer.WriteString(TXGameObject(Entry.Target).GetPlayerName);
      Writer.WriteString(TXGameObject(Entry.Target).GetCustomName);
      Writer.WriteInteger(TXGameObject(Entry.Target).GetRootParent.FUniqueID);
      Writer.WriteString(TXGameObject(Entry.Target).GetRootParent.GetPlayerName);
      Writer.WriteString(TXGameObject(Entry.Target).GetRootParent.GetCustomName);
    end
    else if Entry.Target is TXDecal then
    begin
      Writer.WriteInteger(1);
      Writer.WriteString(TXDecal(Entry.Target).FName);
    end
    else Writer.WriteInteger(-1);
    Writer.WriteSingle(Entry.Delay);
  end;
end;
{ @end $62A284 }

{ @routine $62A42C TXDelayDestroyListBehaviour_ReadFromFiler }
procedure TXDelayDestroyListBehaviour.ReadFromFiler(Reader: TReader);
var
  I, Kind: Integer;
  Manager: TXDecalManager;
  Partition: TXSpacePartition;
  Players: TXPlayers;
  DecalName: AnsiString;
  Decal: TXDecal;
  Parent: Boolean;
  Obj, Root: TXGameObject;
  ID, RootID: Integer;
  PlayerName, CustomName, RootPlayer, RootName: AnsiString;
  Entry: TXDelayDestroyObject;
begin
  inherited ReadFromFiler(Reader);
  Clear;
  if Assigned(gProject) then
  begin
    Manager := TXDecalManager(gProject.GetDecalManager);
    Partition := gProject.GetSpacePartition;
    Players := gProject.FPlayers;
  end
  else
  begin
    Manager := nil;
    Partition := nil;
    Players := nil;
  end;
  Reader.ReadInteger;
  FCleanOnDestroy := Reader.ReadBoolean;
  for I := 0 to Reader.ReadInteger - 1 do
  begin
    Entry := nil;
    Kind := Reader.ReadInteger;
    if Kind = 0 then
    begin
      Obj := nil;
      Root := nil;
      Parent := Reader.ReadBoolean;
      ID := Reader.ReadInteger;
      PlayerName := Reader.ReadString;
      CustomName := Reader.ReadString;
      RootID := Reader.ReadInteger;
      RootPlayer := Reader.ReadString;
      RootName := Reader.ReadString;
      if Assigned(Partition) then
      begin
        if Parent then
        begin
          if ID > 0 then Obj := TXGameObject(Partition.GetGameObjectByUniqueID(ID));
          if (Obj = nil) and Assigned(Players) then Obj := Players.GetGameObject(PlayerName, CustomName);
        end
        else
        begin
          if RootID > 0 then Root := TXGameObject(Partition.GetGameObjectByUniqueID(RootID));
          if (Root = nil) and Assigned(Players) then Root := Players.GetGameObject(RootPlayer, RootName);
          if Assigned(Root) then Obj := Root.FindChildGameObject(CustomName, True);
        end;
      end;
      if Assigned(Obj) then Entry := Add(Obj);
    end
    else if Kind = 1 then
    begin
      DecalName := Reader.ReadString;
      if Assigned(Manager) and (DecalName <> '') then
      begin
        Decal := Manager.GetDecal(DecalName);
        if Assigned(Decal) then Entry := Add(Decal);
      end;
    end;
    if Entry = nil then Reader.ReadSingle else Entry.Delay := Reader.ReadSingle;
  end;
end;
{ @end $62A42C }

{ @routine $62A654 TXDelayDestroyListBehaviour_Create }
constructor TXDelayDestroyListBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FObjects := TPersistentObjectList.Create;
  FCleanOnDestroy := False;
end;
{ @end $62A654 }

{ @routine $62A69C TXDelayDestroyListBehaviour_Destroy }
destructor TXDelayDestroyListBehaviour.Destroy;
var
  Index: Integer;
begin
  if FCleanOnDestroy then
    for Index := 0 to GetCount - 1 do
      if Assigned(Get(Index).Target) then Get(Index).Target.Free;
  FObjects.CleanFree;
  inherited Destroy;
end;
{ @end $62A69C }

{ @routine $62A708 TXDelayDestroyListBehaviour_Assign }
procedure TXDelayDestroyListBehaviour.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXDelayDestroyListBehaviour then
    with TXDelayDestroyListBehaviour(Source) do
    begin
      Self.FCleanOnDestroy := FCleanOnDestroy;
      Self.FObjects.Clean;
      for I := 0 to GetCount - 1 do
        with Self.Add do
        begin
          Target := Get(I).Target;
          Delay := Get(I).Delay;
        end;
    end;
  inherited Assign(Source);
end;
{ @end $62A708 }

{ @routine $62A788 TXDelayDestroyListBehaviour_FriendlyName }
class function TXDelayDestroyListBehaviour.FriendlyName: AnsiString;
begin
  Result := 'DelayDestroyListBehaviour';
end;
{ @end $62A788 }

{ @routine $62A7C0 TXDelayDestroyListBehaviour_FriendlyDescription }
class function TXDelayDestroyListBehaviour.FriendlyDescription: AnsiString;
begin
  Result := 'Delay DestroyList Behaviour';
end;
{ @end $62A7C0 }

{ @routine $62A7F8 TXDelayDestroyListBehaviour_UniqueItem }
class function TXDelayDestroyListBehaviour.UniqueItem: Boolean;
begin
  Result := True;
end;
{ @end $62A7F8 }

{ @routine $62A7FC TXDelayDestroyListBehaviour_SetBoolProperty }
procedure TXDelayDestroyListBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'CleanOnDestroy') then
    FCleanOnDestroy := Value;
end;
{ @end $62A7FC }

{ @routine $62A834 TXDelayDestroyListBehaviour_SetIntProperty }
procedure TXDelayDestroyListBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
var
  Index: Integer;
  Name, Tail: AnsiString;
  Obj: TObject;
begin
  if SameText(Key, 'Add') then
  begin
    Obj := BehaviourScriptHandleToObj(Value);
    if Obj <> nil then Add(Obj);
  end
  else if SameText(Key, 'Remove') then
  begin
    Obj := BehaviourScriptHandleToObj(Value);
    if Obj <> nil then Remove(Obj);
  end
  else if SameText(Key, 'Delete') then Delete(Value)
  else if SameText(Key, 'RemoveDestroy') then
  begin
    Obj := BehaviourScriptHandleToObj(Value);
    if Obj <> nil then RemoveDestroy(Obj);
  end
  else if SameText(Key, 'DeleteDestroy') then DeleteDestroy(Value)
  else if SameText(Key, 'Clear') then Clear
  else if SameText(Key, 'Clean') then Clean
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetCount) and (SameText(Name, 'Set') or SameText(Name, 'Object')) then
      Get(Index).Target := BehaviourScriptHandleToObj(Value);
  end;
end;
{ @end $62A834 }

{ @routine $62AA24 TXDelayDestroyListBehaviour_SetFloatProperty }
procedure TXDelayDestroyListBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  Index := DoParseKeyIndices(Key, Name, Tail);
  if (Index >= 0) and (Index < GetCount) and (SameText(Name, 'Set') or SameText(Name, 'Delay')) then
    Get(Index).Delay := Value;
end;
{ @end $62AA24 }

{ @routine $62AAD4 TXDelayDestroyListBehaviour_GetBoolProperty }
function TXDelayDestroyListBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'CleanOnDestroy') then
    Result := FCleanOnDestroy
  else
    Result := False;
end;
{ @end $62AAD4 }

{ @routine $62AB10 TXDelayDestroyListBehaviour_GetIntProperty }
function TXDelayDestroyListBehaviour.GetIntProperty(const Key: AnsiString): Integer;
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  Result := 0;
  if SameText(Key, 'Count') or SameText(Key, 'GetCount') then Result := GetCount
  else if SameText(Key, 'Clear') then Clear
  else if SameText(Key, 'Clean') then Clean
  else
  begin
    Index := DoParseKeyIndices(Key, Name, Tail);
    if (Index >= 0) and (Index < GetCount) and (SameText(Name, 'Get') or SameText(Name, 'Object')) then
      Result := BehaviourObjToScriptHandle(Get(Index).Target);
  end;
end;
{ @end $62AB10 }

{ @routine $62AC64 TXDelayDestroyListBehaviour_GetFloatProperty }
function TXDelayDestroyListBehaviour.GetFloatProperty(const Key: AnsiString): Single;
var
  Index: Integer;
  Name, Tail: AnsiString;
begin
  Result := 0;
  Index := DoParseKeyIndices(Key, Name, Tail);
  if (Index >= 0) and (Index < GetCount) and (SameText(Name, 'Get') or SameText(Name, 'Delay')) then
    Result := Get(Index).Delay;
end;
{ @end $62AC64 }

{ @routine $62AD1C TXDelayDestroyListBehaviour_LoadFromStruct }
function TXDelayDestroyListBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Items, Child: TOSWParserStruct;
  Manager: TXDecalManager;
  Partition: TXSpacePartition;
  Players: TXPlayers;
  ClassTypeName, DecalName: AnsiString;
  Decal: TXDecal;
  Parent: Boolean;
  Obj, Root: TXGameObject;
  ID, RootID: Integer;
  PlayerName, CustomName, RootPlayer, RootName: AnsiString;
  Entry: TXDelayDestroyObject;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.ReadAsString('Name', FName));
    if Assigned(gProject) then
    begin
      Manager := TXDecalManager(gProject.GetDecalManager);
      Partition := gProject.GetSpacePartition;
      Players := gProject.FPlayers;
    end
    else
    begin
      Manager := nil;
      Partition := nil;
      Players := nil;
    end;
    FCleanOnDestroy := Node.ReadAsBoolean('CleanOnDestroy', FCleanOnDestroy);
    Items := Node.GetChild('DestroyList');
    if Assigned(Items) then
    begin
      Clear;
      for I := 0 to Items.GetCount - 1 do
      begin
        Entry := nil;
        Child := Items.GetChildByIndex(I);
        ClassTypeName := Child.ReadAsString('ClassName', '');
        if SameText(ClassTypeName, 'TXGameObject') then
        begin
          Obj := nil;
          Root := nil;
          Parent := Child.ReadAsBoolean('Parent', False);
          ID := Child.ReadAsInteger('ObjectUID', 0);
          PlayerName := Child.ReadAsString('ObjectPlayer', '');
          CustomName := Child.ReadAsString('ObjectCustom', '');
          RootID := Child.ReadAsInteger('RootUID', 0);
          RootPlayer := Child.ReadAsString('RootPlayer', '');
          RootName := Child.ReadAsString('RootCustom', '');
          if Assigned(Partition) then
          begin
            if Parent then
            begin
              if ID > 0 then Obj := TXGameObject(Partition.GetGameObjectByUniqueID(ID));
              if (Obj = nil) and Assigned(Players) then Obj := Players.GetGameObject(PlayerName, CustomName);
            end
            else
            begin
              if RootID > 0 then Root := TXGameObject(Partition.GetGameObjectByUniqueID(RootID));
              if (Root = nil) and Assigned(Players) then Root := Players.GetGameObject(RootPlayer, RootName);
              if Assigned(Root) then Obj := Root.FindChildGameObject(CustomName, True);
            end;
          end;
          if Assigned(Obj) then Entry := Add(Obj);
        end
        else if SameText(ClassTypeName, 'TXDecal') then
        begin
          DecalName := Child.ReadAsString('Name', '');
          if Assigned(Manager) and (DecalName <> '') then
          begin
            Decal := Manager.GetDecal(DecalName);
            if Assigned(Decal) then Entry := Add(Decal);
          end;
        end;
        if Assigned(Entry) then Entry.Delay := Child.ReadAsSingle('Delay', 0);
      end;
    end;
    Result := True;
  end;
end;
{ @end $62AD1C }

{ @routine $62B128 TXDelayDestroyListBehaviour_SaveToStruct }
function TXDelayDestroyListBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Items, Child: TOSWParserStruct;
  Entry: TXDelayDestroyObject;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('CleanOnDestroy', FCleanOnDestroy);
    if GetCount > 0 then
    begin
      Items := Node.AddChild('DestroyList');
      for I := 0 to GetCount - 1 do
        if Assigned(Get(I).Target) and ((Get(I).Target is TXGameObject) or (Get(I).Target is TXDecal)) then
        begin
          Child := Items.AddChild('*');
          Entry := Get(I);
          if Entry.Target is TXGameObject then
          begin
            Child.WriteAsString('ClassName', Entry.Target.ClassName);
            Child.WriteAsBoolean('Parent', TXGameObject(Entry.Target).FActive);
            Child.WriteAsInteger('ObjectUID', TXGameObject(Entry.Target).FUniqueID);
            Child.WriteAsString('ObjectPlayer', TXGameObject(Entry.Target).GetPlayerName);
            Child.WriteAsString('ObjectCustom', TXGameObject(Entry.Target).GetCustomName);
            Child.WriteAsInteger('RootUID', TXGameObject(Entry.Target).GetRootParent.FUniqueID);
            Child.WriteAsString('RootPlayer', TXGameObject(Entry.Target).GetRootParent.GetPlayerName);
            Child.WriteAsString('RootCustom', TXGameObject(Entry.Target).GetRootParent.GetCustomName);
          end
          else if Entry.Target is TXDecal then
          begin
            Child.WriteAsString('ClassName', Entry.Target.ClassName);
            Child.WriteAsString('Name', TXDecal(Entry.Target).FName);
          end;
          Child.WriteAsSingle('Delay', Entry.Delay);
        end;
    end;
    Result := True;
  end;
end;
{ @end $62B128 }

{ @routine $62B52C TXDelayDestroyListBehaviour_DoProgress }
procedure TXDelayDestroyListBehaviour.DoProgress(const ProgressTime: TProgressTimes);
var
  I: Integer;
  Delta: Single;
  Entry: TXDelayDestroyObject;
begin
  Delta := ProgressTime.DeltaTime * ActiveManager.GetCurrentIntervalFactor;
  for I := FObjects.Count - 1 downto 0 do
  begin
    Entry := Get(I);
    Entry.Delay := Entry.Delay - Delta;
    if Entry.Delay <= 0 then
    begin
      if Assigned(gProject) and Assigned(Entry.Target) and (Entry.Target is TObject) then gProject.GetSpacePartition.AddToDestroyList(Entry.Target);
      Delete(I);
    end;
  end;
end;
{ @end $62B52C }

{ @routine $62B5B8 TXDelayDestroyListBehaviour_Add }
function TXDelayDestroyListBehaviour.Add: TXDelayDestroyObject;
begin
  Result := TXDelayDestroyObject.Create;
  FObjects.Add(Result);
end;
{ @end $62B5B8 }

{ @routine $62B5DC TXDelayDestroyListBehaviour_Add_TObject }
function TXDelayDestroyListBehaviour.Add(Target: TObject): TXDelayDestroyObject; // @identity Add_TObject
begin
  if Assigned(Target) and (IndexOf(Target) = -1) then
  begin
    Result := Add;
    Result.Target := Target;
  end
  else Result := nil;
end;
{ @end $62B5DC }

{ @routine $62B604 TXDelayDestroyListBehaviour_Remove }
procedure TXDelayDestroyListBehaviour.Remove(Target: TObject);
begin
  Delete(IndexOf(Target));
end;
{ @end $62B604 }

{ @routine $62B620 TXDelayDestroyListBehaviour_Delete }
procedure TXDelayDestroyListBehaviour.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    FObjects.DeleteAndFree(Index);
  end;
end;
{ @end $62B620 }

{ @routine $62B644 TXDelayDestroyListBehaviour_RemoveDestroy }
procedure TXDelayDestroyListBehaviour.RemoveDestroy(Target: TObject);
begin
  DeleteDestroy(IndexOf(Target));
end;
{ @end $62B644 }

{ @routine $62B660 TXDelayDestroyListBehaviour_DeleteDestroy }
procedure TXDelayDestroyListBehaviour.DeleteDestroy(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    if Assigned(Get(Index).Target) then
      if Get(Index).Target is TObject then Get(Index).Target.Free;
    FObjects.DeleteAndFree(Index);
  end;
end;
{ @end $62B660 }

{ @routine $62B6B4 TXDelayDestroyListBehaviour_Clear }
procedure TXDelayDestroyListBehaviour.Clear;
begin
  FObjects.Clean;
end;
{ @end $62B6B4 }

{ @routine $62B6C0 TXDelayDestroyListBehaviour_Clean }
procedure TXDelayDestroyListBehaviour.Clean;
var
  Index: Integer;
begin
  for Index := 0 to FObjects.Count - 1 do
    if Assigned(Get(Index).Target) then
      if Get(Index).Target is TObject then Get(Index).Target.Free;
  FObjects.Clean;
end;
{ @end $62B6C0 }

{ @routine $62B714 TXDelayDestroyListBehaviour_IndexOf }
function TXDelayDestroyListBehaviour.IndexOf(Target: TObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FObjects.Count - 1 do
    if Get(I).Target = Target then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $62B714 }

{ @routine $62B754 TXDelayDestroyListBehaviour_Get }
function TXDelayDestroyListBehaviour.Get(Index: Integer): TXDelayDestroyObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then Result := TXDelayDestroyObject(FObjects.List^[Self.Index]) else Result := nil;
end;
{ @end $62B754 }

{ @routine $62B77C TXDelayDestroyListBehaviour_GetCount }
function TXDelayDestroyListBehaviour.GetCount: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $62B77C }

// @unit-initialization $62B960
// @unit-finalization $62B784
initialization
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
