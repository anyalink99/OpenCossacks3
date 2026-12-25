unit XPlayer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWMisc, OSWPersistentClasses, XTypes, XSpacePartition, XStateMachine, XRace,
  XGameObject, XDateTimeManager, XGroup, XScenario, XStretchBrush, XWorld;

type
  TXArmy = class;
  TXArmies = class;
  TXTargetInfo = class;
  TXPlayers = class;
  TXPlayer = class;
  TXProgressSection = class;
  TXProgressPartition = class;
  TXProgressPlayers = class;

  { InstanceSize 168 }
  TXArmy = class(TObject)
  public
    FName: string; // +4
    FGroups: TPersistentObjectList; // +8
    FPadC: array[0..95] of Byte; // +C
    FDirection: TAffineVector; // +6C
    Position: TAffineVector; // +78
    Center: TAffineVector; // +84
    FField90: TAffineVector; // +90
    FStateMachines: TXStateMachineStack; // +9C
    FOwner: TXArmies; // +A0
    FField0A4: string; // +A4
    destructor Destroy; override; // @008FB944
    procedure SetRectangle(const Value: TXQuadrangle); // @008FB860
    procedure SetDirection(const Value: TAffineVector); // @008FB874
    constructor Create; // @008FB888
    function CalcPosition: TAffineVector; // @008FB980
    procedure SaveToBinStream(Stream: TStream); // @008FBA58
    procedure LoadFromBinStream(Stream: TStream); // @008FBAE8
    procedure MoveToArmies(Value: TXArmies); // @008FBBFC
    property Direction: TAffineVector read FDirection write SetDirection;
    property Groups: TPersistentObjectList read FGroups write FGroups; // ?
    property Name: string read FName write FName; // ?
    property Owner: TXArmies read FOwner write FOwner; // ?
    property StateMachines: TXStateMachineStack read FStateMachines write FStateMachines; // ?
    property Rectangle: TXQuadrangle write SetRectangle; // ?
  end;

  { InstanceSize 20 }
  TXArmies = class(TObject)
  public
    Items: TPersistentObjectList; // +4
    Player: TObject; // +8
    Member1030: TPersistentObjectList; // +C
    Spacing: Single; // +10
    destructor Destroy; override; // @008FBD70
    function GetArmy(Index: Integer): TXArmy; // @008FBCE0
    constructor Create; // @008FBD08
    procedure SaveToBinStream(Stream: TStream); // @008FBDB0
    procedure LoadFromBinStream(Stream: TStream); // @008FBE10
    procedure SaveToBinFile(const S: string); // @008FBE60
    procedure LoadFromBinFile(const S: string); // @008FBEC0
    function Add: TXArmy; // @008FBF20
    procedure Delete(Index: Integer); // @008FBFA8
    procedure Clear; // @008FC00C
    function Count: Integer; // @008FC018
    function IndexOfName(const Name: string): Integer; // @008FC020
    function GetGroupsCount(Index: Integer): Integer; // @008FC06C
    function GetGroup(Index, GroupIndex: Integer): TXGroup; // @008FC098
    procedure CalcGroupSinArmies; // @008FC0E0
    procedure CalcGroupSinArmy(Index: Integer); // @008FC224
    procedure CalcRectangleSinArmies(Enemy: Boolean); // @008FC8A8
    procedure CalcGroupSinEnemyArmies; // @008FC8D8
    procedure CalcGroupSinEnemyArmy(Index: Integer); // @008FCA40
    procedure CalcRectangleInArmyByDirection(Index: Integer; const Direction: TAffineVector); // @008FD050
    procedure CalcRectangleInArmy(Index: Integer; Enemy: Boolean); // @008FD54C
    procedure CalcDirectionInArmy(Index: Integer; const Average: TAffineVector); // @008FE0A0
    function GetArmyDistanceToPoint(Index: Integer; Value, Value2: Single): Single; // @008FE1B4
    function GetArmyDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; // @008FE21C
    function GetArmyDistanceToEnemyArmy(Index, EnemyIndex: Integer): Single; // @008FE2B0
    procedure GetArmyDistanceAndDirection(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single; var Dir: TAffineVector); // @008FE338
    procedure GetArmyDistanceAndDirectionToEnemyArmy(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector); // @008FE52C
    procedure GetArmyStretchPosDistAndDir(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single; var Dir: TAffineVector); // @008FE71C
    procedure GetArmyStretchPosDistAndDirToEnemyArmy(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector); // @008FE910
    function GetArmyFrontCenterToArmyPositionDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; // @008FEB00
    function GetArmyFrontCenterToEnemyArmyPositionDistance(Index, EnemyIndex: Integer): Single; // @008FEB78
    function GetArmyRelativeQuarter(Other: TXPlayer; Index, OtherIndex: Integer; Fov: Single): TXRelativeQuarter; overload; // @008FEBEC
    function GetArmyRelativeQuarter(Index: Integer; Target: TXGroup; Fov: Single): TXRelativeQuarter; overload; // @008FEDDC
    function GetArmyRelativeQuarterToEnemyArmy(Index, EnemyIndex: Integer; Fov: Single): TXRelativeQuarter; // @008FEF48
    function GetDirectPathToArmy(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean; // @008FF138
    function GetDirectPathToEnemyArmy(Index, EnemyIndex: Integer): Boolean; // @008FF1D0
    procedure SaveCurrentRectangles; // @008FF26C
    function ArmiesMerged: Boolean; // @008FF2B4
    function ArmiesenLarge: Boolean; // @008FF334
    function ArmiesCalcNeeded: Boolean; // @008FF4AC
    property Army[Index: Integer]: TXArmy read GetArmy; // ?
    property GroupsCount[Index: Integer]: Integer read GetGroupsCount; // ?
  end;

  { InstanceSize 28 }
  TXTargetInfo = class(TObject)
  public
    FGameObject: TXGameObject; // +4
    FTargetKind: Byte; // +8
    FIndex: Integer; // +C
    FObjectIndex: Integer; // +10
    FName: string; // +14
    FObjectName: string; // +18
    property GameObject: TXGameObject read FGameObject write FGameObject; // ?
    property Index: Integer read FIndex write FIndex; // ?
    property Name: string read FName write FName; // ?
    property ObjectIndex: Integer read FObjectIndex write FObjectIndex; // ?
    property ObjectName: string read FObjectName write FObjectName; // ?
    property TargetKind: Byte read FTargetKind write FTargetKind; // ?
  end;

  { InstanceSize 176 }
  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FItems: TPersistentObjectList; // +30
    FProject: TComponent; // +34
    FField38: Boolean; // +38
    FField39: Boolean; // +39
    FField3C: Integer; // +3C
    FEnabled: Boolean; // +40
    FScenarios: TObject; // +44
    FLogicLines: TXStretchLogicLinesCollection; // +48
    FFrmClassicDefence: TXFormationLogicClassicDefence; // +4C
    FFrmClassicAttack: TXFormationLogicClassicAttack; // +50
    FFrmDeepDefence: TXFormationLogicDeepDefence; // +54
    FFrmDeepAttack: TXFormationLogicDeepAttack; // +58
    FFrmRightFlankDefence: TXFormationLogicRightFlankDefence; // +5C
    FFrmRightFlankAttack: TXFormationLogicRightFlankAttack; // +60
    FFrmLeftFlankDefence: TXFormationLogicLeftFlankDefence; // +64
    FFrmLeftFlankAttack: TXFormationLogicLeftFlankAttack; // +68
    FFrmAntiCover: TXFormationLogicAntiCover; // +6C
    FFrmLine: TXFormationLogicLine; // +70
    FFrmPoint: TXFormationLogicPoint; // +74
    FFrmPointDot: TXFormationLogicPointDot; // +78
    FFrmRotate: TXFormationLogicRotate; // +7C
    FInitialArmyDist: Single; // +80
    FDistKoef: Single; // +84
    FTargets: TPersistentObjectList; // +88
    FPerformance: Double; // +90
    Times: TProgressTimes; // +98
    FProgressThread: TXProgressPlayers; // +A8
    FProgressMaxDisabled: Boolean; // +AC
    constructor Create(AOwner: TComponent); override; // @009017A4
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00901A08
    destructor Destroy; override; // @00901928
    procedure SetProject(Value: TObject); // @00901524
    function GetSpacePartition: TXSpacePartition; // @0090153C
    function GetDateTimeManager: TXDateTimeManager; // @00901554
    function GetRaces: TXRaces; // @00901560
    function GetWorld: TXWorld; // @0090156C
    function GetEnabled: Boolean; // @00901578
    function GetPlayer(Index: Integer): TXPlayer; // @00901588
    function GetPlayerByName(Name: string): TXPlayer; // @009015B0
    function GetGameObject(PlayerName, ObjectName: string): TXGameObject; // @0090163C
    function FindUniqIdByGameObject(Value: TXGameObject): Integer; // @009016B0
    function GetGameObjectByUniqID(Index: Integer): TXGameObject; // @009016C8
    function GetOrCreateProgressPlayersThread: TXProgressPlayers; // @009016E0
    procedure DestroyProgressPlayersThread; // @00901708
    procedure SetProgressPlayersThread(Value: Boolean); // @0090175C
    function GetProgressPlayersThread: Boolean; // @0090176C
    procedure SetProgressPlayersPriority(Value: TThreadPriority); // @00901790
    procedure Exchange(Index, Index2: Integer); // @00901AB8
    function Add: TXPlayer; // @00901ADC
    function AddFirst: TXPlayer; // @00901B00
    function Insert(Index: Integer): TXPlayer; // @00901B28
    function IndexOf(Value: TXPlayer): Integer; // @00901B64
    procedure Delete(Index: Integer); // @00901B70
    procedure Remove(Value: TXPlayer); // @00901C3C
    procedure Clear; // @00901C54
    function Count: Integer; // @00901C98
    procedure LoadFromBinStream(Stream: TStream; Value: Boolean); // @00901CA0
    procedure SaveToBinStream(Stream: TStream); overload; // @00901FC4
    procedure SaveToBinStream(Stream: TStream; Mode: TXControlMode); overload; // @00902294
    function GetGameManagerPlayer(Name: string): TXPlayer; // @00902490
    procedure SetPlayerSTOStrings(List: TStrings; Mode: TXControlMode); overload; // @0090252C
    procedure SetPlayerSTOStrings(Value: TStrings); overload; // @00902584
    procedure ExecuteAfterLoad; // @009025C4
    procedure ExecuteBeforeSave; // @009027D4
    procedure AddToTargetInfoList(GameObject: Integer; Kind: Byte; Index, ObjectIndex: Integer; const Name, ObjectName: string); // @00902998
    procedure SetupTargetInfoList; // @009029F4
    procedure StoreReachedFuncNames; // @00902B74
    procedure RestoreReachedFuncNames; // @00902BA4
    procedure ResetCollideFuncAddress; // @00902BD4
    property SpacePartition: TXSpacePartition read GetSpacePartition; // ?
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager; // ?
    property Races: TXRaces read GetRaces; // ?
    property World: TXWorld read GetWorld; // ?
    property Enabled: Boolean read GetEnabled; // ?
    property Player[Index: Integer]: TXPlayer read GetPlayer; // ?
    property PlayerByName[Name: string]: TXPlayer read GetPlayerByName; // ?
    property GameObjectByUniqID[Index: Integer]: TXGameObject read GetGameObjectByUniqID; // ?
    property OrCreateProgressPlayersThread: TXProgressPlayers read GetOrCreateProgressPlayersThread; // ?
    property ProgressPlayersThread: Boolean read GetProgressPlayersThread write SetProgressPlayersThread;
    property GameManagerPlayer[Name: string]: TXPlayer read GetGameManagerPlayer; // ?
    property DistKoef: Single read FDistKoef write FDistKoef; // ?
    property Field_34: TComponent read FProject write FProject;
    property Field_50: TXFormationLogicClassicAttack read FFrmClassicAttack write FFrmClassicAttack;
    property FrmAntiCover: TXFormationLogicAntiCover read FFrmAntiCover write FFrmAntiCover; // ?
    property FrmClassicAttack: TXFormationLogicClassicAttack read FFrmClassicAttack write FFrmClassicAttack; // ?
    property FrmClassicDefence: TXFormationLogicClassicDefence read FFrmClassicDefence write FFrmClassicDefence; // ?
    property FrmDeepAttack: TXFormationLogicDeepAttack read FFrmDeepAttack write FFrmDeepAttack; // ?
    property FrmDeepDefence: TXFormationLogicDeepDefence read FFrmDeepDefence write FFrmDeepDefence; // ?
    property FrmLeftFlankAttack: TXFormationLogicLeftFlankAttack read FFrmLeftFlankAttack write FFrmLeftFlankAttack; // ?
    property FrmLeftFlankDefence: TXFormationLogicLeftFlankDefence read FFrmLeftFlankDefence write FFrmLeftFlankDefence; // ?
    property FrmLine: TXFormationLogicLine read FFrmLine write FFrmLine; // ?
    property FrmPoint: TXFormationLogicPoint read FFrmPoint write FFrmPoint; // ?
    property FrmPointDot: TXFormationLogicPointDot read FFrmPointDot write FFrmPointDot; // ?
    property FrmRightFlankAttack: TXFormationLogicRightFlankAttack read FFrmRightFlankAttack write FFrmRightFlankAttack; // ?
    property FrmRightFlankDefence: TXFormationLogicRightFlankDefence read FFrmRightFlankDefence write FFrmRightFlankDefence; // ?
    property FrmRotate: TXFormationLogicRotate read FFrmRotate write FFrmRotate; // ?
    property InitialArmyDist: Single read FInitialArmyDist write FInitialArmyDist; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property LogicLines: TXStretchLogicLinesCollection read FLogicLines write FLogicLines; // ?
    property Performance: Double read FPerformance write FPerformance; // ?
    property ProgressMaxDisabled: Boolean read FProgressMaxDisabled write FProgressMaxDisabled; // ?
    property ProgressThread: TXProgressPlayers read FProgressThread write FProgressThread; // ?
    property Project: TComponent read FProject write FProject; // ?
    property Scenarios: TObject read FScenarios write FScenarios; // ?
    property Targets: TPersistentObjectList read FTargets write FTargets; // ?
    property ProgressPlayersPriority: TThreadPriority write SetProgressPlayersPriority; // ?
  end;

  { InstanceSize 128 }
  TXPlayer = class(TObject)
  public
    FPlayers: TXPlayers; // +4
    FRace: TObject; // +8
    FName: string; // +C
    FFriends: TPersistentObjectList; // +10
    FEnemies: TPersistentObjectList; // +14
    FProgress: TXProgressPartition; // +18
    FControlMode: Byte; // +1C
    FField20: Integer; // +20
    FStateMachine: TXStateMachine; // +24
    FGroupStateMachine: TXStateMachine; // +28
    FGlobalStateMachineEnabled: Boolean; // +2C
    FGroupsEnabled: Boolean; // +2D
    FGroups: TXGroups; // +30
    FStateMachineInterval: Integer; // +34
    FGroupsInterval: Integer; // +38
    FStateMachineAccumulator: Single; // +3C
    FField40: Integer; // +40
    FEnabled: Boolean; // +44
    FStretchGroups: TXStretchGroupCollection; // +48
    FRandSeed: Integer; // +4C
    FFirstCube: Integer; // +50
    FSecondCube: Integer; // +54
    FGlobalBeforeSaveState: string; // +58
    FGlobalAfterLoadState: string; // +5C
    FGroupsBeforeSaveState: string; // +60
    FGroupsAfterLoadState: string; // +64
    FArmies: TXArmies; // +68
    FEnemyArmies: TXArmies; // +6C
    FField70: Boolean; // +70
    FDelayedObjects: TPersistentObjectList; // +74
    FDelayedGroups: TPersistentObjectList; // +78
    FStatic: Boolean; // +7C
    FProgressOnLan: Boolean; // +7D
    FProgressOnEdit: Boolean; // +7E
    FProgressOnce: Boolean; // +7F
    destructor Destroy; override; // @009003DC
    function GetPlayerIndex: Integer; // @008FFF54
    function GetRandomValue: Single; // @008FFF60
    function GetWorld: TXWorld; // @008FFF78
    function GetRaces: TXRaces; // @008FFF84
    function GetProjectMode: TXProjectMode; // @008FFF90
    function GetEnabled: Boolean; // @008FFF9C
    procedure SetPlayerRace(Value: TXRace); // @008FFFC4
    function GetFriendPlayer(Index: Integer): TXPlayer; // @00900024
    function GetEnemyPlayer(Index: Integer): TXPlayer; // @0090004C
    function GetSpacePartition: TXSpacePartition; // @00900074
    function GetDateTimeManager: TXDateTimeManager; // @00900080
    function GetGameObject(Index: Integer): TXGameObject; // @0090008C
    function GetGameObjectByCustomName(Name: string): TXGameObject; // @00900098
    procedure SetControlMode(Value: TXControlMode); // @009000E8
    procedure SetUpdateSection(Value: Boolean); // @009000EC
    procedure SetAutoClearInterval(Value: Integer); // @009000F4
    function GetUpdateSection: Boolean; // @009000FC
    function GetAutoClearSection: Boolean; // @00900104
    function GetAutoClearInterval: Integer; // @0090010C
    procedure SetGlobalStateMachine(Value: TXStateMachine); // @00900114
    procedure SetGroupsStateMachine(Value: TXStateMachine); // @00900128
    procedure SetGlobalStateMachineInterval(Value: Integer); // @0090013C
    procedure SetGroupsStateMachineInterval(Value: Integer); // @00900144
    function GetScenario: TXScenario; // @0090014C
    function GetScenarioProgressMode: TXScenarioProgressMode; // @00900158
    constructor Create(P0: TXPlayers); // @00900164
    procedure DoProgressMainThread(const ProgressTime: TProgressTimes); // @00900488
    procedure DoProgressSecondThread(const ProgressTime: TProgressTimes); // @009004E4
    procedure DoProgress(const ProgressTime: TProgressTimes); // @00900554
    procedure DoProgressDelayExecutes(const ProgressTime: TProgressTimes); // @009005F8
    procedure DoProgressGlobalStateMachine(const ProgressTime: TProgressTimes); // @00900744
    procedure DoProgressGroupsStateMachine(const ProgressTime: TProgressTimes); // @009007CC
    procedure ClearFriendPlayers; // @009007DC
    procedure IncludeFriendPlayer(Value: TXPlayer); // @009007E8
    procedure ExcludeFriendPlayer(Value: TXPlayer); // @00900808
    function CountOfFriendPlayers: Integer; // @00900814
    function IsFriendPlayer(Value: TXPlayer): Boolean; // @0090081C
    procedure ClearEnemyPlayers; // @0090083C
    procedure IncludeEnemyPlayer(Value: TXPlayer); // @00900848
    procedure ExcludeEnemyPlayer(Value: TXPlayer); // @00900868
    function CountOfEnemyPlayers: Integer; // @00900874
    function IsEnemyPlayer(Value: TXPlayer): Boolean; // @0090087C
    function IsNeutralPlayer(Value: TXPlayer): Boolean; // @0090089C
    procedure UpdateGameObject(Actor: TXGameObject); // @009008C8
    procedure AddGameObject(Actor: TXGameObject); // @009008D4
    procedure MoveGameObject(Actor: TXGameObject; NewOwner: TXPlayer); // @009009B4
    procedure RemoveGameObject(Actor: TXGameObject); // @009009D4
    procedure DestroyGameObject(Actor: TXGameObject); // @00900A50
    procedure DestroyGameObjects; // @00900A60
    function CountOfGameObject: Integer; // @00900A90
    function IndexOfGameObject(Actor: TXGameObject): Integer; // @00900A9C
    function AddNewGroup: TXGroup; // @00900AA8
    function RandomFunc: Single; // @00900AC8
    procedure CastCubes2d6; // @00900B18
    procedure SaveToBinFile(const S: string); // @00900B68
    procedure LoadFromBinFile(const S: string); // @00900BB8
    procedure LoadFromBinStream(Stream: TStream); // @00900C18
    procedure SaveToBinStream(Stream: TStream); // @00900F94
    procedure SwitchToState(const Name: string); // @00901308
    procedure ExecuteStateByIndex(Index: Integer); // @00901314
    procedure SwitchToStateByIndex(Index: Integer); // @00901330
    procedure AddDelayGameObject(Actor: TXGameObject; State: Single; Time: Integer); // @0090133C
    procedure RemoveDelayGameObject(Actor: TXGameObject); // @00901374
    procedure AddDelayGroup(Group: TXGroup; State: Single; Time: Integer); // @009013A8
    procedure RemoveDelayGroup(Group: TXGroup); // @009013E0
    procedure MoveTopLayer(Other: TXPlayer); // @00901414
    property PlayerIndex: Integer read GetPlayerIndex; // ?
    property RandomValue: Single read GetRandomValue; // ?
    property World: TXWorld read GetWorld; // ?
    property Races: TXRaces read GetRaces; // ?
    property ProjectMode: TXProjectMode read GetProjectMode; // ?
    property Enabled: Boolean read GetEnabled; // ?
    property FriendPlayer[Index: Integer]: TXPlayer read GetFriendPlayer; // ?
    property EnemyPlayer[Index: Integer]: TXPlayer read GetEnemyPlayer; // ?
    property SpacePartition: TXSpacePartition read GetSpacePartition; // ?
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager; // ?
    property GameObject[Index: Integer]: TXGameObject read GetGameObject; // ?
    property GameObjectByCustomName[Name: string]: TXGameObject read GetGameObjectByCustomName; // ?
    property UpdateSection: Boolean read GetUpdateSection write SetUpdateSection;
    property AutoClearSection: Boolean read GetAutoClearSection; // ?
    property AutoClearInterval: Integer read GetAutoClearInterval write SetAutoClearInterval;
    property Scenario: TXScenario read GetScenario; // ?
    property ScenarioProgressMode: TXScenarioProgressMode read GetScenarioProgressMode; // ?
    property Armies: TXArmies read FArmies write FArmies; // ?
    property ControlMode: Byte read FControlMode write FControlMode; // ?
    property DelayedGroups: TPersistentObjectList read FDelayedGroups write FDelayedGroups; // ?
    property DelayedObjects: TPersistentObjectList read FDelayedObjects write FDelayedObjects; // ?
    property Enemies: TPersistentObjectList read FEnemies write FEnemies; // ?
    property EnemyArmies: TXArmies read FEnemyArmies write FEnemyArmies; // ?
    property F0C: string read FName write FName;
    property F28: TXStateMachine read FGroupStateMachine write FGroupStateMachine;
    property F38: Integer read FGroupsInterval write FGroupsInterval;
    property Field_04: TXPlayers read FPlayers write FPlayers;
    property FirstCube: Integer read FFirstCube write FFirstCube; // ?
    property FOwner: TXPlayers read FPlayers write FPlayers;
    property Friends: TPersistentObjectList read FFriends write FFriends; // ?
    property GlobalAfterLoadState: string read FGlobalAfterLoadState write FGlobalAfterLoadState; // ?
    property GlobalBeforeSaveState: string read FGlobalBeforeSaveState write FGlobalBeforeSaveState; // ?
    property GlobalStateMachineEnabled: Boolean read FGlobalStateMachineEnabled write FGlobalStateMachineEnabled; // ?
    property Groups: TXGroups read FGroups write FGroups; // ?
    property GroupsAfterLoadState: string read FGroupsAfterLoadState write FGroupsAfterLoadState; // ?
    property GroupsBeforeSaveState: string read FGroupsBeforeSaveState write FGroupsBeforeSaveState; // ?
    property GroupsEnabled: Boolean read FGroupsEnabled write FGroupsEnabled; // ?
    property GroupsInterval: Integer read FGroupsInterval write FGroupsInterval; // ?
    property GroupStateMachine: TXStateMachine read FGroupStateMachine write FGroupStateMachine; // ?
    property Name: string read FName write FName; // ?
    property Players: TXPlayers read FPlayers write FPlayers; // ?
    property Progress: TXProgressPartition read FProgress write FProgress; // ?
    property ProgressOnce: Boolean read FProgressOnce write FProgressOnce; // ?
    property ProgressOnEdit: Boolean read FProgressOnEdit write FProgressOnEdit; // ?
    property ProgressOnLan: Boolean read FProgressOnLan write FProgressOnLan; // ?
    property Race: TObject read FRace write FRace; // ?
    property RandSeed: Integer read FRandSeed write FRandSeed; // ?
    property SecondCube: Integer read FSecondCube write FSecondCube; // ?
    property StateMachine: TXStateMachine read FStateMachine write FStateMachine; // ?
    property StateMachineAccumulator: Single read FStateMachineAccumulator write FStateMachineAccumulator; // ?
    property StateMachineInterval: Integer read FStateMachineInterval write FStateMachineInterval; // ?
    property Static: Boolean read FStatic write FStatic; // ?
    property StretchGroups: TXStretchGroupCollection read FStretchGroups write FStretchGroups; // ?
    property PlayerRace: TXRace write SetPlayerRace; // ?
    property GlobalStateMachine: TXStateMachine write SetGlobalStateMachine; // ?
    property GroupsStateMachine: TXStateMachine write SetGroupsStateMachine; // ?
    property GlobalStateMachineInterval: Integer write SetGlobalStateMachineInterval; // ?
    property GroupsStateMachineInterval: Integer write SetGroupsStateMachineInterval; // ?
  end;

  { InstanceSize 44 }
  TXProgressSection = class(TObject)
  public
    FInterval: Integer; // +4
    FAccumulator: Single; // +8
    FWorkCount: Integer; // +C
    FActors: TPersistentObjectList; // +10
    FParent: TXProgressPartition; // +14
    Times: TProgressTimes; // +18
    FCodeObject: TObject; // +28
    destructor Destroy; override; // @008FF680
    function GetGameObject(Index: Integer): TXGameObject; // @008FF4D4
    function GetDateTimeManager: TXDateTimeManager; // @008FF4F0
    function GetProgressMaxDisabled: Boolean; // @008FF4FC
    function GetOnReachedName: string; // @008FF50C
    procedure SetOnReachedName(const Name: string); // @008FF534
    procedure DoOnReachedFunc; // @008FF57C
    constructor Create(AProgressPartition: TXProgressPartition; Index: Integer); // @008FF60C
    procedure DoProgress(const ProgressTime: TProgressTimes); // @008FF6B8
    function Add(Actor: TXGameObject): Integer; // @008FF84C
    function Count: Integer; // @008FF878
    procedure Clear; // @008FF880
    procedure Delete(Index: Integer); // @008FF8A8
    procedure Remove(Actor: TXGameObject); // @008FF8C8
    property GameObject[Index: Integer]: TXGameObject read GetGameObject; // ?
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager; // ?
    property ProgressMaxDisabled: Boolean read GetProgressMaxDisabled; // ?
    property OnReachedName: string read GetOnReachedName write SetOnReachedName;
    property Accumulator: Single read FAccumulator write FAccumulator; // ?
    property Actors: TPersistentObjectList read FActors write FActors; // ?
    property CodeObject: TObject read FCodeObject write FCodeObject; // ?
    property Interval: Integer read FInterval write FInterval; // ?
    property Parent: TXProgressPartition read FParent write FParent; // ?
    property WorkCount: Integer read FWorkCount write FWorkCount; // ?
  end;

  { InstanceSize 36 }
  TXProgressPartition = class(TObject)
  public
    FOwner: TXPlayer; // +4
    FReassigning: Boolean; // +8
    FRefreshEnabled: Boolean; // +9
    FRefreshInterval: Integer; // +C
    FAccumulator: Single; // +10
    FActors: TPersistentObjectList; // +14
    FSections: TPersistentObjectList; // +18
    FSectionNames: TStrings; // +1C
    FSectionLimit: Integer; // +20
    destructor Destroy; override; // @008FFC38
    function GetGameObject(Index: Integer): TXGameObject; // @008FF8E0
    function GetGameObjectByCustomName(Name: string): TXGameObject; // @008FF8FC
    function GetIntervalGameObject(Actor: TXGameObject): Integer; // @008FF99C
    function GetOrAddProgressSectionByInterval(Interval: Integer): TXProgressSection; // @008FF9C4
    function GetOrAddProgressSectionIndexByInterval(Interval: Integer): Integer; // @008FF9E4
    procedure ClearProgressSection; // @008FFA04
    procedure ClearEmptyProgressSection; // @008FFA3C
    procedure RemoveProgressSection(Index: Integer); // @008FFA70
    function GetProgressSection(Index: Integer): TXProgressSection; // @008FFAA0
    function GetProgressSectionByInterval(Interval: Integer): TXProgressSection; // @008FFAC8
    function GetProgressSectionIndexByInterval(Interval: Integer): Integer; // @008FFB10
    function AddProgressSectionByInterval(Interval: Integer): TXProgressSection; // @008FFB54
    function AddProgressSectionIndexByInterval(Interval: Integer): Integer; // @008FFB78
    function CountProgressSections: Integer; // @008FFB9C
    function GetDateTimeManager: TXDateTimeManager; // @008FFBA4
    constructor Create(AOwner: TXPlayer); // @008FFBB0
    procedure DoProgress(const ProgressTime: TProgressTimes); // @008FFC78
    procedure Update(Actor: TXGameObject); // @008FFCF8
    function Add(Actor: TXGameObject): Integer; // @008FFD4C
    function Count: Integer; // @008FFDA4
    function IndexOf(Actor: TXGameObject): Integer; // @008FFDAC
    procedure Delete(Index: Integer); // @008FFDB8
    procedure Remove(Actor: TXGameObject); // @008FFDF0
    procedure StoreReachedFuncNames; // @008FFE0C
    procedure RestoreReachedFuncNames; // @008FFEA0
    property GameObject[Index: Integer]: TXGameObject read GetGameObject; // ?
    property GameObjectByCustomName[Name: string]: TXGameObject read GetGameObjectByCustomName; // ?
    property IntervalGameObject[Actor: TXGameObject]: Integer read GetIntervalGameObject; // ?
    property OrAddProgressSectionByInterval[Interval: Integer]: TXProgressSection read GetOrAddProgressSectionByInterval; // ?
    property OrAddProgressSectionIndexByInterval[Interval: Integer]: Integer read GetOrAddProgressSectionIndexByInterval; // ?
    property ProgressSection[Index: Integer]: TXProgressSection read GetProgressSection; // ?
    property ProgressSectionByInterval[Interval: Integer]: TXProgressSection read GetProgressSectionByInterval; // ?
    property ProgressSectionIndexByInterval[Interval: Integer]: Integer read GetProgressSectionIndexByInterval; // ?
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager; // ?
    property Accumulator: Single read FAccumulator write FAccumulator; // ?
    property Actors: TPersistentObjectList read FActors write FActors; // ?
    property Owner: TXPlayer read FOwner write FOwner; // ?
    property Reassigning: Boolean read FReassigning write FReassigning; // ?
    property RefreshEnabled: Boolean read FRefreshEnabled write FRefreshEnabled; // ?
    property RefreshInterval: Integer read FRefreshInterval write FRefreshInterval; // ?
    property SectionMax: Integer read FSectionLimit write FSectionLimit; // ?
    property SectionNames: TStrings read FSectionNames write FSectionNames; // ?
    property Sections: TPersistentObjectList read FSections write FSections; // ?
  end;

  { InstanceSize 92 }
  TXProgressPlayers = class(TThread)
  public
    FPlayers: TXPlayers; // +40
    Times: TProgressTimes; // +48
    FIndex: Integer; // +58
    destructor Destroy; override; // @00902DEC
    procedure Progress; // @00902C84
    constructor Create(ThePlayers: TXPlayers); // @00902DA4
    property Index: Integer read FIndex write FIndex; // ?
    property Players: TXPlayers read FPlayers write FPlayers; // ?
  end;

var
  cTargetType: array[0..6] of string; // @00A2EBE0

function ProjectModeToString(AProjectMode: TXProjectMode): string; // @008FB7F8

implementation


function ProjectModeToString(AProjectMode: TXProjectMode): string; {@008FB7F8}
begin
end;

procedure TXArmy.SetRectangle(const Value: TXQuadrangle); {@008FB860}
begin
end;

procedure TXArmy.SetDirection(const Value: TAffineVector); {@008FB874}
begin
end;

constructor TXArmy.Create; {@008FB888}
begin
end;

destructor TXArmy.Destroy; {@008FB944}
begin
end;

function TXArmy.CalcPosition: TAffineVector; {@008FB980}
begin
end;

procedure TXArmy.SaveToBinStream(Stream: TStream); {@008FBA58}
begin
end;

procedure TXArmy.LoadFromBinStream(Stream: TStream); {@008FBAE8}
begin
end;

procedure TXArmy.MoveToArmies(Value: TXArmies); {@008FBBFC}
begin
end;

function TXArmies.GetArmy(Index: Integer): TXArmy; {@008FBCE0}
begin
end;

constructor TXArmies.Create; {@008FBD08}
begin
end;

destructor TXArmies.Destroy; {@008FBD70}
begin
end;

procedure TXArmies.SaveToBinStream(Stream: TStream); {@008FBDB0}
begin
end;

procedure TXArmies.LoadFromBinStream(Stream: TStream); {@008FBE10}
begin
end;

procedure TXArmies.SaveToBinFile(const S: string); {@008FBE60}
begin
end;

procedure TXArmies.LoadFromBinFile(const S: string); {@008FBEC0}
begin
end;

function TXArmies.Add: TXArmy; {@008FBF20}
begin
end;

procedure TXArmies.Delete(Index: Integer); {@008FBFA8}
begin
end;

procedure TXArmies.Clear; {@008FC00C}
begin
end;

function TXArmies.Count: Integer; {@008FC018}
begin
end;

function TXArmies.IndexOfName(const Name: string): Integer; {@008FC020}
begin
end;

function TXArmies.GetGroupsCount(Index: Integer): Integer; {@008FC06C}
begin
end;

function TXArmies.GetGroup(Index, GroupIndex: Integer): TXGroup; {@008FC098}
begin
end;

procedure TXArmies.CalcGroupSinArmies; {@008FC0E0}
begin
end;

procedure TXArmies.CalcGroupSinArmy(Index: Integer); {@008FC224}
begin
end;

procedure TXArmies.CalcRectangleSinArmies(Enemy: Boolean); {@008FC8A8}
begin
end;

procedure TXArmies.CalcGroupSinEnemyArmies; {@008FC8D8}
begin
end;

procedure TXArmies.CalcGroupSinEnemyArmy(Index: Integer); {@008FCA40}
begin
end;

procedure TXArmies.CalcRectangleInArmyByDirection(Index: Integer; const Direction: TAffineVector); {@008FD050}
begin
end;

procedure TXArmies.CalcRectangleInArmy(Index: Integer; Enemy: Boolean); {@008FD54C}
begin
end;

procedure TXArmies.CalcDirectionInArmy(Index: Integer; const Average: TAffineVector); {@008FE0A0}
begin
end;

function TXArmies.GetArmyDistanceToPoint(Index: Integer; Value, Value2: Single): Single; {@008FE1B4}
begin
end;

function TXArmies.GetArmyDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; {@008FE21C}
begin
end;

function TXArmies.GetArmyDistanceToEnemyArmy(Index, EnemyIndex: Integer): Single; {@008FE2B0}
begin
end;

procedure TXArmies.GetArmyDistanceAndDirection(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single; var Dir: TAffineVector); {@008FE338}
begin
end;

procedure TXArmies.GetArmyDistanceAndDirectionToEnemyArmy(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector); {@008FE52C}
begin
end;

procedure TXArmies.GetArmyStretchPosDistAndDir(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single; var Dir: TAffineVector); {@008FE71C}
begin
end;

procedure TXArmies.GetArmyStretchPosDistAndDirToEnemyArmy(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector); {@008FE910}
begin
end;

function TXArmies.GetArmyFrontCenterToArmyPositionDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; {@008FEB00}
begin
end;

function TXArmies.GetArmyFrontCenterToEnemyArmyPositionDistance(Index, EnemyIndex: Integer): Single; {@008FEB78}
begin
end;

function TXArmies.GetArmyRelativeQuarter(Other: TXPlayer; Index, OtherIndex: Integer; Fov: Single): TXRelativeQuarter; {@008FEBEC}
begin
end;

function TXArmies.GetArmyRelativeQuarter(Index: Integer; Target: TXGroup; Fov: Single): TXRelativeQuarter; {@008FEDDC}
begin
end;

function TXArmies.GetArmyRelativeQuarterToEnemyArmy(Index, EnemyIndex: Integer; Fov: Single): TXRelativeQuarter; {@008FEF48}
begin
end;

function TXArmies.GetDirectPathToArmy(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean; {@008FF138}
begin
end;

function TXArmies.GetDirectPathToEnemyArmy(Index, EnemyIndex: Integer): Boolean; {@008FF1D0}
begin
end;

procedure TXArmies.SaveCurrentRectangles; {@008FF26C}
begin
end;

function TXArmies.ArmiesMerged: Boolean; {@008FF2B4}
begin
end;

function TXArmies.ArmiesenLarge: Boolean; {@008FF334}
begin
end;

function TXArmies.ArmiesCalcNeeded: Boolean; {@008FF4AC}
begin
end;

function TXProgressSection.GetGameObject(Index: Integer): TXGameObject; {@008FF4D4}
begin
end;

function TXProgressSection.GetDateTimeManager: TXDateTimeManager; {@008FF4F0}
begin
end;

function TXProgressSection.GetProgressMaxDisabled: Boolean; {@008FF4FC}
begin
end;

function TXProgressSection.GetOnReachedName: string; {@008FF50C}
begin
end;

procedure TXProgressSection.SetOnReachedName(const Name: string); {@008FF534}
begin
end;

procedure TXProgressSection.DoOnReachedFunc; {@008FF57C}
begin
end;

constructor TXProgressSection.Create(AProgressPartition: TXProgressPartition; Index: Integer); {@008FF60C}
begin
end;

destructor TXProgressSection.Destroy; {@008FF680}
begin
end;

procedure TXProgressSection.DoProgress(const ProgressTime: TProgressTimes); {@008FF6B8}
begin
end;

function TXProgressSection.Add(Actor: TXGameObject): Integer; {@008FF84C}
begin
end;

function TXProgressSection.Count: Integer; {@008FF878}
begin
end;

procedure TXProgressSection.Clear; {@008FF880}
begin
end;

procedure TXProgressSection.Delete(Index: Integer); {@008FF8A8}
begin
end;

procedure TXProgressSection.Remove(Actor: TXGameObject); {@008FF8C8}
begin
end;

function TXProgressPartition.GetGameObject(Index: Integer): TXGameObject; {@008FF8E0}
begin
end;

function TXProgressPartition.GetGameObjectByCustomName(Name: string): TXGameObject; {@008FF8FC}
begin
end;

function TXProgressPartition.GetIntervalGameObject(Actor: TXGameObject): Integer; {@008FF99C}
begin
end;

function TXProgressPartition.GetOrAddProgressSectionByInterval(Interval: Integer): TXProgressSection; {@008FF9C4}
begin
end;

function TXProgressPartition.GetOrAddProgressSectionIndexByInterval(Interval: Integer): Integer; {@008FF9E4}
begin
end;

procedure TXProgressPartition.ClearProgressSection; {@008FFA04}
begin
end;

procedure TXProgressPartition.ClearEmptyProgressSection; {@008FFA3C}
begin
end;

procedure TXProgressPartition.RemoveProgressSection(Index: Integer); {@008FFA70}
begin
end;

function TXProgressPartition.GetProgressSection(Index: Integer): TXProgressSection; {@008FFAA0}
begin
end;

function TXProgressPartition.GetProgressSectionByInterval(Interval: Integer): TXProgressSection; {@008FFAC8}
begin
end;

function TXProgressPartition.GetProgressSectionIndexByInterval(Interval: Integer): Integer; {@008FFB10}
begin
end;

function TXProgressPartition.AddProgressSectionByInterval(Interval: Integer): TXProgressSection; {@008FFB54}
begin
end;

function TXProgressPartition.AddProgressSectionIndexByInterval(Interval: Integer): Integer; {@008FFB78}
begin
end;

function TXProgressPartition.CountProgressSections: Integer; {@008FFB9C}
begin
end;

function TXProgressPartition.GetDateTimeManager: TXDateTimeManager; {@008FFBA4}
begin
end;

constructor TXProgressPartition.Create(AOwner: TXPlayer); {@008FFBB0}
begin
end;

destructor TXProgressPartition.Destroy; {@008FFC38}
begin
end;

procedure TXProgressPartition.DoProgress(const ProgressTime: TProgressTimes); {@008FFC78}
begin
end;

procedure TXProgressPartition.Update(Actor: TXGameObject); {@008FFCF8}
begin
end;

function TXProgressPartition.Add(Actor: TXGameObject): Integer; {@008FFD4C}
begin
end;

function TXProgressPartition.Count: Integer; {@008FFDA4}
begin
end;

function TXProgressPartition.IndexOf(Actor: TXGameObject): Integer; {@008FFDAC}
begin
end;

procedure TXProgressPartition.Delete(Index: Integer); {@008FFDB8}
begin
end;

procedure TXProgressPartition.Remove(Actor: TXGameObject); {@008FFDF0}
begin
end;

procedure TXProgressPartition.StoreReachedFuncNames; {@008FFE0C}
begin
end;

procedure TXProgressPartition.RestoreReachedFuncNames; {@008FFEA0}
begin
end;

function TXPlayer.GetPlayerIndex: Integer; {@008FFF54}
begin
end;

function TXPlayer.GetRandomValue: Single; {@008FFF60}
begin
end;

function TXPlayer.GetWorld: TXWorld; {@008FFF78}
begin
end;

function TXPlayer.GetRaces: TXRaces; {@008FFF84}
begin
end;

function TXPlayer.GetProjectMode: TXProjectMode; {@008FFF90}
begin
end;

function TXPlayer.GetEnabled: Boolean; {@008FFF9C}
begin
end;

procedure TXPlayer.SetPlayerRace(Value: TXRace); {@008FFFC4}
begin
end;

function TXPlayer.GetFriendPlayer(Index: Integer): TXPlayer; {@00900024}
begin
end;

function TXPlayer.GetEnemyPlayer(Index: Integer): TXPlayer; {@0090004C}
begin
end;

function TXPlayer.GetSpacePartition: TXSpacePartition; {@00900074}
begin
end;

function TXPlayer.GetDateTimeManager: TXDateTimeManager; {@00900080}
begin
end;

function TXPlayer.GetGameObject(Index: Integer): TXGameObject; {@0090008C}
begin
end;

function TXPlayer.GetGameObjectByCustomName(Name: string): TXGameObject; {@00900098}
begin
end;

procedure TXPlayer.SetControlMode(Value: TXControlMode); {@009000E8}
begin
end;

procedure TXPlayer.SetUpdateSection(Value: Boolean); {@009000EC}
begin
end;

procedure TXPlayer.SetAutoClearInterval(Value: Integer); {@009000F4}
begin
end;

function TXPlayer.GetUpdateSection: Boolean; {@009000FC}
begin
end;

function TXPlayer.GetAutoClearSection: Boolean; {@00900104}
begin
end;

function TXPlayer.GetAutoClearInterval: Integer; {@0090010C}
begin
end;

procedure TXPlayer.SetGlobalStateMachine(Value: TXStateMachine); {@00900114}
begin
end;

procedure TXPlayer.SetGroupsStateMachine(Value: TXStateMachine); {@00900128}
begin
end;

procedure TXPlayer.SetGlobalStateMachineInterval(Value: Integer); {@0090013C}
begin
end;

procedure TXPlayer.SetGroupsStateMachineInterval(Value: Integer); {@00900144}
begin
end;

function TXPlayer.GetScenario: TXScenario; {@0090014C}
begin
end;

function TXPlayer.GetScenarioProgressMode: TXScenarioProgressMode; {@00900158}
begin
end;

constructor TXPlayer.Create(P0: TXPlayers); {@00900164}
begin
end;

destructor TXPlayer.Destroy; {@009003DC}
begin
end;

procedure TXPlayer.DoProgressMainThread(const ProgressTime: TProgressTimes); {@00900488}
begin
end;

procedure TXPlayer.DoProgressSecondThread(const ProgressTime: TProgressTimes); {@009004E4}
begin
end;

procedure TXPlayer.DoProgress(const ProgressTime: TProgressTimes); {@00900554}
begin
end;

procedure TXPlayer.DoProgressDelayExecutes(const ProgressTime: TProgressTimes); {@009005F8}
begin
end;

procedure TXPlayer.DoProgressGlobalStateMachine(const ProgressTime: TProgressTimes); {@00900744}
begin
end;

procedure TXPlayer.DoProgressGroupsStateMachine(const ProgressTime: TProgressTimes); {@009007CC}
begin
end;

procedure TXPlayer.ClearFriendPlayers; {@009007DC}
begin
end;

procedure TXPlayer.IncludeFriendPlayer(Value: TXPlayer); {@009007E8}
begin
end;

procedure TXPlayer.ExcludeFriendPlayer(Value: TXPlayer); {@00900808}
begin
end;

function TXPlayer.CountOfFriendPlayers: Integer; {@00900814}
begin
end;

function TXPlayer.IsFriendPlayer(Value: TXPlayer): Boolean; {@0090081C}
begin
end;

procedure TXPlayer.ClearEnemyPlayers; {@0090083C}
begin
end;

procedure TXPlayer.IncludeEnemyPlayer(Value: TXPlayer); {@00900848}
begin
end;

procedure TXPlayer.ExcludeEnemyPlayer(Value: TXPlayer); {@00900868}
begin
end;

function TXPlayer.CountOfEnemyPlayers: Integer; {@00900874}
begin
end;

function TXPlayer.IsEnemyPlayer(Value: TXPlayer): Boolean; {@0090087C}
begin
end;

function TXPlayer.IsNeutralPlayer(Value: TXPlayer): Boolean; {@0090089C}
begin
end;

procedure TXPlayer.UpdateGameObject(Actor: TXGameObject); {@009008C8}
begin
end;

procedure TXPlayer.AddGameObject(Actor: TXGameObject); {@009008D4}
begin
end;

procedure TXPlayer.MoveGameObject(Actor: TXGameObject; NewOwner: TXPlayer); {@009009B4}
begin
end;

procedure TXPlayer.RemoveGameObject(Actor: TXGameObject); {@009009D4}
begin
end;

procedure TXPlayer.DestroyGameObject(Actor: TXGameObject); {@00900A50}
begin
end;

procedure TXPlayer.DestroyGameObjects; {@00900A60}
begin
end;

function TXPlayer.CountOfGameObject: Integer; {@00900A90}
begin
end;

function TXPlayer.IndexOfGameObject(Actor: TXGameObject): Integer; {@00900A9C}
begin
end;

function TXPlayer.AddNewGroup: TXGroup; {@00900AA8}
begin
end;

function TXPlayer.RandomFunc: Single; {@00900AC8}
begin
end;

procedure TXPlayer.CastCubes2d6; {@00900B18}
begin
end;

procedure TXPlayer.SaveToBinFile(const S: string); {@00900B68}
begin
end;

procedure TXPlayer.LoadFromBinFile(const S: string); {@00900BB8}
begin
end;

procedure TXPlayer.LoadFromBinStream(Stream: TStream); {@00900C18}
begin
end;

procedure TXPlayer.SaveToBinStream(Stream: TStream); {@00900F94}
begin
end;

procedure TXPlayer.SwitchToState(const Name: string); {@00901308}
begin
end;

procedure TXPlayer.ExecuteStateByIndex(Index: Integer); {@00901314}
begin
end;

procedure TXPlayer.SwitchToStateByIndex(Index: Integer); {@00901330}
begin
end;

procedure TXPlayer.AddDelayGameObject(Actor: TXGameObject; State: Single; Time: Integer); {@0090133C}
begin
end;

procedure TXPlayer.RemoveDelayGameObject(Actor: TXGameObject); {@00901374}
begin
end;

procedure TXPlayer.AddDelayGroup(Group: TXGroup; State: Single; Time: Integer); {@009013A8}
begin
end;

procedure TXPlayer.RemoveDelayGroup(Group: TXGroup); {@009013E0}
begin
end;

procedure TXPlayer.MoveTopLayer(Other: TXPlayer); {@00901414}
begin
end;

procedure TXPlayers.SetProject(Value: TObject); {@00901524}
begin
end;

function TXPlayers.GetSpacePartition: TXSpacePartition; {@0090153C}
begin
end;

function TXPlayers.GetDateTimeManager: TXDateTimeManager; {@00901554}
begin
end;

function TXPlayers.GetRaces: TXRaces; {@00901560}
begin
end;

function TXPlayers.GetWorld: TXWorld; {@0090156C}
begin
end;

function TXPlayers.GetEnabled: Boolean; {@00901578}
begin
end;

function TXPlayers.GetPlayer(Index: Integer): TXPlayer; {@00901588}
begin
end;

function TXPlayers.GetPlayerByName(Name: string): TXPlayer; {@009015B0}
begin
end;

function TXPlayers.GetGameObject(PlayerName, ObjectName: string): TXGameObject; {@0090163C}
begin
end;

function TXPlayers.FindUniqIdByGameObject(Value: TXGameObject): Integer; {@009016B0}
begin
end;

function TXPlayers.GetGameObjectByUniqID(Index: Integer): TXGameObject; {@009016C8}
begin
end;

function TXPlayers.GetOrCreateProgressPlayersThread: TXProgressPlayers; {@009016E0}
begin
end;

procedure TXPlayers.DestroyProgressPlayersThread; {@00901708}
begin
end;

procedure TXPlayers.SetProgressPlayersThread(Value: Boolean); {@0090175C}
begin
end;

function TXPlayers.GetProgressPlayersThread: Boolean; {@0090176C}
begin
end;

procedure TXPlayers.SetProgressPlayersPriority(Value: TThreadPriority); {@00901790}
begin
end;

constructor TXPlayers.Create(AOwner: TComponent); {@009017A4}
begin
end;

destructor TXPlayers.Destroy; {@00901928}
begin
end;

procedure TXPlayers.DoProgress(const ProgressTime: TProgressTimes); {@00901A08}
begin
end;

procedure TXPlayers.Exchange(Index, Index2: Integer); {@00901AB8}
begin
end;

function TXPlayers.Add: TXPlayer; {@00901ADC}
begin
end;

function TXPlayers.AddFirst: TXPlayer; {@00901B00}
begin
end;

function TXPlayers.Insert(Index: Integer): TXPlayer; {@00901B28}
begin
end;

function TXPlayers.IndexOf(Value: TXPlayer): Integer; {@00901B64}
begin
end;

procedure TXPlayers.Delete(Index: Integer); {@00901B70}
begin
end;

procedure TXPlayers.Remove(Value: TXPlayer); {@00901C3C}
begin
end;

procedure TXPlayers.Clear; {@00901C54}
begin
end;

function TXPlayers.Count: Integer; {@00901C98}
begin
end;

procedure TXPlayers.LoadFromBinStream(Stream: TStream; Value: Boolean); {@00901CA0}
begin
end;

procedure TXPlayers.SaveToBinStream(Stream: TStream); {@00901FC4}
begin
end;

procedure TXPlayers.SaveToBinStream(Stream: TStream; Mode: TXControlMode); {@00902294}
begin
end;

function TXPlayers.GetGameManagerPlayer(Name: string): TXPlayer; {@00902490}
begin
end;

procedure TXPlayers.SetPlayerSTOStrings(List: TStrings; Mode: TXControlMode); {@0090252C}
begin
end;

procedure TXPlayers.SetPlayerSTOStrings(Value: TStrings);
var
  I: Integer;
begin
  if Value <> nil then
  begin
    Value.Clear;
    for I := 0 to Count - 1 do
      Value.Add(GetPlayer(I).FName);
  end;
end;

procedure TXPlayers.ExecuteAfterLoad; {@009025C4}
begin
end;

procedure TXPlayers.ExecuteBeforeSave; {@009027D4}
begin
end;

procedure TXPlayers.AddToTargetInfoList(GameObject: Integer; Kind: Byte; Index, ObjectIndex: Integer; const Name, ObjectName: string); {@00902998}
begin
end;

procedure TXPlayers.SetupTargetInfoList; {@009029F4}
begin
end;

procedure TXPlayers.StoreReachedFuncNames; {@00902B74}
begin
end;

procedure TXPlayers.RestoreReachedFuncNames; {@00902BA4}
begin
end;

procedure TXPlayers.ResetCollideFuncAddress; {@00902BD4}
begin
end;

procedure TXProgressPlayers.Progress; {@00902C84}
begin
end;

constructor TXProgressPlayers.Create(ThePlayers: TXPlayers); {@00902DA4}
begin
end;

destructor TXProgressPlayers.Destroy; {@00902DEC}
begin
end;

end.
