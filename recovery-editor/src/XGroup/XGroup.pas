unit XGroup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWVectorLists, XTypes, XCmd, XCollisionMask, XStateMachine,
  XGameObject, XDateTimeManager, XGameObjectsGrid, XTrackNode;

type
  TXGroup = class;
  TXGroups = class;

  { InstanceSize 432 }
  TXGroup = class(TCollectionItem)
  public
    FName: string; // +C
    FGameObjects: TPersistentObjectList; // +10
    FGameObjectsGrid: TXGameObjectsGrid; // +14
    FStateMachine: TXStateMachine; // +18
    Fpriority: Integer; // +1C
    FInterval: Integer; // +20
    FDeltaTime: Double; // +28
    FEnabled: Boolean; // +30
    FStateTargetObject: TObject; // +34
    FStateTargetPosition: TOSWCoordinates; // +38
    FTagControl: Integer; // +3C
    FField0307: Single; // +40
    FField0308: Single; // +44
    FPosition: TAffineVector; // +48
    Direction: TAffineVector; // +54
    FNearestPoint: Boolean; // +60
    FDesignTime: Boolean; // +61
    TargetPosition: TAffineVector; // +64
    TargetDirection: TAffineVector; // +70
    FField0635: TAffineVector; // +7C
    FMinX: Single; // +88
    FMinY: Single; // +8C
    FOffsetX: Single; // +90
    FOffsetY: Single; // +94
    FRandomOffset: Boolean; // +98
    FMovementMode: TXMovementMode; // +99
    FAngle: Single; // +9C
    FFindPath: Boolean; // +A0
    FDirectPath: Boolean; // +A1
    FDirectPathColPointCancel: Boolean; // +A2
    FCircular: Boolean; // +A3
    FCircularBuilded: Boolean; // +A4
    FBaseReflect: Boolean; // +A5
    FFinalReflect: Boolean; // +A6
    FCollectingCount: Integer; // +A8
    FCollectingIndex: Integer; // +AC
    FAlignCount: Integer; // +B0
    FAlignIndex: Integer; // +B4
    FPermitWidthReflection: Boolean; // +B8
    FPermitHeightReflection: Boolean; // +B9
    FMakeCollectingPoints: Boolean; // +BA
    FSmoothPointsStart: Boolean; // +BB
    FSmoothPointsEnd: Boolean; // +BC
    FUseArrowAngle: Boolean; // +BD
    FStretchFactor: Single; // +C0
    FCollectingPointsMinAngle: Single; // +C4
    FPosCorrected: Boolean; // +C8
    FPicked: Boolean; // +C9
    FCmds: TXCmds; // +CC
    FField0526: TPersistentObjectList; // +D0
    FStateTargetAngle: Single; // +D4
    FTag: Integer; // +D8
    FTagFloat: Single; // +DC
    FTagString: string; // +E0
    FField0819: Integer; // +E4
    FField0822: TAffineVector; // +E8
    FField0820: Single; // +F4
    FField0821: TAffineVector; // +F8
    FField0825: LongBool; // +104
    FUnknown108: Integer; // +108
    FCollisionInterface: TXCollisionInterface; // +10C
    FField0611: Double; // +110
    FField0251: TPersistentObjectList; // +118
    FField0323: TPersistentObjectList; // +11C
    FMinDistIndexToEnemyGroup: Integer; // +120
    FMinDistIndexToFriendGroup: Integer; // +124
    FField0252: Double; // +128
    FField0324: Double; // +130
    FField0326: array[0..1] of Integer; // +138
    FRQFOV: Single; // +140
    FAdditingMode: Boolean; // +144
    FCCDirToPos: Boolean; // +145
    FMovementGameObjects: Integer; // +148
    FLastMovementTime: Single; // +14C
    FPositionChanged: Boolean; // +150
    FArmyIndex: Integer; // +154
    FStateCollectingPointReached: string; // +158
    FFormationChanged: Boolean; // +15C
    FStretchMatIndex: Integer; // +160
    FFlagman: TXGameObject; // +164
    FIntersectionKoef: Single; // +168
    FExtPointsBuild: Boolean; // +16C
    FExtPointsMinDist: Single; // +170
    FExtPointsMaxDist: Single; // +174
    FExtPointsAngle: Single; // +178
    FField0953: TBaseVectorList; // +17C
    FActions: TPersistentObjectList; // +180
    FEnabledAlignToFlagman: Boolean; // +184
    FUnitMinAlign: TXGameObject; // +188
    FUnitMaxAlign: TXGameObject; // +18C
    FField0303: TPersistentObjectList; // +190
    FVisible: Boolean; // +194
    FField0568: TAffineVectorList; // +198
    FBVRayCastIntersected: Integer; // +19C
    FStretchWallMode: Boolean; // +1A0
    FDirectDelayExecuteTime: Single; // +1A4
    FDirectDelayExecuteState: Integer; // +1A8
    FNoRebuildCmds: Boolean; // +1AC
    procedure Assign(Source: TPersistent); override; // @0092536C
    function GetDisplayName: string; override; // @00925530
    constructor Create(Collection: TCollection); override; // @00924E58
    destructor Destroy; override; // @00925244
    function GetPlayer: TObject; // @00923CEC
    function GetPlayerName: string; // @00923CF4
    procedure CancelCollecting; // @00923D24
    procedure StateMachineEvaluate; // @00923D58
    procedure DoProgress(var DT: TProgressTimes); // @00923D68
    procedure LoadFromBinStream(Stream: TStream; AValue: Byte); // @00923DE8
    procedure SaveToBinStream(Stream: TStream; AValue: Byte); // @00924688
    procedure SetStateMachine(Value: TXStateMachine); // @00924E28
    procedure SetAlignIndex(Value: Integer); // @00925588
    function GetGameObject(Index: Integer): TXGameObject; // @009255A8
    procedure AddGameObjects(AValue: TList); // @009255C4
    procedure AddGameObject(GO: TXGameObject); // @009255F8
    procedure RemoveGameObject(GO: TXGameObject); // @00925654
    procedure DeleteGameObjectNoRebuildCmds(Index: Integer); // @00925674
    procedure RemoveGameObjectNoRebuildCmds(GO: TXGameObject); // @00925754
    procedure SetFlagman(Value: TXGameObject); // @00925770
    function IndexOfGameObject(GO: TXGameObject): Integer; // @00925798
    procedure ClearGameObjects; // @009257A4
    function GetCountGameObjects: Integer; // @009257D0
    procedure SetStateTargetObject(Value: TObject); // @009257D8
    procedure SetStateTargetPosition(Value: TOSWCoordinates); // @009257DC
    procedure SwitchToState(const AState: string; ATarget: TObject; APosition: TAffineVector); overload; // @009257E8
    procedure SwitchToState(const AState: string); overload; // @00925828
    procedure ExecuteState(const AState: string); overload; // @00925834
    procedure ExecuteState(AIndex: Integer); overload; // @00925888
    procedure DelayExecuteState(const AState: string; ADelay: Single); // @009258DC
    procedure CancelDelayExecuteState; // @0092595C
    procedure CalcEnemyGroupData(MaxDistance: Single); // @00925984
    function CountOfEnemyGroup: Integer; // @00925B0C
    function GetEnemyGroupHandle(Index: Integer): TXGroup; // @00925B20
    function GetEnemyGroupDist(Index: Integer): Single; // @00925B48
    function GetEnemyGroupMyrq(Index: Integer): TXRelativeQuarter; // @00925B80
    function GetEnemyGroupHisrq(Index: Integer): TXRelativeQuarter; // @00925BAC
    procedure CalcFriendGroupData(MaxDistance: Single); // @00925D40
    function CountOfFriendGroup: Integer; // @00925DEC
    function GetFriendGroupHandle(Index: Integer): TXGroup; // @00925E00
    function GetFriendGroupDist(Index: Integer): Single; // @00925E30
    function GetFriendGroupMyrq(Index: Integer): TXRelativeQuarter; // @00925E68
    function GetFriendGroupHisrq(Index: Integer): TXRelativeQuarter; // @00925E94
    function GetMinDistToEnemyGroup: Single; // @00925EC0
    function GetMinDistToFriendGroup: Single; // @00925EF4
    function GetMinDistHandleToEnemyGroup: TXGroup; // @00925F28
    function GetMinDistHandleToFriendGroup: TXGroup; // @00925F50
    function GetFriendCountInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; // @00925F78
    function GetEnemyCountInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; // @00925FD0
    function GetNearestFriendIndexInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; // @00926028
    function GetNearestEnemyIndexInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; // @009260A8
    function GetNearestFriendIndexInDist(MaxDistance: Single): Integer; // @00926128
    function GetNearestEnemyIndexInDist(MaxDistance: Single): Integer; // @00926194
    function GetExistFriendInDist(MaxDistance: Single): Boolean; // @00926200
    function GetExistEnemyInDist(MaxDistance: Single): Boolean; // @00926244
    function GetExistFriendInQuarter(A0: Single; A1: TXRelativeQuarter): Boolean; // @00926288
    function GetExistEnemyInQuarter(A0: Single; A1: TXRelativeQuarter): Boolean; // @009262E0
    function GetNearestEnemyIndexInFront(MaxDistance: Single): Integer; // @00926338
    function GetNearestEnemyIndexInMyFront(MaxDistance: Single): Integer; // @009263BC
    function GetFriendGroupBetweenGroup(Target: TXGroup): TXGroup; // @0092643C
    procedure GetGroupQuadrangle(out P1, P2, P3, P4: TAffineVector); // @009264C4
    function GetFriendGroupBetweenGroupLine(Target: TXGroup): TXGroup; // @00926738
    function GetFriendGroupBetweenGroupInMyFOV(Target: TXGroup; Angle: Single): TXGroup; // @00926894
    function GetEnemyGroupBetweenGroup(Target: TXGroup): TXGroup; // @00926B30
    function GetEnemyGroupBetweenGroupLine(Target: TXGroup): TXGroup; // @00926BB8
    function GetEnemyGroupBetweenGroupInMyFOV(Target: TXGroup; Angle: Single): TXGroup; // @00926D14
    function GetGroupBetweenGroupCoord(const First, Last: TAffineVector): TXGroup; // @00926FB0
    procedure CalcCentralDirection; // @009271DC
    procedure CalcCentralPosition; // @00927274
    procedure CalcCentralPositionAndDirection; // @00927304
    procedure FastCalcCentralPosition; // @009274AC
    function GetCenterFirstRow: TAffineVector; // @00927948
    function GetCenterLastRow: TAffineVector; // @00927A9C
    function GetCenterFirstCol: TAffineVector; // @00927BF0
    function GetCenterLastCol: TAffineVector; // @00927C98
    function GetDirectPathToGroup(Target: TXGroup): Boolean; // @00927D40
    function GetTurnPosition(const V: TAffineVector; var Value: Single; Value2: Single): TAffineVector; // @00927DA4
    procedure TurnToGroup(Target: TXGroup); // @00927DFC
    function GetAngleViaDirection: Single; // @00927E54
    function GetInvertAngleViaDirection: Single; // @00927EC8
    function GetComeToGroupNoTest(AGroup: TXGroup; Value: Single): TAffineVector; // @00927F4C
    function GetComeToGroup(Target: TXGroup; out Value: Single): TAffineVector; // @00927FB0
    function GetEvadeFromGroup(Target: TXGroup; out Value: Single): TAffineVector; // @0092800C
    function GetAngleToGroup(Target: TXGroup): Single; // @00928090
    function GetAngleViaCentralDirection: Single; // @0092814C
    function GetInFrontOfGroup(AGroup: TXGroup): Boolean; // @009281C0
    function GetStretchBrushRows: Integer; // @009287B0
    function GetStretchBrushvDir: TAffineVector; // @009287C0
    function GetLastTrackPositionOrgrPosition(Value: Boolean): TAffineVector; // @009287DC
    function GetLastTrackPositionOrCenterFirstRow(Value: Boolean): TAffineVector; // @00928828
    function GetLastTrackDirectionOrgrDirection(ATrack: Boolean): TAffineVector; // @0092886C
    function GetLastTrackDirectionOrCentralDirection(ATrack: Boolean): TAffineVector; // @009288D4
    procedure ApplyStretchBrush; // @0092893C
    function AddNewAction: TXStateMachineStack; // @009289F0
    function ActionsCount: Integer; // @00928A14
    function ActionByIndex(Index: Integer): TXStateMachineStack; // @00928A20
    procedure DeleteActionByIndex(Index: Integer); // @00928A5C
    procedure ClearActions; // @00928A94
    procedure AddTrackPosition; // @00928AA0
    procedure ClearTrackPositions; // @00928AF8
    procedure DeleteTrackPositions(Index: Integer); // @00928B20
    function GetTrackPositionByIndex(Index: Integer; out V: TAffineVector): Boolean; // @00928B70
    function GetTrackAngleByIndex(Index: Integer; out Value: Single): Boolean; // @00928BE8
    function GetTrackColsByIndex(Index: Integer; out Index2: Integer): Boolean; // @00928C44
    function GetTrackPositionsCount: Integer; // @00928CA8
    procedure SetDesignTime(Value: Boolean); // @00928CB4
    function TestLine(const Origin, Heading: TAffineVector; ADistance, AStep: Single): TAffineVector; // @00928CB8
    function CheckLine(const V, V2: TAffineVector; AStep: Single): Boolean; // @00928E54
    function CheckLinePriority(const V, V2: TAffineVector; APriority: Integer; AStep: Single): Boolean; // @00929244
    function TraceLine(const V, V2: TAffineVector; var AOut: TAffineVector; Value: Single): Boolean; // @0092927C
    function CheckLineSoft(const P1, P2: TAffineVector; var Res: TAffineVector): TXCollisionTestState; // @009295F8
    function DirectVisibleGroup(AGroup: TXGroup; APriority: Single; Index: Integer): Boolean; // @00929C68
    function CheckLineToGroup(AGroup: TXGroup; APriority: Integer): Boolean; // @00929E10
    procedure Apply; // @00929E80
    procedure ApplyEXT; // @0092AAE8
    procedure SetPosition(const Value: TAffineVector); // @0092B5D0
    procedure SetObjectsDirection(const ADir: TAffineVector); // @00931580
    function GetObjectsDirection: TAffineVector; // @009316DC
    procedure SetMinX(Value: Single); // @009316F4
    procedure SetMinY(Value: Single); // @0093171C
    procedure SetOffsetX(Value: Single); // @00931744
    procedure SetOffsetY(Value: Single); // @0093176C
    procedure SetRandomOffset(Value: Boolean); // @00931794
    procedure SetMovementMode(Value: TXMovementMode); // @009317AC
    procedure SetAngle(Value: Single); // @009317B4
    function GetNearestObject(Index: Integer): TObject; // @009317C4
    function CountNearestObjects: Integer; // @009317F0
    procedure ClearNearestObjects; // @009317FC
    procedure GetNearestObjectSinArea(CX, CZ, Value, Value2: Single); // @00931808
    procedure SetPicked(Value: Boolean); // @009318B0
    procedure RebuildCmds; // @009318F0
    function GetObjectExists(AName: string): Boolean; // @00931950
    function GetNearestObjectDistance(AObject: TXGameObject): TXGameObject; // @009319E8
    function GetTopLeftCoord: TAffineVector; // @00931A5C
    function GetTopRightCoord: TAffineVector; // @00931B48
    function GetBottomLeftCoord: TAffineVector; // @00931C34
    function GetBottomRightCoord: TAffineVector; // @00931D20
    function GetTopLeftCoordTarget: TAffineVector; // @00931E0C
    function GetTopRightCoordTarget: TAffineVector; // @00931EE4
    function GetBottomLeftCoordTarget: TAffineVector; // @00931FBC
    function GetBottomRightCoordTarget: TAffineVector; // @00932094
    function GetDistanceTarget(AGroup: TXGroup): Single; // @0093216C
    function GetAbsoluteHeight: Single; // @00932360
    function GetAbsoluteWidth: Single; // @00932388
    function GetFastDistance(Target: TXGroup): Single; // @009323B0
    function GetDistance(AGroup: TXGroup): Single; // @009323DC
    function GetCircularRadius: Single; // @009325E0
    function IsIntersection(const V, V2, V3, V4: TAffineVector; P6: TXGroup): Boolean; // @0093265C
    function GetRelativeQuarterPointEXT(Value, Value2, AAngle: Single): TXRelativeQuarter; // @0093308C
    function GetRelativeQuarterEXT(Other: TXGroup; AAngle: Single): TXRelativeQuarter; // @009331A0
    function GetRetreatVector(ARadius, ADistance: Single): TAffineVector; // @009332D4
    function GetRadius: Single; // @00933538
    procedure SetStateTargetAngle(Value: Single); // @009335B8
    function GetGameObjectIndex(GO: TXGameObject): Integer; // @009335C8
    procedure GameObjectMovementModeChanged(GO: TXGameObject; AMoving: TXMovementMode); // @009335D4
    procedure GameObjectAlignReached(GO: TXGameObject; AIndex: Integer); // @0093362C
    procedure GameObjectCollectingReached(GO: TXGameObject; ATrack: Integer); // @00933668
    procedure GameObjectCollectingTestChanged(GO: TXGameObject); // @00933704
    procedure DoCollectingReached(AValue: Integer); // @00933760
    procedure SetDirectPosDir(const APosition, ADirection: TAffineVector); // @00933774
    procedure SetDirectCentralPosDir(const APosition, ADirection: TAffineVector); // @0093379C
    procedure SetVisible(Value: Boolean); // @009337E4
    procedure ResetLastTimeFastCalcCentralPosition; // @00933824
    procedure SetPositionTrackPoints(const ATarget: TAffineVector; ANodes: TXTrackNodeList); // @00933834
    procedure SetCollectingIndex(Value: Integer); // @00933B74
    property Name: string read FName write FName;
    property GameObjectsGrid: TXGameObjectsGrid read FGameObjectsGrid;
    property CountGameObjects: Integer read GetCountGameObjects;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property priority: Integer read Fpriority write Fpriority;
    property Tag: Integer read FTag write FTag;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property TagString: string read FTagString write FTagString;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property Enabled: Boolean read FEnabled write FEnabled;
    property Player: TObject read GetPlayer;
    property PlayerName: string read GetPlayerName;
    property StateTargetObject: TObject read FStateTargetObject write SetStateTargetObject;
    property StateTargetPosition: TOSWCoordinates read FStateTargetPosition write SetStateTargetPosition;
    property StateTargetAngle: Single read FStateTargetAngle write SetStateTargetAngle;
    property StretchWallMode: Boolean read FStretchWallMode write FStretchWallMode;
    property TagControl: Integer read FTagControl write FTagControl;
    property DesignTime: Boolean read FDesignTime write SetDesignTime;
    property MinX: Single read FMinX write SetMinX;
    property MinY: Single read FMinY write SetMinY;
    property OffsetX: Single read FOffsetX write SetOffsetX;
    property OffsetY: Single read FOffsetY write SetOffsetY;
    property RandomOffset: Boolean read FRandomOffset write SetRandomOffset;
    property MovementMode: TXMovementMode read FMovementMode write SetMovementMode;
    property Angle: Single read FAngle write SetAngle;
    property NearestPoint: Boolean read FNearestPoint write FNearestPoint;
    property FindPath: Boolean read FFindPath;
    property DirectPath: Boolean read FDirectPath;
    property DirectPathColPointCancel: Boolean read FDirectPathColPointCancel write FDirectPathColPointCancel;
    property Circular: Boolean read FCircular write FCircular;
    property CircularBuilded: Boolean read FCircularBuilded write FCircularBuilded;
    property BaseReflect: Boolean read FBaseReflect;
    property FinalReflect: Boolean read FFinalReflect;
    property CollectingCount: Integer read FCollectingCount;
    property CollectingIndex: Integer read FCollectingIndex write SetCollectingIndex;
    property AlignCount: Integer read FAlignCount;
    property AlignIndex: Integer read FAlignIndex write SetAlignIndex;
    property AdditingMode: Boolean read FAdditingMode write FAdditingMode;
    property CCDirToPos: Boolean read FCCDirToPos write FCCDirToPos;
    property CollisionInterface: TXCollisionInterface read FCollisionInterface;
    property PermitWidthReflection: Boolean read FPermitWidthReflection write FPermitWidthReflection;
    property PermitHeightReflection: Boolean read FPermitHeightReflection write FPermitHeightReflection;
    property MakeCollectingPoints: Boolean read FMakeCollectingPoints write FMakeCollectingPoints;
    property SmoothPointsStart: Boolean read FSmoothPointsStart write FSmoothPointsStart;
    property SmoothPointsEnd: Boolean read FSmoothPointsEnd write FSmoothPointsEnd;
    property UseArrowAngle: Boolean read FUseArrowAngle write FUseArrowAngle;
    property StretchFactor: Single read FStretchFactor write FStretchFactor;
    property CollectingPointsMinAngle: Single read FCollectingPointsMinAngle write FCollectingPointsMinAngle;
    property PosCorrected: Boolean read FPosCorrected;
    property Picked: Boolean read FPicked write SetPicked;
    property Cmds: TXCmds read FCmds;
    property MinDistIndexToEnemyGroup: Integer read FMinDistIndexToEnemyGroup;
    property MinDistIndexToFriendGroup: Integer read FMinDistIndexToFriendGroup;
    property RQFOV: Single read FRQFOV write FRQFOV;
    property MovementGameObjects: Integer read FMovementGameObjects;
    property LastMovementTime: Single read FLastMovementTime;
    property PositionChanged: Boolean read FPositionChanged write FPositionChanged;
    property ArmyIndex: Integer read FArmyIndex write FArmyIndex;
    property StateCollectingPointReached: string read FStateCollectingPointReached write FStateCollectingPointReached;
    property FormationChanged: Boolean read FFormationChanged write FFormationChanged;
    property StretchMatIndex: Integer read FStretchMatIndex write FStretchMatIndex;
    property Flagman: TXGameObject read FFlagman write SetFlagman;
    property IntersectionKoef: Single read FIntersectionKoef write FIntersectionKoef;
    property ExtPointsBuild: Boolean read FExtPointsBuild write FExtPointsBuild;
    property ExtPointsMinDist: Single read FExtPointsMinDist write FExtPointsMinDist;
    property ExtPointsMaxDist: Single read FExtPointsMaxDist write FExtPointsMaxDist;
    property ExtPointsAngle: Single read FExtPointsAngle write FExtPointsAngle;
    property EnabledAlignToFlagman: Boolean read FEnabledAlignToFlagman write FEnabledAlignToFlagman;
    property UnitMinAlign: TXGameObject read FUnitMinAlign write FUnitMinAlign;
    property UnitMaxAlign: TXGameObject read FUnitMaxAlign write FUnitMaxAlign;
    property Visible: Boolean read FVisible write SetVisible;
    property BVRayCastIntersected: Integer read FBVRayCastIntersected write FBVRayCastIntersected;
    property DirectDelayExecuteTime: Single read FDirectDelayExecuteTime write FDirectDelayExecuteTime;
    property DirectDelayExecuteState: Integer read FDirectDelayExecuteState write FDirectDelayExecuteState;
    property NoRebuildCmds: Boolean read FNoRebuildCmds write FNoRebuildCmds;
    property GameObject[Index: Integer]: TXGameObject read GetGameObject; // ?
    property EnemyGroupHandle[Index: Integer]: TXGroup read GetEnemyGroupHandle; // ?
    property EnemyGroupDist[Index: Integer]: Single read GetEnemyGroupDist; // ?
    property EnemyGroupMyrq[Index: Integer]: TXRelativeQuarter read GetEnemyGroupMyrq; // ?
    property EnemyGroupHisrq[Index: Integer]: TXRelativeQuarter read GetEnemyGroupHisrq; // ?
    property FriendGroupHandle[Index: Integer]: TXGroup read GetFriendGroupHandle; // ?
    property FriendGroupDist[Index: Integer]: Single read GetFriendGroupDist; // ?
    property FriendGroupMyrq[Index: Integer]: TXRelativeQuarter read GetFriendGroupMyrq; // ?
    property FriendGroupHisrq[Index: Integer]: TXRelativeQuarter read GetFriendGroupHisrq; // ?
    property MinDistToEnemyGroup: Single read GetMinDistToEnemyGroup; // ?
    property MinDistToFriendGroup: Single read GetMinDistToFriendGroup; // ?
    property MinDistHandleToEnemyGroup: TXGroup read GetMinDistHandleToEnemyGroup; // ?
    property MinDistHandleToFriendGroup: TXGroup read GetMinDistHandleToFriendGroup; // ?
    property NearestFriendIndexInDist[MaxDistance: Single]: Integer read GetNearestFriendIndexInDist; // ?
    property NearestEnemyIndexInDist[MaxDistance: Single]: Integer read GetNearestEnemyIndexInDist; // ?
    property ExistFriendInDist[MaxDistance: Single]: Boolean read GetExistFriendInDist; // ?
    property ExistEnemyInDist[MaxDistance: Single]: Boolean read GetExistEnemyInDist; // ?
    property NearestEnemyIndexInFront[MaxDistance: Single]: Integer read GetNearestEnemyIndexInFront; // ?
    property NearestEnemyIndexInMyFront[MaxDistance: Single]: Integer read GetNearestEnemyIndexInMyFront; // ?
    property FriendGroupBetweenGroup[Target: TXGroup]: TXGroup read GetFriendGroupBetweenGroup; // ?
    property FriendGroupBetweenGroupLine[Target: TXGroup]: TXGroup read GetFriendGroupBetweenGroupLine; // ?
    property EnemyGroupBetweenGroup[Target: TXGroup]: TXGroup read GetEnemyGroupBetweenGroup; // ?
    property EnemyGroupBetweenGroupLine[Target: TXGroup]: TXGroup read GetEnemyGroupBetweenGroupLine; // ?
    property CenterFirstRow: TAffineVector read GetCenterFirstRow; // ?
    property CenterLastRow: TAffineVector read GetCenterLastRow; // ?
    property CenterFirstCol: TAffineVector read GetCenterFirstCol; // ?
    property CenterLastCol: TAffineVector read GetCenterLastCol; // ?
    property DirectPathToGroup[Target: TXGroup]: Boolean read GetDirectPathToGroup; // ?
    property AngleViaDirection: Single read GetAngleViaDirection; // ?
    property InvertAngleViaDirection: Single read GetInvertAngleViaDirection; // ?
    property AngleToGroup[Target: TXGroup]: Single read GetAngleToGroup; // ?
    property AngleViaCentralDirection: Single read GetAngleViaCentralDirection; // ?
    property InFrontOfGroup[AGroup: TXGroup]: Boolean read GetInFrontOfGroup; // ?
    property StretchBrushRows: Integer read GetStretchBrushRows; // ?
    property StretchBrushvDir: TAffineVector read GetStretchBrushvDir; // ?
    property LastTrackPositionOrgrPosition[Value: Boolean]: TAffineVector read GetLastTrackPositionOrgrPosition; // ?
    property LastTrackPositionOrCenterFirstRow[Value: Boolean]: TAffineVector read GetLastTrackPositionOrCenterFirstRow; // ?
    property LastTrackDirectionOrgrDirection[ATrack: Boolean]: TAffineVector read GetLastTrackDirectionOrgrDirection; // ?
    property LastTrackDirectionOrCentralDirection[ATrack: Boolean]: TAffineVector read GetLastTrackDirectionOrCentralDirection; // ?
    property TrackPositionsCount: Integer read GetTrackPositionsCount; // ?
    property ObjectsDirection: TAffineVector read GetObjectsDirection write SetObjectsDirection;
    property NearestObject[Index: Integer]: TObject read GetNearestObject; // ?
    property ObjectExists[AName: string]: Boolean read GetObjectExists; // ?
    property NearestObjectDistance[AObject: TXGameObject]: TXGameObject read GetNearestObjectDistance; // ?
    property TopLeftCoord: TAffineVector read GetTopLeftCoord; // ?
    property TopRightCoord: TAffineVector read GetTopRightCoord; // ?
    property BottomLeftCoord: TAffineVector read GetBottomLeftCoord; // ?
    property BottomRightCoord: TAffineVector read GetBottomRightCoord; // ?
    property TopLeftCoordTarget: TAffineVector read GetTopLeftCoordTarget; // ?
    property TopRightCoordTarget: TAffineVector read GetTopRightCoordTarget; // ?
    property BottomLeftCoordTarget: TAffineVector read GetBottomLeftCoordTarget; // ?
    property BottomRightCoordTarget: TAffineVector read GetBottomRightCoordTarget; // ?
    property DistanceTarget[AGroup: TXGroup]: Single read GetDistanceTarget; // ?
    property AbsoluteHeight: Single read GetAbsoluteHeight; // ?
    property AbsoluteWidth: Single read GetAbsoluteWidth; // ?
    property FastDistance[Target: TXGroup]: Single read GetFastDistance; // ?
    property Distance[AGroup: TXGroup]: Single read GetDistance; // ?
    property CircularRadius: Single read GetCircularRadius; // ?
    property Radius: Single read GetRadius; // ?
    property GameObjectIndex[GO: TXGameObject]: Integer read GetGameObjectIndex; // ?
    property Actions: TPersistentObjectList read FActions write FActions; // ?
    property GameObjects: TPersistentObjectList read FGameObjects write FGameObjects; // ?
    property Position: TAffineVector read FPosition write SetPosition;
    property Unknown108: Integer read FUnknown108 write FUnknown108; // ?
  end;

  { InstanceSize 28 }
  TXGroups = class(TCollection)
  public
    FPlayer: TObject; // +18
    destructor Destroy; override; // @00933964
    function GetStateMachine: TXStateMachine; // @009338E8
    function GetInterval: Integer; // @009338F8
    function GetDateTimeManager: TXDateTimeManager; // @0093390C
    constructor Create(APlayer: TObject); // @00933920
    function GetItems(Index: Integer): TXGroup; // @0093398C
    function GetGroupByName(AName: string): TXGroup; // @009339A0
    function Add: TXGroup; // @00933A2C
    procedure DoProgress(const AValue: TProgressTimes); // @00933A44
    procedure LoadFromBinStream(Stream: TStream; AValue: Byte); // @00933A78
    procedure SaveToBinStream(Stream: TStream; AValue: Byte); // @00933B08
    property StateMachine: TXStateMachine read GetStateMachine;
    property Interval: Integer read GetInterval;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property Items[Index: Integer]: TXGroup read GetItems; default;
    property GroupByName[AName: string]: TXGroup read GetGroupByName; // ?
    property Player: TObject read FPlayer write FPlayer;
  end;

var
  cMovementMode: array[TXMovementMode] of string; // @00A29ECC

function GetScriptHandleByGroup(A0: TXGroup): Integer; // @00923C10
function GetGroupByScriptHandle(Handle: Integer; Players: TObject): TXGroup; // @00923C4C

implementation


function GetScriptHandleByGroup(A0: TXGroup): Integer; {@00923C10}
begin
end;

function GetGroupByScriptHandle(Handle: Integer; Players: TObject): TXGroup; {@00923C4C}
begin
end;

function TXGroup.GetPlayer: TObject; {@00923CEC}
begin
end;

function TXGroup.GetPlayerName: string; {@00923CF4}
begin
end;

procedure TXGroup.CancelCollecting; {@00923D24}
begin
end;

procedure TXGroup.StateMachineEvaluate; {@00923D58}
begin
end;

procedure TXGroup.DoProgress(var DT: TProgressTimes); {@00923D68}
begin
end;

procedure TXGroup.LoadFromBinStream(Stream: TStream; AValue: Byte); {@00923DE8}
begin
end;

procedure TXGroup.SaveToBinStream(Stream: TStream; AValue: Byte); {@00924688}
begin
end;

procedure TXGroup.SetStateMachine(Value: TXStateMachine); {@00924E28}
begin
end;

constructor TXGroup.Create(Collection: TCollection); {@00924E58}
begin
end;

destructor TXGroup.Destroy; {@00925244}
begin
end;

procedure TXGroup.Assign(Source: TPersistent); {@0092536C}
begin
end;

function TXGroup.GetDisplayName: string; {@00925530}
begin
end;

procedure TXGroup.SetAlignIndex(Value: Integer); {@00925588}
begin
end;

function TXGroup.GetGameObject(Index: Integer): TXGameObject; {@009255A8}
begin
end;

procedure TXGroup.AddGameObjects(AValue: TList);
var
  I: Integer;
begin
  if AValue <> nil then
    for I := 0 to AValue.Count - 1 do
      AddGameObject(TXGameObject(AValue[I]));
end;

procedure TXGroup.AddGameObject(GO: TXGameObject); {@009255F8}
begin
end;

procedure TXGroup.RemoveGameObject(GO: TXGameObject); {@00925654}
begin
end;

procedure TXGroup.DeleteGameObjectNoRebuildCmds(Index: Integer); {@00925674}
begin
end;

procedure TXGroup.RemoveGameObjectNoRebuildCmds(GO: TXGameObject); {@00925754}
begin
end;

procedure TXGroup.SetFlagman(Value: TXGameObject); {@00925770}
begin
end;

function TXGroup.IndexOfGameObject(GO: TXGameObject): Integer; {@00925798}
begin
end;

procedure TXGroup.ClearGameObjects; {@009257A4}
begin
end;

function TXGroup.GetCountGameObjects: Integer; {@009257D0}
begin
end;

procedure TXGroup.SetStateTargetObject(Value: TObject); {@009257D8}
begin
end;

procedure TXGroup.SetStateTargetPosition(Value: TOSWCoordinates); {@009257DC}
begin
end;

procedure TXGroup.SwitchToState(const AState: string; ATarget: TObject; APosition: TAffineVector); {@009257E8}
begin
end;

procedure TXGroup.SwitchToState(const AState: string); {@00925828}
begin
end;

procedure TXGroup.ExecuteState(const AState: string); {@00925834}
begin
end;

procedure TXGroup.ExecuteState(AIndex: Integer); {@00925888}
begin
end;

procedure TXGroup.DelayExecuteState(const AState: string; ADelay: Single); {@009258DC}
begin
end;

procedure TXGroup.CancelDelayExecuteState; {@0092595C}
begin
end;

procedure TXGroup.CalcEnemyGroupData(MaxDistance: Single); {@00925984}
begin
end;

function TXGroup.CountOfEnemyGroup: Integer; {@00925B0C}
begin
end;

function TXGroup.GetEnemyGroupHandle(Index: Integer): TXGroup; {@00925B20}
begin
end;

function TXGroup.GetEnemyGroupDist(Index: Integer): Single; {@00925B48}
begin
end;

function TXGroup.GetEnemyGroupMyrq(Index: Integer): TXRelativeQuarter; {@00925B80}
begin
end;

function TXGroup.GetEnemyGroupHisrq(Index: Integer): TXRelativeQuarter; {@00925BAC}
begin
end;

procedure TXGroup.CalcFriendGroupData(MaxDistance: Single); {@00925D40}
begin
end;

function TXGroup.CountOfFriendGroup: Integer; {@00925DEC}
begin
end;

function TXGroup.GetFriendGroupHandle(Index: Integer): TXGroup; {@00925E00}
begin
end;

function TXGroup.GetFriendGroupDist(Index: Integer): Single; {@00925E30}
begin
end;

function TXGroup.GetFriendGroupMyrq(Index: Integer): TXRelativeQuarter; {@00925E68}
begin
end;

function TXGroup.GetFriendGroupHisrq(Index: Integer): TXRelativeQuarter; {@00925E94}
begin
end;

function TXGroup.GetMinDistToEnemyGroup: Single; {@00925EC0}
begin
end;

function TXGroup.GetMinDistToFriendGroup: Single; {@00925EF4}
begin
end;

function TXGroup.GetMinDistHandleToEnemyGroup: TXGroup; {@00925F28}
begin
end;

function TXGroup.GetMinDistHandleToFriendGroup: TXGroup; {@00925F50}
begin
end;

function TXGroup.GetFriendCountInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; {@00925F78}
begin
end;

function TXGroup.GetEnemyCountInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; {@00925FD0}
begin
end;

function TXGroup.GetNearestFriendIndexInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; {@00926028}
begin
end;

function TXGroup.GetNearestEnemyIndexInQuarter(A0: Single; A1: TXRelativeQuarter): Integer; {@009260A8}
begin
end;

function TXGroup.GetNearestFriendIndexInDist(MaxDistance: Single): Integer; {@00926128}
begin
end;

function TXGroup.GetNearestEnemyIndexInDist(MaxDistance: Single): Integer; {@00926194}
begin
end;

function TXGroup.GetExistFriendInDist(MaxDistance: Single): Boolean; {@00926200}
begin
end;

function TXGroup.GetExistEnemyInDist(MaxDistance: Single): Boolean; {@00926244}
begin
end;

function TXGroup.GetExistFriendInQuarter(A0: Single; A1: TXRelativeQuarter): Boolean; {@00926288}
begin
end;

function TXGroup.GetExistEnemyInQuarter(A0: Single; A1: TXRelativeQuarter): Boolean; {@009262E0}
begin
end;

function TXGroup.GetNearestEnemyIndexInFront(MaxDistance: Single): Integer; {@00926338}
begin
end;

function TXGroup.GetNearestEnemyIndexInMyFront(MaxDistance: Single): Integer; {@009263BC}
begin
end;

function TXGroup.GetFriendGroupBetweenGroup(Target: TXGroup): TXGroup; {@0092643C}
begin
end;

procedure TXGroup.GetGroupQuadrangle(out P1, P2, P3, P4: TAffineVector); {@009264C4}
begin
end;

function TXGroup.GetFriendGroupBetweenGroupLine(Target: TXGroup): TXGroup; {@00926738}
begin
end;

function TXGroup.GetFriendGroupBetweenGroupInMyFOV(Target: TXGroup; Angle: Single): TXGroup; {@00926894}
begin
end;

function TXGroup.GetEnemyGroupBetweenGroup(Target: TXGroup): TXGroup; {@00926B30}
begin
end;

function TXGroup.GetEnemyGroupBetweenGroupLine(Target: TXGroup): TXGroup; {@00926BB8}
begin
end;

function TXGroup.GetEnemyGroupBetweenGroupInMyFOV(Target: TXGroup; Angle: Single): TXGroup; {@00926D14}
begin
end;

function TXGroup.GetGroupBetweenGroupCoord(const First, Last: TAffineVector): TXGroup; {@00926FB0}
begin
end;

procedure TXGroup.CalcCentralDirection; {@009271DC}
begin
end;

procedure TXGroup.CalcCentralPosition; {@00927274}
begin
end;

procedure TXGroup.CalcCentralPositionAndDirection; {@00927304}
begin
end;

procedure TXGroup.FastCalcCentralPosition; {@009274AC}
begin
end;

function TXGroup.GetCenterFirstRow: TAffineVector; {@00927948}
begin
end;

function TXGroup.GetCenterLastRow: TAffineVector; {@00927A9C}
begin
end;

function TXGroup.GetCenterFirstCol: TAffineVector; {@00927BF0}
begin
end;

function TXGroup.GetCenterLastCol: TAffineVector; {@00927C98}
begin
end;

function TXGroup.GetDirectPathToGroup(Target: TXGroup): Boolean; {@00927D40}
begin
end;

function TXGroup.GetTurnPosition(const V: TAffineVector; var Value: Single; Value2: Single): TAffineVector; {@00927DA4}
begin
end;

procedure TXGroup.TurnToGroup(Target: TXGroup); {@00927DFC}
begin
end;

function TXGroup.GetAngleViaDirection: Single; {@00927E54}
begin
end;

function TXGroup.GetInvertAngleViaDirection: Single; {@00927EC8}
begin
end;

function TXGroup.GetComeToGroupNoTest(AGroup: TXGroup; Value: Single): TAffineVector; {@00927F4C}
begin
end;

function TXGroup.GetComeToGroup(Target: TXGroup; out Value: Single): TAffineVector; {@00927FB0}
begin
end;

function TXGroup.GetEvadeFromGroup(Target: TXGroup; out Value: Single): TAffineVector; {@0092800C}
begin
end;

function TXGroup.GetAngleToGroup(Target: TXGroup): Single; {@00928090}
begin
end;

function TXGroup.GetAngleViaCentralDirection: Single; {@0092814C}
begin
end;

function TXGroup.GetInFrontOfGroup(AGroup: TXGroup): Boolean; {@009281C0}
begin
end;

function TXGroup.GetStretchBrushRows: Integer; {@009287B0}
begin
end;

function TXGroup.GetStretchBrushvDir: TAffineVector; {@009287C0}
begin
end;

function TXGroup.GetLastTrackPositionOrgrPosition(Value: Boolean): TAffineVector; {@009287DC}
begin
end;

function TXGroup.GetLastTrackPositionOrCenterFirstRow(Value: Boolean): TAffineVector; {@00928828}
begin
end;

function TXGroup.GetLastTrackDirectionOrgrDirection(ATrack: Boolean): TAffineVector; {@0092886C}
begin
end;

function TXGroup.GetLastTrackDirectionOrCentralDirection(ATrack: Boolean): TAffineVector; {@009288D4}
begin
end;

procedure TXGroup.ApplyStretchBrush; {@0092893C}
begin
end;

function TXGroup.AddNewAction: TXStateMachineStack; {@009289F0}
begin
end;

function TXGroup.ActionsCount: Integer; {@00928A14}
begin
end;

function TXGroup.ActionByIndex(Index: Integer): TXStateMachineStack; {@00928A20}
begin
end;

procedure TXGroup.DeleteActionByIndex(Index: Integer); {@00928A5C}
begin
end;

procedure TXGroup.ClearActions; {@00928A94}
begin
end;

procedure TXGroup.AddTrackPosition; {@00928AA0}
begin
end;

procedure TXGroup.ClearTrackPositions; {@00928AF8}
begin
end;

procedure TXGroup.DeleteTrackPositions(Index: Integer); {@00928B20}
begin
end;

function TXGroup.GetTrackPositionByIndex(Index: Integer; out V: TAffineVector): Boolean; {@00928B70}
begin
end;

function TXGroup.GetTrackAngleByIndex(Index: Integer; out Value: Single): Boolean; {@00928BE8}
begin
end;

function TXGroup.GetTrackColsByIndex(Index: Integer; out Index2: Integer): Boolean; {@00928C44}
begin
end;

function TXGroup.GetTrackPositionsCount: Integer; {@00928CA8}
begin
end;

procedure TXGroup.SetDesignTime(Value: Boolean); {@00928CB4}
begin
end;

function TXGroup.TestLine(const Origin, Heading: TAffineVector; ADistance, AStep: Single): TAffineVector; {@00928CB8}
begin
end;

function TXGroup.CheckLine(const V, V2: TAffineVector; AStep: Single): Boolean; {@00928E54}
begin
end;

function TXGroup.CheckLinePriority(const V, V2: TAffineVector; APriority: Integer; AStep: Single): Boolean; {@00929244}
begin
end;

function TXGroup.TraceLine(const V, V2: TAffineVector; var AOut: TAffineVector; Value: Single): Boolean; {@0092927C}
begin
end;

function TXGroup.CheckLineSoft(const P1, P2: TAffineVector; var Res: TAffineVector): TXCollisionTestState; {@009295F8}
begin
end;

function TXGroup.DirectVisibleGroup(AGroup: TXGroup; APriority: Single; Index: Integer): Boolean; {@00929C68}
begin
end;

function TXGroup.CheckLineToGroup(AGroup: TXGroup; APriority: Integer): Boolean; {@00929E10}
begin
end;

procedure TXGroup.Apply; {@00929E80}
begin
end;

procedure TXGroup.ApplyEXT; {@0092AAE8}
begin
end;

procedure TXGroup.SetPosition(const Value: TAffineVector); {@0092B5D0}
begin
end;

procedure TXGroup.SetObjectsDirection(const ADir: TAffineVector); {@00931580}
begin
end;

function TXGroup.GetObjectsDirection: TAffineVector;
begin
  Result := FField0635;
end;

procedure TXGroup.SetMinX(Value: Single); {@009316F4}
begin
end;

procedure TXGroup.SetMinY(Value: Single); {@0093171C}
begin
end;

procedure TXGroup.SetOffsetX(Value: Single); {@00931744}
begin
end;

procedure TXGroup.SetOffsetY(Value: Single); {@0093176C}
begin
end;

procedure TXGroup.SetRandomOffset(Value: Boolean); {@00931794}
begin
end;

procedure TXGroup.SetMovementMode(Value: TXMovementMode); {@009317AC}
begin
end;

procedure TXGroup.SetAngle(Value: Single); {@009317B4}
begin
end;

function TXGroup.GetNearestObject(Index: Integer): TObject; {@009317C4}
begin
end;

function TXGroup.CountNearestObjects: Integer; {@009317F0}
begin
end;

procedure TXGroup.ClearNearestObjects; {@009317FC}
begin
end;

procedure TXGroup.GetNearestObjectSinArea(CX, CZ, Value, Value2: Single); {@00931808}
begin
end;

procedure TXGroup.SetPicked(Value: Boolean); {@009318B0}
begin
end;

procedure TXGroup.RebuildCmds; {@009318F0}
begin
end;

function TXGroup.GetObjectExists(AName: string): Boolean; {@00931950}
begin
end;

function TXGroup.GetNearestObjectDistance(AObject: TXGameObject): TXGameObject; {@009319E8}
begin
end;

function TXGroup.GetTopLeftCoord: TAffineVector; {@00931A5C}
begin
end;

function TXGroup.GetTopRightCoord: TAffineVector; {@00931B48}
begin
end;

function TXGroup.GetBottomLeftCoord: TAffineVector; {@00931C34}
begin
end;

function TXGroup.GetBottomRightCoord: TAffineVector; {@00931D20}
begin
end;

function TXGroup.GetTopLeftCoordTarget: TAffineVector; {@00931E0C}
begin
end;

function TXGroup.GetTopRightCoordTarget: TAffineVector; {@00931EE4}
begin
end;

function TXGroup.GetBottomLeftCoordTarget: TAffineVector; {@00931FBC}
begin
end;

function TXGroup.GetBottomRightCoordTarget: TAffineVector; {@00932094}
begin
end;

function TXGroup.GetDistanceTarget(AGroup: TXGroup): Single; {@0093216C}
begin
end;

function TXGroup.GetAbsoluteHeight: Single; {@00932360}
begin
end;

function TXGroup.GetAbsoluteWidth: Single; {@00932388}
begin
end;

function TXGroup.GetFastDistance(Target: TXGroup): Single; {@009323B0}
begin
end;

function TXGroup.GetDistance(AGroup: TXGroup): Single; {@009323DC}
begin
end;

function TXGroup.GetCircularRadius: Single; {@009325E0}
begin
end;

function TXGroup.IsIntersection(const V, V2, V3, V4: TAffineVector; P6: TXGroup): Boolean; {@0093265C}
begin
end;

function TXGroup.GetRelativeQuarterPointEXT(Value, Value2, AAngle: Single): TXRelativeQuarter; {@0093308C}
begin
end;

function TXGroup.GetRelativeQuarterEXT(Other: TXGroup; AAngle: Single): TXRelativeQuarter; {@009331A0}
begin
end;

function TXGroup.GetRetreatVector(ARadius, ADistance: Single): TAffineVector; {@009332D4}
begin
end;

function TXGroup.GetRadius: Single; {@00933538}
begin
end;

procedure TXGroup.SetStateTargetAngle(Value: Single); {@009335B8}
begin
end;

function TXGroup.GetGameObjectIndex(GO: TXGameObject): Integer; {@009335C8}
begin
end;

procedure TXGroup.GameObjectMovementModeChanged(GO: TXGameObject; AMoving: TXMovementMode); {@009335D4}
begin
end;

procedure TXGroup.GameObjectAlignReached(GO: TXGameObject; AIndex: Integer); {@0093362C}
begin
end;

procedure TXGroup.GameObjectCollectingReached(GO: TXGameObject; ATrack: Integer); {@00933668}
begin
end;

procedure TXGroup.GameObjectCollectingTestChanged(GO: TXGameObject); {@00933704}
begin
end;

procedure TXGroup.DoCollectingReached(AValue: Integer); {@00933760}
begin
end;

procedure TXGroup.SetDirectPosDir(const APosition, ADirection: TAffineVector); {@00933774}
begin
end;

procedure TXGroup.SetDirectCentralPosDir(const APosition, ADirection: TAffineVector); {@0093379C}
begin
end;

procedure TXGroup.SetVisible(Value: Boolean); {@009337E4}
begin
end;

procedure TXGroup.ResetLastTimeFastCalcCentralPosition; {@00933824}
begin
end;

procedure TXGroup.SetPositionTrackPoints(const ATarget: TAffineVector; ANodes: TXTrackNodeList); {@00933834}
begin
end;

function TXGroups.GetStateMachine: TXStateMachine; {@009338E8}
begin
end;

function TXGroups.GetInterval: Integer; {@009338F8}
begin
end;

function TXGroups.GetDateTimeManager: TXDateTimeManager; {@0093390C}
begin
end;

constructor TXGroups.Create(APlayer: TObject); {@00933920}
begin
end;

destructor TXGroups.Destroy; {@00933964}
begin
end;

function TXGroups.GetItems(Index: Integer): TXGroup; {@0093398C}
begin
end;

function TXGroups.GetGroupByName(AName: string): TXGroup; {@009339A0}
begin
end;

function TXGroups.Add: TXGroup; {@00933A2C}
begin
end;

procedure TXGroups.DoProgress(const AValue: TProgressTimes); {@00933A44}
begin
end;

procedure TXGroups.LoadFromBinStream(Stream: TStream; AValue: Byte); {@00933A78}
begin
end;

procedure TXGroups.SaveToBinStream(Stream: TStream; AValue: Byte); {@00933B08}
begin
end;

procedure TXGroup.SetCollectingIndex(Value: Integer); {@00933B74}
begin
end;

end.
