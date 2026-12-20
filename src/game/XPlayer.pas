unit XPlayer;
{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE FAST_UNIT_RESPONSE_WIN64}
  {$ENDIF}
{$ENDIF}
interface
uses Classes, OSWPersistentClasses, OSWGeometry, XMath, XStateMachine, OSWMisc, XStretchBrush, XSpacePartition, XDateTimeManager, dsBase, XRace, XProperty, XScenario, XWorld, XGameObject, XGroup, XTypes;
type
  TXTargetType = (ttGameObject, ttGroup, ttPlayer, ttObjectIndex, ttObjectUID, ttGroupHandle,
    ttPlayerIndex); // @size $01

const
  cTargetType: array[TXTargetType] of AnsiString = ('TXGameObject', 'TXGroup', 'TXPlayer', 'i', 'u', 'g', 'p'); // @addr $8FA584 @indirect $8FC4F0

type
  TXProgressPlayers = class;
  TXArmies = class;
  TXPlayer = class;
  TXProgressPartition = class;

  TXArmy = class(TObject) // @size $A8
  public
    Name: AnsiString; // @offset $04
    Groups: TPersistentObjectList; // @offset $08
    Bounds: TQuad; // @offset $0C
    PreviousBounds: TQuad; // @offset $3C
    Direction: TAffineVector; // @offset $6C
    Center: TAffineVector; // @offset $78
    Front: TAffineVector; // @offset $84
    Rear: TAffineVector; // @offset $90
    StateStack: TXStateMachineStack; // @offset $9C
    Owner: TXArmies; // @offset $A0
    StateName: AnsiString; // @offset $A4
    procedure SetRectangle(const Value: TQuad); // @addr $789BBC
    procedure SetDirection(const Value: TAffineVector); // @addr $789BD0
    constructor Create; // @addr $789BE4
    destructor Destroy; override; // @addr $789CA0
    function CalcPosition: TAffineVector; // @addr $789CDC @ida "void __usercall $name(TXArmy *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure SaveToBinStream(Stream: TStream); // @addr $789DB4
    procedure LoadFromBinStream(Stream: TStream); // @addr $789E44
    procedure MoveToArmies(Value: TXArmies); // @addr $789F58
  end;

  TXArmies = class(TObject) // @size $14
  public
    Items: TPersistentObjectList; // @offset $04
    Player: TXPlayer; // @offset $08
    GroupQueue: TPersistentObjectList; // @offset $0C
    Spacing: Single; // @offset $10
    function GetArmy(Index: Integer): TXArmy; // @addr $78A03C
    constructor Create; // @addr $78A064
    destructor Destroy; override; // @addr $78A0CC
    procedure SaveToBinStream(Stream: TStream); // @addr $78A10C
    procedure LoadFromBinStream(Stream: TStream); // @addr $78A16C
    function Add: TXArmy; // @addr $78A27C
    procedure Delete(Index: Integer); // @addr $78A304
    procedure Clear; // @addr $78A368
    function Count: Integer; // @addr $78A374
    function IndexOfName(const Name: AnsiString): Integer; // @addr $78A37C
    function GetGroupsCount(Index: Integer): Integer; // @addr $78A3C8
    function GetGroup(Index, GroupIndex: Integer): TXGroup; // @addr $78A3F4
    procedure CalcGroupsInArmies; // @addr $78A43C
    procedure CalcGroupsInArmy(ArmyIndex: Integer); // @addr $78A580
    procedure CalcRectanglesInArmies(UseDirection: Boolean); // @addr $78AC04
    procedure CalcGroupsInEnemyArmies; // @addr $78AC34
    procedure CalcGroupsInEnemyArmy(ArmyIndex: Integer); // @addr $78AD9C
    procedure CalcRectangleInArmy(Index: Integer; UseDirection: Boolean); // @addr $78B8A8
    function GetArmyDistanceToPoint(Index: Integer; X, Z: Single): Single; // @addr $78C510
    function GetArmyDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; // @addr $78C578
    function GetArmyFrontCenterToArmyPositionDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single; // @addr $78CE5C
    function GetDirectPathToArmy(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean; // @addr $78D494
    procedure GetArmyDistanceAndDirection(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector); // @addr $78C694
    procedure GetArmyStretchPosDistAndDir(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector); // @addr $78CA78
    function GetArmyDistanceToEnemyArmy(Index: Integer; OtherIndex: Integer): Single; // @addr $78C60C
    function GetArmyFrontCenterToEnemyArmyPositionDistance(Index: Integer; OtherIndex: Integer): Single; // @addr $78CED4
    function GetDirectPathToEnemyArmy(Index: Integer; OtherIndex: Integer): Boolean; // @addr $78D52C
    procedure GetArmyDistanceAndDirectionToEnemyArmy(Index: Integer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector); // @addr $78C888
    procedure GetArmyStretchPosDistAndDirToEnemyArmy(Index: Integer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector); // @addr $78CC6C
    procedure SaveCurrentRectangles; // @addr $78D5C8
    procedure CalcRectangleInArmyByDirection(Index: Integer; const Direction: TAffineVector); // @addr $78B3AC
    procedure CalcDirectionInArmy(Index: Integer; const Direction: TAffineVector); // @addr $78C3FC
    procedure SaveToBinFile(const FileName: AnsiString); // @addr $78A1BC
    function ArmiesEnlarge: Boolean; // @addr $78D690
    procedure LoadFromBinFile(const FileName: AnsiString); // @addr $78A21C
    function GetArmyRelativeQuarter(Other: TXPlayer; Index, OtherIndex: Integer; Angle: Single): TXRelativeQuarter; overload; // @addr $78CF48
    function GetArmyRelativeQuarter(Index: Integer; OtherGroup: TXGroup; Angle: Single): TXRelativeQuarter; overload; // @addr $78D138 @identity GetArmyRelativeQuarterToGroup
    function GetArmyRelativeQuarterToEnemyArmy(Index, OtherIndex: Integer; Angle: Single): TXRelativeQuarter; // @addr $78D2A4
    function ArmiesMerged: Boolean; // @addr $78D610
    function ArmiesCalcNeeded: Boolean; // @addr $78D808
    function Remove(Army: TXArmy): Integer; // @unbound
  end;

  TXTargetInfo = class(TObject) // @size $1C
  public
    FObject: TXGameObject; // @offset $04
    FReferenceKind: TXTargetType; // @offset $08
    FIndex: Integer; // @offset $0C
    FObjectIndex: Integer; // @offset $10
    FPlayerName: AnsiString; // @offset $14
    FObjectName: AnsiString; // @offset $18
  end;

  TXPlayers = class(TOSWCadenceAbleComponent) // @size $B0
  public
    FItems: TPersistentObjectList; // @offset $30
    Project: TObject; // @offset $34
    function GetWorld: TXWorld; // @addr $78F8C8
  public
    FUpdateProgressIntervals: Boolean; // @offset $38
    FProgressSectionAutoClear: Boolean; // @offset $39
    FProgressSectionAutoClearInterval: Integer; // @offset $3C
    FProgressEnabled: Boolean; // @offset $40
    FScenarios: TXScenarioList; // @offset $44
    FStretchLines: TXStretchLogicLinesCollection; // @offset $48
    ClassicDefence: TXFormationLogicBase; // @offset $4C
    ClassicAttack: TXFormationLogicBase; // @offset $50
    DeepDefence: TXFormationLogicBase; // @offset $54
    DeepAttack: TXFormationLogicBase; // @offset $58
    RightFlankDefence: TXFormationLogicBase; // @offset $5C
    RightFlankAttack: TXFormationLogicBase; // @offset $60
    LeftFlankDefence: TXFormationLogicBase; // @offset $64
    LeftFlankAttack: TXFormationLogicBase; // @offset $68
    AntiCover: TXFormationLogicBase; // @offset $6C
    Line: TXFormationLogicBase; // @offset $70
    Point: TXFormationLogicBase; // @offset $74
    PointDot: TXFormationLogicBase; // @offset $78
    FRotate: TXFormationLogicRotate; // @offset $7C
    FInitialArmyDist: Single; // @offset $80
    FDistKoef: Single; // @offset $84
    FPendingTargets: TPersistentObjectList; // @offset $88
    FLastDeltaTime: Double; // @offset $90
    FLastProgressTimes: TProgressTimes; // @offset $98
    FProgressThread: TXProgressPlayers; // @offset $A8
    FProgressMaxDisabled: Boolean; // @offset $AC
    constructor Create(AOwner: TComponent); override; // @addr $78FB00 @slot $2C
    destructor Destroy; override; // @addr $78FC84
    function GetOrCreateProgressPlayersThread: TXProgressPlayers; // @addr $78FA3C
    procedure DestroyProgressPlayersThread; // @addr $78FA64
    function GetProgressPlayersPriority: TThreadPriority; // @addr $78FAD4
    function GetPlayerByName(Playername: AnsiString): TXPlayer; // @addr $78F90C
    function FindUniqIdByGameObject(GameObject: TXGameObject): Integer; // @addr $78FA0C
    function GetGameObjectByUniqID(Uniqueid: Integer): TXGameObject; // @addr $78FA24
    procedure SetProgressPlayersThread(const V: Boolean); // @addr $78FAB8
    function GetProgressPlayersThread: Boolean; // @addr $78FAC8
    procedure Exchange(const Index1, Index2: Integer); // @addr $78FE14
    procedure Clear; // @addr $78FFB0
    function Count: Integer; // @addr $78FFF4
    function GetGameObject(PlayerName, CustomName: AnsiString): TXGameObject; // @addr $78F998
    procedure SetProgressPlayersPriority(const v: TThreadPriority); // @addr $78FAEC
    function GetSpacePartition: TXSpacePartition; // @addr $78F898
    function GetPlayer(Index: Integer): TXPlayer; // @addr $78F8E4
    function IndexOf(Player: TXPlayer): Integer; // @addr $78FEC0
    function GetDateTimeManager: TXDateTimeManager; // @addr $78F8B0
    procedure AddToTargetInfoList(Obj: TXGameObject; Kind: TXTargetType; Index, ObjectIndex: Integer; const PlayerName, ObjectName: AnsiString); // @addr $790CB4
    function GetRaces: TXRaces; // @addr $78F8BC
    function AddFirst: TXPlayer; // @addr $78FE5C
    procedure StoreReachedFuncNames; // @addr $790E90
    procedure RestoreReachedFuncNames; // @addr $790EC0
    function Add: TXPlayer; // @addr $78FE38
    procedure SetupTargetInfoList; // @addr $790D10
    procedure SaveToBinStream(Stream: TStream); overload; // @addr $790320
    procedure LoadFromBinStream(Stream: TStream; PreserveTerrain: Boolean); // @addr $78FFFC
    procedure SetProject(Value: TObject); // @addr $78F880
    function GetEnabled: Boolean; // @addr $78F8D4
    function GetGameManagerPlayer(Name: AnsiString): TXPlayer; // @addr $7907EC
    procedure SetPlayersToStrings(Names: TStrings; Mode: TXControlMode); overload; // @addr $790888
    procedure SaveToBinStream(Stream: TStream; Mode: TXControlMode); overload; // @addr $7905F0 @identity SaveToBinStreamByMode
    procedure ExecuteBeforeSave; // @addr $790AF0
    procedure ExecuteAfterLoad; // @addr $7908E0
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $78FD64 @slot $30
    function Insert(Index: Integer): TXPlayer; // @addr $78FE84
    procedure Delete(Index: Integer); // @addr $78FECC
    procedure ResetCollideFuncAddress; // @addr $790EF0
    procedure Remove(Player: TXPlayer); // @addr $78FF98
    procedure SetPlayer(Index: Integer; Value: TXPlayer); // @unbound
    procedure SetPlayerByName(Name: AnsiString; Value: TXPlayer); // @unbound
    function GetPlayerName(Index: Integer): AnsiString; // @unbound
    procedure SetPlayerName(Index: Integer; const Name: AnsiString); // @unbound
    function FindGameObjectByCustomName(const Name: AnsiString): TXGameObject; // @unbound
    procedure SetUpdateSection(Value: Boolean); // @unbound
    procedure SetAutoClearSection(Value: Boolean); // @unbound
    procedure SetAutoClearInterval(Value: Integer); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    function CountOfPlayers(Mode: TXControlMode): Integer; // @unbound
    procedure SetPlayersToStrings(Names: TStrings); overload; // @unbound
  end;

  TXPlayer = class(TObject) // @size $80
  public
    FOwner: TXPlayers; // @offset $04
    FRace: TXRace; // @offset $08
    FCurrentPlayerName: AnsiString; // @offset $0C
    FAllies: TPersistentObjectList; // @offset $10
    FEnemies: TPersistentObjectList; // @offset $14
    FObjectPartition: TXProgressPartition; // @offset $18
    FControlModeInt: TXControlMode; // @offset $1C
    FProgressCounter: Integer; // @offset $20
    FStateMachine: TXStateMachine; // @offset $24
    FGroupsStateMachine: TXStateMachine; // @offset $28
    FsGlobalStateMachineEnabled: Boolean; // @offset $2C
    FGroupsStateMachineEnabled: Boolean; // @offset $2D
    FGroups: TXGroups; // @offset $30
    FGlobalStateMachineInterval: Integer; // @offset $34
    FGroupsStateMachineInterval: Integer; // @offset $38
    FGlobalStateElapsed: Single; // @offset $3C
    FGroupsStateElapsed: Single; // @offset $40
    FEnabled: Boolean; // @offset $44
    StretchGroups: TXStretchGroupCollection; // @offset $48
    FRandomSeed: Integer; // @offset $4C
    FRandomX: Integer; // @offset $50
    FRandomY: Integer; // @offset $54
    FGlobalBeforeSaveStateName: AnsiString; // @offset $58
    FGlobalAfterLoadStateName: AnsiString; // @offset $5C
    FGroupsBeforeSaveStateName: AnsiString; // @offset $60
    FGroupsAfterLoadStateName: AnsiString; // @offset $64
    Armies: TXArmies; // @offset $68
    OpponentArmies: TXArmies; // @offset $6C
    FScheduleEnabled: Boolean; // @offset $70
    FScheduledObjects: TPersistentObjectList; // @offset $74
    FScheduledGroups: TPersistentObjectList; // @offset $78
    FSkipSave: Boolean; // @offset $7C
    FProgressOnLan: Boolean; // @offset $7D
    FProgressOnEdit: Boolean; // @offset $7E
    FProgressOnce: Boolean; // @offset $7F
    function CountOfFriendPlayers: Integer; // @addr $78EB70
    function CountOfEnemyPlayers: Integer; // @addr $78EBD0
    function GetFriendPlayer(Index: Integer): TXPlayer; // @addr $78E380
    function GetEnemyPlayer(Index: Integer): TXPlayer; // @addr $78E3A8
    function IsFriendPlayer(Other: TXPlayer): Boolean; // @addr $78EB78
    function IsEnemyPlayer(Other: TXPlayer): Boolean; // @addr $78EBD8
    procedure RemoveGameObject(GameObject: TXGameObject); overload; // @addr $78ED30
    procedure ClearFriendPlayers; // @addr $78EB38
    procedure IncludeFriendPlayer(Other: TXPlayer); // @addr $78EB44
    procedure ExcludeFriendPlayer(Other: TXPlayer); // @addr $78EB64
    procedure ClearEnemyPlayers; // @addr $78EB98
    procedure IncludeEnemyPlayer(Other: TXPlayer); // @addr $78EBA4
    procedure ExcludeEnemyPlayer(Other: TXPlayer); // @addr $78EBC4
    function IsNeutralPlayer(Other: TXPlayer): Boolean; // @addr $78EBF8
    function GetRandomValue: Single; // @addr $78E2BC
    function RandomFunc: Single; // @addr $78EE24
    procedure SetAutoClearSection(Val: Boolean); // @addr $78E450
    procedure SetAutoClearInterval(Val: Integer); // @addr $78E458
    function GetAutoClearInterval: Integer; // @addr $78E468
    procedure DestroyGameObjects; // @addr $78EDBC
    procedure SwitchToState(const State: AnsiString); // @addr $78F664
    procedure SetControlMode(controlmode: TXControlMode); // @addr $78E444
    function GetSpacePartition: TXSpacePartition; // @addr $78E3D0
    function GetGameObjectByCustomName(Name: AnsiString): TXGameObject; // @addr $78E3F4
    procedure AddDelayGroup(Group: TXGroup; Delay: Single; State: Integer); // @addr $78F704
    function GetGameObject(Index: Integer): TXGameObject; // @addr $78E3E8
    function AddNewGroup: TXGroup; // @addr $78EE04
    function CountOfGameObject: Integer; // @addr $78EDEC
    function GetPlayerIndex: Integer; // @addr $78E2B0
    function IndexOfGameObject(Obj: TXGameObject): Integer; // @addr $78EDF8
    function GetDateTimeManager: TXDateTimeManager; // @addr $78E3DC
    procedure SetUpdateSection(Value: Boolean); // @addr $78E448
    function GetAutoClearSection: Boolean; // @addr $78E460
    procedure DestroyGameObject(Obj: TXGameObject); overload; // @addr $78EDAC
    procedure AddDelayGameObject(Obj: TXGameObject; Delay: Single; State: Integer); // @addr $78F698
    procedure CastCubes2d6; // @addr $78EE74
    procedure UpdateGameObject(Obj: TXGameObject); // @addr $78EC24
    procedure MoveGameObject(Obj: TXGameObject; NewPlayer: TXPlayer); overload; // @addr $78ED10
    procedure AddGameObject(Obj: TXGameObject); // @addr $78EC30
    function GetProjectMode: TXProjectMode; // @addr $78E2EC
    function GetWorld: TXWorld; // @addr $78E2D4
    function GetRaces: TXRaces; // @addr $78E2E0
    procedure SetGlobalStateMachine(Value: TXStateMachine); // @addr $78E470
    procedure SetGroupsStateMachine(Value: TXStateMachine); // @addr $78E484
    procedure SetGlobalStateMachineInterval(Value: Integer); // @addr $78E498
    procedure SetGroupsStateMachineInterval(Value: Integer); // @addr $78E4A0
    procedure SetPlayerRace(Value: TXRace); // @addr $78E320
    function AddNewGameObject(const RaceName, ObjectName: AnsiString; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject; // @addr $78EC3C @ida "void *__userpurge $name@<eax>(void *Self@<eax>, char *RaceName@<edx>, char *ObjectName@<ecx>, void *Decal@<^0>, void *AutoChildren@<^4>, void *Dispersition@<^8>, void *DirectionUp@<^12>, void *Scale@<^16>, void *Material@<^20>, void *Actor@<^24>, const float *Position@<^28>);"
    procedure SaveToBinStream(Stream: TStream); // @addr $78F2F0
    procedure LoadFromBinStream(Stream: TStream); // @addr $78EF74
    constructor Create(AOwner: TXPlayers); // @addr $78E4C0
    destructor Destroy; override; // @addr $78E738
    function GetEnabled: Boolean; // @addr $78E2F8
    function GetScenario: TXScenario; // @addr $78E4A8
    function GetScenarioProgressMode: TXScenarioProgressMode; // @addr $78E4B4
    procedure SwitchToStateByIndex(Index: Integer); // @addr $78F68C
    procedure ExecuteStateByIndex(Index: Integer); // @addr $78F670
    procedure RemoveDelayGameObject(Obj: TXGameObject); // @addr $78F6D0
    procedure RemoveDelayGroup(Group: TXGroup); // @addr $78F73C
    procedure DoProgressDelayExecutes(const Times: TProgressTimes); // @addr $78E954
    procedure DoProgressGlobalStateMachine(const Times: TProgressTimes); // @addr $78EAA0
    procedure DoProgressGroupsStateMachine(const Times: TProgressTimes); // @addr $78EB28
    procedure DoProgressMainThread(const Times: TProgressTimes); // @addr $78E7E4
    procedure DoProgressSecondThread(const Times: TProgressTimes); // @addr $78E840
    procedure DoProgress(const Times: TProgressTimes); // @addr $78E8B0
    procedure MoveToPlayer(Other: TXPlayer); // @addr $78F770
    procedure LoadFromBinFile(const FileName: AnsiString); // @addr $78EF14
    procedure SaveToBinFile(const FileName: AnsiString); // @addr $78EEC4
    function GetUpdateSection: Boolean; // @unbound
    function GetScenarioList: TXScenarioList; // @unbound
    procedure Assign(Source: TXPlayer); // @unbound
    function AddNewGameObjectLODActorRequest(const RaceName, ObjectName: AnsiString; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject; // @unbound
    procedure MoveGameObject(Index: Integer; NewPlayer: TXPlayer); overload; // @unbound
    procedure MoveGameObject(const Name: AnsiString; NewPlayer: TXPlayer); overload; // @unbound
    procedure RemoveGameObject(Index: Integer); overload; // @unbound
    procedure RemoveGameObject(const Name: AnsiString); overload; // @unbound
    procedure DestroyGameObject(Index: Integer); overload; // @unbound
    procedure DestroyGameObject(const Name: AnsiString); overload; // @unbound
    procedure RemoveGameObjects; // @unbound
    procedure MoveGroup(Group: TXGroup; NewPlayer: TXPlayer); // @unbound
    procedure ExecuteState(const Name: AnsiString); // @unbound
  end;

  TXProgressSection = class(TObject) // @size $2C
  public
    FInterval: Integer; // @offset $04
    FElapsed: Single; // @offset $08
    FRemaining: Integer; // @offset $0C
    FObjects: TPersistentObjectList; // @offset $10
    FOwner: TXProgressPartition; // @offset $14
    FProgressTimes: TProgressTimes; // @offset $18
    FOnReached: TDSFunction; // @offset $28
    function GetDateTimeManager: TXDateTimeManager; // @addr $78D84C
    function GetProgressMaxDisabled: Boolean; // @addr $78D858
    function GetOnReachedName: AnsiString; // @addr $78D868
    procedure SetOnReachedName(const Name: AnsiString); // @addr $78D890
    procedure DoOnReachedFunc; // @addr $78D8D8
    constructor Create(AOwner: TXProgressPartition; Interval: Integer); // @addr $78D968
    destructor Destroy; override; // @addr $78D9DC
    function Add(Obj: TXGameObject): Integer; // @addr $78DBA8
    function Count: Integer; // @addr $78DBD4
    procedure Clear; // @addr $78DBDC
    procedure Delete(Index: Integer); // @addr $78DC04
    procedure Remove(Obj: TXGameObject); // @addr $78DC24
    procedure DoProgress(const Times: TProgressTimes); // @addr $78DA14
    function GetGameObject(Index: Integer): TXGameObject; // @addr $78D830
    function GetGameObjectByCustomName(Name: AnsiString): TXGameObject; // @unbound
    function GetUpdateSection: Boolean; // @unbound
    procedure Assign(Source: TXProgressSection); // @unbound
    function IndexOf(Obj: TXGameObject): Integer; // @unbound
  end;

  TXProgressPartition = class(TObject) // @size $24
  public
    FOwner: TXPlayer; // @offset $04
    FUpdateIntervals: Boolean; // @offset $08
    FAutoClear: Boolean; // @offset $09
    FAutoClearInterval: Integer; // @offset $0C
    FAutoClearTime: Single; // @offset $10
    FObjects: TPersistentObjectList; // @offset $14
    FSections: TPersistentObjectList; // @offset $18
    FSavedCallbacks: TStringList; // @offset $1C
    FSectionMax: Integer; // @offset $20
    function GetGameObjectByCustomName(Name: AnsiString): TXGameObject; // @addr $78DC58
    function IndexOf(Obj: TXGameObject): Integer; // @addr $78E108
    function GetGameObject(Index: Integer): TXGameObject; // @addr $78DC3C
    function GetIntervalGameObject(Obj: TXGameObject): Integer; // @addr $78DCF8
    function GetOrAddProgressSectionByInterval(Interval: Integer): TXProgressSection; // @addr $78DD20
    function GetOrAddProgressSectionIndexByInterval(Interval: Integer): Integer; // @addr $78DD40
    procedure ClearProgressSection; // @addr $78DD60
    procedure ClearEmptyProgressSection; // @addr $78DD98
    procedure RemoveProgressSection(Index: Integer); // @addr $78DDCC
    function GetProgressSection(Index: Integer): TXProgressSection; // @addr $78DDFC
    function GetProgressSectionByInterval(Interval: Integer): TXProgressSection; // @addr $78DE24
    function GetProgressSectionIndexByInterval(Interval: Integer): Integer; // @addr $78DE6C
    function AddProgressSectionByInterval(Interval: Integer): TXProgressSection; // @addr $78DEB0
    function AddProgressSectionIndexByInterval(Interval: Integer): Integer; // @addr $78DED4
    function CountProgressSections: Integer; // @addr $78DEF8
    function GetDateTimeManager: TXDateTimeManager; // @addr $78DF00
    constructor Create(AOwner: TXPlayer); // @addr $78DF0C
    destructor Destroy; override; // @addr $78DF94
    procedure DoProgress(const Times: TProgressTimes); // @addr $78DFD4
    procedure Update(Obj: TXGameObject); // @addr $78E054
    function Add(Obj: TXGameObject): Integer; // @addr $78E0A8
    function Count: Integer; // @addr $78E100
    procedure Delete(Index: Integer); // @addr $78E114
    procedure Remove(Obj: TXGameObject); // @addr $78E14C
    procedure StoreReachedFuncNames; // @addr $78E168
    procedure RestoreReachedFuncNames; // @addr $78E1FC
    procedure SetGameObject(Index: Integer; Obj: TXGameObject); // @unbound
    procedure SetGameObjectByCustomName(Name: AnsiString; Obj: TXGameObject); // @unbound
    procedure RemoveProgressSectionByInterval(Interval: Integer); // @unbound
    procedure Assign(Source: TXProgressPartition); // @unbound
    function IndexOfByCustomName(const Name: AnsiString): Integer; // @unbound
    procedure Clear; // @unbound
  end;

  TXProgressPlayers = class(TThread) // @size $5C
  public
    FPlayers: TXPlayers; // @offset $40
    FTimes: TProgressTimes; // @offset $48
    FPlayerIndex: Integer; // @offset $58
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    FWakeEvent: THandle;
    {$ENDIF}
    constructor Create(APlayers: TXPlayers); reintroduce; // @addr $7910C0
    destructor Destroy; override; // @addr $791108
    procedure Execute; override; // @addr $791014 @slot $04
    procedure Progress; // @addr $790FA0
  end;

var
  gProgressSectionMax: Integer = 1000; // @addr $8FA5A0

function ProjectModeToString(Mode: TXProjectMode): AnsiString; // @addr $789B54

function StringToProjectMode(const Name: AnsiString): TXProjectMode; // @unbound

{$IFDEF FAST_UNIT_RESPONSE_WIN64}
procedure SpacePartitionProgressObjectsMT(SpacePart: TXSpacePartition; Objs: PPointerObjectList; ObjCount: Integer; const Times: TProgressTimes);
{$ENDIF}

implementation

uses XLan, XPath, XManager, XMisc, SysUtils, XProject, XDMScript, XObjectCollection, {$IFNDEF LINUX}Windows, {$ENDIF}OSWApplicationFileIO{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF}{$IFDEF FAST_UNIT_RESPONSE_WIN64}, OSWScene, XTrackPoint, XTerrain, XPortSettings, XBatchRenderer, XScriptPerfTelemetry{$ENDIF};

{ @routine $789B54 ProjectModeToString }
function ProjectModeToString(Mode: TXProjectMode): AnsiString;
begin
  case Mode of
    pmEdit: Result := 'pmEdit';
    pmRun: Result := 'pmRun';
  else
    Result := 'pmNone';
  end;
end;
{ @end $789B54 }

function StringToProjectMode(const Name: AnsiString): TXProjectMode;
begin
  if SameText(Name, 'pmEdit') then Result := pmEdit
  else if SameText(Name, 'pmRun') then Result := pmRun
  else Result := pmNone;
end;

{ @routine $789BBC TXArmy_SetRectangle }
procedure TXArmy.SetRectangle(const Value: TQuad);
begin
  Bounds := Value;
end;
{ @end $789BBC }

{ @routine $789BD0 TXArmy_SetDirection }
procedure TXArmy.SetDirection(const Value: TAffineVector);
begin
  Direction := Value;
end;
{ @end $789BD0 }

{ @routine $789BE4 TXArmy_Create }
constructor TXArmy.Create;
var I: Integer;
begin
  inherited Create;
  Owner := nil;
  Name := '';
  Groups := TPersistentObjectList.Create;
  Groups.ReleaseStorageOnClear := False;
  StateStack := TXStateMachineStack.Create;
  StateName := '';
  for I := 0 to 3 do
  begin
    SetVector(Bounds[I], 0, 0, 0);
    SetVector(PreviousBounds[I], 0, 0, 0);
  end;
  SetVector(Direction, 0, 0, 1);
end;
{ @end $789BE4 }

{ @routine $789CA0 TXArmy_Destroy }
destructor TXArmy.Destroy;
begin
  {$IFDEF CPUX86_64}
  ScriptUnregisterObj(Self);
  {$ENDIF}
  Groups.Destroy;
  StateStack.Destroy;
  inherited Destroy;
end;
{ @end $789CA0 }

{ @routine $789CDC TXArmy_CalcPosition }
function TXArmy.CalcPosition: TAffineVector;
var I: Integer;
  Group: TXGroup;
begin
  Center := NullVector;
  for I := 0 to Groups.Count - 1 do
  begin
    Group := TXGroup(Groups.List^[I]);
    Group.FastCalcCentralPosition;
    AddVector(Center, Group.GetCenterFirstRow);
  end;
  Center[1] := 0;
  if Groups.Count > 0 then ScaleVector(Center, 1 / Groups.Count);
  if VectorEqualsEpsilon(Center, NullVector) then Center := XVector;
  Result := Center;
end;
{ @end $789CDC }

{ @routine $789DB4 TXArmy_SaveToBinStream }
procedure TXArmy.SaveToBinStream(Stream: TStream);
var I, Count: Integer;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, Name);
    Count := Groups.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
      SaveStrStream(Stream, TXGroup(Groups[I]).GroupName);
    StateStack.SaveToBinStream(Stream, nil);
    Stream.Write(Bounds, SizeOf(Bounds));
    Stream.Write(Direction, SizeOf(Direction));
    FillStreamZeroBytes(Stream, 8);
  end;
end;
{ @end $789DB4 }

{ @routine $789E44 TXArmy_LoadFromBinStream }
procedure TXArmy.LoadFromBinStream(Stream: TStream);
var I, Count: Integer;
  GroupName: AnsiString;
  Group: TXGroup;
begin
  if Stream <> nil then
  begin
    Name := LoadStrStream(Stream);
    Stream.Read(Count, SizeOf(Count));
    Groups.Clear;
    for I := 0 to Count - 1 do
    begin
      GroupName := LoadStrStream(Stream);
      Group := Owner.Player.FGroups.GetGroupByName(GroupName);
      if Group <> nil then
      begin
        Groups.Add(Group);
        Group.ArmyIndex := Owner.Items.IndexOf(Self);
      end;
    end;
    StateStack.LoadFromBinStream(Stream, nil);
    Stream.Read(Bounds, SizeOf(Bounds));
    Stream.Read(Direction, SizeOf(Direction));
    Stream.Seek(Int64(8), soCurrent);
  end;
end;
{ @end $789E44 }

{ @routine $789F58 TXArmy_MoveToArmies }
procedure TXArmy.MoveToArmies(Value: TXArmies);
var I, J: Integer;
begin
  if (Owner = Value) or (Value = nil) then Exit;
  if Owner <> nil then
  begin
    Owner.Items.Remove(Self);
    for I := 0 to Owner.Count - 1 do
      for J := 0 to Owner.GetArmy(I).Groups.Count - 1 do
        TXGroup(Owner.GetArmy(I).Groups[J]).ArmyIndex := I;
  end;
  Value.Items.Add(Self);
  Owner := Value;
  for I := 0 to Groups.Count - 1 do
    TXGroup(Groups[I]).ArmyIndex := Owner.Count - 1;
end;
{ @end $789F58 }

{ @routine $78A03C TXArmies_GetArmy }
function TXArmies.GetArmy(Index: Integer): TXArmy;
begin
  if (Index >= 0) and (Index < Count) then Result := TXArmy(Items.List^[Index])
  else Result := nil;
end;
{ @end $78A03C }

{ @routine $78A064 TXArmies_Create }
constructor TXArmies.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
  Items.ReleaseStorageOnClear := False;
  GroupQueue := TPersistentObjectList.Create;
  GroupQueue.ReleaseStorageOnClear := False;
  Spacing := 1.5;
end;
{ @end $78A064 }

{ @routine $78A0CC TXArmies_Destroy }
destructor TXArmies.Destroy;
begin
  Clear;
  Items.Destroy;
  GroupQueue.Destroy;
  inherited Destroy;
end;
{ @end $78A0CC }

{ @routine $78A10C TXArmies_SaveToBinStream }
procedure TXArmies.SaveToBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do GetArmy(I).SaveToBinStream(Stream);
    FillStreamZeroBytes(Stream, 8);
  end;
end;
{ @end $78A10C }

{ @routine $78A16C TXArmies_LoadFromBinStream }
procedure TXArmies.LoadFromBinStream(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    Clear;
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do Add.LoadFromBinStream(Stream);
    Stream.Seek(Int64(8), soCurrent);
  end;
end;
{ @end $78A16C }

{ @routine $78A1BC TXArmies_SaveToBinFile }
procedure TXArmies.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $78A1BC }

{ @routine $78A21C TXArmies_LoadFromBinFile }
procedure TXArmies.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $78A21C }

{ @routine $78A27C TXArmies_Add }
function TXArmies.Add: TXArmy;
begin
  Result := TXArmy.Create;
  Items.Add(Result);
  Result.Owner := Self;
  Result.Name := 'army' + IntToStr(Count);
end;
{ @end $78A27C }

{ @routine $78A304 TXArmies_Delete }
procedure TXArmies.Delete(Index: Integer);
var I, J: Integer;
begin
  Items.DeleteAndFree(Index);
  for I := 0 to Count - 1 do
    for J := 0 to GetArmy(I).Groups.Count - 1 do
      TXGroup(GetArmy(I).Groups[J]).ArmyIndex := I;
end;
{ @end $78A304 }

function TXArmies.Remove(Army: TXArmy): Integer;
begin
  Items.RemoveAndFree(Army); // The shipped routine leaves its own result unassigned.
end;

{ @routine $78A368 TXArmies_Clear }
procedure TXArmies.Clear;
begin
  Items.Clean;
end;
{ @end $78A368 }

{ @routine $78A374 TXArmies_Count }
function TXArmies.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $78A374 }

{ @routine $78A37C TXArmies_IndexOfName }
function TXArmies.IndexOfName(const Name: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetArmy(I).Name, Name) then
    begin
      Result := I;
      Exit;
    end;
end;
{ @end $78A37C }

{ @routine $78A3C8 TXArmies_GetGroupsCount }
function TXArmies.GetGroupsCount(Index: Integer): Integer;
begin
  if (Index >= 0) and (Index < Count) then Result := GetArmy(Index).Groups.Count
  else Result := 0;
end;
{ @end $78A3C8 }

{ @routine $78A3F4 TXArmies_GetGroup }
function TXArmies.GetGroup(Index, GroupIndex: Integer): TXGroup;
begin
  if (Index >= 0) and (Index < Count) and (GroupIndex >= 0) and
     (GroupIndex < GetArmy(Index).Groups.Count) then
    Result := TXGroup(GetArmy(Index).Groups.List^[GroupIndex])
  else Result := nil;
end;
{ @end $78A3F4 }

{ @routine $78A43C TXArmies_CalcGroupsInArmies }
procedure TXArmies.CalcGroupsInArmies;
var
  Group: TXGroup;
  Index: Integer;
  Pending: Boolean;
begin
  GroupQueue.Clear;
  Clear;
  for Index := 0 to Player.FGroups.Count - 1 do
  begin
    Group := Player.FGroups.GetItems(Index);
    if Group.GetCountGameObjects > 0 then Group.FastCalcCentralPosition;
    Group.FTag := -1;
    Group.ArmyIndex := -1;
    Group.CalcFriendGroupData(3.4e38);
  end;
  for Index := 0 to Player.FGroups.Count - 1 do
    if (Player.FGroups.GetItems(Index).GetCountGameObjects = 0) or
       (Player.FGroups.GetItems(Index).TagControl = 8) then
      Player.FGroups.GetItems(Index).FTag := -2;
  Pending := True;
  while Pending do
  begin
    Add;
    CalcGroupsInArmy(Count - 1);
    Pending := False;
    for Index := 0 to Player.FGroups.Count - 1 do
      if Player.FGroups.GetItems(Index).GetCountGameObjects > 0 then
        if Player.FGroups.GetItems(Index).FTag > -2 then
        begin
          Pending := True;
          Break;
        end;
  end;
end;
{ @end $78A43C }

{ @routine $78A580 TXArmies_CalcGroupsInArmy }
procedure TXArmies.CalcGroupsInArmy(ArmyIndex: Integer);
var
  Index, OtherIndex: Integer;
  // Both army scans leave these four bytes before the three distance locals.
  UnreferencedFrameBytes: packed array[0..3] of Byte;
  MaxDistance, InitialDistance, DistanceFactor: Single;
  Group, Candidate: TXGroup;
  Pending, HasUnchecked, DistanceChanged: Boolean;
  Army: TXArmy;
  CandidateIndex: Integer;
  DiscardedValue: LongWord;
begin
  InitialDistance := Player.FOwner.FInitialArmyDist;
  DistanceFactor := Player.FOwner.FDistKoef;
  DiscardedValue := 0; // ECX is cleared before GetArmy replaces it.
  Army := GetArmy(ArmyIndex);
  Pending := True;
  for Index := 0 to Player.FGroups.Count - 1 do
    if (Player.FGroups.GetItems(Index).GetCountGameObjects > 0) and
       (Player.FGroups.GetItems(Index).FTag = -1) then
    begin
      Player.FGroups.GetItems(Index).FTag := 0;
      Break;
    end;
  while Pending do
  begin
    GroupQueue.Clear;
    Group := nil;
    for Index := 0 to Player.FGroups.Count - 1 do
      if (Player.FGroups.GetItems(Index).GetCountGameObjects > 0) and
         (Player.FGroups.GetItems(Index).FTag = 0) then
      begin
        GroupQueue.Add(Player.FGroups.GetItems(Index));
        Group := Player.FGroups.GetItems(Index);
        Break;
      end;
    if (Group = nil) or (GroupQueue.Count = 0) then Break;
    MaxDistance := InitialDistance;
    for Index := 0 to Group.CountOfFriendGroup - 1 do
    begin
      Candidate := Group.GetFriendGroupHandle(Index);
      if Candidate.FTag = -1 then
        if Group.GetFriendGroupDist(Index) < MaxDistance then
        begin
          Candidate.FTag := 0;
          GroupQueue.Add(Candidate);
        end;
    end;
    Group.FTag := 1;
    for Index := 0 to GroupQueue.Count - 1 do
      for OtherIndex := 0 to Index - 1 do
        if TXGroup(GroupQueue.Get(Index)).GetFastDistance(TXGroup(GroupQueue.Get(OtherIndex))) * DistanceFactor > MaxDistance then
          MaxDistance := TXGroup(GroupQueue.Get(Index)).GetFastDistance(TXGroup(GroupQueue.Get(OtherIndex))) * DistanceFactor;
    HasUnchecked := False;
    for Index := 0 to GroupQueue.Count - 1 do
      if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
      begin
        HasUnchecked := True;
        Break;
      end;
    while HasUnchecked do
    begin
      for Index := 0 to GroupQueue.Count - 1 do
        if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
        begin
          Group := TXGroup(GroupQueue.Get(Index));
          DistanceChanged := False;
          for OtherIndex := 0 to Group.CountOfFriendGroup - 1 do
          begin
            Candidate := Group.GetFriendGroupHandle(OtherIndex);
            if Candidate.FTag = -1 then
              if Group.GetFriendGroupDist(OtherIndex) < MaxDistance then
              begin
                for CandidateIndex := 0 to GroupQueue.Count - 1 do
                  if Candidate.GetFastDistance(TXGroup(GroupQueue.Get(CandidateIndex))) * DistanceFactor > MaxDistance then
                  begin
                    MaxDistance := Candidate.GetFastDistance(TXGroup(GroupQueue.Get(CandidateIndex))) * DistanceFactor;
                    DistanceChanged := True;
                  end;
                GroupQueue.Add(Candidate);
                Candidate.FTag := 0;
              end;
          end;
          Group.FTag := 1;
          if DistanceChanged then
            for OtherIndex := 0 to GroupQueue.Count - 1 do
            begin
              Candidate := TXGroup(GroupQueue.Get(OtherIndex));
              if Candidate.FTag = 1 then
                for CandidateIndex := 0 to Player.FGroups.Count - 1 do
                  if Player.FGroups.GetItems(CandidateIndex).FTag = -1 then
                    if Candidate.GetFastDistance(Player.FGroups.GetItems(CandidateIndex)) < MaxDistance then
                    begin
                      Player.FGroups.GetItems(CandidateIndex).FTag := 0;
                      GroupQueue.Add(Player.FGroups.GetItems(CandidateIndex));
                      if Candidate.GetFastDistance(Player.FGroups.GetItems(CandidateIndex)) * DistanceFactor > MaxDistance then
                      begin
                        MaxDistance := Candidate.GetFastDistance(Player.FGroups.GetItems(CandidateIndex)) * DistanceFactor;
                        DistanceChanged := True;
                      end;
                    end;
            end;
        end;
      HasUnchecked := False;
      for Index := 0 to GroupQueue.Count - 1 do
        if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
        begin
          HasUnchecked := True;
          Break;
        end;
    end;
    if Army.Groups.Count < GroupQueue.Count then
    begin
      Army.Groups.Clear;
      for Index := 0 to GroupQueue.Count - 1 do
        Army.Groups.Add(GroupQueue.Get(Index));
    end;
    Pending := False;
    for Index := 0 to Player.FGroups.Count - 1 do
      if Player.FGroups.GetItems(Index).FTag = 0 then
      begin
        Pending := True;
        Break;
      end;
  end;
  GroupQueue.Clear;
  for Index := 0 to Player.FGroups.Count - 1 do
    if Army.Groups.IndexOf(Player.FGroups.GetItems(Index)) > -1 then
    begin
      Player.FGroups.GetItems(Index).FTag := -2;
      Player.FGroups.GetItems(Index).ArmyIndex := ArmyIndex;
    end;
end;
{ @end $78A580 }

{ @routine $78AC04 TXArmies_CalcRectanglesInArmies }
procedure TXArmies.CalcRectanglesInArmies(UseDirection: Boolean);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    CalcRectangleInArmy(I, UseDirection);
end;
{ @end $78AC04 }

{ @routine $78AC34 TXArmies_CalcGroupsInEnemyArmies }
procedure TXArmies.CalcGroupsInEnemyArmies;
var
  Reference, Group: TXGroup;
  Index: Integer;
  Pending: Boolean;
begin
  GroupQueue.Clear;
  Clear;
  Reference := nil;
  if Player.FGroups.Count > 0 then Reference := Player.FGroups.GetItems(0);
  if Reference = nil then Exit;
  Reference.CalcEnemyGroupData(3.4e38);
  for Index := 0 to Reference.CountOfEnemyGroup - 1 do
  begin
    Group := Reference.GetEnemyGroupHandle(Index);
    if Group.GetCountGameObjects > 0 then Group.FastCalcCentralPosition;
    Group.FTag := -1;
    Group.CalcFriendGroupData(3.4e38);
  end;
  for Index := 0 to Reference.CountOfEnemyGroup - 1 do
    if (Reference.GetEnemyGroupHandle(Index).GetCountGameObjects = 0) or
       (Reference.GetEnemyGroupHandle(Index).TagControl = 8) then
      Reference.GetEnemyGroupHandle(Index).FTag := -2;
  if Reference.CountOfEnemyGroup > 0 then
  begin
    Pending := True;
    while Pending do
    begin
      Add;
      CalcGroupsInEnemyArmy(Count - 1);
      Pending := False;
      for Index := 0 to Reference.CountOfEnemyGroup - 1 do
        if Reference.GetEnemyGroupHandle(Index).GetCountGameObjects > 0 then
          if Reference.GetEnemyGroupHandle(Index).FTag > -2 then
          begin
            Pending := True;
            Break;
          end;
    end;
  end;
end;
{ @end $78AC34 }

{ @routine $78AD9C TXArmies_CalcGroupsInEnemyArmy }
procedure TXArmies.CalcGroupsInEnemyArmy(ArmyIndex: Integer);
var
  Index, OtherIndex: Integer;
  UnreferencedFrameBytes: packed array[0..3] of Byte;
  MaxDistance, InitialDistance, DistanceFactor: Single;
  Group, Reference, Candidate: TXGroup;
  Pending, HasUnchecked, DistanceChanged: Boolean;
  Army: TXArmy;
  CandidateIndex: Integer;
  DiscardedValue: LongWord;
begin
  InitialDistance := Player.FOwner.FInitialArmyDist;
  DistanceFactor := Player.FOwner.FDistKoef;
  DiscardedValue := 0; // ECX is cleared before GetArmy replaces it.
  Army := GetArmy(ArmyIndex);
  Reference := nil;
  if Player.FGroups.Count > 0 then Reference := Player.FGroups.GetItems(0);
  if Reference = nil then Exit;
  Pending := True;
  for Index := 0 to Reference.CountOfEnemyGroup - 1 do
    if (Reference.GetEnemyGroupHandle(Index).GetCountGameObjects > 0) and
       (Reference.GetEnemyGroupHandle(Index).FTag = -1) then
    begin
      Reference.GetEnemyGroupHandle(Index).FTag := 0;
      Break;
    end;
  while Pending do
  begin
    GroupQueue.Clear;
    Group := nil;
    for Index := 0 to Reference.CountOfEnemyGroup - 1 do
      if (Reference.GetEnemyGroupHandle(Index).GetCountGameObjects > 0) and
         (Reference.GetEnemyGroupHandle(Index).FTag = 0) then
      begin
        GroupQueue.Add(Reference.GetEnemyGroupHandle(Index));
        Group := Reference.GetEnemyGroupHandle(Index);
        Break;
      end;
    if (Group = nil) or (GroupQueue.Count = 0) then Break;
    MaxDistance := InitialDistance;
    for Index := 0 to Group.CountOfFriendGroup - 1 do
    begin
      Candidate := Group.GetFriendGroupHandle(Index);
      if Candidate.FTag = -1 then
        if Group.GetFriendGroupDist(Index) < MaxDistance then
        begin
          Candidate.FTag := 0;
          GroupQueue.Add(Candidate);
        end;
    end;
    Group.FTag := 1;
    for Index := 0 to GroupQueue.Count - 1 do
      for OtherIndex := 0 to Index - 1 do
        if TXGroup(GroupQueue.Get(Index)).GetFastDistance(TXGroup(GroupQueue.Get(OtherIndex))) * DistanceFactor > MaxDistance then
          MaxDistance := TXGroup(GroupQueue.Get(Index)).GetFastDistance(TXGroup(GroupQueue.Get(OtherIndex))) * DistanceFactor;
    HasUnchecked := False;
    for Index := 0 to GroupQueue.Count - 1 do
      if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
      begin
        HasUnchecked := True;
        Break;
      end;
    while HasUnchecked do
    begin
      for Index := 0 to GroupQueue.Count - 1 do
        if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
        begin
          Group := TXGroup(GroupQueue.Get(Index));
          DistanceChanged := False;
          for OtherIndex := 0 to Group.CountOfFriendGroup - 1 do
          begin
            Candidate := Group.GetFriendGroupHandle(OtherIndex);
            if Candidate.FTag = -1 then
              if Group.GetFriendGroupDist(OtherIndex) < MaxDistance then
              begin
                for CandidateIndex := 0 to GroupQueue.Count - 1 do
                  if Candidate.GetFastDistance(TXGroup(GroupQueue.Get(CandidateIndex))) * DistanceFactor > MaxDistance then
                  begin
                    MaxDistance := Candidate.GetFastDistance(TXGroup(GroupQueue.Get(CandidateIndex))) * DistanceFactor;
                    DistanceChanged := True;
                  end;
                GroupQueue.Add(Candidate);
                Candidate.FTag := 0;
              end;
          end;
          Group.FTag := 1;
          if DistanceChanged then
            for OtherIndex := 0 to GroupQueue.Count - 1 do
            begin
              Candidate := TXGroup(GroupQueue.Get(OtherIndex));
              if Candidate.FTag = 1 then
                for CandidateIndex := 0 to Candidate.CountOfFriendGroup - 1 do
                  if Candidate.GetFriendGroupHandle(CandidateIndex).FTag = -1 then
                    if Candidate.GetFriendGroupDist(CandidateIndex) < MaxDistance then
                    begin
                      Candidate.GetFriendGroupHandle(CandidateIndex).FTag := 0;
                      GroupQueue.Add(Candidate.GetFriendGroupHandle(CandidateIndex));
                      if Candidate.GetFastDistance(Candidate.GetFriendGroupHandle(CandidateIndex)) * DistanceFactor > MaxDistance then
                      begin
                        MaxDistance := Candidate.GetFastDistance(Candidate.GetFriendGroupHandle(CandidateIndex)) * DistanceFactor;
                        DistanceChanged := True;
                      end;
                    end;
            end;
        end;
      HasUnchecked := False;
      for Index := 0 to GroupQueue.Count - 1 do
        if TXGroup(GroupQueue.Get(Index)).FTag = 0 then
        begin
          HasUnchecked := True;
          Break;
        end;
    end;
    if Army.Groups.Count < GroupQueue.Count then
    begin
      Army.Groups.Clear;
      for Index := 0 to GroupQueue.Count - 1 do
        Army.Groups.Add(GroupQueue.Get(Index));
    end;
    Pending := False;
    for Index := 0 to Reference.CountOfEnemyGroup - 1 do
      if Reference.GetEnemyGroupHandle(Index).FTag = 0 then
      begin
        Pending := True;
        Break;
      end;
  end;
  GroupQueue.Clear;
  for Index := 0 to Reference.CountOfEnemyGroup - 1 do
    if Army.Groups.IndexOf(Reference.GetEnemyGroupHandle(Index)) > -1 then
      Reference.GetEnemyGroupHandle(Index).FTag := -2;
end;
{ @end $78AD9C }

{ @routine $78B3AC TXArmies_CalcRectangleInArmyByDirection }
procedure TXArmies.CalcRectangleInArmyByDirection(Index: Integer; const Direction: TAffineVector);
var
  Army: TXArmy;
  GroupIndex: Integer;
  Across, Projected, Back, Left, Front, Right: TAffineVector;
  Limit, X, Z: Single;
  Bounds: TQuad;
begin
  Army := GetArmy(Index);
  Limit := 3.4e38;
  for GroupIndex := 0 to Army.Groups.Count - 1 do
  begin
    Projected := ProjectPointOnLine(TXGroup(Army.Groups.Get(GroupIndex)).Position, NullVector, Direction);
    if VectorDotProduct(Projected, Direction) < Limit then
    begin
      Limit := VectorDotProduct(Projected, Direction);
      Back := TXGroup(Army.Groups.Get(GroupIndex)).GetCenterFirstRow;
    end;
  end;
  Limit := -3.4e38;
  for GroupIndex := 0 to Army.Groups.Count - 1 do
  begin
    Projected := ProjectPointOnLine(TXGroup(Army.Groups.Get(GroupIndex)).Position, NullVector, Direction);
    if VectorDotProduct(Projected, Direction) > Limit then
    begin
      Limit := VectorDotProduct(Projected, Direction);
      Front := TXGroup(Army.Groups.Get(GroupIndex)).GetCenterFirstRow;
    end;
  end;
  Across := VectorRotateAroundY(Direction, Pi / 2);
  Limit := 3.4e38;
  for GroupIndex := 0 to Army.Groups.Count - 1 do
  begin
    Projected := ProjectPointOnLine(TXGroup(Army.Groups.Get(GroupIndex)).Position, NullVector, Across);
    if VectorDotProduct(Projected, Across) < Limit then
    begin
      Limit := VectorDotProduct(Projected, Across);
      Left := TXGroup(Army.Groups.Get(GroupIndex)).GetCenterFirstRow;
    end;
  end;
  Limit := -3.4e38;
  for GroupIndex := 0 to Army.Groups.Count - 1 do
  begin
    Projected := ProjectPointOnLine(TXGroup(Army.Groups.Get(GroupIndex)).Position, NullVector, Across);
    if VectorDotProduct(Projected, Across) > Limit then
    begin
      Limit := VectorDotProduct(Projected, Across);
      Right := TXGroup(Army.Groups.Get(GroupIndex)).GetCenterFirstRow;
    end;
  end;
  InfiniteLineIntersection(Back[0], Back[2], Back[0] + Across[0], Back[2] + Across[2],
    Left[0], Left[2], Left[0] + Direction[0], Left[2] + Direction[2], X, Z);
  Bounds[0] := AffineVectorMake(X, 0, Z);
  InfiniteLineIntersection(Back[0], Back[2], Back[0] + Across[0], Back[2] + Across[2],
    Right[0], Right[2], Right[0] + Direction[0], Right[2] + Direction[2], X, Z);
  Bounds[1] := AffineVectorMake(X, 0, Z);
  InfiniteLineIntersection(Front[0], Front[2], Front[0] + Across[0], Front[2] + Across[2],
    Right[0], Right[2], Right[0] + Direction[0], Right[2] + Direction[2], X, Z);
  Bounds[2] := AffineVectorMake(X, 0, Z);
  InfiniteLineIntersection(Front[0], Front[2], Front[0] + Across[0], Front[2] + Across[2],
    Left[0], Left[2], Left[0] + Direction[0], Left[2] + Direction[2], X, Z);
  Bounds[3] := AffineVectorMake(X, 0, Z);
  Army.SetRectangle(Bounds);
  if VectorCrossProduct(VectorSubtract(Army.Bounds[1], Army.Bounds[0]),
    VectorSubtract(Army.Bounds[2], Army.Bounds[1]))[1] < 0 then
  begin
    Projected := Army.Bounds[1];
    Army.Bounds[1] := Army.Bounds[3];
    Army.Bounds[3] := Projected;
  end;
end;
{ @end $78B3AC }

{ @routine $78B8A8 TXArmies_CalcRectangleInArmy }
procedure TXArmies.CalcRectangleInArmy(Index: Integer; UseDirection: Boolean);
var
  Army: TXArmy;
  I, J: Integer;
  DiscardedValue: LongWord;
  Lower, Upper: Single;
  UnreferencedLowerLocal: array[0..3] of Byte;
  MinX, Cosine, BestCosine, Perpendicular, Extent: Single;
  UnreferencedExtentLocal: array[0..3] of Byte;
  BestArea: Single;
  Leftmost, Group, NextGroup, StartingGroup: TXGroup;
  Heading, BasePoint, Along, LineStart, LineEnd, AverageDirection: TAffineVector;
begin
  Army := GetArmy(Index);
  for I := Army.Groups.Count - 1 downto 0 do
    if TXGroup(Army.Groups.Get(I)).GetCountGameObjects = 0 then
      Army.Groups.Delete(I);
  Leftmost := nil;
  DiscardedValue := 0; // FPC clears EAX here before loading the first NullVector coordinate.
  for I := 0 to 3 do
    Army.Bounds[I] := NullVector;
  Army.SetDirection(NullVector);
  if Army.Groups.Count > 0 then
  begin
    AverageDirection := NullVector;
    for I := 0 to Army.Groups.Count - 1 do
      AddVector(AverageDirection, TXGroup(Army.Groups.Get(I)).TargetDirection);
    NormalizeVector(AverageDirection);

    GroupQueue.Clear;
    for I := 0 to Army.Groups.Count - 1 do
      GroupQueue.Add(Army.Groups.Get(I));
    for I := 0 to Army.Groups.Count - 1 do
      for J := Army.Groups.Count - 1 downto I + 1 do
        if VectorDistance2D(TXGroup(Army.Groups.Get(I)).GetCenterFirstRow,
          TXGroup(Army.Groups.Get(J)).GetCenterFirstRow) < 1e-6 then
          Army.Groups.Delete(J);
    if Army.Groups.Count = 1 then
    begin
      for I := 0 to 3 do
        Army.Bounds[I] := TXGroup(Army.Groups.Get(0)).GetCenterFirstRow;
      Army.SetDirection(TXGroup(Army.Groups.Get(0)).GetCenterFirstRow);
      CalcDirectionInArmy(Index, AverageDirection);
    end
    else if Army.Groups.Count = 2 then
    begin
      Army.Bounds[0] := TXGroup(Army.Groups.Get(0)).GetCenterFirstRow;
      Army.Bounds[1] := TXGroup(Army.Groups.Get(0)).GetCenterFirstRow;
      Army.Bounds[2] := TXGroup(Army.Groups.Get(1)).GetCenterFirstRow;
      Army.Bounds[3] := TXGroup(Army.Groups.Get(1)).GetCenterFirstRow;
      Heading := VectorSubtract(Army.Bounds[1], Army.Bounds[2]);
      RotateVector(Heading, YVector, Pi / 2);
      Army.Direction := Heading;
      CalcDirectionInArmy(Index, AverageDirection);
    end
    else
    begin
      if UseDirection then
        CalcRectangleInArmyByDirection(Index, AverageDirection)
      else
      begin
        MinX := 3.4e38;
        for I := 0 to Army.Groups.Count - 1 do
        begin
          Group := TXGroup(Army.Groups.Get(I));
          if Group.GetCenterFirstRow[0] < MinX then
          begin
            Leftmost := Group;
            MinX := Leftmost.GetCenterFirstRow[0];
          end;
        end;
        StartingGroup := Leftmost;
        NextGroup := nil;
        BasePoint := Leftmost.GetCenterFirstRow;
        Along := ZVector;
        BestArea := 3.4e38;
        while NextGroup <> StartingGroup do
        begin
          BestCosine := -1.1;
          BasePoint := Leftmost.GetCenterFirstRow;
          Extent := 0;
          for I := 0 to Army.Groups.Count - 1 do
          begin
            Group := TXGroup(Army.Groups.Get(I));
            if Group <> Leftmost then
            begin
              if VectorEqualsEpsilon(Group.GetCenterFirstRow, BasePoint) then
                Cosine := 0
              else
                Cosine := VectorAngleCosine(Along, VectorSubtract(Group.GetCenterFirstRow, BasePoint));
              if Cosine - BestCosine > -1e-6 then
                if Abs(Cosine - BestCosine) > 1e-6 then
                begin
                  NextGroup := Group;
                  Extent := VectorLength(VectorSubtract(NextGroup.GetCenterFirstRow, BasePoint));
                  BestCosine := Cosine;
                end
                else if VectorLength(VectorSubtract(Group.GetCenterFirstRow, BasePoint)) > Extent then
                begin
                  Extent := VectorLength(VectorSubtract(Group.GetCenterFirstRow, BasePoint));
                  NextGroup := Group;
                end;
            end;
          end;
          if VectorEqualsEpsilon(NextGroup.GetCenterFirstRow, Leftmost.GetCenterFirstRow) then
            Along := XVector
          else
            Along := VectorNormalize(VectorSubtract(NextGroup.GetCenterFirstRow, Leftmost.GetCenterFirstRow));
          LineStart := Leftmost.GetCenterFirstRow;
          Lower := 0;
          LineEnd := NextGroup.GetCenterFirstRow;
          Upper := VectorLength(VectorSubtract(NextGroup.GetCenterFirstRow, Leftmost.GetCenterFirstRow));
          Extent := -3.4e38;
          for I := 0 to Army.Groups.Count - 1 do
          begin
            Group := TXGroup(Army.Groups.Get(I));
            BasePoint := ProjectPointOnLine(Group.GetCenterFirstRow, Leftmost.GetCenterFirstRow, Along);
            Perpendicular := PointLineDistance(Group.GetCenterFirstRow, Leftmost.GetCenterFirstRow, Along);
            Cosine := VectorDotProduct(Along, VectorSubtract(BasePoint, Leftmost.GetCenterFirstRow));
            if Cosine > Upper then
            begin
              Upper := Cosine;
              LineEnd := BasePoint;
            end;
            if Cosine < Lower then
            begin
              Lower := Cosine;
              LineStart := BasePoint;
            end;
            if Perpendicular > Extent then
              Extent := Perpendicular;
          end;
          if (Upper - Lower) * Extent < BestArea then
          begin
            BestArea := (Upper - Lower) * Extent;
            Army.Bounds[0] := VectorAdd(Leftmost.GetCenterFirstRow, VectorScale(Along, Lower));
            Army.Bounds[1] := VectorAdd(Leftmost.GetCenterFirstRow, VectorScale(Along, Upper));
            Heading := Along;
            RotateVector(Heading, YVector, -Pi / 2);
            Army.Bounds[2] := VectorAdd(Army.Bounds[1], VectorScale(Heading, Extent));
            Army.Bounds[3] := VectorSubtract(Army.Bounds[2], VectorScale(Along, Upper - Lower));
            if VectorCrossProduct(VectorSubtract(Army.Bounds[1], Army.Bounds[0]),
              VectorSubtract(Army.Bounds[2], Army.Bounds[1]))[1] < 0 then
            begin
              Heading := Army.Bounds[1];
              Army.Bounds[1] := Army.Bounds[3];
              Army.Bounds[3] := Heading;
            end;
          end;
          Leftmost := NextGroup;
        end;
      end;
      CalcDirectionInArmy(Index, AverageDirection);
    end;
    Army.Groups.Clear;
    for I := 0 to GroupQueue.Count - 1 do
      Army.Groups.Add(GroupQueue.Get(I));
  end;
  GetArmy(Index).Front := VectorCombine(GetArmy(Index).Bounds[0], GetArmy(Index).Bounds[1], 0.5, 0.5);
end;
{ @end $78B8A8 }

{ @routine $78C3FC TXArmies_CalcDirectionInArmy }
procedure TXArmies.CalcDirectionInArmy(Index: Integer; const Direction: TAffineVector);
var
  Army: TXArmy;
  Side, Corner: Integer;
  Cosine, BestCosine: Single;
  Normal: TAffineVector;
  Bounds: TQuad;
begin
  BestCosine := -3.4e38;
  Army := GetArmy(Index);
  Bounds := Army.Bounds;
  for Side := 0 to 3 do
  begin
    Normal := VectorSubtract(Army.Bounds[Side], Army.Bounds[(Side + 1) mod 4]);
    RotateVector(Normal, YVector, -Pi / 2);
    if VectorLength(Normal) > 1e-6 then
    begin
      NormalizeVector(Normal);
      Cosine := VectorDotProduct(Direction, Normal);
      if Cosine > BestCosine then
      begin
        BestCosine := Cosine;
        Army.SetDirection(Normal);
        for Corner := 0 to 3 do
          Bounds[Corner] := Army.Bounds[(Side + Corner) mod 4];
      end;
    end;
  end;
  Army.SetRectangle(Bounds);
end;
{ @end $78C3FC }

{ @routine $78C510 TXArmies_GetArmyDistanceToPoint }
function TXArmies.GetArmyDistanceToPoint(Index: Integer; X, Z: Single): Single;
var Q: TQuad;
  I: Integer;
begin
  Result := -1;
  if (Index >= 0) and (Index < Items.Count) then
  begin
    Q := GetArmy(Index).Bounds;
    for I := 0 to 3 do Q[I][1] := 0;
    Result := QuadrangleDistanceToPoint(Q, X, Z);
  end;
end;
{ @end $78C510 }

{ @routine $78C578 TXArmies_GetArmyDistance }
function TXArmies.GetArmyDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
var A, B: TQuad;
begin
  Result := -1;
  if Other <> nil then
  begin
    if (Index >= 0) and (Index <= Items.Count - 1) and
     (OtherIndex >= 0) and (OtherIndex <= Other.Armies.Count - 1) then
  begin
    A := Other.Armies.GetArmy(OtherIndex).Bounds;
    B := GetArmy(Index).Bounds;
    Result := QuadranglesDistance(A, B);
    end;
  end
  else Result := -1;
end;
{ @end $78C578 }

{ @routine $78C60C TXArmies_GetArmyDistanceToEnemyArmy }
function TXArmies.GetArmyDistanceToEnemyArmy(Index: Integer; OtherIndex: Integer): Single;
var A, B: TQuad;
begin
  Result := -1;
  if (Index >= 0) and (Index <= Count - 1) and
     (OtherIndex >= 0) and (OtherIndex <= Player.OpponentArmies.Count - 1) then
  begin
    A := Player.OpponentArmies.GetArmy(OtherIndex).Bounds;
    B := GetArmy(Index).Bounds;
    Result := QuadranglesDistance(A, B);
  end;
end;
{ @end $78C60C }

{ @routine $78C694 TXArmies_GetArmyDistanceAndDirection }
procedure TXArmies.GetArmyDistanceAndDirection(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector);
var
  A, B: TXArmy;
  Q: TQuad;
  FromPos, ToPos, EdgeStart, EdgeEnd, Hit: TAffineVector;
  I: Integer;
begin
  if Other = nil then Exit;
  A := GetArmy(Index);
  B := Other.Armies.GetArmy(OtherIndex);
  if (A = nil) or (B = nil) then Exit;
  CalcRectangleInArmy(Index, False);
  Other.Armies.CalcRectangleInArmy(OtherIndex, False);
  Q := B.Bounds;
  FromPos := A.Front;
  ToPos := B.CalcPosition;
  FromPos[1] := 0;
  ToPos[1] := 0;
  if IsPointInQuadrangle(Q[0], Q[1], Q[2], Q[3], FromPos[0], FromPos[2]) = 1 then
  begin
    Heading := XVector;
    Distance := 0;
    Exit;
  end;
  Hit[1] := 0;
  Distance := VectorDistance2D(FromPos, ToPos);
  Heading := VectorSubtract(ToPos, FromPos);
  if VectorEqualsEpsilon(Heading, NullVector) then Heading := XVector
  else NormalizeVector(Heading);
  if QuadranglesIntersect(Q, A.Bounds) then
  begin
    Distance := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    EdgeStart := Q[I];
    EdgeEnd := Q[(I + 1) mod 4];
    if LineIntersection(EdgeStart[0], EdgeStart[2], EdgeEnd[0], EdgeEnd[2],
        FromPos[0], FromPos[2], ToPos[0], ToPos[2], Hit[0], Hit[2]) then
    begin
      Distance := VectorDistance2D(FromPos, Hit);
      Break;
    end;
  end;
end;
{ @end $78C694 }

{ @routine $78C888 TXArmies_GetArmyDistanceAndDirectionToEnemyArmy }
procedure TXArmies.GetArmyDistanceAndDirectionToEnemyArmy(Index: Integer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector);
var
  A, B: TXArmy;
  Q: TQuad;
  FromPos, ToPos, EdgeStart, EdgeEnd, Hit: TAffineVector;
  I: Integer;
begin
  A := GetArmy(Index);
  B := Player.OpponentArmies.GetArmy(OtherIndex);
  if (A = nil) or (B = nil) then Exit;
  CalcRectangleInArmy(Index, True);
  Player.OpponentArmies.CalcRectangleInArmy(OtherIndex, False);
  Q := B.Bounds;
  FromPos := A.Front;
  ToPos := B.CalcPosition;
  FromPos[1] := 0;
  ToPos[1] := 0;
  if IsPointInQuadrangle(Q[0], Q[1], Q[2], Q[3], FromPos[0], FromPos[2]) = 1 then
  begin
    Heading := XVector;
    Distance := 0;
    Exit;
  end;
  Hit[1] := 0;
  Distance := VectorDistance2D(FromPos, ToPos);
  Heading := VectorSubtract(ToPos, FromPos);
  if VectorEqualsEpsilon(Heading, NullVector) then Heading := XVector
  else NormalizeVector(Heading);
  if QuadranglesIntersect(Q, A.Bounds) then
  begin
    Distance := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    EdgeStart := Q[I];
    EdgeEnd := Q[(I + 1) mod 4];
    if LineIntersection(EdgeStart[0], EdgeStart[2], EdgeEnd[0], EdgeEnd[2],
        FromPos[0], FromPos[2], ToPos[0], ToPos[2], Hit[0], Hit[2]) then
    begin
      Distance := VectorDistance2D(FromPos, Hit);
      Break;
    end;
  end;
end;
{ @end $78C888 }

{ @routine $78CA78 TXArmies_GetArmyStretchPosDistAndDir }
procedure TXArmies.GetArmyStretchPosDistAndDir(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector);
var
  A, B: TXArmy;
  Q: TQuad;
  FromPos, ToPos, EdgeStart, EdgeEnd, Hit: TAffineVector;
  I: Integer;
begin
  if Other = nil then Exit;
  A := GetArmy(Index);
  B := Other.Armies.GetArmy(OtherIndex);
  if (A = nil) or (B = nil) then Exit;
  CalcRectangleInArmy(Index, False);
  Other.Armies.CalcRectangleInArmy(OtherIndex, False);
  Q := B.Bounds;
  FromPos := A.Rear;
  ToPos := B.CalcPosition;
  FromPos[1] := 0;
  ToPos[1] := 0;
  if IsPointInQuadrangle(Q[0], Q[1], Q[2], Q[3], FromPos[0], FromPos[2]) = 1 then
  begin
    Heading := XVector;
    Distance := 0;
    Exit;
  end;
  Hit[1] := 0;
  Distance := VectorDistance2D(FromPos, ToPos);
  Heading := VectorSubtract(ToPos, FromPos);
  if VectorEqualsEpsilon(Heading, NullVector) then Heading := XVector
  else NormalizeVector(Heading);
  if QuadranglesIntersect(Q, A.Bounds) then
  begin
    Distance := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    EdgeStart := Q[I];
    EdgeEnd := Q[(I + 1) mod 4];
    if LineIntersection(EdgeStart[0], EdgeStart[2], EdgeEnd[0], EdgeEnd[2],
        FromPos[0], FromPos[2], ToPos[0], ToPos[2], Hit[0], Hit[2]) then
    begin
      Distance := VectorDistance2D(FromPos, Hit);
      Break;
    end;
  end;
end;
{ @end $78CA78 }

{ @routine $78CC6C TXArmies_GetArmyStretchPosDistAndDirToEnemyArmy }
procedure TXArmies.GetArmyStretchPosDistAndDirToEnemyArmy(Index: Integer; OtherIndex: Integer; var Distance: Single; var Heading: TAffineVector);
var
  A, B: TXArmy;
  Q: TQuad;
  FromPos, ToPos, EdgeStart, EdgeEnd, Hit: TAffineVector;
  I: Integer;
begin
  A := GetArmy(Index);
  B := Player.OpponentArmies.GetArmy(OtherIndex);
  if (A = nil) or (B = nil) then Exit;
  CalcRectangleInArmy(Index, False);
  Player.OpponentArmies.CalcRectangleInArmy(OtherIndex, False);
  Q := B.Bounds;
  FromPos := A.Rear;
  ToPos := B.CalcPosition;
  FromPos[1] := 0;
  ToPos[1] := 0;
  if IsPointInQuadrangle(Q[0], Q[1], Q[2], Q[3], FromPos[0], FromPos[2]) = 1 then
  begin
    Heading := XVector;
    Distance := 0;
    Exit;
  end;
  Hit[1] := 0;
  Distance := VectorDistance2D(FromPos, ToPos);
  Heading := VectorSubtract(ToPos, FromPos);
  if VectorEqualsEpsilon(Heading, NullVector) then Heading := XVector
  else NormalizeVector(Heading);
  if QuadranglesIntersect(Q, A.Bounds) then
  begin
    Distance := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    EdgeStart := Q[I];
    EdgeEnd := Q[(I + 1) mod 4];
    if LineIntersection(EdgeStart[0], EdgeStart[2], EdgeEnd[0], EdgeEnd[2],
        FromPos[0], FromPos[2], ToPos[0], ToPos[2], Hit[0], Hit[2]) then
    begin
      Distance := VectorDistance2D(FromPos, Hit);
      Break;
    end;
  end;
end;
{ @end $78CC6C }

{ @routine $78CE5C TXArmies_GetArmyFrontCenterToArmyPositionDistance }
function TXArmies.GetArmyFrontCenterToArmyPositionDistance(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
begin
  Result := -1;
  if Other <> nil then
    if (Index >= 0) and (Index <= Items.Count - 1) and
       (OtherIndex >= 0) and (OtherIndex <= Other.Armies.Count - 1) then
      Result := VectorDistance(GetArmy(Index).Front, Other.Armies.GetArmy(OtherIndex).CalcPosition);
end;
{ @end $78CE5C }

{ @routine $78CED4 TXArmies_GetArmyFrontCenterToEnemyArmyPositionDistance }
function TXArmies.GetArmyFrontCenterToEnemyArmyPositionDistance(Index: Integer; OtherIndex: Integer): Single;
begin
  Result := -1;
  if (Index >= 0) and (Index <= Count - 1) and
     (OtherIndex >= 0) and (OtherIndex <= Player.OpponentArmies.Count - 1) then
    Result := VectorDistance(GetArmy(Index).Front, Player.OpponentArmies.GetArmy(OtherIndex).CalcPosition);
end;
{ @end $78CED4 }

{ @routine $78CF48 TXArmies_GetArmyRelativeQuarter }
function TXArmies.GetArmyRelativeQuarter(Other: TXPlayer; Index, OtherIndex: Integer; Angle: Single): TXRelativeQuarter;
var
  Army, OtherArmy: TXArmy;
  I: Integer;
  Group: TXGroup;
  FromPoint, ToPoint, Forward, Back, Side: TAffineVector;
begin
  Result := rqFront;
  Army := GetArmy(Index);
  OtherArmy := Other.Armies.GetArmy(OtherIndex);
  if (Army = nil) or (OtherArmy = nil) then Exit;
  FromPoint := NullVector;
  for I := 0 to Army.Groups.Count - 1 do
  begin
    Group := TXGroup(Army.Groups.Get(I));
    Group.FastCalcCentralPosition;
    AddVector(FromPoint, Group.GetCenterFirstRow);
  end;
  if Army.Groups.Count > 0 then ScaleVector(FromPoint, 1 / Army.Groups.Count);
  ToPoint := NullVector;
  for I := 0 to OtherArmy.Groups.Count - 1 do
  begin
    Group := TXGroup(OtherArmy.Groups.Get(I));
    Group.FastCalcCentralPosition;
    AddVector(ToPoint, Group.GetCenterFirstRow);
  end;
  if OtherArmy.Groups.Count > 0 then ScaleVector(ToPoint, 1 / OtherArmy.Groups.Count);
  Forward := Army.Direction;
  Back := VectorScale(Forward, -1);
  Side := Forward;
  RotateVector(Side, YVector, Pi / 2);
  if IsPointInFOV(FromPoint, Forward, Angle, ToPoint) then Result := rqFront
  else if IsPointInFOV(FromPoint, Back, Angle, ToPoint) then Result := rqBack
  else if VectorAngleCosine(Side, VectorSubtract(ToPoint, FromPoint)) >= 0 then Result := rqRight
  else Result := rqLeft;
end;
{ @end $78CF48 }

{ @routine $78D138 TXArmies_GetArmyRelativeQuarterToGroup }
function TXArmies.GetArmyRelativeQuarter(Index: Integer; OtherGroup: TXGroup; Angle: Single): TXRelativeQuarter; // @identity GetArmyRelativeQuarterToGroup
var
  Army: TXArmy;
  I: Integer;
  Group: TXGroup;
  FromPoint, ToPoint, Forward, Back, Side: TAffineVector;
begin
  Result := rqFront;
  Army := GetArmy(Index);
  if Army = nil then Exit;
  FromPoint := NullVector;
  for I := 0 to Army.Groups.Count - 1 do
  begin
    Group := TXGroup(Army.Groups.Get(I));
    Group.FastCalcCentralPosition;
    AddVector(FromPoint, Group.GetCenterFirstRow);
  end;
  if Army.Groups.Count > 0 then ScaleVector(FromPoint, 1 / Army.Groups.Count);
  OtherGroup.FastCalcCentralPosition;
  ToPoint := OtherGroup.Position;
  Forward := Army.Direction;
  Back := VectorScale(Forward, -1);
  Side := Forward;
  RotateVector(Side, YVector, Pi / 2);
  if IsPointInFOV(FromPoint, Forward, Angle, ToPoint) then Result := rqFront
  else if IsPointInFOV(FromPoint, Back, Angle, ToPoint) then Result := rqBack
  else if VectorAngleCosine(Side, VectorSubtract(ToPoint, FromPoint)) >= 0 then Result := rqRight
  else Result := rqLeft;
end;
{ @end $78D138 }

{ @routine $78D2A4 TXArmies_GetArmyRelativeQuarterToEnemyArmy }
function TXArmies.GetArmyRelativeQuarterToEnemyArmy(Index, OtherIndex: Integer; Angle: Single): TXRelativeQuarter;
var
  Army, OtherArmy: TXArmy;
  I: Integer;
  Group: TXGroup;
  FromPoint, ToPoint, Forward, Back, Side: TAffineVector;
begin
  Result := rqFront;
  Army := GetArmy(Index);
  OtherArmy := Player.OpponentArmies.GetArmy(OtherIndex);
  if (Army = nil) or (OtherArmy = nil) then Exit;
  FromPoint := NullVector;
  for I := 0 to Army.Groups.Count - 1 do
  begin
    Group := TXGroup(Army.Groups.Get(I));
    Group.FastCalcCentralPosition;
    AddVector(FromPoint, Group.GetCenterFirstRow);
  end;
  if Army.Groups.Count > 0 then ScaleVector(FromPoint, 1 / Army.Groups.Count);
  ToPoint := NullVector;
  for I := 0 to OtherArmy.Groups.Count - 1 do
  begin
    Group := TXGroup(OtherArmy.Groups.Get(I));
    Group.FastCalcCentralPosition;
    AddVector(ToPoint, Group.GetCenterFirstRow);
  end;
  if OtherArmy.Groups.Count > 0 then ScaleVector(ToPoint, 1 / OtherArmy.Groups.Count);
  Forward := Army.Direction;
  Back := VectorScale(Forward, -1);
  Side := Forward;
  RotateVector(Side, YVector, Pi / 2);
  if IsPointInFOV(FromPoint, Forward, Angle, ToPoint) then Result := rqFront
  else if IsPointInFOV(FromPoint, Back, Angle, ToPoint) then Result := rqBack
  else if VectorAngleCosine(Side, VectorSubtract(ToPoint, FromPoint)) >= 0 then Result := rqRight
  else Result := rqLeft;
end;
{ @end $78D2A4 }

{ @routine $78D494 TXArmies_GetDirectPathToArmy }
function TXArmies.GetDirectPathToArmy(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean;
var A, B: TXArmy;
  Start, Finish: TAffineVector;
begin
  Result := False;
  A := GetArmy(Index);
  B := Other.Armies.GetArmy(OtherIndex);
  if (A <> nil) and (B <> nil) then
    if (A.Groups.Count <> 0) and (B.Groups.Count <> 0) then
    begin
      Start := VectorLerp(A.Bounds[0], A.Bounds[2], 0.5);
      Finish := VectorLerp(B.Bounds[0], B.Bounds[2], 0.5);
      if TXGroup(A.Groups[0]).CheckLine(Start, Finish, 0.5) then Result := True
      else Result := False;
    end
    else Result := False;
end;
{ @end $78D494 }

{ @routine $78D52C TXArmies_GetDirectPathToEnemyArmy }
function TXArmies.GetDirectPathToEnemyArmy(Index: Integer; OtherIndex: Integer): Boolean;
var A, B: TXArmy;
  Start, Finish: TAffineVector;
begin
  Result := False;
  A := GetArmy(Index);
  B := Player.OpponentArmies.GetArmy(OtherIndex);
  if (A <> nil) and (B <> nil) then
    if (A.Groups.Count > 0) and (B.Groups.Count > 0) then
    begin
      Start := VectorLerp(A.Bounds[0], A.Bounds[2], 0.5);
      Finish := VectorLerp(B.Bounds[0], B.Bounds[2], 0.5);
      if TXGroup(A.Groups[0]).CheckLine(Start, Finish, 0.5) then Result := True
      else Result := False;
    end
    else Result := False;
end;
{ @end $78D52C }

{ @routine $78D5C8 TXArmies_SaveCurrentRectangles }
procedure TXArmies.SaveCurrentRectangles;
var I: Integer;
begin
  for I := 0 to Count - 1 do GetArmy(I).PreviousBounds := GetArmy(I).Bounds;
end;
{ @end $78D5C8 }

{ @routine $78D610 TXArmies_ArmiesMerged }
function TXArmies.ArmiesMerged: Boolean;
var
  I, J: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    for J := I + 1 to Count - 1 do
      if QuadranglesDistance(GetArmy(I).Bounds, GetArmy(J).Bounds) < Player.FOwner.FInitialArmyDist then
      begin
        Result := True;
        Exit;
      end;
end;
{ @end $78D610 }

{ @routine $78D690 TXArmies_ArmiesEnlarge }
function TXArmies.ArmiesEnlarge: Boolean;
var
  I: Integer;
  PreviousArea, Area: Single;
  FirstSide, SecondSide: TAffineVector;
  PreviousLongestSide, LongestSide: Single;
begin
  Result := False;
  for I := 0 to Count - 1 do
  begin
    FirstSide := VectorSubtract(GetArmy(I).PreviousBounds[0], GetArmy(I).PreviousBounds[1]);
    SecondSide := VectorSubtract(GetArmy(I).PreviousBounds[1], GetArmy(I).PreviousBounds[2]);
    PreviousLongestSide := MaxFloat(VectorLength(FirstSide), VectorLength(SecondSide));
    PreviousArea := VectorLength(FirstSide) * VectorLength(SecondSide);
    FirstSide := VectorSubtract(GetArmy(I).Bounds[0], GetArmy(I).Bounds[1]);
    SecondSide := VectorSubtract(GetArmy(I).Bounds[1], GetArmy(I).Bounds[2]);
    LongestSide := MaxFloat(VectorLength(FirstSide), VectorLength(SecondSide));
    Area := VectorLength(FirstSide) * VectorLength(SecondSide);
    if PreviousArea * Spacing < Area then
    begin
      Result := True;
      Exit;
    end;
    if PreviousLongestSide * Spacing < LongestSide then
    begin
      Result := True;
      Exit;
    end;
  end;
end;
{ @end $78D690 }

{ @routine $78D808 TXArmies_ArmiesCalcNeeded }
function TXArmies.ArmiesCalcNeeded: Boolean;
begin
  if ArmiesMerged then Result := True
  else if ArmiesEnlarge then Result := True
  else Result := False;
end;
{ @end $78D808 }

{ @routine $78D830 TXProgressSection_GetGameObject }
function TXProgressSection.GetGameObject(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then Result := TXGameObject(FObjects.List^[Index]) else Result := nil;
end;
{ @end $78D830 }

function TXProgressSection.GetGameObjectByCustomName(Name: AnsiString): TXGameObject;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to Count - 1 do
    if SameText(TXGameObject(FObjects.List^[Index]).GetCustomName, Name) then
    begin
      Result := TXGameObject(FObjects.List^[Index]);
      Break;
    end;
end;

function TXProgressSection.GetUpdateSection: Boolean;
begin
  Result := FOwner.FUpdateIntervals;
end;

{ @routine $78D84C TXProgressSection_GetDateTimeManager }
function TXProgressSection.GetDateTimeManager: TXDateTimeManager;
begin
  Result := FOwner.GetDateTimeManager;
end;
{ @end $78D84C }

{ @routine $78D858 TXProgressSection_GetProgressMaxDisabled }
function TXProgressSection.GetProgressMaxDisabled: Boolean;
begin
  Result := FOwner.FOwner.FOwner.FProgressMaxDisabled;
end;
{ @end $78D858 }

{ @routine $78D868 TXProgressSection_GetOnReachedName }
function TXProgressSection.GetOnReachedName: AnsiString;
begin
  if Assigned(FOnReached) then Result := FOnReached.Name else Result := '';
end;
{ @end $78D868 }

{ @routine $78D890 TXProgressSection_SetOnReachedName }
procedure TXProgressSection.SetOnReachedName(const Name: AnsiString);
begin
  if Name <> '' then FOnReached := DMScript.GetFunction(Name) else FOnReached := nil;
end;
{ @end $78D890 }

{ @routine $78D8D8 TXProgressSection_DoOnReachedFunc }
procedure TXProgressSection.DoOnReachedFunc;
var
  Arguments: array of Pointer;
begin
  if Assigned(FOnReached) and Assigned(FOnReached.Address) then
  begin
    SetLength(Arguments, 2);
    {$IFDEF CPUX86_64}
    Arguments[0] := Pointer(PtrInt(ScriptObjToHandle(FOwner.FOwner)));
    {$ELSE}
    Arguments[0] := FOwner.FOwner;
    {$ENDIF}
    Arguments[1] := @FInterval;
    CallScriptProc(PtrInt(FOnReached.Address), Arguments);
  end;
end;
{ @end $78D8D8 }

{ @routine $78D968 TXProgressSection_Create }
constructor TXProgressSection.Create(AOwner: TXProgressPartition; Interval: Integer);
begin
  FElapsed := 0;
  FInterval := Interval;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FOwner := AOwner;
  FProgressTimes.DeltaTime := 0;
  FProgressTimes.NewTime := 0;
  FOnReached := nil;
end;
{ @end $78D968 }

{ @routine $78D9DC TXProgressSection_Destroy }
destructor TXProgressSection.Destroy;
begin
  Clear;
  FObjects.Destroy;
  inherited Destroy;
end;
{ @end $78D9DC }

procedure TXProgressSection.Assign(Source: TXProgressSection);
var
  I: Integer;
begin
  if Source <> nil then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do Add(Source.GetGameObject(I));
    FElapsed := Source.FElapsed;
    FProgressTimes := Source.FProgressTimes;
    FInterval := Source.FInterval;
    SetOnReachedName(Source.GetOnReachedName);
  end;
end;

{$IFDEF FAST_UNIT_RESPONSE_WIN64}
type
  TSimPoolObjArray = array[0..$0FFFFFFF] of TXGameObject;
  PSimPoolObjArray = ^TSimPoolObjArray;
  TSimPoolFlagArray = array[0..$0FFFFFFF] of Byte;
  PSimPoolFlagArray = ^TSimPoolFlagArray;
  TSimPoolMovePrepArray = array[0..$0FFFFFFF] of TMovePrepResult;
  PSimPoolMovePrepArray = ^TSimPoolMovePrepArray;

  PSimPoolMovePrepCtx = ^TSimPoolMovePrepCtx;
  TSimPoolMovePrepCtx = record
    Objs: PSimPoolObjArray;
    Results: PSimPoolMovePrepArray;
    Times: TProgressTimes;
    TimeFactor: Single;
    TerrainObj: TObject;
    GroundRayCastCode: Pointer;
    SpacePart: TOSWBaseSceneObject;
    ParentAbsMat: TMatrix;
    TerrainGen: Cardinal;
    AnimationMode: Boolean;
  end;

  PSimPoolWorkerCtx = ^TSimPoolWorkerCtx;
  TSimPoolWorkerCtx = record
    Objs: PSimPoolObjArray;
    TailModes: PSimPoolFlagArray;
    SerialFlags: PSimPoolFlagArray;
    Times: TProgressTimes;
    TimeFactor: Single;
    SpacePart: TOSWBaseSceneObject;
    ParentAbsMat: TMatrix;
  end;

var
  gSimPoolTailObjs: array of TXGameObject;
  gSimPoolTailModes: array of Byte;
  gSimPoolSerialFlags: array of Byte;
  gSimPoolTailCount: Integer = 0;
  gMovePrepObjs: array of TXGameObject;
  gMovePrepResults: array of TMovePrepResult;
  gMovePrepCount: Integer = 0;
  gSimPoolActive: Boolean = False;
  gSimPoolSection: TXProgressSection = nil;

procedure InvalidateSimPoolTailObject(Obj: TXGameObject); inline;
var
  Idx: Integer;
begin
  if Obj = nil then Exit;
  Idx := Obj.FSimPoolTailIdx;
  if (Idx >= 0) and (Idx < gSimPoolTailCount) and (gSimPoolTailObjs[Idx] = Obj) then
    gSimPoolTailObjs[Idx] := nil;
  Obj.FSimPoolTailIdx := -1;
  Idx := Obj.FSimPoolPrepIdx;
  if (Idx >= 0) and (Idx < gMovePrepCount) and (gMovePrepObjs[Idx] = Obj) then
    gMovePrepObjs[Idx] := nil;
  Obj.FSimPoolPrepIdx := -1;
end;

procedure SimPoolMovePrepWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSimPoolMovePrepCtx;
  I: Integer;
  Obj: TXGameObject;
begin
  Ctx := PSimPoolMovePrepCtx(Context);
  for I := StartIdx to EndIdx - 1 do
  begin
    Obj := Ctx^.Objs^[I];
    if Obj <> nil then
      PrepareMoveStepThreadSafe(
        Obj.FMoveData, Ctx^.Times, Ctx^.TimeFactor,
        Ctx^.TerrainObj, Ctx^.GroundRayCastCode,
        Ctx^.SpacePart, Ctx^.ParentAbsMat, Ctx^.TerrainGen,
        Ctx^.Results^[I], Ctx^.AnimationMode)
    else
      Ctx^.Results^[I].Kind := MOVE_PREP_NONE;
  end;
end;

procedure SimPoolTailWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSimPoolWorkerCtx;
  I: Integer;
  Obj: TXGameObject;
  Mode: Byte;
  AnimOk, BehavOk: Boolean;
begin
  Ctx := PSimPoolWorkerCtx(Context);
  for I := StartIdx to EndIdx - 1 do
  begin
    Obj := Ctx^.Objs^[I];
    if (Obj = nil) or (not Obj.FActive) then
    begin
      Ctx^.SerialFlags^[I] := 0;
      Continue;
    end;
    Mode := Ctx^.TailModes^[I];
    if Mode = SIMPOOL_TAIL_ISOLATED_IDLE then
    begin
      if Ctx^.Times.NewTime <= Obj.FLastStateTime then
      begin
        Ctx^.SerialFlags^[I] := 0;
        Continue;
      end;
      if not Obj.CanRunIsolatedSimTail then
      begin
        Ctx^.SerialFlags^[I] := 2;
        Continue;
      end;
      Obj.DoIsolatedMovementTail;
      Obj.RebuildMatricesThreadSafe(Ctx^.SpacePart, Ctx^.ParentAbsMat);
      AnimOk := Obj.TryFastThreadSafeAnimProgress(Ctx^.Times, Ctx^.TimeFactor);
      if AnimOk then
      begin
        BehavOk := Obj.TryDoProgressBehavioursThreadSafe(Ctx^.Times, Ctx^.TimeFactor);
        if BehavOk then
        begin
          Obj.FLastStateTime := Ctx^.Times.NewTime;
          Ctx^.SerialFlags^[I] := 0;
        end
        else
          Ctx^.SerialFlags^[I] := 4;
      end
      else
        Ctx^.SerialFlags^[I] := 1;
    end
    else if Mode = SIMPOOL_TAIL_ACTIVE_ANIM_MAT then
    begin
      Obj.RebuildMatricesThreadSafe(Ctx^.SpacePart, Ctx^.ParentAbsMat);
      AnimOk := Obj.TryFastThreadSafeAnimProgress(Ctx^.Times, Ctx^.TimeFactor);
      BehavOk := Obj.TryDoProgressBehavioursThreadSafe(Ctx^.Times, Ctx^.TimeFactor);
      if AnimOk and BehavOk then
        Ctx^.SerialFlags^[I] := 0
      else if (not AnimOk) and BehavOk then
        Ctx^.SerialFlags^[I] := 3
      else if AnimOk and (not BehavOk) then
        Ctx^.SerialFlags^[I] := 5
      else
        Ctx^.SerialFlags^[I] := 6;
    end
    else if Mode = SIMPOOL_TAIL_SPACE_BEHAV then
    begin
      Obj.RebuildMatricesThreadSafe(Ctx^.SpacePart, Ctx^.ParentAbsMat);
      if Obj.FActor <> nil then
        Obj.FActor.FProgressTimes := Ctx^.Times;
      if Obj.TryDoProgressBehavioursThreadSafe(Ctx^.Times, Ctx^.TimeFactor) then
        Ctx^.SerialFlags^[I] := 0
      else
        Ctx^.SerialFlags^[I] := 5;
    end
    else
      Ctx^.SerialFlags^[I] := 0;
  end;
end;

procedure SpacePartitionProgressObjectsMT(SpacePart: TXSpacePartition; Objs: PPointerObjectList; ObjCount: Integer; const Times: TProgressTimes);
var
  I, PrepIdx, StatUnits, StatPrepHit, StatPrepMiss, StatTailSer: Integer;
  SceneObj: TOSWBaseSceneObject;
  Obj: TXGameObject;
  TimeFactor: Single;
  ParentAbsMat: TMatrix;
  TerrainObj: TXTerrain;
  GroundRC: TOnRayCast;
  GroundCode: Pointer;
  PrepPtr: PMovePrepResult;
  MovePrepCtx: TSimPoolMovePrepCtx;
  PoolCtx: TSimPoolWorkerCtx;
  TailMode, Flag: Byte;
  SubT0, SubT1: Int64;
begin
  if (Objs = nil) or (ObjCount <= 0) then
    Exit;
  if gSimDecoupleBlocked or gSimPoolActive or (not gPortSettings.MtSimPool) or (ObjCount < 128) or (FramePoolWorkerCount <= 0) then
  begin
    for I := 0 to ObjCount - 1 do
    begin
      SceneObj := TOSWBaseSceneObject(Objs^[I]);
      if SceneObj <> nil then
        SceneObj.DoProgress(Times);
    end;
    Exit;
  end;

  if Length(gMovePrepObjs) < ObjCount then
  begin
    SetLength(gMovePrepObjs, ObjCount + (ObjCount shr 2));
    SetLength(gMovePrepResults, Length(gMovePrepObjs));
  end;
  if Length(gSimPoolTailObjs) < ObjCount then
  begin
    SetLength(gSimPoolTailObjs, ObjCount + (ObjCount shr 2));
    SetLength(gSimPoolTailModes, Length(gSimPoolTailObjs));
    SetLength(gSimPoolSerialFlags, Length(gSimPoolTailObjs));
  end;
  gMovePrepCount := 0;
  gSimPoolTailCount := 0;
  gSimPoolActive := True;
  try
    if ActiveManager <> nil then
      TimeFactor := ActiveManager.GetCurrentIntervalFactor
    else
      TimeFactor := 1.0;
    if SpacePart <> nil then
      ParentAbsMat := SpacePart.AbsoluteMatrixAsAddress^
    else
      ParentAbsMat := IdentityHmgMatrix;

    { Phase 0 (16-core parallel read-only MovePrep): precompute DoMoveNormal step,
      terrain height raycast, facing vectors, and Local/Absolute matrices for all
      moving TXGameObjects across all worker threads before Phase 1 runs. }
    for I := 0 to ObjCount - 1 do
    begin
      SceneObj := TOSWBaseSceneObject(Objs^[I]);
      if (SceneObj <> nil) and (SceneObj.ClassType = TXGameObject) then
      begin
        Obj := TXGameObject(SceneObj);
        if Obj.FActive and (Times.NewTime > Obj.FLastStateTime) and
           (Obj.FMoveData <> nil) and (Obj.FMoveData.FOwner = Obj) and
           (Obj.FMoveData.FMode <> mmNone) and (Obj.FMoveData.FFormationIndex < 0) and
           (not (ocCollision in Obj.FChanges)) and (Obj.FSimPoolPrepIdx < 0) then
        begin
          if gMovePrepCount >= Length(gMovePrepObjs) then
          begin
            SetLength(gMovePrepObjs, gMovePrepCount + 256);
            SetLength(gMovePrepResults, Length(gMovePrepObjs));
          end;
          gMovePrepObjs[gMovePrepCount] := Obj;
          Obj.FSimPoolPrepIdx := gMovePrepCount;
          Inc(gMovePrepCount);
        end;
      end;
    end;

    if gMovePrepCount >= 64 then
    begin
      if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      TerrainObj := nil;
      GroundCode := nil;
      if (gProject <> nil) and (gProject.GetTerrain <> nil) then
      begin
        TerrainObj := gProject.GetTerrain;
        GroundRC := TerrainObj.GetOnRayCastGround;
        GroundCode := TMethod(GroundRC).Code;
      end;
      MovePrepCtx.Objs := PSimPoolObjArray(@gMovePrepObjs[0]);
      MovePrepCtx.Results := PSimPoolMovePrepArray(@gMovePrepResults[0]);
      MovePrepCtx.Times := Times;
      MovePrepCtx.TimeFactor := TimeFactor;
      MovePrepCtx.TerrainObj := TerrainObj;
      MovePrepCtx.GroundRayCastCode := GroundCode;
      MovePrepCtx.SpacePart := SpacePart;
      MovePrepCtx.ParentAbsMat := ParentAbsMat;
      MovePrepCtx.TerrainGen := gTerrainHeightGen;
      MovePrepCtx.AnimationMode := False;
      FramePoolParallelFor(gMovePrepCount, 64, @SimPoolMovePrepWorker, @MovePrepCtx);
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_PHASE0_MOVEPREP, SubT1 - SubT0);
      end;
    end
    else if gMovePrepCount > 0 then
    begin
      for I := 0 to gMovePrepCount - 1 do
      begin
        if gMovePrepObjs[I] <> nil then
          gMovePrepObjs[I].FSimPoolPrepIdx := -1;
        gMovePrepObjs[I] := nil;
      end;
      gMovePrepCount := 0;
    end;

    { Phase 1 (exact vanilla serial order): run StateMachine + validated MovePrep apply }
    StatUnits := 0;
    StatPrepHit := 0;
    StatPrepMiss := 0;
    StatTailSer := 0;
    for I := 0 to ObjCount - 1 do
    begin
      SceneObj := TOSWBaseSceneObject(Objs^[I]);
      if SceneObj = nil then
        Continue;
      if SceneObj.ClassType = TXGameObject then
      begin
        Obj := TXGameObject(SceneObj);
        PrepIdx := Obj.FSimPoolPrepIdx;
        if (PrepIdx >= 0) and (PrepIdx < gMovePrepCount) and (gMovePrepObjs[PrepIdx] = Obj) then
        begin
          PrepPtr := @gMovePrepResults[PrepIdx];
          gMovePrepObjs[PrepIdx] := nil;
        end
        else
          PrepPtr := nil;
        Obj.FSimPoolPrepIdx := -1;

        if gScriptPerfCaptureActive and Obj.FActive and (Times.NewTime > Obj.FLastStateTime) then
        begin
          Inc(StatUnits);
          if (PrepPtr <> nil) and (PrepPtr^.Kind <> 0) then
            Inc(StatPrepHit)
          else if (Obj.FMoveData <> nil) and (Obj.FMoveData.FMode <> mmNone) then
            Inc(StatPrepMiss);
        end;

        TailMode := Obj.DoProgressWithPrep(Times, PrepPtr);
        if TailMode <> SIMPOOL_TAIL_NONE then
        begin
          if gSimPoolTailCount >= Length(gSimPoolTailObjs) then
          begin
            SetLength(gSimPoolTailObjs, gSimPoolTailCount + 256);
            SetLength(gSimPoolTailModes, Length(gSimPoolTailObjs));
            SetLength(gSimPoolSerialFlags, Length(gSimPoolTailObjs));
          end;
          gSimPoolTailObjs[gSimPoolTailCount] := Obj;
          gSimPoolTailModes[gSimPoolTailCount] := TailMode;
          gSimPoolSerialFlags[gSimPoolTailCount] := 0;
          Obj.FSimPoolTailIdx := gSimPoolTailCount;
          Inc(gSimPoolTailCount);
        end;
      end
      else
        SceneObj.DoProgress(Times);
    end;

    { Phase 2 (16-core parallel): rebuild matrices + MiniMapPrimitiveBehaviour + Actor FProgressTimes }
    if gSimPoolTailCount > 0 then
    begin
      if SpacePart <> nil then
        ParentAbsMat := SpacePart.AbsoluteMatrixAsAddress^;
      PoolCtx.Objs := PSimPoolObjArray(@gSimPoolTailObjs[0]);
      PoolCtx.TailModes := PSimPoolFlagArray(@gSimPoolTailModes[0]);
      PoolCtx.SerialFlags := PSimPoolFlagArray(@gSimPoolSerialFlags[0]);
      PoolCtx.Times := Times;
      PoolCtx.TimeFactor := TimeFactor;
      PoolCtx.SpacePart := SpacePart;
      PoolCtx.ParentAbsMat := ParentAbsMat;
      if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      if gSimPoolTailCount >= 128 then
        FramePoolParallelFor(gSimPoolTailCount, 64, @SimPoolTailWorker, @PoolCtx)
      else
        SimPoolTailWorker(0, gSimPoolTailCount, 0, @PoolCtx);
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_PHASE2_TAIL_MT, SubT1 - SubT0);
      end;

      { Phase 3 (main thread): only units needing lazy MiniMap primitive creation }
      if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      for I := 0 to gSimPoolTailCount - 1 do
      begin
        Flag := gSimPoolSerialFlags[I];
        if Flag = 0 then Continue;
        if gScriptPerfCaptureActive then Inc(StatTailSer);
        Obj := gSimPoolTailObjs[I];
        if (Obj = nil) or (not Obj.FActive) then
          Continue;
        Obj.FinishBehavioursEffectsSerial(Times);
      end;
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_PHASE3_TAIL_SER, SubT1 - SubT0);
      end;
    end;

    if gScriptPerfCaptureActive and (StatUnits > 0) then
      ScriptPerfRecordSimUnitCounters(StatUnits, StatPrepHit, StatPrepMiss, gSimPoolTailCount, StatTailSer);
  finally
    for I := 0 to gSimPoolTailCount - 1 do
      if gSimPoolTailObjs[I] <> nil then
      begin
        gSimPoolTailObjs[I].FSimPoolTailIdx := -1;
        gSimPoolTailObjs[I] := nil;
      end;
    gSimPoolTailCount := 0;
    for I := 0 to gMovePrepCount - 1 do
      if gMovePrepObjs[I] <> nil then
      begin
        gMovePrepObjs[I].FSimPoolPrepIdx := -1;
        gMovePrepObjs[I] := nil;
      end;
    gMovePrepCount := 0;
    gSimPoolActive := False;
  end;
end;
{$ENDIF}

{ @routine $78DA14 TXProgressSection_DoProgress }
procedure TXProgressSection.DoProgress(const Times: TProgressTimes);
var
  WholeIntervals, I, First, Interval: Integer;
  Obj: TXGameObject;
  Fraction: Single;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  NeedCap, PrepIdx: Integer;
  Flag, TailMode: Byte;
  TimeFactor: Single;
  SpacePart: TOSWBaseSceneObject;
  ParentAbsMat: TMatrix;
  TerrainObj: TXTerrain;
  GroundRC: TOnRayCast;
  GroundCode: Pointer;
  PrepPtr: PMovePrepResult;
  MovePrepCtx: TSimPoolMovePrepCtx;
  PoolCtx: TSimPoolWorkerCtx;
  SubT0, SubT1: Int64;
  StatUnits, StatPrepHit, StatPrepMiss, StatTailSer: Integer;
  {$ENDIF}
begin
  if FInterval <= 0 then Exit;
  FElapsed := FElapsed + (Times.DeltaTime * 1000 * GetDateTimeManager.GetCurrentIntervalFactor) / FInterval;
  FProgressTimes.NewTime := Times.NewTime;
  FProgressTimes.DeltaTime := FProgressTimes.DeltaTime + Times.DeltaTime;
  if (FElapsed > 1) or (FRemaining > 0) then
  begin
    if (FRemaining = 0) or (FRemaining > FObjects.Count) then FRemaining := FObjects.Count;
    First := MaxInteger(0, FRemaining - FOwner.FSectionMax);
    if GetProgressMaxDisabled then
    begin
      First := 0;
      FRemaining := FObjects.Count;
    end;
    {$IFDEF FPC}
    if FElapsed > 1000 then FElapsed := 1;
    {$ENDIF}
    Fraction := Frac(FElapsed);
    WholeIntervals := OSWGeometry.Trunc(FElapsed);
    if FOwner.FUpdateIntervals then
    begin
      for I := FRemaining - 1 downto First do
      begin
        if I >= FObjects.Count then Continue;
        Obj := TXGameObject(FObjects.List^[I]);
        Interval := FOwner.GetIntervalGameObject(Obj);
        if Interval <> FInterval then
        begin
          Delete(I);
          FOwner.GetOrAddProgressSectionByInterval(Interval).Add(Obj);
        end;
        Obj.DoPlayerProgress(FProgressTimes);
      end;
      if First = 0 then FOwner.FUpdateIntervals := False;
    end
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    else if (not gSimDecoupleBlocked) and gPortSettings.MtSimPool and (not gSimPoolActive) and
            ((FRemaining - First) >= 128) and (FramePoolWorkerCount > 0) then
    begin
      NeedCap := FRemaining - First;
      if Length(gSimPoolTailObjs) < NeedCap then
      begin
        SetLength(gSimPoolTailObjs, NeedCap + (NeedCap shr 2));
        SetLength(gSimPoolTailModes, Length(gSimPoolTailObjs));
        SetLength(gSimPoolSerialFlags, Length(gSimPoolTailObjs));
      end;
      if Length(gMovePrepObjs) < NeedCap then
      begin
        SetLength(gMovePrepObjs, NeedCap + (NeedCap shr 2));
        SetLength(gMovePrepResults, Length(gMovePrepObjs));
      end;
      gSimPoolTailCount := 0;
      gMovePrepCount := 0;
      gSimPoolSection := Self;
      gSimPoolActive := True;
      try
        TimeFactor := GetDateTimeManager.GetCurrentIntervalFactor;
        SpacePart := FOwner.FOwner.GetSpacePartition;
        if SpacePart <> nil then
          ParentAbsMat := SpacePart.AbsoluteMatrixAsAddress^
        else
          ParentAbsMat := IdentityHmgMatrix;

        { Phase 0 (parallel read-only pre-pass): precompute movement step, terrain height,
          facing vectors, and Local/Absolute matrices for moving units across all CPU cores. }
        for I := FRemaining - 1 downto First do
          if I < FObjects.Count then
          begin
            Obj := TXGameObject(FObjects.List^[I]);
            if Obj.FActive and (FProgressTimes.NewTime > Obj.FLastStateTime) and
               (Obj.FMoveData <> nil) and (Obj.FMoveData.FOwner = Obj) and
               (Obj.FMoveData.FMode <> mmNone) and (Obj.FMoveData.FFormationIndex < 0) and
               (not (ocCollision in Obj.FChanges)) and (Obj.FSimPoolPrepIdx < 0) then
            begin
              if gMovePrepCount >= Length(gMovePrepObjs) then
              begin
                SetLength(gMovePrepObjs, gMovePrepCount + 256);
                SetLength(gMovePrepResults, Length(gMovePrepObjs));
              end;
              gMovePrepObjs[gMovePrepCount] := Obj;
              Obj.FSimPoolPrepIdx := gMovePrepCount;
              Inc(gMovePrepCount);
            end;
          end;

        if gMovePrepCount >= 128 then
        begin
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          TerrainObj := nil;
          GroundCode := nil;
          if (gProject <> nil) and (gProject.GetTerrain <> nil) then
          begin
            TerrainObj := gProject.GetTerrain;
            GroundRC := TerrainObj.GetOnRayCastGround;
            GroundCode := TMethod(GroundRC).Code;
          end;
          MovePrepCtx.Objs := PSimPoolObjArray(@gMovePrepObjs[0]);
          MovePrepCtx.Results := PSimPoolMovePrepArray(@gMovePrepResults[0]);
          MovePrepCtx.Times := FProgressTimes;
          MovePrepCtx.TimeFactor := TimeFactor;
          MovePrepCtx.TerrainObj := TerrainObj;
          MovePrepCtx.GroundRayCastCode := GroundCode;
          MovePrepCtx.SpacePart := SpacePart;
          MovePrepCtx.ParentAbsMat := ParentAbsMat;
          MovePrepCtx.TerrainGen := gTerrainHeightGen;
          MovePrepCtx.AnimationMode := True;
          FramePoolParallelFor(gMovePrepCount, 64, @SimPoolMovePrepWorker, @MovePrepCtx);
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_PHASE0_MOVEPREP, SubT1 - SubT0);
          end;
        end
        else if gMovePrepCount > 0 then
        begin
          for I := 0 to gMovePrepCount - 1 do
          begin
            if gMovePrepObjs[I] <> nil then
              gMovePrepObjs[I].FSimPoolPrepIdx := -1;
            gMovePrepObjs[I] := nil;
          end;
          gMovePrepCount := 0;
        end;

        { Phase 1 (main thread, exact descending order): run state machines and apply
          movement in exact original order (consuming validated MovePrep results), then
          enqueue BOTH stationary idle AND moving/fighting units for parallel anim+matrix tail. }
        StatUnits := 0;
        StatPrepHit := 0;
        StatPrepMiss := 0;
        StatTailSer := 0;
        for I := FRemaining - 1 downto First do
          if I < FObjects.Count then
          begin
            Obj := TXGameObject(FObjects.List^[I]);
            PrepIdx := Obj.FSimPoolPrepIdx;
            if (PrepIdx >= 0) and (PrepIdx < gMovePrepCount) and (gMovePrepObjs[PrepIdx] = Obj) then
            begin
              PrepPtr := @gMovePrepResults[PrepIdx];
              gMovePrepObjs[PrepIdx] := nil;
            end
            else
              PrepPtr := nil;
            Obj.FSimPoolPrepIdx := -1;

            if gScriptPerfCaptureActive then
            begin
              Inc(StatUnits);
              if (PrepPtr <> nil) and (PrepPtr^.Kind <> 0) then
                Inc(StatPrepHit)
              else if (Obj.FMoveData <> nil) and (Obj.FMoveData.FMode <> mmNone) then
                Inc(StatPrepMiss);
            end;

            TailMode := Obj.DoPlayerProgressPhase1(FProgressTimes, TimeFactor, PrepPtr);
            if (TailMode <> SIMPOOL_TAIL_NONE) and (Obj.FSimPoolTailIdx < 0) then
            begin
              if gSimPoolTailCount >= Length(gSimPoolTailObjs) then
              begin
                SetLength(gSimPoolTailObjs, gSimPoolTailCount + 256);
                SetLength(gSimPoolTailModes, Length(gSimPoolTailObjs));
                SetLength(gSimPoolSerialFlags, Length(gSimPoolTailObjs));
              end;
              gSimPoolTailObjs[gSimPoolTailCount] := Obj;
              gSimPoolTailModes[gSimPoolTailCount] := TailMode;
              Obj.FSimPoolTailIdx := gSimPoolTailCount;
              Inc(gSimPoolTailCount);
            end;
          end;

        if gSimPoolTailCount > 0 then
        begin
          { Phase 2 (parallel across worker pool): isolated stationary movement tail,
            dirty Local/Absolute matrix + direction cache rebuild, and thread-safe
            per-proxy animation progress for ALL eligible idle, moving, and fighting units. }
          if SpacePart <> nil then
            ParentAbsMat := SpacePart.AbsoluteMatrixAsAddress^;
          PoolCtx.Objs := PSimPoolObjArray(@gSimPoolTailObjs[0]);
          PoolCtx.TailModes := PSimPoolFlagArray(@gSimPoolTailModes[0]);
          PoolCtx.SerialFlags := PSimPoolFlagArray(@gSimPoolSerialFlags[0]);
          PoolCtx.Times := FProgressTimes;
          PoolCtx.TimeFactor := TimeFactor;
          PoolCtx.SpacePart := SpacePart;
          PoolCtx.ParentAbsMat := ParentAbsMat;
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          if gSimPoolTailCount >= 128 then
            FramePoolParallelFor(gSimPoolTailCount, 64, @SimPoolTailWorker, @PoolCtx)
          else
            SimPoolTailWorker(0, gSimPoolTailCount, 0, @PoolCtx);
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_PHASE2_TAIL_MT, SubT1 - SubT0);
          end;

          { Phase 3 (main thread, exact descending order): finish units requiring serial
            animation callbacks, blending, or full movement/effects tail. }
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          for I := 0 to gSimPoolTailCount - 1 do
          begin
            Flag := gSimPoolSerialFlags[I];
            if Flag = 0 then Continue;
            if gScriptPerfCaptureActive then Inc(StatTailSer);
            Obj := gSimPoolTailObjs[I];
            if (Obj = nil) or (not Obj.FActive) then
              Continue;
            if Flag = 3 then
              Obj.FActor.DoProgressFrameAnimation(FProgressTimes)
            else if Flag = 5 then
              Obj.FinishBehavioursEffectsSerial(FProgressTimes)
            else if Flag = 6 then
            begin
              Obj.FActor.DoProgressFrameAnimation(FProgressTimes);
              Obj.FinishBehavioursEffectsSerial(FProgressTimes);
            end
            else if FProgressTimes.NewTime > Obj.FLastStateTime then
            begin
              if Flag = 1 then
              begin
                Obj.FActor.DoProgressFrameAnimation(FProgressTimes);
                Obj.FinishBehavioursEffectsSerial(FProgressTimes);
                Obj.FLastStateTime := FProgressTimes.NewTime;
              end
              else if Flag = 4 then
              begin
                Obj.FinishBehavioursEffectsSerial(FProgressTimes);
                Obj.FLastStateTime := FProgressTimes.NewTime;
              end
              else
                Obj.FinishPlayerProgressTailSerial(FProgressTimes);
            end;
          end;
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_PHASE3_TAIL_SER, SubT1 - SubT0);
          end;
        end;
        if gScriptPerfCaptureActive then
          ScriptPerfRecordSimUnitCounters(StatUnits, StatPrepHit, StatPrepMiss, gSimPoolTailCount, StatTailSer);
      finally
        for I := 0 to gSimPoolTailCount - 1 do
          if gSimPoolTailObjs[I] <> nil then
          begin
            gSimPoolTailObjs[I].FSimPoolTailIdx := -1;
            gSimPoolTailObjs[I] := nil;
          end;
        for I := 0 to gMovePrepCount - 1 do
          if gMovePrepObjs[I] <> nil then
          begin
            gMovePrepObjs[I].FSimPoolPrepIdx := -1;
            gMovePrepObjs[I] := nil;
          end;
        gSimPoolTailCount := 0;
        gMovePrepCount := 0;
        gSimPoolSection := nil;
        gSimPoolActive := False;
      end;
    end
    {$ENDIF}
    else
      for I := FRemaining - 1 downto First do
        if I < FObjects.Count then
          TXGameObject(FObjects.List^[I]).DoPlayerProgress(FProgressTimes);
    if FElapsed > 1 then FElapsed := Fraction;
    FRemaining := First;
    if FRemaining = 0 then
    begin
      FProgressTimes.DeltaTime := 0;
      if FObjects.Count > 0 then
      begin
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        {$ENDIF}
        DoOnReachedFunc;
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_PHASE3_TAIL_SER, SubT1 - SubT0);
        end;
        {$ENDIF}
      end;
    end;
  end;
end;
{ @end $78DA14 }

{ @routine $78DBA8 TXProgressSection_Add }
function TXProgressSection.Add(Obj: TXGameObject): Integer;
begin
  if Assigned(Obj.FProgressSection) then
    TXProgressSection(Obj.FProgressSection).Remove(Obj);
  Result := FObjects.Add(Obj);
  Obj.FProgressSection := Self;
end;
{ @end $78DBA8 }

{ @routine $78DBD4 TXProgressSection_Count }
function TXProgressSection.Count: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $78DBD4 }

function TXProgressSection.IndexOf(Obj: TXGameObject): Integer;
begin
  Result := FObjects.IndexOf(Obj);
end;

{ @routine $78DBDC TXProgressSection_Clear }
procedure TXProgressSection.Clear;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do Delete(I);
end;
{ @end $78DBDC }

{ @routine $78DC04 TXProgressSection_Delete }
procedure TXProgressSection.Delete(Index: Integer);
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  Obj: TXGameObject;
{$ENDIF}
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  Obj := TXGameObject(FObjects.List^[Index]);
  if gSimPoolActive and (gSimPoolSection = Self) then
    InvalidateSimPoolTailObject(Obj);
  Obj.FProgressSection := nil;
  {$ELSE}
  TXGameObject(FObjects.List^[Index]).FProgressSection := nil;
  {$ENDIF}
  FObjects.Delete(Index);
end;
{ @end $78DC04 }

{ @routine $78DC24 TXProgressSection_Remove }
procedure TXProgressSection.Remove(Obj: TXGameObject);
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if gSimPoolActive and (gSimPoolSection = Self) then
    InvalidateSimPoolTailObject(Obj);
  {$ENDIF}
  FObjects.Remove(Obj);
  Obj.FProgressSection := nil;
end;
{ @end $78DC24 }

{ @routine $78DC3C TXProgressPartition_GetGameObject }
function TXProgressPartition.GetGameObject(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then Result := TXGameObject(FObjects.List^[Index]) else Result := nil;
end;
{ @end $78DC3C }

procedure TXProgressPartition.SetGameObject(Index: Integer; Obj: TXGameObject);
begin
  if (Index >= 0) and (Index < FObjects.Count) then FObjects.List^[Index] := Obj;
end;

{ @routine $78DC58 TXProgressPartition_GetGameObjectByCustomName }
function TXProgressPartition.GetGameObjectByCustomName(Name: AnsiString): TXGameObject;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to FObjects.Count - 1 do
    if SameText(TXGameObject(FObjects.List^[Index]).GetCustomName, Name) then
    begin
      Result := TXGameObject(FObjects.List^[Index]);
      Break;
    end;
end;
{ @end $78DC58 }

procedure TXProgressPartition.SetGameObjectByCustomName(Name: AnsiString; Obj: TXGameObject);
var
  Index: Integer;
begin
  Index := IndexOfByCustomName(Name);
  if Index >= 0 then SetGameObject(Index, Obj);
end;

{ @routine $78DCF8 TXProgressPartition_GetIntervalGameObject }
function TXProgressPartition.GetIntervalGameObject(Obj: TXGameObject): Integer;
begin
  with Obj.FObjectData.FStateMachine do
    if FEnabled and ((FProgressOption = smpoAlways) or ((FProgressOption = smpoActive) and FActive)) then
      Result := FInterval
    else
      Result := 0;
end;
{ @end $78DCF8 }

{ @routine $78DD20 TXProgressPartition_GetOrAddProgressSectionByInterval }
function TXProgressPartition.GetOrAddProgressSectionByInterval(Interval: Integer): TXProgressSection;
begin
  Result := GetProgressSectionByInterval(Interval);
  if Result = nil then Result := AddProgressSectionByInterval(Interval);
end;
{ @end $78DD20 }

{ @routine $78DD40 TXProgressPartition_GetOrAddProgressSectionIndexByInterval }
function TXProgressPartition.GetOrAddProgressSectionIndexByInterval(Interval: Integer): Integer;
begin
  Result := GetProgressSectionIndexByInterval(Interval);
  if Result = -1 then Result := AddProgressSectionIndexByInterval(Interval);
end;
{ @end $78DD40 }

{ @routine $78DD60 TXProgressPartition_ClearProgressSection }
procedure TXProgressPartition.ClearProgressSection;
var
  I: Integer;
begin
  for I := FSections.Count - 1 downto 0 do RemoveProgressSection(I);
  FObjects.Clear;
  if Assigned(FSavedCallbacks) then FreeAndNil(FSavedCallbacks);
end;
{ @end $78DD60 }

{ @routine $78DD98 TXProgressPartition_ClearEmptyProgressSection }
procedure TXProgressPartition.ClearEmptyProgressSection;
var
  I: Integer;
begin
  for I := FSections.Count - 1 downto 0 do
    if GetProgressSection(I).Count = 0 then RemoveProgressSection(I);
end;
{ @end $78DD98 }

procedure TXProgressPartition.RemoveProgressSectionByInterval(Interval: Integer);
var
  Section: TXProgressSection;
begin
  Section := GetProgressSectionByInterval(Interval);
  if Section <> nil then
  begin
    FSections.Remove(Section);
    Section.Destroy;
  end;
end;

{ @routine $78DDCC TXProgressPartition_RemoveProgressSection }
procedure TXProgressPartition.RemoveProgressSection(Index: Integer);
var
  Section: TXProgressSection;
begin
  Section := GetProgressSection(Index);
  if Assigned(Section) then
  begin
    FSections.Delete(Index);
    Section.Destroy;
  end;
end;
{ @end $78DDCC }

{ @routine $78DDFC TXProgressPartition_GetProgressSection }
function TXProgressPartition.GetProgressSection(Index: Integer): TXProgressSection;
begin
  if (Index >= 0) and (Index < CountProgressSections) then Result := TXProgressSection(FSections.List^[Index]) else Result := nil;
end;
{ @end $78DDFC }

{ @routine $78DE24 TXProgressPartition_GetProgressSectionByInterval }
function TXProgressPartition.GetProgressSectionByInterval(Interval: Integer): TXProgressSection;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to CountProgressSections - 1 do
    if GetProgressSection(I).FInterval = Interval then
    begin
      Result := GetProgressSection(I);
      Break;
    end;
end;
{ @end $78DE24 }

{ @routine $78DE6C TXProgressPartition_GetProgressSectionIndexByInterval }
function TXProgressPartition.GetProgressSectionIndexByInterval(Interval: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to CountProgressSections - 1 do
    if GetProgressSection(I).FInterval = Interval then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $78DE6C }

{ @routine $78DEB0 TXProgressPartition_AddProgressSectionByInterval }
function TXProgressPartition.AddProgressSectionByInterval(Interval: Integer): TXProgressSection;
begin
  Result := TXProgressSection.Create(Self, Interval);
  FSections.Add(Result);
end;
{ @end $78DEB0 }

{ @routine $78DED4 TXProgressPartition_AddProgressSectionIndexByInterval }
function TXProgressPartition.AddProgressSectionIndexByInterval(Interval: Integer): Integer;
begin
  Result := FSections.Add(TXProgressSection.Create(Self, Interval));
end;
{ @end $78DED4 }

{ @routine $78DEF8 TXProgressPartition_CountProgressSections }
function TXProgressPartition.CountProgressSections: Integer;
begin
  Result := FSections.Count;
end;
{ @end $78DEF8 }

{ @routine $78DF00 TXProgressPartition_GetDateTimeManager }
function TXProgressPartition.GetDateTimeManager: TXDateTimeManager;
begin
  Result := FOwner.GetDateTimeManager;
end;
{ @end $78DF00 }

{ @routine $78DF0C TXProgressPartition_Create }
constructor TXProgressPartition.Create(AOwner: TXPlayer);
begin
  FSections := TPersistentObjectList.Create;
  FSections.ReleaseStorageOnClear := False;
  FObjects := TPersistentObjectList.Create;
  FObjects.ReleaseStorageOnClear := False;
  FOwner := AOwner;
  FUpdateIntervals := True;
  FAutoClear := True;
  FAutoClearInterval := 60000;
  FAutoClearTime := 0;
  FSavedCallbacks := nil;
  FSectionMax := gProgressSectionMax;
end;
{ @end $78DF0C }

{ @routine $78DF94 TXProgressPartition_Destroy }
destructor TXProgressPartition.Destroy;
begin
  ClearProgressSection;
  FSections.Destroy;
  FObjects.Destroy;
  inherited Destroy;
end;
{ @end $78DF94 }

procedure TXProgressPartition.Assign(Source: TXProgressPartition);
var
  I: Integer;
begin
  if Source <> nil then
  begin
    ClearProgressSection;
    FUpdateIntervals := Source.FUpdateIntervals;
    FAutoClear := Source.FAutoClear;
    FAutoClearInterval := Source.FAutoClearInterval;
    FAutoClearTime := Source.FAutoClearTime;
    FSectionMax := Source.FSectionMax;
    for I := Source.FObjects.Count - 1 downto 0 do Add(TXGameObject(Source.FObjects.List^[I]));
  end;
end;

{ @routine $78DFD4 TXProgressPartition_DoProgress }
procedure TXProgressPartition.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  if FAutoClear then
  begin
    if FAutoClearInterval <= 0 then Exit;
    FAutoClearTime := FAutoClearTime + (Times.DeltaTime * 1000 * GetDateTimeManager.GetCurrentIntervalFactor) / FAutoClearInterval;
    if FAutoClearTime > 1 then
    begin
      ClearEmptyProgressSection;
      FAutoClearTime := 0;
    end;
  end;
  for I := CountProgressSections - 1 downto 0 do GetProgressSection(I).DoProgress(Times);
end;
{ @end $78DFD4 }

{ @routine $78E054 TXProgressPartition_Update }
procedure TXProgressPartition.Update(Obj: TXGameObject);
var
  Interval: Integer;
  AlreadyInSelf: Boolean;
begin
  if (Obj.FOwnerPlayer <> FOwner) and Assigned(Obj.FOwnerPlayer) then
    TXPlayer(Obj.FOwnerPlayer).FObjectPartition.Remove(Obj);
  Interval := GetIntervalGameObject(Obj);
  AlreadyInSelf := Assigned(Obj.FProgressSection) and
    (TXProgressSection(Obj.FProgressSection).FOwner = Self);
  if AlreadyInSelf and (TXProgressSection(Obj.FProgressSection).FInterval = Interval) then
    Exit;
  GetOrAddProgressSectionByInterval(Interval).Add(Obj);
  if not AlreadyInSelf and (FObjects.IndexOf(Obj) = -1) then FObjects.Add(Obj);
end;
{ @end $78E054 }

{ @routine $78E0A8 TXProgressPartition_Add }
function TXProgressPartition.Add(Obj: TXGameObject): Integer;
var
  Index, Interval: Integer;
begin
  if (Obj.FOwnerPlayer <> FOwner) and Assigned(Obj.FOwnerPlayer) then
    TXPlayer(Obj.FOwnerPlayer).FObjectPartition.Remove(Obj);
  Interval := GetIntervalGameObject(Obj);
  GetOrAddProgressSectionByInterval(Interval).Add(Obj);
  Index := FObjects.IndexOf(Obj);
  if Index = -1 then
    Result := FObjects.Add(Obj)
  else
    Result := Index;
end;
{ @end $78E0A8 }

{ @routine $78E100 TXProgressPartition_Count }
function TXProgressPartition.Count: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $78E100 }

{ @routine $78E108 TXProgressPartition_IndexOf }
function TXProgressPartition.IndexOf(Obj: TXGameObject): Integer;
begin
  Result := FObjects.IndexOf(Obj);
end;
{ @end $78E108 }

function TXProgressPartition.IndexOfByCustomName(const Name: AnsiString): Integer;
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to FObjects.Count - 1 do
    if SameText(TXGameObject(FObjects.List^[Index]).GetCustomName, Name) then
    begin
      Result := Index;
      Break;
    end;
end;

procedure TXProgressPartition.Clear;
begin
  ClearProgressSection;
end;

{ @routine $78E114 TXProgressPartition_Delete }
procedure TXProgressPartition.Delete(Index: Integer);
var
  Obj: TXGameObject;
begin
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    Obj := TXGameObject(FObjects.List^[Index]);
    if Assigned(Obj.FProgressSection) then TXProgressSection(Obj.FProgressSection).Remove(Obj);
    FObjects.Delete(Index);
  end;
end;
{ @end $78E114 }

{ @routine $78E14C TXProgressPartition_Remove }
procedure TXProgressPartition.Remove(Obj: TXGameObject);
var
  Index: Integer;
begin
  Index := IndexOf(Obj);
  if Index >= 0 then Delete(Index);
end;
{ @end $78E14C }

{ @routine $78E168 TXProgressPartition_StoreReachedFuncNames }
procedure TXProgressPartition.StoreReachedFuncNames;
var
  I: Integer;
begin
  if not Assigned(FSavedCallbacks) then FSavedCallbacks := TStringList.Create;
  FSavedCallbacks.Clear;
  FSavedCallbacks.Capacity := FSections.Count;
  for I := 0 to FSections.Count - 1 do
    FSavedCallbacks.Add(TXProgressSection(FSections.List^[I]).GetOnReachedName);
end;
{ @end $78E168 }

{ @routine $78E1FC TXProgressPartition_RestoreReachedFuncNames }
procedure TXProgressPartition.RestoreReachedFuncNames;
var
  I: Integer;
begin
  if Assigned(FSavedCallbacks) and (FSavedCallbacks.Count = FSections.Count) then
    for I := 0 to FSections.Count - 1 do
      if FSavedCallbacks[I] <> '' then
        TXProgressSection(FSections.List^[I]).SetOnReachedName(FSavedCallbacks[I]);
  if Assigned(FSavedCallbacks) then FreeAndNil(FSavedCallbacks);
end;
{ @end $78E1FC }

{ @routine $78E2B0 TXPlayer_GetPlayerIndex }
function TXPlayer.GetPlayerIndex: Integer;
begin
  Result := FOwner.IndexOf(Self);
end;
{ @end $78E2B0 }

{ @routine $78E2BC TXPlayer_GetRandomValue }
function TXPlayer.GetRandomValue: Single;
begin
  Result := FRandomSeed / 233280;
end;
{ @end $78E2BC }

{ @routine $78E2D4 TXPlayer_GetWorld }
function TXPlayer.GetWorld: TXWorld;
begin
  Result := FOwner.GetWorld;
end;
{ @end $78E2D4 }

{ @routine $78E2E0 TXPlayer_GetRaces }
function TXPlayer.GetRaces: TXRaces;
begin
  Result := FOwner.GetRaces;
end;
{ @end $78E2E0 }

{ @routine $78E2EC TXPlayer_GetProjectMode }
function TXPlayer.GetProjectMode: TXProjectMode;
begin
  Result := TXProject(FOwner.Project).FProjectMode;
end;
{ @end $78E2EC }

{ @routine $78E2F8 TXPlayer_GetEnabled }
function TXPlayer.GetEnabled: Boolean;
begin
  if (GetDateTimeManager <> nil) and (GetSpacePartition <> nil) and Assigned(FRace) then Result := FEnabled else Result := False;
end;
{ @end $78E2F8 }

{ @routine $78E320 TXPlayer_SetPlayerRace }
procedure TXPlayer.SetPlayerRace(Value: TXRace);
begin
  if (Value <> FRace) and Assigned(Value) then
  begin
    FRace := Value;
    SetGlobalStateMachine(FRace.FGlobalStateMachine);
    SetGroupsStateMachine(FRace.FGroupsStateMachine);
    FsGlobalStateMachineEnabled := FRace.FGlobalStateMachineEnabled;
    FGroupsStateMachineEnabled := FRace.FGroupsStateMachineEnabled;
    SetGlobalStateMachineInterval(FRace.FGlobalStateMachineInterval);
    SetGroupsStateMachineInterval(FRace.FGroupsStateMachineInterval);
    FGlobalStateElapsed := 0;
    FGroupsStateElapsed := 0;
  end;
end;
{ @end $78E320 }

{ @routine $78E380 TXPlayer_GetFriendPlayer }
function TXPlayer.GetFriendPlayer(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < CountOfFriendPlayers) then
    Result := TXPlayer(FAllies[Index])
  else
    Result := nil;
end;
{ @end $78E380 }

{ @routine $78E3A8 TXPlayer_GetEnemyPlayer }
function TXPlayer.GetEnemyPlayer(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < CountOfEnemyPlayers) then
    Result := TXPlayer(FEnemies[Index])
  else
    Result := nil;
end;
{ @end $78E3A8 }

{ @routine $78E3D0 TXPlayer_GetSpacePartition }
function TXPlayer.GetSpacePartition: TXSpacePartition;
begin
  Result := FOwner.GetSpacePartition;
end;
{ @end $78E3D0 }

{ @routine $78E3DC TXPlayer_GetDateTimeManager }
function TXPlayer.GetDateTimeManager: TXDateTimeManager;
begin
  Result := FOwner.GetDateTimeManager;
end;
{ @end $78E3DC }

{ @routine $78E3E8 TXPlayer_GetGameObject }
function TXPlayer.GetGameObject(Index: Integer): TXGameObject;
begin
  Result := FObjectPartition.GetGameObject(Index);
end;
{ @end $78E3E8 }

{ @routine $78E3F4 TXPlayer_GetGameObjectByCustomName }
function TXPlayer.GetGameObjectByCustomName(Name: AnsiString): TXGameObject;
begin
  Result := FObjectPartition.GetGameObjectByCustomName(Name);
end;
{ @end $78E3F4 }

{ @routine $78E444 TXPlayer_SetControlMode }
procedure TXPlayer.SetControlMode(controlmode: TXControlMode);
begin
  FControlModeInt := controlmode;
end;
{ @end $78E444 }

{ @routine $78E448 TXPlayer_SetUpdateSection }
procedure TXPlayer.SetUpdateSection(Value: Boolean);
begin
  FObjectPartition.FUpdateIntervals := Value;
end;
{ @end $78E448 }

{ @routine $78E450 TXPlayer_SetAutoClearSection }
procedure TXPlayer.SetAutoClearSection(Val: Boolean);
begin
  FObjectPartition.FAutoClear := Val;
end;
{ @end $78E450 }

{ @routine $78E458 TXPlayer_SetAutoClearInterval }
procedure TXPlayer.SetAutoClearInterval(Val: Integer);
begin
  FObjectPartition.FAutoClearInterval := Val;
end;
{ @end $78E458 }

function TXPlayer.GetUpdateSection: Boolean;
begin
  Result := FObjectPartition.FUpdateIntervals;
end;

{ @routine $78E460 TXPlayer_GetAutoClearSection }
function TXPlayer.GetAutoClearSection: Boolean;
begin
  Result := FObjectPartition.FAutoClear;
end;
{ @end $78E460 }

{ @routine $78E468 TXPlayer_GetAutoClearInterval }
function TXPlayer.GetAutoClearInterval: Integer;
begin
  Result := FObjectPartition.FAutoClearInterval;
end;
{ @end $78E468 }

{ @routine $78E470 TXPlayer_SetGlobalStateMachine }
procedure TXPlayer.SetGlobalStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Assign(Value);
  Pointer(FStateMachine.FTagObjectByStateMachine) := Self;
end;
{ @end $78E470 }

{ @routine $78E484 TXPlayer_SetGroupsStateMachine }
procedure TXPlayer.SetGroupsStateMachine(Value: TXStateMachine);
begin
  FGroupsStateMachine.Assign(Value);
  Pointer(FGroupsStateMachine.FTagObjectByStateMachine) := Self;
end;
{ @end $78E484 }

{ @routine $78E498 TXPlayer_SetGlobalStateMachineInterval }
procedure TXPlayer.SetGlobalStateMachineInterval(Value: Integer);
begin
  if Value > 0 then FGlobalStateMachineInterval := Value;
end;
{ @end $78E498 }

{ @routine $78E4A0 TXPlayer_SetGroupsStateMachineInterval }
procedure TXPlayer.SetGroupsStateMachineInterval(Value: Integer);
begin
  if Value > 0 then FGroupsStateMachineInterval := Value;
end;
{ @end $78E4A0 }

function TXPlayer.GetScenarioList: TXScenarioList;
begin
  Result := FOwner.FScenarios;
end;

{ @routine $78E4A8 TXPlayer_GetScenario }
function TXPlayer.GetScenario: TXScenario;
begin
  Result := FOwner.FScenarios.GetCurrentScenario;
end;
{ @end $78E4A8 }

{ @routine $78E4B4 TXPlayer_GetScenarioProgressMode }
function TXPlayer.GetScenarioProgressMode: TXScenarioProgressMode;
begin
  Result := FOwner.FScenarios.GetCurrentScenarioProgressMode;
end;
{ @end $78E4B4 }

{ @routine $78E4C0 TXPlayer_Create }
constructor TXPlayer.Create(AOwner: TXPlayers);
begin
  FGlobalBeforeSaveStateName := 'OnBeforeSave';
  FGlobalAfterLoadStateName := 'OnAfterLoad';
  FGroupsBeforeSaveStateName := 'OnBeforeSave';
  FGroupsAfterLoadStateName := 'OnAfterLoad';
  StretchGroups := TXStretchGroupCollection.Create(Self);
  FOwner := AOwner;
  FStateMachine := TXStateMachine.Create;
  FGroupsStateMachine := TXStateMachine.Create;
  FsGlobalStateMachineEnabled := False;
  FGroupsStateMachineEnabled := False;
  FGlobalStateMachineInterval := 500;
  FGroupsStateMachineInterval := 500;
  if (FOwner.GetRaces <> nil) and (FOwner.GetRaces.Count > 0) then SetPlayerRace(FOwner.GetRaces.GetRaceByIndex(0));
  FCurrentPlayerName := 'Player' + IntToStr(FOwner.Count);
  FAllies := TPersistentObjectList.Create;
  FAllies.ReleaseStorageOnClear := False;
  FEnemies := TPersistentObjectList.Create;
  FEnemies.ReleaseStorageOnClear := False;
  FObjectPartition := TXProgressPartition.Create(Self);
  FControlModeInt := cmPlayer;
  FEnabled := True;
  FGroups := TXGroups.Create(Self);
  SetUpdateSection(FOwner.FUpdateProgressIntervals);
  SetAutoClearSection(FOwner.FProgressSectionAutoClear);
  SetAutoClearInterval(FOwner.FProgressSectionAutoClearInterval);
  FRandomSeed := Round(Random * 1024 * 1024);
  CastCubes2d6;
  Armies := TXArmies.Create;
  Armies.Player := Self;
  OpponentArmies := TXArmies.Create;
  OpponentArmies.Player := Self;
  FScheduleEnabled := True;
  FScheduledObjects := TPersistentObjectList.Create;
  FScheduledObjects.ReleaseStorageOnClear := False;
  FScheduledGroups := TPersistentObjectList.Create;
  FScheduledGroups.ReleaseStorageOnClear := False;
  FProgressOnLan := False;
  FProgressOnEdit := False;
  FProgressOnce := True;
end;
{ @end $78E4C0 }

{ @routine $78E738 TXPlayer_Destroy }
destructor TXPlayer.Destroy;
begin
  {$IFDEF CPUX86_64}
  ScriptUnregisterObj(FStateMachine);
  ScriptUnregisterObj(FGroupsStateMachine);
  ScriptUnregisterObj(Self);
  {$ENDIF}
  FScheduledGroups.Clear;
  FScheduledObjects.Clear;
  DestroyGameObjects;
  Armies.Destroy;
  OpponentArmies.Destroy;
  FGroups.Destroy;
  FAllies.Destroy;
  FEnemies.Destroy;
  FObjectPartition.Destroy;
  FStateMachine.Destroy;
  FGroupsStateMachine.Destroy;
  StretchGroups.Destroy;
  FScheduledObjects.Destroy;
  FScheduledGroups.Destroy;
  inherited Destroy;
end;
{ @end $78E738 }

procedure TXPlayer.Assign(Source: TXPlayer);
var
  I: Integer;
begin
  if Source <> nil then
  begin
    DestroyGameObjects;
    FRace := Source.FRace;
    FCurrentPlayerName := Source.FCurrentPlayerName;
    ClearFriendPlayers;
    for I := 0 to Source.CountOfFriendPlayers - 1 do IncludeFriendPlayer(Source.GetFriendPlayer(I));
    ClearEnemyPlayers;
    for I := 0 to Source.CountOfEnemyPlayers - 1 do IncludeEnemyPlayer(Source.GetEnemyPlayer(I));
    FControlModeInt := Source.FControlModeInt;
    SetUpdateSection(Source.GetUpdateSection);
    SetAutoClearSection(Source.GetAutoClearSection);
    SetAutoClearInterval(Source.GetAutoClearInterval);
    SetGlobalStateMachine(Source.FStateMachine);
    SetGroupsStateMachine(Source.FGroupsStateMachine);
    FsGlobalStateMachineEnabled := Source.FsGlobalStateMachineEnabled;
    FGroupsStateMachineEnabled := Source.FGroupsStateMachineEnabled;
    FGlobalStateMachineInterval := Source.FGlobalStateMachineInterval;
    FGroupsStateMachineInterval := Source.FGroupsStateMachineInterval;
    FGlobalStateElapsed := Source.FGlobalStateElapsed;
    FGroupsStateElapsed := Source.FGroupsStateElapsed;
    FEnabled := Source.FEnabled;
    for I := Source.CountOfGameObject - 1 downto 0 do Source.GetGameObject(I).SetPlayer(Self);
    FGroups.Assign(Source.FGroups);
    FProgressOnLan := Source.FProgressOnLan;
    FProgressOnEdit := Source.FProgressOnEdit;
    FProgressOnce := Source.FProgressOnce;
  end;
end;

{ @routine $78E7E4 TXPlayer_DoProgressMainThread }
procedure TXPlayer.DoProgressMainThread(const Times: TProgressTimes);
begin
  if GetEnabled and (FControlModeInt <> cmNone) and (GetProjectMode <> pmNone) then
  begin
    DoProgressDelayExecutes(Times);
    FObjectPartition.DoProgress(Times);
  end
  else if GetEnabled and (GetProjectMode <> pmNone) then DoProgressDelayExecutes(Times);
end;
{ @end $78E7E4 }

{ @routine $78E840 TXPlayer_DoProgressSecondThread }
procedure TXPlayer.DoProgressSecondThread(const Times: TProgressTimes);
begin
  if GetEnabled and (FControlModeInt <> cmNone) and (GetProjectMode <> pmNone) then
  begin
    if (TXProject(FOwner.Project).FRecordManager.CanProgress or FProgressOnLan) and
        ((GetProjectMode <> pmEdit) or FProgressOnEdit) and
        ((FControlModeInt = cmPC) or (FControlModeInt = cmPlayer)) then
    begin
      DoProgressGlobalStateMachine(Times);
      DoProgressGroupsStateMachine(Times);
    end;
  end;
end;
{ @end $78E840 }

{ @routine $78E8B0 TXPlayer_DoProgress }
procedure TXPlayer.DoProgress(const Times: TProgressTimes);
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  SubT0, SubT1: Int64;
{$ENDIF}
begin
  if GetEnabled and (FControlModeInt <> cmNone) and (GetProjectMode <> pmNone) then
  begin
    if (TXProject(FOwner.Project).FRecordManager.CanProgress or FProgressOnLan) and
        ((GetProjectMode <> pmEdit) or FProgressOnEdit) and
        ((FControlModeInt = cmPC) or (FControlModeInt = cmPlayer)) then
    begin
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      {$ENDIF}
      DoProgressGlobalStateMachine(Times);
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_GLOBAL_SM, SubT1 - SubT0);
        SubT0 := SubT1;
      end;
      {$ENDIF}
      DoProgressGroupsStateMachine(Times);
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_GROUPS_SM, SubT1 - SubT0);
      end;
      {$ENDIF}
    end;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    {$ENDIF}
    DoProgressDelayExecutes(Times);
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if SubT0 <> 0 then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_DELAY_EXEC, SubT1 - SubT0);
    end;
    {$ENDIF}
    FObjectPartition.DoProgress(Times);
  end
  else if GetEnabled and (GetProjectMode <> pmNone) then DoProgressDelayExecutes(Times);
end;
{ @end $78E8B0 }

{ @routine $78E954 TXPlayer_DoProgressDelayExecutes }
procedure TXPlayer.DoProgressDelayExecutes(const Times: TProgressTimes);
var
  I, State: Integer;
  Delta: Single;
  Obj: TXGameObject;
  Group: TXGroup;
begin
  Delta := Times.DeltaTime * GetDateTimeManager.GetCurrentIntervalFactor;
  for I := FScheduledObjects.Count - 1 downto 0 do
  begin
    Obj := TXGameObject(FScheduledObjects.List^[I]);
    Obj.FScheduledDelay := Obj.FScheduledDelay - Delta;
    if Obj.FScheduledDelay <= 0 then
    begin
      FScheduledObjects.Exchange(I, FScheduledObjects.Count - 1);
      FScheduledObjects.Pop;
      if Obj.FScheduledState > 0 then
      begin
        State := Obj.FScheduledState;
        Obj.FScheduledState := 0;
        Obj.FScheduledDelay := -1;
        Obj.ExecuteStateByIndex(State - 1);
      end
      else
      begin
        Obj.FScheduledState := 0;
        Obj.FScheduledDelay := -1;
      end;
    end;
  end;
  for I := FScheduledGroups.Count - 1 downto 0 do
  begin
    Group := TXGroup(FScheduledGroups.List^[I]);
    Group.FDirectDelayExecuteTime := Group.FDirectDelayExecuteTime - Delta;
    if Group.FDirectDelayExecuteTime <= 0 then
    begin
      FScheduledGroups.Exchange(I, FScheduledGroups.Count - 1);
      FScheduledGroups.Pop;
      if Group.FDirectDelayExecuteState >= 0 then
      begin
        State := Group.FDirectDelayExecuteState;
        Group.FDirectDelayExecuteState := -1;
        Group.FDirectDelayExecuteTime := -1;
        Group.ExecuteState(State);
      end
      else
      begin
        Group.FDirectDelayExecuteState := -1;
        Group.FDirectDelayExecuteTime := -1;
      end;
    end;
  end;
end;
{ @end $78E954 }

{ @routine $78EAA0 TXPlayer_DoProgressGlobalStateMachine }
procedure TXPlayer.DoProgressGlobalStateMachine(const Times: TProgressTimes);
var
  Steps: Integer;
  Remainder: Single;
begin
  if FsGlobalStateMachineEnabled then
  begin
    FGlobalStateElapsed := FGlobalStateElapsed + (Times.DeltaTime * 1000 * GetDateTimeManager.GetCurrentIntervalFactor) / FGlobalStateMachineInterval;
    if FGlobalStateElapsed > 1 then
    begin
      {$IFDEF FPC}
      if FGlobalStateElapsed > 4 then
      begin
        FGlobalStateElapsed := 4;
        Remainder := 0;
      end
      else
        Remainder := Frac(FGlobalStateElapsed);
      if FProgressOnce then Steps := 1 else Steps := OSWGeometry.Trunc(FGlobalStateElapsed);
      if Steps > 4 then
      begin
        Steps := 4;
        Remainder := 0;
      end;
      {$ELSE}
      Remainder := Frac(FGlobalStateElapsed);
      if FProgressOnce then Steps := 1 else Steps := OSWGeometry.Trunc(FGlobalStateElapsed);
      {$ENDIF}
      while Steps > 0 do
      begin
        Dec(Steps);
        Pointer(FStateMachine.FTagObjectByStateMachine) := Self;
        FStateMachine.Evaluate;
      end;
      FGlobalStateElapsed := Remainder;
    end;
  end;
end;
{ @end $78EAA0 }

{ @routine $78EB28 TXPlayer_DoProgressGroupsStateMachine }
procedure TXPlayer.DoProgressGroupsStateMachine(const Times: TProgressTimes);
var
  Remainder: Single;
begin
  if FGroupsStateMachineEnabled then FGroups.DoProgress(Times);
end;
{ @end $78EB28 }

{ @routine $78EB38 TXPlayer_ClearFriendPlayers }
procedure TXPlayer.ClearFriendPlayers;
begin
  FAllies.Clear;
end;
{ @end $78EB38 }

{ @routine $78EB44 TXPlayer_IncludeFriendPlayer }
procedure TXPlayer.IncludeFriendPlayer(Other: TXPlayer);
begin
  if not IsFriendPlayer(Other) then FAllies.Add(Other);
end;
{ @end $78EB44 }

{ @routine $78EB64 TXPlayer_ExcludeFriendPlayer }
procedure TXPlayer.ExcludeFriendPlayer(Other: TXPlayer);
begin
  FAllies.Remove(Other);
end;
{ @end $78EB64 }

{ @routine $78EB70 TXPlayer_CountOfFriendPlayers }
function TXPlayer.CountOfFriendPlayers: Integer;
begin
  Result := FAllies.Count;
end;
{ @end $78EB70 }

{ @routine $78EB78 TXPlayer_IsFriendPlayer }
function TXPlayer.IsFriendPlayer(Other: TXPlayer): Boolean;
begin
  if FAllies.IndexOf(Other) >= 0 then Result := True
  else Result := False;
end;
{ @end $78EB78 }

{ @routine $78EB98 TXPlayer_ClearEnemyPlayers }
procedure TXPlayer.ClearEnemyPlayers;
begin
  FEnemies.Clear;
end;
{ @end $78EB98 }

{ @routine $78EBA4 TXPlayer_IncludeEnemyPlayer }
procedure TXPlayer.IncludeEnemyPlayer(Other: TXPlayer);
begin
  if not IsEnemyPlayer(Other) then FEnemies.Add(Other);
end;
{ @end $78EBA4 }

{ @routine $78EBC4 TXPlayer_ExcludeEnemyPlayer }
procedure TXPlayer.ExcludeEnemyPlayer(Other: TXPlayer);
begin
  FEnemies.Remove(Other);
end;
{ @end $78EBC4 }

{ @routine $78EBD0 TXPlayer_CountOfEnemyPlayers }
function TXPlayer.CountOfEnemyPlayers: Integer;
begin
  Result := FEnemies.Count;
end;
{ @end $78EBD0 }

{ @routine $78EBD8 TXPlayer_IsEnemyPlayer }
function TXPlayer.IsEnemyPlayer(Other: TXPlayer): Boolean;
begin
  if FEnemies.IndexOf(Other) >= 0 then Result := True
  else Result := False;
end;
{ @end $78EBD8 }

{ @routine $78EBF8 TXPlayer_IsNeutralPlayer }
function TXPlayer.IsNeutralPlayer(Other: TXPlayer): Boolean;
begin
  if (FEnemies.IndexOf(Other) = -1) and (FAllies.IndexOf(Other) = -1) then
    Result := True
  else
    Result := False;
end;
{ @end $78EBF8 }

{ @routine $78EC24 TXPlayer_UpdateGameObject }
procedure TXPlayer.UpdateGameObject(Obj: TXGameObject);
begin
  FObjectPartition.Update(Obj);
end;
{ @end $78EC24 }

{ @routine $78EC30 TXPlayer_AddGameObject }
procedure TXPlayer.AddGameObject(Obj: TXGameObject);
begin
  FObjectPartition.Add(Obj);
end;
{ @end $78EC30 }

function TXPlayer.AddNewGameObjectLODActorRequest(const RaceName, ObjectName: AnsiString; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject;
var
  Race: TXRace;
  Objects: TXObjectCollection;
  Item: TXObjectItem;
begin
  Result := nil;
  if (GetSpacePartition <> nil) and (GetRaces <> nil) then
  begin
    Race := GetRaces.GetRaceByName(RaceName);
    if Assigned(Race) then Objects := Race.FObjectCollection else Objects := nil;
    if Assigned(Objects) then
    begin
      Item := Objects.FindObjectItemBaseName(ObjectName);
      if Assigned(Item) then
      begin
        Result := TXGameObject(GetSpacePartition.AddNewChild(TXGameObject));
        Result.SetLODActor(Item.GetLODActorRequest);
        Result.SetPlayer(Self);
        Result.SetRunProperties(Item.GetProperties, Position, Actor, Material, Scale, DirectionUp, Dispersition, AutoChildren, Decal);
        AddGameObject(Result);
      end;
    end;
  end;
end;

{ @routine $78EC3C TXPlayer_AddNewGameObject }
function TXPlayer.AddNewGameObject(const RaceName, ObjectName: AnsiString; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject;
var
  Race: TXRace;
  Objects: TXObjectCollection;
  Item: TXObjectItem;
begin
  Result := nil;
  if (GetSpacePartition <> nil) and (GetRaces <> nil) then
  begin
    Race := GetRaces.GetRaceByName(RaceName);
    if Assigned(Race) then Objects := Race.FObjectCollection else Objects := nil;
    if Assigned(Objects) then
    begin
      Item := Objects.FindObjectItemBaseName(ObjectName);
      if Assigned(Item) then
      begin
        Result := TXGameObject(GetSpacePartition.AddNewChild(TXGameObject));
        Result.SetLODActor(Item.GetLODActor);
        Result.SetPlayer(Self);
        Result.SetRunProperties(Item.GetProperties, Position, Actor, Material, Scale, DirectionUp, Dispersition, AutoChildren, Decal);
        AddGameObject(Result);
      end;
    end;
  end;
end;
{ @end $78EC3C }

{ @routine $78ED10 TXPlayer_MoveGameObject }
procedure TXPlayer.MoveGameObject(Obj: TXGameObject; NewPlayer: TXPlayer);
begin
  RemoveGameObject(Obj);
  Obj.FOwnerPlayer := NewPlayer;
  NewPlayer.AddGameObject(Obj);
end;
{ @end $78ED10 }

procedure TXPlayer.MoveGameObject(Index: Integer; NewPlayer: TXPlayer);
begin
  MoveGameObject(GetGameObject(Index), NewPlayer);
end;

procedure TXPlayer.MoveGameObject(const Name: AnsiString; NewPlayer: TXPlayer);
begin
  MoveGameObject(GetGameObjectByCustomName(Name), NewPlayer);
end;

{ @routine $78ED30 TXPlayer_RemoveGameObject }
procedure TXPlayer.RemoveGameObject(GameObject: TXGameObject);
begin
  if Assigned(GameObject) then
  begin
    if TXGroup(GameObject.FGroup) <> nil then
      TXGroup(GameObject.FGroup).RemoveGameObjectNoRebuildCmds(GameObject);
    if Assigned(TXProject(FOwner.Project).FGameManager) then
      TXProject(FOwner.Project).FGameManager.FPickedObjects.UnpickObject(GameObject);
    if Assigned(TXProject(FOwner.Project).FEditManager) then
      TXProject(FOwner.Project).FEditManager.FPickedObjects.UnpickObject(GameObject);
    FObjectPartition.Remove(GameObject);
    if GameObject.FScheduledDelay > 0 then FScheduledObjects.Remove(GameObject);
  end;
end;
{ @end $78ED30 }

procedure TXPlayer.RemoveGameObject(Index: Integer);
begin
  RemoveGameObject(GetGameObject(Index));
end;

procedure TXPlayer.RemoveGameObject(const Name: AnsiString);
begin
  RemoveGameObject(GetGameObjectByCustomName(Name));
end;

procedure TXPlayer.RemoveGameObjects;
var
  I: Integer;
begin
  for I := FObjectPartition.Count - 1 downto 0 do RemoveGameObject(GetGameObject(I));
end;

procedure TXPlayer.DestroyGameObject(Index: Integer);
begin
  DestroyGameObject(GetGameObject(Index));
end;

{ @routine $78EDAC TXPlayer_DestroyGameObject }
procedure TXPlayer.DestroyGameObject(Obj: TXGameObject);
begin
  if Assigned(Obj) then Obj.Destroy;
end;
{ @end $78EDAC }

procedure TXPlayer.DestroyGameObject(const Name: AnsiString);
begin
  DestroyGameObject(GetGameObjectByCustomName(Name));
end;

{ @routine $78EDBC TXPlayer_DestroyGameObjects }
procedure TXPlayer.DestroyGameObjects;
var
  I: Integer;
begin
  for I := FObjectPartition.Count - 1 downto 0 do DestroyGameObject(GetGameObject(I));
end;
{ @end $78EDBC }

{ @routine $78EDEC TXPlayer_CountOfGameObject }
function TXPlayer.CountOfGameObject: Integer;
begin
  Result := FObjectPartition.Count;
end;
{ @end $78EDEC }

{ @routine $78EDF8 TXPlayer_IndexOfGameObject }
function TXPlayer.IndexOfGameObject(Obj: TXGameObject): Integer;
begin
  Result := FObjectPartition.IndexOf(Obj);
end;
{ @end $78EDF8 }

{ @routine $78EE04 TXPlayer_AddNewGroup }
function TXPlayer.AddNewGroup: TXGroup;
begin
  Result := FGroups.Add;
  Result.SetStateMachine(FGroupsStateMachine);
end;
{ @end $78EE04 }

procedure TXPlayer.MoveGroup(Group: TXGroup; NewPlayer: TXPlayer);
begin
  if Group.FDirectDelayExecuteTime > 0 then
  begin
    FScheduledGroups.Remove(Group);
    NewPlayer.FScheduledGroups.Add(Group);
  end;
  Group.Collection := NewPlayer.FGroups;
end;

{ @routine $78EE24 TXPlayer_RandomFunc }
function TXPlayer.RandomFunc: Single;
begin
  FRandomSeed := (Int64(FRandomSeed) * 9301 + 49297) mod 233280;
  Result := FRandomSeed / 233280;
end;
{ @end $78EE24 }

{ @routine $78EE74 TXPlayer_CastCubes2d6 }
procedure TXPlayer.CastCubes2d6;
begin
  FRandomX := Trunc(RandomFunc * 5.999) + 1;
  FRandomY := Trunc(RandomFunc * 5.999) + 1;
end;
{ @end $78EE74 }

{ @routine $78EEC4 TXPlayer_SaveToBinFile }
procedure TXPlayer.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $78EEC4 }

{ @routine $78EF14 TXPlayer_LoadFromBinFile }
procedure TXPlayer.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $78EF14 }

{ @routine $78EF74 TXPlayer_LoadFromBinStream }
procedure TXPlayer.LoadFromBinStream(Stream: TStream);
var
  Race: TXRace;
  I, N: Integer;
  X, Y, Z: Single;
  Position: TAffineVector;
  RaceName, ObjectType, ObjectName: AnsiString;
  Obj: TXGameObject;
begin
  if Assigned(Stream) then
  begin
    DestroyGameObjects;
    if not SeekToEndOfStrStream(Stream, 'PlayerBegin') then Exit;
    RaceName := LoadStrStream(Stream);
    Race := FOwner.GetRaces.GetRaceByName(RaceName);
    if Assigned(Race) then SetPlayerRace(Race);
    FCurrentPlayerName := LoadStrStream(Stream);
    Stream.Read(gGroupsFileVersion, SizeOf(gGroupsFileVersion));
    Stream.Read(FProgressOnce, SizeOf(FProgressOnce));
    Stream.Read(FProgressOnEdit, SizeOf(FProgressOnEdit));
    Stream.Read(FProgressOnLan, SizeOf(FProgressOnLan));
    Stream.Read(N, SizeOf(N));
    Stream.Read(N, SizeOf(N));
    Stream.Read(FControlModeInt, SizeOf(FControlModeInt));
    Stream.Read(FProgressCounter, SizeOf(FProgressCounter));
    FStateMachine.LoadFromBinStream(Stream);
    Pointer(FStateMachine.FTagObjectByStateMachine) := Self;
    FGroupsStateMachine.LoadFromBinStream(Stream);
    Pointer(FGroupsStateMachine.FTagObjectByStateMachine) := Self;
    Stream.Read(FsGlobalStateMachineEnabled, SizeOf(FsGlobalStateMachineEnabled));
    Stream.Read(FGroupsStateMachineEnabled, SizeOf(FGroupsStateMachineEnabled));
    Stream.Read(FGlobalStateMachineInterval, SizeOf(FGlobalStateMachineInterval));
    Stream.Read(FGroupsStateMachineInterval, SizeOf(FGroupsStateMachineInterval));
    Stream.Read(FGlobalStateElapsed, SizeOf(FGlobalStateElapsed));
    Stream.Read(FGroupsStateElapsed, SizeOf(FGroupsStateElapsed));
    Stream.Read(N, SizeOf(N));
    FObjectPartition.FObjects.SetCapacity(N);
    for I := 0 to N - 1 do
    begin
      if not SeekToEndOfStrStream(Stream, 'GameObjectBegin') then Exit;
      ObjectType := LoadStrStream(Stream);
      ObjectName := LoadStrStream(Stream);
      Stream.Read(Position, SizeOf(Position));
      Obj := TXGameObject(AddNewGameObject(ObjectType, ObjectName, Position, nil, nil, nil, nil, nil, nil, nil));
      if Assigned(Obj) then Obj.LoadFromBinStream(Stream);
      if not SeekToEndOfStrStream(Stream, 'GameObjectEnd') then Exit;
    end;
    FGroups.LoadFromBinStream(Stream, gGroupsFileVersion);
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(FRandomSeed, SizeOf(FRandomSeed));
    Stream.Seek(Int64(4), soCurrent);
    Stream.Read(FRandomX, SizeOf(FRandomX));
    Stream.Read(FRandomY, SizeOf(FRandomY));
    FGlobalBeforeSaveStateName := LoadStrStream(Stream);
    FGlobalAfterLoadStateName := LoadStrStream(Stream);
    FGroupsBeforeSaveStateName := LoadStrStream(Stream);
    FGroupsAfterLoadStateName := LoadStrStream(Stream);
    Stream.Seek(Int64(16), soCurrent);
    Armies.LoadFromBinStream(Stream);
    SeekToEndOfStrStream(Stream, 'PlayerEnd');
  end;
end;
{ @end $78EF74 }

{ @routine $78F2F0 TXPlayer_SaveToBinStream }
procedure TXPlayer.SaveToBinStream(Stream: TStream);
var
  I, N: Integer;
  X, Y, Z: Single;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, 'PlayerBegin');
    SaveStrStream(Stream, FRace.FName);
    SaveStrStream(Stream, FCurrentPlayerName);
    Stream.Write(gGroupsFileVersion, SizeOf(gGroupsFileVersion));
    Stream.Write(FProgressOnce, SizeOf(FProgressOnce));
    Stream.Write(FProgressOnEdit, SizeOf(FProgressOnEdit));
    Stream.Write(FProgressOnLan, SizeOf(FProgressOnLan));
    I := CountOfFriendPlayers;
    Stream.Write(I, SizeOf(I));
    I := CountOfEnemyPlayers;
    Stream.Write(I, SizeOf(I));
    Stream.Write(FControlModeInt, SizeOf(FControlModeInt));
    Stream.Write(FProgressCounter, SizeOf(FProgressCounter));
    FStateMachine.SaveToBinStream(Stream);
    FGroupsStateMachine.SaveToBinStream(Stream);
    Stream.Write(FsGlobalStateMachineEnabled, SizeOf(FsGlobalStateMachineEnabled));
    Stream.Write(FGroupsStateMachineEnabled, SizeOf(FGroupsStateMachineEnabled));
    Stream.Write(FGlobalStateMachineInterval, SizeOf(FGlobalStateMachineInterval));
    Stream.Write(FGroupsStateMachineInterval, SizeOf(FGroupsStateMachineInterval));
    Stream.Write(FGlobalStateElapsed, SizeOf(FGlobalStateElapsed));
    Stream.Write(FGroupsStateElapsed, SizeOf(FGroupsStateElapsed));
    N := CountOfGameObject;
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      SaveStrStream(Stream, 'GameObjectBegin');
      SaveStrStream(Stream, GetGameObject(I).GetRaceName);
      SaveStrStream(Stream, GetGameObject(I).GetBaseName);
      X := GetGameObject(I).FPosition.FCoords[0];
      Y := GetGameObject(I).FPosition.FCoords[1];
      Z := GetGameObject(I).FPosition.FCoords[2];
      Stream.Write(X, SizeOf(X));
      Stream.Write(Y, SizeOf(Y));
      Stream.Write(Z, SizeOf(Z));
      GetGameObject(I).SaveToBinStream(Stream);
      SaveStrStream(Stream, 'GameObjectEnd');
    end;
    FGroups.SaveToBinStream(Stream, gGroupsFileVersion);
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(FRandomSeed, SizeOf(FRandomSeed));
    FillStreamZeroBytes(Stream, 4);
    Stream.Write(FRandomX, SizeOf(FRandomX));
    Stream.Write(FRandomY, SizeOf(FRandomY));
    SaveStrStream(Stream, FGlobalBeforeSaveStateName);
    SaveStrStream(Stream, FGlobalAfterLoadStateName);
    SaveStrStream(Stream, FGroupsBeforeSaveStateName);
    SaveStrStream(Stream, FGroupsAfterLoadStateName);
    FillStreamZeroBytes(Stream, 16);
    Armies.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'PlayerEnd');
  end;
end;
{ @end $78F2F0 }

procedure TXPlayer.ExecuteState(const Name: AnsiString);
begin
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
  SwitchToState(Name);
  FStateMachine.Evaluate;
end;

{ @routine $78F664 TXPlayer_SwitchToState }
procedure TXPlayer.SwitchToState(const State: AnsiString);
begin
  FStateMachine.SwitchToState(State);
end;
{ @end $78F664 }

{ @routine $78F670 TXPlayer_ExecuteStateByIndex }
procedure TXPlayer.ExecuteStateByIndex(Index: Integer);
begin
  Pointer(FStateMachine.FTagObjectByStateMachine) := Self;
  SwitchToStateByIndex(Index);
  FStateMachine.Evaluate;
end;
{ @end $78F670 }

{ @routine $78F68C TXPlayer_SwitchToStateByIndex }
procedure TXPlayer.SwitchToStateByIndex(Index: Integer);
begin
  FStateMachine.SwitchToStateByIndex(Index);
end;
{ @end $78F68C }

{ @routine $78F698 TXPlayer_AddDelayGameObject }
procedure TXPlayer.AddDelayGameObject(Obj: TXGameObject; Delay: Single; State: Integer);
begin
  if Obj.FScheduledDelay <= 0 then
  begin
    Obj.FScheduledDelay := Delay;
    Obj.FScheduledState := State + 1;
    FScheduledObjects.Add(Obj);
  end;
end;
{ @end $78F698 }

{ @routine $78F6D0 TXPlayer_RemoveDelayGameObject }
procedure TXPlayer.RemoveDelayGameObject(Obj: TXGameObject);
begin
  if Obj.FScheduledDelay > 0 then
  begin
    Obj.FScheduledDelay := -1;
    Obj.FScheduledState := 0;
    FScheduledObjects.Remove(Obj);
  end;
end;
{ @end $78F6D0 }

{ @routine $78F704 TXPlayer_AddDelayGroup }
procedure TXPlayer.AddDelayGroup(Group: TXGroup; Delay: Single; State: Integer);
begin
  if Group.FDirectDelayExecuteTime <= 0 then
  begin
    Group.FDirectDelayExecuteTime := Delay;
    Group.FDirectDelayExecuteState := State;
    FScheduledGroups.Add(Group);
  end;
end;
{ @end $78F704 }

{ @routine $78F73C TXPlayer_RemoveDelayGroup }
procedure TXPlayer.RemoveDelayGroup(Group: TXGroup);
begin
  if Group.FDirectDelayExecuteTime > 0 then
  begin
    Group.FDirectDelayExecuteTime := -1;
    Group.FDirectDelayExecuteState := -1;
    FScheduledGroups.Remove(Group);
  end;
end;
{ @end $78F73C }

{ @routine $78F770 TXPlayer_MoveToPlayer }
procedure TXPlayer.MoveToPlayer(Other: TXPlayer);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if Assigned(Other) and (Other <> Self) then
  begin
    for I := FObjectPartition.Count - 1 downto 0 do
    begin
      Obj := TXGameObject(FObjectPartition.GetGameObject(I));
      if Assigned(Obj) then
      begin
        if Obj.FScheduledDelay > 0 then
        begin
          FScheduledObjects.Remove(Obj);
          Other.FScheduledObjects.Add(Obj);
        end;
        Other.AddGameObject(Obj);
        Obj.FOwnerPlayer := Other;
      end;
    end;
    for I := FGroups.Count - 1 downto 0 do
    begin
      if FGroups.GetItems(I).FDirectDelayExecuteTime > 0 then
      begin
        FScheduledGroups.Remove(FGroups.GetItems(I));
        Other.FScheduledGroups.Add(FGroups.GetItems(I));
      end;
      FGroups.GetItems(I).Collection := Other.FGroups;
    end;
    for I := Armies.Count - 1 downto 0 do Armies.GetArmy(I).MoveToArmies(Other.Armies);
  end;
end;
{ @end $78F770 }

{ @routine $78F880 TXPlayers_SetProject }
procedure TXPlayers.SetProject(Value: TObject);
begin
  if Value <> Project then
  begin
    Clear;
    Project := Value;
  end;
end;
{ @end $78F880 }

{ @routine $78F898 TXPlayers_GetSpacePartition }
function TXPlayers.GetSpacePartition: TXSpacePartition;
begin
  Result := TXProject(Project).GetRender.Tree.FSpacePartition;
end;
{ @end $78F898 }

{ @routine $78F8B0 TXPlayers_GetDateTimeManager }
function TXPlayers.GetDateTimeManager: TXDateTimeManager;
begin
  Result := TXProject(Project).GetDateTimeManager;
end;
{ @end $78F8B0 }

{ @routine $78F8BC TXPlayers_GetRaces }
function TXPlayers.GetRaces: TXRaces;
begin
  Result := TXRaces(TXProject(Project).Resources.FRaces);
end;
{ @end $78F8BC }

{ @routine $78F8C8 TXPlayers_GetWorld }
function TXPlayers.GetWorld: TXWorld;
begin
  Result := TXProject(Project).FMap.FWorld;
end;
{ @end $78F8C8 }

{ @routine $78F8D4 TXPlayers_GetEnabled }
function TXPlayers.GetEnabled: Boolean;
begin
  if Assigned(Project) then Result := FProgressEnabled else Result := False;
end;
{ @end $78F8D4 }

{ @routine $78F8E4 TXPlayers_GetPlayer }
function TXPlayers.GetPlayer(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < Count) then Result := TXPlayer(FItems[Index]) else Result := nil;
end;
{ @end $78F8E4 }

procedure TXPlayers.SetPlayer(Index: Integer; Value: TXPlayer);
var
  Player: TXPlayer;
begin
  Player := GetPlayer(Index);
  if Player <> nil then Player.Assign(Value);
end;

{ @routine $78F90C TXPlayers_GetPlayerByName }
function TXPlayers.GetPlayerByName(Playername: AnsiString): TXPlayer;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetPlayer(I).FCurrentPlayerName, Playername) then
    begin
      Result := GetPlayer(I);
      Break;
    end;
end;
{ @end $78F90C }

procedure TXPlayers.SetPlayerByName(Name: AnsiString; Value: TXPlayer);
var
  Player: TXPlayer;
begin
  Player := GetPlayerByName(Name);
  if Player <> nil then Player.Assign(Value);
end;

function TXPlayers.GetPlayerName(Index: Integer): AnsiString;
var
  Player: TXPlayer;
begin
  Player := GetPlayer(Index);
  if Player <> nil then Result := Player.FCurrentPlayerName else Result := '';
end;

procedure TXPlayers.SetPlayerName(Index: Integer; const Name: AnsiString);
var
  Player: TXPlayer;
begin
  Player := GetPlayer(Index);
  if Player <> nil then Player.FCurrentPlayerName := Name;
end;

{ @routine $78F998 TXPlayers_GetGameObject }
function TXPlayers.GetGameObject(PlayerName, CustomName: AnsiString): TXGameObject;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(GetPlayerByName(PlayerName));
  if Player <> nil then
    Result := Player.GetGameObjectByCustomName(CustomName)
  else
    Result := nil;
end;
{ @end $78F998 }

{ @routine $78FA0C TXPlayers_FindUniqIdByGameObject }
function TXPlayers.FindUniqIdByGameObject(GameObject: TXGameObject): Integer;
begin
  Result := GetSpacePartition.FindUniqueIDByGameObject(GameObject);
end;
{ @end $78FA0C }

{ @routine $78FA24 TXPlayers_GetGameObjectByUniqID }
function TXPlayers.GetGameObjectByUniqID(Uniqueid: Integer): TXGameObject;
begin
  Result := TXGameObject(GetSpacePartition.GetGameObjectByUniqueID(Uniqueid));
end;
{ @end $78FA24 }

function TXPlayers.FindGameObjectByCustomName(const Name: AnsiString): TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    Result := GetPlayer(I).GetGameObjectByCustomName(Name);
    if Result <> nil then Break;
  end;
end;

procedure TXPlayers.SetUpdateSection(Value: Boolean);
var
  I: Integer;
begin
  FUpdateProgressIntervals := Value;
  for I := 0 to Count - 1 do GetPlayer(I).SetUpdateSection(FUpdateProgressIntervals);
end;

procedure TXPlayers.SetAutoClearSection(Value: Boolean);
var
  I: Integer;
begin
  FProgressSectionAutoClear := Value;
  for I := 0 to Count - 1 do GetPlayer(I).SetAutoClearSection(FProgressSectionAutoClear);
end;

procedure TXPlayers.SetAutoClearInterval(Value: Integer);
var
  I: Integer;
begin
  FProgressSectionAutoClearInterval := Value;
  for I := 0 to Count - 1 do GetPlayer(I).SetAutoClearInterval(FProgressSectionAutoClearInterval);
end;

{ @routine $78FA3C TXPlayers_GetOrCreateProgressPlayersThread }
function TXPlayers.GetOrCreateProgressPlayersThread: TXProgressPlayers;
begin
  if FProgressThread = nil then
    FProgressThread := TXProgressPlayers.Create(Self);
  Result := FProgressThread;
end;
{ @end $78FA3C }

{ @routine $78FA64 TXPlayers_DestroyProgressPlayersThread }
procedure TXPlayers.DestroyProgressPlayersThread;
begin
  if Assigned(FProgressThread) then
  begin
    if not FProgressThread.Terminated then
    begin
      FProgressThread.Terminate;
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if FProgressThread.FWakeEvent <> 0 then
        Windows.SetEvent(FProgressThread.FWakeEvent);
      {$ENDIF}
      if FProgressThread.ThreadID <> GetCurrentThreadId then
      begin
        if FProgressThread.Suspended then FProgressThread.Resume;
        FProgressThread.WaitFor;
      end;
    end;
    FreeAndNil(FProgressThread);
  end;
end;
{ @end $78FA64 }

{ @routine $78FAB8 TXPlayers_SetProgressPlayersThread }
procedure TXPlayers.SetProgressPlayersThread(const V: Boolean);
begin
  if V then
    GetOrCreateProgressPlayersThread
  else
    DestroyProgressPlayersThread;
end;
{ @end $78FAB8 }

{ @routine $78FAC8 TXPlayers_GetProgressPlayersThread }
function TXPlayers.GetProgressPlayersThread: Boolean;
begin
  Result := FProgressThread <> nil;
end;
{ @end $78FAC8 }

{ @routine $78FAD4 TXPlayers_GetProgressPlayersPriority }
function TXPlayers.GetProgressPlayersPriority: TThreadPriority;
begin
  if Assigned(FProgressThread) then
    Result := FProgressThread.Priority
  else
    Result := tpHigher;
end;
{ @end $78FAD4 }

{ @routine $78FAEC TXPlayers_SetProgressPlayersPriority }
procedure TXPlayers.SetProgressPlayersPriority(const v: TThreadPriority);
begin
  if FProgressThread <> nil then
    FProgressThread.Priority := v;
end;
{ @end $78FAEC }

{ @routine $78FB00 TXPlayers_Create }
constructor TXPlayers.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStretchLines := TXStretchLogicLinesCollection.Create;
  ClassicDefence := TXFormationLogicClassicDefence.Create;
  ClassicAttack := TXFormationLogicClassicAttack.Create;
  DeepDefence := TXFormationLogicDeepDefence.Create;
  DeepAttack := TXFormationLogicDeepAttack.Create;
  RightFlankDefence := TXFormationLogicRightFlankDefence.Create;
  RightFlankAttack := TXFormationLogicRightFlankAttack.Create;
  LeftFlankDefence := TXFormationLogicLeftFlankDefence.Create;
  LeftFlankAttack := TXFormationLogicLeftFlankAttack.Create;
  AntiCover := TXFormationLogicAntiCover.Create;
  Line := TXFormationLogicLine.Create;
  Point := TXFormationLogicPoint.Create;
  PointDot := TXFormationLogicPointDot.Create;
  FRotate := TXFormationLogicRotate.Create;
  FItems := TPersistentObjectList.Create;
  Project := nil;
  FUpdateProgressIntervals := True;
  FProgressSectionAutoClear := True;
  FProgressSectionAutoClearInterval := 60000;
  FProgressEnabled := True;
  FScenarios := TXScenarioList.Create(Self);
  FInitialArmyDist := 8;
  FDistKoef := 0.2;
  FPendingTargets := TPersistentObjectList.Create;
  FPendingTargets.ReleaseStorageOnClear := False;
  FProgressThread := nil;
  FProgressMaxDisabled := False;
end;
{ @end $78FB00 }

{ @routine $78FC84 TXPlayers_Destroy }
destructor TXPlayers.Destroy;
begin
  DestroyProgressPlayersThread;
  Clear;
  FScenarios.Destroy;
  FItems.Destroy;
  FStretchLines.Destroy;
  ClassicDefence.Destroy;
  ClassicAttack.Destroy;
  DeepDefence.Destroy;
  DeepAttack.Destroy;
  RightFlankDefence.Destroy;
  RightFlankAttack.Destroy;
  LeftFlankDefence.Destroy;
  LeftFlankAttack.Destroy;
  AntiCover.Destroy;
  Line.Destroy;
  Point.Destroy;
  PointDot.Destroy;
  FRotate.Destroy;
  FPendingTargets.CleanFree;
  inherited Destroy;
end;
{ @end $78FC84 }

{ @routine $78FD64 TXPlayers_DoProgress }
procedure TXPlayers.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  FastResp: Boolean;
  S: PPortSettings;
  TotT0, SubT0, SubT1: Int64;
  {$ENDIF}
begin
  if GetEnabled then
  begin
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if gScriptPerfCaptureActive then TotT0 := ScriptPerfNowTicks else TotT0 := 0;
    {$ENDIF}
    FLastProgressTimes := Times;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    S := GetPortSettings;
    FastResp := (S = nil) or S^.FastUnitResponse;
    if Assigned(Project) and Assigned(TXProject(Project).FMap) and
       Assigned(TXProject(Project).FMap.FWorld) then
    begin
      if TotT0 <> 0 then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      TXProject(Project).FMap.FWorld.FlushCompletedPaths;
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_PATH_FLUSH, SubT1 - SubT0);
      end;
    end;
    {$ENDIF}
    FScenarios.DoProgress(Times);
    if (not GetProgressPlayersThread){$IFDEF FAST_UNIT_RESPONSE_WIN64} or FastResp{$ENDIF} then
    begin
      FLastDeltaTime := Times.DeltaTime;
      for I := Count - 1 downto 0 do
        GetPlayer(I).DoProgress(Times);
    end
    else
    begin
      FLastDeltaTime := Times.DeltaTime;
      for I := Count - 1 downto 0 do
        GetPlayer(I).DoProgressMainThread(Times);
    end;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if FastResp and Assigned(Project) and Assigned(TXProject(Project).FMap) and
       Assigned(TXProject(Project).FMap.FWorld) then
    begin
      if TotT0 <> 0 then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
      TXProject(Project).FMap.FWorld.FlushCompletedPaths;
      if SubT0 <> 0 then
      begin
        SubT1 := ScriptPerfNowTicks;
        ScriptPerfRecordSimSub(SIM_SUB_PATH_FLUSH, SubT1 - SubT0);
      end;
    end;
    if TotT0 <> 0 then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_PLAYERS_TOTAL, SubT1 - TotT0);
    end;
    {$ENDIF}
  end;
end;
{ @end $78FD64 }

{ @routine $78FE14 TXPlayers_Exchange }
procedure TXPlayers.Exchange(const Index1, Index2: Integer);
begin
  if (Index1 >= 0) and (Index1 < FItems.Count) and
     (Index2 >= 0) and (Index2 < FItems.Count) then
    FItems.Exchange(Index1, Index2);
end;
{ @end $78FE14 }

{ @routine $78FE38 TXPlayers_Add }
function TXPlayers.Add: TXPlayer;
begin
  Result := TXPlayer.Create(Self);
  FItems.Add(Result);
end;
{ @end $78FE38 }

{ @routine $78FE5C TXPlayers_AddFirst }
function TXPlayers.AddFirst: TXPlayer;
begin
  Result := TXPlayer.Create(Self);
  FItems.Insert(0, Result);
end;
{ @end $78FE5C }

{ @routine $78FE84 TXPlayers_Insert }
function TXPlayers.Insert(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index <= FItems.Count) then
  begin
    Result := TXPlayer.Create(Self);
    FItems.Insert(Index, Result);
  end
  else
    Result := nil;
end;
{ @end $78FE84 }

{ @routine $78FEC0 TXPlayers_IndexOf }
function TXPlayers.IndexOf(Player: TXPlayer): Integer;
begin
  Result := FItems.IndexOf(Player);
end;
{ @end $78FEC0 }

{ @routine $78FECC TXPlayers_Delete }
procedure TXPlayers.Delete(Index: Integer);
var
  I: Integer;
  Player: TXPlayer;
begin
  if (Index >= 0) and (Index < Count) then
  begin
    Player := GetPlayer(Index);
    try
      if Assigned(TXProject(Project).FGameManager) and (TXProject(Project).FGameManager.Player = Player) then
        TXProject(Project).FGameManager.Player := nil;
      for I := Count - 1 downto 0 do
      begin
        GetPlayer(I).ExcludeFriendPlayer(Player);
        GetPlayer(I).ExcludeEnemyPlayer(Player);
      end;
      Player.Destroy;
    except
    end;
    FItems.Delete(Index);
  end;
end;
{ @end $78FECC }

{ @routine $78FF98 TXPlayers_Remove }
procedure TXPlayers.Remove(Player: TXPlayer);
var
  Index: Integer;
begin
  Index := IndexOf(Player);
  Delete(Index);
end;
{ @end $78FF98 }

{ @routine $78FFB0 TXPlayers_Clear }
procedure TXPlayers.Clear;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    Delete(I);
  if Assigned(Project) then
  begin
    GetSpacePartition.ClearDestroyList;
    TXProject(Project).FRecordManager.ClearRequestToDestroy;
  end;
end;
{ @end $78FFB0 }

{ @routine $78FFF4 TXPlayers_Count }
function TXPlayers.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $78FFF4 }

procedure TXPlayers.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPlayers.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream, False);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $78FFFC TXPlayers_LoadFromBinStream }
procedure TXPlayers.LoadFromBinStream(Stream: TStream; PreserveTerrain: Boolean);
var
  Index, Count, RelationCount, OtherIndex, Relation: Integer;
  Player: TXPlayer;
  PlayerName: AnsiString;
begin
  if Stream <> nil then
  begin
    Clear;
    if (Project <> nil) and (TXProject(Project).GetScene <> nil) then
      TXProject(Project).GetScene.BeginUpdate;
    if SeekToEndOfStrStream(Stream, 'PlayersBegin') then
    begin
      Stream.Read(Count, SizeOf(Count));
      Stream.Read(FUpdateProgressIntervals, SizeOf(FUpdateProgressIntervals));
      Stream.Read(FProgressSectionAutoClear, SizeOf(FProgressSectionAutoClear));
      Stream.Read(FProgressSectionAutoClearInterval, SizeOf(FProgressSectionAutoClearInterval));
      Stream.Read(FProgressEnabled, SizeOf(FProgressEnabled));
      Stream.Read(Index, SizeOf(Index));
      GetSpacePartition.FUniqIdCounter := Index;
      Stream.Seek(4, soCurrent);
      Stream.Read(Count, SizeOf(Count));
      for Index := 0 to Count - 1 do
      begin
        Player := Add;
        Player.LoadFromBinStream(Stream);
        if TXProject(Project).FRecordManager.FMode <> lmNone then
          Player.SetControlMode(cmNone);
      end;
      if Stream.Position < Stream.Size then
      begin
        Stream.Read(Count, SizeOf(Count));
        for Index := 0 to Count - 1 do
        begin
          Stream.Read(RelationCount, SizeOf(RelationCount));
          for Relation := 0 to RelationCount - 1 do
          begin
            Stream.Read(OtherIndex, SizeOf(OtherIndex));
            if (GetPlayer(Index) <> nil) and (GetPlayer(OtherIndex) <> nil) then
              GetPlayer(Index).IncludeFriendPlayer(GetPlayer(OtherIndex));
          end;
        end;
        Stream.Read(Count, SizeOf(Count));
        for Index := 0 to Count - 1 do
        begin
          Stream.Read(RelationCount, SizeOf(RelationCount));
          for Relation := 0 to RelationCount - 1 do
          begin
            Stream.Read(OtherIndex, SizeOf(OtherIndex));
            if (GetPlayer(Index) <> nil) and (GetPlayer(OtherIndex) <> nil) then
              GetPlayer(Index).IncludeEnemyPlayer(GetPlayer(OtherIndex));
          end;
        end;
      end;
      FScenarios.LoadFromBinStream(Stream, False);
      SetupTargetInfoList;
    end
    else
    begin
      if (Project <> nil) and (TXProject(Project).GetScene <> nil) then
        TXProject(Project).GetScene.EndUpdate;
      Exit;
    end;
    if (Project <> nil) and (TXProject(Project).GetScene <> nil) then
      TXProject(Project).GetScene.EndUpdate;
    SeekToEndOfStrStream(Stream, 'PlayersEnd');
    GetSpacePartition.PrepareSpaceChildren;
  end;
end;
{ @end $78FFFC }

{ @routine $790320 TXPlayers_SaveToBinStream }
procedure TXPlayers.SaveToBinStream(Stream: TStream);
var
  I, J, N, RelationCount, PlayerIndex: Integer;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, 'PlayersBegin');
    N := GetRaces.Count;
    Stream.Write(N, SizeOf(N));
    Stream.Write(FUpdateProgressIntervals, SizeOf(FUpdateProgressIntervals));
    Stream.Write(FProgressSectionAutoClear, SizeOf(FProgressSectionAutoClear));
    Stream.Write(FProgressSectionAutoClearInterval, SizeOf(FProgressSectionAutoClearInterval));
    Stream.Write(FProgressEnabled, SizeOf(FProgressEnabled));
    I := GetSpacePartition.FUniqIdCounter;
    Stream.Write(I, SizeOf(I));
    FillStreamZeroBytes(Stream, 4);
    N := 0;
    for I := 0 to Count - 1 do
      if not GetPlayer(I).FSkipSave then Inc(N);
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do
      if not GetPlayer(I).FSkipSave then GetPlayer(I).SaveToBinStream(Stream);
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      RelationCount := GetPlayer(I).CountOfFriendPlayers;
      Stream.Write(RelationCount, SizeOf(RelationCount));
      for J := 0 to RelationCount - 1 do
      begin
        PlayerIndex := GetPlayer(I).GetFriendPlayer(J).GetPlayerIndex;
        Stream.Write(PlayerIndex, SizeOf(PlayerIndex));
      end;
    end;
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      RelationCount := GetPlayer(I).CountOfEnemyPlayers;
      Stream.Write(RelationCount, SizeOf(RelationCount));
      for J := 0 to RelationCount - 1 do
      begin
        PlayerIndex := GetPlayer(I).GetEnemyPlayer(J).GetPlayerIndex;
        Stream.Write(PlayerIndex, SizeOf(PlayerIndex));
      end;
    end;
    FScenarios.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'PlayersEnd');
  end;
end;
{ @end $790320 }

{ @routine $7905F0 TXPlayers_SaveToBinStreamByMode }
procedure TXPlayers.SaveToBinStream(Stream: TStream; Mode: TXControlMode); // @identity SaveToBinStreamByMode
var
  I, N, Zero: Integer;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, 'PlayersBegin');
    N := GetRaces.Count;
    Stream.Write(N, SizeOf(N));
    Stream.Write(FUpdateProgressIntervals, SizeOf(FUpdateProgressIntervals));
    Stream.Write(FProgressSectionAutoClear, SizeOf(FProgressSectionAutoClear));
    Stream.Write(FProgressSectionAutoClearInterval, SizeOf(FProgressSectionAutoClearInterval));
    Stream.Write(FProgressEnabled, SizeOf(FProgressEnabled));
    I := GetSpacePartition.FUniqIdCounter;
    Stream.Write(I, SizeOf(I));
    FillStreamZeroBytes(Stream, 4);
    N := 0;
    for I := 0 to Count - 1 do
      if GetPlayer(I).FControlModeInt = Mode then Inc(N);
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do
      if GetPlayer(I).FControlModeInt = Mode then GetPlayer(I).SaveToBinStream(Stream);
    Stream.Write(N, SizeOf(N));
    Zero := 0;
    for I := 0 to N - 1 do Stream.Write(Zero, SizeOf(Zero));
    Stream.Write(N, SizeOf(N));
    for I := 0 to N - 1 do Stream.Write(Zero, SizeOf(Zero));
    FScenarios.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'PlayersEnd');
  end;
end;
{ @end $7905F0 }

function TXPlayers.CountOfPlayers(Mode: TXControlMode): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if GetPlayer(I).FControlModeInt = Mode then Result := Result + 1;
end;

{ @routine $7907EC TXPlayers_GetGameManagerPlayer }
function TXPlayers.GetGameManagerPlayer(Name: AnsiString): TXPlayer;
var
  I: Integer;
begin
  Result := TXPlayer(GetPlayerByName(Name));
  if (Result <> nil) and (Result.FControlModeInt = cmPlayer) then
    Exit;
  for I := 0 to Count - 1 do
    if GetPlayer(I).FControlModeInt = cmPlayer then
    begin
      Result := GetPlayer(I);
      Break;
    end;
end;
{ @end $7907EC }

{ @routine $790888 TXPlayers_SetPlayersToStrings }
procedure TXPlayers.SetPlayersToStrings(Names: TStrings; Mode: TXControlMode);
var
  I: Integer;
begin
  if Assigned(Names) then
  begin
    Names.Clear;
    for I := 0 to Count - 1 do
      if GetPlayer(I).FControlModeInt = Mode then Names.Add(GetPlayer(I).FCurrentPlayerName);
  end;
end;
{ @end $790888 }

procedure TXPlayers.SetPlayersToStrings(Names: TStrings);
var
  I: Integer;
begin
  if Names <> nil then
  begin
    Names.Clear;
    for I := 0 to Count - 1 do Names.Add(GetPlayer(I).FCurrentPlayerName);
  end;
end;

{ @routine $7908E0 TXPlayers_ExecuteAfterLoad }
procedure TXPlayers.ExecuteAfterLoad;
var
  I, J, SavedState, State: Integer;
  SavedTag: PtrInt;
  Player: TXPlayer;
  Obj: TXGameObject;
  Group: TXGroup;
  Machine: TXStateMachine;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    for J := Player.CountOfGameObject - 1 downto 0 do
    begin
      Obj := Player.GetGameObject(J);
      Machine := Obj.GetStateMachine;
      if Assigned(Machine) then
      begin
        State := Obj.FObjectData.FStateMachine.GetAfterLoadStateIndex;
        if State <> -1 then
        begin
          SavedState := Machine.FCurrentStateIndex;
          SavedTag := Machine.FTagObjectByStateMachine;
          Machine.SwitchToStateByIndex(State);
          Pointer(Machine.FTagObjectByStateMachine) := Obj;
          Machine.DirectEvaluate;
          Machine.FTagObjectByStateMachine := SavedTag;
          Machine.SwitchToStateByIndex(SavedState);
        end;
      end;
    end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    if Player.FGroupsAfterLoadStateName <> '' then
      for J := Player.FGroups.Count - 1 downto 0 do
      begin
        Group := Player.FGroups.GetItems(J);
        Machine := Group.FStateMachine;
        if Assigned(Machine) then
        begin
          SavedState := Machine.FCurrentStateIndex;
          SavedTag := Machine.FTagObjectByStateMachine;
          Machine.SwitchToState(Player.FGroupsAfterLoadStateName);
          Pointer(Machine.FTagObjectByStateMachine) := Group;
          Machine.DirectEvaluate;
          Machine.FTagObjectByStateMachine := SavedTag;
          Machine.SwitchToStateByIndex(SavedState);
        end;
      end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    Machine := Player.FStateMachine;
    if Assigned(Machine) and (Player.FGlobalAfterLoadStateName <> '') then
    begin
      SavedState := Machine.FCurrentStateIndex;
      SavedTag := Machine.FTagObjectByStateMachine;
      Machine.SwitchToState(Player.FGlobalAfterLoadStateName);
      Pointer(Machine.FTagObjectByStateMachine) := Player;
      Machine.DirectEvaluate;
      Machine.FTagObjectByStateMachine := SavedTag;
      Machine.SwitchToStateByIndex(SavedState);
    end;
  end;
  with Point do
  begin
    Collision.SetWorld(TXProject(Project).FMap.FWorld);
    Collision.Path.ClearMapCells(0, 0, TXProject(Project).FMap.FWorld.Height, TXProject(Project).FMap.FWorld.Width);
    TXProject(Project).FMap.FWorld.PathGridDirty := False;
  end;
end;
{ @end $7908E0 }

{ @routine $790AF0 TXPlayers_ExecuteBeforeSave }
procedure TXPlayers.ExecuteBeforeSave;
var
  I, J, SavedState, State: Integer;
  SavedTag: PtrInt;
  Player: TXPlayer;
  Obj: TXGameObject;
  Group: TXGroup;
  Machine: TXStateMachine;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    for J := Player.CountOfGameObject - 1 downto 0 do
    begin
      Obj := Player.GetGameObject(J);
      Machine := Obj.GetStateMachine;
      if Assigned(Machine) then
      begin
        State := Obj.FObjectData.FStateMachine.GetBeforeSaveStateIndex;
        if State <> -1 then
        begin
          SavedState := Machine.FCurrentStateIndex;
          SavedTag := Machine.FTagObjectByStateMachine;
          Machine.SwitchToStateByIndex(State);
          Pointer(Machine.FTagObjectByStateMachine) := Obj;
          Machine.DirectEvaluate;
          Machine.FTagObjectByStateMachine := SavedTag;
          Machine.SwitchToStateByIndex(SavedState);
        end;
      end;
    end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    if Player.FGroupsBeforeSaveStateName <> '' then
      for J := Player.FGroups.Count - 1 downto 0 do
      begin
        Group := Player.FGroups.GetItems(J);
        Machine := Group.FStateMachine;
        if Assigned(Machine) then
        begin
          SavedState := Machine.FCurrentStateIndex;
          SavedTag := Machine.FTagObjectByStateMachine;
          Machine.SwitchToState(Player.FGroupsBeforeSaveStateName);
          Pointer(Machine.FTagObjectByStateMachine) := Group;
          Machine.DirectEvaluate;
          Machine.FTagObjectByStateMachine := SavedTag;
          Machine.SwitchToStateByIndex(SavedState);
        end;
      end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    Player := TXPlayer(FItems.Get(I));
    Machine := Player.FStateMachine;
    if Assigned(Machine) and (Player.FGlobalBeforeSaveStateName <> '') then
    begin
      SavedState := Machine.FCurrentStateIndex;
      SavedTag := Machine.FTagObjectByStateMachine;
      Machine.SwitchToState(Player.FGlobalBeforeSaveStateName);
      Pointer(Machine.FTagObjectByStateMachine) := Player;
      Machine.DirectEvaluate;
      Machine.FTagObjectByStateMachine := SavedTag;
      Machine.SwitchToStateByIndex(SavedState);
    end;
  end;
end;
{ @end $790AF0 }

{ @routine $790CB4 TXPlayers_AddToTargetInfoList }
procedure TXPlayers.AddToTargetInfoList(Obj: TXGameObject; Kind: TXTargetType; Index, ObjectIndex: Integer; const PlayerName, ObjectName: AnsiString);
var
  Info: TXTargetInfo;
begin
  Info := TXTargetInfo.Create;
  Info.FObject := Obj;
  Info.FReferenceKind := Kind;
  Info.FIndex := Index;
  Info.FObjectIndex := ObjectIndex;
  Info.FPlayerName := PlayerName;
  Info.FObjectName := ObjectName;
  FPendingTargets.Add(Info);
end;
{ @end $790CB4 }

{ @routine $790D10 TXPlayers_SetupTargetInfoList }
procedure TXPlayers.SetupTargetInfoList;
var
  I, J: Integer;
  Info: TXTargetInfo;
  Group: TXGroup;
begin
  for I := 0 to FPendingTargets.Count - 1 do
  begin
    Info := TXTargetInfo(FPendingTargets.List^[I]);
    Info.FObject.FStateTargetObject := nil;
    case Info.FReferenceKind of
      ttGameObject: Info.FObject.FStateTargetObject := GetGameObject(Info.FPlayerName, Info.FObjectName);
      ttGroup: for J := 0 to FItems.Count - 1 do
         begin
           Group := TXGroups(TXPlayer(FItems.Get(J)).FGroups).GetGroupByName(Info.FPlayerName);
           if Assigned(Group) then
           begin
             Info.FObject.FStateTargetObject := Group;
             Break;
           end;
         end;
      ttPlayer: Info.FObject.FStateTargetObject := TObject(GetPlayerByName(Info.FPlayerName));
      ttObjectIndex: if (Info.FIndex >= 0) and (FItems.Count > Info.FIndex) then
           Info.FObject.FStateTargetObject := TXPlayer(FItems.Get(Info.FIndex)).GetGameObject(Info.FObjectIndex);
      ttObjectUID: Info.FObject.FStateTargetObject := GetGameObjectByUniqID(Info.FIndex);
      ttGroupHandle: Info.FObject.FStateTargetObject := GetGroupByScriptHandle(Info.FIndex, Self);
      ttPlayerIndex: if (Info.FIndex >= 0) and (FItems.Count > Info.FIndex) then
           Info.FObject.FStateTargetObject := TObject(FItems.Get(Info.FIndex));
    end;
  end;
  FPendingTargets.Clean;
end;
{ @end $790D10 }

{ @routine $790E90 TXPlayers_StoreReachedFuncNames }
procedure TXPlayers.StoreReachedFuncNames;
var
  Index: Integer;
begin
  for Index := 0 to FItems.Count - 1 do
    TXPlayer(FItems.Get(Index)).FObjectPartition.StoreReachedFuncNames;
end;
{ @end $790E90 }

{ @routine $790EC0 TXPlayers_RestoreReachedFuncNames }
procedure TXPlayers.RestoreReachedFuncNames;
var
  Index: Integer;
begin
  for Index := 0 to FItems.Count - 1 do
    TXPlayer(FItems.Get(Index)).FObjectPartition.RestoreReachedFuncNames;
end;
{ @end $790EC0 }

{ @routine $790EF0 TXPlayers_ResetCollideFuncAddress }
procedure TXPlayers.ResetCollideFuncAddress;
var
  Player: TXPlayer;
  I, J: Integer;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    Player := TXPlayer(FItems[I]);
    for J := 0 to Player.CountOfGameObject - 1 do
    begin
      with Player.GetGameObject(J) do
        if Assigned(FObjectData) and
           FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and
           not FObjectData.GetPropertyStatic(FObjectData.FCollisionMesh) then
          FObjectData.FCollisionMesh.ResetAddress;
    end;
  end;
end;
{ @end $790EF0 }

{ @routine $790FA0 TXProgressPlayers_Progress }
procedure TXProgressPlayers.Progress;
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  S: PPortSettings;
{$ENDIF}
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  S := GetPortSettings;
  if (S = nil) or S^.FastUnitResponse then
    Exit;
  {$ENDIF}
  try
    if FPlayers.GetPlayer(FPlayerIndex) <> nil then
      FPlayers.GetPlayer(FPlayerIndex).DoProgressSecondThread(FTimes);
  except
    TXProject(FPlayers.Project).UnlockUpdating;
  end;
end;
{ @end $790FA0 }

{ @routine $791014 TXProgressPlayers_Execute }
procedure TXProgressPlayers.Execute;
var
  I: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  S: PPortSettings;
  {$ENDIF}
begin
  while not Terminated do
  begin
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    S := GetPortSettings;
    if (S = nil) or S^.FastUnitResponse then
    begin
      if (FPlayers <> nil) and (FPlayers.FLastProgressTimes.NewTime > FTimes.NewTime) then
        FTimes.NewTime := FPlayers.FLastProgressTimes.NewTime;
      if FWakeEvent <> 0 then
        Windows.WaitForSingleObject(FWakeEvent, 50)
      else
        Sleep(50);
      Continue;
    end;
    {$ENDIF}
    if (FPlayers <> nil) and (FPlayers.Count > 0) and FPlayers.GetEnabled then
    begin
      if FPlayers.FLastProgressTimes.NewTime > FTimes.NewTime then
      begin
        FTimes.DeltaTime := FPlayers.FLastProgressTimes.NewTime - FTimes.NewTime;
        FTimes.NewTime := FPlayers.FLastProgressTimes.NewTime;
        for I := FPlayers.Count - 1 downto 0 do
        begin
          if Terminated then Break;
          FPlayerIndex := I;
          Synchronize(Progress);
          Sleep(1);
        end;
      end;
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if FWakeEvent <> 0 then
        Windows.WaitForSingleObject(FWakeEvent, 10)
      else
        Sleep(10);
      {$ELSE}
      Sleep(10);
      {$ENDIF}
    end
    else
    begin
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if FWakeEvent <> 0 then
        Windows.WaitForSingleObject(FWakeEvent, 100)
      else
        Sleep(100);
      {$ELSE}
      Sleep(100);
      {$ENDIF}
    end;
  end;
end;
{ @end $791014 }

{ @routine $7910C0 TXProgressPlayers_Create }
constructor TXProgressPlayers.Create(APlayers: TXPlayers);
begin
  FPlayers := APlayers;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  FWakeEvent := Windows.CreateEvent(nil, False, False, nil);
  {$ENDIF}
  FreeOnTerminate := False;
  inherited Create(False);
  Priority := tpHigher;
end;
{ @end $7910C0 }

{ @routine $791108 TXProgressPlayers_Destroy }
destructor TXProgressPlayers.Destroy;
begin
  FPlayers := nil;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if FWakeEvent <> 0 then
  begin
    Windows.CloseHandle(FWakeEvent);
    FWakeEvent := 0;
  end;
  {$ENDIF}
  inherited Destroy;
end;
{ @end $791108 }

// @unit-initialization $79117C
// @unit-finalization $791134
initialization
{$IFDEF FAST_UNIT_RESPONSE_WIN64}
finalization
  SetLength(gSimPoolTailObjs, 0);
  SetLength(gSimPoolTailModes, 0);
  SetLength(gSimPoolSerialFlags, 0);
  SetLength(gMovePrepObjs, 0);
  SetLength(gMovePrepResults, 0);
{$ENDIF}
end.
