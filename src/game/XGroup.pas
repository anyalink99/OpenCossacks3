unit XGroup;

// TXGroup and its published-field spellings are native RTTI identities.
interface

uses XTypes, Math, Classes, OSWPersistentClasses, OSWGeometry, XGameObjectsGrid, XMath, XGameObject, XWorld, XCollisionMask, OSWMisc, XStateMachine, OSWVectorLists, XCmd, XDateTimeManager, XTrackNode;

type
  TGroupHandlePart = (ghPlayerIndex, ghGroupIndex); // @size $01
  TGroupHandle = array[TGroupHandlePart] of SmallInt;

  TXGroup = class(TCollectionItem) // @size $1B0
  protected
    FGroupName: AnsiString; // @offset $0C
    FGameObjects: TPersistentObjectList; // @offset $10
    FGameObjectsGrid: TXGameObjectsGrid; // @offset $14
  public
    FStateMachine: TXStateMachine; // @offset $18
    FPriority: Integer; // @offset $1C
  protected
    FInterval: Integer; // @offset $20
    FDeltaTime: Double; // @offset $28
    FEnabled: Boolean; // @offset $30
  public
    FStateTargetObject: TObject; // @offset $34
    FStateTargetPosition: TOSWCoordinates; // @offset $38
  protected
    FTagControl: Integer; // @offset $3C
    FFormationSizeX: Single; // @offset $40
    FFormationSizeY: Single; // @offset $44
    FPosition: TAffineVector; // @offset $48
    FDirection: TAffineVector; // @offset $54
  public
    FNearestPoint: Boolean; // @offset $60
    FDesignTime: Boolean; // @offset $61
  protected
    FTargetPosition: TAffineVector; // @offset $64
    FTargetDirection: TAffineVector; // @offset $70
    FPreviousTargetDirection: TAffineVector; // @offset $7C
    FMinX: Single; // @offset $88
    FMinY: Single; // @offset $8C
  public
    FOffsetX: Single; // @offset $90
    FOffsetY: Single; // @offset $94
    FRandomOffset: Boolean; // @offset $98
    FMovementMode: TXMovementMode; // @offset $99
    FAngle: Single; // @offset $9C
    FFindPath: Boolean; // @offset $A0
    FDirectPath: Boolean; // @offset $A1
    FDirectPathColPointCancel: Boolean; // @offset $A2
    FCircular: Boolean; // @offset $A3
  protected
    FCircularBuilded: Boolean; // @offset $A4
  public
    FBaseReflected: Boolean; // @offset $A5
    FFinalReflected: Boolean; // @offset $A6
    FStateCollectingCounter: Integer; // @offset $A8
    FCollectingIndex: Integer; // @offset $AC
    FAlignCount: Integer; // @offset $B0
    FAlignIndex: Integer; // @offset $B4
    FPermitWidthReflection: Boolean; // @offset $B8
    FPermitHeightReflection: Boolean; // @offset $B9
    FMakeCollectingPoints: Boolean; // @offset $BA
    FSmoothPointsStart: Boolean; // @offset $BB
    FSmoothPointsEnd: Boolean; // @offset $BC
    FUseArrowAngle: Boolean; // @offset $BD
    FStretchFactor: Single; // @offset $C0
    FCollectingPointsMinAngle: Single; // @offset $C4
    FPosCorrected: Boolean; // @offset $C8
    FPicked: Boolean; // @offset $C9
    FCmds: TXCmds; // @offset $CC
    FNearestObjects: TPersistentObjectList; // @offset $D0
    FSTArrowAngle: Single; // @offset $D4
    FTag: Integer; // @offset $D8
    FTagFloat: Single; // @offset $DC
    FStringTag: AnsiString; // @offset $E0
    FStretchBrushGroupCols: Integer; // @offset $E4
    FStretchBrushGroupTargetPosition: TAffineVector; // @offset $E8
    FStretchBrushGroupTargetAngle: Single; // @offset $F4
    FStretchBrushGroupTargetDirection: TAffineVector; // @offset $F8
    FStretchBrushTrackMode: Boolean; // @offset $104
    FStretchBrushGroupIndex: Integer; // @offset $108
    FCollisionInterface: TXCollisionInterface; // @offset $10C
    FPositionUpdateTime: Double; // @offset $110
    FEnemyGroups: TPersistentObjectList; // @offset $118
    FFriendGroups: TPersistentObjectList; // @offset $11C
    FMinDistIndexToEnemyGroup: Integer; // @offset $120
    FMinDistIndexToFriendGroup: Integer; // @offset $124
    FEnemyUpdateTime: Double; // @offset $128
    FFriendUpdateTime: Double; // @offset $130
    FFullGroupUpdateTime: Double; // @offset $138
    FRQFOV: Single; // @offset $140
  public
    FAdditingMode: Boolean; // @offset $144
    FCCDirToPos: Boolean; // @offset $145
  protected
    FMovementGameObjects: Integer; // @offset $148
  public
    FLastMovementTime: Single; // @offset $14C
    FPositionChanged: Boolean; // @offset $150
  protected
    FArmyIndex: Integer; // @offset $154
  public
    FOnStateCollectingPointReached: AnsiString; // @offset $158
    FFormationChanged: Boolean; // @offset $15C
    FStretchMatIndex: Integer; // @offset $160
    FFlagman: TXGameObject; // @offset $164
  protected
    FIntersectionKoef: Single; // @offset $168
  public
    FExtPointsBuild: Boolean; // @offset $16C
    FExtPointsMinDist: Single; // @offset $170
    FExtPointsMaxDist: Single; // @offset $174
    FExtPointsAngle: Single; // @offset $178
    FTrackPositions: TVectorList; // @offset $17C
    FActions: TPersistentObjectList; // @offset $180
    FAlignmentToFlagman: Boolean; // @offset $184
    FUnitMinAlign: TXGameObject; // @offset $188
    FUnitMaxAlign: TXGameObject; // @offset $18C
    FFormationCandidates: TPersistentObjectList; // @offset $190
    FVisible: Boolean; // @offset $194
    FOverrideFormationPath: TAffineVectorList; // @offset $198
    FBVRayCastIntersected: Integer; // @offset $19C
    FStretchBrushGroupWallMode: Boolean; // @offset $1A0
    FDirectDelayExecuteTime: Single; // @offset $1A4
    FDirectDelayExecuteState: Integer; // @offset $1A8
    FNoRebuildCmds: Boolean; // @offset $1AC
    property GroupName: AnsiString read FGroupName write FGroupName;
    property StoredGroupName: AnsiString read FGroupName;
    function GetPlayer: TObject; // @addr $7B049C
    procedure CalcEnemyGroupData(Range: Single); // @addr $7B2100
    procedure CalcFriendGroupData(Range: Single); // @addr $7B24BC
    function GetGameObject(GameObjectIndex: Integer): TXGameObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B1D58
    function GetGameObjectIndex(Obj: TXGameObject): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BFD2C
    function GetCountGameObjects: Integer; // @addr $7B1F4C
    function CountOfEnemyGroup: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B2288
    function GetEnemyGroupHandle(Index: Integer): TXGroup; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B229C
    function GetEnemyGroupDist(Index: Integer): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B22C4
    function GetEnemyGroupMyRQ(Index: Integer): TXRelativeQuarter; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B22FC
    function GetEnemyGroupHisRQ(Index: Integer): TXRelativeQuarter; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B2328
    function CountOfFriendGroup: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B2568
    function GetFriendGroupHandle(Index: Integer): TXGroup; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B257C
    function GetFriendGroupDist(Index: Integer): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B25AC
    function GetFriendGroupMyRQ(Index: Integer): TXRelativeQuarter; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B25E4
    function GetFriendGroupHisRQ(Index: Integer): TXRelativeQuarter; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B2610
    function GetMinDistToEnemyGroup: Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B263C
    function GetMinDistToFriendGroup: Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B2670
    function GetMinDistHandleToEnemyGroup: TXGroup; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B26A4
    function GetMinDistHandleToFriendGroup: TXGroup; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B26CC
    function GetFriendCountInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer; // @addr $7B26F4
    function GetEnemyCountInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer; // @addr $7B274C
    function GetNearestFriendIndexInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer; // @addr $7B27A4
    function GetNearestEnemyIndexInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer; // @addr $7B2824
    function GetNearestFriendIndexInDist(Distance: Single): Integer; // @addr $7B28A4
    function GetNearestEnemyIndexInDist(Distance: Single): Integer; // @addr $7B2910
    function GetExistFriendInDist(Distance: Single): Boolean; // @addr $7B297C
    function GetExistEnemyInDist(Distance: Single): Boolean; // @addr $7B29C0
    function GetExistFriendInQuarter(Distance: Single; Facing: TXRelativeQuarter): Boolean; // @addr $7B2A04
    function GetExistEnemyInQuarter(Distance: Single; Facing: TXRelativeQuarter): Boolean; // @addr $7B2A5C
    function GetTopLeftCoord: TAffineVector; // @addr $7BE1C0 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetTopRightCoord: TAffineVector; // @addr $7BE2AC // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetBottomLeftCoord: TAffineVector; // @addr $7BE398 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetBottomRightCoord: TAffineVector; // @addr $7BE484 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetTopLeftCoordTarget: TAffineVector; // @addr $7BE570 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetTopRightCoordTarget: TAffineVector; // @addr $7BE648 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetBottomLeftCoordTarget: TAffineVector; // @addr $7BE720 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetBottomRightCoordTarget: TAffineVector; // @addr $7BE7F8 // @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetAbsoluteHeight: Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BEAC4
    function GetAbsoluteWidth: Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BEAEC
    function GetCircularRadius: Single; // @addr $7BED44
    function GetCenterFirstRow: TAffineVector; // @addr $7B40C4 @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetCenterLastRow: TAffineVector; // @addr $7B4218 @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetCenterFirstCol: TAffineVector; // @addr $7B436C @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    function GetCenterLastCol: TAffineVector; // @addr $7B4414 @ida "void __usercall $name(TXGroup *Self@<eax>, TVector3f *Result@<edx>);"
    procedure GetGroupQuadrangle(var FrontLeft, FrontRight, BackRight, BackLeft: TAffineVector); // @addr $7B2C40
    function GetInFrontOfGroup(Other: TXGroup): Boolean; // @addr $7B493C
    procedure FastCalcCentralPosition; // @addr $7B3C28
    function GetDistanceTarget(Other: TXGroup): Single; // @addr $7BE8D0
    function IsIntersection(Position, OtherPosition, Direction, OtherDirection: TAffineVector; Other: TXGroup): Boolean; // @addr $7BEDC0 @ida "bool __userpurge $name@<al>(TXGroup *Self@<eax>, TAffineVector *Position@<edx>, TAffineVector *OtherPosition@<ecx>, TXGroup *Other, TAffineVector *OtherDirection, TAffineVector *Direction);"
    function GetFastDistance(Other: TXGroup): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BEB14
    function GetDistance(Other: TXGroup): Single; // @addr $7BEB40
    function GetFriendGroupBetweenGroupLine(Other: TXGroup): TXGroup; // @addr $7B2EB4
    function GetEnemyGroupBetweenGroupLine(Other: TXGroup): TXGroup; // @addr $7B3334
    function GetGroupBetweenGroupCoord(const A, B: TAffineVector): TXGroup; // @addr $7B372C
    function GetFriendGroupBetweenGroupInMyFOV(Other: TXGroup; Angle: Single): TXGroup; // @addr $7B3010
    function GetEnemyGroupBetweenGroupInMyFOV(Other: TXGroup; Angle: Single): TXGroup; // @addr $7B3490
    procedure CalcCentralDirection; // @addr $7B3958
    procedure CalcCentralPosition; // @addr $7B39F0
    procedure CalcCentralPositionAndDirection; // @addr $7B3A80
    function GetRelativeQuarterPointExt(X, Z, Angle: Single): TXRelativeQuarter; // @addr $7BF7F0
    procedure SetGameObject(Index: Integer; Value: TXGameObject); // @unbound
    function GetGameObjectByCustomName(Name: AnsiString): TXGameObject; // @unbound
    procedure AddGameObjects(Objects: TList); // @unbound
    procedure UpdateMovementCounter; // @unbound
    procedure ExecuteState(const Name: AnsiString; Target: TObject; Position: TAffineVector); overload; // @unbound
    procedure DelayExecuteStateByIndex(StateIndex: Integer; Delay: Single); // @unbound
    procedure CalcFullGroupDataInCircle(Range, Radius: Single); // @unbound
    function GetInvertAngleViaCentralDirection: Single; // @unbound
    function GetObjectsDirection: TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @unbound
    procedure GetNearestObjectsInCircle(X, Y, Radius: Single); // @unbound
    function GetRelativeQuarterExt(Other: TXGroup; Angle: Single): TXRelativeQuarter; // @addr $7BF904
    function GetRetreatVector(EnemyRange, Distance: Single): TAffineVector; // @addr $7BFA38 @ida "void __userpurge $name(TXGroup *Self@<eax>, TAffineVector *Result@<edx>, float Distance, float EnemyRange);"
    function TestLine(const Start, Direction: TAffineVector; Distance, Step: Single): TAffineVector; // @addr $7B5434 @ida "void __userpurge $name(TXGroup *Self@<eax>, const TAffineVector *Start@<edx>, const TAffineVector *Direction@<ecx>, float Distance@<^8.4>, float Step@<^4.4>, TAffineVector *Result@<^0.4>);"
    function GetTurnPosition(Direction: TAffineVector; Speed, Time: Single): TAffineVector; // @addr $7B4520 @ida "void __userpurge $name(void *Self@<eax>, float *Direction@<edx>, float *Result@<ecx>, float Speed@<^4>, float Time@<^0>);"
    function CheckLine(const Start, Finish: TAffineVector; Step: Single): Boolean; // @addr $7B55D0
    function TraceLine(const Start, Finish: TAffineVector; var Point: TAffineVector; Step: Single): Boolean; // @addr $7B59F8
    function GetEvadeFromGroup(Other: TXGroup; Distance: Single): TAffineVector; // @addr $7B4788 @ida "void __userpurge $name(TXGroup *Self@<eax>, TXGroup *Other@<edx>, TAffineVector *Result@<ecx>, float Distance@<^0.4>);"
    function GetAngleToGroup(Other: TXGroup): Single; // @addr $7B480C
    function CheckLinePriority(const Start, Finish: TAffineVector; Priority: Integer; Step: Single): Boolean; // @addr $7B59C0
    function CheckLineSoft(const Start, Finish: TAffineVector; var Point: TAffineVector): TXCollisionTestState; // @addr $7B5D74
    procedure CancelCollecting; // @addr $7B04D4
    procedure ClearGameObjects; // @addr $7B1F20
    procedure DelayExecuteState(const State: AnsiString; Delay: Single); // @addr $7B2058
    procedure CancelDelayExecuteState; // @addr $7B20D8
    function GetNearestEnemyIndexInFront(Dist: Single): Integer; // @addr $7B2AB4
    function GetNearestEnemyIndexInMyFront(Dist: Single): Integer; // @addr $7B2B38
    function GetAngleViaDirection: Single; // @addr $7B45D0
    function GetAngleViaCentralDirection: Single; // @addr $7B48C8
    procedure ApplyStretchBrush; // @addr $7B50B8
    function ActionsCount: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B5190
    procedure DeleteActionByIndex(Aaction: Integer); // @addr $7B51D8
    procedure ClearActions; // @addr $7B5210
    procedure AddTrackPosition; // @addr $7B521C
    procedure ClearTrackPositions; // @addr $7B5274
    procedure DeleteTrackPositions(Aindex: Integer); // @addr $7B529C
    function GetTrackPositionByIndex(Index: Integer; var Position: TAffineVector): Boolean; // @addr $7B52EC
    function GetTrackPositionsCount: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B5424
    function GetLastTrackPositionOrGrPosition(IncludeTrack: Boolean): TAffineVector; // @addr $7B4F58 @ida "void __usercall $name(TXGroup *Self@<eax>, bool IncludeTrack@<dl>, TAffineVector *Result@<ecx>);"
    function GetLastTrackPositionOrCenterFirstRow(IncludeTrack: Boolean): TAffineVector; // @addr $7B4FA4 @ida "void __usercall $name(TXGroup *Self@<eax>, bool IncludeTrack@<dl>, TAffineVector *Result@<ecx>);"
    procedure SetDesignTime(Designtime: Boolean); // @addr $7B5430
    procedure Apply; // @addr $7B65FC
    procedure ApplyExt; // @addr $7B7264
    procedure SetMinX(Minx: Single); // @addr $7BDE58
    procedure SetMinY(Miny: Single); // @addr $7BDE80
    procedure SetOffsetX(Offsetx: Single); // @addr $7BDEA8
    procedure SetOffsety(Offsety: Single); // @addr $7BDED0
    procedure SetRandomOffset(Randomoffset: Boolean); // @addr $7BDEF8
    procedure SetAngle(Angle: Single); // @addr $7BDF18
    function CountNearestObjects: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BDF54
    function GetNearestObject(Index: Integer): TObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BDF28
    procedure ClearNearestObjects; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BDF60
    procedure GetNearestObjectsInArea(X, Y, Width, Height: Single); // @addr $7BDF6C
    procedure RebuildCmds; // @addr $7BE054
    function GetObjectExists(Basename: AnsiString): Boolean; // @addr $7BE0B4
    function GetRadius: Single; // @addr $7BFC9C
    procedure SetStateTargetAngle(Angle: Single); // @addr $7BFD1C
    procedure SetVisible(Visible: Boolean); // @addr $7BFF48
    procedure ResetLastTimeFastCalcCentralPosition; {$IFDEF FPC}inline;{$ENDIF} // @addr $7BFF88
    procedure SetCollectingIndex(Aindex: Integer); // @addr $7C02D8
    property Position: TAffineVector read FPosition write FPosition;
    property Direction: TAffineVector read FDirection;
    property TargetDirection: TAffineVector read FTargetDirection write FTargetDirection;
    property TargetPosition: TAffineVector read FTargetPosition write FTargetPosition;
    procedure AddGameObject(Obj: TXGameObject); // @addr $7B1D74
    procedure RemoveGameObjectNoRebuildCmds(Obj: TXGameObject); // @addr $7B1ED0
    procedure SetFlagman(Obj: TXGameObject); // @addr $7B1EEC
    function GetFriendGroupBetweenGroup(Other: TXGroup): TXGroup; // @addr $7B2BB8
    function GetEnemyGroupBetweenGroup(Other: TXGroup): TXGroup; // @addr $7B32AC
    function GetDirectPathToGroup(Other: TXGroup): Boolean; // @addr $7B44BC
    procedure TurnToGroup(Other: TXGroup); // @addr $7B4578
    function GetComeToGroupNoTest(Other: TXGroup; Distance: Single): TAffineVector; // @addr $7B46C8 @ida "void __userpurge $name(TXGroup *Self@<eax>, TXGroup *Other@<edx>, float *Result@<ecx>, float Distance@<^0>);"
    function GetComeToGroup(Other: TXGroup; Distance: Single): TAffineVector; // @addr $7B472C @ida "void __userpurge $name(TXGroup *Self@<eax>, TXGroup *Other@<edx>, TAffineVector *Result@<ecx>, float Distance@<^0.4>);"
    function ActionByIndex(Index: Integer): TXStateMachineStack; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B519C
    function DirectVisibleGroup(Other: TXGroup; Distance: Single; Priority: Integer): Boolean; // @addr $7B63E4
    function CheckLineToGroup(Other: TXGroup; Priority: Integer): Boolean; // @addr $7B658C
    procedure SetPositionTrackPoints(const Position: TAffineVector; Nodes: TXTrackNodeList); // @addr $7BFF98
    procedure SetPosition(Target: TAffineVector); // @addr $7B7D4C @ida "void __usercall $name(TXGroup *Self@<eax>, TAffineVector *Target@<edx>);"
    procedure SetObjectsDirection(const Direction: TAffineVector); // @addr $7BDCFC
    procedure SetDirectPosDir(const Position, Direction: TAffineVector); {$IFDEF FPC}inline;{$ENDIF} // @addr $7BFED8
    function GetInvertAngleViaDirection: Single; // @addr $7B4644
    function GetStretchBrushRows: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B4F2C
    function AddNewAction: TXStateMachineStack; // @addr $7B516C
    procedure SaveToBinStream(Stream: TStream; Version: Byte); // @addr $7B0E38
    procedure LoadFromBinStream(Stream: TStream; Version: Byte); // @addr $7B0598
    function GetTrackAngleByIndex(aindex: Integer; var aangle: Single): Boolean; // @addr $7B5364
    function GetTrackColsByIndex(aindex: Integer; var acols: Integer): Boolean; // @addr $7B53C0
    function GetPlayerName: AnsiString; // @addr $7B04A4
    procedure SetStateTargetObject(Value: TObject); // @addr $7B1F54
    procedure SetStateTargetPosition(Value: TOSWCoordinates); // @addr $7B1F58
    procedure SwitchToState(const Name: AnsiString; Target: TObject; Position: TAffineVector); overload; // @addr $7B1F64 @ida "void __userpurge $name(void *Self@<eax>, char *Name@<edx>, void *Target@<ecx>, const float *Position@<^0>);"
    procedure StateMachineEvaluate; // @addr $7B0508
    procedure ExecuteState(Index: Integer); overload; // @addr $7B2004
    procedure DoProgress(const Times: TProgressTimes); // @addr $7B0518
    procedure ExecuteState(const Name: AnsiString); overload; // @addr $7B1FB0 @identity ExecuteStateByName
    procedure SetPicked(Value: Boolean); // @addr $7BE014
    procedure GameObjectAlignReached(GameObject: TXGameObject; Step: Integer); // @addr $7BFD90
    procedure GameObjectCollectingReached(GameObject: TXGameObject; Step: Integer); // @addr $7BFDCC
    procedure DoCollectingReached(Step: Integer); // @addr $7BFEC4
    procedure SetDirectCentralPosDir(const Position, Direction: TAffineVector); // @addr $7BFF00
    function GetDisplayName: AnsiString; override; // @addr $7B1CE0
    function IndexOfGameObject(Obj: TXGameObject): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B1F14
    procedure GameObjectCollectingTestChanged(Obj: TXGameObject); // @addr $7BFE68
    procedure DeleteGameObjectNoRebuildCmds(Index: Integer); // @addr $7B1DF0
    procedure RemoveGameObject(Obj: TXGameObject); // @addr $7B1DD0
    procedure SetAlignIndex(Value: Integer); // @addr $7B1D38
    function GetStretchBrushVDir: TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B4F3C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetLastTrackDirectionOrGrDirection(IncludeTrack: Boolean): TAffineVector; // @addr $7B4FE8 @ida "void __usercall $name(void *Self@<eax>, bool IncludeTrack@<dl>, float *Result@<ecx>);"
    function GetLastTrackDirectionOrCentralDirection(IncludeTrack: Boolean): TAffineVector; // @addr $7B5050 @ida "void __usercall $name(void *Self@<eax>, bool IncludeTrack@<dl>, float *Result@<ecx>);"
    procedure SetMovementMode(Value: TXMovementMode); // @addr $7BDF10
    function GetNearestObjectDistance(Obj: TXGameObject): TXGameObject; // @addr $7BE14C
    procedure SwitchToState(const Name: AnsiString); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $7B1FA4 @identity SwitchToStateByName
    procedure SetStateMachine(Value: TXStateMachine); // @addr $7B15D8
    constructor Create(ACollection: TCollection); override; // @addr $7B1608
    destructor Destroy; override; // @addr $7B19F4
    procedure Assign(Source: TPersistent); override; // @addr $7B1B1C
    procedure GameObjectMovementModeChanged(Obj: TXGameObject; Mode: TXMovementMode); // @addr $7BFD38
  published
    property Name: AnsiString read FGroupName write FGroupName;
    property GameObjectsGrid: TXGameObjectsGrid read FGameObjectsGrid;
    property CountGameObjects: Integer read GetCountGameObjects;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property priority: Integer read FPriority write FPriority;
    property Tag: Integer read FTag write FTag;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property TagString: AnsiString read FStringTag write FStringTag;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property Player: TObject read GetPlayer;
    property PlayerName: AnsiString read GetPlayerName;
    property StateTargetObject: TObject read FStateTargetObject write SetStateTargetObject;
    property StateTargetPosition: TOSWCoordinates read FStateTargetPosition write SetStateTargetPosition;
    property StateTargetAngle: Single read FSTArrowAngle write SetStateTargetAngle;
    property StretchWallMode: Boolean read FStretchBrushGroupWallMode write FStretchBrushGroupWallMode;
    property TagControl: Integer read FTagControl write FTagControl;
    property DesignTime: Boolean read FDesignTime write SetDesignTime;
    property MinX: Single read FMinX write SetMinX;
    property MinY: Single read FMinY write SetMinY;
    property OffsetX: Single read FOffsetX write SetOffsetX;
    property OffsetY: Single read FOffsetY write SetOffsety;
    property RandomOffset: Boolean read FRandomOffset write SetRandomOffset;
    property MovementMode: TXMovementMode read FMovementMode write SetMovementMode;
    property Angle: Single read FAngle write SetAngle;
    property NearestPoint: Boolean read FNearestPoint write FNearestPoint;
    property FindPath: Boolean read FFindPath;
    property DirectPath: Boolean read FDirectPath;
    property DirectPathColPointCancel: Boolean read FDirectPathColPointCancel write FDirectPathColPointCancel;
    property Circular: Boolean read FCircular write FCircular;
    property CircularBuilded: Boolean read FCircularBuilded write FCircularBuilded;
    property BaseReflect: Boolean read FBaseReflected;
    property FinalReflect: Boolean read FFinalReflected;
    property CollectingCount: Integer read FStateCollectingCounter;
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
    property StateCollectingPointReached: AnsiString read FOnStateCollectingPointReached write FOnStateCollectingPointReached;
    property FormationChanged: Boolean read FFormationChanged write FFormationChanged;
    property StretchMatIndex: Integer read FStretchMatIndex write FStretchMatIndex;
    property Flagman: TXGameObject read FFlagman write SetFlagman;
    property IntersectionKoef: Single read FIntersectionKoef write FIntersectionKoef;
    property ExtPointsBuild: Boolean read FExtPointsBuild write FExtPointsBuild;
    property ExtPointsMinDist: Single read FExtPointsMinDist write FExtPointsMinDist;
    property ExtPointsMaxDist: Single read FExtPointsMaxDist write FExtPointsMaxDist;
    property ExtPointsAngle: Single read FExtPointsAngle write FExtPointsAngle;
    property EnabledAlignToFlagman: Boolean read FAlignmentToFlagman write FAlignmentToFlagman;
    property UnitMinAlign: TXGameObject read FUnitMinAlign write FUnitMinAlign;
    property UnitMaxAlign: TXGameObject read FUnitMaxAlign write FUnitMaxAlign;
    property Visible: Boolean read FVisible write SetVisible;
    property BVRayCastIntersected: Integer read FBVRayCastIntersected write FBVRayCastIntersected;
    property DirectDelayExecuteTime: Single read FDirectDelayExecuteTime write FDirectDelayExecuteTime;
    property DirectDelayExecuteState: Integer read FDirectDelayExecuteState write FDirectDelayExecuteState;
    property NoRebuildCmds: Boolean read FNoRebuildCmds write FNoRebuildCmds;
  end;

  TXGroups = class(TCollection) // @size $1C
  public
    FPlayer: TObject; // @offset $18
    function GetGroupByName(Name: AnsiString): TXGroup; // @addr $7C0104
    procedure SetItems(Index: Integer; Value: TXGroup); // @unbound
    function FindItemID(ID: Integer): TXGroup; // @unbound
    procedure GetGroupList(const Name: AnsiString; Groups: TList); // @unbound
    function GetItems(Index: Integer): TXGroup; // @addr $7C00F0
    function Add: TXGroup; // @addr $7C0190
    procedure LoadFromBinStream(Stream: TStream; Version: Byte); // @addr $7C01DC
    procedure SaveToBinStream(Stream: TStream; Version: Byte); // @addr $7C026C
    constructor Create(APlayer: TObject); // @addr $7C0084
    function GetDateTimeManager: TXDateTimeManager; // @addr $7C0070
    procedure DoProgress(const Times: TProgressTimes); // @addr $7C01A8
    destructor Destroy; override; // @addr $7C00C8
    procedure Assign(Source: TPersistent); override; // @addr $7C0044
    function GetStateMachine: TXStateMachine; // @addr $7C004C
    function GetInterval: Integer; // @addr $7C005C
  published
    property Player: TObject read FPlayer;
    property StateMachine: TXStateMachine read GetStateMachine;
    property Interval: Integer read GetInterval;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
  end;

function GetScriptHandleByGroup(Group: TXGroup): Integer; // @addr $7B03C0
function GetGroupByScriptHandle(Handle: Integer; Players: TObject): TXGroup; // @addr $7B03FC

const
  cMainDirection: TAffineVector = (0, 0, -1); // @addr $8FA5B4

var
  gGroupsFileVersion: Byte = 1; // @addr $8FA5C0 @indirect $8FCC08

implementation

uses XScenario, XCastleCollection, OSWVectorTypes, XPlayer, XProject, XMisc, SysUtils, XAIRegion, XMap, XTerrain, XTrackPoint,
  XPath, XManager, XRecordManager, OSWScene, XVectorListMisc{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

const
  VisibilitySampleSpacing: Single = 1; // @addr $8FA5C4
  FormationTraceStep: Single = 0.5; // @addr $8FA5C8

{ @routine $7B03C0 GetScriptHandleByGroup }
function GetScriptHandleByGroup(Group: TXGroup): Integer;
begin
  if Group <> nil then
  begin
    TGroupHandle(Result)[ghPlayerIndex] := TXPlayer(Group.GetPlayer).GetPlayerIndex or $8000;
    TGroupHandle(Result)[ghGroupIndex] := Group.Index or $8000;
  end
  else Result := 0;
end;
{ @end $7B03C0 }

{ @routine $7B03FC GetGroupByScriptHandle }
function GetGroupByScriptHandle(Handle: Integer; Players: TObject): TXGroup;
var
  Player: TXPlayer;
  PlayerIdx, GroupIdx: SmallInt;
begin
  Result := nil;
  if Players = nil then Exit;
  if ((TGroupHandle(Handle)[ghPlayerIndex] and $8000) = $8000) and
     ((TGroupHandle(Handle)[ghGroupIndex] and $8000) = $8000) then
  begin
    PlayerIdx := SmallInt(TGroupHandle(Handle)[ghPlayerIndex] and $7FFF);
    GroupIdx := SmallInt(TGroupHandle(Handle)[ghGroupIndex] and $7FFF);
    Player := TXPlayers(Players).GetPlayer(PlayerIdx);
    if (Player <> nil) and (Player.FGroups <> nil) and (GroupIdx >= 0) and
       (GroupIdx < TXGroups(Player.FGroups).Count) then
      Result := TXGroups(Player.FGroups).GetItems(GroupIdx);
  end;
end;
{ @end $7B03FC }

{ @routine $7B049C TXGroup_GetPlayer }
function TXGroup.GetPlayer: TObject;
begin
  Result := TXGroups(Collection).FPlayer;
end;
{ @end $7B049C }

{ @routine $7B04A4 TXGroup_GetPlayerName }
function TXGroup.GetPlayerName: AnsiString;
begin
  if GetPlayer <> nil then Result := TXPlayer(GetPlayer).FCurrentPlayerName else Result := '';
end;
{ @end $7B04A4 }

{ @routine $7B04D4 TXGroup_CancelCollecting }
procedure TXGroup.CancelCollecting;
begin
  if FMakeCollectingPoints and (FStateCollectingCounter > 0) then
  begin
    FMakeCollectingPoints := False;
    DoCollectingReached(0);
  end
  else
  begin
    FMakeCollectingPoints := False;
    FStateCollectingCounter := 0;
  end;
end;
{ @end $7B04D4 }

{ @routine $7B0508 TXGroup_StateMachineEvaluate }
procedure TXGroup.StateMachineEvaluate;
begin
  Pointer(FStateMachine.FTagObjectByStateMachine) := Self;
  FStateMachine.Evaluate;
end;
{ @end $7B0508 }

{ @routine $7B0518 TXGroup_DoProgress }
procedure TXGroup.DoProgress(const Times: TProgressTimes);
var
  Remainder: Single;
{$IFDEF FPC}
  DateTimeMgr: TXDateTimeManager;
{$ENDIF}
begin
{$IFDEF FPC}
  if FEnabled and Assigned(FStateMachine) then
  begin
    DateTimeMgr := TXGroups(Collection).GetDateTimeManager;
    if DateTimeMgr <> nil then
    begin
      FDeltaTime := FDeltaTime + (Times.DeltaTime * 1000 * DateTimeMgr.GetCurrentIntervalFactor) / FInterval;
      if FDeltaTime > 1 then
      begin
        Remainder := Frac(FDeltaTime);
        if FStateMachine.FCurrentState <> nil then
          StateMachineEvaluate;
        FDeltaTime := Remainder;
      end;
    end;
  end;
{$ELSE}
  if FEnabled and (TXGroups(Collection).GetDateTimeManager <> nil) and Assigned(FStateMachine) then
  begin
    FDeltaTime := FDeltaTime + (Times.DeltaTime * 1000 * TXGroups(Collection).GetDateTimeManager.GetCurrentIntervalFactor) / FInterval;
    if FDeltaTime > 1 then
    begin
      Remainder := Frac(FDeltaTime);
      StateMachineEvaluate;
      FDeltaTime := Remainder;
    end;
  end;
{$ENDIF}
end;
{ @end $7B0518 }

{ @routine $7B0598 TXGroup_LoadFromBinStream }
procedure TXGroup.LoadFromBinStream(Stream: TStream; Version: Byte);
var
  Index, Count, ObjectID, FileVersion: Integer;
  ObjectName: AnsiString;
  Elapsed, Value: Single;
  Flag: Boolean;
  Delay: Single;
  State: Integer;
  Obj: TObject;
  GameObject: TXGameObject;
begin
  if Assigned(Stream) then
  begin
    ClearGameObjects;
    FGroupName := LoadStrStream(Stream);
    Stream.Read(Count, SizeOf(Count));
    Flag := FNoRebuildCmds;
    FNoRebuildCmds := True;
    if Version > 0 then
    begin
      for Index := 0 to Count - 1 do
      begin
        Stream.Read(ObjectID, SizeOf(ObjectID));
        Obj := TXPlayer(GetPlayer).GetSpacePartition.GetGameObjectByUniqueID(ObjectID);
        if Assigned(Obj) and (Obj is TXGameObject) then
          AddGameObject(TXGameObject(Obj));
      end;
    end
    else
      for Index := 0 to Count - 1 do
      begin
        GameObject := nil;
        ObjectName := LoadStrStream(Stream);
        GameObject := TXPlayer(GetPlayer).GetGameObjectByCustomName(ObjectName);
        AddGameObject(GameObject);
      end;
    FNoRebuildCmds := Flag;
    RebuildCmds;
    FStateMachine.LoadFromBinStream(Stream);
    FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(FInterval, SizeOf(FInterval));
    Stream.Read(FDeltaTime, SizeOf(FDeltaTime));
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(Flag, SizeOf(Flag));
    Stream.Read(FTagControl, SizeOf(FTagControl));
    Stream.Read(FMinX, SizeOf(FMinX));
    Stream.Read(FMinY, SizeOf(FMinY));
    Stream.Read(FFormationSizeX, SizeOf(FFormationSizeX));
    Stream.Read(FFormationSizeY, SizeOf(FFormationSizeY));
    Stream.Read(FAngle, SizeOf(FAngle));
    Stream.Read(FOffsetX, SizeOf(FOffsetX));
    Stream.Read(FOffsetY, SizeOf(FOffsetY));
    Stream.Read(FMovementMode, SizeOf(FMovementMode));
    FGameObjectsGrid.LoadFromBinStream(Stream);
    Stream.Read(Value, SizeOf(Value));
    FStateTargetPosition.SetCoordinate(0, Value);
    Stream.Read(Value, SizeOf(Value));
    FStateTargetPosition.SetCoordinate(1, Value);
    Stream.Read(Value, SizeOf(Value));
    FStateTargetPosition.SetCoordinate(2, Value);
    Stream.Read(FPosition[0], SizeOf(FPosition[0]));
    Stream.Read(FPosition[1], SizeOf(FPosition[1]));
    Stream.Read(FPosition[2], SizeOf(FPosition[2]));
    Stream.Read(FNearestPoint, SizeOf(FNearestPoint));
    Stream.Read(FDesignTime, SizeOf(FDesignTime));
    Stream.Read(FTargetPosition[0], SizeOf(FTargetPosition[0]));
    Stream.Read(FTargetPosition[1], SizeOf(FTargetPosition[1]));
    Stream.Read(FTargetPosition[2], SizeOf(FTargetPosition[2]));
    Stream.Read(FTargetDirection[0], SizeOf(FTargetDirection[0]));
    Stream.Read(FTargetDirection[1], SizeOf(FTargetDirection[1]));
    Stream.Read(FTargetDirection[2], SizeOf(FTargetDirection[2]));
    Stream.Read(FPreviousTargetDirection[0], SizeOf(FPreviousTargetDirection[0]));
    Stream.Read(FPreviousTargetDirection[1], SizeOf(FPreviousTargetDirection[1]));
    Stream.Read(FPreviousTargetDirection[2], SizeOf(FPreviousTargetDirection[2]));
    Stream.Read(FRandomOffset, SizeOf(FRandomOffset));
    Stream.Read(FFindPath, SizeOf(FFindPath));
    Stream.Read(FPermitWidthReflection, SizeOf(FPermitWidthReflection));
    Stream.Read(FPermitHeightReflection, SizeOf(FPermitHeightReflection));
    Stream.Read(FPicked, SizeOf(FPicked));
    Stream.Read(FSmoothPointsStart, SizeOf(FSmoothPointsStart));
    Stream.Read(FSmoothPointsEnd, SizeOf(FSmoothPointsEnd));
    Stream.Read(FMakeCollectingPoints, SizeOf(FMakeCollectingPoints));
    Stream.Read(FUseArrowAngle, SizeOf(FUseArrowAngle));
    Stream.Read(FStretchFactor, SizeOf(FStretchFactor));
    FCmds.LoadFromBinStream(Stream);
    Stream.Read(FTag, SizeOf(FTag));
    Stream.Read(FTagFloat, SizeOf(FTagFloat));
    FStringTag := LoadStrStream(Stream);
    Stream.Read(FCircular, SizeOf(FCircular));
    Stream.Read(FStateCollectingCounter, SizeOf(FStateCollectingCounter));
    Stream.Read(FSTArrowAngle, SizeOf(FSTArrowAngle));
    Stream.Read(FLastMovementTime, SizeOf(FLastMovementTime));
    FLastMovementTime := gProject.Time - FLastMovementTime;
    Stream.Read(FPosition, SizeOf(FPosition));
    Stream.Read(FDirection, SizeOf(FDirection));
    Stream.Read(FPositionChanged, SizeOf(FPositionChanged));
    Stream.Read(FPosCorrected, SizeOf(FPosCorrected));
    FOnStateCollectingPointReached := LoadStrStream(Stream);
    Stream.Read(FCircularBuilded, SizeOf(FCircularBuilded));
    Stream.Read(FBaseReflected, SizeOf(FBaseReflected));
    Stream.Read(FFinalReflected, SizeOf(FFinalReflected));
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then
    begin
      FCollisionInterface.LoadFromBinStream(Stream);
      FCollisionInterface.Mask.LoadFromBinStream(Stream);
    end;
    FileVersion := LoadInt32Stream(Stream);
    if FileVersion >= 1 then
    begin
      Stream.Read(FStretchBrushGroupCols, SizeOf(FStretchBrushGroupCols));
      Stream.Read(FStretchBrushGroupTargetPosition, SizeOf(TAffineVector));
      Stream.Read(FStretchBrushGroupTargetAngle, SizeOf(FStretchBrushGroupTargetAngle));
      Stream.Read(FStretchBrushGroupTargetDirection, SizeOf(FStretchBrushGroupTargetDirection));
      Stream.Read(FStretchBrushTrackMode, SizeOf(FStretchBrushTrackMode));
      Stream.Read(FExtPointsBuild, SizeOf(FExtPointsBuild));
      Stream.Read(FExtPointsMinDist, SizeOf(FExtPointsMinDist));
      Stream.Read(FExtPointsMaxDist, SizeOf(FExtPointsMaxDist));
      Stream.Read(FExtPointsAngle, SizeOf(FExtPointsAngle));
      Stream.Read(FCollectingPointsMinAngle, SizeOf(FCollectingPointsMinAngle));
      Stream.Read(Index, SizeOf(Index));
      SetVisible(Index = 0);
      if FileVersion = 1 then
      begin
        Stream.Seek(Int64(56), soCurrent);
        FStateCollectingCounter := 1;
        FAlignIndex := 1;
      end;
    end;
    if FileVersion >= 2 then
    begin
      Stream.Read(FStateCollectingCounter, SizeOf(FStateCollectingCounter));
      Stream.Read(FCollectingIndex, SizeOf(FCollectingIndex));
      Stream.Read(FAlignCount, SizeOf(FAlignCount));
      Stream.Read(FAlignIndex, SizeOf(FAlignIndex));
      Stream.Read(FAlignmentToFlagman, SizeOf(FAlignmentToFlagman));
      FTrackPositions.SetCount(LoadInt32Stream(Stream));
      for Index := 0 to FTrackPositions.Count - 1 do
        Stream.Read(FTrackPositions.Data^[Index], SizeOf(FTrackPositions.Data^[Index]));
      ClearActions;
      for Index := LoadInt32Stream(Stream) - 1 downto 0 do
        AddNewAction.LoadFromBinStream(Stream, nil);
      FFlagman := TXGameObject(GetGameObject(LoadInt32Stream(Stream)));
      FUnitMinAlign := TXGameObject(GetGameObject(LoadInt32Stream(Stream)));
      FUnitMaxAlign := TXGameObject(GetGameObject(LoadInt32Stream(Stream)));
    end;
    if FileVersion >= 3 then
    begin
      Stream.Read(FDirectPath, SizeOf(FDirectPath));
      Stream.Read(FDirectPathColPointCancel, SizeOf(FDirectPathColPointCancel));
    end;
    if FileVersion >= 4 then
    begin
      Stream.Read(Delay, SizeOf(Delay));
      Stream.Read(State, SizeOf(State));
      if Delay > 0 then
        TXPlayer(GetPlayer).AddDelayGroup(Self, Delay, State);
    end;
    if FileVersion >= 5 then
    begin
      Stream.Read(Flag, SizeOf(Flag));
      FGameObjectsGrid.FStaticGrid := Flag;
    end;
    if FileVersion >= 6 then
    begin
      Stream.Read(FBVRayCastIntersected, SizeOf(FBVRayCastIntersected));
      Stream.Read(Flag, SizeOf(Flag));
      FStretchBrushGroupWallMode := Flag;
    end;
    if FileVersion >= 7 then
      Stream.Read(FNoRebuildCmds, SizeOf(FNoRebuildCmds));
    FFormationChanged := True;
  end;
end;
{ @end $7B0598 }

{ @routine $7B0E38 TXGroup_SaveToBinStream }
procedure TXGroup.SaveToBinStream(Stream: TStream; Version: Byte);
var
  Index: Integer;
  Flag: Boolean;
  Elapsed: Single;
  FileVersion: Integer;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FGroupName);
    Index := GetCountGameObjects;
    Stream.Write(Index, SizeOf(Index));
    if Version > 0 then
    begin
      for Index := 0 to GetCountGameObjects - 1 do
        Stream.Write(GetGameObject(Index).FUniqueID, SizeOf(Integer));
    end
    else
      for Index := 0 to GetCountGameObjects - 1 do
        SaveStrStream(Stream, GetGameObject(Index).GetCustomName);
    FStateMachine.SaveToBinStream(Stream);
    Stream.Write(FPriority, SizeOf(FPriority));
    Stream.Write(FInterval, SizeOf(FInterval));
    Stream.Write(FDeltaTime, SizeOf(FDeltaTime));
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FTagControl, SizeOf(FTagControl));
    Stream.Write(FMinX, SizeOf(FMinX));
    Stream.Write(FMinY, SizeOf(FMinY));
    Stream.Write(FFormationSizeX, SizeOf(FFormationSizeX));
    Stream.Write(FFormationSizeY, SizeOf(FFormationSizeY));
    Stream.Write(FAngle, SizeOf(FAngle));
    Stream.Write(FOffsetX, SizeOf(FOffsetX));
    Stream.Write(FOffsetY, SizeOf(FOffsetY));
    Stream.Write(FMovementMode, SizeOf(FMovementMode));
    FGameObjectsGrid.SaveToBinStream(Stream);
    Stream.Write(FStateTargetPosition.FCoords[0], SizeOf(FStateTargetPosition.FCoords[0]));
    Stream.Write(FStateTargetPosition.FCoords[1], SizeOf(FStateTargetPosition.FCoords[1]));
    Stream.Write(FStateTargetPosition.FCoords[2], SizeOf(FStateTargetPosition.FCoords[2]));
    Stream.Write(FPosition[0], SizeOf(FPosition[0]));
    Stream.Write(FPosition[1], SizeOf(FPosition[1]));
    Stream.Write(FPosition[2], SizeOf(FPosition[2]));
    Stream.Write(FNearestPoint, SizeOf(FNearestPoint));
    Stream.Write(FDesignTime, SizeOf(FDesignTime));
    Stream.Write(FTargetPosition[0], SizeOf(FTargetPosition[0]));
    Stream.Write(FTargetPosition[1], SizeOf(FTargetPosition[1]));
    Stream.Write(FTargetPosition[2], SizeOf(FTargetPosition[2]));
    Stream.Write(FTargetDirection[0], SizeOf(FTargetDirection[0]));
    Stream.Write(FTargetDirection[1], SizeOf(FTargetDirection[1]));
    Stream.Write(FTargetDirection[2], SizeOf(FTargetDirection[2]));
    Stream.Write(FPreviousTargetDirection[0], SizeOf(FPreviousTargetDirection[0]));
    Stream.Write(FPreviousTargetDirection[1], SizeOf(FPreviousTargetDirection[1]));
    Stream.Write(FPreviousTargetDirection[2], SizeOf(FPreviousTargetDirection[2]));
    Stream.Write(FRandomOffset, SizeOf(FRandomOffset));
    Stream.Write(FFindPath, SizeOf(FFindPath));
    Stream.Write(FPermitWidthReflection, SizeOf(FPermitWidthReflection));
    Stream.Write(FPermitHeightReflection, SizeOf(FPermitHeightReflection));
    Stream.Write(FPicked, SizeOf(FPicked));
    Stream.Write(FSmoothPointsStart, SizeOf(FSmoothPointsStart));
    Stream.Write(FSmoothPointsEnd, SizeOf(FSmoothPointsEnd));
    Stream.Write(FMakeCollectingPoints, SizeOf(FMakeCollectingPoints));
    Stream.Write(FUseArrowAngle, SizeOf(FUseArrowAngle));
    Stream.Write(FStretchFactor, SizeOf(FStretchFactor));
    FCmds.SaveToBinStream(Stream);
    Stream.Write(FTag, SizeOf(FTag));
    Stream.Write(FTagFloat, SizeOf(FTagFloat));
    SaveStrStream(Stream, FStringTag);
    Stream.Write(FCircular, SizeOf(FCircular));
    Stream.Write(FStateCollectingCounter, SizeOf(FStateCollectingCounter));
    Stream.Write(FSTArrowAngle, SizeOf(FSTArrowAngle));
    Elapsed := gProject.Time - FLastMovementTime;
    Stream.Write(Elapsed, SizeOf(Elapsed));
    Stream.Write(FPosition, SizeOf(FPosition));
    Stream.Write(FDirection, SizeOf(FDirection));
    Stream.Write(FPositionChanged, SizeOf(FPositionChanged));
    Stream.Write(FPosCorrected, SizeOf(FPosCorrected));
    SaveStrStream(Stream, FOnStateCollectingPointReached);
    Stream.Write(FCircularBuilded, SizeOf(FCircularBuilded));
    Stream.Write(FBaseReflected, SizeOf(FBaseReflected));
    Stream.Write(FFinalReflected, SizeOf(FFinalReflected));
    Flag := False;
    Stream.Write(Flag, SizeOf(Flag));
    if Flag then
    begin
      FCollisionInterface.SaveToBinStream(Stream);
      FCollisionInterface.Mask.SaveToBinStream(Stream);
    end;
    FileVersion := 7;
    SaveInt32Stream(Stream, FileVersion);
    Stream.Write(FStretchBrushGroupCols, SizeOf(FStretchBrushGroupCols));
    Stream.Write(FStretchBrushGroupTargetPosition, SizeOf(TAffineVector));
    Stream.Write(FStretchBrushGroupTargetAngle, SizeOf(FStretchBrushGroupTargetAngle));
    Stream.Write(FStretchBrushGroupTargetDirection, SizeOf(FStretchBrushGroupTargetDirection));
    Stream.Write(FStretchBrushTrackMode, SizeOf(FStretchBrushTrackMode));
    Stream.Write(FExtPointsBuild, SizeOf(FExtPointsBuild));
    Stream.Write(FExtPointsMinDist, SizeOf(FExtPointsMinDist));
    Stream.Write(FExtPointsMaxDist, SizeOf(FExtPointsMaxDist));
    Stream.Write(FExtPointsAngle, SizeOf(FExtPointsAngle));
    Stream.Write(FCollectingPointsMinAngle, SizeOf(FCollectingPointsMinAngle));
    Index := Ord(not FVisible);
    Stream.Write(Index, SizeOf(Index));
    Stream.Write(FStateCollectingCounter, SizeOf(FStateCollectingCounter));
    Stream.Write(FCollectingIndex, SizeOf(FCollectingIndex));
    Stream.Write(FAlignCount, SizeOf(FAlignCount));
    Stream.Write(FAlignIndex, SizeOf(FAlignIndex));
    Stream.Write(FAlignmentToFlagman, SizeOf(FAlignmentToFlagman));
    SaveInt32Stream(Stream, FTrackPositions.Count);
    for Index := 0 to FTrackPositions.Count - 1 do
      Stream.Write(FTrackPositions.Data^[Index], SizeOf(FTrackPositions.Data^[Index]));
    SaveInt32Stream(Stream, FActions.Count);
    for Index := 0 to FActions.Count - 1 do
      ActionByIndex(Index).SaveToBinStream(Stream, nil);
    SaveInt32Stream(Stream, FGameObjects.IndexOf(Flagman));
    SaveInt32Stream(Stream, FGameObjects.IndexOf(FUnitMinAlign));
    SaveInt32Stream(Stream, FGameObjects.IndexOf(FUnitMaxAlign));
    Stream.Write(FDirectPath, SizeOf(FDirectPath));
    Stream.Write(FDirectPathColPointCancel, SizeOf(FDirectPathColPointCancel));
    Stream.Write(FDirectDelayExecuteTime, SizeOf(FDirectDelayExecuteTime));
    Stream.Write(FDirectDelayExecuteState, SizeOf(FDirectDelayExecuteState));
    Stream.Write(FGameObjectsGrid.FStaticGrid, SizeOf(FGameObjectsGrid.FStaticGrid));
    Stream.Write(FBVRayCastIntersected, SizeOf(FBVRayCastIntersected));
    Stream.Write(FStretchBrushGroupWallMode, SizeOf(FStretchBrushGroupWallMode));
    Stream.Write(FNoRebuildCmds, SizeOf(FNoRebuildCmds));
  end;
end;
{ @end $7B0E38 }

{ @routine $7B15D8 TXGroup_SetStateMachine }
procedure TXGroup.SetStateMachine(Value: TXStateMachine);
begin
  if FStateMachine = nil then FStateMachine := TXStateMachine.Create;
  FStateMachine.Assign(Value);
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
end;
{ @end $7B15D8 }

{ @routine $7B1608 TXGroup_Create }
constructor TXGroup.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FMovementGameObjects := 0;
  FGroupName := 'group' + IntToStr(ACollection.Count);
  FGameObjects := TPersistentObjectList.Create;
  FGameObjects.ReleaseStorageOnClear := False;
  SetStateMachine(TXGroups(ACollection).GetStateMachine);
  FPriority := 0;
  FInterval := TXGroups(ACollection).GetInterval;
  FDeltaTime := 0;
  FEnabled := True;
  FStateTargetObject := nil;
  FStateTargetPosition := TOSWCoordinates.Create(nil);
  FPicked := False;
  FCmds := TXCmds.Create;
  FDesignTime := True;
  FMinX := 0.5;
  FMinY := 0.5;
  FOffsetX := 0.1;
  FOffsetY := 0.1;
  FRandomOffset := True;
  FMovementMode := mmDoTrackOnce;
  MakeVector(FTargetPosition, 0, 0, 0);
  MakeVector(FTargetDirection, 1, 0, 0);
  MakeVector(FPreviousTargetDirection, 1, 0, 0);
  FGameObjectsGrid := TXGameObjectsGrid.Create;
  FGameObjectsGrid.OwnerGroup := Self;
  FCollisionInterface := TXCollisionInterface.Create;
  FCollisionInterface.SetMask(TXCollisionMask.Create(1, 1));
  FCollisionInterface.Mask.SetSize(1, 1);
  FCollisionInterface.Mask.SetItem(0, 0, True);
  TXCollisionOptions(FCollisionInterface.FFlags) := [coTest];
  FCollisionInterface.Priority := 90;
  FCollisionInterface.FMode := cttoPriority;
  FCollisionInterface.PriorityComparison := ctpoGreater;
  FCollisionInterface.SetWorld(TXPlayer(GetPlayer).GetWorld);
  FPosition[0] := 0;
  FPosition[1] := 0;
  FPosition[2] := 0;
  FPermitWidthReflection := True;
  FPermitHeightReflection := True;
  FNearestObjects := TPersistentObjectList.Create;
  FNearestObjects.ReleaseStorageOnClear := False;
  FSmoothPointsStart := True;
  FSmoothPointsEnd := True;
  FMakeCollectingPoints := True;
  FUseArrowAngle := True;
  FStretchFactor := 0.8;
  FCollectingPointsMinAngle := 0;
  FPositionUpdateTime := 0;
  FEnemyGroups := TPersistentObjectList.Create;
  FEnemyGroups.ReleaseStorageOnClear := False;
  FFriendGroups := TPersistentObjectList.Create;
  FFriendGroups.ReleaseStorageOnClear := False;
  FEnemyUpdateTime := 0;
  FFriendUpdateTime := 0;
  FFullGroupUpdateTime := 0;
  FMinDistIndexToEnemyGroup := 0;
  FMinDistIndexToFriendGroup := 0;
  FRQFOV := 45;
  FCCDirToPos := True;
  FLastMovementTime := 0;
  FPositionChanged := True;
  FArmyIndex := -1;
  FFormationChanged := True;
  FStretchMatIndex := -1;
  FIntersectionKoef := 0.8;
  FExtPointsBuild := True;
  FExtPointsMinDist := 0.025;
  FExtPointsMaxDist := 0;
  FExtPointsAngle := cPI / 2;
  FTrackPositions := TVectorList.Create;
  FTrackPositions.ReleaseOnClear := False;
  FActions := TPersistentObjectList.Create;
  FActions.ReleaseStorageOnClear := False;
  FFormationCandidates := TPersistentObjectList.Create;
  FFormationCandidates.ReleaseStorageOnClear := False;
  FVisible := True;
  FDirectDelayExecuteTime := -1;
  FDirectDelayExecuteState := -1;
  FNoRebuildCmds := False;
end;
{ @end $7B1608 }

{ @routine $7B19F4 TXGroup_Destroy }
destructor TXGroup.Destroy;
var
  Mask: TXCollisionMask;
begin
  {$IFDEF CPUX86_64}
  ScriptUnregisterObj(FStateMachine);
  ScriptUnregisterObj(Self);
  {$ENDIF}
  if (gProject <> nil) and (gProject.FGameManager <> nil) then
  begin
    gProject.FGameManager.FStretchGroupCollection.RemoveGroup(Self);
    gProject.FGameManager.GetStretchBrush.FGroupInfos.RemoveGroup(Self);
  end;
  CancelDelayExecuteState;
  ClearActions;
  if FPicked then SetPicked(False);
  FStateTargetPosition.Destroy;
  ClearGameObjects;
  FGameObjects.Free;
  FStateMachine.Free;
  FCmds.Destroy;
  FGameObjectsGrid.Free;
  Mask := FCollisionInterface.Mask;
  FCollisionInterface.Destroy;
  Mask.Free;
  FNearestObjects.Destroy;
  FEnemyGroups.Free;
  FFriendGroups.Free;
  FTrackPositions.Free;
  FActions.Free;
  FFormationCandidates.Free;
  inherited Destroy;
end;
{ @end $7B19F4 }

{ @routine $7B1B1C TXGroup_Assign }
procedure TXGroup.Assign(Source: TPersistent);
var
  I: Integer;
  SavedNoRebuild: Boolean;
begin
  inherited Assign(Source);
  if Source is TXGroup then
  begin
    FGroupName := TXGroup(Source).FGroupName;
    SavedNoRebuild := FNoRebuildCmds;
    FNoRebuildCmds := True;
    ClearGameObjects;
    for I := 0 to TXGroup(Source).GetCountGameObjects - 1 do
      AddGameObject(TXGameObject(TXGroup(Source).GetGameObject(I)));
    FNoRebuildCmds := SavedNoRebuild;
    SetStateMachine(TXGroup(Source).FStateMachine);
    FPriority := TXGroup(Source).FPriority;
    FInterval := TXGroup(Source).FInterval;
    FDeltaTime := TXGroup(Source).FDeltaTime;
    FEnabled := TXGroup(Source).FEnabled;
    FStateTargetObject := TXGroup(Source).FStateTargetObject;
    FStateTargetPosition.Assign(TXGroup(Source).FStateTargetPosition);
    FTagControl := TXGroup(Source).FTagControl;
    FMinX := TXGroup(Source).FMinX;
    FMinY := TXGroup(Source).FMinY;
    FFormationSizeX := TXGroup(Source).FFormationSizeX;
    FFormationSizeY := TXGroup(Source).FFormationSizeY;
    FAngle := TXGroup(Source).FAngle;
    FOffsetX := TXGroup(Source).FOffsetX;
    FOffsetY := TXGroup(Source).FOffsetY;
    FMovementMode := TXGroup(Source).FMovementMode;
    FSmoothPointsStart := TXGroup(Source).FSmoothPointsStart;
    FSmoothPointsEnd := TXGroup(Source).FSmoothPointsEnd;
    FMakeCollectingPoints := TXGroup(Source).FMakeCollectingPoints;
    FUseArrowAngle := TXGroup(Source).FUseArrowAngle;
    FStretchFactor := TXGroup(Source).FStretchFactor;
    FCollectingPointsMinAngle := TXGroup(Source).FCollectingPointsMinAngle;
    SetPicked(TXGroup(Source).FPicked);
    FCmds.Assign(TXGroup(Source).FCmds);
    FExtPointsBuild := TXGroup(Source).FExtPointsBuild;
    FExtPointsMinDist := TXGroup(Source).FExtPointsMinDist;
    FExtPointsMaxDist := TXGroup(Source).FExtPointsMaxDist;
    FExtPointsAngle := TXGroup(Source).FExtPointsAngle;
    FVisible := TXGroup(Source).FVisible;
    FDirectDelayExecuteTime := TXGroup(Source).FDirectDelayExecuteTime;
    FDirectDelayExecuteState := TXGroup(Source).FDirectDelayExecuteState;
    FNoRebuildCmds := TXGroup(Source).FNoRebuildCmds;
  end;
end;
{ @end $7B1B1C }

{ @routine $7B1CE0 TXGroup_GetDisplayName }
function TXGroup.GetDisplayName: AnsiString;
begin
  Result := Format('%d - %s - %s', [Index, FGroupName]);
end;
{ @end $7B1CE0 }

{ @routine $7B1D38 TXGroup_SetAlignIndex }
procedure TXGroup.SetAlignIndex(Value: Integer);
begin
  if Value <> FAlignIndex then
  begin
    FUnitMinAlign := nil;
    FUnitMaxAlign := nil;
    FAlignIndex := Value;
  end;
end;
{ @end $7B1D38 }

procedure TXGroup.SetGameObject(Index: Integer; Value: TXGameObject);
begin
  if (Value <> nil) and (Index > -1) and (Index < FGameObjects.Count) then
  begin
    if Value.FGroup <> nil then TXGroup(Value.FGroup).RemoveGameObject(Value);
    FGameObjects.List^[Index] := Value;
    Value.FGroup := Self;
    RebuildCmds;
  end;
end;

{ @routine $7B1D58 TXGroup_GetGameObject }
function TXGroup.GetGameObject(GameObjectIndex: Integer): TXGameObject;
begin
  if (GameObjectIndex > -1) and (GameObjectIndex < FGameObjects.Count) then
    Result := TXGameObject(FGameObjects.List^[GameObjectIndex])
  else
    Result := nil;
end;
{ @end $7B1D58 }

function TXGroup.GetGameObjectByCustomName(Name: AnsiString): TXGameObject;
var
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  Obj: TXGameObject;
{$ENDIF}
begin
  Result := nil;
{$IFDEF FPC}
  ObjList := FGameObjects.List;
  for I := 0 to FGameObjects.Count - 1 do
  begin
    Obj := TXGameObject(ObjList^[I]);
    if SameText(Obj.GetCustomName, Name) then
    begin
      Result := Obj;
      Break;
    end;
  end;
{$ELSE}
  for I := 0 to GetCountGameObjects - 1 do
    if SameText(GetGameObject(I).GetCustomName, Name) then
    begin
      Result := GetGameObject(I);
      Break;
    end;
{$ENDIF}
end;

procedure TXGroup.AddGameObjects(Objects: TList);
var
  I: Integer;
  SavedNoRebuild: Boolean;
begin
  if Objects <> nil then
  begin
    SavedNoRebuild := FNoRebuildCmds;
    FNoRebuildCmds := True;
    for I := 0 to Objects.Count - 1 do AddGameObject(TXGameObject(Objects[I]));
    FNoRebuildCmds := SavedNoRebuild;
    RebuildCmds;
  end;
end;

{ @routine $7B1D74 TXGroup_AddGameObject }
procedure TXGroup.AddGameObject(Obj: TXGameObject);
begin
  if Obj <> nil then
  begin
    if TXGroup(Obj.FGroup) <> nil then TXGroup(Obj.FGroup).RemoveGameObject(Obj);
    FGameObjects.Add(Obj);
    Obj.FGroup := Self;
    if Obj.FMoveData.FMode <> mmNone then FMovementGameObjects := FMovementGameObjects + 1;
    FStateCollectingCounter := FStateCollectingCounter + 1;
    FBVRayCastIntersected := FBVRayCastIntersected + Obj.FGroupValue;
    RebuildCmds;
  end;
end;
{ @end $7B1D74 }

{ @routine $7B1DD0 TXGroup_RemoveGameObject }
procedure TXGroup.RemoveGameObject(Obj: TXGameObject);
var
  Index: Integer;
begin
  Index := IndexOfGameObject(Obj);
  if Index >= 0 then begin
    DeleteGameObjectNoRebuildCmds(Index);
    RebuildCmds;
  end;
end;
{ @end $7B1DD0 }

{ @routine $7B1DF0 TXGroup_DeleteGameObjectNoRebuildCmds }
procedure TXGroup.DeleteGameObjectNoRebuildCmds(Index: Integer);
var
  Obj: TXGameObject;
begin
  if (Index >= 0) and (Index < FGameObjects.Count) then
  begin
    Obj := TXGameObject(FGameObjects.List^[Index]);
    if Obj = FFlagman then FFlagman := nil;
    if Obj = FUnitMinAlign then FUnitMinAlign := nil;
    if Obj = FUnitMaxAlign then FUnitMaxAlign := nil;
    TXAIRegionManager(gProject.GetAIRegionManager).DoGameObjectDelete(Obj);
    FGameObjectsGrid.DeleteGameObject(Obj);
    FGameObjects.Delete(Index);
    Obj.FGroup := nil;
    FBVRayCastIntersected := FBVRayCastIntersected - Obj.FGroupValue;
    if (FMovementGameObjects > 0) and Assigned(Obj.FMoveData) and (Obj.FMoveData.FMode <> mmNone) then
    begin
      FMovementGameObjects := FMovementGameObjects - 1;
      if FMovementGameObjects = 0 then FLastMovementTime := gProject.Time;
    end;
    GameObjectCollectingTestChanged(Obj);
  end;
end;
{ @end $7B1DF0 }

{ @routine $7B1ED0 TXGroup_RemoveGameObjectNoRebuildCmds }
procedure TXGroup.RemoveGameObjectNoRebuildCmds(Obj: TXGameObject);
var
  Index: Integer;
begin
  Index := IndexOfGameObject(Obj);
  if Index >= 0 then DeleteGameObjectNoRebuildCmds(Index);
end;
{ @end $7B1ED0 }

procedure TXGroup.UpdateMovementCounter;
var
  I, PreviousCount: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
{$ENDIF}
begin
  PreviousCount := FMovementGameObjects;
  FMovementGameObjects := 0;
{$IFDEF FPC}
  ObjList := FGameObjects.List;
  for I := FGameObjects.Count - 1 downto 0 do
    if TXGameObject(ObjList^[I]).FMoveData.FMode <> mmNone then
      Inc(FMovementGameObjects);
{$ELSE}
  for I := GetCountGameObjects - 1 downto 0 do
    if TXGameObject(FGameObjects.List^[I]).FMoveData.FMode <> mmNone then
      Inc(FMovementGameObjects);
{$ENDIF}
  if (PreviousCount > 0) and (FMovementGameObjects = 0) then FLastMovementTime := gProject.Time;
end;

{ @routine $7B1EEC TXGroup_SetFlagman }
procedure TXGroup.SetFlagman(Obj: TXGameObject);
begin
  if Obj <> FFlagman then
    if (Obj = nil) or (IndexOfGameObject(Obj) >= 0) then FFlagman := Obj;
end;
{ @end $7B1EEC }

{ @routine $7B1F14 TXGroup_IndexOfGameObject }
function TXGroup.IndexOfGameObject(Obj: TXGameObject): Integer;
begin
  Result := FGameObjects.IndexOf(Obj);
end;
{ @end $7B1F14 }

{ @routine $7B1F20 TXGroup_ClearGameObjects }
procedure TXGroup.ClearGameObjects;
begin
  while GetCountGameObjects > 0 do DeleteGameObjectNoRebuildCmds(GetCountGameObjects - 1);
  FGameObjectsGrid.Clear;
  RebuildCmds;
end;
{ @end $7B1F20 }

{ @routine $7B1F4C TXGroup_GetCountGameObjects }
function TXGroup.GetCountGameObjects: Integer;
begin
  Result := FGameObjects.Count;
end;
{ @end $7B1F4C }

{ @routine $7B1F54 TXGroup_SetStateTargetObject }
procedure TXGroup.SetStateTargetObject(Value: TObject);
begin
  FStateTargetObject := Value;
end;
{ @end $7B1F54 }

{ @routine $7B1F58 TXGroup_SetStateTargetPosition }
procedure TXGroup.SetStateTargetPosition(Value: TOSWCoordinates);
begin
  FStateTargetPosition.Assign(Value);
end;
{ @end $7B1F58 }

{ @routine $7B1F64 TXGroup_SwitchToState }
procedure TXGroup.SwitchToState(const Name: AnsiString; Target: TObject; Position: TAffineVector);
begin
  SetStateTargetObject(Target);
  FStateTargetPosition.SetAsAffineVector(Position);
  FStateMachine.SwitchToState(Name);
end;
{ @end $7B1F64 }

procedure TXGroup.ExecuteState(const Name: AnsiString; Target: TObject; Position: TAffineVector);
var
  Recording: Boolean;
begin
  SetStateTargetObject(Target);
  FStateTargetPosition.SetAsAffineVector(Position);
  FStateMachine.SwitchToState(Name);
  Recording := TXPlayer(GetPlayer).GetScenarioProgressMode = spmRecording;
  if Recording then TXPlayer(GetPlayer).GetScenario.BeginRecordingActionGroup(Self);
  StateMachineEvaluate;
  if Recording then TXPlayer(GetPlayer).GetScenario.EndRecordingAction;
end;

{ @routine $7B1FA4 TXGroup_SwitchToStateByName }
procedure TXGroup.SwitchToState(const Name: AnsiString); // @identity SwitchToStateByName
begin
  FStateMachine.SwitchToState(Name);
end;
{ @end $7B1FA4 }

{ @routine $7B1FB0 TXGroup_ExecuteStateByName }
procedure TXGroup.ExecuteState(const Name: AnsiString); // @identity ExecuteStateByName
var
  Recording: Boolean;
begin
  FStateMachine.SwitchToState(Name);
  Recording := TXPlayer(GetPlayer).GetScenarioProgressMode = spmRecording;
  if Recording then TXPlayer(GetPlayer).GetScenario.BeginRecordingActionGroup(Self);
  StateMachineEvaluate;
  if Recording then TXPlayer(GetPlayer).GetScenario.EndRecordingAction;
end;
{ @end $7B1FB0 }

{ @routine $7B2004 TXGroup_ExecuteState }
procedure TXGroup.ExecuteState(Index: Integer);
var
  Recording: Boolean;
begin
  FStateMachine.SwitchToStateByIndex(Index);
  Recording := TXPlayer(GetPlayer).GetScenarioProgressMode = spmRecording;
  if Recording then TXPlayer(GetPlayer).GetScenario.BeginRecordingActionGroup(Self);
  StateMachineEvaluate;
  if Recording then TXPlayer(GetPlayer).GetScenario.EndRecordingAction;
end;
{ @end $7B2004 }

procedure TXGroup.DelayExecuteStateByIndex(StateIndex: Integer; Delay: Single);
var
  PreviousState: Integer;
begin
  if FDirectDelayExecuteTime > 0 then
  begin
    PreviousState := FDirectDelayExecuteState;
    TXPlayer(GetPlayer).RemoveDelayGroup(Self);
    ExecuteState(PreviousState);
  end;
  if StateIndex >= 0 then
    if Delay <= 0 then ExecuteState(StateIndex)
    else TXPlayer(GetPlayer).AddDelayGroup(Self, Delay, StateIndex);
end;

{ @routine $7B2058 TXGroup_DelayExecuteState }
procedure TXGroup.DelayExecuteState(const State: AnsiString; Delay: Single);
var
  StateIndex: Integer;
begin
  if FDirectDelayExecuteTime > 0 then
  begin
    StateIndex := FDirectDelayExecuteState;
    TXPlayer(GetPlayer).RemoveDelayGroup(Self);
    ExecuteState(StateIndex);
  end;
  StateIndex := FStateMachine.IndexOfState(State);
  if StateIndex >= 0 then
    if Delay <= 0 then
      ExecuteState(StateIndex)
    else
      TXPlayer(GetPlayer).AddDelayGroup(Self, Delay, StateIndex);
end;
{ @end $7B2058 }

{ @routine $7B20D8 TXGroup_CancelDelayExecuteState }
procedure TXGroup.CancelDelayExecuteState;
begin
  if FDirectDelayExecuteTime > 0 then
    TXPlayer(GetPlayer).RemoveDelayGroup(Self);
end;
{ @end $7B20D8 }

procedure TXGroup.CalcFullGroupDataInCircle(Range, Radius: Single);
var
  Group: TXGroup;
  Distance, NearestFriend, NearestEnemy: Single;
  Facing, ReverseFacing: TXRelativeQuarter;
  I: Integer;
{$IFDEF FPC}
  CurTime: Double;
  SelfPlayer, GroupPlayer: TXPlayer;
  NearList: PPointerObjectList;
  SelfPosReady: Boolean;
  SelfBound, OtherBound: Single;
  MaxCenterDist, DX, DZ: Double;
{$ENDIF}
begin
{$IFDEF FPC}
  CurTime := gProject.Time;
  if FFullGroupUpdateTime <> CurTime then
  begin
    NearestFriend := 3.4e38;
    NearestEnemy := 3.4e38;
    FEnemyGroups.Clear;
    FFriendGroups.Clear;
    FNearestObjects.Clear;
    SelfPlayer := TXPlayer(GetPlayer);
    SelfPlayer.GetSpacePartition.GetGroupInCircle(FPosition[0], FPosition[2], Radius, FNearestObjects);
    NearList := FNearestObjects.List;
    SelfPosReady := False;
    SelfBound := 0;
    for I := 0 to FNearestObjects.Count - 1 do
    begin
      Group := TXGroup(NearList^[I]);
      if (Group <> Self) and Group.FEnabled and (Group.FGameObjects.Count > 0) then
      begin
        GroupPlayer := TXPlayer(Group.GetPlayer);
        if SelfPlayer.IsEnemyPlayer(GroupPlayer) then
        begin
          if not SelfPosReady then
          begin
            FastCalcCentralPosition;
            SelfBound := Abs(((FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) * 0.5) * FMinX) +
              Abs(((FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) * 0.5) * FMinY) + 0.01;
            SelfPosReady := True;
          end;
          Group.FastCalcCentralPosition;
          if Range >= 0 then
          begin
            OtherBound := Abs(((Group.FGameObjectsGrid.MinX + Group.FGameObjectsGrid.MaxX) * 0.5) * Group.FMinX) +
              Abs(((Group.FGameObjectsGrid.MinY + Group.FGameObjectsGrid.MaxY) * 0.5) * Group.FMinY) + 0.01;
            MaxCenterDist := (1.0 * Range) + SelfBound + OtherBound;
            DX := (1.0 * FPosition[0]) - Group.FPosition[0];
            DZ := (1.0 * FPosition[2]) - Group.FPosition[2];
            if DX * DX + DZ * DZ > MaxCenterDist * MaxCenterDist then
              Continue;
          end;
          Distance := GetDistance(Group);
          if Distance <= Range then
          begin
            Facing := GetRelativeQuarterExt(Group, FRQFOV);
            ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
            FEnemyGroups.Add(Group);
            FEnemyGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(Facing))));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
            if Distance < NearestEnemy then
            begin
              NearestEnemy := Distance;
              FMinDistIndexToEnemyGroup := (FEnemyGroups.Count shr 2) - 1;
            end;
          end;
        end
        else if (SelfPlayer = GroupPlayer) or SelfPlayer.IsFriendPlayer(GroupPlayer) then
        begin
          if not SelfPosReady then
          begin
            FastCalcCentralPosition;
            SelfBound := Abs(((FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) * 0.5) * FMinX) +
              Abs(((FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) * 0.5) * FMinY) + 0.01;
            SelfPosReady := True;
          end;
          Group.FastCalcCentralPosition;
          if Range >= 0 then
          begin
            OtherBound := Abs(((Group.FGameObjectsGrid.MinX + Group.FGameObjectsGrid.MaxX) * 0.5) * Group.FMinX) +
              Abs(((Group.FGameObjectsGrid.MinY + Group.FGameObjectsGrid.MaxY) * 0.5) * Group.FMinY) + 0.01;
            MaxCenterDist := (1.0 * Range) + SelfBound + OtherBound;
            DX := (1.0 * FPosition[0]) - Group.FPosition[0];
            DZ := (1.0 * FPosition[2]) - Group.FPosition[2];
            if DX * DX + DZ * DZ > MaxCenterDist * MaxCenterDist then
              Continue;
          end;
          Distance := GetDistance(Group);
          if Distance <= Range then
          begin
            Facing := GetRelativeQuarterExt(Group, FRQFOV);
            ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
            FFriendGroups.Add(Group);
            FFriendGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
            FFriendGroups.Add(Pointer(PtrInt(Ord(Facing))));
            FFriendGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
            if Distance < NearestFriend then
            begin
              NearestFriend := Distance;
              FMinDistIndexToFriendGroup := (FFriendGroups.Count shr 2) - 1;
            end;
          end;
        end;
      end;
    end;
    FFullGroupUpdateTime := CurTime;
    FEnemyUpdateTime := CurTime;
    FFriendUpdateTime := CurTime;
  end;
{$ELSE}
  if FFullGroupUpdateTime <> gProject.Time then
  begin
    NearestFriend := 3.4e38;
    NearestEnemy := 3.4e38;
    FEnemyGroups.Clear;
    FFriendGroups.Clear;
    FNearestObjects.Clear;
    TXPlayer(GetPlayer).GetSpacePartition.GetGroupInCircle(FPosition[0], FPosition[2], Radius, FNearestObjects);
    for I := 0 to FNearestObjects.Count - 1 do
    begin
      Group := TXGroup(FNearestObjects.List^[I]);
      if (Group.GetCountGameObjects > 0) and Group.FEnabled and (Group <> Self) then
      begin
        if TXPlayer(GetPlayer).IsEnemyPlayer(TXPlayer(Group.GetPlayer)) then
        begin
          Distance := GetDistance(Group);
          if Distance <= Range then
          begin
            Facing := GetRelativeQuarterExt(Group, FRQFOV);
            ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
            FEnemyGroups.Add(Group);
            FEnemyGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(Facing))));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
            if Distance < NearestEnemy then
            begin
              NearestEnemy := Distance;
              FMinDistIndexToEnemyGroup := CountOfEnemyGroup - 1;
            end;
          end;
        end
        else if (GetPlayer = Group.GetPlayer) or TXPlayer(GetPlayer).IsFriendPlayer(TXPlayer(Group.GetPlayer)) then
        begin
          Distance := GetDistance(Group);
          if Distance <= Range then
          begin
            Facing := GetRelativeQuarterExt(Group, FRQFOV);
            ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
            FFriendGroups.Add(Group);
            FFriendGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
            FFriendGroups.Add(Pointer(PtrInt(Ord(Facing))));
            FFriendGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
            if Distance < NearestFriend then
            begin
              NearestFriend := Distance;
              FMinDistIndexToFriendGroup := CountOfFriendGroup - 1;
            end;
          end;
        end;
      end;
    end;
    FFullGroupUpdateTime := gProject.Time;
    FEnemyUpdateTime := FFullGroupUpdateTime;
    FFriendUpdateTime := FFullGroupUpdateTime;
  end;
{$ENDIF}
end;

{ @routine $7B2100 TXGroup_CalcEnemyGroupData }
procedure TXGroup.CalcEnemyGroupData(Range: Single);
var
  I: Integer;
  Player: TXPlayer;
  Group: TXGroup;
  J: Integer;
  Facing, ReverseFacing: TXRelativeQuarter;
  Distance, Nearest: Single;
{$IFDEF FPC}
  CurTime: Double;
  SelfPlayer: TXPlayer;
  EnemyGroups: TXGroups;
  SelfPosReady: Boolean;
  SelfBound, OtherBound: Single;
  MaxCenterDist, DX, DZ: Double;
{$ENDIF}
begin
{$IFDEF FPC}
  CurTime := gProject.Time;
  if FEnemyUpdateTime <> CurTime then
  begin
    Nearest := 3.4e38;
    FEnemyGroups.Clear;
    SelfPlayer := TXPlayer(GetPlayer);
    SelfPosReady := False;
    SelfBound := 0;
    for I := 0 to SelfPlayer.CountOfEnemyPlayers - 1 do
    begin
      Player := SelfPlayer.GetEnemyPlayer(I);
      EnemyGroups := TXGroups(Player.FGroups);
      for J := 0 to EnemyGroups.Count - 1 do
      begin
        Group := EnemyGroups.GetItems(J);
        if Group.FEnabled and (Group.FGameObjects.Count > 0) then
        begin
          if not SelfPosReady then
          begin
            FastCalcCentralPosition;
            SelfBound := Abs(((FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) * 0.5) * FMinX) +
              Abs(((FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) * 0.5) * FMinY) + 0.01;
            SelfPosReady := True;
          end;
          Group.FastCalcCentralPosition;
          if Range >= 0 then
          begin
            OtherBound := Abs(((Group.FGameObjectsGrid.MinX + Group.FGameObjectsGrid.MaxX) * 0.5) * Group.FMinX) +
              Abs(((Group.FGameObjectsGrid.MinY + Group.FGameObjectsGrid.MaxY) * 0.5) * Group.FMinY) + 0.01;
            MaxCenterDist := (1.0 * Range) + SelfBound + OtherBound;
            DX := (1.0 * FPosition[0]) - Group.FPosition[0];
            DZ := (1.0 * FPosition[2]) - Group.FPosition[2];
            if DX * DX + DZ * DZ > MaxCenterDist * MaxCenterDist then
              Continue;
          end;
          Distance := GetDistance(Group);
          if Distance <= Range then
          begin
            Facing := GetRelativeQuarterExt(Group, FRQFOV);
            ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
            FEnemyGroups.Add(Group);
            FEnemyGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(Facing))));
            FEnemyGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
            if Distance < Nearest then
            begin
              Nearest := Distance;
              FMinDistIndexToEnemyGroup := (FEnemyGroups.Count shr 2) - 1;
            end;
          end;
        end;
      end;
    end;
    FEnemyUpdateTime := CurTime;
  end;
{$ELSE}
  if FEnemyUpdateTime <> gProject.Time then
  begin
    Nearest := 3.4e38;
    FEnemyGroups.Clear;
    for I := 0 to TXPlayer(GetPlayer).CountOfEnemyPlayers - 1 do
    begin
      Player := TXPlayer(GetPlayer).GetEnemyPlayer(I);
      for J := 0 to Player.FGroups.Count - 1 do
      begin
        Group := TXGroups(Player.FGroups).GetItems(J);
        if (Group.GetCountGameObjects > 0) and Group.FEnabled then
          begin
            Distance := GetDistance(Group);
            if Distance <= Range then
            begin
              Facing := GetRelativeQuarterExt(Group, FRQFOV);
              ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
              FEnemyGroups.Add(Group);
              FEnemyGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
              FEnemyGroups.Add(Pointer(PtrInt(Ord(Facing))));
              FEnemyGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
              if Distance < Nearest then
              begin
                Nearest := Distance;
                FMinDistIndexToEnemyGroup := CountOfEnemyGroup - 1;
              end;
            end;
          end;
      end;
    end;
    FEnemyUpdateTime := gProject.Time;
  end;
{$ENDIF}
end;
{ @end $7B2100 }

{ @routine $7B2288 TXGroup_CountOfEnemyGroup }
function TXGroup.CountOfEnemyGroup: Integer;
begin
{$IFDEF FPC}
  Result := FEnemyGroups.Count shr 2;
{$ELSE}
  Result := FEnemyGroups.Count div 4;
{$ENDIF}
end;
{ @end $7B2288 }

{ @routine $7B229C TXGroup_GetEnemyGroupHandle }
function TXGroup.GetEnemyGroupHandle(Index: Integer): TXGroup;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FEnemyGroups.Count shr 2) then
    Result := TXGroup(FEnemyGroups.List^[Index shl 2])
  else
    Result := nil;
{$ELSE}
  if (Index >= 0) and (Index * 4 <= FEnemyGroups.Count - 4) then
    Result := TXGroup(FEnemyGroups.List^[Index * 4])
  else
    Result := nil;
{$ENDIF}
end;
{ @end $7B229C }

{ @routine $7B22C4 TXGroup_GetEnemyGroupDist }
function TXGroup.GetEnemyGroupDist(Index: Integer): Single;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FEnemyGroups.Count shr 2) then
    Result := PSingle(@FEnemyGroups.List^[(Index shl 2) + 1])^
  else
    Result := 3.4e38;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 1 <= FEnemyGroups.Count - 3) then
    Result := PSingle(@FEnemyGroups.List^[Index * 4 + 1])^
  else
    Result := 3.4e38;
{$ENDIF}
end;
{ @end $7B22C4 }

{ @routine $7B22FC TXGroup_GetEnemyGroupMyRQ }
function TXGroup.GetEnemyGroupMyRQ(Index: Integer): TXRelativeQuarter;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FEnemyGroups.Count shr 2) then
    Result := TXRelativeQuarter(PtrInt(FEnemyGroups.List^[(Index shl 2) + 2]))
  else
    Result := rqBack;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 2 <= FEnemyGroups.Count - 2) then
    Result := TXRelativeQuarter(PtrInt(FEnemyGroups.List^[Index * 4 + 2]))
  else
    Result := rqBack;
{$ENDIF}
end;
{ @end $7B22FC }

{ @routine $7B2328 TXGroup_GetEnemyGroupHisRQ }
function TXGroup.GetEnemyGroupHisRQ(Index: Integer): TXRelativeQuarter;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FEnemyGroups.Count shr 2) then
    Result := TXRelativeQuarter(PtrInt(FEnemyGroups.List^[(Index shl 2) + 3]))
  else
    Result := rqBack;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 3 <= FEnemyGroups.Count - 1) then
    Result := TXRelativeQuarter(PtrInt(FEnemyGroups.List^[Index * 4 + 3]))
  else
    Result := rqBack;
{$ENDIF}
end;
{ @end $7B2328 }

{ @routine $7B24BC TXGroup_CalcFriendGroupData }
// @nested $7B2354 CalcPlayer
procedure TXGroup.CalcFriendGroupData(Range: Single);
var
  Player: TXPlayer;
  Group: TXGroup;
  Facing, ReverseFacing: TXRelativeQuarter;
  Distance, Nearest: Single;
  I: Integer;
{$IFDEF FPC}
  CurTime: Double;
  SelfPlayer: TXPlayer;
  SelfPosReady: Boolean;
  SelfBound: Single;
{$ENDIF}
  procedure CalcPlayer; // @addr $7B2354
  var
    J: Integer;
  {$IFDEF FPC}
    FriendGroups: TXGroups;
    OtherBound: Single;
    MaxCenterDist, DX, DZ: Double;
  {$ENDIF}
  begin
  {$IFDEF FPC}
    FriendGroups := TXGroups(Player.FGroups);
    for J := 0 to FriendGroups.Count - 1 do
    begin
      Group := FriendGroups.GetItems(J);
      if (Group <> Self) and Group.FEnabled and (Group.FGameObjects.Count > 0) then
      begin
        if not SelfPosReady then
        begin
          FastCalcCentralPosition;
          SelfBound := Abs(((FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) * 0.5) * FMinX) +
            Abs(((FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) * 0.5) * FMinY) + 0.01;
          SelfPosReady := True;
        end;
        Group.FastCalcCentralPosition;
        if Range >= 0 then
        begin
          OtherBound := Abs(((Group.FGameObjectsGrid.MinX + Group.FGameObjectsGrid.MaxX) * 0.5) * Group.FMinX) +
            Abs(((Group.FGameObjectsGrid.MinY + Group.FGameObjectsGrid.MaxY) * 0.5) * Group.FMinY) + 0.01;
          MaxCenterDist := (1.0 * Range) + SelfBound + OtherBound;
          DX := (1.0 * FPosition[0]) - Group.FPosition[0];
          DZ := (1.0 * FPosition[2]) - Group.FPosition[2];
          if DX * DX + DZ * DZ > MaxCenterDist * MaxCenterDist then
            Continue;
        end;
        Distance := GetDistance(Group);
        if Distance <= Range then
        begin
          Facing := GetRelativeQuarterExt(Group, FRQFOV);
          ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
          FFriendGroups.Add(Group);
          FFriendGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
          FFriendGroups.Add(Pointer(PtrInt(Ord(Facing))));
          FFriendGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
          if Distance < Nearest then
          begin
            Nearest := Distance;
            FMinDistIndexToFriendGroup := (FFriendGroups.Count shr 2) - 1;
          end;
        end;
      end;
    end;
  {$ELSE}
    for J := 0 to Player.FGroups.Count - 1 do
    begin
      Group := TXGroups(Player.FGroups).GetItems(J);
      if (Group.GetCountGameObjects > 0) and Group.FEnabled and (Group <> Self) then
      begin
        Distance := GetDistance(Group);
        if Distance <= Range then
        begin
          Facing := GetRelativeQuarterExt(Group, FRQFOV);
          ReverseFacing := Group.GetRelativeQuarterExt(Self, FRQFOV);
          FFriendGroups.Add(Group);
          FFriendGroups.Add(Pointer(PtrInt(PInteger(@Distance)^)));
          FFriendGroups.Add(Pointer(PtrInt(Ord(Facing))));
          FFriendGroups.Add(Pointer(PtrInt(Ord(ReverseFacing))));
          if Distance < Nearest then
          begin
            Nearest := Distance;
            FMinDistIndexToFriendGroup := CountOfFriendGroup - 1;
          end;
        end;
      end;
    end;
  {$ENDIF}
  end;
begin
{$IFDEF FPC}
  CurTime := gProject.Time;
  if FFriendUpdateTime <> CurTime then
  begin
    Nearest := 3.4e38;
    FFriendGroups.Clear;
    SelfPlayer := TXPlayer(GetPlayer);
    SelfPosReady := False;
    SelfBound := 0;
    Player := SelfPlayer;
    CalcPlayer;
    for I := 0 to SelfPlayer.CountOfFriendPlayers - 1 do
    begin
      Player := SelfPlayer.GetFriendPlayer(I);
      CalcPlayer;
    end;
    FFriendUpdateTime := CurTime;
  end;
{$ELSE}
  if FFriendUpdateTime <> gProject.Time then
  begin
    Nearest := 3.4e38;
    FFriendGroups.Clear;
    Player := TXPlayer(GetPlayer);
    CalcPlayer;
    for I := 0 to TXPlayer(GetPlayer).CountOfFriendPlayers - 1 do
    begin
      Player := TXPlayer(GetPlayer).GetFriendPlayer(I);
      CalcPlayer;
    end;
    FFriendUpdateTime := gProject.Time;
  end;
{$ENDIF}
end;
{ @end $7B24BC }

{ @routine $7B2568 TXGroup_CountOfFriendGroup }
function TXGroup.CountOfFriendGroup: Integer;
begin
{$IFDEF FPC}
  Result := FFriendGroups.Count shr 2;
{$ELSE}
  Result := FFriendGroups.Count div 4;
{$ENDIF}
end;
{ @end $7B2568 }

{ @routine $7B257C TXGroup_GetFriendGroupHandle }
function TXGroup.GetFriendGroupHandle(Index: Integer): TXGroup;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FFriendGroups.Count shr 2) then
    Result := TXGroup(FFriendGroups.List^[Index shl 2])
  else
    Result := nil;
{$ELSE}
  if (Index >= 0) and (Index * 4 <= FFriendGroups.Count - 4) then
    Result := TXGroup(FFriendGroups.List^[Index * 4])
  else
    Result := nil;
{$ENDIF}
end;
{ @end $7B257C }

{ @routine $7B25AC TXGroup_GetFriendGroupDist }
function TXGroup.GetFriendGroupDist(Index: Integer): Single;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FFriendGroups.Count shr 2) then
    Result := PSingle(@FFriendGroups.List^[(Index shl 2) + 1])^
  else
    Result := 3.4e38;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 1 <= FFriendGroups.Count - 3) then
    Result := PSingle(@FFriendGroups.List^[Index * 4 + 1])^
  else
    Result := 3.4e38;
{$ENDIF}
end;
{ @end $7B25AC }

{ @routine $7B25E4 TXGroup_GetFriendGroupMyRQ }
function TXGroup.GetFriendGroupMyRQ(Index: Integer): TXRelativeQuarter;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FFriendGroups.Count shr 2) then
    Result := TXRelativeQuarter(PtrInt(FFriendGroups.List^[(Index shl 2) + 2]))
  else
    Result := rqBack;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 2 <= FFriendGroups.Count - 2) then
    Result := TXRelativeQuarter(PtrInt(FFriendGroups.List^[Index * 4 + 2]))
  else
    Result := rqBack;
{$ENDIF}
end;
{ @end $7B25E4 }

{ @routine $7B2610 TXGroup_GetFriendGroupHisRQ }
function TXGroup.GetFriendGroupHisRQ(Index: Integer): TXRelativeQuarter;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FFriendGroups.Count shr 2) then
    Result := TXRelativeQuarter(PtrInt(FFriendGroups.List^[(Index shl 2) + 3]))
  else
    Result := rqBack;
{$ELSE}
  if (Index >= 0) and (Index * 4 + 3 <= FFriendGroups.Count - 1) then
    Result := TXRelativeQuarter(PtrInt(FFriendGroups.List^[Index * 4 + 3]))
  else
    Result := rqBack;
{$ENDIF}
end;
{ @end $7B2610 }

{ @routine $7B263C TXGroup_GetMinDistToEnemyGroup }
function TXGroup.GetMinDistToEnemyGroup: Single;
begin
  if FMinDistIndexToEnemyGroup < CountOfEnemyGroup then
    Result := GetEnemyGroupDist(FMinDistIndexToEnemyGroup)
  else
    Result := 3.4e38;
end;
{ @end $7B263C }

{ @routine $7B2670 TXGroup_GetMinDistToFriendGroup }
function TXGroup.GetMinDistToFriendGroup: Single;
begin
  if FMinDistIndexToFriendGroup < CountOfFriendGroup then
    Result := GetFriendGroupDist(FMinDistIndexToFriendGroup)
  else
    Result := 3.4e38;
end;
{ @end $7B2670 }

{ @routine $7B26A4 TXGroup_GetMinDistHandleToEnemyGroup }
function TXGroup.GetMinDistHandleToEnemyGroup: TXGroup;
begin
  if FMinDistIndexToEnemyGroup < CountOfEnemyGroup then
    Result := GetEnemyGroupHandle(FMinDistIndexToEnemyGroup)
  else
    Result := nil;
end;
{ @end $7B26A4 }

{ @routine $7B26CC TXGroup_GetMinDistHandleToFriendGroup }
function TXGroup.GetMinDistHandleToFriendGroup: TXGroup;
begin
  if FMinDistIndexToFriendGroup < CountOfFriendGroup then
    Result := GetFriendGroupHandle(FMinDistIndexToFriendGroup)
  else
    Result := nil;
end;
{ @end $7B26CC }

{ @routine $7B26F4 TXGroup_GetFriendCountInQuarter }
function TXGroup.GetFriendCountInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := 0;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      if (PSingle(@List^[Base + 1])^ <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
        Inc(Result);
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
    if (GetFriendGroupDist(I) <= Distance) and (GetFriendGroupMyRQ(I) = Facing) then
      Result := Result + 1;
{$ENDIF}
end;
{ @end $7B26F4 }

{ @routine $7B274C TXGroup_GetEnemyCountInQuarter }
function TXGroup.GetEnemyCountInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := 0;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      if (PSingle(@List^[Base + 1])^ <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
        Inc(Result);
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) <= Distance) and (GetEnemyGroupMyRQ(I) = Facing) then
      Result := Result + 1;
{$ENDIF}
end;
{ @end $7B274C }

{ @routine $7B27A4 TXGroup_GetNearestFriendIndexInQuarter }
function TXGroup.GetNearestFriendIndexInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist < Nearest) and (CurDist <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
    if (GetFriendGroupDist(I) < Nearest) and (GetFriendGroupDist(I) <= Distance) and
      (GetFriendGroupMyRQ(I) = Facing) then
    begin
      Result := I;
      Nearest := GetFriendGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B27A4 }

{ @routine $7B2824 TXGroup_GetNearestEnemyIndexInQuarter }
function TXGroup.GetNearestEnemyIndexInQuarter(Distance: Single; Facing: TXRelativeQuarter): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist < Nearest) and (CurDist <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) < Nearest) and (GetEnemyGroupDist(I) <= Distance) and
      (GetEnemyGroupMyRQ(I) = Facing) then
    begin
      Result := I;
      Nearest := GetEnemyGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B2824 }

{ @routine $7B28A4 TXGroup_GetNearestFriendIndexInDist }
function TXGroup.GetNearestFriendIndexInDist(Distance: Single): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist < Nearest) and (CurDist <= Distance) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
    if (GetFriendGroupDist(I) < Nearest) and (GetFriendGroupDist(I) <= Distance) then
    begin
      Result := I;
      Nearest := GetFriendGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B28A4 }

{ @routine $7B2910 TXGroup_GetNearestEnemyIndexInDist }
function TXGroup.GetNearestEnemyIndexInDist(Distance: Single): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist < Nearest) and (CurDist <= Distance) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) < Nearest) and (GetEnemyGroupDist(I) <= Distance) then
    begin
      Result := I;
      Nearest := GetEnemyGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B2910 }

{ @routine $7B297C TXGroup_GetExistFriendInDist }
function TXGroup.GetExistFriendInDist(Distance: Single): Boolean;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := False;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 1;
    for I := 0 to Count - 1 do
    begin
      if PSingle(@List^[Base])^ <= Distance then
      begin
        Result := True;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
    if GetFriendGroupDist(I) <= Distance then
    begin
      Result := True;
      Break;
    end;
{$ENDIF}
end;
{ @end $7B297C }

{ @routine $7B29C0 TXGroup_GetExistEnemyInDist }
function TXGroup.GetExistEnemyInDist(Distance: Single): Boolean;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := False;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 1;
    for I := 0 to Count - 1 do
    begin
      if PSingle(@List^[Base])^ <= Distance then
      begin
        Result := True;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if GetEnemyGroupDist(I) <= Distance then
    begin
      Result := True;
      Break;
    end;
{$ENDIF}
end;
{ @end $7B29C0 }

{ @routine $7B2A04 TXGroup_GetExistFriendInQuarter }
function TXGroup.GetExistFriendInQuarter(Distance: Single; Facing: TXRelativeQuarter): Boolean;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := False;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      if (PSingle(@List^[Base + 1])^ <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
      begin
        Result := True;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
    if (GetFriendGroupDist(I) <= Distance) and (GetFriendGroupMyRQ(I) = Facing) then
    begin
      Result := True;
      Break;
    end;
{$ENDIF}
end;
{ @end $7B2A04 }

{ @routine $7B2A5C TXGroup_GetExistEnemyInQuarter }
function TXGroup.GetExistEnemyInQuarter(Distance: Single; Facing: TXRelativeQuarter): Boolean;
var
  I: Integer;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := False;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      if (PSingle(@List^[Base + 1])^ <= Distance) and
        (TXRelativeQuarter(PtrInt(List^[Base + 2])) = Facing) then
      begin
        Result := True;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) <= Distance) and (GetEnemyGroupMyRQ(I) = Facing) then
    begin
      Result := True;
      Break;
    end;
{$ENDIF}
end;
{ @end $7B2A5C }

{ @routine $7B2AB4 TXGroup_GetNearestEnemyIndexInFront }
function TXGroup.GetNearestEnemyIndexInFront(Dist: Single): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist <= Dist) and (CurDist < Nearest) and
        GetInFrontOfGroup(TXGroup(List^[Base])) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) <= Dist) and (GetEnemyGroupDist(I) < Nearest) and
      GetInFrontOfGroup(GetEnemyGroupHandle(I)) then
    begin
      Result := I;
      Nearest := GetEnemyGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B2AB4 }

{ @routine $7B2B38 TXGroup_GetNearestEnemyIndexInMyFront }
function TXGroup.GetNearestEnemyIndexInMyFront(Dist: Single): Integer;
var
  I: Integer;
  Nearest: Single;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  CurDist: Single;
{$ENDIF}
begin
  Result := -1;
  Nearest := 3.4e38;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      CurDist := PSingle(@List^[Base + 1])^;
      if (CurDist <= Dist) and (CurDist < Nearest) and
        TXGroup(List^[Base]).GetInFrontOfGroup(Self) then
      begin
        Result := I;
        Nearest := CurDist;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
    if (GetEnemyGroupDist(I) <= Dist) and (GetEnemyGroupDist(I) < Nearest) and
      GetEnemyGroupHandle(I).GetInFrontOfGroup(Self) then
    begin
      Result := I;
      Nearest := GetEnemyGroupDist(I);
    end;
{$ENDIF}
end;
{ @end $7B2B38 }

{ @routine $7B2BB8 TXGroup_GetFriendGroupBetweenGroup }
function TXGroup.GetFriendGroupBetweenGroup(Other: TXGroup): TXGroup;
var
  I: Integer;
  Distance, CandidateDistance: Single;
  Candidate: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  DistSq: Double;
  CandDistSq: Single;
{$ENDIF}
begin
  Result := nil;
  Distance := GetFastDistance(Other);
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    DistSq := (1.0 * Distance) * Distance;
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Candidate := TXGroup(List^[Base]);
      Candidate.FastCalcCentralPosition;
      CandDistSq := VectorDistance2XZ(Candidate.FPosition, Other.FPosition);
      if (1.0 * CandDistSq) <= DistSq then
      begin
        CandidateDistance := Sqrt(CandDistSq);
        if (Distance > CandidateDistance) and (Other.GetRelativeQuarterExt(Candidate, FRQFOV) = rqFront) then
        begin
          Result := Candidate;
          Break;
        end;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
  begin
    Candidate := GetFriendGroupHandle(I);
    CandidateDistance := Candidate.GetFastDistance(Other);
    if (Distance > CandidateDistance) and (Other.GetRelativeQuarterExt(Candidate, FRQFOV) = rqFront) then
    begin
      Result := Candidate;
      Break;
    end;
  end;
{$ENDIF}
end;
{ @end $7B2BB8 }

{ @routine $7B2C40 TXGroup_GetGroupQuadrangle }
procedure TXGroup.GetGroupQuadrangle(var FrontLeft, FrontRight, BackRight, BackLeft: TAffineVector);
var
  Forward, Position, Left, Right: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
{$IFDEF FPC}
  FrontPos, BackPos, LeftVec, RightVec: TAffineVector;
{$ENDIF}
begin
  Forward := FDirection;
  Position := FPosition;
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
{$IFDEF FPC}
  FrontPos := VectorAdd(Position, VectorScale(Forward, (HalfY + 1.1) * FMinY));
  BackPos := VectorSubtract(Position, VectorScale(Forward, (HalfY + 1) * FMinY));
  LeftVec := VectorScale(Left, HalfX * FMinX);
  RightVec := VectorScale(Right, HalfX * FMinX);
  FrontLeft := VectorAdd(FrontPos, LeftVec);
  FrontRight := VectorAdd(FrontPos, RightVec);
  BackRight := VectorAdd(BackPos, RightVec);
  BackLeft := VectorAdd(BackPos, LeftVec);
{$ELSE}
  FrontLeft := VectorAdd(VectorAdd(Position,
    VectorScale(Forward, (HalfY + 1.1) * FMinY)),
    VectorScale(Left, HalfX * FMinX));
  FrontRight := VectorAdd(VectorAdd(Position,
    VectorScale(Forward, (HalfY + 1.1) * FMinY)),
    VectorScale(Right, HalfX * FMinX));
  BackRight := VectorAdd(VectorSubtract(Position,
    VectorScale(Forward, (HalfY + 1) * FMinY)),
    VectorScale(Right, HalfX * FMinX));
  BackLeft := VectorAdd(VectorSubtract(Position,
    VectorScale(Forward, (HalfY + 1) * FMinY)),
    VectorScale(Left, HalfX * FMinX));
{$ENDIF}
end;
{ @end $7B2C40 }

{ @routine $7B2EB4 TXGroup_GetFriendGroupBetweenGroupLine }
function TXGroup.GetFriendGroupBetweenGroupLine(Other: TXGroup): TXGroup;
var
  A, B, C1, C2, C3, C4: TAffineVector;
  X, Y: Single;
  I: Integer;
  Group: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := nil;
  A := FPosition;
  B := Other.FPosition;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.GetGroupQuadrangle(C1, C2, C3, C4);
      if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
      begin
        Result := Group;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
  begin
    Group := GetFriendGroupHandle(I);
    Group.GetGroupQuadrangle(C1, C2, C3, C4);
    if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
    begin
      Result := Group;
      Break;
    end;
  end;
{$ENDIF}
end;
{ @end $7B2EB4 }

{ @routine $7B3010 TXGroup_GetFriendGroupBetweenGroupInMyFOV }
function TXGroup.GetFriendGroupBetweenGroupInMyFOV(Other: TXGroup; Angle: Single): TXGroup;
var
  Distance, Width, Height, Limit: Single;
  I: Integer;
  Point, Axis, Side, Forward: TAffineVector;
  Group: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  LimitSq: Double;
  DistSq, CosAngle: Single;
  FwdHeight, SideWidth: TAffineVector;
{$ENDIF}
begin
  Result := nil;
  Limit := GetFastDistance(Other);
  Axis := VectorSubtract(Other.FPosition, FPosition);
  if VectorLength(Axis) > XMath.Epsilon then
    NormalizeVector(Axis)
  else
    Axis := XVector;
{$IFDEF FPC}
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    LimitSq := (1.0 * Limit) * Limit;
    CosAngle := Cos(OSWGeometry.DegToRad(Angle));
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.FastCalcCentralPosition;
      DistSq := VectorDistance2XZ(FPosition, Group.FPosition);
      if (1.0 * DistSq) <= LimitSq then
      begin
        Distance := Sqrt(DistSq);
        if Distance < Limit then
        begin
          Forward := Group.FDirection;
          Side := VectorRotateAroundY(Forward, Pi / 2);
          Width := (Group.FGameObjectsGrid.MaxX - Group.FGameObjectsGrid.MinX) * Group.FMinX;
          Height := (Group.FGameObjectsGrid.MinY - Group.FGameObjectsGrid.MaxY) * Group.FMinY;
          Point := Group.FPosition;
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          FwdHeight := VectorScale(Forward, Height);
          SideWidth := VectorScale(Side, Width);
          Point := VectorAdd(VectorAdd(Point, VectorScale(Side, Width / 2)), VectorScale(Forward, Height / 2));
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorSubtract(Point, FwdHeight);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorSubtract(Point, SideWidth);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorAdd(Point, FwdHeight);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
        end;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfFriendGroup - 1 do
  begin
    Group := GetFriendGroupHandle(I);
    Distance := GetFastDistance(Group);
    if Distance < Limit then
    begin
      Forward := Group.FDirection;
      Side := VectorRotateAroundY(Forward, Pi / 2);
      Width := (Group.FGameObjectsGrid.MaxX - Group.FGameObjectsGrid.MinX) * Group.FMinX;
      Height := (Group.FGameObjectsGrid.MinY - Group.FGameObjectsGrid.MaxY) * Group.FMinY;
      Point := Group.FPosition;
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorAdd(VectorAdd(Point, VectorScale(Side, Width / 2)), VectorScale(Forward, Height / 2));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorSubtract(Point, VectorScale(Forward, Height));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorSubtract(Point, VectorScale(Side, Width));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorAdd(Point, VectorScale(Forward, Height));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
    end;
  end;
{$ENDIF}
end;
{ @end $7B3010 }

{ @routine $7B32AC TXGroup_GetEnemyGroupBetweenGroup }
function TXGroup.GetEnemyGroupBetweenGroup(Other: TXGroup): TXGroup;
var
  I: Integer;
  Distance, CandidateDistance: Single;
  Candidate: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  DistSq: Double;
  CandDistSq: Single;
{$ENDIF}
begin
  Result := nil;
  Distance := GetFastDistance(Other);
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    DistSq := (1.0 * Distance) * Distance;
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Candidate := TXGroup(List^[Base]);
      Candidate.FastCalcCentralPosition;
      CandDistSq := VectorDistance2XZ(Candidate.FPosition, Other.FPosition);
      if (1.0 * CandDistSq) <= DistSq then
      begin
        CandidateDistance := Sqrt(CandDistSq);
        if (Distance > CandidateDistance) and (Other.GetRelativeQuarterExt(Candidate, FRQFOV) = rqFront) then
        begin
          Result := Candidate;
          Break;
        end;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
  begin
    Candidate := GetEnemyGroupHandle(I);
    CandidateDistance := Candidate.GetFastDistance(Other);
    if (Distance > CandidateDistance) and (Other.GetRelativeQuarterExt(Candidate, FRQFOV) = rqFront) then
    begin
      Result := Candidate;
      Break;
    end;
  end;
{$ENDIF}
end;
{ @end $7B32AC }

{ @routine $7B3334 TXGroup_GetEnemyGroupBetweenGroupLine }
function TXGroup.GetEnemyGroupBetweenGroupLine(Other: TXGroup): TXGroup;
var
  A, B, C1, C2, C3, C4: TAffineVector;
  X, Y: Single;
  I: Integer;
  Group: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := nil;
  A := FPosition;
  B := Other.FPosition;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.GetGroupQuadrangle(C1, C2, C3, C4);
      if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
      begin
        Result := Group;
        Break;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
  begin
    Group := GetEnemyGroupHandle(I);
    Group.GetGroupQuadrangle(C1, C2, C3, C4);
    if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
    begin
      Result := Group;
      Break;
    end;
  end;
{$ENDIF}
end;
{ @end $7B3334 }

{ @routine $7B3490 TXGroup_GetEnemyGroupBetweenGroupInMyFOV }
function TXGroup.GetEnemyGroupBetweenGroupInMyFOV(Other: TXGroup; Angle: Single): TXGroup;
var
  Distance, Width, Height, Limit: Single;
  I: Integer;
  Point, Axis, Side, Forward: TAffineVector;
  Group: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
  LimitSq: Double;
  DistSq, CosAngle: Single;
  FwdHeight, SideWidth: TAffineVector;
{$ENDIF}
begin
  Result := nil;
  Limit := GetFastDistance(Other);
  Axis := VectorSubtract(Other.FPosition, FPosition);
  if VectorLength(Axis) > XMath.Epsilon then
    NormalizeVector(Axis)
  else
    Axis := XVector;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    LimitSq := (1.0 * Limit) * Limit;
    CosAngle := Cos(OSWGeometry.DegToRad(Angle));
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.FastCalcCentralPosition;
      DistSq := VectorDistance2XZ(FPosition, Group.FPosition);
      if (1.0 * DistSq) <= LimitSq then
      begin
        Distance := Sqrt(DistSq);
        if Distance < Limit then
        begin
          Forward := Group.FDirection;
          Side := VectorRotateAroundY(Forward, Pi / 2);
          Width := (Group.FGameObjectsGrid.MaxX - Group.FGameObjectsGrid.MinX) * Group.FMinX;
          Height := (Group.FGameObjectsGrid.MinY - Group.FGameObjectsGrid.MaxY) * Group.FMinY;
          Point := Group.FPosition;
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          FwdHeight := VectorScale(Forward, Height);
          SideWidth := VectorScale(Side, Width);
          Point := VectorAdd(VectorAdd(Point, VectorScale(Side, Width / 2)), VectorScale(Forward, Height / 2));
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorSubtract(Point, FwdHeight);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorSubtract(Point, SideWidth);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
          Point := VectorAdd(Point, FwdHeight);
          if VectorAngleCosine(Axis, VectorSubtract(Point, FPosition)) >= CosAngle then
          begin
            Result := Group;
            Exit;
          end;
        end;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
  begin
    Group := GetEnemyGroupHandle(I);
    Distance := GetFastDistance(Group);
    if Distance < Limit then
    begin
      Forward := Group.FDirection;
      Side := VectorRotateAroundY(Forward, Pi / 2);
      Width := (Group.FGameObjectsGrid.MaxX - Group.FGameObjectsGrid.MinX) * Group.FMinX;
      Height := (Group.FGameObjectsGrid.MinY - Group.FGameObjectsGrid.MaxY) * Group.FMinY;
      Point := Group.FPosition;
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorAdd(VectorAdd(Point, VectorScale(Side, Width / 2)), VectorScale(Forward, Height / 2));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorSubtract(Point, VectorScale(Forward, Height));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorSubtract(Point, VectorScale(Side, Width));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
      Point := VectorAdd(Point, VectorScale(Forward, Height));
      if IsPointInFOV(FPosition, Axis, Angle, Point) then
      begin
        Result := Group;
        Exit;
      end;
    end;
  end;
{$ENDIF}
end;
{ @end $7B3490 }

{ @routine $7B372C TXGroup_GetGroupBetweenGroupCoord }
function TXGroup.GetGroupBetweenGroupCoord(const A, B: TAffineVector): TXGroup;
var
  I: Integer;
  C1, C2, C3, C4: TAffineVector;
  X, Y: Single;
  Group: TXGroup;
{$IFDEF FPC}
  Count, Base: Integer;
  List: PPointerObjectList;
{$ENDIF}
begin
  Result := nil;
{$IFDEF FPC}
  Count := FEnemyGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FEnemyGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.GetGroupQuadrangle(C1, C2, C3, C4);
      if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
      begin
        Result := Group;
        Exit;
      end;
      Inc(Base, 4);
    end;
  end;
  Count := FFriendGroups.Count shr 2;
  if Count > 0 then
  begin
    List := FFriendGroups.List;
    Base := 0;
    for I := 0 to Count - 1 do
    begin
      Group := TXGroup(List^[Base]);
      Group.GetGroupQuadrangle(C1, C2, C3, C4);
      if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
         LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
      begin
        Result := Group;
        Exit;
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
  begin
    Group := GetEnemyGroupHandle(I);
    Group.GetGroupQuadrangle(C1, C2, C3, C4);
    if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
    begin
      Result := Group;
      Exit;
    end;
  end;
  for I := 0 to CountOfFriendGroup - 1 do
  begin
    Group := GetFriendGroupHandle(I);
    Group.GetGroupQuadrangle(C1, C2, C3, C4);
    if LineIntersection(A[0], A[2], B[0], B[2], C1[0], C1[2], C2[0], C2[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C2[0], C2[2], C3[0], C3[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C3[0], C3[2], C4[0], C4[2], X, Y) or
       LineIntersection(A[0], A[2], B[0], B[2], C4[0], C4[2], C1[0], C1[2], X, Y) then
    begin
      Result := Group;
      Exit;
    end;
  end;
{$ENDIF}
end;
{ @end $7B372C }

{ @routine $7B3958 TXGroup_CalcCentralDirection }
procedure TXGroup.CalcCentralDirection;
var
  I: Integer;
  Direction: TAffineVector;
{$IFDEF FPC}
  Count: Integer;
  ObjList: PPointerObjectList;
  DirX, DirZ: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  Count := FGameObjects.Count;
  if Count > 0 then
  begin
    ObjList := FGameObjects.List;
    DirX := 0;
    DirZ := 0;
    for I := 0 to Count - 1 do
    begin
      Direction := TXGameObject(ObjList^[I]).GetVirtualDirectionFromTrackPoint;
      DirX := DirX + Direction[0];
      DirZ := DirZ + Direction[2];
    end;
    FDirection[0] := DirX;
    FDirection[1] := 0;
    FDirection[2] := DirZ;
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
  end;
{$ELSE}
  if GetCountGameObjects > 0 then
  begin
    FDirection := NullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      Direction := TXGameObject(FGameObjects.List^[I]).GetVirtualDirectionFromTrackPoint;
      FDirection[0] := FDirection[0] + Direction[0];
      FDirection[2] := FDirection[2] + Direction[2];
    end;
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
  end;
{$ENDIF}
end;
{ @end $7B3958 }

{ @routine $7B39F0 TXGroup_CalcCentralPosition }
procedure TXGroup.CalcCentralPosition;
var
  I: Integer;
{$IFDEF FPC}
  Count: Integer;
  ObjList: PPointerObjectList;
  Obj: TXGameObject;
  PosX, PosZ, InvCount: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  Count := FGameObjects.Count;
  if Count > 0 then
  begin
    ObjList := FGameObjects.List;
    PosX := 0;
    PosZ := 0;
    for I := 0 to Count - 1 do
    begin
      Obj := TXGameObject(ObjList^[I]);
      PosX := PosX + Obj.FPosition.FCoords[0];
      PosZ := PosZ + Obj.FPosition.FCoords[2];
    end;
    InvCount := 1 / Count;
    FPosition[0] := PosX * InvCount;
    FPosition[1] := 0;
    FPosition[2] := PosZ * InvCount;
  end;
{$ELSE}
  if GetCountGameObjects > 0 then
  begin
    FPosition := NullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      FPosition[0] := FPosition[0] + TXGameObject(FGameObjects.List^[I]).FPosition.FCoords[0];
      FPosition[2] := FPosition[2] + TXGameObject(FGameObjects.List^[I]).FPosition.FCoords[2];
    end;
    ScaleVector(FPosition, 1 / GetCountGameObjects);
  end;
{$ENDIF}
end;
{ @end $7B39F0 }

{ @routine $7B3A80 TXGroup_CalcCentralPositionAndDirection }
procedure TXGroup.CalcCentralPositionAndDirection;
var
  I: Integer;
  Direction: TAffineVector;
{$IFDEF FPC}
  Count: Integer;
  ObjList: PPointerObjectList;
  Obj: TXGameObject;
  PosX, PosZ, DirX, DirZ, InvCount: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  Count := FGameObjects.Count;
  if Count > 0 then
  begin
    ObjList := FGameObjects.List;
    PosX := 0;
    PosZ := 0;
    DirX := 0;
    DirZ := 0;
    for I := 0 to Count - 1 do
    begin
      Obj := TXGameObject(ObjList^[I]);
      PosX := PosX + Obj.FPosition.FCoords[0];
      PosZ := PosZ + Obj.FPosition.FCoords[2];
      Direction := Obj.GetVirtualDirectionFromTrackPoint;
      DirX := DirX + Direction[0];
      DirZ := DirZ + Direction[2];
    end;
    InvCount := 1 / Count;
    FPosition[0] := PosX * InvCount;
    FPosition[1] := 0;
    FPosition[2] := PosZ * InvCount;
    FDirection[0] := DirX;
    FDirection[1] := 0;
    FDirection[2] := DirZ;
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
    FPositionUpdateTime := gProject.Time;
  end;
{$ELSE}
  if GetCountGameObjects > 0 then
  begin
    FPosition := NullVector;
    FDirection := NullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      FPosition[0] := FPosition[0] + TXGameObject(FGameObjects.List^[I]).FPosition.FCoords[0];
      FPosition[2] := FPosition[2] + TXGameObject(FGameObjects.List^[I]).FPosition.FCoords[2];
      Direction := TXGameObject(FGameObjects.List^[I]).GetVirtualDirectionFromTrackPoint;
      FDirection[0] := FDirection[0] + Direction[0];
      FDirection[2] := FDirection[2] + Direction[2];
    end;
    ScaleVector(FPosition, 1 / GetCountGameObjects);
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
    FPositionUpdateTime := gProject.Time;
  end;
{$ENDIF}
end;
{ @end $7B3A80 }

{ @routine $7B3C28 TXGroup_FastCalcCentralPosition }
procedure TXGroup.FastCalcCentralPosition;
var
  I, J, Count: Integer;
  MaxDistance: Single;
  Unique: Boolean;
  Points: array[1..3] of TAffineVector;
  Rows, Cols: array[1..4] of Integer;
  Width, Height: Integer;
{$IFDEF FPC}
  CurTime: Double;
  Objs: array[1..4] of TXGameObject;
  Obj: TXGameObject;
  NextI: Integer;
  Dist: Single;
{$ENDIF}

  // @nested $7B3BA8 GetXY
  procedure GetXY(StartRow, StartCol, RowStep, ColStep: Integer; var OutRow, OutCol: Integer); // @addr $7B3BA8
  var
    Row, Col: Integer;
  {$IFDEF FPC}
    GridH, GridW, GridCols: Integer;
    GridCells: TXGridGameObjectMap;
  {$ENDIF}
  begin
    Row := StartRow;
    Col := StartCol;
  {$IFDEF FPC}
    GridH := FGameObjectsGrid.Height;
    GridW := FGameObjectsGrid.Width;
    GridCols := FGameObjectsGrid.Columns;
    GridCells := FGameObjectsGrid.Cells;
    while (Row < GridH) and (Col < GridW) and (Row >= 0) and (Col >= 0) do
    begin
      if (Col < GridCols) and (GridCells[Row, Col] <> nil) then
      begin
        OutRow := Row;
        OutCol := Col;
        Break;
      end;
      Inc(Col, ColStep);
      if Col = -1 then
      begin
        Col := GridW - 1;
        Inc(Row, RowStep);
      end;
      if Col = GridW then
      begin
        Col := 0;
        Inc(Row, RowStep);
      end;
    end;
  {$ELSE}
    while (Row < FGameObjectsGrid.Height) and (Col < FGameObjectsGrid.Width) and
      (Row >= 0) and (Col >= 0) do
    begin
      if FGameObjectsGrid.GetGameObject(Row, Col) <> nil then
      begin
        OutRow := Row;
        OutCol := Col;
        Break;
      end;
      Inc(Col, ColStep);
      if Col = -1 then
      begin
        Col := FGameObjectsGrid.Width - 1;
        Inc(Row, RowStep);
      end;
      if Col = FGameObjectsGrid.Width then
      begin
        Col := 0;
        Inc(Row, RowStep);
      end;
    end;
  {$ENDIF}
  end;

begin
{$IFDEF FPC}
  CurTime := gProject.Time;
  if (FGameObjectsGrid.Count > 0) and (FPositionUpdateTime <> CurTime) then
  begin
    Width := FGameObjectsGrid.Width;
    Height := FGameObjectsGrid.Height;
    SetVector(FPosition, 0, 0, 0);
    if Height > 2 then
    begin
      GetXY(1, 0, 1, 1, Rows[1], Cols[1]);
      GetXY(Height - 2, 0, -1, 1, Rows[2], Cols[2]);
      GetXY(1, Width - 1, 1, -1, Rows[3], Cols[3]);
      GetXY(Height - 2, Width - 1, -1, -1, Rows[4], Cols[4]);
    end
    else
    begin
      GetXY(0, 0, 1, 1, Rows[1], Cols[1]);
      GetXY(Height - 1, 0, -1, 1, Rows[2], Cols[2]);
      GetXY(0, Width - 1, 1, -1, Rows[3], Cols[3]);
      GetXY(Height - 1, Width - 1, -1, -1, Rows[4], Cols[4]);
    end;
    Count := 4;
    I := 1;
    while I <= Count do
    begin
      Unique := True;
      for J := 1 to I - 1 do
        if (Rows[I] = Rows[J]) and (Cols[I] = Cols[J]) then
        begin
          Unique := False;
          Break;
        end;
      if not Unique then
      begin
        for J := I to 3 do
        begin
          Rows[J] := Rows[J + 1];
          Cols[J] := Cols[J + 1];
        end;
        Dec(Count);
        Dec(I);
      end;
      Inc(I);
      if I > Count then
        Break;
    end;
    FPosition := NullVector;
    for I := Count downto 1 do
    begin
      Obj := FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]);
      if Obj = nil then
      begin
        for J := I to Count - 1 do
        begin
          Rows[J] := Rows[J + 1];
          Cols[J] := Cols[J + 1];
          Objs[J] := Objs[J + 1];
        end;
        Dec(Count);
      end
      else
        Objs[I] := Obj;
    end;
    if Count = 3 then
    begin
      for I := 1 to 3 do
        SetVector(Points[I], Objs[I].FPosition.FCoords[0], 0, Objs[I].FPosition.FCoords[2]);
      MaxDistance := 0;
      for I := 1 to 3 do
      begin
        NextI := I + 1;
        if NextI > 3 then NextI := 1;
        Dist := VectorDistance(Points[I], Points[NextI]);
        if Dist > MaxDistance then
        begin
          MaxDistance := Dist;
          FPosition := VectorCombine(Points[I], Points[NextI], 0.5, 0.5);
        end;
      end;
    end
    else if Count > 0 then
    begin
      for I := 1 to Count do
      begin
        FPosition[0] := FPosition[0] + Objs[I].FPosition.FCoords[0];
        FPosition[2] := FPosition[2] + Objs[I].FPosition.FCoords[2];
      end;
      ScaleVector(FPosition, 1 / Count);
    end
    else
    begin
      CalcCentralPositionAndDirection;
      FPositionUpdateTime := CurTime;
      Exit;
    end;
    FDirection := NullVector;
    for I := 1 to Count do
      AddVector(FDirection, Objs[I].GetVirtualDirectionFromTrackPoint);
    FDirection[1] := 0;
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
    FPositionUpdateTime := CurTime;
  end;
{$ELSE}
  if (FGameObjectsGrid.Count > 0) and (FPositionUpdateTime <> gProject.Time) then
  begin
    Width := FGameObjectsGrid.Width;
    Height := FGameObjectsGrid.Height;
    SetVector(FPosition, 0, 0, 0);
    if Height > 2 then
    begin
      GetXY(1, 0, 1, 1, Rows[1], Cols[1]);
      GetXY(Height - 2, 0, -1, 1, Rows[2], Cols[2]);
      GetXY(1, Width - 1, 1, -1, Rows[3], Cols[3]);
      GetXY(Height - 2, Width - 1, -1, -1, Rows[4], Cols[4]);
    end
    else
    begin
      GetXY(0, 0, 1, 1, Rows[1], Cols[1]);
      GetXY(Height - 1, 0, -1, 1, Rows[2], Cols[2]);
      GetXY(0, Width - 1, 1, -1, Rows[3], Cols[3]);
      GetXY(Height - 1, Width - 1, -1, -1, Rows[4], Cols[4]);
    end;
    Count := 4;
    I := 1;
    while I <= Count do
    begin
      Unique := True;
      for J := 1 to I - 1 do
        if (Rows[I] = Rows[J]) and (Cols[I] = Cols[J]) then
          Unique := False;
      if not Unique then
      begin
        for J := I to 3 do
        begin
          Rows[J] := Rows[J + 1];
          Cols[J] := Cols[J + 1];
        end;
        Dec(Count);
        Dec(I);
      end;
      Inc(I);
      if I > Count then
        Break;
    end;
    FPosition := NullVector;
    for I := Count downto 1 do
      if FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]) = nil then
      begin
        for J := I to Count - 1 do
        begin
          Rows[J] := Rows[J + 1];
          Cols[J] := Cols[J + 1];
        end;
        Count := Count - 1;
      end;
    if Count = 3 then
    begin
      for I := 1 to 3 do
        SetVector(Points[I], FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]).FPosition.FCoords[0],
          0, FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]).FPosition.FCoords[2]);
      MaxDistance := 0;
      for I := 1 to 3 do
        if VectorDistance(Points[I], Points[I mod 3 + 1]) > MaxDistance then
        begin
          MaxDistance := VectorDistance(Points[I], Points[I mod 3 + 1]);
          FPosition := VectorCombine(Points[I], Points[I mod 3 + 1], 0.5, 0.5);
        end;
    end
    else if Count > 0 then
    begin
      for I := 1 to Count do
      begin
        FPosition[0] := FPosition[0] + FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]).FPosition.FCoords[0];
        FPosition[2] := FPosition[2] + FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]).FPosition.FCoords[2];
      end;
      ScaleVector(FPosition, 1 / Count);
    end
    else
    begin
      CalcCentralPositionAndDirection;
      FPositionUpdateTime := gProject.Time;
      Exit;
    end;
    FDirection := NullVector;
    for I := 1 to Count do
      AddVector(FDirection, FGameObjectsGrid.GetGameObject(Rows[I], Cols[I]).GetVirtualDirectionFromTrackPoint);
    FDirection[1] := 0;
    if VectorEqualsEpsilon(FDirection, NullVector) then
      FDirection := FTargetDirection
    else
      NormalizeVector(FDirection);
    FPositionUpdateTime := gProject.Time;
  end;
{$ENDIF}
end;
{ @end $7B3C28 }

{ @routine $7B40C4 TXGroup_GetCenterFirstRow }
function TXGroup.GetCenterFirstRow: TAffineVector;
var
  A, B: TAffineVector;
  Left, Right, Forward: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
{$IFDEF FPC}
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(FDirection);
  Result := VectorAdd(FPosition, VectorScale(Forward, HalfY * FMinY));
{$ELSE}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := 0;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  A := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Left, HalfX * FMinX));
  B := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Right, HalfX * FMinX));
  Result := VectorLerp(A, B, 0.5);
{$ENDIF}
end;
{ @end $7B40C4 }

{ @routine $7B4218 TXGroup_GetCenterLastRow }
function TXGroup.GetCenterLastRow: TAffineVector;
var
  A, B: TAffineVector;
  Left, Right, Forward: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
{$IFDEF FPC}
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(FDirection);
  Result := VectorSubtract(FPosition, VectorScale(Forward, HalfY * FMinY));
{$ELSE}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := 0;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  A := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Right, HalfX * FMinX));
  B := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Left, HalfX * FMinX));
  Result := VectorLerp(A, B, 0.5);
{$ENDIF}
end;
{ @end $7B4218 }

{ @routine $7B436C TXGroup_GetCenterFirstCol }
function TXGroup.GetCenterFirstCol: TAffineVector;
var
  A, B, Left, Right, Forward: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
{$IFDEF FPC}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  HalfX := (MinX + MaxX) / 2;
  Forward := VectorNormalize(FDirection);
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  Result := VectorAdd(FPosition, VectorScale(Right, HalfX * FMinX));
{$ELSE}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := 0;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  Result := VectorAdd(FPosition, VectorScale(Right, HalfX * FMinX));
{$ENDIF}
end;
{ @end $7B436C }

{ @routine $7B4414 TXGroup_GetCenterLastCol }
function TXGroup.GetCenterLastCol: TAffineVector;
var
  A, B, Left, Right, Forward: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
{$IFDEF FPC}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  HalfX := (MinX + MaxX) / 2;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Result := VectorAdd(FPosition, VectorScale(Left, HalfX * FMinX));
{$ELSE}
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := 0;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  Result := VectorAdd(FPosition, VectorScale(Left, HalfX * FMinX));
{$ENDIF}
end;
{ @end $7B4414 }

{ @routine $7B44BC TXGroup_GetDirectPathToGroup }
function TXGroup.GetDirectPathToGroup(Other: TXGroup): Boolean;
var
  Start, Finish: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Start := FPosition;
  Finish := Other.FPosition;
  if CheckLine(Start, Finish, 1) then Result := True else Result := False;
end;
{ @end $7B44BC }

{ @routine $7B4520 TXGroup_GetTurnPosition }
function TXGroup.GetTurnPosition(Direction: TAffineVector; Speed, Time: Single): TAffineVector;
var
  Start: TAffineVector;
begin
  FastCalcCentralPosition;
  Start := FPosition;
  Result := TestLine(Start, Direction, Speed * Time, 1);
end;
{ @end $7B4520 }

{ @routine $7B4578 TXGroup_TurnToGroup }
procedure TXGroup.TurnToGroup(Other: TXGroup);
var
  Delta: TAffineVector;
begin
  if Other <> nil then
  begin
    FastCalcCentralPosition;
    Other.FastCalcCentralPosition;
    Delta := VectorSubtract(Other.FPosition, FPosition);
    FTargetDirection := VectorNormalize(Delta);
    ApplyExt;
  end;
end;
{ @end $7B4578 }

{ @routine $7B45D0 TXGroup_GetAngleViaDirection }
function TXGroup.GetAngleViaDirection: Single;
begin
  Result := ArcCos(VectorAngleCosine(cMainDirection, FTargetDirection));
  if VectorCrossProduct(cMainDirection, FTargetDirection)[1] < 0 then Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;
{ @end $7B45D0 }

{ @routine $7B4644 TXGroup_GetInvertAngleViaDirection }
function TXGroup.GetInvertAngleViaDirection: Single;
var
  Reversed: TAffineVector;
begin
  Reversed := VectorNegate(FTargetDirection);
  Result := ArcCos(VectorAngleCosine(cMainDirection, Reversed));
  if VectorCrossProduct(cMainDirection, Reversed)[1] < 0 then Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;
{ @end $7B4644 }

{ @routine $7B46C8 TXGroup_GetComeToGroupNoTest }
function TXGroup.GetComeToGroupNoTest(Other: TXGroup; Distance: Single): TAffineVector;
var
  Direction: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Direction := VectorInvDirection(FPosition, Other.FPosition);
  Direction := VectorScale(Direction, Distance);
  Result := VectorAdd(Other.FPosition, Direction);
end;
{ @end $7B46C8 }

{ @routine $7B472C TXGroup_GetComeToGroup }
function TXGroup.GetComeToGroup(Other: TXGroup; Distance: Single): TAffineVector;
var
  Direction, Start: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Direction := VectorInvDirection(FPosition, Other.FPosition);
  Start := Other.FPosition;
  Result := TestLine(Start, Direction, Distance, 1);
end;
{ @end $7B472C }

{ @routine $7B4788 TXGroup_GetEvadeFromGroup }
function TXGroup.GetEvadeFromGroup(Other: TXGroup; Distance: Single): TAffineVector;
var
  Direction, Start: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Direction := VectorSubtract(Other.FPosition, FPosition);
  Direction := VectorNegate(VectorNormalize(Direction));
  Start := FPosition;
  Result := TestLine(Start, Direction, Distance, 1);
end;
{ @end $7B4788 }

{ @routine $7B480C TXGroup_GetAngleToGroup }
function TXGroup.GetAngleToGroup(Other: TXGroup): Single;
var
  Direction: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Direction := VectorSubtract(Other.FPosition, FPosition);
  Direction := VectorNormalize(Direction);
  Result := ArcCos(VectorAngleCosine(cMainDirection, Direction));
  if VectorCrossProduct(cMainDirection, Direction)[1] < 0 then
    Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;
{ @end $7B480C }

{ @routine $7B48C8 TXGroup_GetAngleViaCentralDirection }
function TXGroup.GetAngleViaCentralDirection: Single;
begin
  Result := ArcCos(VectorAngleCosine(cMainDirection, FDirection));
  if VectorCrossProduct(cMainDirection, FDirection)[1] < 0 then Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;
{ @end $7B48C8 }

function TXGroup.GetInvertAngleViaCentralDirection: Single;
var
  Reversed: TAffineVector;
begin
  Reversed := VectorNegate(FDirection);
  Result := ArcCos(VectorAngleCosine(cMainDirection, Reversed));
  if VectorCrossProduct(cMainDirection, Reversed)[1] < 0 then Result := 2 * Pi - Result;
  Result := RadToDeg(Result);
end;

{ @routine $7B493C TXGroup_GetInFrontOfGroup }
function TXGroup.GetInFrontOfGroup(Other: TXGroup): Boolean;
var
  Left, Right, Forward, Position, FrontLeft, FrontRight, Cross: TAffineVector;
  Corners: array[0..3] of TAffineVector;
  HalfX, HalfY, CrossSign: Single;
  MinX, MaxX, MinY, MaxY, I: Integer;
  Crossed: Boolean;
{$IFDEF FPC}
  FwdVec, LeftVec, RightVec, FrontPos, BackPos: TAffineVector;
{$ENDIF}
begin
  Result := False;
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
{$IFDEF FPC}
  FwdVec := VectorScale(Forward, (HalfY + 1) * FMinY);
  LeftVec := VectorScale(Left, (HalfX + 1) * FMinX);
  RightVec := VectorScale(Right, (HalfX + 1) * FMinX);
  FrontPos := VectorAdd(FPosition, FwdVec);
  BackPos := VectorSubtract(FPosition, FwdVec);
  Corners[0] := VectorAdd(FrontPos, LeftVec);
  Corners[1] := VectorAdd(FrontPos, RightVec);
  Corners[2] := VectorAdd(BackPos, LeftVec);
  Corners[3] := VectorAdd(BackPos, RightVec);
{$ELSE}
  Corners[0] := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, (HalfY + 1) * FMinY)), VectorScale(Left, (HalfX + 1) * FMinX));
  Corners[1] := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, (HalfY + 1) * FMinY)), VectorScale(Right, (HalfX + 1) * FMinX));
  Corners[2] := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, (HalfY + 1) * FMinY)), VectorScale(Left, (HalfX + 1) * FMinX));
  Corners[3] := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, (HalfY + 1) * FMinY)), VectorScale(Right, (HalfX + 1) * FMinX));
{$ENDIF}
  MinX := Other.FGameObjectsGrid.MinX;
  MaxX := Other.FGameObjectsGrid.MaxX;
  MinY := Other.FGameObjectsGrid.MinY;
  MaxY := Other.FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Forward := VectorNormalize(Other.FDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
{$IFDEF FPC}
  FrontPos := VectorAdd(Other.FPosition, VectorScale(Forward, (HalfY + 1) * Other.FMinY));
  FrontLeft := VectorAdd(FrontPos, VectorScale(Left, (HalfX + 1) * Other.FMinX));
  FrontRight := VectorAdd(FrontPos, VectorScale(Right, (HalfX + 1) * Other.FMinX));
{$ELSE}
  FrontLeft := VectorAdd(VectorAdd(Other.FPosition,
    VectorScale(Forward, (HalfY + 1) * Other.FMinY)), VectorScale(Left, (HalfX + 1) * Other.FMinX));
  FrontRight := VectorAdd(VectorAdd(Other.FPosition,
    VectorScale(Forward, (HalfY + 1) * Other.FMinY)), VectorScale(Right, (HalfX + 1) * Other.FMinX));
{$ENDIF}
  Cross := VectorCrossProduct(VectorSubtract(FrontLeft, Corners[0]), Forward);
  CrossSign := Cross[1];
  Crossed := False;
  for I := 0 to 3 do
  begin
    Cross := VectorCrossProduct(VectorSubtract(FrontLeft, Corners[I]), Forward);
    if Cross[1] * CrossSign < 0 then
    begin
      Crossed := True;
      Break;
    end;
    Cross := VectorCrossProduct(VectorSubtract(FrontRight, Corners[I]), Forward);
    if Cross[1] * CrossSign < 0 then
    begin
      Crossed := True;
      Break;
    end;
  end;
  if Crossed then
    for I := 0 to 3 do
      if VectorDotProduct(VectorSubtract(Corners[I], FrontLeft), Forward) > 0 then
      begin
        Result := True;
        Break;
      end;
end;
{ @end $7B493C }

{ @routine $7B4F2C TXGroup_GetStretchBrushRows }
function TXGroup.GetStretchBrushRows: Integer;
begin
  Result := GameObjectsGrid.CalcRows(FStretchBrushGroupCols);
end;
{ @end $7B4F2C }

{ @routine $7B4F3C TXGroup_GetStretchBrushVDir }
function TXGroup.GetStretchBrushVDir: TAffineVector;
begin
  Result := VectorRotateAroundY(FStretchBrushGroupTargetDirection, -Pi / 2);
end;
{ @end $7B4F3C }

{ @routine $7B4F58 TXGroup_GetLastTrackPositionOrGrPosition }
function TXGroup.GetLastTrackPositionOrGrPosition(IncludeTrack: Boolean): TAffineVector;
var
  Count: Integer;
begin
  if IncludeTrack then
  begin
    Count := GetTrackPositionsCount;
    if Count > 0 then GetTrackPositionByIndex(Count - 1, Result)
    else Result := FTargetPosition;
  end
  else Result := FTargetPosition;
end;
{ @end $7B4F58 }

{ @routine $7B4FA4 TXGroup_GetLastTrackPositionOrCenterFirstRow }
function TXGroup.GetLastTrackPositionOrCenterFirstRow(IncludeTrack: Boolean): TAffineVector;
var
  Count: Integer;
begin
  if IncludeTrack then
  begin
    Count := GetTrackPositionsCount;
    if Count > 0 then GetTrackPositionByIndex(Count - 1, Result)
    else Result := FTargetPosition;
  end
  else Result := GetCenterFirstRow;
end;
{ @end $7B4FA4 }

{ @routine $7B4FE8 TXGroup_GetLastTrackDirectionOrGrDirection }
function TXGroup.GetLastTrackDirectionOrGrDirection(IncludeTrack: Boolean): TAffineVector;
var
  Count: Integer;
  Angle: Single;
begin
  if IncludeTrack then
  begin
    Count := GetTrackPositionsCount;
    if Count > 0 then
    begin
      GetTrackAngleByIndex(Count - 1, Angle);
      Result := AngleToDirection(Angle + 180);
    end
    else Result := FTargetDirection;
  end
  else Result := FTargetDirection;
end;
{ @end $7B4FE8 }

{ @routine $7B5050 TXGroup_GetLastTrackDirectionOrCentralDirection }
function TXGroup.GetLastTrackDirectionOrCentralDirection(IncludeTrack: Boolean): TAffineVector;
var
  Count: Integer;
  Angle: Single;
begin
  if IncludeTrack then
  begin
    Count := GetTrackPositionsCount;
    if Count > 0 then
    begin
      GetTrackAngleByIndex(Count - 1, Angle);
      Result := AngleToDirection(Angle + 180);
    end
    else Result := FDirection;
  end
  else Result := FDirection;
end;
{ @end $7B5050 }

{ @routine $7B50B8 TXGroup_ApplyStretchBrush }
procedure TXGroup.ApplyStretchBrush;
var
  CurrentProject: TXProject;
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  MoveData: TXTrackPoint;
{$ENDIF}
begin
  FStateTargetPosition.AsAffineVector := FStretchBrushGroupTargetPosition;
  FSTArrowAngle := FStretchBrushGroupTargetAngle;
  CurrentProject := gProject;
  if not CurrentProject.FRecordManager.ActionRecordGroupStretchBrush(Self) then Exit;
{$IFDEF FPC}
  ObjList := FGameObjects.List;
  if FStretchBrushGroupWallMode then
    for I := 0 to FGameObjects.Count - 1 do
    begin
      MoveData := TXGameObject(ObjList^[I]).FMoveData;
      MoveData.SetWantWallCell(MoveData.FTargetWallCell);
    end
  else
    for I := 0 to FGameObjects.Count - 1 do
      TXGameObject(ObjList^[I]).FMoveData.SetWantWallCell(nil);
{$ELSE}
  if FStretchBrushGroupWallMode then
    for I := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.List^[I]).FMoveData.SetWantWallCell(
        TXGameObject(FGameObjects.List^[I]).FMoveData.FTargetWallCell)
  else
    for I := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.List^[I]).FMoveData.SetWantWallCell(nil);
{$ENDIF}
  FGameObjectsGrid.SetGridColsChanged(FStretchBrushGroupCols);
  FGameObjectsGrid.Rebuild;
end;
{ @end $7B50B8 }

{ @routine $7B516C TXGroup_AddNewAction }
function TXGroup.AddNewAction: TXStateMachineStack;
begin
  Result := TXStateMachineStack.Create;
  FActions.Push(Result);
end;
{ @end $7B516C }

{ @routine $7B5190 TXGroup_ActionsCount }
function TXGroup.ActionsCount: Integer;
begin
  Result := FActions.Count;
end;
{ @end $7B5190 }

{ @routine $7B519C TXGroup_ActionByIndex }
function TXGroup.ActionByIndex(Index: Integer): TXStateMachineStack;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FActions.Count) then
    Result := TXStateMachineStack(FActions.List^[Index])
  else
    Result := nil;
{$ELSE}
  if Cardinal(Index) < FActions.Count then
    Result := TXStateMachineStack(FActions.Get(Index))
  else
    Result := nil;
{$ENDIF}
end;
{ @end $7B519C }

{ @routine $7B51D8 TXGroup_DeleteActionByIndex }
procedure TXGroup.DeleteActionByIndex(Aaction: Integer);
begin
  if Cardinal(Aaction) < FActions.Count then FActions.DeleteAndFree(Aaction);
end;
{ @end $7B51D8 }

{ @routine $7B5210 TXGroup_ClearActions }
procedure TXGroup.ClearActions;
begin
  FActions.Clean;
end;
{ @end $7B5210 }

{ @routine $7B521C TXGroup_AddTrackPosition }
procedure TXGroup.AddTrackPosition;
var
  Point: TVector;
  CurrentProject: TXProject;
begin
  CurrentProject := gProject;
  if CurrentProject.FRecordManager.ActionRecordGroupAddTrack(Self) then
  begin
    Point[0] := FStretchBrushGroupTargetPosition[0];
    Point[1] := FStretchBrushGroupTargetPosition[2];
    Point[2] := FStretchBrushGroupTargetAngle;
    Point[3] := FStretchBrushGroupCols;
    FTrackPositions.Add(Point);
  end;
end;
{ @end $7B521C }

{ @routine $7B5274 TXGroup_ClearTrackPositions }
procedure TXGroup.ClearTrackPositions;
var
  CurrentProject: TXProject;
begin
  CurrentProject := gProject;
  if CurrentProject.FRecordManager.ActionRecordGroupClearTrack(Self) then
    FTrackPositions.Clear;
end;
{ @end $7B5274 }

{ @routine $7B529C TXGroup_DeleteTrackPositions }
procedure TXGroup.DeleteTrackPositions(Aindex: Integer);
var
  CurrentProject: TXProject;
begin
  CurrentProject := gProject;
  if CurrentProject.FRecordManager.ActionRecordGroupDeleteTrack(Self, Aindex) then
    if Cardinal(Aindex) < FTrackPositions.Count then
      FTrackPositions.Delete(Aindex);
end;
{ @end $7B529C }

{ @routine $7B52EC TXGroup_GetTrackPositionByIndex }
function TXGroup.GetTrackPositionByIndex(Index: Integer; var Position: TAffineVector): Boolean;
var
  Point: TVector;
begin
  Result := Cardinal(Index) < FTrackPositions.Count;
  if Result then
  begin
    Point := FTrackPositions.Get(Index);
    Position[0] := Point[0];
    Position[1] := 0;
    Position[2] := Point[1];
  end
  else Position := NullVector;
end;
{ @end $7B52EC }

{ @routine $7B5364 TXGroup_GetTrackAngleByIndex }
function TXGroup.GetTrackAngleByIndex(aindex: Integer; var aangle: Single): Boolean;
var
  Point: TVector;
begin
  Result := Cardinal(aindex) < FTrackPositions.Count;
  if Result then
  begin
    Point := FTrackPositions.Get(aindex);
    aangle := Point[2];
  end
  else aangle := 0;
end;
{ @end $7B5364 }

{ @routine $7B53C0 TXGroup_GetTrackColsByIndex }
function TXGroup.GetTrackColsByIndex(aindex: Integer; var acols: Integer): Boolean;
var
  Point: TVector;
begin
  Result := Cardinal(aindex) < FTrackPositions.Count;
  if Result then
  begin
    Point := FTrackPositions.Get(aindex);
    acols := OSWGeometry.Round(Point[3]);
  end
  else acols := 0;
end;
{ @end $7B53C0 }

{ @routine $7B5424 TXGroup_GetTrackPositionsCount }
function TXGroup.GetTrackPositionsCount: Integer;
begin
  Result := FTrackPositions.Count;
end;
{ @end $7B5424 }

{ @routine $7B5430 TXGroup_SetDesignTime }
procedure TXGroup.SetDesignTime(Designtime: Boolean);
begin
  FDesignTime := Designtime;
end;
{ @end $7B5430 }

{ @routine $7B5434 TXGroup_TestLine }
function TXGroup.TestLine(const Start, Direction: TAffineVector; Distance, Step: Single): TAffineVector;
var
  I: Integer;
  A, B, Point: TAffineVector;
  Cell, Previous: TCellPoint;
  Count: Integer;
{$IFDEF FPC}
  NormDir: TAffineVector;
  World: TXWorld;
{$ENDIF}
begin
{$IFDEF FPC}
  NormDir := VectorNormalize(Direction);
  A := VectorAdd(Start, VectorScale(NormDir, Step / 10));
  B := VectorAdd(A, VectorScale(NormDir, Distance));
  Count := OSWGeometry.Round(VectorDistance2D(A, B) / Step);
  Result := Start;
  World := TXWorld(FCollisionInterface.World);
  if Count <> 0 then
  begin
    Previous.X := -1;
    Previous.Y := -1;
    for I := 0 to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := World.PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
          Break;
        Previous := Cell;
      end;
      Result := Point;
    end;
  end
  else
  begin
    Point := VectorLerp(A, B, 0.5);
    Cell := World.PositionToWorld(Point);
    if FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
      Result := Point;
  end;
{$ELSE}
  A := VectorAdd(Start, VectorScale(VectorNormalize(Direction), Step / 10));
  B := VectorAdd(A, VectorScale(VectorNormalize(Direction), Distance));
  Count := OSWGeometry.Round(VectorDistance2D(A, B) / Step);
  Result := Start;
  if Count <> 0 then
  begin
    Previous.X := -1;
    Previous.Y := -1;
    for I := 0 to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := TXWorld(FCollisionInterface.World).PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
          Break;
        Previous := Cell;
      end;
      Result := Point;
    end;
  end
  else
  begin
    Point := VectorLerp(A, B, 0.5);
    Cell := TXWorld(FCollisionInterface.World).PositionToWorld(Point);
    if FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
      Result := Point;
  end;
{$ENDIF}
end;
{ @end $7B5434 }

{ @routine $7B55D0 TXGroup_CheckLine }
function TXGroup.CheckLine(const Start, Finish: TAffineVector; Step: Single): Boolean;
var
  I, Count, LastX, LastY: Integer;
  World: TXWorld;
  OffsetX, OffsetY: Integer;
  Comparison: TXCollisionTestPriorityOption;
  PriorityLimit: Integer;
  Point, A, B: TAffineVector;
  Cells: TXWorldCells;
  Cell: TXCell;
  Items: PPointerObjectList;
  X, Y, ItemIndex: Integer;
{$IFDEF FPC}
  NormDir: TAffineVector;
  WorldWidth, WorldHeight: Integer;
  ItemPtr: TObject;
{$ENDIF}
begin
  Result := False;
  if VectorEqualsEpsilon(Finish, Start) then
  begin
    // The native equal-endpoint branch uses the two offsets before assigning them.
    X := OSWGeometry.Floor(2 * Start[0]) + OffsetX;
    Y := OSWGeometry.Floor(2 * Start[2]) + OffsetY;
    Result := FCollisionInterface.TestPriorityWithWorld(X, Y);
    Exit;
  end;
{$IFDEF FPC}
  NormDir := VectorInvDirection(Finish, Start);
  A := VectorAdd(Start, VectorScale(NormDir, Step / 10));
  B := VectorAdd(Finish, VectorScale(VectorNegate(NormDir), Step / 10));
{$ELSE}
  A := VectorAdd(Start, VectorScale(VectorInvDirection(Finish, Start), Step / 10));
  B := VectorAdd(Finish, VectorScale(VectorInvDirection(Start, Finish), Step / 10));
{$ENDIF}
  Count := OSWGeometry.Round(VectorDistance2D(A, B) / Step);
  World := TXWorld(FCollisionInterface.World);
{$IFDEF FPC}
  WorldWidth := World.Width;
  WorldHeight := World.Height;
  OffsetX := WorldWidth div 2;
  OffsetY := WorldHeight div 2;
{$ELSE}
  OffsetX := World.Width div 2;
  OffsetY := World.Height div 2;
{$ENDIF}
  Comparison := FCollisionInterface.PriorityComparison;
  PriorityLimit := FCollisionInterface.Priority;
  Cells := World.Cells;
  if Count <> 0 then
  begin
    LastX := -1;
    LastY := -1;
    for I := 0 to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      X := OSWGeometry.Floor(2 * Point[0]) + OffsetX;
      if (X < 0) or (X >= {$IFDEF FPC}WorldWidth{$ELSE}World.Width{$ENDIF}) then
      begin
        Result := False;
        Break;
      end;
      Y := OSWGeometry.Floor(2 * Point[2]) + OffsetY;
      if (Y < 0) or (Y >= {$IFDEF FPC}WorldHeight{$ELSE}World.Height{$ENDIF}) then
      begin
        Result := False;
        Break;
      end;
      if (X = LastX) and (Y = LastY) then Continue;
      Cell := Cells[Y, X];
      if Cell.Priority <> 1 then
      begin
        case Comparison of
          ctpoLess: if Cell.Priority <= PriorityLimit then Exit;
          ctpoLequal: if Cell.Priority < PriorityLimit then Exit;
          ctpoEqual: if Cell.Priority <> PriorityLimit then Exit;
          ctpoGequal: if Cell.Priority > PriorityLimit then Exit;
          ctpoGreater: if Cell.Priority >= PriorityLimit then Exit;
          ctpoNotEqual: if Cell.Priority = PriorityLimit then Exit;
        end;
        Items := Cell.List;
      {$IFDEF FPC}
        for ItemIndex := Cell.Count - 1 downto 0 do
        begin
          ItemPtr := TObject(Items^[ItemIndex]);
          if ItemPtr <> Self then
            case Comparison of
              ctpoLess: if TXCollisionInterface(ItemPtr).Priority <= PriorityLimit then Exit;
              ctpoLequal: if TXCollisionInterface(ItemPtr).Priority < PriorityLimit then Exit;
              ctpoEqual: if TXCollisionInterface(ItemPtr).Priority <> PriorityLimit then Exit;
              ctpoGequal: if TXCollisionInterface(ItemPtr).Priority > PriorityLimit then Exit;
              ctpoGreater: if TXCollisionInterface(ItemPtr).Priority >= PriorityLimit then Exit;
              ctpoNotEqual: if TXCollisionInterface(ItemPtr).Priority = PriorityLimit then Exit;
            end;
        end;
      {$ELSE}
        for ItemIndex := Cell.Count - 1 downto 0 do
          if TObject(Items^[ItemIndex]) <> Self then
            case Comparison of
              ctpoLess: if TXCollisionInterface(Items^[ItemIndex]).Priority <= PriorityLimit then Exit;
              ctpoLequal: if TXCollisionInterface(Items^[ItemIndex]).Priority < PriorityLimit then Exit;
              ctpoEqual: if TXCollisionInterface(Items^[ItemIndex]).Priority <> PriorityLimit then Exit;
              ctpoGequal: if TXCollisionInterface(Items^[ItemIndex]).Priority > PriorityLimit then Exit;
              ctpoGreater: if TXCollisionInterface(Items^[ItemIndex]).Priority >= PriorityLimit then Exit;
              ctpoNotEqual: if TXCollisionInterface(Items^[ItemIndex]).Priority = PriorityLimit then Exit;
            end;
      {$ENDIF}
      end;
      LastX := X;
      LastY := Y;
    end;
    Result := True;
  end
  else
  begin
    Point := VectorLerp(A, B, 0.5);
    X := OSWGeometry.Floor(2 * Point[0]) + OffsetX;
    Y := OSWGeometry.Floor(2 * Point[2]) + OffsetY;
    Result := FCollisionInterface.TestPriorityWithWorld(X, Y);
  end;
end;
{ @end $7B55D0 }

{ @routine $7B59C0 TXGroup_CheckLinePriority }
function TXGroup.CheckLinePriority(const Start, Finish: TAffineVector; Priority: Integer; Step: Single): Boolean;
var
  OldPriority: Integer;
begin
  OldPriority := FCollisionInterface.Priority;
  FCollisionInterface.Priority := Priority;
  Result := CheckLine(Start, Finish, Step);
  FCollisionInterface.Priority := OldPriority;
end;
{ @end $7B59C0 }

{ @routine $7B59F8 TXGroup_TraceLine }
function TXGroup.TraceLine(const Start, Finish: TAffineVector; var Point: TAffineVector; Step: Single): Boolean;
var
  I, FirstBlocked, Count: Integer;
  Cell, Previous: TCellPoint;
  A, B: TAffineVector;
{$IFDEF FPC}
  NormDir: TAffineVector;
  World: TXWorld;
{$ENDIF}
begin
  Result := True;
{$IFDEF FPC}
  World := TXWorld(FCollisionInterface.World);
  if VectorEqualsEpsilon(Finish, Start) then
  begin
    Cell := World.PositionToWorld(Start);
    Result := FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y);
    Point := Finish;
    Exit;
  end;
  NormDir := VectorInvDirection(Finish, Start);
  A := VectorAdd(Start, VectorScale(NormDir, Step / 10));
  B := VectorAdd(Finish, VectorScale(VectorNegate(NormDir), Step / 10));
  Count := OSWGeometry.Round(VectorDistance2D(A, B) / Step);
  if Count <> 0 then
  begin
    Previous.X := -1;
    Previous.Y := -1;
    FirstBlocked := 0;
    for I := 0 to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := World.PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
        begin
          Result := False;
          Break;
        end;
        Previous := Cell;
      end;
      FirstBlocked := FirstBlocked + 1;
    end;
    Previous.X := -1;
    Previous.Y := -1;
    for I := FirstBlocked to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := World.PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
        begin
          Result := True;
          Break;
        end;
        Previous := Cell;
      end;
      FirstBlocked := FirstBlocked + 1;
    end;
  end
  else
  begin
    Cell := World.PositionToWorld(VectorLerp(A, B, 0.5));
    if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
    begin
      Result := False;
      Point := VectorLerp(A, B, 0.5);
    end;
  end;
{$ELSE}
  if VectorEqualsEpsilon(Finish, Start) then
  begin
    Cell := TXWorld(FCollisionInterface.World).PositionToWorld(Start);
    Result := FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y);
    Point := Finish;
    Exit;
  end;
  A := VectorAdd(Start, VectorScale(VectorInvDirection(Finish, Start), Step / 10));
  B := VectorAdd(Finish, VectorScale(VectorInvDirection(Start, Finish), Step / 10));
  Count := OSWGeometry.Round(VectorDistance2D(A, B) / Step);
  if Count <> 0 then
  begin
    Previous.X := -1;
    Previous.Y := -1;
    FirstBlocked := 0;
    for I := 0 to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := TXWorld(FCollisionInterface.World).PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
        begin
          Result := False;
          Break;
        end;
        Previous := Cell;
      end;
      FirstBlocked := FirstBlocked + 1;
    end;
    Previous.X := -1;
    Previous.Y := -1;
    for I := FirstBlocked to Count do
    begin
      Point := VectorLerp(A, B, I / Count);
      Cell := TXWorld(FCollisionInterface.World).PositionToWorld(Point);
      if (Previous.X <> Cell.X) or (Previous.Y <> Cell.Y) then
      begin
        if FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
        begin
          Result := True;
          Break;
        end;
        Previous := Cell;
      end;
      FirstBlocked := FirstBlocked + 1;
    end;
  end
  else
  begin
    Cell := TXWorld(FCollisionInterface.World).PositionToWorld(VectorLerp(A, B, 0.5));
    if not FCollisionInterface.TestPriorityWithWorld(Cell.X, Cell.Y) then
    begin
      Result := False;
      Point := VectorLerp(A, B, 0.5);
    end;
  end;
{$ENDIF}
end;
{ @end $7B59F8 }

{ @routine $7B5D74 TXGroup_CheckLineSoft }
function TXGroup.CheckLineSoft(const Start, Finish: TAffineVector; var Point: TAffineVector): TXCollisionTestState;
var
  Cell, PreviousCell, BlockCell: TCellPoint;
  Distance: Single;
  Direction, Last, Next: TAffineVector;
  P1, P2, P3, Corner1, Corner2, Corner3, BlockCorner1, BlockCorner2, BlockCorner3: XMath.TVector2f;
  Current, Center, Step: TAffineVector;
  Coordinate, DistanceSquared: Single;
  HitFirst: Boolean;
  BlockSize: Integer;
  SignX, SignZ: Single;
  Width, Height: Integer;
  World: TXWorld;

  // @nested $7B5CB0 MySign
  function MySign(Value: Single): Single; // @addr $7B5CB0
  begin
    if Value < 0 then
      Result := -1
    else
      Result := 1;
  end;

  // @nested $7B5CE0 TestWithWorld
  function TestWithWorld(X, Y: Integer): Boolean; // @addr $7B5CE0
  begin
    Result := FCollisionInterface.TestPriorityWithWorld(X, Y);
    if not Result then
      Result := (FCollisionInterface.TestPriorityWithWorld(X + 1, Y) or FCollisionInterface.TestPriorityWithWorld(X - 1, Y)) and
        (FCollisionInterface.TestPriorityWithWorld(X, Y + 1) or FCollisionInterface.TestPriorityWithWorld(X, Y - 1));
  end;

begin
  World := TXWorld(FCollisionInterface.World);
  Width := World.Width;
  Height := World.Height;
  Direction := VectorSubtract(Finish, Start);
  Direction[1] := 0;
  Distance := VectorLength(Direction);
  if Distance < XMath.Epsilon then
  begin
    Point := Start;
    Cell := World.PositionToWorld(Point);
    if (Cell.Y >= Height) or (Cell.Y < 0) or (Cell.X >= Width) or (Cell.X < 0) then
      Result := ctsEndWorld
    else if not TestWithWorld(Cell.X, Cell.Y) then
      Result := ctsCollided
    else
      Result := ctsNone;
    Exit;
  end;
  ScaleVector(Direction, 1 / Distance);
  Current := Start;
  Last := Start;
  Step := VectorScale(Direction, 0.05);
  SignX := MySign(Direction[0]);
  SignZ := MySign(Direction[2]);
  Corner1[0] := -SignX * (1 / 4);
  Corner1[1] := (1 / 4) * SignZ;
  Corner2[0] := (1 / 4) * SignX;
  Corner2[1] := (1 / 4) * SignZ;
  Corner3[0] := (1 / 4) * SignX;
  Corner3[1] := -SignZ * (1 / 4);
  BlockSize := World.BlockSize;
  BlockCorner1 := Corner1;
  BlockCorner2 := Corner2;
  BlockCorner3 := Corner3;
  ScaleVector2f(BlockCorner1, BlockSize);
  ScaleVector2f(BlockCorner2, BlockSize);
  ScaleVector2f(BlockCorner3, BlockSize);
  DistanceSquared := Distance * Distance;
{$IFNDEF FPC}
  if VectorDistance2D(Start, Finish) < XMath.Epsilon then
  begin
    Point := Start;
    Cell := World.PositionToWorld(Point);
    if (Cell.Y >= Height) or (Cell.Y < 0) or (Cell.X >= Width) or (Cell.X < 0) then
      Result := ctsEndWorld
    else if not TestWithWorld(Cell.X, Cell.Y) then
      Result := ctsCollided
    else
      Result := ctsNone;
    Exit;
  end;
{$ENDIF}
  while True do
  begin
    if VectorDistance2XZ(Last, Start) >= DistanceSquared then
    begin
      Point := Finish;
      Break;
    end;
    Point := Current;
    Coordinate := 2 * Current[0];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < XMath.Epsilon then
      if Direction[0] < 0 then
        Point[0] := Point[0] - 0.05
      else
        Point[0] := Point[0] + 0.05;
    Coordinate := 2 * Current[2];
    if Abs(OSWGeometry.Round(Coordinate) - Coordinate) < XMath.Epsilon then
      if Direction[2] < 0 then
        Point[2] := Point[2] - 0.05
      else
        Point[2] := Point[2] + 0.05;
    Cell := World.PositionToWorld(Point);
    if (Cell.Y >= Height) or (Cell.Y < 0) or (Cell.X >= Width) or (Cell.X < 0) then
    begin
      Result := ctsEndWorld;
      Point := Last;
      Exit;
    end;
    if not TestWithWorld(Cell.X, Cell.Y) then
    begin
      Result := ctsCollided;
      Point := Last;
      Exit;
    end;
    if not World.GetCollisionInPathCellChanged(Cell.Y, Cell.X) then
    begin
      BlockCell.X := BlockSize * (Cell.X div BlockSize) + BlockSize div 2;
      BlockCell.Y := BlockSize * (Cell.Y div BlockSize) + BlockSize div 2;
      Center := World.WorldToPosition(BlockCell);
      Center[0] := Center[0] - (1 / 4);
      Center[2] := Center[2] - (1 / 4);
      P1[0] := Center[0] + BlockCorner1[0];
      P1[1] := Center[2] + BlockCorner1[1];
      P2[0] := Center[0] + BlockCorner2[0];
      P2[1] := Center[2] + BlockCorner2[1];
      P3[0] := Center[0] + BlockCorner3[0];
      P3[1] := Center[2] + BlockCorner3[1];
    end
    else
    begin
      Center := World.WorldToPosition(Cell);
      P1[0] := Center[0] + Corner1[0];
      P1[1] := Center[2] + Corner1[1];
      P2[0] := Center[0] + Corner2[0];
      P2[1] := Center[2] + Corner2[1];
      P3[0] := Center[0] + Corner3[0];
      P3[1] := Center[2] + Corner3[1];
    end;
    HitFirst := LightInfiniteLineIntersection(P1[0], P1[1], P2[0], P2[1], Start[0], Start[2], Finish[0], Finish[2], Last[0], Last[2]);
    if LightInfiniteLineIntersection(P2[0], P2[1], P3[0], P3[1], Start[0], Start[2], Finish[0], Finish[2], Point[0], Point[2]) then
    begin
      if not HitFirst or (VectorDistance2XZ(Point, Start) < VectorDistance2XZ(Last, Start)) then
        Last := Point;
    end
    else if not HitFirst then
      Last := Current;
    if VectorDistance2XZ(Last, Start) >= DistanceSquared then
    begin
      Point := Finish;
      Break;
    end;
    Current := VectorAdd(Last, Step);
  end;
  Result := ctsNone;
  Point[1] := 0;
end;
{ @end $7B5D74 }

{ @routine $7B63E4 TXGroup_DirectVisibleGroup }
function TXGroup.DirectVisibleGroup(Other: TXGroup; Distance: Single; Priority: Integer): Boolean;
var
  StartHeight, FinishHeight, Height: Single;
  I, Steps: Integer;
  Start, Finish, Sample: TAffineVector;
{$IFDEF FPC}
  Terrain: TXTerrain;
  T: Single;
{$ENDIF}
begin
  if Other <> nil then
  begin
    Result := True;
    FastCalcCentralPosition;
    Other.FastCalcCentralPosition;
    Start := FPosition;
    Finish := Other.FPosition;
    if (Priority <> 0) and not CheckLinePriority(Start, Finish, Priority, 1) then
    begin
      Result := False;
      Exit;
    end;
  {$IFDEF FPC}
    Terrain := gProject.FMap.GetTerrain;
    StartHeight := Terrain.RayCastIntersect(Start[0], -Start[2]);
    FinishHeight := Terrain.RayCastIntersect(Finish[0], -Finish[2]);
    StartHeight := StartHeight + Distance;
    FinishHeight := FinishHeight + Distance;
    Steps := OSWGeometry.Round(VectorDistance2D(FPosition, Other.FPosition) / VisibilitySampleSpacing);
    if Steps = 0 then
    begin
      Result := True;
      Exit;
    end;
    for I := 0 to Steps do
    begin
      T := I / Steps;
      Sample := VectorLerp(Start, Finish, T);
      Height := OSWGeometry.Lerp(StartHeight, FinishHeight, T);
      Sample[1] := Terrain.RayCastIntersectFast(Sample[0], -Sample[2]);
      if Sample[1] > Height then
      begin
        Result := False;
        Exit;
      end;
    end;
  {$ELSE}
    StartHeight := gProject.FMap.GetTerrain.RayCastIntersect(Start[0], -Start[2]);
    FinishHeight := gProject.FMap.GetTerrain.RayCastIntersect(Finish[0], -Finish[2]);
    StartHeight := StartHeight + Distance;
    FinishHeight := FinishHeight + Distance;
    Steps := OSWGeometry.Round(VectorDistance2D(FPosition, Other.FPosition) / VisibilitySampleSpacing);
    if Steps = 0 then
    begin
      Result := True;
      Exit;
    end;
    for I := 0 to Steps do
    begin
      Sample := VectorLerp(Start, Finish, I / Steps);
      Height := OSWGeometry.Lerp(StartHeight, FinishHeight, I / Steps);
      Sample[1] := gProject.FMap.GetTerrain.RayCastIntersectFast(Sample[0], -Sample[2]);
      if Sample[1] > Height then
      begin
        Result := False;
        Exit;
      end;
    end;
  {$ENDIF}
  end
  else
    Result := False;
end;
{ @end $7B63E4 }

{ @routine $7B658C TXGroup_CheckLineToGroup }
function TXGroup.CheckLineToGroup(Other: TXGroup; Priority: Integer): Boolean;
var
  Start, Finish: TAffineVector;
begin
  Result := False;
  if Other <> nil then
  begin
    FastCalcCentralPosition;
    Other.FastCalcCentralPosition;
    Start := FPosition;
    Finish := Other.FPosition;
    if Priority <> 0 then
      Result := CheckLinePriority(Start, Finish, Priority, 1);
  end;
end;
{ @end $7B658C }

{ @routine $7B65FC TXGroup_Apply }
procedure TXGroup.Apply;
var
  MinColumn, MaxColumn, MinRow, MaxRow: Integer;
  MiddleColumn: Single;
  MiddleRow: Single;
  Ring, RingPoint, RingSize: Integer;
  X, Z: Single;
  Origin: TAffineVector;
  Angle, Radius: Single;
  Sine, Cosine: Extended;
  I, J, RingCount, LastCandidateIndex: Integer;
  Point: TAffineVector;
  WallObject: TXGameObject;
{$IFDEF FPC}
  ObjList, CandList: PPointerObjectList;
  Player: TXPlayer;
  CandCount, PrioI, PrioJ: Integer;
  SwapObj: TObject;
{$ENDIF}
begin
  if not gProject.FRecordManager.ActionRecordGroupApply(Self) then Exit;
  FStateCollectingCounter := 0;
  if FStretchBrushGroupWallMode then
  begin
  {$IFDEF FPC}
    ObjList := FGameObjects.List;
    for RingSize := 0 to FGameObjects.Count - 1 do
    begin
      WallObject := TXGameObject(ObjList^[RingSize]);
  {$ELSE}
    for RingSize := 0 to GetCountGameObjects - 1 do
    begin
      WallObject := TXGameObject(FGameObjects.List^[RingSize]);
  {$ENDIF}
      Point := TXCastleWallCell(WallObject.FMoveData.FWantWallCell).Position;
      if FDesignTime then
      begin
        WallObject.SetPositionIgnoreBV(Point);
        WallObject.FMoveData.ClearPoints;
        WallObject.FMoveData.SetCurrentPointIndex(0);
        WallObject.FMoveData.FPathIndex := 0;
        WallObject.FMoveData.SetMovementMode(mmNone);
        WallObject.FMoveData.AddPoint(Point);
        WallObject.FHeightUpdated := False;
        TOSWBaseSceneObject(WallObject).CoordinateChanged(WallObject.FPosition);
      end
      else
        WallObject.FMoveData.GetPointsInfo(WallObject.FMoveData.GetPointCount - 1).Position := Point;
      WallObject.FMoveData.GetCurrentTargetPoint;
      WallObject.FDirectionCacheDirty := True;
    end;
    if FDesignTime then SetObjectsDirection(FTargetDirection);
  end
  else
  begin
    FCircularBuilded := FCircular;
    if FCircularBuilded then
    begin
      RingCount := 1;
      RingSize := 0;
      while GetCountGameObjects > RingSize do
      begin
        Inc(RingCount);
        RingSize := RingSize + Trunc(2 * Pi * FMinY * RingCount / FMinX);
      end;
      Radius := RingCount * FMinY;
      RingSize := Trunc(2 * Pi * Radius / FMinX);
      for RingPoint := 0 to RingSize - 1 do
      begin
        Point := VectorAdd(VectorScale(VectorRotateAroundY(FTargetDirection,
          RingPoint * (2 * Pi) / RingSize), Radius), FTargetPosition);
        if not CheckLine(FTargetPosition, Point, 0.5) then
        begin
          FCircularBuilded := False;
          Break;
        end;
      end;
    end;
    if not FCircularBuilded then
    begin
      Origin := FTargetPosition;
      if FUseArrowAngle then
        SetVector(FTargetDirection, Cos(OSWGeometry.DegToRad(FAngle + 90)), 0,
          -Sin(OSWGeometry.DegToRad(FAngle + 90)));
      NormalizeVector(FTargetDirection);
      Angle := ArcCos(VectorAngleCosine(cMainDirection, FTargetDirection));
      if VectorCrossProduct(cMainDirection, FTargetDirection)[1] < 0 then Angle := -Angle;
      OSWGeometry.SinCos(Angle, Sine, Cosine);
      MinColumn := FGameObjectsGrid.MinX;
      MaxColumn := FGameObjectsGrid.MaxX;
      MinRow := FGameObjectsGrid.MinY;
      MaxRow := FGameObjectsGrid.MaxY;
      MiddleColumn := (MinColumn + MaxColumn) / 2;
    {$IFDEF FPC}
      Player := TXPlayer(TXGroups(Collection).FPlayer);
    {$ENDIF}
      for I := MinRow to MaxRow do
        for J := MinColumn to MaxColumn do
        begin
        {$IFDEF FPC}
          WallObject := FGameObjectsGrid.GetGameObject(I, J);
          if WallObject <> nil then
        {$ELSE}
          if FGameObjectsGrid.GetGameObject(I, J) <> nil then
        {$ENDIF}
          begin
            X := (J - MiddleColumn) * FMinX;
            Z := I * FMinY;
            if FRandomOffset then
            begin
            {$IFDEF FPC}
              X := X + (Player.RandomFunc - 0.5) * 2 * FOffsetX;
              Z := Z + (Player.RandomFunc - 0.5) * 2 * FOffsetY;
            {$ELSE}
              X := X + (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetX;
              Z := Z + (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetY;
            {$ENDIF}
            end;
          {$IFDEF FPC}
            with WallObject do
          {$ELSE}
            with FGameObjectsGrid.GetGameObject(I, J) do
          {$ENDIF}
            begin
              if FDesignTime then
              begin
                FPosition.SetCoordinate(0, Cosine * X + Sine * Z + Origin[0]);
                FPosition.SetCoordinate(2, Cosine * Z - Sine * X + Origin[2]);
                FMoveData.ClearPoints;
                FMoveData.SetCurrentPointIndex(0);
                FMoveData.FPathIndex := 0;
                FMoveData.SetMovementMode(mmNone);
                FMoveData.AddPoint(AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2]));
                FMoveData.GetCurrentTargetPoint;
                FDirectionCacheDirty := True;
                FHeightUpdated := False;
                CoordinateChanged(FPosition);
              end
              else
              begin
                if FMoveData.GetPointCount > 0 then
                  FMoveData.DeletePoint(FMoveData.GetPointCount - 1);
                FMoveData.AddPoint(AffineVectorMake(Cosine * X + Sine * Z + Origin[0], 0,
                  Cosine * Z - Sine * X + Origin[2]));
                if FMoveData.GetMovementMode = mmNone then
                  FMoveData.SetCurrentPointIndex(FMoveData.FPathIndex);
                FMoveData.GetCurrentTargetPoint;
              end;
            end;
          end;
        end;
      if FDesignTime then SetObjectsDirection(FTargetDirection);
    end
    else
    begin
      FFormationCandidates.Assign(FGameObjects);
    {$IFDEF FPC}
      CandList := FFormationCandidates.List;
      CandCount := FFormationCandidates.Count;
      for I := 0 to CandCount - 2 do
      begin
        PrioI := TXGameObject(CandList^[I]).GetPriority;
        for J := I + 1 to CandCount - 1 do
        begin
          PrioJ := TXGameObject(CandList^[J]).GetPriority;
          if PrioI >= 500 then
          begin
            if PrioJ < PrioI then
            begin
              SwapObj := CandList^[I];
              CandList^[I] := CandList^[J];
              CandList^[J] := SwapObj;
              PrioI := PrioJ;
            end;
          end
          else if (PrioJ < 500) and (PrioJ > PrioI) then
          begin
            SwapObj := CandList^[I];
            CandList^[I] := CandList^[J];
            CandList^[J] := SwapObj;
            PrioI := PrioJ;
          end;
        end;
      end;
      Player := TXPlayer(TXGroups(Collection).FPlayer);
    {$ELSE}
      for I := 0 to FFormationCandidates.Count - 2 do
        for J := I + 1 to FFormationCandidates.Count - 1 do
          if TXGameObject(FFormationCandidates.List^[I]).GetPriority >= 500 then
          begin
            if TXGameObject(FFormationCandidates.List^[J]).GetPriority < TXGameObject(FFormationCandidates.List^[I]).GetPriority then
              FFormationCandidates.Exchange(I, J);
          end
          else if (TXGameObject(FFormationCandidates.List^[J]).GetPriority < 500) and
            (TXGameObject(FFormationCandidates.List^[J]).GetPriority > TXGameObject(FFormationCandidates.List^[I]).GetPriority) then
            FFormationCandidates.Exchange(I, J);
    {$ENDIF}
      LastCandidateIndex := GetCountGameObjects - 1;
      if (LastCandidateIndex >= 1) and (TXGameObject(FFormationCandidates.List^[LastCandidateIndex]).GetPriority >= 500) then
        Dec(LastCandidateIndex);
      RingCount := 1;
      RingSize := 0;
      while RingSize < LastCandidateIndex do
      begin
        Inc(RingCount);
        RingSize := RingSize + Trunc(2 * Pi * FMinY * RingCount / FMinX);
      end;
      I := LastCandidateIndex;
      for Ring := 1 to RingCount do
      begin
        Radius := Ring * FMinY;
        RingSize := Trunc(2 * Pi * Radius / FMinX);
        for RingPoint := 0 to RingSize - 1 do
        begin
          Point := VectorAdd(VectorScale(VectorRotateAroundY(FTargetDirection,
            RingPoint * (2 * Pi) / RingSize), Radius), FTargetPosition);
          if FRandomOffset then
            SetVector(Point,
              Point[0] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX,
              Point[1],
              Point[2] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY);
          with TXGameObject({$IFDEF FPC}CandList{$ELSE}FFormationCandidates.List{$ENDIF}^[I]) do
          begin
            if FDesignTime then
            begin
              FPosition.AsAffineVector := Point;
              FMoveData.ClearPoints;
              FMoveData.SetCurrentPointIndex(0);
              FMoveData.FPathIndex := 0;
              FMoveData.SetMovementMode(mmNone);
              FMoveData.AddPoint(AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2]));
              FMoveData.GetCurrentTargetPoint;
              FDirectionCacheDirty := True;
              FHeightUpdated := False;
              CoordinateChanged(FPosition);
            end
            else
            begin
              Point[1] := 0;
              if FMoveData.GetPointCount > 0 then
                FMoveData.DeletePoint(FMoveData.GetPointCount - 1);
              FMoveData.AddPoint(Point);
              FMoveData.GetCurrentTargetPoint;
            end;
          end;
          Dec(I);
          if I < 0 then Break;
        end;
        if I < 0 then Break;
      end;
      if TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).GetPriority >= 500 then
      begin
        Point := FTargetPosition;
        if FRandomOffset then
          SetVector(Point,
            Point[0] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX,
            Point[1],
            Point[2] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY);
        if FDesignTime then
        begin
          with TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]) do
          begin
            FPosition.AsAffineVector := Point;
            FMoveData.ClearPoints;
            FMoveData.SetCurrentPointIndex(0);
            FMoveData.FPathIndex := 0;
            FMoveData.SetMovementMode(mmNone);
            FMoveData.AddPoint(AffineVectorMake(FPosition.FCoords[0], 0, FPosition.FCoords[2]));
            FMoveData.GetCurrentTargetPoint;
          end;
        end
        else
        begin
          with TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).FMoveData do
          begin
            Point[1] := 0;
            if GetPointCount > 0 then DeletePoint(GetPointCount - 1);
            AddPoint(Point);
            GetCurrentTargetPoint;
          end;
        end;
      end;
    end;
  end;
  if FDesignTime then
    if Flagman <> nil then
    begin
    {$IFDEF FPC}
      ObjList := FGameObjects.List;
      for I := 0 to FGameObjects.Count - 1 do
        with TXGameObject(ObjList^[I]) do
    {$ELSE}
      for I := 0 to GetCountGameObjects - 1 do
        with TXGameObject(FGameObjects.List^[I]) do
    {$ENDIF}
          if FMoveData.FFormationIndex >= 0 then
          begin
            FPosition.AsAffineVector := Flagman.FMoveData.GetFollowPoint(FMoveData.FFormationIndex);
            FHeightUpdated := False;
            DoRayCast(True);
          end;
    end;
  FPositionUpdateTime := 0;
  FastCalcCentralPosition;
end;
{ @end $7B65FC }

{ @routine $7B7264 TXGroup_ApplyExt }
procedure TXGroup.ApplyExt;
var
  LeftDirection, RightDirection, LeftPoint, RightPoint, RowOrigin, Point: TAffineVector;
  Angle, Radius: Single;
  Origin: TAffineVector;
  BackDistance, FrontDistance, Height, Width: Single;
  BackPoint, FrontPoint: TAffineVector;
  RowSpacing: Single;
  MinColumn, MaxColumn: Integer;
  MiddleColumn, MiddleRow, ColumnDistance, RowDistance: Single;
  X, Z: Single;
  Sine, Cosine: Extended;
  I, J, Ring, RingPoint, RingSize, RingCount, LastCandidateIndex: Integer;
  MinRow, MaxRow: Integer;
{$IFDEF FPC}
  CandList: PPointerObjectList;
  Player: TXPlayer;
  Obj: TXGameObject;
  NegTargetDir: TAffineVector;
  HalfWidth: Single;
  ColSpan, CandCount, PrioI, PrioJ: Integer;
  SwapObj: TObject;
{$ENDIF}
begin
  if not gProject.FRecordManager.ActionRecordGroupApplyExt(Self) then Exit;
  FStateCollectingCounter := 0;
  FCircularBuilded := FCircular;
  FPosCorrected := False;
  if FCircularBuilded then
  begin
    RingCount := 1;
    RingSize := 0;
    while GetCountGameObjects > RingSize do
    begin
      Inc(RingCount);
      RingSize := RingSize + Trunc(2 * Pi * FMinY * RingCount / FMinX);
    end;
    Radius := RingCount * FMinY;
    RingSize := Trunc(2 * Pi * Radius / FMinX);
    for RingPoint := 0 to RingSize - 1 do
    begin
      Point := VectorAdd(VectorScale(VectorRotateAroundY(FTargetDirection,
        RingPoint * (2 * Pi) / RingSize), Radius), FTargetPosition);
      if not CheckLine(FTargetPosition, Point, 0.5) then
      begin
        FCircularBuilded := False;
        Break;
      end;
    end;
  end;
  if not FCircularBuilded then
  begin
    if FUseArrowAngle then
      SetVector(FTargetDirection, Cos(OSWGeometry.DegToRad(FAngle + 90)), 0,
        -Sin(OSWGeometry.DegToRad(FAngle + 90)));
    NormalizeVector(FTargetDirection);
    LeftDirection := VectorNormalize(VectorRotateAroundY(FTargetDirection, Pi / 2));
    RightDirection := VectorNormalize(VectorRotateAroundY(FTargetDirection, -Pi / 2));
    MinColumn := FGameObjectsGrid.MinX;
    MaxColumn := FGameObjectsGrid.MaxX;
    MinRow := FGameObjectsGrid.MinY;
    MaxRow := FGameObjectsGrid.MaxY;
    MiddleColumn := (MinColumn + MaxColumn) / 2;
    // The Linux build stores both midpoints here, including the unused row.
    MiddleRow := (MinRow + MaxRow) / 2;
    Origin := FTargetPosition;
    Height := (MaxRow - MinRow + 1) * FMinY;
    BackPoint := TestLine(FTargetPosition, VectorNegate(FTargetDirection), Height * 2,
      FormationTraceStep);
    BackDistance := VectorLength(VectorSubtract(FTargetPosition, BackPoint));
    FrontPoint := TestLine(FTargetPosition, FTargetDirection, Height * 2,
      FormationTraceStep);
    FrontDistance := VectorLength(VectorSubtract(FTargetPosition, FrontPoint));
    if BackDistance <= Height then
    begin
      if FrontDistance + BackDistance <= Height then
      begin
        Height := FrontDistance + BackDistance;
        Origin := FrontPoint;
      end
      else
        Origin := VectorAdd(FTargetPosition, VectorScale(FTargetDirection,
          Height - BackDistance - FormationTraceStep));
      FPosCorrected := True;
    end;
    RowSpacing := Height / (MaxRow - MinRow + 1);
  {$IFDEF FPC}
    Player := TXPlayer(TXGroups(Collection).FPlayer);
    NegTargetDir := VectorNegate(FTargetDirection);
    HalfWidth := MiddleColumn * FMinX;
    ColSpan := MaxColumn - MinColumn;
    for I := MinRow to MaxRow do
    begin
      RowDistance := I * RowSpacing;
      RowOrigin := VectorAdd(Origin, VectorScale(NegTargetDir, RowDistance));
      if HalfWidth > 0.5 then
      begin
        LeftPoint := TestLine(RowOrigin, LeftDirection, HalfWidth, FormationTraceStep);
        RightPoint := TestLine(RowOrigin, RightDirection, HalfWidth, FormationTraceStep);
      end
      else
      begin
        LeftPoint := VectorAdd(RowOrigin, VectorScale(LeftDirection, HalfWidth));
        RightPoint := VectorAdd(RowOrigin, VectorScale(RightDirection, HalfWidth));
      end;
      for J := MinColumn to MaxColumn do
      begin
        Obj := FGameObjectsGrid.GetGameObject(I, J);
        if Obj <> nil then
        begin
          if ColSpan <> 0 then
            Point := VectorLerp(RightPoint, LeftPoint, (MaxColumn - J) / ColSpan)
          else Point := VectorLerp(RightPoint, LeftPoint, 0.5);
          Point[1] := 0;
          if FRandomOffset then
          begin
            Point[0] := Point[0] + (Player.RandomFunc - 0.5) * 2 * FOffsetX;
            Point[2] := Point[2] + (Player.RandomFunc - 0.5) * 2 * FOffsetY;
          end;
          with Obj.FMoveData do
          begin
            if GetPointCount > 0 then DeletePoint(GetPointCount - 1);
            AddPoint(Point);
            GetCurrentTargetPoint;
          end;
        end;
      end;
    end;
  {$ELSE}
    for I := MinRow to MaxRow do
    begin
      RowDistance := I * RowSpacing;
      RowOrigin := VectorAdd(Origin, VectorScale(VectorNegate(FTargetDirection), RowDistance));
      if MiddleColumn * FMinX > 0.5 then
      begin
        LeftPoint := TestLine(RowOrigin, LeftDirection, MiddleColumn * FMinX, FormationTraceStep);
        RightPoint := TestLine(RowOrigin, RightDirection, MiddleColumn * FMinX, FormationTraceStep);
      end
      else
      begin
        LeftPoint := VectorAdd(RowOrigin, VectorScale(LeftDirection, MiddleColumn * FMinX));
        RightPoint := VectorAdd(RowOrigin, VectorScale(RightDirection, MiddleColumn * FMinX));
      end;
      for J := MinColumn to MaxColumn do
        if FGameObjectsGrid.GetGameObject(I, J) <> nil then
        begin
          if MaxColumn - MinColumn <> 0 then
            Point := VectorLerp(RightPoint, LeftPoint, (MaxColumn - J) / (MaxColumn - MinColumn))
          else Point := VectorLerp(RightPoint, LeftPoint, 0.5);
          Point[1] := 0;
          if FRandomOffset then
          begin
            Point[0] := Point[0] + (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetX;
            Point[2] := Point[2] + (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetY;
          end;
          with FGameObjectsGrid.GetGameObject(I, J).FMoveData do
          begin
            if GetPointCount > 0 then DeletePoint(GetPointCount - 1);
            AddPoint(Point);
            GetCurrentTargetPoint;
          end;
        end;
    end;
  {$ENDIF}
  end
  else
  begin
    FFormationCandidates.Assign(FGameObjects);
  {$IFDEF FPC}
    CandList := FFormationCandidates.List;
    CandCount := FFormationCandidates.Count;
    for I := 0 to CandCount - 2 do
    begin
      PrioI := TXGameObject(CandList^[I]).GetPriority;
      for J := I + 1 to CandCount - 1 do
      begin
        PrioJ := TXGameObject(CandList^[J]).GetPriority;
        if PrioI >= 500 then
        begin
          if PrioJ < PrioI then
          begin
            SwapObj := CandList^[I];
            CandList^[I] := CandList^[J];
            CandList^[J] := SwapObj;
            PrioI := PrioJ;
          end;
        end
        else if (PrioJ < 500) and (PrioJ > PrioI) then
        begin
          SwapObj := CandList^[I];
          CandList^[I] := CandList^[J];
          CandList^[J] := SwapObj;
          PrioI := PrioJ;
        end;
      end;
    end;
    Player := TXPlayer(TXGroups(Collection).FPlayer);
  {$ELSE}
    for I := 0 to FFormationCandidates.Count - 2 do
      for J := I + 1 to FFormationCandidates.Count - 1 do
        if TXGameObject(FFormationCandidates.List^[I]).GetPriority >= 500 then
        begin
          if TXGameObject(FFormationCandidates.List^[J]).GetPriority < TXGameObject(FFormationCandidates.List^[I]).GetPriority then
            FFormationCandidates.Exchange(I, J);
        end
        else if (TXGameObject(FFormationCandidates.List^[J]).GetPriority < 500) and
          (TXGameObject(FFormationCandidates.List^[J]).GetPriority > TXGameObject(FFormationCandidates.List^[I]).GetPriority) then
          FFormationCandidates.Exchange(I, J);
  {$ENDIF}
    LastCandidateIndex := GetCountGameObjects - 1;
    if (LastCandidateIndex >= 1) and (TXGameObject(FFormationCandidates.List^[LastCandidateIndex]).GetPriority >= 500) then
      Dec(LastCandidateIndex);
    RingCount := 1;
    RingSize := 0;
    while RingSize < LastCandidateIndex do
    begin
      Inc(RingCount);
      RingSize := RingSize + Trunc(2 * Pi * FMinY * RingCount / FMinX);
    end;
    I := LastCandidateIndex;
    for Ring := 1 to RingCount do
    begin
      Radius := Ring * FMinY;
      RingSize := Trunc(2 * Pi * Radius / FMinX);
      for RingPoint := 0 to RingSize - 1 do
      begin
        Point := VectorAdd(VectorScale(VectorRotateAroundY(FTargetDirection,
          RingPoint * (2 * Pi) / RingSize), Radius), FTargetPosition);
        Point[1] := 0;
        if FRandomOffset then
          SetVector(Point,
            Point[0] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX,
            Point[1],
            Point[2] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY);
        with TXGameObject({$IFDEF FPC}CandList{$ELSE}FFormationCandidates.List{$ENDIF}^[I]).FMoveData do
        begin
          if GetPointCount > 0 then DeletePoint(GetPointCount - 1);
          AddPoint(Point);
          GetCurrentTargetPoint;
        end;
        Dec(I);
        if I < 0 then Break;
      end;
      if I < 0 then Break;
    end;
    if TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).GetPriority >= 500 then
    begin
      Point := FTargetPosition;
      Point[1] := 0;
      if FRandomOffset then
        SetVector(Point,
          Point[0] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX,
          Point[1],
          Point[2] + ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY);
      with TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).FMoveData do
      begin
        if GetPointCount > 0 then DeletePoint(GetPointCount - 1);
        AddPoint(Point);
        GetCurrentTargetPoint;
      end;
    end;
  end;
end;
{ @end $7B7264 }

{ @routine $7B7D4C TXGroup_SetPosition }
procedure TXGroup.SetPosition(Target: TAffineVector);
var
  Waypoints, LeftOffsets, RightOffsets, LeftEnvelope, RightEnvelope,
    LeftSamples, RightSamples: TAffineVectorList;
  LeftRoute, RightRoute: TAffineVectorList;
  PathValues: TSingleList;
  PathIndices: TIntegerList;
  HitObject: TXGameObject;
  MinX, MaxX, MinY, MaxY: Integer;
  CenterX, CenterY, Scale, Distance, EndDistance: Single;
  RightActive, LeftActive: Boolean;
  Direction, LeftDirection, RightDirection, PositionA,
    LeftPoint, RightPoint, BackPoint, FrontPoint, LastDirection: TAffineVector;
  UnreferencedPlacementLocals: array[0..23] of Byte;
  SegmentLength: Single;
  LastPoint, FirstPoint, SecondPoint, LeftOrigin, RightOrigin,
    A, Point, Intersection: TAffineVector;
  UnreferencedSegmentValue: Single;
  NextWidth, WidthValue: Single;
  I, CandidateIndex, Index1, Index2, Index, PathGroupStep, J, K: Integer;
  FrontLeft, FrontRight, BackRight, BackLeft: TAffineVector;
  X, Y, Angle, Radius: Single;
  UnreferencedRadiusValue: Single;
  Clear: Boolean;
  TargetCell: TCellPoint;
  Step: Single;
  Row, Column, Width, Height, CellScale, PlacementIndex: Integer;
  StartPosition, EndPosition, InitialDirection: TAffineVector;
  ExtraDistance, OverrideDistance: Single;
  UnreferencedPriority: Integer;
  SavedPriority: Integer;
  StartKind, EndKind: Integer;
  GameObject: TXGameObject;
{$IFDEF FPC}
  ObjList, CandList: PPointerObjectList;
  ObjCount, CandCount, PrioI, PrioJ, PtCount: Integer;
  SwapObj: TObject;
  Player: TXPlayer;
  MoveData: TXTrackPoint;
  ObjPos: TAffineVector;
  PairDist, BestDistSq, CandDistSq, TwoScale: Single;
{$ENDIF}
begin
  if FOverrideFormationPath = nil then
  begin
    FFindPath := False;
    FDirectPath := False;
  end;
  FCollectingIndex := 1;
  FAlignIndex := FCollectingIndex;
  Width := TXWorld(FCollisionInterface.World).Width;
  Height := TXWorld(FCollisionInterface.World).Height;
  CellScale := gProject.FMap.CellsPerTile;
  CellScale := Round(Sqrt(CellScale));
  WidthValue := gProject.FMap.FWidth div 2;
  if Target[0] > WidthValue then Target[0] := WidthValue
  else if Target[0] < -WidthValue then Target[0] := -WidthValue;
  WidthValue := gProject.FMap.FHeight div 2;
  if Target[2] > WidthValue then Target[2] := WidthValue
  else if Target[2] < -WidthValue then Target[2] := -WidthValue;
  Row := Height div 2 + OSWGeometry.Floor(CellScale * Target[2]);
  Column := Width div 2 + OSWGeometry.Floor(CellScale * Target[0]);
  FCollisionInterface.Path.GetNearestCell(Row, Column, 10, Index1, Index2);
  if (Row <> Index1) or (Column <> Index2) then
  begin
    Target[0] := Index2 / CellScale - (Width div 2) / CellScale + 1 / CellScale / 2;
    Target[2] := Index1 / CellScale - (Height div 2) / CellScale + 1 / CellScale / 2;
  end;

  if FDesignTime then
  begin
    FTargetPosition := Target;
    if FUseArrowAngle then
      SetVector(FTargetDirection, Cos(OSWGeometry.DegToRad(FAngle + 90)), 0,
        -Sin(OSWGeometry.DegToRad(FAngle + 90)));
    NormalizeVector(FTargetDirection);
    Apply;
    FFindPath := True;
    FDirectPath := True;
    if FDirectPathColPointCancel then FMakeCollectingPoints := False;
    FStateCollectingCounter := 0;
  end
  else
  begin
    FastCalcCentralPosition;
    MinX := FGameObjectsGrid.MinX;
    MaxX := FGameObjectsGrid.MaxX;
    MinY := FGameObjectsGrid.MinY;
    MaxY := FGameObjectsGrid.MaxY;
    CenterX := (MinX + MaxX) / 2;
    CenterY := (MinY + MaxY) / 2;

    if not FAdditingMode then
    begin
      if FCCDirToPos then InitialDirection := FDirection
      else InitialDirection := FTargetDirection;
      EndPosition := Target;
      StartPosition := FPosition;
      Row := Height div 2 + OSWGeometry.Floor(CellScale * StartPosition[2]);
      Column := Width div 2 + OSWGeometry.Floor(CellScale * StartPosition[0]);
      if not FCollisionInterface.TestPriorityWithWorld(Column, Row) then
      begin
        with gProject.FGameManager do
        if RayTrace(nil,
          VectorCombine(StartPosition, YVector, 50),
          VectorCombine(StartPosition, YVector, -10), HitObject, PositionA) then
        begin
          StartPosition := TOSWBaseSceneObject(HitObject).FPosition.GetAsAffineVector;
          Row := Height div 2 + OSWGeometry.Floor(CellScale * StartPosition[2]);
          Column := Width div 2 + OSWGeometry.Floor(CellScale * StartPosition[0]);
          if not FCollisionInterface.TestPriorityWithWorld(Column, Row) then
          begin
            Direction := TOSWBaseSceneObject(HitObject).FUp.GetAsAffineVector;
            NegateVector(Direction);
            FCollisionInterface.TestLineExt(StartPosition, Direction, 100,
              FirstPoint, SecondPoint);
            StartPosition := SecondPoint;
          end;
        end
        else
        begin
          FCollisionInterface.Path.GetNearestCell(Row, Column, 10, Index1, Index2);
          if (Row <> Index1) or (Column <> Index2) then
          begin
            StartPosition[0] := Index2 / CellScale - (Width div 2) / CellScale + 1 / CellScale / 2;
            StartPosition[2] := Index1 / CellScale - (Height div 2) / CellScale + 1 / CellScale / 2;
          end;
        end;
      end;
    end
    else
    begin
      InitialDirection := FTargetDirection;
      EndPosition := Target;
      StartPosition := FTargetPosition;
    end;
    if VectorEqualsEpsilon(StartPosition, EndPosition) then
    begin
      if not gProject.FRecordManager.ActionRecordGroupPosition(Self, Target) then Exit;
      FTargetPosition := Target;
      if not FAdditingMode then
      begin
      {$IFDEF FPC}
        ObjList := FGameObjects.List;
        ObjCount := FGameObjects.Count;
        for Index1 := 0 to ObjCount - 1 do
        begin
          MoveData := TXGameObject(ObjList^[Index1]).FMoveData;
          MoveData.ClearPoints;
          MoveData.SetCurrentPointIndex(0);
          MoveData.FPathIndex := 0;
          MoveData.SetExtPointEnabled(False);
        end;
      {$ELSE}
        for Index1 := 0 to GetCountGameObjects - 1 do
        begin
          with TXGameObject(FGameObjects.List^[Index1]).FMoveData do
          begin
            ClearPoints;
            SetCurrentPointIndex(0);
            FPathIndex := 0;
            SetExtPointEnabled(False);
          end;
        end;
      {$ENDIF}
      end;
      ApplyExt;
      if not FAdditingMode then
      begin
      {$IFDEF FPC}
        ObjList := FGameObjects.List;
        ObjCount := FGameObjects.Count;
        for Index1 := 0 to ObjCount - 1 do
          TXGameObject(ObjList^[Index1]).FMoveData.SetCurrentPointIndex(0);
      {$ELSE}
        for Index1 := 0 to GetCountGameObjects - 1 do
          TXGameObject(FGameObjects.List^[Index1]).FMoveData.SetCurrentPointIndex(0);
      {$ENDIF}
      end;
      FStateCollectingCounter := 0;
      FFindPath := True;
      FDirectPath := True;
      if FDirectPathColPointCancel then FMakeCollectingPoints := False;
    end
    else
    begin
      Waypoints := TXWorld(FCollisionInterface.World).FFormationWaypoints;
      Waypoints.SetCount(0);
      if FOverrideFormationPath <> nil then
        Waypoints.Assign(FOverrideFormationPath)
      else if CheckLine(StartPosition, EndPosition, 0.5) then
      begin
        Waypoints.Clear;
        Waypoints.Add(StartPosition);
        Waypoints.Add(EndPosition);
        FDirectPath := True;
        if FDirectPathColPointCancel then FMakeCollectingPoints := False;
      end
      else
      begin
        FCollisionInterface.Path.FStartPoint := TXWorld(FCollisionInterface.World).PositionToWorld(StartPosition);
        FCollisionInterface.Path.FEndPoint := TXWorld(FCollisionInterface.World).PositionToWorld(EndPosition);
        if not FCollisionInterface.TestPriorityWithWorld(
          FCollisionInterface.Path.FStartPoint.X,
          FCollisionInterface.Path.FStartPoint.Y) then
        begin
          PositionA := StartPosition;
          Row := Height div 2 + OSWGeometry.Floor(CellScale * PositionA[2]);
          Column := Width div 2 + OSWGeometry.Floor(CellScale * PositionA[0]);
          FCollisionInterface.Path.GetNearestCell(Row, Column, 10, Index1, Index2);
          if (Row <> Index1) or (Column <> Index2) then
          begin
            PositionA[0] := Index2 / CellScale - (Width div 2) / CellScale + 1 / CellScale / 2;
            PositionA[2] := Index1 / CellScale - (Height div 2) / CellScale + 1 / CellScale / 2;
          end;
          FCollisionInterface.Path.FStartPoint := TXWorld(FCollisionInterface.World).PositionToWorld(PositionA);
        end;
        TargetCell := TXWorld(FCollisionInterface.World).PositionToWorld(EndPosition);
        SavedPriority := TXCollisionInterface(FCollisionInterface.Path.Collision).Priority;
        TXCollisionInterface(FCollisionInterface.Path.Collision).Priority := FCollisionInterface.Priority;
        if FCollisionInterface.TestPriorityWithWorld(TargetCell.X, TargetCell.Y) and
          FCollisionInterface.Path.GetPath then
          FCollisionInterface.Path.BuildPathTrack(Waypoints);
        TXCollisionInterface(FCollisionInterface.Path.Collision).Priority := SavedPriority;
      end;
      if Waypoints.Count > 1 then
      begin
        if not gProject.FRecordManager.ActionRecordGroupPosition(Self, Target) then Exit;
        FStateCollectingCounter := 0;
        if not FAdditingMode then
        begin
        {$IFDEF FPC}
          ObjList := FGameObjects.List;
          ObjCount := FGameObjects.Count;
          for Index1 := 0 to ObjCount - 1 do
          begin
            MoveData := TXGameObject(ObjList^[Index1]).FMoveData;
            MoveData.ClearPoints;
            MoveData.SetCurrentPointIndex(0);
            MoveData.FPathIndex := 0;
            MoveData.SetExtPointEnabled(False);
          end;
        {$ELSE}
          for Index1 := 0 to GetCountGameObjects - 1 do
          begin
            with TXGameObject(FGameObjects.List^[Index1]).FMoveData do
            begin
              ClearPoints;
              SetCurrentPointIndex(0);
              FPathIndex := 0;
              SetExtPointEnabled(False);
            end;
          end;
        {$ENDIF}
        end;
        FFindPath := True;
        LeftOffsets := TXWorld(FCollisionInterface.World).FWaypointLists[0];
        RightOffsets := TXWorld(FCollisionInterface.World).FWaypointLists[1];
        LeftEnvelope := TXWorld(FCollisionInterface.World).FWaypointLists[2];
        RightEnvelope := TXWorld(FCollisionInterface.World).FWaypointLists[3];
        LeftSamples := TXWorld(FCollisionInterface.World).FWaypointLists[4];
        RightSamples := TXWorld(FCollisionInterface.World).FWaypointLists[5];
        PathValues := TXWorld(FCollisionInterface.World).FPathValues;
        LeftRoute := TXWorld(FCollisionInterface.World).FRouteLists[0];
        RightRoute := TXWorld(FCollisionInterface.World).FRouteLists[1];
        PathIndices := TXWorld(FCollisionInterface.World).FPathIndices;
        LeftOffsets.SetCount(0);
        RightOffsets.SetCount(0);
        LeftEnvelope.SetCount(0);
        RightEnvelope.SetCount(0);
        LeftSamples.SetCount(0);
        RightSamples.SetCount(0);
        PathValues.SetCount(0);
        LeftRoute.SetCount(0);
        RightRoute.SetCount(0);
        PathIndices.SetCount(0);
        Step := 0.5;
        if CenterX * FMinX < 0.5 then Step := 0.1;
        if CenterX = 0 then Scale := Step * 2
        else Scale := CenterX * FMinX;
        if FOverrideFormationPath = nil then
        begin
          Index1 := 0;
          while Index1 < Waypoints.Count - 1 do
          begin
            Index2 := Index1 + 2;
            while Index2 < Waypoints.Count do
            begin
              Direction := VectorSubtract(Waypoints.Data^[Index2], Waypoints.Data^[Index1]);
              LastPoint := TestLine(Waypoints.Data^[Index1], Direction,
                VectorDistance(Waypoints.Data^[Index1], Waypoints.Data^[Index2]), Step);
              if VectorDistance2(LastPoint, Waypoints.Data^[Index2]) < Step then
                Waypoints.Delete(Index2 - 1)
              else
                Break;
            end;
            Inc(Index1);
          end;
        end;
        for Index1 := 0 to Waypoints.Count - 2 do
        begin
          Direction := VectorSubtract(Waypoints.Data^[Index1 + 1], Waypoints.Data^[Index1]);
          Direction[1] := 0;
          NormalizeVector(Direction);
          LeftDirection := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
          RightDirection := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
          LeftOffsets.Add(VectorAdd(Waypoints.Data^[Index1], VectorScale(LeftDirection, Scale)));
          RightOffsets.Add(VectorAdd(Waypoints.Data^[Index1], VectorScale(RightDirection, Scale)));
        end;
        if Waypoints.Count > 1 then
        begin
          Direction := VectorSubtract(Waypoints.Data^[Waypoints.Count - 1], Waypoints.Data^[Waypoints.Count - 2]);
          Direction[1] := 0;
          NormalizeVector(Direction);
          LeftDirection := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
          RightDirection := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
          LeftOffsets.Add(VectorAdd(Waypoints.Data^[Waypoints.Count - 1], VectorScale(LeftDirection, Scale)));
          RightOffsets.Add(VectorAdd(Waypoints.Data^[Waypoints.Count - 1], VectorScale(RightDirection, Scale)));
        end;
        for Index1 := 0 to Waypoints.Count - 2 do
        begin
          if LineIntersection(LeftOffsets.Data^[Index1][0], LeftOffsets.Data^[Index1][2],
            Waypoints.Data^[Index1][0], Waypoints.Data^[Index1][2],
            LeftOffsets.Data^[Index1 + 1][0], LeftOffsets.Data^[Index1 + 1][2],
            Waypoints.Data^[Index1 + 1][0], Waypoints.Data^[Index1 + 1][2], X, Y) then
          begin
            SetVector(LastPoint, X, 0, Y);
            LeftOffsets.Data^[Index1] := LastPoint;
            LeftOffsets.Data^[Index1 + 1] := LastPoint;
          end;
          if LineIntersection(RightOffsets.Data^[Index1][0], RightOffsets.Data^[Index1][2],
            Waypoints.Data^[Index1][0], Waypoints.Data^[Index1][2],
            RightOffsets.Data^[Index1 + 1][0], RightOffsets.Data^[Index1 + 1][2],
            Waypoints.Data^[Index1 + 1][0], Waypoints.Data^[Index1 + 1][2], X, Y) then
          begin
            SetVector(LastPoint, X, 0, Y);
            RightOffsets.Data^[Index1] := LastPoint;
            RightOffsets.Data^[Index1 + 1] := LastPoint;
          end;
        end;
        for Index1 := 0 to Waypoints.Count - 2 do
        begin
          SegmentLength := VectorDistance2D(Waypoints.Data^[Index1 + 1], Waypoints.Data^[Index1]);
          Direction := VectorSubtract(Waypoints.Data^[Index1 + 1], Waypoints.Data^[Index1]);
          NormalizeVector(Direction);
          LeftDirection := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
          RightDirection := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
          LeftSamples.Clear;
          RightSamples.Clear;
          WidthValue := PointLineDistance(LeftOffsets.Data^[Index1 + 1], Waypoints.Data^[Index1], LeftDirection);
          A := Waypoints.Data^[Index1];
          if WidthValue > SegmentLength then Point := Waypoints.Data^[Index1 + 1]
          else Point := VectorAdd(Waypoints.Data^[Index1], VectorScale(Direction, WidthValue));
          Distance := VectorDistance2D(Waypoints.Data^[Index1], LeftOffsets.Data^[Index1]);
          if VectorEqualsEpsilon(LeftOffsets.Data^[Index1 + 1], LeftOffsets.Data^[Index1]) then
            EndDistance := Distance
          else EndDistance := PointLineDistance(Point, LeftOffsets.Data^[Index1],
            VectorNormalize(VectorSubtract(LeftOffsets.Data^[Index1 + 1], LeftOffsets.Data^[Index1])));
          K := Trunc(VectorDistance2D(A, Point) / Step);
          if K > 0 then
            for I := 0 to K do
            begin
              LeftSamples.Add(TestLine(VectorLerp(A, Point, I / K), LeftDirection,
                OSWGeometry.Lerp(Distance, EndDistance, I / K), Step));
            end
          else
          begin
            LeftSamples.Add(TestLine(A, LeftDirection, Distance, Step));
          end;
          WidthValue := PointLineDistance(RightOffsets.Data^[Index1 + 1], Waypoints.Data^[Index1], RightDirection);
          A := Waypoints.Data^[Index1];
          if WidthValue > SegmentLength then Point := Waypoints.Data^[Index1 + 1]
          else Point := VectorAdd(Waypoints.Data^[Index1], VectorScale(Direction, WidthValue));
          Distance := VectorDistance2D(Waypoints.Data^[Index1], RightOffsets.Data^[Index1]);
          if VectorEqualsEpsilon(RightOffsets.Data^[Index1 + 1], RightOffsets.Data^[Index1]) then
            EndDistance := Distance
          else EndDistance := PointLineDistance(Point, RightOffsets.Data^[Index1],
            VectorNormalize(VectorSubtract(RightOffsets.Data^[Index1 + 1], RightOffsets.Data^[Index1])));
          K := Trunc(VectorDistance2D(A, Point) / Step);
          if K > 0 then
            for I := 0 to K do
            begin
              RightSamples.Add(TestLine(VectorLerp(A, Point, I / K), RightDirection,
                OSWGeometry.Lerp(Distance, EndDistance, I / K), Step));
            end
          else
          begin
            RightSamples.Add(TestLine(A, RightDirection, Distance, Step));
          end;
          LeftEnvelope.Clear;
          RightEnvelope.Clear;
          GetConnexHull(LeftSamples, RightDirection, LeftEnvelope);
          GetConnexHull(RightSamples, LeftDirection, RightEnvelope);
          Angle := ArcCos(VectorAngleCosine(Direction, XVector));
          if VectorCrossProduct(Direction, XVector)[1] < 0 then Angle := -Angle;
          WidthValue := VectorDistance(LeftSamples.Data^[0], RightSamples.Data^[0]);
          LeftOrigin := LeftEnvelope.Data^[0];
          LeftEnvelope.Translate(VectorNegate(LeftEnvelope.Data^[0]));
          GetRotatedAffineVectorList(LeftEnvelope, Angle, LeftSamples);
          RightOrigin := RightEnvelope.Data^[0];
          RightEnvelope.Translate(VectorNegate(RightEnvelope.Data^[0]));
          GetRotatedAffineVectorList(RightEnvelope, Angle, RightSamples);
          RightSamples.Translate(VectorScale(ZVector, WidthValue));
          GetBrokenLinesPoints(LeftSamples, RightSamples, PathValues);
          for I := 0 to PathValues.Count - 1 do
          begin
            GetBrokenLinesDistance(LeftSamples, RightSamples, PathValues.Data^[I], FirstPoint, SecondPoint);
            FirstPoint := VectorRotateAroundY(FirstPoint, -Angle);
            FirstPoint := VectorAdd(FirstPoint, LeftOrigin);
            FirstPoint[1] := 0;
            SecondPoint := VectorAdd(SecondPoint, VectorScale(VectorNegate(ZVector), WidthValue));
            SecondPoint := VectorRotateAroundY(SecondPoint, -Angle);
            SecondPoint := VectorAdd(SecondPoint, RightOrigin);
            SecondPoint[1] := 0;
            LeftRoute.Add(FirstPoint);
            RightRoute.Add(SecondPoint);
            PathIndices.Add(Index1);
          end;
          LastDirection := Direction;
        end;
        for Index1 := 0 to LeftRoute.Count - 2 do
        begin
          if VectorDistance2D(LeftRoute.Data^[Index1], RightRoute.Data^[Index1]) > XMath.Epsilon then
          begin
            LeftDirection := VectorNormalize(VectorSubtract(LeftRoute.Data^[Index1], RightRoute.Data^[Index1]));
          {$IFDEF FPC}
            RightDirection := VectorNegate(LeftDirection);
          {$ELSE}
            RightDirection := VectorNormalize(VectorSubtract(RightRoute.Data^[Index1], LeftRoute.Data^[Index1]));
          {$ENDIF}
          end
          else
          begin
            LeftDirection := XVector;
            RightDirection := VectorNegate(LeftDirection);
          end;
          RightPoint := RightRoute.Data^[Index1];
          LeftPoint := LeftRoute.Data^[Index1];
          InfiniteLineIntersection(Waypoints.Data^[PathIndices.Data^[Index1 + 1] + 1][0],
            Waypoints.Data^[PathIndices.Data^[Index1 + 1] + 1][2],
            Waypoints.Data^[PathIndices.Data^[Index1 + 1]][0],
            Waypoints.Data^[PathIndices.Data^[Index1 + 1]][2],
            LeftRoute.Data^[Index1 + 1][0], LeftRoute.Data^[Index1 + 1][2],
            RightRoute.Data^[Index1 + 1][0], RightRoute.Data^[Index1 + 1][2], LastPoint[0], LastPoint[2]);
          InfiniteLineIntersection(Waypoints.Data^[PathIndices.Data^[Index1] + 1][0],
            Waypoints.Data^[PathIndices.Data^[Index1] + 1][2],
            Waypoints.Data^[PathIndices.Data^[Index1]][0],
            Waypoints.Data^[PathIndices.Data^[Index1]][2],
            LeftRoute.Data^[Index1][0], LeftRoute.Data^[Index1][2],
            RightRoute.Data^[Index1][0], RightRoute.Data^[Index1][2], LeftPoint[0], LeftPoint[2]);
          LastPoint[1] := 0;
          LeftPoint[1] := 0;
          RightPoint := LeftPoint;
          Clear := False;
          Index2 := Index1 + 1;
          while (Index2 < LeftRoute.Count - 1) and not Clear do
          begin
            Clear := InfiniteLineIntersection(LeftRoute.Data^[Index1][0], LeftRoute.Data^[Index1][2],
              RightRoute.Data^[Index1][0], RightRoute.Data^[Index1][2],
              LeftRoute.Data^[Index2][0], LeftRoute.Data^[Index2][2],
              RightRoute.Data^[Index2][0], RightRoute.Data^[Index2][2], Intersection[0], Intersection[2]);
            Intersection[1] := 0;
            if VectorDistance2D(Intersection, RightRoute.Data^[Index1]) > Scale * 4 then Clear := False;
            Inc(Index2);
          end;
          LeftActive := True;
          RightActive := True;
          if VectorEqualsEpsilon(LeftDirection, NullVector) or
            VectorEqualsEpsilon(RightDirection, NullVector) then
          begin
            LeftActive := False;
            RightActive := False;
          end;
          while (VectorDistance2D(LeftPoint, RightPoint) <= Scale * 2) and (LeftActive or RightActive) do
          begin
            if LeftActive then
            begin
              if Clear then
                if VectorAngleCosine(VectorSubtract(LeftRoute.Data^[Index1], Intersection),
                  VectorSubtract(LeftPoint, Intersection)) < 0 then LeftActive := False;
              if LeftActive then LeftRoute.Data^[Index1] := LeftPoint
              else LeftRoute.Data^[Index1] := Intersection;
              LeftPoint := VectorAdd(LeftPoint, VectorScale(LeftDirection, Step));
              if LeftActive and (((Index1 < LeftRoute.Count - 1) and
                not CheckLine(LeftPoint, LeftRoute.Data^[Index1 + 1], Step)) or
                ((Index1 > 0) and not CheckLine(LeftPoint, LeftRoute.Data^[Index1 - 1], Step))) then
                LeftActive := False;
            end;
            if RightActive then
            begin
              if Clear then
                if VectorAngleCosine(VectorSubtract(RightRoute.Data^[Index1], Intersection),
                  VectorSubtract(RightPoint, Intersection)) < 0 then RightActive := False;
              if RightActive then RightRoute.Data^[Index1] := RightPoint
              else RightRoute.Data^[Index1] := Intersection;
              RightPoint := VectorAdd(RightPoint, VectorScale(RightDirection, Step));
              if RightActive and (((Index1 < LeftRoute.Count - 1) and
                not CheckLine(RightPoint, RightRoute.Data^[Index1 + 1], Step)) or
                ((Index1 > 0) and not CheckLine(RightPoint, RightRoute.Data^[Index1 - 1], Step))) then
                RightActive := False;
            end;
          end;
        end;
        if FOverrideFormationPath = nil then
        begin
          Index1 := 0;
          while Index1 < LeftRoute.Count - 1 do
          begin
            Index2 := Index1 + 2;
            while Index2 < LeftRoute.Count do
            begin
              Clear := True;
              for J := MinX to MaxX do
              begin
                if MaxX - MinX <> 0 then FirstPoint := VectorLerp(LeftRoute.Data^[Index1], RightRoute.Data^[Index1], (J - MinX) / (MaxX - MinX))
                else FirstPoint := VectorLerp(LeftRoute.Data^[Index1], RightRoute.Data^[Index1], 0.5);
                if MaxX - MinX <> 0 then SecondPoint := VectorLerp(LeftRoute.Data^[Index2], RightRoute.Data^[Index2], (J - MinX) / (MaxX - MinX))
                else SecondPoint := VectorLerp(LeftRoute.Data^[Index2], RightRoute.Data^[Index2], 0.5);
                if not CheckLine(FirstPoint, SecondPoint, Step) then
                begin
                  Clear := False;
                  Break;
                end;
              end;
              if not Clear then Break;
              LeftRoute.Delete(Index2 - 1);
              RightRoute.Delete(Index2 - 1);
              PathIndices.Delete(Index2 - 1);
            end;
            Inc(Index1);
          end;
        end;
        for Index1 := 0 to LeftRoute.Count - 2 do
        begin
          if VectorDistance2D(LeftRoute.Data^[Index1], RightRoute.Data^[Index1]) > XMath.Epsilon then
          begin
            LeftDirection := VectorNormalize(VectorSubtract(LeftRoute.Data^[Index1], RightRoute.Data^[Index1]));
          {$IFDEF FPC}
            RightDirection := VectorNegate(LeftDirection);
          {$ELSE}
            RightDirection := VectorNormalize(VectorSubtract(RightRoute.Data^[Index1], LeftRoute.Data^[Index1]));
          {$ENDIF}
          end
          else
          begin
            LeftDirection := XVector;
            RightDirection := VectorNegate(LeftDirection);
          end;
          RightPoint := RightRoute.Data^[Index1];
          LeftPoint := LeftRoute.Data^[Index1];
          Clear := False;
          Index2 := Index1 + 1;
          while (Index2 < LeftRoute.Count - 1) and not Clear do
          begin
            Clear := InfiniteLineIntersection(LeftRoute.Data^[Index1][0], LeftRoute.Data^[Index1][2],
              RightRoute.Data^[Index1][0], RightRoute.Data^[Index1][2],
              LeftRoute.Data^[Index2][0], LeftRoute.Data^[Index2][2],
              RightRoute.Data^[Index2][0], RightRoute.Data^[Index2][2], Intersection[0], Intersection[2]);
            Intersection[1] := 0;
            if VectorDistance2D(Intersection, RightRoute.Data^[Index1]) > Scale * 4 then Clear := False;
            Inc(Index2);
          end;
          LeftActive := True;
          RightActive := True;
          if VectorEqualsEpsilon(LeftDirection, NullVector) or
            VectorEqualsEpsilon(RightDirection, NullVector) then
          begin
            LeftActive := False;
            RightActive := False;
          end;
          RightPoint := VectorAdd(RightPoint, VectorScale(VectorNormalize(RightDirection), Step / 10));
          LeftPoint := VectorAdd(LeftPoint, VectorScale(VectorNormalize(LeftDirection), Step / 10));
          while (VectorDistance2D(LeftPoint, RightPoint) <= Scale * 2) and (LeftActive or RightActive) do
          begin
            if LeftActive then
            begin
              if Clear then
                if VectorAngleCosine(VectorSubtract(LeftRoute.Data^[Index1], Intersection),
                  VectorSubtract(LeftPoint, Intersection)) < 0 then LeftActive := False;
              if LeftActive then LeftRoute.Data^[Index1] := LeftPoint
              else LeftRoute.Data^[Index1] := Intersection;
              LeftPoint := VectorAdd(LeftPoint, VectorScale(LeftDirection, Step));
              if LeftActive and (((Index1 < LeftRoute.Count - 1) and
                not CheckLine(LeftPoint, LeftRoute.Data^[Index1 + 1], Step)) or
                ((Index1 > 0) and not CheckLine(LeftPoint, LeftRoute.Data^[Index1 - 1], Step))) then
                LeftActive := False;
            end;
            if RightActive then
            begin
              if Clear then
                if VectorAngleCosine(VectorSubtract(RightRoute.Data^[Index1], Intersection),
                  VectorSubtract(RightPoint, Intersection)) < 0 then RightActive := False;
              if RightActive then RightRoute.Data^[Index1] := RightPoint
              else RightRoute.Data^[Index1] := Intersection;
              RightPoint := VectorAdd(RightPoint, VectorScale(RightDirection, Step));
              if RightActive and (((Index1 < LeftRoute.Count - 1) and
                not CheckLine(RightPoint, RightRoute.Data^[Index1 + 1], Step)) or
                ((Index1 > 0) and not CheckLine(RightPoint, RightRoute.Data^[Index1 - 1], Step))) then
                RightActive := False;
            end;
          end;
        end;
        FBaseReflected := False;
        FFinalReflected := False;
        if Waypoints.Count > 1 then
          if VectorAngleCosine(FTargetDirection, VectorSubtract(Waypoints.Data^[1], StartPosition)) < 0 then
            FBaseReflected := True;
        if LeftRoute.Count > 0 then
          FTargetPosition := VectorLerp(LeftRoute.Data^[LeftRoute.Count - 1], RightRoute.Data^[RightRoute.Count - 1], 0.5)
        else FTargetPosition := EndPosition;
        Direction := FTargetDirection;
        FTargetDirection := LastDirection;
        if FUseArrowAngle then
          SetVector(FTargetDirection, Cos(OSWGeometry.DegToRad(FAngle + 90)), 0,
            -Sin(OSWGeometry.DegToRad(FAngle + 90)));
        NormalizeVector(FTargetDirection);
        if Waypoints.Count > 1 then
        begin
          LastPoint := VectorSubtract(Waypoints.Data^[Waypoints.Count - 1], Waypoints.Data^[Waypoints.Count - 2]);
          if (VectorLength(LastPoint) > 0) and (VectorAngleCosine(FTargetDirection, LastPoint) < 0) then
            FFinalReflected := True;
        end;
        if FBaseReflected and FPermitWidthReflection then FGameObjectsGrid.WidthReflect;
        if FBaseReflected and FPermitHeightReflection then FGameObjectsGrid.HeightReflect;
        PathGroupStep := 0;
      {$IFDEF FPC}
        Player := TXPlayer(TXGroups(Collection).FPlayer);
        TwoScale := Scale * 2;
      {$ENDIF}
        for I := 0 to LeftRoute.Count - 1 do
        begin
          FirstPoint := LeftRoute.Data^[I];
          SecondPoint := RightRoute.Data^[I];
        {$IFDEF FPC}
          PairDist := VectorDistance2D(FirstPoint, SecondPoint);
          if PairDist > TwoScale then
          begin
            SegmentLength := (PairDist - TwoScale) / 2 * 0.95;
            FirstPoint := VectorAdd(FirstPoint, VectorScale(VectorNormalize(VectorSubtract(SecondPoint, FirstPoint)), SegmentLength));
            SecondPoint := VectorAdd(SecondPoint, VectorScale(VectorNormalize(VectorSubtract(FirstPoint, SecondPoint)), SegmentLength));
          end;
          for Index := MaxY downto MinY do
            for J := MinX to MaxX do
            begin
              GameObject := FGameObjectsGrid.GetGameObject(Index, J);
              if GameObject <> nil then
              begin
                if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                else LastPoint := VectorLerp(SecondPoint, SecondPoint, 0.5);
                LastPoint[1] := 0;
                GameObject.FMoveData.AddPoint(LastPoint);
              end;
            end;
        {$ELSE}
          if VectorDistance2D(FirstPoint, SecondPoint) > Scale * 2 then
          begin
            SegmentLength := (VectorDistance2D(FirstPoint, SecondPoint) - Scale * 2) / 2 * 0.95;
            FirstPoint := VectorAdd(FirstPoint, VectorScale(VectorNormalize(VectorSubtract(SecondPoint, FirstPoint)), SegmentLength));
            SecondPoint := VectorAdd(SecondPoint, VectorScale(VectorNormalize(VectorSubtract(FirstPoint, SecondPoint)), SegmentLength));
          end;
          for Index := MaxY downto MinY do
            for J := MinX to MaxX do
              if FGameObjectsGrid.GetGameObject(Index, J) <> nil then
              begin
                if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                else LastPoint := VectorLerp(SecondPoint, SecondPoint, 0.5);
                LastPoint[1] := 0;
                FGameObjectsGrid.GetGameObject(Index, J).FMoveData.AddPoint(LastPoint);
              end;
        {$ENDIF}
          if FMakeCollectingPoints then
          begin
            WidthValue := VectorDistance2D(LeftRoute.Data^[I], RightRoute.Data^[I]);
            if I < LeftRoute.Count - 1 then
              NextWidth := VectorDistance2D(LeftRoute.Data^[I + 1], RightRoute.Data^[I + 1]);
          end;
          if FMakeCollectingPoints and (I < LeftRoute.Count - 1) and
            (FStretchFactor * Scale * 2 < WidthValue) and
            (FStretchFactor * Scale * 2 < NextWidth) then
          begin
            FirstPoint := VectorLerp(LeftRoute.Data^[I], RightRoute.Data^[I], 0.5);
            SecondPoint := VectorLerp(LeftRoute.Data^[I + 1], RightRoute.Data^[I + 1], 0.5);
            if not VectorEqualsEpsilon(FirstPoint, SecondPoint) then
              Direction := VectorNormalize(VectorSubtract(SecondPoint, FirstPoint))
            else if not VectorEqualsEpsilon(LeftRoute.Data^[I + 1], LeftRoute.Data^[I]) then
              Direction := VectorNormalize(VectorSubtract(LeftRoute.Data^[I + 1], LeftRoute.Data^[I]))
            else
            begin
              Direction := VectorNormalize(VectorSubtract(RightRoute.Data^[I], LeftRoute.Data^[I]));
              RotateVector(Direction, YVector, Pi / 2);
            end;
            LeftDirection := VectorRotateAroundY(Direction, Pi / 2);
            RightDirection := VectorRotateAroundY(Direction, -Pi / 2);
            LeftPoint := LeftRoute.Data^[I];
            RightPoint := VectorAdd(LeftPoint, RightDirection);
            InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
              LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
            SetVector(LeftOrigin, X, 0, Y);
            if VectorAngleCosine(VectorSubtract(SecondPoint, FirstPoint), VectorSubtract(LeftOrigin, FirstPoint)) < 0 then
            begin
              RightPoint := RightRoute.Data^[I];
              LeftPoint := VectorAdd(RightPoint, LeftDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LeftOrigin, X, 0, Y);
              if VectorAngleCosine(VectorSubtract(SecondPoint, FirstPoint), VectorSubtract(LeftOrigin, FirstPoint)) < 0 then
                LeftOrigin := FirstPoint;
            end;
            LeftPoint := LeftRoute.Data^[I + 1];
            RightPoint := VectorAdd(LeftPoint, RightDirection);
            InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
              LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
            SetVector(RightOrigin, X, 0, Y);
            if VectorAngleCosine(VectorSubtract(SecondPoint, FirstPoint), VectorSubtract(SecondPoint, RightOrigin)) < 0 then
            begin
              RightPoint := RightRoute.Data^[I + 1];
              LeftPoint := VectorAdd(RightPoint, LeftDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(RightOrigin, X, 0, Y);
              if VectorAngleCosine(VectorSubtract(SecondPoint, FirstPoint), VectorSubtract(SecondPoint, RightOrigin)) < 0 then
                RightOrigin := SecondPoint;
            end;
            if I = 0 then
            begin
              FrontLeft := VectorAdd(VectorAdd(StartPosition, VectorScale(Direction, (CenterY + 1.1) * FMinY)),
                VectorScale(LeftDirection, CenterX * FMinX));
              FrontRight := VectorAdd(VectorAdd(StartPosition, VectorScale(Direction, (CenterY + 1.1) * FMinY)),
                VectorScale(RightDirection, CenterX * FMinX));
              BackRight := VectorAdd(VectorSubtract(StartPosition, VectorScale(Direction, (CenterY + 1) * FMinY)),
                VectorScale(RightDirection, CenterX * FMinX));
              BackLeft := VectorAdd(VectorSubtract(StartPosition, VectorScale(Direction, (CenterY + 1) * FMinY)),
                VectorScale(LeftDirection, CenterX * FMinX));
              LeftPoint := VectorAdd(FrontLeft, LeftDirection);
              RightPoint := VectorAdd(FrontLeft, RightDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LastPoint, X, 0, Y);
              LeftOrigin := LastPoint;
              LeftPoint := VectorAdd(FrontRight, LeftDirection);
              RightPoint := VectorAdd(FrontRight, RightDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LastPoint, X, 0, Y);
              if VectorDistance2D(SecondPoint, LastPoint) < VectorDistance2D(SecondPoint, LeftOrigin) then LeftOrigin := LastPoint;
              LeftPoint := VectorAdd(BackRight, LeftDirection);
              RightPoint := VectorAdd(BackRight, RightDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LastPoint, X, 0, Y);
              if VectorDistance2D(SecondPoint, LastPoint) < VectorDistance2D(SecondPoint, LeftOrigin) then LeftOrigin := LastPoint;
              LeftPoint := VectorAdd(BackLeft, LeftDirection);
              RightPoint := VectorAdd(BackLeft, RightDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LastPoint, X, 0, Y);
              if VectorDistance2D(SecondPoint, LastPoint) < VectorDistance2D(SecondPoint, LeftOrigin) then LeftOrigin := LastPoint;
              LeftPoint := VectorAdd(LeftOrigin, LeftDirection);
              RightPoint := VectorAdd(LeftOrigin, RightDirection);
              InfiniteLineIntersection(FirstPoint[0], FirstPoint[2], SecondPoint[0], SecondPoint[2],
                LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], X, Y);
              SetVector(LeftOrigin, X, 0, Y);
            end;
            if VectorAngleCosine(Direction, VectorSubtract(RightOrigin, LeftOrigin)) > 0 then
              if VectorDistance2D(LeftOrigin, RightOrigin) > (MaxY - MinY + 1) * FMinY then
              begin
                Inc(PathGroupStep);
                for Index := MaxY downto MinY do
                begin
                  LeftPoint := VectorAdd(VectorAdd(LeftOrigin, VectorScale(Direction, (MaxY - Index) * FMinY)), LeftDirection);
                  RightPoint := VectorAdd(VectorAdd(LeftOrigin, VectorScale(Direction, (MaxY - Index) * FMinY)), RightDirection);
                  InfiniteLineIntersection(LeftRoute.Data^[I][0], LeftRoute.Data^[I][2],
                    LeftRoute.Data^[I + 1][0], LeftRoute.Data^[I + 1][2],
                    LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], FirstPoint[0], FirstPoint[2]);
                  InfiniteLineIntersection(RightRoute.Data^[I][0], RightRoute.Data^[I][2],
                    RightRoute.Data^[I + 1][0], RightRoute.Data^[I + 1][2],
                    LeftPoint[0], LeftPoint[2], RightPoint[0], RightPoint[2], SecondPoint[0], SecondPoint[2]);
                  FirstPoint[1] := 0;
                  SecondPoint[1] := 0;
                {$IFDEF FPC}
                  PairDist := VectorDistance2D(FirstPoint, SecondPoint);
                  if PairDist > TwoScale then
                  begin
                    SegmentLength := (PairDist - TwoScale) / 2 * 0.95;
                    FirstPoint := VectorAdd(FirstPoint, VectorScale(VectorNormalize(VectorSubtract(SecondPoint, FirstPoint)), SegmentLength));
                    SecondPoint := VectorAdd(SecondPoint, VectorScale(VectorNormalize(VectorSubtract(FirstPoint, SecondPoint)), SegmentLength));
                  end;
                  for J := MinX to MaxX do
                  begin
                    GameObject := FGameObjectsGrid.GetGameObject(Index, J);
                    if GameObject <> nil then
                    begin
                      if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                      else LastPoint := VectorLerp(FirstPoint, SecondPoint, 0.5);
                      LastPoint[1] := 0;
                      if FRandomOffset then
                      begin
                        if Index = MaxY then
                          SetVector(LastPoint, Direction[0] * Player.RandomFunc / 2 * FOffsetX + LastPoint[0],
                            LastPoint[1], Direction[2] * Player.RandomFunc / 2 * FOffsetY + LastPoint[2])
                        else
                          SetVector(LastPoint, (Player.RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                            LastPoint[1], (Player.RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
                      end;
                      with GameObject.FMoveData.AddPoint(LastPoint) do
                        GroupStep := PathGroupStep;
                    end;
                  end;
                {$ELSE}
                  if VectorDistance2D(FirstPoint, SecondPoint) > Scale * 2 then
                  begin
                    SegmentLength := (VectorDistance2D(FirstPoint, SecondPoint) - Scale * 2) / 2 * 0.95;
                    FirstPoint := VectorAdd(FirstPoint, VectorScale(VectorNormalize(VectorSubtract(SecondPoint, FirstPoint)), SegmentLength));
                    SecondPoint := VectorAdd(SecondPoint, VectorScale(VectorNormalize(VectorSubtract(FirstPoint, SecondPoint)), SegmentLength));
                  end;
                  for J := MinX to MaxX do
                    if FGameObjectsGrid.GetGameObject(Index, J) <> nil then
                    begin
                      if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                      else LastPoint := VectorLerp(FirstPoint, SecondPoint, 0.5);
                      LastPoint[1] := 0;
                      if FRandomOffset then
                      begin
                        if Index = MaxY then
                          SetVector(LastPoint, Direction[0] * TXPlayer(TXGroups(Collection).FPlayer).RandomFunc / 2 * FOffsetX + LastPoint[0],
                            LastPoint[1], Direction[2] * TXPlayer(TXGroups(Collection).FPlayer).RandomFunc / 2 * FOffsetY + LastPoint[2])
                        else
                          SetVector(LastPoint, (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                            LastPoint[1], (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
                      end;
                      with FGameObjectsGrid.GetGameObject(Index, J).FMoveData.AddPoint(LastPoint) do
                        GroupStep := PathGroupStep;
                    end;
                {$ENDIF}
                end;
              end;
          end;
        end;
        if FFinalReflected and FPermitWidthReflection then FGameObjectsGrid.WidthReflect;
        if FFinalReflected and FPermitHeightReflection then FGameObjectsGrid.HeightReflect;
        FCircularBuilded := FCircular and (GetCountGameObjects > 2);
        FPosCorrected := False;
        if FStretchBrushGroupWallMode then
        begin
        {$IFDEF FPC}
          ObjList := FGameObjects.List;
          for I := 0 to FGameObjects.Count - 1 do
          begin
            HitObject := TXGameObject(ObjList^[I]);
            LastPoint := TXCastleWallCell(HitObject.FMoveData.FWantWallCell).Position;
            HitObject.FMoveData.GetPointsInfo(HitObject.FMoveData.GetPointCount - 1).Position := LastPoint;
          end;
        {$ELSE}
          for I := 0 to GetCountGameObjects - 1 do
          begin
            HitObject := TXGameObject(FGameObjects.List^[I]);
            LastPoint := TXCastleWallCell(HitObject.FMoveData.FWantWallCell).Position;
            HitObject.FMoveData.GetPointsInfo(HitObject.FMoveData.GetPointCount - 1).Position := LastPoint;
          end;
        {$ENDIF}
        end
        else if not FCircularBuilded then
        begin
          FPosCorrected := False;
          LeftDirection := VectorRotateAroundY(FTargetDirection, Pi / 2);
          RightDirection := VectorRotateAroundY(FTargetDirection, -Pi / 2);
          FrontPoint := FTargetPosition;
          BackPoint := TestLine(FTargetPosition, VectorNegate(FTargetDirection), (MaxY - MinY + 1) * FMinY, Step);
        {$IFDEF FPC}
          PairDist := VectorDistance2D(BackPoint, FTargetPosition);
          if PairDist < (MaxY - MinY) * FMinY then
          begin
            FrontPoint := TestLine(FTargetPosition, FTargetDirection,
              (MaxY - MinY + 1) * FMinY - PairDist, Step);
            FPosCorrected := True;
          end;
        {$ELSE}
          if VectorDistance2D(BackPoint, FTargetPosition) < (MaxY - MinY) * FMinY then
          begin
            FrontPoint := TestLine(FTargetPosition, FTargetDirection,
              (MaxY - MinY + 1) * FMinY - VectorDistance2D(BackPoint, FTargetPosition), Step);
            FPosCorrected := True;
          end;
        {$ENDIF}
          for Index := MinY to MaxY do
          begin
            PositionA := VectorAdd(FrontPoint, VectorScale(VectorNegate(FTargetDirection), (Index - MinY) * FMinY));
            LeftPoint := PositionA;
            RightPoint := LeftPoint;
            LeftActive := True;
            RightActive := True;
            if VectorEqualsEpsilon(LeftDirection, NullVector) or VectorEqualsEpsilon(RightDirection, NullVector) then
            begin
              LeftActive := False;
              RightActive := False;
            end;
            while (VectorDistance2D(LeftPoint, RightPoint) < Scale * 2) and (LeftActive or RightActive) do
            begin
              if LeftActive then
              begin
                LeftPoint := VectorAdd(LeftPoint, VectorScale(LeftDirection, Step));
                if not CheckLine(LeftPoint, LeftRoute.Data^[LeftRoute.Count - 1], Step) then LeftActive := False;
              end;
              if LeftActive then
                if VectorDistance2D(LeftPoint, RightPoint) <= Scale * 2 then FirstPoint := LeftPoint;
              if RightActive then
              begin
                RightPoint := VectorAdd(RightPoint, VectorScale(RightDirection, Step));
                if not CheckLine(RightPoint, RightRoute.Data^[RightRoute.Count - 1], Step) then RightActive := False;
              end;
              if RightActive then
                if VectorDistance2D(LeftPoint, RightPoint) <= Scale * 2 then SecondPoint := RightPoint;
            end;
            if (Math.Max(FMinX, FMinY) * 2 < Abs(Scale * 2 - VectorDistance2D(FirstPoint, SecondPoint))) or
              (VectorDistance2D(VectorLerp(FirstPoint, SecondPoint, 0.5), PositionA) > Math.Max(FMinX, FMinY) * 2) then
              FPosCorrected := True;
          {$IFDEF FPC}
            for J := MinX to MaxX do
            begin
              GameObject := FGameObjectsGrid.GetGameObject(Index, J);
              if GameObject <> nil then
              begin
                if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                else LastPoint := VectorLerp(FirstPoint, SecondPoint, 0.5);
                LastPoint[1] := 0;
                if FRandomOffset then
                  SetVector(LastPoint, (Player.RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                    LastPoint[1], (Player.RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
                GameObject.FMoveData.AddPoint(LastPoint);
              end;
            end;
          {$ELSE}
            for J := MinX to MaxX do
              if FGameObjectsGrid.GetGameObject(Index, J) <> nil then
              begin
                if MaxX - MinX <> 0 then LastPoint := VectorLerp(FirstPoint, SecondPoint, (J - MinX) / (MaxX - MinX))
                else LastPoint := VectorLerp(FirstPoint, SecondPoint, 0.5);
                LastPoint[1] := 0;
                if FRandomOffset then
                  SetVector(LastPoint, (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                    LastPoint[1], (TXPlayer(TXGroups(Collection).FPlayer).RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
                FGameObjectsGrid.GetGameObject(Index, J).FMoveData.AddPoint(LastPoint);
              end;
          {$ENDIF}
          end;
        end
        else
        begin
          FFormationCandidates.Assign(FGameObjects);
        {$IFDEF FPC}
          CandList := FFormationCandidates.List;
          CandCount := FFormationCandidates.Count;
          for Index1 := 0 to CandCount - 2 do
          begin
            PrioI := TXGameObject(CandList^[Index1]).GetPriority;
            for Index2 := Index1 + 1 to CandCount - 1 do
            begin
              PrioJ := TXGameObject(CandList^[Index2]).GetPriority;
              if PrioI >= 500 then
              begin
                if PrioJ < PrioI then
                begin
                  SwapObj := CandList^[Index1];
                  CandList^[Index1] := CandList^[Index2];
                  CandList^[Index2] := SwapObj;
                  PrioI := PrioJ;
                end;
              end
              else if (PrioJ < 500) and (PrioJ > PrioI) then
              begin
                SwapObj := CandList^[Index1];
                CandList^[Index1] := CandList^[Index2];
                CandList^[Index2] := SwapObj;
                PrioI := PrioJ;
              end;
            end;
          end;
        {$ELSE}
          for Index1 := 0 to FFormationCandidates.Count - 2 do
            for Index2 := Index1 + 1 to FFormationCandidates.Count - 1 do
              if TXGameObject(FFormationCandidates.List^[Index1]).GetPriority >= 500 then
              begin
                if TXGameObject(FFormationCandidates.List^[Index2]).GetPriority <
                  TXGameObject(FFormationCandidates.List^[Index1]).GetPriority then
                  FFormationCandidates.Exchange(Index1, Index2);
              end
              else if TXGameObject(FFormationCandidates.List^[Index2]).GetPriority < 500 then
                if TXGameObject(FFormationCandidates.List^[Index2]).GetPriority >
                  TXGameObject(FFormationCandidates.List^[Index1]).GetPriority then
                  FFormationCandidates.Exchange(Index1, Index2);
        {$ENDIF}
          CandidateIndex := GetCountGameObjects - 1;
          if (CandidateIndex >= 1) and (TXGameObject(FFormationCandidates.List^[CandidateIndex]).GetPriority >= 500) then
            Dec(CandidateIndex);
          PlacementIndex := 1;
          I := 0;
          while I < CandidateIndex do
          begin
            Inc(PlacementIndex);
            I := I + Trunc(2 * Pi * FMinY * PlacementIndex / FMinX);
          end;
          Index1 := CandidateIndex - 1;
          for Index := 1 to PlacementIndex do
          begin
            Radius := Index * FMinY;
            I := Trunc(2 * Pi * Radius / FMinX);
            for J := 0 to I - 1 do
            begin
              LastPoint := VectorAdd(VectorScale(VectorRotateAroundY(FTargetDirection, J * (2 * Pi) / I), Radius), FTargetPosition);
              LastPoint[1] := 0;
              if FRandomOffset then
                SetVector(LastPoint, ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                  LastPoint[1], ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
              TXGameObject({$IFDEF FPC}CandList{$ELSE}FFormationCandidates.List{$ENDIF}^[Index1]).FMoveData.AddPoint(LastPoint);
              Dec(Index1);
              if Index1 < 1 then Break;
            end;
            if Index1 < 1 then Break;
          end;
          if TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).GetPriority >= 500 then
          begin
            LastPoint := FTargetPosition;
            LastPoint[1] := 0;
            if FRandomOffset then
              SetVector(LastPoint, ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetX + LastPoint[0],
                LastPoint[1], ({$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc - 0.5) * 2 * FOffsetY + LastPoint[2]);
            TXGameObject(FFormationCandidates.List^[GetCountGameObjects - 1]).FMoveData.AddPoint(LastPoint);
          end;
        end;

        if FSmoothPointsEnd then
        begin
        {$IFDEF FPC}
          ObjList := FGameObjects.List;
          ObjCount := FGameObjects.Count;
          for I := 0 to ObjCount - 1 do
            with TXGameObject(ObjList^[I]).FMoveData do
        {$ELSE}
          for I := 0 to GetCountGameObjects - 1 do
            with TXGameObject(FGameObjects.List^[I]).FMoveData do
        {$ENDIF}
            begin
              Clear := True;
              while (GetPointCount > 2) and Clear do
              begin
                FirstPoint := GetPointsInfo(GetPointCount - 1).Position;
                SecondPoint := GetPointsInfo(GetPointCount - 3).Position;
                FirstPoint[1] := 0;
                SecondPoint[1] := 0;
                if CheckLine(FirstPoint, SecondPoint, Step) then
                begin
                  if GetPointsInfo(GetPointCount - 2).GroupStep > 0 then
                    Clear := False
                  else DeletePoint(GetPointCount - 2);
                end
                else Clear := False;
              end;
            end;
        end;

        if FSmoothPointsStart then
        begin
        {$IFDEF FPC}
          ObjList := FGameObjects.List;
          ObjCount := FGameObjects.Count;
          for Index1 := 0 to ObjCount - 1 do
          begin
            GameObject := TXGameObject(ObjList^[Index1]);
            MoveData := GameObject.FMoveData;
            PtCount := MoveData.GetPointCount;
            if PtCount > 1 then
            begin
              Index := 0;
              Point := MoveData.GetPointsInfo(Index + 1).Position;
              A := GameObject.FPosition.GetAsAffineVector;
              while (Index < PtCount - 1) and (MoveData.GetPointsInfo(Index).GroupStep = 0) and
                CheckLine(A, Point, Step) do
              begin
                Inc(Index);
                if Index < PtCount - 1 then Point := MoveData.GetPointsInfo(Index + 1).Position;
              end;
              MoveData.SetCurrentPointIndex(Index);
              MoveData.FPathIndex := Index;
            end
            else if PtCount = 1 then
            begin
              MoveData.SetCurrentPointIndex(0);
              MoveData.FPathIndex := 0;
            end;
            MoveData.GetCurrentTargetPoint;
          end;
        {$ELSE}
          for Index1 := 0 to GetCountGameObjects - 1 do
          begin
            with TXGameObject(FGameObjects.List^[Index1]).FMoveData do
            begin
              if GetPointCount > 1 then
              begin
                Index := 0;
                Point := GetPointsInfo(Index + 1).Position;
                A := TXGameObject(FGameObjects.List^[Index1]).FPosition.GetAsAffineVector;
                while (Index < GetPointCount - 1) and (GetPointsInfo(Index).GroupStep = 0) and
                  CheckLine(A, Point, Step) do
                begin
                  Inc(Index);
                  if Index < GetPointCount - 1 then Point := GetPointsInfo(Index + 1).Position;
                end;
                SetCurrentPointIndex(Index);
                FPathIndex := Index;
              end
              else
              begin
                if GetPointCount = 1 then
                begin
                  SetCurrentPointIndex(0);
                  FPathIndex := 0;
                end;
              end;
              GetCurrentTargetPoint;
            end;
          end;
        {$ENDIF}
        end;

        if FNearestPoint then
        begin
        {$IFDEF FPC}
          for Index1 := MinY to MaxY do
            for Index2 := MinX to MaxX do
            begin
              GameObject := FGameObjectsGrid.GetGameObject(Index1, Index2);
              if GameObject <> nil then
              begin
                MoveData := GameObject.FMoveData;
                PtCount := MoveData.GetPointCount;
                if Integer(MoveData.FCurrentIndex) + 1 <= PtCount - 1 then
                begin
                  ObjPos := GameObject.FPosition.GetAsAffineVector;
                  BestDistSq := VectorDistance2XZ(ObjPos, MoveData.GetPointsInfo(MoveData.FCurrentIndex).Position);
                  for PlacementIndex := Integer(MoveData.FCurrentIndex) + 1 to PtCount - 1 do
                  begin
                    CandDistSq := VectorDistance2XZ(ObjPos, MoveData.GetPointsInfo(PlacementIndex).Position);
                    if CandDistSq < BestDistSq then
                    begin
                      MoveData.SetCurrentPointIndex(PlacementIndex);
                      MoveData.FPathIndex := PlacementIndex;
                      BestDistSq := CandDistSq;
                    end;
                  end;
                end;
                if not FExtPointsBuild then MoveData.PresetResolve;
              end;
            end;
        {$ELSE}
          for Index1 := MinY to MaxY do
            for Index2 := MinX to MaxX do
              if FGameObjectsGrid.GetGameObject(Index1, Index2) <> nil then
                with FGameObjectsGrid.GetGameObject(Index1, Index2) do
                begin
                  for PlacementIndex := Integer(FMoveData.FCurrentIndex) + 1 to FMoveData.GetPointCount - 1 do
                    if VectorDistance2XZ(FPosition.GetAsAffineVector, FMoveData.GetPointsInfo(PlacementIndex).Position) <
                      VectorDistance2XZ(FPosition.GetAsAffineVector,
                        FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position) then
                    begin
                      FMoveData.SetCurrentPointIndex(PlacementIndex);
                      FMoveData.FPathIndex := PlacementIndex;
                    end;
                  if not FExtPointsBuild then FMoveData.PresetResolve;
                end;
        {$ENDIF}
        end;

        if FExtPointsBuild then
        begin
          ExtraDistance := (MaxY - MinY + 1) * FExtPointsMinDist;
          if FFinalReflected then
          begin
            for Index1 := MinY to MaxY do
            begin
              for Index2 := MinX to MaxX do
              begin
                GameObject := FGameObjectsGrid.GetGameObject(Index1, Index2);
                if GameObject <> nil then
                begin
                  FirstPoint := GameObject.GetVirtualDirectionFromTrackPoint;
                  FirstPoint[1] := 0;
                  SecondPoint := GameObject.GetVirtualDirectionTransformed;
                  if ArcCos(VectorAngleCosine(FirstPoint, SecondPoint)) > FExtPointsAngle then
                  begin
                    OverrideDistance := {$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc * FExtPointsMaxDist - FExtPointsMaxDist / 2 + ExtraDistance;
                    if FExtPointsMinDist * 0.5 <= OverrideDistance then
                    begin
                      GameObject.FMoveData.SetExtPointEnabled(True);
                      GameObject.FMoveData.SetExtPoint(VectorAdd(GameObject.FPosition.GetAsAffineVector,
                        VectorScale({$IFDEF FPC}SecondPoint{$ELSE}GameObject.GetVirtualDirectionTransformed{$ENDIF}, OverrideDistance)));
                    end;
                  end;
                  GameObject.FMoveData.PresetResolve;
                end;
              end;
              ExtraDistance := ExtraDistance - FExtPointsMinDist;
            end;
          end
          else
            for Index1 := MaxY downto MinY do
            begin
              for Index2 := MaxX downto MinX do
              begin
                GameObject := FGameObjectsGrid.GetGameObject(Index1, Index2);
                if GameObject <> nil then
                begin
                  FirstPoint := GameObject.GetVirtualDirectionFromTrackPoint;
                  FirstPoint[1] := 0;
                  SecondPoint := GameObject.GetVirtualDirectionTransformed;
                  if ArcCos(VectorAngleCosine(FirstPoint, SecondPoint)) > FExtPointsAngle then
                  begin
                    OverrideDistance := {$IFDEF FPC}Player{$ELSE}TXPlayer(TXGroups(Collection).FPlayer){$ENDIF}.RandomFunc * FExtPointsMaxDist - FExtPointsMaxDist / 2 + ExtraDistance;
                    if FExtPointsMinDist * 0.5 <= OverrideDistance then
                    begin
                      GameObject.FMoveData.SetExtPointEnabled(True);
                      GameObject.FMoveData.SetExtPoint(VectorAdd(GameObject.FPosition.GetAsAffineVector,
                        VectorScale({$IFDEF FPC}SecondPoint{$ELSE}GameObject.GetVirtualDirectionTransformed{$ENDIF}, OverrideDistance)));
                    end;
                  end;
                  GameObject.FMoveData.PresetResolve;
                end;
              end;
              ExtraDistance := ExtraDistance - FExtPointsMinDist;
            end;
        end
        else if not FNearestPoint then
        begin
        {$IFDEF FPC}
          ObjList := FGameObjects.List;
          for Index1 := 0 to FGameObjects.Count - 1 do
            TXGameObject(ObjList^[Index1]).FMoveData.PresetResolve;
        {$ELSE}
          for Index1 := 0 to GetCountGameObjects - 1 do
            TXGameObject(FGameObjects.List^[Index1]).FMoveData.PresetResolve;
        {$ENDIF}
        end;
      end
      else
      begin
        FFindPath := False;
        FDirectPath := False;
      end;
    end;

    if FBVRayCastIntersected > 0 then
    begin
    {$IFDEF FPC}
      ObjList := FGameObjects.List;
      for Index1 := 0 to FGameObjects.Count - 1 do
      begin
        GameObject := TXGameObject(ObjList^[Index1]);
    {$ELSE}
      for Index1 := 0 to GetCountGameObjects - 1 do
      begin
        GameObject := TXGameObject(FGameObjects.List^[Index1]);
    {$ENDIF}
        StartPosition := GameObject.FPosition.GetAsAffineVector;
        if Integer(GameObject.FMoveData.FCurrentIndex) > -1 then
          EndPosition := GameObject.FMoveData.GetPointsInfo(GameObject.FMoveData.FCurrentIndex).Position
        else EndPosition := GameObject.FMoveData.GetPointsInfo(0).Position;
        if CheckLineSoft(StartPosition, EndPosition, PositionA) <> ctsNone then
        begin
          gProject.TerrainRayCast(StartPosition[0], StartPosition[2], Y);
          if Abs(Y - StartPosition[1]) < 1 then StartKind := 0
          else StartKind := 1;
          gProject.TerrainRayCast(EndPosition[0], EndPosition[2], EndPosition[1]);
          if gProject.FGameManager.RayTrace(nil,
            VectorCombine(EndPosition, YVector, 50), VectorCombine(EndPosition, YVector, -10), HitObject, PositionA) then
            EndKind := 1
          else EndKind := 0;
          if TXWorld(FCollisionInterface.World).FTrackNodes.GetActiveTrackNodeList.GetSimplePointsPath(StartPosition, EndPosition, True, StartKind, EndKind) then
          begin
            for Index2 := Integer(GameObject.FMoveData.FCurrentIndex) - 1 downto 0 do
              GameObject.FMoveData.DeletePoint(Index2);
            for Index2 := 0 to TXWorld(FCollisionInterface.World).FTrackNodes.GetActiveTrackNodeList.Path.Count - 1 do
              GameObject.FMoveData.InsertPoint(Index2, TXWorld(FCollisionInterface.World).FTrackNodes.GetActiveTrackNodeList.Path.Get(Index2));
            GameObject.FMoveData.SetCurrentPointIndex(0);
            GameObject.FMoveData.GetCurrentTargetPoint;
          end
          else
          begin
            GameObject.FMoveData.SetCurrentPointIndex(0);
            GameObject.FMoveData.GetCurrentTargetPoint;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $7B7D4C }

{ @routine $7BDCFC TXGroup_SetObjectsDirection }
procedure TXGroup.SetObjectsDirection(const Direction: TAffineVector);
var
  I: Integer;
  HorizontalDirection, WorldDirection, Cross: TAffineVector;
  Angle: Single;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  Obj: TXGameObject;
{$ENDIF}
begin
{$IFDEF FPC}
  ObjList := FGameObjects.List;
  if FDesignTime then
  begin
    HorizontalDirection := Direction;
    HorizontalDirection[1] := 0;
    for I := 0 to FGameObjects.Count - 1 do
    begin
      Obj := TXGameObject(ObjList^[I]);
      WorldDirection := Obj.GetVirtualDirectionTransformed;
      Angle := VectorAngleCosine(HorizontalDirection, WorldDirection);
      Angle := RadToDeg(ArcCos(Angle));
      SetVector(Cross, VectorCrossProduct(Direction, WorldDirection));
      if Cross[1] > 0 then
        Obj.VirtualTurn(Angle)
      else
        Obj.VirtualTurn(-Angle);
    end;
  end
  else
    for I := 0 to FGameObjects.Count - 1 do
    begin
      Obj := TXGameObject(ObjList^[I]);
      Obj.FMoveData.SetObservationRotatingMode(trmToTargetDirectionVector);
      Obj.FMoveData.FFacingOrigin := Direction;
    end;
{$ELSE}
  if FDesignTime then
  begin
    for I := 0 to GetCountGameObjects - 1 do
    begin
      HorizontalDirection := Direction;
      HorizontalDirection[1] := 0;
      WorldDirection := TXGameObject(FGameObjects.List^[I]).GetVirtualDirectionTransformed;
      Angle := VectorAngleCosine(HorizontalDirection, WorldDirection);
    Angle := RadToDeg(ArcCos(Angle));
      SetVector(Cross, VectorCrossProduct(Direction, WorldDirection));
      if Cross[1] > 0 then
        TXGameObject(FGameObjects.List^[I]).VirtualTurn(Angle)
      else
        TXGameObject(FGameObjects.List^[I]).VirtualTurn(-Angle);
    end;
  end
  else
    for I := 0 to GetCountGameObjects - 1 do
    begin
      TXGameObject(FGameObjects.List^[I]).FMoveData.SetObservationRotatingMode(trmToTargetDirectionVector);
      TXGameObject(FGameObjects.List^[I]).FMoveData.FFacingOrigin := Direction;
    end;
{$ENDIF}
  FPreviousTargetDirection := Direction;
end;
{ @end $7BDCFC }

function TXGroup.GetObjectsDirection: TAffineVector;
begin
  Result := FPreviousTargetDirection;
end;

{ @routine $7BDE58 TXGroup_SetMinX }
procedure TXGroup.SetMinX(Minx: Single);
begin
  if FMinX <> Minx then
    FFormationChanged := True;
  FMinX := Minx;
end;
{ @end $7BDE58 }

{ @routine $7BDE80 TXGroup_SetMinY }
procedure TXGroup.SetMinY(Miny: Single);
begin
  if FMinY <> Miny then
    FFormationChanged := True;
  FMinY := Miny;
end;
{ @end $7BDE80 }

{ @routine $7BDEA8 TXGroup_SetOffsetX }
procedure TXGroup.SetOffsetX(Offsetx: Single);
begin
  if FOffsetX <> Offsetx then
    FFormationChanged := True;
  FOffsetX := Offsetx;
end;
{ @end $7BDEA8 }

{ @routine $7BDED0 TXGroup_SetOffsety }
procedure TXGroup.SetOffsety(Offsety: Single);
begin
  if FOffsetY <> Offsety then
    FFormationChanged := True;
  FOffsetY := Offsety;
end;
{ @end $7BDED0 }

{ @routine $7BDEF8 TXGroup_SetRandomOffset }
procedure TXGroup.SetRandomOffset(Randomoffset: Boolean);
begin
  if Randomoffset <> FRandomOffset then
    FFormationChanged := True;
  FRandomOffset := Randomoffset;
end;
{ @end $7BDEF8 }

{ @routine $7BDF10 TXGroup_SetMovementMode }
procedure TXGroup.SetMovementMode(Value: TXMovementMode);
begin
  FMovementMode := Value;
end;
{ @end $7BDF10 }

{ @routine $7BDF18 TXGroup_SetAngle }
procedure TXGroup.SetAngle(Angle: Single);
begin
  FAngle := Angle;
end;
{ @end $7BDF18 }

{ @routine $7BDF28 TXGroup_GetNearestObject }
function TXGroup.GetNearestObject(Index: Integer): TObject;
begin
{$IFDEF FPC}
  if Cardinal(Index) < Cardinal(FNearestObjects.Count) then
    Result := TObject(FNearestObjects.List^[Index])
  else Result := nil;
{$ELSE}
  if (Index >= 0) and (Index < CountNearestObjects) then
    Result := TObject(FNearestObjects.List^[Index])
  else Result := nil;
{$ENDIF}
end;
{ @end $7BDF28 }

{ @routine $7BDF54 TXGroup_CountNearestObjects }
function TXGroup.CountNearestObjects: Integer;
begin
  Result := FNearestObjects.Count;
end;
{ @end $7BDF54 }

{ @routine $7BDF60 TXGroup_ClearNearestObjects }
procedure TXGroup.ClearNearestObjects;
begin
  FNearestObjects.Clear;
end;
{ @end $7BDF60 }

{ @routine $7BDF6C TXGroup_GetNearestObjectsInArea }
procedure TXGroup.GetNearestObjectsInArea(X, Y, Width, Height: Single);
var
  I: Integer;
begin
  ClearNearestObjects;
  TXPlayer(GetPlayer).GetSpacePartition.GetChildrenInArea(X - Width / 2, Y - Height / 2, X + Width / 2,
    Y + Height / 2, FNearestObjects);
  for I := FNearestObjects.Count - 1 downto 0 do
    if FNearestObjects.List^[I] = Self then FNearestObjects.Delete(I);
end;
{ @end $7BDF6C }

procedure TXGroup.GetNearestObjectsInCircle(X, Y, Radius: Single);
var
  I: Integer;
begin
  ClearNearestObjects;
  TXPlayer(GetPlayer).GetSpacePartition.GetChildrenInCircle(X, Y, Radius, FNearestObjects);
  for I := FNearestObjects.Count - 1 downto 0 do
    if FNearestObjects.List^[I] = Self then FNearestObjects.Delete(I);
end;

{ @routine $7BE014 TXGroup_SetPicked }
procedure TXGroup.SetPicked(Value: Boolean);
var
  Index: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
{$ENDIF}
begin
  if FPicked <> Value then
  begin
    FPicked := Value;
  {$IFDEF FPC}
    ObjList := FGameObjects.List;
    for Index := 0 to FGameObjects.Count - 1 do
      TXGameObject(ObjList^[Index]).FPicked := FPicked;
  {$ELSE}
    for Index := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.List^[Index]).FPicked := FPicked;
  {$ENDIF}
  end;
end;
{ @end $7BE014 }

{ @routine $7BE054 TXGroup_RebuildCmds }
procedure TXGroup.RebuildCmds;
var
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  ObjCmds: TXCmds;
{$ENDIF}
begin
  if not FNoRebuildCmds then
  begin
    FCmds.Clear;
  {$IFDEF FPC}
    ObjList := FGameObjects.List;
    for I := 0 to FGameObjects.Count - 1 do
    begin
      ObjCmds := TXGameObject(ObjList^[I]).GetCmds;
      if ObjCmds <> nil then
        FCmds.AddUniqueCmd(ObjCmds);
    end;
  {$ELSE}
    for I := 0 to GetCountGameObjects - 1 do
      if TXGameObject(FGameObjects.List^[I]).GetCmds <> nil then
        FCmds.AddUniqueCmd(TXGameObject(FGameObjects.List^[I]).GetCmds);
  {$ENDIF}
  end;
end;
{ @end $7BE054 }

{ @routine $7BE0B4 TXGroup_GetObjectExists }
function TXGroup.GetObjectExists(Basename: AnsiString): Boolean;
var
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
{$ENDIF}
begin
  Result := False;
{$IFDEF FPC}
  ObjList := FGameObjects.List;
  for I := 0 to FGameObjects.Count - 1 do
    if SameText(Basename, TXGameObject(ObjList^[I]).GetBaseName) then
    begin
      Result := True;
      Break;
    end;
{$ELSE}
  for I := 0 to GetCountGameObjects - 1 do
    if SameText(Basename, TXGameObject(FGameObjects.List^[I]).GetBaseName) then
    begin
      Result := True;
      Break;
    end;
{$ENDIF}
end;
{ @end $7BE0B4 }

{ @routine $7BE14C TXGroup_GetNearestObjectDistance }
function TXGroup.GetNearestObjectDistance(Obj: TXGameObject): TXGameObject;
var
  Nearest, Distance: Single;
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  Candidate: TXGameObject;
  ObjPos: TVector4f;
  DistSq: Single;
  NearestSq: Double;
{$ENDIF}
begin
  Result := nil;
  Nearest := 3.4e38;
{$IFDEF FPC}
  if Obj <> nil then
  begin
    ObjPos := Obj.AbsolutePositionAsAddress^;
    ObjList := FGameObjects.List;
    NearestSq := 1e76;
    for I := 0 to FGameObjects.Count - 1 do
    begin
      Candidate := TXGameObject(ObjList^[I]);
      if Candidate <> nil then
      begin
        DistSq := VectorDistance2(ObjPos, Candidate.AbsolutePositionAsAddress^);
        if (1.0 * DistSq) <= NearestSq then
        begin
          Distance := System.Sqrt(DistSq);
          if Distance < Nearest then
          begin
            Nearest := Distance;
            NearestSq := (1.0 * Nearest) * Nearest;
            Result := Candidate;
          end;
        end;
      end
      else if 0 < Nearest then
      begin
        Nearest := 0;
        NearestSq := 0;
        Result := nil;
      end;
    end;
  end;
{$ELSE}
  if Obj <> nil then
    for I := 0 to GetCountGameObjects - 1 do
    begin
      Distance := Obj.DistanceTo(TXGameObject(FGameObjects.List^[I]));
      if Distance < Nearest then
      begin
        Nearest := Distance;
        Result := TXGameObject(FGameObjects.List^[I]);
      end;
    end;
{$ENDIF}
end;
{ @end $7BE14C }

{ @routine $7BE1C0 TXGroup_GetTopLeftCoord }
function TXGroup.GetTopLeftCoord: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE1C0 }

{ @routine $7BE2AC TXGroup_GetTopRightCoord }
function TXGroup.GetTopRightCoord: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorAdd(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE2AC }

{ @routine $7BE398 TXGroup_GetBottomLeftCoord }
function TXGroup.GetBottomLeftCoord: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE398 }

{ @routine $7BE484 TXGroup_GetBottomRightCoord }
function TXGroup.GetBottomRightCoord: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorSubtract(FPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE484 }

{ @routine $7BE570 TXGroup_GetTopLeftCoordTarget }
function TXGroup.GetTopLeftCoordTarget: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorAdd(FTargetPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE570 }

{ @routine $7BE648 TXGroup_GetTopRightCoordTarget }
function TXGroup.GetTopRightCoordTarget: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorAdd(FTargetPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE648 }

{ @routine $7BE720 TXGroup_GetBottomLeftCoordTarget }
function TXGroup.GetBottomLeftCoordTarget: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorSubtract(FTargetPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE720 }

{ @routine $7BE7F8 TXGroup_GetBottomRightCoordTarget }
function TXGroup.GetBottomRightCoordTarget: TAffineVector;
var
  Forward, Side: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
begin
  Forward := VectorNormalize(FTargetDirection);
  Side := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  HalfX := (MinX + MaxX) / 2;
  HalfY := (MinY + MaxY) / 2;
  Result := VectorAdd(VectorSubtract(FTargetPosition,
    VectorScale(Forward, HalfY * FMinY)), VectorScale(Side, HalfX * FMinX));
end;
{ @end $7BE7F8 }

{ @routine $7BE8D0 TXGroup_GetDistanceTarget }
function TXGroup.GetDistanceTarget(Other: TXGroup): Single;
var
  A, B: TQuad;
  Distance: Single;
  I, J: Integer;
{$IFDEF FPC}
  Forward, Left, Right, FwdVec, LeftVec, RightVec, FrontPos, BackPos: TAffineVector;
  HalfX, HalfY: Single;
{$ENDIF}
begin
  Result := 3.4e38;
{$IFDEF FPC}
  Forward := VectorNormalize(FTargetDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  HalfX := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  HalfY := (FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) / 2;
  FwdVec := VectorScale(Forward, HalfY * FMinY);
  LeftVec := VectorScale(Left, HalfX * FMinX);
  RightVec := VectorScale(Right, HalfX * FMinX);
  FrontPos := VectorAdd(FTargetPosition, FwdVec);
  BackPos := VectorSubtract(FTargetPosition, FwdVec);
  A[0] := VectorAdd(FrontPos, LeftVec);
  A[1] := VectorAdd(FrontPos, RightVec);
  A[2] := VectorAdd(BackPos, RightVec);
  A[3] := VectorAdd(BackPos, LeftVec);

  Forward := VectorNormalize(Other.FTargetDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  HalfX := (Other.FGameObjectsGrid.MinX + Other.FGameObjectsGrid.MaxX) / 2;
  HalfY := (Other.FGameObjectsGrid.MinY + Other.FGameObjectsGrid.MaxY) / 2;
  FwdVec := VectorScale(Forward, HalfY * Other.FMinY);
  LeftVec := VectorScale(Left, HalfX * Other.FMinX);
  RightVec := VectorScale(Right, HalfX * Other.FMinX);
  FrontPos := VectorAdd(Other.FTargetPosition, FwdVec);
  BackPos := VectorSubtract(Other.FTargetPosition, FwdVec);
  B[0] := VectorAdd(FrontPos, LeftVec);
  B[1] := VectorAdd(FrontPos, RightVec);
  B[2] := VectorAdd(BackPos, RightVec);
  B[3] := VectorAdd(BackPos, LeftVec);

  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
    Result := 0
  else if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
    Result := 0
  else
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        Distance := SegmentSegmentDistance(A[I], A[(I + 1) and 3], B[J], B[(J + 1) and 3]);
        if Distance < Result then
        begin
          Result := Distance;
          if Result = 0 then Exit;
        end;
      end;
{$ELSE}
  A[0] := GetTopLeftCoordTarget;
  A[1] := GetTopRightCoordTarget;
  A[2] := GetBottomRightCoordTarget;
  A[3] := GetBottomLeftCoordTarget;
  B[0] := Other.GetTopLeftCoordTarget;
  B[1] := Other.GetTopRightCoordTarget;
  B[2] := Other.GetBottomRightCoordTarget;
  B[3] := Other.GetBottomLeftCoordTarget;
  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
    Result := 0
  else if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
    Result := 0
  else
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        Distance := SegmentSegmentDistance(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
        if Distance < Result then
          Result := Distance;
      end;
{$ENDIF}
end;
{ @end $7BE8D0 }

{ @routine $7BEAC4 TXGroup_GetAbsoluteHeight }
function TXGroup.GetAbsoluteHeight: Single;
var
  MinY, MaxY: Integer;
begin
  MinY := FGameObjectsGrid.MinY;
  MaxY := FGameObjectsGrid.MaxY;
  Result := (MaxY - MinY + 1) * FMinY;
end;
{ @end $7BEAC4 }

{ @routine $7BEAEC TXGroup_GetAbsoluteWidth }
function TXGroup.GetAbsoluteWidth: Single;
var
  MinX, MaxX: Integer;
begin
  MinX := FGameObjectsGrid.MinX;
  MaxX := FGameObjectsGrid.MaxX;
  Result := (MaxX - MinX + 1) * FMinX;
end;
{ @end $7BEAEC }

{ @routine $7BEB14 TXGroup_GetFastDistance }
function TXGroup.GetFastDistance(Other: TXGroup): Single;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Result := VectorDistance2D(FPosition, Other.FPosition);
end;
{ @end $7BEB14 }

{ @routine $7BEB40 TXGroup_GetDistance }
function TXGroup.GetDistance(Other: TXGroup): Single;
var
  A, B: TQuad;
  OtherDistance, Distance: Single;
  I, J: Integer;
{$IFDEF FPC}
  Forward, Left, Right, FwdVec, LeftVec, RightVec, FrontPos, BackPos: TAffineVector;
  HalfX, HalfY: Single;
{$ENDIF}
begin
  Result := 3.4e38;
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
{$IFDEF FPC}
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  HalfX := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  HalfY := (FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) / 2;
  FwdVec := VectorScale(Forward, HalfY * FMinY);
  LeftVec := VectorScale(Left, HalfX * FMinX);
  RightVec := VectorScale(Right, HalfX * FMinX);
  FrontPos := VectorAdd(FPosition, FwdVec);
  BackPos := VectorSubtract(FPosition, FwdVec);
  A[0] := VectorAdd(FrontPos, LeftVec);
  A[1] := VectorAdd(FrontPos, RightVec);
  A[2] := VectorAdd(BackPos, RightVec);
  A[3] := VectorAdd(BackPos, LeftVec);

  if Other.FMovementGameObjects > 0 then
    Forward := VectorNormalize(Other.FDirection)
  else
    Forward := VectorNormalize(Other.FTargetDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  HalfX := (Other.FGameObjectsGrid.MinX + Other.FGameObjectsGrid.MaxX) / 2;
  HalfY := (Other.FGameObjectsGrid.MinY + Other.FGameObjectsGrid.MaxY) / 2;
  FwdVec := VectorScale(Forward, HalfY * Other.FMinY);
  LeftVec := VectorScale(Left, HalfX * Other.FMinX);
  RightVec := VectorScale(Right, HalfX * Other.FMinX);
  FrontPos := VectorAdd(Other.FPosition, FwdVec);
  BackPos := VectorSubtract(Other.FPosition, FwdVec);
  B[0] := VectorAdd(FrontPos, LeftVec);
  B[1] := VectorAdd(FrontPos, RightVec);
  B[2] := VectorAdd(BackPos, RightVec);
  B[3] := VectorAdd(BackPos, LeftVec);

  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
    Result := 0
  else if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
    Result := 0
  else
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        Distance := SegmentSegmentDistance(A[I], A[(I + 1) and 3], B[J], B[(J + 1) and 3]);
        if Distance < Result then
        begin
          Result := Distance;
          if Result = 0 then Exit;
        end;
      end;
{$ELSE}
  A[0] := GetTopLeftCoord;
  A[1] := GetTopRightCoord;
  A[2] := GetBottomRightCoord;
  A[3] := GetBottomLeftCoord;
  B[0] := Other.GetTopLeftCoord;
  B[1] := Other.GetTopRightCoord;
  B[2] := Other.GetBottomRightCoord;
  B[3] := Other.GetBottomLeftCoord;
  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
    Result := 0
  else if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
    Result := 0
  else
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        Distance := SegmentSegmentDistance(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
        if Distance < Result then
          Result := Distance;
      end;
{$ENDIF}
end;
{ @end $7BEB40 }

{ @routine $7BED44 TXGroup_GetCircularRadius }
function TXGroup.GetCircularRadius: Single;
var
  Count, Ring, Placed: Integer;
begin
  Count := GetCountGameObjects - 1;
  if Count >= 1 then
    Dec(Count);
  Ring := 1;
  Placed := 0;
  while Placed < Count do
  begin
    Inc(Ring);
    Placed := Placed + Trunc(2 * Pi * FMinY * Ring / FMinX);
  end;
  Result := Ring * FMinY;
end;
{ @end $7BED44 }

{ @routine $7BEDC0 TXGroup_IsIntersection }
function TXGroup.IsIntersection(Position, OtherPosition, Direction, OtherDirection: TAffineVector; Other: TXGroup): Boolean;
var
  Corner, Edge: Integer;
  OtherWidth, OtherHeight, Width, Height, Distance, Radius, OtherRadius: Single;
  Corners, OtherCorners, ScaledCorners, ScaledOtherCorners: TQuad;
  Right, Delta, Center, OtherRight: TAffineVector;
begin
  FastCalcCentralPosition;
  Other.FastCalcCentralPosition;
  Right := Direction;
  RotateVector(Right, YVector, Pi / 2);
  OtherRight := OtherDirection;
  RotateVector(OtherRight, YVector, Pi / 2);
  if FCircularBuilded and Other.FCircularBuilded then
  begin
    Radius := GetCircularRadius * FIntersectionKoef;
    OtherRadius := Other.GetCircularRadius * Other.FIntersectionKoef;
    if Radius + OtherRadius > VectorDistance2D(Position, OtherPosition) then
      Result := True
    else
      Result := False;
    Exit;
  end;
  if not (FCircularBuilded or Other.FCircularBuilded) then
  begin
    OtherWidth := Other.FGameObjectsGrid.Width * Other.FMinX;
    OtherHeight := Other.FGameObjectsGrid.Height * Other.FMinY;
    Width := FGameObjectsGrid.Width * FMinX;
    Height := FGameObjectsGrid.Height * FMinY;
    Corners[0] := VectorAdd(Position, VectorScale(Right, Width / 2));
    Corners[1] := VectorAdd(Corners[0], VectorScale(Direction, -Height));
    Corners[2] := VectorAdd(Corners[1], VectorScale(Right, -Width));
    Corners[3] := VectorAdd(Corners[2], VectorScale(Direction, Height));
    Center := VectorCombine(Corners[0], Corners[2], 0.5, 0.5);
    for Corner := 0 to 3 do
    begin
      Delta := VectorSubtract(Corners[Corner], Center);
      ScaledCorners[Corner] := VectorAdd(Center, VectorScale(Delta, FIntersectionKoef));
    end;
    OtherCorners[0] := VectorAdd(OtherPosition, VectorScale(OtherRight, OtherWidth / 2));
    OtherCorners[1] := VectorAdd(OtherCorners[0], VectorScale(OtherDirection, -OtherHeight));
    OtherCorners[2] := VectorAdd(OtherCorners[1], VectorScale(OtherRight, -OtherWidth));
    OtherCorners[3] := VectorAdd(OtherCorners[2], VectorScale(OtherDirection, OtherHeight));
    Center := VectorCombine(OtherCorners[0], OtherCorners[2], 0.5, 0.5);
    for Corner := 0 to 3 do
    begin
      Delta := VectorSubtract(OtherCorners[Corner], Center);
      ScaledOtherCorners[Corner] := VectorAdd(Center, VectorScale(Delta, Other.FIntersectionKoef));
    end;
    if QuadranglesDistance(ScaledCorners, ScaledOtherCorners) < XMath.Epsilon then
      Result := True
    else
      Result := False;
  end
  else
  begin
    if FCircularBuilded then
    begin
      Radius := GetCircularRadius * FIntersectionKoef;
      OtherWidth := Other.FGameObjectsGrid.Width * Other.FMinX;
      OtherHeight := Other.FGameObjectsGrid.Height * Other.FMinY;
      Corners[0] := VectorAdd(OtherPosition, VectorScale(OtherRight, OtherWidth / 2));
      Corners[1] := VectorAdd(Corners[0], VectorScale(OtherDirection, -OtherHeight));
      Corners[2] := VectorAdd(Corners[1], VectorScale(OtherRight, -OtherWidth));
      Corners[3] := VectorAdd(Corners[2], VectorScale(OtherDirection, OtherHeight));
      Center := VectorCombine(Corners[0], Corners[2], 0.5, 0.5);
      for Edge := 0 to 3 do
      begin
        Delta := VectorSubtract(Corners[Edge], Center);
        ScaledCorners[Edge] := VectorAdd(Center, VectorScale(Delta, Other.FIntersectionKoef));
      end;
      Center := Position;
    end
    else if Other.FCircularBuilded then
    begin
      Radius := Other.GetCircularRadius * Other.FIntersectionKoef;
      Width := FGameObjectsGrid.Width * FMinX;
      Height := FGameObjectsGrid.Height * FMinY;
      Corners[0] := VectorAdd(Position, VectorScale(Right, Width / 2));
      Corners[1] := VectorAdd(Corners[0], VectorScale(Direction, -Height));
      Corners[2] := VectorAdd(Corners[1], VectorScale(Right, -Width));
      Corners[3] := VectorAdd(Corners[2], VectorScale(Direction, Height));
      Center := VectorCombine(Corners[0], Corners[2], 0.5, 0.5);
      for Corner := 0 to 3 do
      begin
        Delta := VectorSubtract(Corners[Corner], Center);
        ScaledCorners[Corner] := VectorAdd(Center, VectorScale(Delta, FIntersectionKoef));
      end;
      Center := OtherPosition;
    end;
    Result := False;
    // This native mixed-shape path tests the original, unscaled corners.
    if IsPointInQuadrangle(Corners[0], Corners[1], Corners[2], Corners[3], Center[0], Center[2]) = 1 then
      Result := True;
    if not Result then
      for Corner := 0 to 3 do
      begin
        Distance := PointSegmentDistance(Center, Corners[Corner], Corners[(Corner + 1) mod 4]);
        if Distance < Radius then
        begin
          Result := True;
          Exit;
        end;
      end;
  end;
end;
{ @end $7BEDC0 }

{ @routine $7BF7F0 TXGroup_GetRelativeQuarterPointExt }
function TXGroup.GetRelativeQuarterPointExt(X, Z, Angle: Single): TXRelativeQuarter;
var
  Position, Point, Delta, Direction: TAffineVector;
  Dot, CrossY: Single;
  Cross: TAffineVector;
begin
  if Angle > 90 then
    Angle := 90;
  Position := FPosition;
  Position[1] := 0;
  Point[0] := X;
  Point[1] := 0;
  Point[2] := Z;
  Direction := FDirection;
  Delta := VectorSubtract(Point, Position);
  NormalizeVector(Direction);
  NormalizeVector(Delta);
  Dot := VectorDotProduct(Direction, Delta);
  Cross := VectorCrossProduct(Direction, Delta);
  CrossY := Cross[1];
  if Cos(OSWGeometry.DegToRad(Angle * 0.5)) < Dot then
    Result := rqFront
  else if Cos(OSWGeometry.DegToRad(180 - Angle * 0.5)) > Dot then
    Result := rqBack
  else if CrossY < 0 then
    Result := rqRight
  else
    Result := rqLeft;
end;
{ @end $7BF7F0 }

{ @routine $7BF904 TXGroup_GetRelativeQuarterExt }
function TXGroup.GetRelativeQuarterExt(Other: TXGroup; Angle: Single): TXRelativeQuarter;
var
  RightPoint, LeftPoint, Left, Right, Direction: TAffineVector;
  HalfX, HalfY: Single;
  MinX, MaxX, MinY, MaxY: Integer;
{$IFDEF FPC}
  CosAngle, HalfWidth: Single;
{$ENDIF}
begin
  if Other <> nil then
  begin
  {$IFDEF FPC}
    MinX := FGameObjectsGrid.MinX;
    MaxX := FGameObjectsGrid.MaxX;
    HalfX := (MinX + MaxX) / 2;
    HalfWidth := HalfX * FMinX;
    CosAngle := Cos(OSWGeometry.DegToRad(Angle));
    Direction := VectorNormalize(FDirection);
    Right := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
    RightPoint := VectorAdd(FPosition, VectorScale(Right, HalfWidth));
    if VectorAngleCosine(Right, VectorSubtract(Other.FPosition, RightPoint)) >= CosAngle then
      Result := rqLeft
    else
    begin
      Left := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
      LeftPoint := VectorAdd(FPosition, VectorScale(Left, HalfWidth));
      if VectorAngleCosine(Left, VectorSubtract(Other.FPosition, LeftPoint)) >= CosAngle then
        Result := rqRight
      else if VectorAngleCosine(Direction, VectorSubtract(Other.FPosition, FPosition)) >= 0 then
        Result := rqFront
      else
        Result := rqBack;
    end;
  {$ELSE}
    MinX := FGameObjectsGrid.MinX;
    MaxX := FGameObjectsGrid.MaxX;
    MinY := FGameObjectsGrid.MinY;
    MaxY := FGameObjectsGrid.MaxY;
    HalfX := (MinX + MaxX) / 2;
    HalfY := (MinY + MaxY) / 2;
    Direction := VectorNormalize(FDirection);
    Left := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
    Right := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
    RightPoint := VectorAdd(FPosition, VectorScale(Right, HalfX * FMinX));
    LeftPoint := VectorAdd(FPosition, VectorScale(Left, HalfX * FMinX));
    if IsPointInFOV(RightPoint, Right, Angle, Other.FPosition) then
      Result := rqLeft
    else if IsPointInFOV(LeftPoint, Left, Angle, Other.FPosition) then
      Result := rqRight
    else if VectorAngleCosine(Direction, VectorSubtract(Other.FPosition, FPosition)) >= 0 then
      Result := rqFront
    else
      Result := rqBack;
  {$ENDIF}
  end
  else
    Result := rqFront;
end;
{ @end $7BF904 }

{ @routine $7BFA38 TXGroup_GetRetreatVector }
function TXGroup.GetRetreatVector(EnemyRange, Distance: Single): TAffineVector;
var
  Count: Integer;
  Direction, Start, Finish: TAffineVector;
  DistanceForward, DistanceLeft, DistanceRight: Single;
  ForwardPoint, LeftPoint, RightPoint: TAffineVector;
  I: Integer;
  Group: TXGroup;
{$IFDEF FPC}
  EnemyCount, Base: Integer;
  EnemyList: PPointerObjectList;
{$ENDIF}
begin
  Count := 0;
  Result := FPosition;
  Direction := NullVector;
{$IFDEF FPC}
  EnemyCount := FEnemyGroups.Count shr 2;
  if EnemyCount > 0 then
  begin
    EnemyList := FEnemyGroups.List;
    Base := 0;
    for I := 0 to EnemyCount - 1 do
    begin
      Group := TXGroup(EnemyList^[Base]);
      if (PSingle(@EnemyList^[Base + 1])^ <= EnemyRange) and (Group.FTagControl <> 8) then
      begin
        Direction := VectorAdd(VectorInvDirection(FPosition, Group.FPosition), Direction);
        Inc(Count);
      end;
      Inc(Base, 4);
    end;
  end;
{$ELSE}
  for I := 0 to CountOfEnemyGroup - 1 do
  begin
    Group := GetEnemyGroupHandle(I);
    if (GetEnemyGroupDist(I) <= EnemyRange) and (Group.FTagControl <> 8) then
    begin
      Direction := VectorAdd(VectorInvDirection(FPosition, Group.FPosition), Direction);
      Count := Count + 1;
    end;
  end;
{$ENDIF}
  if Count <> 0 then
    Direction := VectorNormalize(VectorScale(Direction, 1 / Count))
  else
    Direction := VectorNegate(FDirection);
  Start := FPosition;
  Finish := VectorAdd(FPosition, VectorScale(Direction, Distance));
  if CheckLine(Start, Finish, 1) then
    Result := Finish
  else
  begin
    ForwardPoint := TestLine(FPosition, Direction, Distance, 1);
    LeftPoint := TestLine(FPosition, VectorRotateAroundY(Direction, Pi / 4), Distance, 1);
    RightPoint := TestLine(FPosition, VectorRotateAroundY(Direction, -Pi / 4), Distance, 1);
    DistanceForward := VectorDistance2D(FPosition, ForwardPoint);
    DistanceLeft := VectorDistance2D(FPosition, LeftPoint);
    DistanceRight := VectorDistance2D(FPosition, RightPoint);
    if (DistanceForward >= DistanceLeft) and (DistanceForward >= DistanceRight) then
      Result := ForwardPoint
    else if (DistanceLeft >= DistanceForward) and (DistanceLeft >= DistanceRight) then
      Result := LeftPoint
    else
      Result := RightPoint;
  end;
end;
{ @end $7BFA38 }

{ @routine $7BFC9C TXGroup_GetRadius }
function TXGroup.GetRadius: Single;
var
  FrontLeft, FrontRight, BackLeft: TAffineVector;
  HalfWidth, HalfDepth: Single;
{$IFDEF FPC}
  Forward, Left, Right, FwdVec, LeftVec, FrontPos: TAffineVector;
  HalfX, HalfY: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  if FMovementGameObjects > 0 then
    Forward := VectorNormalize(FDirection)
  else
    Forward := VectorNormalize(FTargetDirection);
  Left := VectorNormalize(VectorRotateAroundY(Forward, Pi / 2));
  Right := VectorNormalize(VectorRotateAroundY(Forward, -Pi / 2));
  HalfX := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  HalfY := (FGameObjectsGrid.MinY + FGameObjectsGrid.MaxY) / 2;
  FwdVec := VectorScale(Forward, HalfY * FMinY);
  LeftVec := VectorScale(Left, HalfX * FMinX);
  FrontPos := VectorAdd(FPosition, FwdVec);
  FrontLeft := VectorAdd(FrontPos, LeftVec);
  FrontRight := VectorAdd(FrontPos, VectorScale(Right, HalfX * FMinX));
  BackLeft := VectorAdd(VectorSubtract(FPosition, FwdVec), LeftVec);
{$ELSE}
  FrontLeft := GetTopLeftCoord;
  FrontRight := GetTopRightCoord;
  BackLeft := GetBottomLeftCoord;
{$ENDIF}
  HalfWidth := VectorDistance(FrontLeft, FrontRight) / 2;
  HalfDepth := VectorDistance(FrontLeft, BackLeft) / 2;
  Result := Sqrt(Sqr(HalfWidth) + Sqr(HalfDepth));
end;
{ @end $7BFC9C }

{ @routine $7BFD1C TXGroup_SetStateTargetAngle }
procedure TXGroup.SetStateTargetAngle(Angle: Single);
begin
  FSTArrowAngle := Angle;
end;
{ @end $7BFD1C }

{ @routine $7BFD2C TXGroup_GetGameObjectIndex }
function TXGroup.GetGameObjectIndex(Obj: TXGameObject): Integer;
begin
  Result := FGameObjects.IndexOf(Obj);
end;
{ @end $7BFD2C }

{ @routine $7BFD38 TXGroup_GameObjectMovementModeChanged }
procedure TXGroup.GameObjectMovementModeChanged(Obj: TXGameObject; Mode: TXMovementMode);
begin
  if (Obj.FMoveData.FMode <> mmNone) and (Mode = mmNone) then
  begin
    if FMovementGameObjects > 0 then
    begin
      FMovementGameObjects := FMovementGameObjects - 1;
      if FMovementGameObjects = 0 then FLastMovementTime := gProject.Time;
    end;
  end
  else if (Obj.FMoveData.FMode = mmNone) and (Mode <> mmNone) then
    FMovementGameObjects := FMovementGameObjects + 1;
end;
{ @end $7BFD38 }

{ @routine $7BFD90 TXGroup_GameObjectAlignReached }
procedure TXGroup.GameObjectAlignReached(GameObject: TXGameObject; Step: Integer);
begin
  if Step = FAlignIndex then
  begin
    Inc(FAlignCount);
    if FGameObjects.Count <= FAlignCount then
    begin
      Inc(FAlignIndex);
      FAlignCount := 0;
      FUnitMinAlign := nil;
      FUnitMaxAlign := nil;
    end;
  end;
end;
{ @end $7BFD90 }

{ @routine $7BFDCC TXGroup_GameObjectCollectingReached }
procedure TXGroup.GameObjectCollectingReached(GameObject: TXGameObject; Step: Integer);
var
  Index, PointIndex: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
  MoveData: TXTrackPoint;
{$ENDIF}
begin
  if FMakeCollectingPoints then
  begin
    FStateCollectingCounter := FStateCollectingCounter + 1;
    if FGameObjects.Count <= FStateCollectingCounter then
    begin
      FCollectingIndex := FCollectingIndex + 1;
      FAlignIndex := FCollectingIndex;
      FUnitMinAlign := nil;
      FUnitMaxAlign := nil;
    {$IFDEF FPC}
      ObjList := FGameObjects.List;
      for Index := 0 to FGameObjects.Count - 1 do
      begin
        MoveData := TXGameObject(ObjList^[Index]).FMoveData;
        PointIndex := MoveData.GetCollectingIndex(Step);
        if PointIndex >= 0 then
          MoveData.SetCurrentPointIndexAfter(PointIndex);
      end;
    {$ELSE}
      for Index := 0 to FGameObjects.Count - 1 do
      begin
        PointIndex := TXGameObject(FGameObjects.Get(Index)).FMoveData.GetCollectingIndex(Step);
        if PointIndex >= 0 then
          TXGameObject(FGameObjects.List^[Index]).FMoveData.SetCurrentPointIndexAfter(PointIndex);
      end;
    {$ENDIF}
      DoCollectingReached(Step);
    end;
  end;
end;
{ @end $7BFDCC }

{ @routine $7BFE68 TXGroup_GameObjectCollectingTestChanged }
procedure TXGroup.GameObjectCollectingTestChanged(Obj: TXGameObject);
begin
  if FMakeCollectingPoints and Obj.FMoveData.IsGreenPointIndex and (FStateCollectingCounter > 0) then
  begin
    Dec(FStateCollectingCounter);
    if FGameObjects.Count <= FStateCollectingCounter then
      DoCollectingReached(Obj.FMoveData.GetPointsInfo(Obj.FMoveData.FCurrentIndex - 1).GroupStep);
  end;
end;
{ @end $7BFE68 }

{ @routine $7BFEC4 TXGroup_DoCollectingReached }
procedure TXGroup.DoCollectingReached(Step: Integer);
begin
  FStateCollectingCounter := 0;
  ExecuteState(FOnStateCollectingPointReached);
end;
{ @end $7BFEC4 }

{ @routine $7BFED8 TXGroup_SetDirectPosDir }
procedure TXGroup.SetDirectPosDir(const Position, Direction: TAffineVector);
begin
  FTargetPosition := Position;
  FTargetDirection := Direction;
end;
{ @end $7BFED8 }

{ @routine $7BFF00 TXGroup_SetDirectCentralPosDir }
procedure TXGroup.SetDirectCentralPosDir(const Position, Direction: TAffineVector);
begin
  FPosition := Position;
  FDirection := Direction;
  FPositionUpdateTime := gProject.Time;
end;
{ @end $7BFF00 }

{ @routine $7BFF48 TXGroup_SetVisible }
procedure TXGroup.SetVisible(Visible: Boolean);
var
  I: Integer;
{$IFDEF FPC}
  ObjList: PPointerObjectList;
{$ENDIF}
begin
  if Visible <> FVisible then
  begin
    FVisible := Visible;
  {$IFDEF FPC}
    ObjList := FGameObjects.List;
    for I := 0 to FGameObjects.Count - 1 do
      TXGameObject(ObjList^[I]).SetVisible(FVisible);
  {$ELSE}
    for I := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.List^[I]).SetVisible(FVisible);
  {$ENDIF}
  end;
end;
{ @end $7BFF48 }

{ @routine $7BFF88 TXGroup_ResetLastTimeFastCalcCentralPosition }
procedure TXGroup.ResetLastTimeFastCalcCentralPosition;
begin
  FPositionUpdateTime := 0;
end;
{ @end $7BFF88 }

{ @routine $7BFF98 TXGroup_SetPositionTrackPoints }
procedure TXGroup.SetPositionTrackPoints(const Position: TAffineVector; Nodes: TXTrackNodeList);
begin
  FFindPath := False;
  FDirectPath := False;
  FOverrideFormationPath := Nodes.Path;
  if CheckLine(FPosition, Position, 0.5) then
  begin
    FOverrideFormationPath.Clear;
    FOverrideFormationPath.Add(FPosition);
    FOverrideFormationPath.Add(Position);
    FDirectPath := True;
    if FDirectPathColPointCancel then FMakeCollectingPoints := False;
  end
  else Nodes.GetPointsGroupPath(Self, FPosition, Position);
  if FOverrideFormationPath.Count > 0 then
  begin
    FFindPath := True;
    SetPosition(Position);
  end;
  FOverrideFormationPath := nil;
end;
{ @end $7BFF98 }

{ @routine $7C0044 TXGroups_Assign }
procedure TXGroups.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $7C0044 }

{ @routine $7C004C TXGroups_GetStateMachine }
function TXGroups.GetStateMachine: TXStateMachine;
begin
  if TXPlayer(FPlayer) <> nil then Result := TXPlayer(FPlayer).FGroupsStateMachine
  else Result := nil;
end;
{ @end $7C004C }

{ @routine $7C005C TXGroups_GetInterval }
function TXGroups.GetInterval: Integer;
begin
  if TXPlayer(FPlayer) <> nil then Result := TXPlayer(FPlayer).FGroupsStateMachineInterval
  else Result := 100;
end;
{ @end $7C005C }

{ @routine $7C0070 TXGroups_GetDateTimeManager }
function TXGroups.GetDateTimeManager: TXDateTimeManager;
begin
  if Assigned(TXPlayer(FPlayer)) then Result := TXPlayer(FPlayer).GetDateTimeManager else Result := nil;
end;
{ @end $7C0070 }

{ @routine $7C0084 TXGroups_Create }
constructor TXGroups.Create(APlayer: TObject);
begin
  inherited Create(TXGroup);
  FPlayer := APlayer;
end;
{ @end $7C0084 }

{ @routine $7C00C8 TXGroups_Destroy }
destructor TXGroups.Destroy;
begin
  inherited Destroy;
end;
{ @end $7C00C8 }

procedure TXGroups.SetItems(Index: Integer; Value: TXGroup);
begin
  inherited Items[Index] := Value;
end;

{ @routine $7C00F0 TXGroups_GetItems }
function TXGroups.GetItems(Index: Integer): TXGroup;
begin
  Result := TXGroup(inherited GetItem(Index));
end;
{ @end $7C00F0 }

{ @routine $7C0104 TXGroups_GetGroupByName }
function TXGroups.GetGroupByName(Name: AnsiString): TXGroup;
var
  I: Integer;
{$IFDEF FPC}
  Group: TXGroup;
{$ENDIF}
begin
  Result := nil;
{$IFDEF FPC}
  for I := 0 to Count - 1 do
  begin
    Group := GetItems(I);
    if SameText(Group.FGroupName, Name) then
    begin
      Result := Group;
      Break;
    end;
  end;
{$ELSE}
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FGroupName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
{$ENDIF}
end;
{ @end $7C0104 }

{ @routine $7C0190 TXGroups_Add }
function TXGroups.Add: TXGroup;
begin
  Result := inherited Add as TXGroup;
end;
{ @end $7C0190 }

function TXGroups.FindItemID(ID: Integer): TXGroup;
begin
  Result := inherited FindItemID(ID) as TXGroup;
end;

{ @routine $7C01A8 TXGroups_DoProgress }
procedure TXGroups.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
{$IFDEF FPC}
  GroupCount: Integer;
  DateTimeMgr: TXDateTimeManager;
  ScaledDeltaMs: Double;
  Group: TXGroup;
  Remainder: Single;
{$ENDIF}
begin
{$IFDEF FPC}
  GroupCount := Count;
  if GroupCount <= 0 then Exit;
  DateTimeMgr := GetDateTimeManager;
  if DateTimeMgr = nil then Exit;
  ScaledDeltaMs := Times.DeltaTime * 1000 * DateTimeMgr.GetCurrentIntervalFactor;
  for I := 0 to GroupCount - 1 do
  begin
    Group := GetItems(I);
    if Group.FEnabled and Assigned(Group.FStateMachine) then
    begin
      Group.FDeltaTime := Group.FDeltaTime + ScaledDeltaMs / Group.FInterval;
      if Group.FDeltaTime > 1 then
      begin
        Remainder := Frac(Group.FDeltaTime);
        if Group.FStateMachine.FCurrentState <> nil then
        begin
          Group.StateMachineEvaluate;
          DateTimeMgr := GetDateTimeManager;
          if DateTimeMgr = nil then
          begin
            Group.FDeltaTime := Remainder;
            Exit;
          end;
          ScaledDeltaMs := Times.DeltaTime * 1000 * DateTimeMgr.GetCurrentIntervalFactor;
        end;
        Group.FDeltaTime := Remainder;
      end;
    end;
  end;
{$ELSE}
  for I := 0 to Count - 1 do GetItems(I).DoProgress(Times);
{$ENDIF}
end;
{ @end $7C01A8 }

{ @routine $7C01DC TXGroups_LoadFromBinStream }
procedure TXGroups.LoadFromBinStream(Stream: TStream; Version: Byte);
var
  GroupCount, I: Integer;
  Group: TXGroup;
begin
  if Stream <> nil then
  begin
    Clear;
    LoadStrStream(Stream);
    Stream.Read(GroupCount, SizeOf(GroupCount));
    for I := 0 to GroupCount - 1 do
    begin
      Group := Add;
      Group.LoadFromBinStream(Stream, Version);
    end;
  end;
end;
{ @end $7C01DC }

{ @routine $7C026C TXGroups_SaveToBinStream }
procedure TXGroups.SaveToBinStream(Stream: TStream; Version: Byte);
var
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, TXPlayer(FPlayer).FCurrentPlayerName);
    I := Count;
    Stream.Write(I, SizeOf(I));
    for I := 0 to Count - 1 do GetItems(I).SaveToBinStream(Stream, Version);
  end;
end;
{ @end $7C026C }

procedure TXGroups.GetGroupList(const Name: AnsiString; Groups: TList);
var
  I: Integer;
{$IFDEF FPC}
  Group: TXGroup;
{$ENDIF}
begin
  if Groups <> nil then
  begin
    Groups.Clear;
  {$IFDEF FPC}
    for I := 0 to Count - 1 do
    begin
      Group := GetItems(I);
      if CompareText(Group.FGroupName, Name) = 0 then Groups.Add(Group);
    end;
  {$ELSE}
    for I := 0 to Count - 1 do
      if CompareText(GetItems(I).GroupName, Name) = 0 then Groups.Add(GetItems(I));
  {$ENDIF}
  end;
end;

{ @routine $7C02D8 TXGroup_SetCollectingIndex }
procedure TXGroup.SetCollectingIndex(Aindex: Integer);
begin
  FCollectingIndex := Math.Max(1, Aindex);
end;
{ @end $7C02D8 }

// @unit-initialization $7C0324
// @unit-finalization $7C02F4
initialization
end.
