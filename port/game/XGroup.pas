unit XGroup;
{$I oc3.inc}

{ TXGroup / TXGroups: groups (formations) of game objects of a player. Ported from this repository's decomp/
  recovery of the native unit XGroup (code $007B03C0..$007C032B of the game image); field layout from port/decl. }

interface

uses Classes, SysUtils, Math, OC3Random, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWVectorLists, XTypes,
  XGameObjectsGrid, XStateMachine, XCollisionMask, XCmd, XGameObject, OSWScene, XTrackNode, XDateTimeManager;

type
  TXGroups = class;

  TXGroup = class(TCollectionItem)
  private
  public { s3d: read by XScenario }
    FName: String; { C }
  public { private in the native class; read by XDScriptGameObject }
    FGameObjects: TPersistentObjectList; { 10 }
  public { f2: read by XStretchBrush }
    FGameObjectsGrid: TXGameObjectsGrid; { 14 }
  private
  public { s3d: read by XScenario }
    FStateMachine: TXStateMachine; { 18 }
  private
  public { f2: read by XStretchBrush }
    Fpriority: Integer; { 1C }
  public { private in the native class; read by XDScriptGameObject }
    FInterval: Integer; { 20 }
    FDeltaTime: Double; { 28 }
  public { s3d: read by XScenario }
    FEnabled: Boolean; { 30 }
  private
  public { s3d: read by XScenario }
    FStateTargetObject: TObject; { 34 }
  private
  public { s3d: read by XScenario }
    FStateTargetPosition: TOSWCoordinates; { 38 }
  private
  public { f2: read by XPlayer }
    FTagControl: Integer; { 3C }
  public { private in the native class; read by XDScriptGameObject }
    FField0307: Single; { 40 }
    FField0308: Single; { 44 }
  public { f2: read by XPlayer }
    FPosition: TAffineVector; { 48 }
  private
  public { f3: read by XStretchBrush }
    FDirection: TAffineVector; { 54 }
  public { private in the native class; read by XDScriptGameObject }
    FNearestPoint: Boolean; { 60 }
    FDesignTime: Boolean; { 61 }
  public { f2: read by XStretchBrush }
    FTargetPosition: TAffineVector; { 64 }
  private
  public { f2: read by XPlayer }
    FTargetDirection: TAffineVector; { 70 }
  public { private in the native class; read by XDScriptGameObject }
    FField0635: TAffineVector; { 7C }
  public { f2: read by XStretchBrush }
    FMinX: Single; { 88 }
  private
  public { f2: read by XStretchBrush }
    FMinY: Single; { 8C }
  private
  public { s3d: read by XScenario }
    FOffsetX: Single; { 90 }
  private
  public { s3d: read by XScenario }
    FOffsetY: Single; { 94 }
  private
  public { s3d: read by XScenario }
    FRandomOffset: Boolean; { 98 }
  public { private in the native class; read by XDScriptGameObject }
    FMovementMode: TXMovementMode; { 99 }
  public { f2: read by XStretchBrush }
    FAngle: Single; { 9C }
  public { private in the native class; read by XDScriptGameObject }
    FFindPath: Boolean; { A0 }
    FDirectPath: Boolean; { A1 }
    FDirectPathColPointCancel: Boolean; { A2 }
    FCircular: Boolean; { A3 }
  public { f3: read by XStretchBrush }
    FCircularBuilded: Boolean; { A4 }
  public { private in the native class; read by XDScriptGameObject }
    FBaseReflect: Boolean; { A5 }
    FFinalReflect: Boolean; { A6 }
    FCollectingCount: Integer; { A8 }
    FCollectingIndex: Integer; { AC }
    FAlignCount: Integer; { B0 }
    FAlignIndex: Integer; { B4 }
  public { s3d: read by XScenario }
    FPermitWidthReflection: Boolean; { B8 }
  private
  public { s3d: read by XScenario }
    FPermitHeightReflection: Boolean; { B9 }
  private
  public { s3d: read by XScenario }
    FMakeCollectingPoints: Boolean; { BA }
  private
  public { s3d: read by XScenario }
    FSmoothPointsStart: Boolean; { BB }
  private
  public { s3d: read by XScenario }
    FSmoothPointsEnd: Boolean; { BC }
  private
  public { s3d: read by XScenario }
    FUseArrowAngle: Boolean; { BD }
  private
  public { s3d: read by XScenario }
    FStretchFactor: Single; { C0 }
  public { private in the native class; read by XDScriptGameObject }
    FCollectingPointsMinAngle: Single; { C4 }
  public { f3: read by XStretchBrush }
    FPosCorrected: Boolean; { C8 }
  public { private in the native class; read by XDScriptGameObject }
    FPicked: Boolean; { C9 }
    FCmds: TXCmds; { CC }
    FField0526: TPersistentObjectList; { D0 }
  public { s3d: read by XScenario }
    FStateTargetAngle: Single; { D4 }
  private
  public { f3: read by XStretchBrush }
    FTag: Integer; { D8 }
  private
  public { f2: read by XStretchBrush }
    FTagFloat: Single; { DC }
  public { private in the native class; read by XDScriptGameObject }
    FTagString: String; { E0 }
  public { f2: read by XStretchBrush }
    FField0819: Integer; { E4 }
  private
  public { f2: read by XStretchBrush }
    FField0822: TAffineVector; { E8 }
  private
  public { f2: read by XStretchBrush }
    FField0820: Single; { F4 }
  private
  public { f2: read by XStretchBrush }
    FField0821: TAffineVector; { F8 }
  private
  public { f2: read by XStretchBrush }
    FField0825: LongBool; { 104 }
  private
  public { f2: read by XStretchBrush }
    FUnknown108: Integer; { 108 }
  private
  public { f2: read by XStretchBrush }
    FCollisionInterface: TXCollisionInterface; { 10C }
  public { private in the native class; read by XDScriptGameObject }
    FField0611: Double; { 110 }
    FField0251: TPersistentObjectList; { 118 }
    FField0323: TPersistentObjectList; { 11C }
    FMinDistIndexToEnemyGroup: Integer; { 120 }
    FMinDistIndexToFriendGroup: Integer; { 124 }
    FField0252: Double; { 128 }
    FField0324: Double; { 130 }
    FField0326: array[0..1] of Integer; { 138 }
    FRQFOV: Single; { 140 }
    FAdditingMode: Boolean; { 144 }
    FCCDirToPos: Boolean; { 145 }
    FMovementGameObjects: Integer; { 148 }
  public { f3: read by XStretchBrush }
    FLastMovementTime: Single; { 14C }
  private
  public { f2: read by XStretchBrush }
    FPositionChanged: Boolean; { 150 }
  private
  public { f2: read by XPlayer }
    FArmyIndex: Integer; { 154 }
  public { private in the native class; read by XDScriptGameObject }
    FStateCollectingPointReached: String; { 158 }
    FFormationChanged: Boolean; { 15C }
  public { f2: read by XStretchBrush }
    FStretchMatIndex: Integer; { 160 }
  public { private in the native class; read by XDScriptGameObject }
    FFlagman: TXGameObject; { 164 }
    FIntersectionKoef: Single; { 168 }
    FExtPointsBuild: Boolean; { 16C }
    FExtPointsMinDist: Single; { 170 }
    FExtPointsMaxDist: Single; { 174 }
    FExtPointsAngle: Single; { 178 }
    FField0953: TBaseVectorList; { 17C }
    FActions: TPersistentObjectList; { 180 }
    FEnabledAlignToFlagman: Boolean; { 184 }
    FUnitMinAlign: TXGameObject; { 188 }
    FUnitMaxAlign: TXGameObject; { 18C }
    FField0303: TPersistentObjectList; { 190 }
    FVisible: Boolean; { 194 }
    FField0568: TAffineVectorList; { 198 }
    FBVRayCastIntersected: Integer; { 19C }
  public { f2: read by XStretchBrush }
    FStretchWallMode: Boolean; { 1A0 }
  private
  public { f2: read by XPlayer }
    FDirectDelayExecuteTime: Single; { 1A4 }
  private
  public { f2: read by XPlayer }
    FDirectDelayExecuteState: Integer; { 1A8 }
  public { private in the native class; read by XDScriptGameObject }
    FNoRebuildCmds: Boolean; { 1AC }
  public
    function Handle: Integer;
    function GetPlayer: TObject;
    function GetPlayerName: String;
    procedure CancelCollecting;
    procedure UpdateStateMachine;
    procedure Sub_007B0518(const DT: Double);
    procedure SetStateMachine(Value: TXStateMachine);
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function GetDisplayName: String; override;
    procedure SetAlignIndex(Value: Integer);
    function GetGameObject(Index: Integer): TXGameObject;
    procedure AddGameObject(GO: TXGameObject);
    procedure RemoveGameObject(GO: TXGameObject);
    procedure DeleteGameObject(Index: Integer);
    procedure RemoveGameObjectNoRebuild(GO: TXGameObject);
    procedure SetFlagman(Value: TXGameObject);
    function IndexOfGameObject(GO: TXGameObject): Integer;
    procedure ClearGameObjects;
    function GetCountGameObjects: Integer;
    procedure SetStateTargetObject(Value: TObject);
    procedure SetStateTargetPosition(Value: TOSWCoordinates);
    procedure SetGroupState(const AState: String; ATarget: TObject; APosition: TAffineVector);
    procedure SetState(const AState: String);
    procedure ExecuteState(const AState: String);
    procedure ExecuteStateIndex(AIndex: Integer);
    procedure DelayState(const AState: String; ADelay: Single);
    procedure CancelDelay;
    procedure RebuildEnemies(MaxDistance: Single);
    function EnemyCount: Integer;
    function EnemyGroup(I: Integer): TXGroup;
    function EnemyDistance(I: Integer): Single;
    function EnemyQuarter(I: Integer): Byte;
    function EnemyOtherQuarter(I: Integer): Byte;
    procedure RebuildFriends(MaxDistance: Single);
    function FriendCount: Integer;
    function FriendGroup(I: Integer): TXGroup;
    function FriendDistance(I: Integer): Single;
    function FriendQuarter(I: Integer): Byte;
    function FriendOtherQuarter(I: Integer): Byte;
    function MinEnemyDistance: Single;
    function MinFriendDistance: Single;
    function MinEnemyGroup: TXGroup;
    function MinFriendGroup: TXGroup;
    function CountFriendsInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
    function CountEnemiesInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
    function NearestFriendInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
    function NearestEnemyInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
    function NearestFriend(MaxDistance: Single): Integer;
    function NearestEnemy(MaxDistance: Single): Integer;
    function ExistsFriend(MaxDistance: Single): Boolean;
    function ExistsEnemy(MaxDistance: Single): Boolean;
    function ExistsFriendInQuarter(AQuarter: Byte; MaxDistance: Single): Boolean;
    function ExistsEnemyInQuarter(AQuarter: Byte; MaxDistance: Single): Boolean;
    function NearestInFront(MaxDistance: Single): Integer;
    function NearestFacing(MaxDistance: Single): Integer;
    function FriendBetween(Target: TXGroup): TXGroup;
    function EnemyBetween(Target: TXGroup): TXGroup;
    procedure Corners(out P1, P2, P3, P4: TAffineVector);
    function FriendCrossing(Target: TXGroup): TXGroup;
    function EnemyCrossing(Target: TXGroup): TXGroup;
    function FriendInCone(Target: TXGroup; Angle: Single): TXGroup;
    function EnemyInCone(Target: TXGroup; Angle: Single): TXGroup;
    function Between(const First, Last: TAffineVector): TXGroup;
    procedure UpdateDirection;
    procedure UpdatePosition;
    procedure CalcCentralPosition;
    procedure FastCalcCentralPosition;
    procedure FirstRowCenter(out R: TAffineVector);
    procedure LastRowCenter(out R: TAffineVector);
    procedure RightSidePoint(out R: TAffineVector);
    procedure LeftSidePoint(out R: TAffineVector);
    function HasDirectPath(Target: TXGroup): Boolean;
    procedure TurnPosition(const ADirection: TAffineVector; out R: TAffineVector; A, B: Single);
    procedure TurnTo(Target: TXGroup);
    function TargetDirectionAngle: Single;
    function TargetBackAngle: Single;
    procedure ComeToNoTest(Target: TXGroup; out R: TAffineVector; ADistance: Single);
    procedure ComeTo(Target: TXGroup; out R: TAffineVector; ADistance: Single);
    procedure Evade(Target: TXGroup; out R: TAffineVector; ADistance: Single);
    function AngleTo(Target: TXGroup): Single;
    function DirectionAngle: Single;
    procedure WalkablePoint(const Origin, Heading: TAffineVector; ADistance, AStep: Single; out Output: TAffineVector);
    function Sub_007B493C(P: TXGroup): Boolean;
    function GetFormationRows: Integer;
    procedure Sub_007B4F3C(out R: TAffineVector); overload;
    function Sub_007B4F3C: TAffineVector; overload; inline; // f3: function form (same native ABI)
    procedure GetTargetPosition(ATrack: Boolean; out R: TAffineVector);
    procedure GetCurrentCentralPosition(ATrack: Boolean; out R: TAffineVector);
    procedure GetDirectDirection(ATrack: Boolean; out R: TAffineVector);
    procedure GetDirection(ATrack: Boolean; out R: TAffineVector);
    procedure Sub_007B50B8;
    function AddAction: TXStateMachineStack;
    function ActionCount: Integer;
    function GetAction(Index: Integer): TXStateMachineStack;
    procedure RemoveAction(Index: Integer);
    procedure ClearActions;
    procedure AddTrack;
    procedure ClearTrack;
    procedure DeleteTrack(Index: Integer);
    function TrackPosition(Index: Integer; out P: TAffineVector): Boolean;
    function TrackAngle(Index: Integer; out A: Single): Boolean;
    function TrackCols(Index: Integer; out C: Integer): Boolean;
    function TrackCount: Integer;
    procedure SetDesignTime(Value: Boolean);
    function CanPass(const A, B: TAffineVector; AStep: Single): Boolean;
    function CanPassPriority(const A, B: TAffineVector; APriority: Integer; AStep: Single): Boolean;
    function Sub_007B59F8(const A, B: TAffineVector; var AOut: TAffineVector; R: Single): Boolean;
    function Sub_007B5D74(const P1, P2: TAffineVector; var Res: TAffineVector): Byte;
    function Sub_007B63E4(O: TXGroup; APriority: Integer; S: Single): Boolean;
    function Sub_007B658C(O: TXGroup; APriority: Integer): Boolean;
    procedure SetFormationDirection(const ADir: TAffineVector);
    procedure SetMinX(Value: Single);
    procedure SetMinY(Value: Single);
    procedure SetOffsetX(Value: Single);
    procedure SetOffsetY(Value: Single);
    procedure SetRandomOffset(Value: Boolean);
    procedure SetMovementMode(Value: TXMovementMode);
    procedure SetAngle(Value: Single);
    function AreaObject(Index: Integer): TObject;
    function AreaCount: Integer;
    procedure AreaClear;
    procedure QueryArea(CX, CZ, W, H: Single);
    procedure SetPicked(Value: Boolean);
    procedure RebuildCommands;
    function HasGameObjectNamed(const AName: String): Boolean;
    function Nearest(AObject: TOSWBaseSceneObject): TXGameObject;
    procedure CornerPoint(ATarget: Boolean; ALeft, AFront: Boolean; out R: TAffineVector);
    procedure TopLeft(out R: TAffineVector);
    procedure TopRight(out R: TAffineVector);
    procedure BottomLeft(out R: TAffineVector);
    procedure BottomRight(out R: TAffineVector);
    procedure FrontRight(out R: TAffineVector);
    procedure FrontLeft(out R: TAffineVector);
    procedure BackRight(out R: TAffineVector);
    procedure BackLeft(out R: TAffineVector);
    function TargetDistance(B: TXGroup): Single;
    function FormationDepth: Single;
    function FormationWidth: Single;
    function FastDistance(Target: TXGroup): Single;
    function Distance(B: TXGroup): Single;
    function CircularRadius: Single;
    function Sub_007BEDC0(const B, C, D, E: TAffineVector; P6: TXGroup): Boolean;
    function RelativeQuarterPoint(X, Z, AAngle: Single): Byte;
    function Quarter(Other: TXGroup; AAngle: Single): Byte;
    function Retreat(ARadius, ADistance: Single): TAffineVector;
    function Radius: Single;
    procedure SetStateTargetAngle(Value: Single);
    function Sub_007BFD2C(GO: TXGameObject): Integer;
    procedure NotifyMovement(GO: TXGameObject; AMoving: Boolean);
    procedure NotifyIndex(GO: TXGameObject; AIndex: Integer);
    procedure NotifyTrack(GO: TXGameObject; ATrack: Integer);
    procedure RemoveTrack(GO: TXGameObject);
    procedure ResetTrack(AValue: Integer);
    procedure SetDirect(const APosition, ADirection: TAffineVector);
    procedure SetCentral(const APosition, ADirection: TAffineVector);
    procedure SetVisible(Value: Boolean);
    procedure ResetLastTimeFastCalcCentralPosition;
    procedure SetPath(const ATarget: TAffineVector; ANodes: TXTrackNodeList);   { f3: the active node list (+1C points) }
    procedure SetCollectingIndex(Value: Integer);
    procedure Load(Stream: TStream; ALegacy: Byte);
    procedure Save(Stream: TStream; ALegacy: Byte);
    procedure Sub_007B65FC;
    procedure RandomOffsetXZ(var V: TAffineVector);
    procedure Sub_007B7264;
    procedure Run(ATarget: TAffineVector);
    { native entry points under their address names, for callers in other units }
    function Sub_007B03C0: Integer; inline;
    function Sub_007B049C: TObject; inline;
    function Sub_007B04A4: String; inline;
    procedure Sub_007B04D4; inline;
    procedure Sub_007B0508; inline;
    procedure Sub_007B15D8(Value: TXStateMachine); inline;
    function Sub_007B1CE0: String; inline;
    procedure Sub_007B1D38(Value: Integer); inline;
    function Sub_007B1D58(Index: Integer): TXGameObject; inline;
    procedure Sub_007B1D74(GO: TXGameObject); inline;
    procedure Sub_007B1DD0(GO: TXGameObject); inline;
    procedure Sub_007B1DF0(Index: Integer); inline;
    procedure Sub_007B1ED0(GO: TXGameObject); inline;
    procedure Sub_007B1EEC(Value: TXGameObject); inline;
    function Sub_007B1F14(GO: TXGameObject): Integer; inline;
    procedure Sub_007B1F20; inline;
    function Sub_007B1F4C: Integer; inline;
    procedure Sub_007B1F54(Value: TObject); inline;
    procedure Sub_007B1F58(Value: TOSWCoordinates); inline;
    procedure Sub_007B1F64(const AState: String; ATarget: TObject; APosition: TAffineVector); inline;
    procedure Sub_007B1FA4(const AState: String); inline;
    procedure Sub_007B1FB0(const AState: String); inline;
    procedure Sub_007B2004(AIndex: Integer); inline;
    procedure Sub_007B2058(const AState: String; ADelay: Single); inline;
    procedure Sub_007B20D8; inline;
    procedure Sub_007B2100(MaxDistance: Single); inline;
    function Sub_007B2288: Integer; inline;
    function Sub_007B229C(I: Integer): TXGroup; inline;
    function Sub_007B22C4(I: Integer): Single; inline;
    function Sub_007B22FC(I: Integer): Byte; inline;
    function Sub_007B2328(I: Integer): Byte; inline;
    procedure Sub_007B24BC(MaxDistance: Single); inline;
    function Sub_007B2568: Integer; inline;
    function Sub_007B257C(I: Integer): TXGroup; inline;
    function Sub_007B25AC(I: Integer): Single; inline;
    function Sub_007B25E4(I: Integer): Byte; inline;
    function Sub_007B2610(I: Integer): Byte; inline;
    function Sub_007B263C: Single; inline;
    function Sub_007B2670: Single; inline;
    function Sub_007B26A4: TXGroup; inline;
    function Sub_007B26CC: TXGroup; inline;
    function Sub_007B26F4(AQuarter: Byte; MaxDistance: Single): Integer; inline;
    function Sub_007B274C(AQuarter: Byte; MaxDistance: Single): Integer; inline;
    function Sub_007B27A4(AQuarter: Byte; MaxDistance: Single): Integer; inline;
    function Sub_007B2824(AQuarter: Byte; MaxDistance: Single): Integer; inline;
    function Sub_007B28A4(MaxDistance: Single): Integer; inline;
    function Sub_007B2910(MaxDistance: Single): Integer; inline;
    function Sub_007B297C(MaxDistance: Single): Boolean; inline;
    function Sub_007B29C0(MaxDistance: Single): Boolean; inline;
    function Sub_007B2A04(AQuarter: Byte; MaxDistance: Single): Boolean; inline;
    function Sub_007B2A5C(AQuarter: Byte; MaxDistance: Single): Boolean; inline;
    function Sub_007B2AB4(MaxDistance: Single): Integer; inline;
    function Sub_007B2B38(MaxDistance: Single): Integer; inline;
    function Sub_007B2BB8(Target: TXGroup): TXGroup; inline;
    function Sub_007B32AC(Target: TXGroup): TXGroup; inline;
    procedure Sub_007B2C40(out P1, P2, P3, P4: TAffineVector); inline;
    function Sub_007B2EB4(Target: TXGroup): TXGroup; inline;
    function Sub_007B3334(Target: TXGroup): TXGroup; inline;
    function Sub_007B3010(Target: TXGroup; Angle: Single): TXGroup; inline;
    function Sub_007B3490(Target: TXGroup; Angle: Single): TXGroup; inline;
    function Sub_007B372C(const First, Last: TAffineVector): TXGroup; inline;
    procedure Sub_007B3958; inline;
    procedure Sub_007B39F0; inline;
    procedure Sub_007B3A80; inline;
    procedure Sub_007B3C28; inline;
    procedure Sub_007B40C4(out R: TAffineVector); inline;
    procedure Sub_007B4218(out R: TAffineVector); inline;
    procedure Sub_007B436C(out R: TAffineVector); inline;
    procedure Sub_007B4414(out R: TAffineVector); inline;
    function Sub_007B44BC(Target: TXGroup): Boolean; inline;
    procedure Sub_007B4520(const ADirection: TAffineVector; out R: TAffineVector; A, B: Single); inline;
    procedure Sub_007B4578(Target: TXGroup); inline;
    function Sub_007B45D0: Single; inline;
    function Sub_007B4644: Single; inline;
    procedure Sub_007B46C8(Target: TXGroup; out R: TAffineVector; ADistance: Single); inline;
    procedure Sub_007B472C(Target: TXGroup; out R: TAffineVector; ADistance: Single); inline;
    procedure Sub_007B4788(Target: TXGroup; out R: TAffineVector; ADistance: Single); inline;
    function Sub_007B480C(Target: TXGroup): Single; inline;
    function Sub_007B48C8: Single; inline;
    procedure Sub_007B5434(const Origin, Heading: TAffineVector; ADistance, AStep: Single; out Output: TAffineVector); inline;
    function Sub_007B4F2C: Integer; inline;
    procedure Sub_007B4F58(ATrack: Boolean; out R: TAffineVector); overload; inline;
    function Sub_007B4F58(ATrack: Boolean): TAffineVector; overload; inline; // f3: function form
    procedure Sub_007B4FA4(ATrack: Boolean; out R: TAffineVector); overload; inline;
    function Sub_007B4FA4(ATrack: Boolean): TAffineVector; overload; inline; // f3: function form
    procedure Sub_007B4FE8(ATrack: Boolean; out R: TAffineVector); overload; inline;
    function Sub_007B4FE8(ATrack: Boolean): TAffineVector; overload; inline; // f3: function form
    procedure Sub_007B5050(ATrack: Boolean; out R: TAffineVector); overload; inline;
    function Sub_007B5050(ATrack: Boolean): TAffineVector; overload; inline; // f3: function form
    function Sub_007B516C: TXStateMachineStack; inline;
    function Sub_007B5190: Integer; inline;
    function Sub_007B519C(Index: Integer): TXStateMachineStack; inline;
    procedure Sub_007B51D8(Index: Integer); inline;
    procedure Sub_007B5210; inline;
    procedure Sub_007B521C; inline;
    procedure Sub_007B5274; inline;
    procedure Sub_007B529C(Index: Integer); inline;
    function Sub_007B52EC(Index: Integer; out P: TAffineVector): Boolean; inline;
    function Sub_007B5364(Index: Integer; out A: Single): Boolean; inline;
    function Sub_007B53C0(Index: Integer; out C: Integer): Boolean; inline;
    function Sub_007B5424: Integer; inline;
    procedure Sub_007B5430(Value: Boolean); inline;
    function Sub_007B55D0(const A, B: TAffineVector; AStep: Single): Boolean; inline;
    function Sub_007B59C0(const A, B: TAffineVector; APriority: Integer; AStep: Single): Boolean; inline;
    procedure Sub_007BDCFC(const ADir: TAffineVector); inline;
    procedure Sub_007BDE58(Value: Single); inline;
    procedure Sub_007BDE80(Value: Single); inline;
    procedure Sub_007BDEA8(Value: Single); inline;
    procedure Sub_007BDED0(Value: Single); inline;
    procedure Sub_007BDEF8(Value: Boolean); inline;
    procedure Sub_007BDF10(Value: TXMovementMode); inline;
    procedure Sub_007BDF18(Value: Single); inline;
    function Sub_007BDF28(Index: Integer): TObject; inline;
    function Sub_007BDF54: Integer; inline;
    procedure Sub_007BDF60; inline;
    procedure Sub_007BDF6C(CX, CZ, W, H: Single); inline;
    procedure Sub_007BE014(Value: Boolean); inline;
    procedure Sub_007BE054; inline;
    function Sub_007BE0B4(const AName: String): Boolean; inline;
    function Sub_007BE14C(AObject: TOSWBaseSceneObject): TXGameObject; inline;
    procedure Sub_007BE1C0(out R: TAffineVector); inline;
    procedure Sub_007BE2AC(out R: TAffineVector); inline;
    procedure Sub_007BE398(out R: TAffineVector); inline;
    procedure Sub_007BE484(out R: TAffineVector); inline;
    procedure Sub_007BE570(out R: TAffineVector); inline;
    procedure Sub_007BE648(out R: TAffineVector); inline;
    procedure Sub_007BE720(out R: TAffineVector); inline;
    procedure Sub_007BE7F8(out R: TAffineVector); inline;
    function Sub_007BE8D0(B: TXGroup): Single; inline;
    function Sub_007BEAC4: Single; inline;
    function Sub_007BEAEC: Single; inline;
    function Sub_007BEB14(Target: TXGroup): Single; inline;
    function Sub_007BEB40(B: TXGroup): Single; inline;
    function Sub_007BED44: Single; inline;
    function Sub_007BF7F0(X, Z, AAngle: Single): Byte; inline;
    function Sub_007BF904(Other: TXGroup; AAngle: Single): Byte; inline;
    function Sub_007BFA38(ARadius, ADistance: Single): TAffineVector; inline;
    function Sub_007BFC9C: Single; inline;
    procedure Sub_007BFD1C(Value: Single); inline;
    procedure Sub_007BFD38(GO: TXGameObject; AMoving: Boolean); inline;
    procedure Sub_007BFD90(GO: TXGameObject; AIndex: Integer); inline;
    procedure Sub_007BFDCC(GO: TXGameObject; ATrack: Integer); inline;
    procedure Sub_007BFE68(GO: TXGameObject); inline;
    procedure Sub_007BFEC4(AValue: Integer); inline;
    procedure Sub_007BFED8(const APosition, ADirection: TAffineVector); inline;
    procedure Sub_007BFF00(const APosition, ADirection: TAffineVector); inline;
    procedure Sub_007BFF48(Value: Boolean); inline;
    procedure Sub_007BFF88; inline;
    procedure Sub_007BFF98(const ATarget: TAffineVector; ANodes: TXTrackNodeList); inline;
    procedure Sub_007C02D8(Value: Integer); inline;
    procedure Sub_007B0598(Stream: TStream; ALegacy: Byte); inline;
    procedure Sub_007B0E38(Stream: TStream; ALegacy: Byte); inline;
    procedure Sub_007B7D4C(ATarget: TAffineVector); inline;
  published
    property Name: String read FName write FName;
    property GameObjectsGrid: TXGameObjectsGrid read FGameObjectsGrid;
    property CountGameObjects: Integer read GetCountGameObjects;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property priority: Integer read Fpriority write Fpriority;
    property Tag: Integer read FTag write FTag;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property TagString: String read FTagString write FTagString;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property Player: TObject read GetPlayer;
    property PlayerName: String read GetPlayerName;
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
    property StateCollectingPointReached: String read FStateCollectingPointReached write FStateCollectingPointReached;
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
  end;

  TXGroups = class(TCollection)
  private
    FPlayer: TObject;   { 18 TXPlayer }
  public
    procedure Assign(Source: TPersistent); override;
    function GetStateMachine: TXStateMachine;
    function GetInterval: Integer;
    function GetDateTimeManager: TXDateTimeManager;
    constructor Create(APlayer: TObject);
    destructor Destroy; override;
    function GroupAt(Index: Integer): TXGroup;
    function FindGroup(const AName: String): TXGroup;
    function Sub_007C00F0(Index: Integer): TXGroup; inline;                     { 0x7C00F0 = GroupAt }
    function Sub_007C0104(const AName: String): TXGroup; inline;                { 0x7C0104 = FindGroup }
    function AddGroup: TXGroup;
    procedure ExecuteTick(const DT: Double);
    procedure Load(Stream: TStream; ALegacy: Byte);
    procedure Save(Stream: TStream; ALegacy: Byte);
    property Items[Index: Integer]: TXGroup read GroupAt; default;
  published
    property Player: TObject read FPlayer;
    property StateMachine: TXStateMachine read GetStateMachine;
    property Interval: Integer read GetInterval;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
  end;

const
  { initialised data of the native unit ($008FA5B4..$008FA5C8) }
  cZNegVector: TAffineVector = (0, 0, -1);  { $008FA5B4 }
  G_008FA5C0: Boolean = True;               { $008FA5C0, read by XPlayer }
  cOneSingle: Single = 1.0;                 { $008FA5C4 }
  cHalfSingle: Single = 0.5;                { $008FA5C8 }

var
  { PORT: called by every group when it is destroyed (XGroupDataViewer: the viewer lists forget it) }
  PortGroupDestroyed: procedure(Group: TObject) = nil;

function DecodeGroupHandle(Handle: Integer; Players: TObject): TXGroup;
function Sub_007B03FC(Handle: Integer; Players: TObject): TXGroup; inline;
function SignedUnit(V: Single): Single;
function Sub_007B5CB0(V: Single): Single; inline;
{ PORT: the row centre of FirstRowCenter (0x7B40C4, AFront = True) and LastRowCenter (0x7B4218, AFront = False),
  separate so that it can be tested }
function XGroupRowCentre(const APosition, ADirection: TAffineVector; W, AMinX, AMinY: Single;
  AFront: Boolean): TAffineVector;

implementation

uses D7Compare, XPlayer, XProject, XManager, XStretchBrush, XWorld, XTrackPoint, XRecordManager, XMap, XTerrain, XScenario,
  XSpacePartition, XAIRegion, XMath, OSWGeometry, ValueReader, XPath, XCastleCollection, GameUnit318;

const
  cPI_Single: Single = 3.14159274101257;   { the Single variable read at native $008F4BDC }
  cXVector: TAffineVector = (1, 0, 0);     { native $008F4A68 }
  cBigFloat: Single = 3.4E38;              { $7F7FC99E }

const
  cNullVector: TAffineVector = (0, 0, 0);   { native $008F4A98 }

const
  cYVector: TAffineVector = (0, 1, 0);      { native $008F4A74 }


{ ---- vector helpers: the native code calls the engine's vector-geometry library (unported); these routines
  reproduce the FPU paths of the routines it calls (VectorAdd/Subtract/Scale, VectorLength, VectorNormalize,
  NormalizeVector, RotateY, VectorAngleCosine, DegToRad, 2-D segment intersection). ---- }

procedure SetVec3(out V: TAffineVector; X, Y, Z: Single); inline;
begin
  V[0] := X; V[1] := Y; V[2] := Z;
end;

function VAdd(const A, B: TAffineVector): TAffineVector; inline;
begin
  Result[0] := A[0] + B[0]; Result[1] := A[1] + B[1]; Result[2] := A[2] + B[2];
end;

function VSub(const A, B: TAffineVector): TAffineVector; inline;
begin
  Result[0] := A[0] - B[0]; Result[1] := A[1] - B[1]; Result[2] := A[2] - B[2];
end;

function VScale(const A: TAffineVector; S: Single): TAffineVector; inline;
begin
  Result[0] := A[0] * S; Result[1] := A[1] * S; Result[2] := A[2] * S;
end;

function VLength(const A: TAffineVector): Single;
begin
  Result := Sqrt(A[0] * A[0] + A[1] * A[1] + A[2] * A[2]);
end;

function VNormalize(const A: TAffineVector): TAffineVector;
var F: Extended;
begin
  F := 1 / Sqrt(A[0] * A[0] + A[1] * A[1] + A[2] * A[2]);
  Result[0] := F * A[0]; Result[1] := F * A[1]; Result[2] := F * A[2];
end;

procedure NormalizeV(var A: TAffineVector);
begin
  A := VNormalize(A);
end;

function RotateY3(const V: TAffineVector; Alpha: Single): TAffineVector;
var S, C: Extended;
begin
  S := Sin(Alpha); C := Cos(Alpha);
  Result[1] := V[1];
  Result[0] := C * V[0] + S * V[2];
  Result[2] := C * V[2] - S * V[0];
end;

function VAngleCosine(const V1, V2: TAffineVector): Single;
begin
  Result := (V1[0] * V2[0] + V1[1] * V2[1] + V1[2] * V2[2]) /
    Sqrt((V1[0] * V1[0] + V1[1] * V1[1] + V1[2] * V1[2]) * (V2[0] * V2[0] + V2[1] * V2[1] + V2[2] * V2[2]));
end;

function VDistance(const A, B: TAffineVector): Single;
begin
  Result := VLength(VSub(A, B));
end;

function Cross2D(A, B, C, D: Single): Single; inline;
begin
  Result := A * D - B * C;
end;

{ native _Unit117 $0050DFF8: intersection of the segments (X1,Z1)-(X2,Z2) and (X3,Z3)-(X4,Z4) }
function Segments2DIntersect(X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single; out HX, HZ: Single): Boolean;
var Den, T, U: Single;
begin
  Result := False;
  Den := Cross2D(X2 - X1, Z2 - Z1, X3 - X4, Z3 - Z4);
  if NotTrue(1E-10 >= Abs(Den)) then
  begin
    T := Cross2D(X3 - X1, Z3 - Z1, X3 - X4, Z3 - Z4) / Den;
    U := Cross2D(X2 - X1, Z2 - Z1, X3 - X1, Z3 - Z1) / Den;
    if NotTrue(T >= 0) or (T > 1) or NotTrue(U >= 0) or (U > 1) then Exit;   { NaN too (0x50E0E6, 0x50E102, jb) }
    HX := (1 - T) * X1 + T * X2;
    HZ := (1 - T) * Z1 + T * Z2;
    Result := True;
  end;
end;

{ native _Unit117 $00510414: P lies inside the cone of half-angle AngleDeg around Dir from Origin }
function PointInCone(const Origin, Dir, P: TAffineVector; AngleDeg: Single): Boolean;
var C: Single;
begin
  C := VAngleCosine(Dir, VSub(P, Origin));
  Result := NotTrue(Cos(AngleDeg * Single(0.01745329238474369)) > C);
end;

{ native _Unit117 $0050FD4C }
function VSameEps(const A, B: TAffineVector): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 1E-5) and (Abs(A[1] - B[1]) < 1E-5) and (Abs(A[2] - B[2]) < 1E-5);
end;

procedure ScaleV(var A: TAffineVector; S: Single); inline;
begin
  A[0] := A[0] * S; A[1] := A[1] * S; A[2] := A[2] * S;
end;

procedure AddV(var A: TAffineVector; const B: TAffineVector); inline;
begin
  A[0] := A[0] + B[0]; A[1] := A[1] + B[1]; A[2] := A[2] + B[2];
end;

function Weighted3(const V1, V2: TAffineVector; F1, F2: Single): TAffineVector; inline;
begin
  Result[0] := F1 * V1[0] + F2 * V2[0];
  Result[1] := F1 * V1[1] + F2 * V2[1];
  Result[2] := F1 * V1[2] + F2 * V2[2];
end;

function Lerp3(const A, B: TAffineVector; T: Single): TAffineVector; inline;
begin
  Result[0] := (B[0] - A[0]) * T + A[0];
  Result[1] := (B[1] - A[1]) * T + A[1];
  Result[2] := (B[2] - A[2]) * T + A[2];
end;

function Cross3(const A, B: TAffineVector): TAffineVector; inline;
begin
  Result[0] := A[1] * B[2] - A[2] * B[1];
  Result[1] := A[2] * B[0] - A[0] * B[2];
  Result[2] := A[0] * B[1] - A[1] * B[0];
end;

function ArcCosS(X: Single): Single;
begin
  Result := ArcTan2(Sqrt(1 - X * X), X);
end;

function RadToDegS(X: Single): Single; inline;
begin
  Result := X * Single(57.295780181884766);
end;

{ native XMath $0051058C: normalised A - B }
function NormDir(const A, B: TAffineVector): TAffineVector;
var S: Single;
begin
  Result := VSub(A, B);
  S := 1 / Sqrt(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  ScaleV(Result, S);
end;

{ native XMath $005103E0: distance in the XZ plane }
function Distance2D(const A, B: TAffineVector): Single;
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]));
end;

{ angle (degrees, 0..360) of V around Y from the reference axis cZNegVector }
function AxisAngle(const V: TAffineVector): Single;
var A: Single; C: TAffineVector;
begin
  A := ArcCosS(VAngleCosine(cZNegVector, V));
  C := Cross3(cZNegVector, V);
  if NotTrue(C[1] >= 0) then  { 7B4611, 7B4693, 7B4894, 7B4909 }
    A := 6.283185307179586 - A;
  Result := RadToDegS(A);
end;

function VDot(const A, B: TAffineVector): Single; inline;
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2];
end;

{ native XMath $00510674: unit vector of the heading AngleDeg (degrees) in the XZ plane }
function AngleToDirection(AngleDeg: Single): TAffineVector;
var R: Single;
begin
  R := AngleDeg * Single(0.01745329238474369);
  SetVec3(Result, Sin(R), 0, Cos(R));
end;

{ native XMath $0050E43C: intersection of the lines (X1,Z1)-(X2,Z2) and (X3,Z3)-(X4,Z4), on the second line }
function LineIntersection(out HX, HZ: Single; X1, Z1, X2, Z2, X3, Z3, X4, Z4: Single): Boolean;
var Den, T: Single;
begin
  Den := (X2 - X1) * (Z3 - Z4) - (Z2 - Z1) * (X3 - X4);
  if 1E-10 >= Abs(Den) then
    Exit(False);
  T := ((X2 - X1) * (Z3 - Z1) - (Z2 - Z1) * (X3 - X1)) / Den;
  HX := (1 - T) * X3 + T * X4;
  HZ := (1 - T) * Z3 + T * Z4;
  Result := True;
end;

function VDist2XZ(const A, B: TAffineVector): Single; inline;
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]);
end;

function LerpS(A, B, T: Single): Single; inline;
begin
  Result := (B - A) * T + A;
end;

type
  TVec2 = record X, Y: Single; end;

procedure Scale2D(var V: TVec2; S: Single); inline;
begin
  V.X := V.X * S; V.Y := V.Y * S;
end;

{ OSWGeometry Trunc/Round/Floor of a Single argument (native $004A698C, $004A6A5C, $004A6AA0): the argument is
  rounded to Single before the conversion }
function TruncS(X: Single): Integer; inline;
begin
  Result := Trunc(X);
end;

function RoundS(X: Single): Integer; inline;
begin
  Result := Round(X);
end;

function FloorS(X: Single): Integer; inline;
begin
  Result := Floor(X);
end;

function VNegate(const A: TAffineVector): TAffineVector; inline;
begin
  Result[0] := -A[0]; Result[1] := -A[1]; Result[2] := -A[2];
end;

procedure NegateV(var A: TAffineVector); inline;
begin
  A[0] := -A[0]; A[1] := -A[1]; A[2] := -A[2];
end;

function MakeVec3(X, Y, Z: Single): TAffineVector; inline;
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z;
end;


{ ---- TXGroup: handles, player, collecting ---- }

function TXGroup.Handle: Integer;
var H: packed record P, I: SmallInt; end;
begin
  if Self <> nil then
  begin
    H.P := SmallInt(TXPlayer(GetPlayer).Sub_0078E2B0 or $8000);
    H.I := SmallInt(Index or $8000);
  end
  else
    Integer(H) := 0;
  Result := Integer(H);
end;

function DecodeGroupHandle(Handle: Integer; Players: TObject): TXGroup;
var H: packed record P, I: SmallInt; end;
  Player: TXPlayer;
begin
  Integer(H) := Handle;
  try
    if ((H.P and $8000) = $8000) and ((H.I and $8000) = $8000) then
    begin
      H.P := H.P and $7FFF;
      H.I := H.I and $7FFF;
      Player := TXPlayers(Players).Sub_0078F8E4(H.P);
      if (Player <> nil) and (H.I >= 0) and (TXGroups(Player.FGroups).Count > H.I) then
        Result := TXGroups(Player.FGroups).GroupAt(H.I)
      else
        Result := nil;
    end
    else
      Result := nil;
  except
    Result := nil;
  end;
end;

function TXGroup.GetPlayer: TObject;
begin
  Result := TXGroups(Collection).FPlayer;
end;

function TXGroup.GetPlayerName: String;
begin
  if GetPlayer <> nil then
    Result := TXPlayer(GetPlayer).F0C
  else
    Result := '';
end;

procedure TXGroup.CancelCollecting;
begin
  if FMakeCollectingPoints and (FCollectingCount > 0) then
  begin
    FMakeCollectingPoints := False;
    ResetTrack(0);
  end
  else
  begin
    FMakeCollectingPoints := False;
    FCollectingCount := 0;
  end;
end;

procedure TXGroup.UpdateStateMachine;
begin
  FStateMachine.FField0842 := Self;
  FStateMachine.Sub_00863984;
end;

procedure TXGroup.Sub_007B0518(const DT: Double);
var
  V: Single;
begin
  if FEnabled and (TXGroups(Collection).GetDateTimeManager <> nil) and (FStateMachine <> nil) then
  begin
    FDeltaTime := FDeltaTime + TXGroups(Collection).GetDateTimeManager.GetCurrentIntervalFactor * (DT * 1000) / FInterval;
    if FDeltaTime > 1 then
    begin
      V := Frac(FDeltaTime);
      UpdateStateMachine;
      FDeltaTime := V;
    end;
  end;
end;

procedure TXGroup.SetStateMachine(Value: TXStateMachine);
begin
  if FStateMachine = nil then
    FStateMachine := TXStateMachine.Create;
  FStateMachine.Sub_00863EB8(Value);
  FStateMachine.FField0842 := Self;
end;


constructor TXGroup.Create(Collection: TCollection);
var
  Groups: TXGroups;
  CI: TXCollisionInterface;
begin
  inherited Create(Collection);
  FMovementGameObjects := 0;
  FName := 'group' + IntToStr(Collection.Count);
  FGameObjects := TPersistentObjectList.Create;
  FGameObjects.FOwnsItems := False;
  Groups := TXGroups(Collection);
  SetStateMachine(Groups.GetStateMachine);
  Fpriority := 0;
  FInterval := Groups.GetInterval;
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
  FMovementMode := TXMovementMode(1);
  SetVec3(FTargetPosition, 0, 0, 0);
  SetVec3(FTargetDirection, 1, 0, 0);
  SetVec3(FField0635, 1, 0, 0);
  FGameObjectsGrid := TXGameObjectsGrid.Create;
  FGameObjectsGrid.Member1095 := Self;
  CI := TXCollisionInterface.Create;
  FCollisionInterface := CI;
  CI.SetMask(TXCollisionMask.Create(1, 1));
  FCollisionInterface.FMask.Sub_0084A1C8(1, 1);
  FCollisionInterface.FMask.Sub_0084A150(0, 0, True);
  CI := FCollisionInterface;
  CI.FOptions := [coTest];
  CI.FPriority := 90;
  CI.FTestTypeOption := cttoPriority;
  CI.FTestPriorityOption := TXCollisionTestPriorityOption(6);
  CI.SetWorld(TXPlayer(GetPlayer).Sub_0078E2D4);
  FPosition[0] := 0;
  FPosition[1] := 0;
  FPosition[2] := 0;
  FPermitWidthReflection := True;
  FPermitHeightReflection := True;
  FField0526 := TPersistentObjectList.Create;
  FField0526.FOwnsItems := False;
  FSmoothPointsStart := True;
  FSmoothPointsEnd := True;
  FMakeCollectingPoints := True;
  FUseArrowAngle := True;
  FStretchFactor := 0.8;
  FCollectingPointsMinAngle := 0;
  FField0611 := 0;
  FField0251 := TPersistentObjectList.Create;
  FField0251.FOwnsItems := False;
  FField0323 := TPersistentObjectList.Create;
  FField0323.FOwnsItems := False;
  FField0252 := 0;
  FField0324 := 0;
  FField0326[0] := 0;
  FField0326[1] := 0;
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
  FExtPointsAngle := cPI_Single / 2;
  FField0953 := TVectorList.Create;
  FField0953.FClearReleasesMemory := False;
  FActions := TPersistentObjectList.Create;
  FActions.FOwnsItems := False;
  FField0303 := TPersistentObjectList.Create;
  FField0303.FOwnsItems := False;
  FVisible := True;
  FDirectDelayExecuteTime := -1;
  FDirectDelayExecuteState := -1;
  FNoRebuildCmds := False;
end;

{ 0x7B19F4 }
destructor TXGroup.Destroy;
var
  M: TObject;
begin
  if Assigned(PortGroupDestroyed) then
    PortGroupDestroyed(Self);
  if (G_008FA508 <> nil) and (G_008FA508.GameManager <> nil) then
  begin
    G_008FA508.GameManager.F130.Sub_0079AEE8(Self);
    G_008FA508.GameManager.GetStretchBrush.FField0364.Sub_0079AC5C(Self);
  end;
  CancelDelay;
  ClearActions;
  if FPicked then
    SetPicked(False);
  FStateTargetPosition.Destroy;
  ClearGameObjects;
  FGameObjects.Free;
  FStateMachine.Free;
  FCmds.Destroy;
  FGameObjectsGrid.Free;
  M := FCollisionInterface.FMask;
  FCollisionInterface.Destroy;
  M.Free;
  FField0526.Destroy;
  FField0251.Free;
  FField0323.Free;
  FField0953.Free;
  FActions.Free;
  FField0303.Free;
  inherited Destroy;
end;

procedure TXGroup.Assign(Source: TPersistent);
var
  I: Integer;
  S: TXGroup;
begin
  inherited Assign(Source);
  if Source is TXGroup then
  begin
    S := TXGroup(Source);
    FName := S.FName;
    ClearGameObjects;
    for I := 0 to S.GetCountGameObjects - 1 do
      AddGameObject(S.GetGameObject(I));
    SetStateMachine(S.FStateMachine);
    Fpriority := S.Fpriority;
    FInterval := S.FInterval;
    FDeltaTime := S.FDeltaTime;
    FEnabled := S.FEnabled;
    FStateTargetObject := S.FStateTargetObject;
    FStateTargetPosition.Assign(S.FStateTargetPosition);
    FTagControl := S.FTagControl;
    FMinX := S.FMinX;
    FMinY := S.FMinY;
    FField0307 := S.FField0307;
    FField0308 := S.FField0308;
    FAngle := S.FAngle;
    FOffsetX := S.FOffsetX;
    FOffsetY := S.FOffsetY;
    FMovementMode := S.FMovementMode;
    FSmoothPointsStart := S.FSmoothPointsStart;
    FSmoothPointsEnd := S.FSmoothPointsEnd;
    FMakeCollectingPoints := S.FMakeCollectingPoints;
    FUseArrowAngle := S.FUseArrowAngle;
    FStretchFactor := S.FStretchFactor;
    FCollectingPointsMinAngle := S.FCollectingPointsMinAngle;
    SetPicked(S.FPicked);
    FCmds.Assign(S.FCmds);
    FExtPointsBuild := S.FExtPointsBuild;
    FExtPointsMinDist := S.FExtPointsMinDist;
    FExtPointsMaxDist := S.FExtPointsMaxDist;
    FExtPointsAngle := S.FExtPointsAngle;
    FVisible := S.FVisible;
    FDirectDelayExecuteTime := S.FDirectDelayExecuteTime;
    FDirectDelayExecuteState := S.FDirectDelayExecuteState;
    FNoRebuildCmds := S.FNoRebuildCmds;
  end;
end;

function TXGroup.GetDisplayName: String;
begin
  Result := Format('%d - %s - %s', [Index, FName]);
end;

procedure TXGroup.SetAlignIndex(Value: Integer);
begin
  if Value <> FAlignIndex then
  begin
    FUnitMinAlign := nil;
    FUnitMaxAlign := nil;
    FAlignIndex := Value;
  end;
end;

function TXGroup.GetGameObject(Index: Integer): TXGameObject;
begin
  if (Index > -1) and (Index < FGameObjects.FCount) then
    Result := TXGameObject(FGameObjects.FList^[Index])
  else
    Result := nil;
end;

{ TXGameObject.FField0495 is the game object's track point (XTrackPoint); its Boolean at native offset $48 }
function GameObjectFlag48(GO: TXGameObject): Boolean;
begin
  Result := TXTrackPoint(GO.FField0495).F48;
end;

procedure TXGroup.AddGameObject(GO: TXGameObject);
begin
  if GO <> nil then
  begin
    if GO.FGroup <> nil then
      TXGroup(GO.FGroup).RemoveGameObject(GO);
    FGameObjects.Add(GO);
    GO.FGroup := Self;
    if GameObjectFlag48(GO) then
      Inc(FMovementGameObjects);
    Inc(FCollectingCount);
    Inc(FBVRayCastIntersected, GO.FField0370);
    RebuildCommands;
  end;
end;

procedure TXGroup.RemoveGameObject(GO: TXGameObject);
var
  I: Integer;
begin
  I := IndexOfGameObject(GO);
  if I >= 0 then
  begin
    DeleteGameObject(I);
    RebuildCommands;
  end;
end;

procedure TXGroup.DeleteGameObject(Index: Integer);
var
  GO: TXGameObject;
begin
  if (Index >= 0) and (Index < FGameObjects.FCount) then
  begin
    GO := TXGameObject(FGameObjects.FList^[Index]);
    if GO = FFlagman then
      FFlagman := nil;
    if GO = FUnitMinAlign then
      FUnitMinAlign := nil;
    if GO = FUnitMaxAlign then
      FUnitMaxAlign := nil;
    G_008FA508.GetAIRegionManager.Sub_0076935C(GO);
    FGameObjectsGrid.Sub_007C1608(GO);
    FGameObjects.Delete(Index);
    GO.FGroup := nil;
    Dec(FBVRayCastIntersected, GO.FField0370);
    if (FMovementGameObjects > 0) and (GO.FField0495 <> nil) and GameObjectFlag48(GO) then
    begin
      Dec(FMovementGameObjects);
      if FMovementGameObjects = 0 then
        FLastMovementTime := G_008FA508.NewTime;
    end;
    RemoveTrack(GO);
  end;
end;

procedure TXGroup.RemoveGameObjectNoRebuild(GO: TXGameObject);
var
  I: Integer;
begin
  I := IndexOfGameObject(GO);
  if I >= 0 then
    DeleteGameObject(I);
end;

procedure TXGroup.SetFlagman(Value: TXGameObject);
begin
  if Value <> FFlagman then
    if (Value = nil) or (IndexOfGameObject(Value) >= 0) then
      FFlagman := Value;
end;

function TXGroup.IndexOfGameObject(GO: TXGameObject): Integer;
begin
  Result := FGameObjects.IndexOf(GO);
end;

procedure TXGroup.ClearGameObjects;
begin
  while GetCountGameObjects > 0 do
    DeleteGameObject(0);
  FGameObjectsGrid.Sub_007C04F0;
  RebuildCommands;
end;

function TXGroup.GetCountGameObjects: Integer;
begin
  Result := FGameObjects.FCount;
end;

procedure TXGroup.SetStateTargetObject(Value: TObject);
begin
  FStateTargetObject := Value;
end;

procedure TXGroup.SetStateTargetPosition(Value: TOSWCoordinates);
begin
  FStateTargetPosition.Assign(Value);
end;

procedure TXGroup.SetGroupState(const AState: String; ATarget: TObject; APosition: TAffineVector);
begin
  SetStateTargetObject(ATarget);
  FStateTargetPosition.Sub_00890D00(APosition);
  FStateMachine.Sub_00863A38(AState);
end;

procedure TXGroup.SetState(const AState: String);
begin
  FStateMachine.Sub_00863A38(AState);
end;

procedure TXGroup.ExecuteState(const AState: String);
var
  B: Boolean;
begin
  FStateMachine.Sub_00863A38(AState);
  B := TXPlayer(GetPlayer).Sub_0078E4B4 = 1;   { Boolean result compared with True }
  if B then
    TXScenario(TXPlayer(GetPlayer).Sub_0078E4A8).Sub_007A4A00(Self);   { current scenario (0x7A4B94) }
  UpdateStateMachine;
  if B then
    TXScenario(TXPlayer(GetPlayer).Sub_0078E4A8).Sub_007A4A6C;
end;

procedure TXGroup.ExecuteStateIndex(AIndex: Integer);
var
  B: Boolean;
begin
  FStateMachine.Sub_00863A54(AIndex);
  B := TXPlayer(GetPlayer).Sub_0078E4B4 = 1;   { Boolean result compared with True }
  if B then
    TXScenario(TXPlayer(GetPlayer).Sub_0078E4A8).Sub_007A4A00(Self);   { current scenario (0x7A4B94) }
  UpdateStateMachine;
  if B then
    TXScenario(TXPlayer(GetPlayer).Sub_0078E4A8).Sub_007A4A6C;
end;

procedure TXGroup.DelayState(const AState: String; ADelay: Single);
var
  S, I: Integer;
begin
  if FDirectDelayExecuteTime > 0 then
  begin
    S := FDirectDelayExecuteState;
    TXPlayer(GetPlayer).Sub_0078F73C(Self);
    ExecuteStateIndex(S);
  end;
  I := FStateMachine.Sub_00863C3C(AState);
  if I >= 0 then
    if NotTrue(ADelay > 0) then
      ExecuteStateIndex(I)
    else
      TXPlayer(GetPlayer).Sub_0078F704(Self, I, ADelay);
end;

procedure TXGroup.CancelDelay;
begin
  if FDirectDelayExecuteTime > 0 then
    TXPlayer(GetPlayer).Sub_0078F73C(Self);
end;


{ ---- enemy / friend group views. FField0251 (enemies) and FField0323 (friends) hold 4 entries per group:
  the group, the distance (Single bits), the quarter of the group seen from Self, the quarter of Self seen from it. ---- }

function ListBits(L: TPersistentObjectList; I: Integer): Cardinal; inline;
begin
  Result := Cardinal(PtrUInt(L.FList^[I]));
end;

function SingleBitsPtr(S: Single): Pointer; inline;
begin
  Result := Pointer(PtrUInt(PCardinal(@S)^));
end;

procedure TXGroup.RebuildEnemies(MaxDistance: Single);
var
  Best, D: Single;
  I, J: Integer;
  P: TXPlayer;
  Other: TXGroup;
  QMine, QOther: Byte;
begin
  if FField0252 <> G_008FA508.NewTime then
  begin
    Best := 3.4E38;
    FField0251.Clear;
    for I := 0 to TXPlayer(GetPlayer).Sub_0078EBD0 - 1 do
    begin
      P := TXPlayer(GetPlayer).Sub_0078E3A8(I);
      for J := 0 to TXGroups(P.FGroups).Count - 1 do
      begin
        Other := TXGroups(P.FGroups).GroupAt(J);
        if (Other.GetCountGameObjects > 0) and Other.FEnabled then
        begin
          D := Distance(Other);
          if NotTrue(D > MaxDistance) then
          begin
            QMine := Quarter(Other, FRQFOV);
            QOther := Other.Quarter(Self, FRQFOV);
            FField0251.Add(Other);
            FField0251.Add(SingleBitsPtr(D));
            FField0251.Add(Pointer(PtrUInt(QMine)));
            FField0251.Add(Pointer(PtrUInt(QOther)));
            if NotTrue(D >= Best) then  { 7B2232 }
            begin
              Best := D;
              FMinDistIndexToEnemyGroup := EnemyCount - 1;
            end;
          end;
        end;
      end;
    end;
    FField0252 := G_008FA508.NewTime;
  end;
end;

function TXGroup.EnemyCount: Integer;
begin
  Result := FField0251.FCount div 4;
end;

function TXGroup.EnemyGroup(I: Integer): TXGroup;
begin
  if I * 4 <= FField0251.FCount - 4 then
    Result := TXGroup(FField0251.FList^[I * 4])
  else
    Result := nil;
end;

function TXGroup.EnemyDistance(I: Integer): Single;
var C: Cardinal;
begin
  if I * 4 + 1 <= FField0251.FCount - 3 then
  begin
    C := ListBits(FField0251, I * 4 + 1);
    Result := PSingle(@C)^;
  end
  else
    Result := 3.4E38;
end;

function TXGroup.EnemyQuarter(I: Integer): Byte;
begin
  if I * 4 + 2 <= FField0251.FCount - 2 then
    Result := Byte(ListBits(FField0251, I * 4 + 2))
  else
    Result := 0;
end;

function TXGroup.EnemyOtherQuarter(I: Integer): Byte;
begin
  if I * 4 + 3 <= FField0251.FCount - 1 then
    Result := Byte(ListBits(FField0251, I * 4 + 3))
  else
    Result := 0;
end;

procedure TXGroup.RebuildFriends(MaxDistance: Single);
var
  P: TXPlayer;
  Best: Single;
  I: Integer;

  procedure AddPlayer;
  var
    J: Integer;
    Other: TXGroup;
    D: Single;
    QMine, QOther: Byte;
  begin
    for J := 0 to TXGroups(P.FGroups).Count - 1 do
    begin
      Other := TXGroups(P.FGroups).GroupAt(J);
      if (Other.GetCountGameObjects > 0) and Other.FEnabled and (Other <> Self) then
      begin
        D := Distance(Other);
        if NotTrue(D > MaxDistance) then
        begin
          QMine := Quarter(Other, FRQFOV);
          QOther := Other.Quarter(Self, FRQFOV);
          FField0323.Add(Other);
          FField0323.Add(SingleBitsPtr(D));
          FField0323.Add(Pointer(PtrUInt(QMine)));
          FField0323.Add(Pointer(PtrUInt(QOther)));
          if NotTrue(D >= Best) then  { 7B2489 }
          begin
            Best := D;
            FMinDistIndexToFriendGroup := FriendCount - 1;
          end;
        end;
      end;
    end;
  end;

begin
  if FField0324 <> G_008FA508.NewTime then
  begin
    Best := 3.4E38;
    FField0323.Clear;
    P := TXPlayer(GetPlayer);
    AddPlayer;
    for I := 0 to TXPlayer(GetPlayer).Sub_0078EB70 - 1 do
    begin
      P := TXPlayer(GetPlayer).Sub_0078E380(I);
      AddPlayer;
    end;
    FField0324 := G_008FA508.NewTime;
  end;
end;

function TXGroup.FriendCount: Integer;
begin
  Result := FField0323.FCount div 4;
end;

function TXGroup.FriendGroup(I: Integer): TXGroup;
begin
  if (I >= 0) and (I * 4 <= FField0323.FCount - 4) then
    Result := TXGroup(FField0323.FList^[I * 4])
  else
    Result := nil;
end;

function TXGroup.FriendDistance(I: Integer): Single;
var C: Cardinal;
begin
  if I * 4 + 1 <= FField0323.FCount - 3 then
  begin
    C := ListBits(FField0323, I * 4 + 1);
    Result := PSingle(@C)^;
  end
  else
    Result := 3.4E38;
end;

function TXGroup.FriendQuarter(I: Integer): Byte;
begin
  if I * 4 + 2 <= FField0323.FCount - 2 then
    Result := Byte(ListBits(FField0323, I * 4 + 2))
  else
    Result := 0;
end;

function TXGroup.FriendOtherQuarter(I: Integer): Byte;
begin
  if I * 4 + 3 <= FField0323.FCount - 1 then
    Result := Byte(ListBits(FField0323, I * 4 + 3))
  else
    Result := 0;
end;

function TXGroup.MinEnemyDistance: Single;
begin
  if EnemyCount > FMinDistIndexToEnemyGroup then
    Result := EnemyDistance(FMinDistIndexToEnemyGroup)
  else
    Result := 3.4E38;
end;

function TXGroup.MinFriendDistance: Single;
begin
  if FriendCount > FMinDistIndexToFriendGroup then
    Result := FriendDistance(FMinDistIndexToFriendGroup)
  else
    Result := 3.4E38;
end;

function TXGroup.MinEnemyGroup: TXGroup;
begin
  if EnemyCount > FMinDistIndexToEnemyGroup then
    Result := EnemyGroup(FMinDistIndexToEnemyGroup)
  else
    Result := nil;
end;

function TXGroup.MinFriendGroup: TXGroup;
begin
  if FriendCount > FMinDistIndexToFriendGroup then
    Result := FriendGroup(FMinDistIndexToFriendGroup)
  else
    Result := nil;
end;

function TXGroup.CountFriendsInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to FriendCount - 1 do
    if NotTrue(FriendDistance(I) > MaxDistance) and (FriendQuarter(I) = AQuarter) then
      Inc(Result);
end;

function TXGroup.CountEnemiesInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to EnemyCount - 1 do
    if NotTrue(EnemyDistance(I) > MaxDistance) and (EnemyQuarter(I) = AQuarter) then
      Inc(Result);
end;

function TXGroup.NearestFriendInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to FriendCount - 1 do
    { 7B27E0 }
    if NotTrue(FriendDistance(I) >= Best) and NotTrue(FriendDistance(I) > MaxDistance) and
      (FriendQuarter(I) = AQuarter) then
    begin
      Result := I;
      Best := FriendDistance(I);
    end;
end;

function TXGroup.NearestEnemyInQuarter(AQuarter: Byte; MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to EnemyCount - 1 do
    { 7B2860 }
    if NotTrue(EnemyDistance(I) >= Best) and NotTrue(EnemyDistance(I) > MaxDistance) and
      (EnemyQuarter(I) = AQuarter) then
    begin
      Result := I;
      Best := EnemyDistance(I);
    end;
end;

function TXGroup.NearestFriend(MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to FriendCount - 1 do
    if NotTrue(FriendDistance(I) >= Best) and NotTrue(FriendDistance(I) > MaxDistance) then  { 7B28DD }
    begin
      Result := I;
      Best := FriendDistance(I);
    end;
end;

function TXGroup.NearestEnemy(MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to EnemyCount - 1 do
    if NotTrue(EnemyDistance(I) >= Best) and NotTrue(EnemyDistance(I) > MaxDistance) then  { 7B2949 }
    begin
      Result := I;
      Best := EnemyDistance(I);
    end;
end;

function TXGroup.ExistsFriend(MaxDistance: Single): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to FriendCount - 1 do
    if NotTrue(FriendDistance(I) > MaxDistance) then
    begin
      Result := True;
      Exit;
    end;
end;

function TXGroup.ExistsEnemy(MaxDistance: Single): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to EnemyCount - 1 do
    if NotTrue(EnemyDistance(I) > MaxDistance) then
    begin
      Result := True;
      Exit;
    end;
end;

function TXGroup.ExistsFriendInQuarter(AQuarter: Byte; MaxDistance: Single): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to FriendCount - 1 do
    if NotTrue(FriendDistance(I) > MaxDistance) and (FriendQuarter(I) = AQuarter) then
    begin
      Result := True;
      Exit;
    end;
end;

function TXGroup.ExistsEnemyInQuarter(AQuarter: Byte; MaxDistance: Single): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to EnemyCount - 1 do
    if NotTrue(EnemyDistance(I) > MaxDistance) and (EnemyQuarter(I) = AQuarter) then
    begin
      Result := True;
      Exit;
    end;
end;


function TXGroup.NearestInFront(MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to EnemyCount - 1 do
    { 7B2AFE }
    if NotTrue(EnemyDistance(I) > MaxDistance) and NotTrue(EnemyDistance(I) >= Best) and
      Sub_007B493C(EnemyGroup(I)) then
    begin
      Result := I;
      Best := EnemyDistance(I);
    end;
end;

function TXGroup.NearestFacing(MaxDistance: Single): Integer;
var I: Integer; Best: Single;
begin
  Result := -1;
  Best := 3.4E38;
  for I := 0 to EnemyCount - 1 do
    { 7B2B82 }
    if NotTrue(EnemyDistance(I) > MaxDistance) and NotTrue(EnemyDistance(I) >= Best) and
      EnemyGroup(I).Sub_007B493C(Self) then
    begin
      Result := I;
      Best := EnemyDistance(I);
    end;
end;

function TXGroup.FriendBetween(Target: TXGroup): TXGroup;
var I: Integer; D0, D: Single; G: TXGroup;
begin
  Result := nil;
  D0 := FastDistance(Target);
  for I := 0 to FriendCount - 1 do
  begin
    G := FriendGroup(I);
    D := G.FastDistance(Target);
    if (D0 > D) and (Target.Quarter(G, FRQFOV) = 2) then
    begin
      Result := G;
      Exit;
    end;
  end;
end;

function TXGroup.EnemyBetween(Target: TXGroup): TXGroup;
var I: Integer; D0, D: Single; G: TXGroup;
begin
  Result := nil;
  D0 := FastDistance(Target);
  for I := 0 to EnemyCount - 1 do
  begin
    G := EnemyGroup(I);
    D := G.FastDistance(Target);
    if (D0 > D) and (Target.Quarter(G, FRQFOV) = 2) then
    begin
      Result := G;
      Exit;
    end;
  end;
end;

{ the four corners of the group rectangle on the ground (front left, front right, back right, back left) }
procedure TXGroup.Corners(out P1, P2, P3, P4: TAffineVector);
var
  W, H: Single;
  Dir, Pos, L, R: TAffineVector;
begin
  Dir := FDirection;
  Pos := FPosition;
  L := VNormalize(RotateY3(Dir, Pi / 2));
  R := VNormalize(RotateY3(Dir, -Pi / 2));
  W := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  H := (FGameObjectsGrid.MaxY + FGameObjectsGrid.MinY) / 2;
  P1 := VAdd(VAdd(Pos, VScale(Dir, (1.1 + H) * FMinY)), VScale(L, W * FMinX));
  P2 := VAdd(VAdd(Pos, VScale(Dir, (1.1 + H) * FMinY)), VScale(R, W * FMinX));
  P3 := VAdd(VSub(Pos, VScale(Dir, (H + 1) * FMinY)), VScale(R, W * FMinX));
  P4 := VAdd(VSub(Pos, VScale(Dir, (H + 1) * FMinY)), VScale(L, W * FMinX));
end;

function CrossesRect(const S, T: TAffineVector; G: TXGroup): Boolean;
var A, B, C, D: TAffineVector; HX, HZ: Single;
begin
  G.Corners(A, B, C, D);
  Result := Segments2DIntersect(S[0], S[2], T[0], T[2], A[0], A[2], B[0], B[2], HX, HZ) or
    Segments2DIntersect(S[0], S[2], T[0], T[2], B[0], B[2], C[0], C[2], HX, HZ) or
    Segments2DIntersect(S[0], S[2], T[0], T[2], C[0], C[2], D[0], D[2], HX, HZ) or
    Segments2DIntersect(S[0], S[2], T[0], T[2], D[0], D[2], A[0], A[2], HX, HZ);
end;

function TXGroup.FriendCrossing(Target: TXGroup): TXGroup;
var I: Integer; S, T: TAffineVector; G: TXGroup;
begin
  Result := nil;
  S := FPosition;
  T := Target.FPosition;
  for I := 0 to FriendCount - 1 do
  begin
    G := FriendGroup(I);
    if CrossesRect(S, T, G) then
    begin
      Result := G;
      Exit;
    end;
  end;
end;

function TXGroup.EnemyCrossing(Target: TXGroup): TXGroup;
var I: Integer; S, T: TAffineVector; G: TXGroup;
begin
  Result := nil;
  S := FPosition;
  T := Target.FPosition;
  for I := 0 to EnemyCount - 1 do
  begin
    G := EnemyGroup(I);
    if CrossesRect(S, T, G) then
    begin
      Result := G;
      Exit;
    end;
  end;
end;

function GroupInCone(Self_, It: TXGroup; const Dir: TAffineVector; Angle: Single): Boolean;
var W, H: Single; Up, Side, P: TAffineVector;
begin
  Result := True;
  Up := It.FDirection;
  Side := RotateY3(Up, Pi / 2);
  W := (It.FGameObjectsGrid.MaxX - It.FGameObjectsGrid.MinX) * It.FMinX;
  H := (It.FGameObjectsGrid.MinY - It.FGameObjectsGrid.MaxY) * It.FMinY;
  P := It.FPosition;
  if PointInCone(Self_.FPosition, Dir, P, Angle) then Exit;
  P := VAdd(VAdd(P, VScale(Side, W / 2)), VScale(Up, H / 2));
  if PointInCone(Self_.FPosition, Dir, P, Angle) then Exit;
  P := VSub(P, VScale(Up, H));
  if PointInCone(Self_.FPosition, Dir, P, Angle) then Exit;
  P := VSub(P, VScale(Side, W));
  if PointInCone(Self_.FPosition, Dir, P, Angle) then Exit;
  P := VAdd(P, VScale(Up, H));
  if PointInCone(Self_.FPosition, Dir, P, Angle) then Exit;
  Result := False;
end;

function TXGroup.FriendInCone(Target: TXGroup; Angle: Single): TXGroup;
var D0: Single; I: Integer; Dir: TAffineVector; It: TXGroup;
begin
  Result := nil;
  D0 := FastDistance(Target);
  Dir := VSub(Target.FPosition, FPosition);
  if VLength(Dir) > cXMathEpsilon then
    NormalizeV(Dir)
  else
    Dir := cXVector;
  for I := 0 to FriendCount - 1 do
  begin
    It := FriendGroup(I);
    if NotTrue(FastDistance(It) >= D0) then  { 7B30AD }
      if GroupInCone(Self, It, Dir, Angle) then
      begin
        Result := It;
        Exit;
      end;
  end;
end;

function TXGroup.EnemyInCone(Target: TXGroup; Angle: Single): TXGroup;
var D0: Single; I: Integer; Dir: TAffineVector; It: TXGroup;
begin
  Result := nil;
  D0 := FastDistance(Target);
  Dir := VSub(Target.FPosition, FPosition);
  if VLength(Dir) > cXMathEpsilon then
    NormalizeV(Dir)
  else
    Dir := cXVector;
  for I := 0 to EnemyCount - 1 do
  begin
    It := EnemyGroup(I);
    if NotTrue(FastDistance(It) >= D0) then  { 7B352D }
      if GroupInCone(Self, It, Dir, Angle) then
      begin
        Result := It;
        Exit;
      end;
  end;
end;

function TXGroup.Between(const First, Last: TAffineVector): TXGroup;
var I: Integer; G: TXGroup;
begin
  Result := nil;
  for I := 0 to EnemyCount - 1 do
  begin
    G := EnemyGroup(I);
    if CrossesRect(First, Last, G) then
    begin
      Result := G;
      Exit;
    end;
  end;
  for I := 0 to FriendCount - 1 do
  begin
    G := FriendGroup(I);
    if CrossesRect(First, Last, G) then
    begin
      Result := G;
      Exit;
    end;
  end;
end;


procedure TXGroup.UpdateDirection;
var I: Integer; V: TAffineVector;
begin
  if GetCountGameObjects > 0 then
  begin
    FDirection := cNullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      V := TXGameObject(FGameObjects.FList^[I]).Sub_007CC1B8;
      FDirection[0] := FDirection[0] + V[0];
      FDirection[2] := FDirection[2] + V[2];
    end;
    if VSameEps(FDirection, cNullVector) then
      FDirection := FTargetDirection
    else
      NormalizeV(FDirection);
  end;
end;

procedure TXGroup.UpdatePosition;
var I: Integer; GO: TXGameObject;
begin
  if GetCountGameObjects > 0 then
  begin
    FPosition := cNullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      GO := TXGameObject(FGameObjects.FList^[I]);
      FPosition[0] := FPosition[0] + GO.Position.X;
      FPosition[2] := FPosition[2] + GO.Position.Z;
    end;
    ScaleV(FPosition, 1 / GetCountGameObjects);
  end;
end;

procedure TXGroup.CalcCentralPosition;
var I: Integer; GO: TXGameObject; V: TAffineVector;
begin
  if GetCountGameObjects > 0 then
  begin
    FPosition := cNullVector;
    FDirection := cNullVector;
    for I := 0 to GetCountGameObjects - 1 do
    begin
      GO := TXGameObject(FGameObjects.FList^[I]);
      FPosition[0] := FPosition[0] + GO.Position.X;
      FPosition[2] := FPosition[2] + GO.Position.Z;
      V := GO.Sub_007CC1B8;
      FDirection[0] := FDirection[0] + V[0];
      FDirection[2] := FDirection[2] + V[2];
    end;
    ScaleV(FPosition, 1 / GetCountGameObjects);
    if VSameEps(FDirection, cNullVector) then
      FDirection := FTargetDirection
    else
      NormalizeV(FDirection);
    FField0611 := G_008FA508.NewTime;
  end;
end;

procedure TXGroup.FastCalcCentralPosition;
var
  J, N: Integer;
  BestD: Single;
  Unique: Boolean;
  Pts: array[1..3] of TAffineVector;
  XS, YS: array[1..4] of Integer;
  W, H, I, K: Integer;
  Grid: TXGameObjectsGrid;

  { native $007B3BA8 (nested): first occupied cell from (Row, Col), stepping DCol along the row and DRow when a
    row is left }
  procedure FindCell(Row, Col, DRow, DCol: Integer; var ORow, OCol: Integer);
  begin
    while (Row < FGameObjectsGrid.Height) and (Col < FGameObjectsGrid.Width) and (Row >= 0) and (Col >= 0) do
    begin
      if FGameObjectsGrid.Sub_007C126C(Row, Col) <> nil then
      begin
        ORow := Row;
        OCol := Col;
        Exit;
      end;
      Inc(Col, DCol);
      if Col = -1 then
      begin
        Col := FGameObjectsGrid.Width - 1;
        Inc(Row, DRow);
      end;
      if Col = FGameObjectsGrid.Width then
      begin
        Col := 0;
        Inc(Row, DRow);
      end;
    end;
  end;

begin
  Grid := FGameObjectsGrid;
  if Grid.Count <= 0 then Exit;
  if FField0611 = G_008FA508.NewTime then Exit;
  W := Grid.Width;
  H := Grid.Height;
  SetVec3(FPosition, 0, 0, 0);
  { PORT: the native arrays are not initialised; cells not found keep stack garbage there }
  FillChar(XS, SizeOf(XS), 0);
  FillChar(YS, SizeOf(YS), 0);
  if H > 2 then
  begin
    FindCell(1, 0, 1, 1, XS[1], YS[1]);
    FindCell(H - 2, 0, -1, 1, XS[2], YS[2]);
    FindCell(1, W - 1, 1, -1, XS[3], YS[3]);
    FindCell(H - 2, W - 1, -1, -1, XS[4], YS[4]);
  end
  else
  begin
    FindCell(0, 0, 1, 1, XS[1], YS[1]);
    FindCell(H - 1, 0, -1, 1, XS[2], YS[2]);
    FindCell(0, W - 1, 1, -1, XS[3], YS[3]);
    FindCell(H - 1, W - 1, -1, -1, XS[4], YS[4]);
  end;
  N := 4;
  I := 1;
  while I <= N do
  begin
    Unique := True;
    for K := 1 to I - 1 do
      if (XS[I] = XS[K]) and (YS[I] = YS[K]) then
        Unique := False;
    if not Unique then
    begin
      for J := I to 3 do
      begin
        XS[J] := XS[J + 1];
        YS[J] := YS[J + 1];
      end;
      Dec(N);
      Dec(I);
    end;
    Inc(I);
    if I > N then
      Break;
  end;
  FPosition := cNullVector;
  for I := N downto 1 do
    if Grid.Sub_007C126C(XS[I], YS[I]) = nil then
    begin
      for J := I to N - 1 do
      begin
        XS[J] := XS[J + 1];
        YS[J] := YS[J + 1];
      end;
      Dec(N);
    end;
  if N = 3 then
  begin
    for I := 1 to 3 do
      SetVec3(Pts[I], TXGameObject(Grid.Sub_007C126C(XS[I], YS[I])).Position.X, 0,
        TXGameObject(Grid.Sub_007C126C(XS[I], YS[I])).Position.Z);
    BestD := 0;
    for I := 1 to 3 do
      if VDistance(Pts[I], Pts[I mod 3 + 1]) > BestD then
      begin
        BestD := VDistance(Pts[I], Pts[I mod 3 + 1]);
        FPosition := Weighted3(Pts[I], Pts[I mod 3 + 1], 0.5, 0.5);
      end;
  end
  else if N > 0 then
  begin
    for I := 1 to N do
    begin
      FPosition[0] := TXGameObject(Grid.Sub_007C126C(XS[I], YS[I])).Position.X + FPosition[0];
      FPosition[2] := TXGameObject(Grid.Sub_007C126C(XS[I], YS[I])).Position.Z + FPosition[2];
    end;
    ScaleV(FPosition, 1 / N);
  end
  else
  begin
    CalcCentralPosition;
    FField0611 := G_008FA508.NewTime;
    Exit;
  end;
  FDirection := cNullVector;
  for I := 1 to N do
    AddV(FDirection, TXGameObject(Grid.Sub_007C126C(XS[I], YS[I])).Sub_007CC1B8);
  FDirection[1] := 0;
  if VSameEps(FDirection, cNullVector) then
    FDirection := FTargetDirection
  else
    NormalizeV(FDirection);
  FField0611 := G_008FA508.NewTime;
end;


{ 0x7B40C4 / 0x7B4218: the side offsets of both row ends are scaled by a local that is set to 0 at the start
  ([esp] = 0 at 0x7B40D8 / 0x7B422C, read as [esp+4] after the push at 0x7B416D / 0x7B42C1), not by W, so both ends
  are the row centre itself }
function XGroupRowCentre(const APosition, ADirection: TAffineVector; W, AMinX, AMinY: Single;
  AFront: Boolean): TAffineVector;
var Side: Single; Dir, L, Rt, S, P1, P2: TAffineVector;
begin
  Side := 0;
  Dir := VNormalize(ADirection);
  L := VNormalize(RotateY3(Dir, Pi / 2));
  Rt := VNormalize(RotateY3(Dir, -Pi / 2));
  if AFront then
  begin
    S := VAdd(APosition, VScale(Dir, W * AMinY));
    P1 := VAdd(S, VScale(L, Side * AMinX));
    S := VAdd(APosition, VScale(Dir, W * AMinY));
    P2 := VAdd(S, VScale(Rt, Side * AMinX));
  end
  else
  begin
    S := VSub(APosition, VScale(Dir, W * AMinY));
    P1 := VAdd(S, VScale(Rt, Side * AMinX));
    S := VSub(APosition, VScale(Dir, W * AMinY));
    P2 := VAdd(S, VScale(L, Side * AMinX));
  end;
  Result := Lerp3(P1, P2, 0.5);
end;

procedure TXGroup.FirstRowCenter(out R: TAffineVector);
var W: Single;
begin
  W := (FGameObjectsGrid.MaxY + FGameObjectsGrid.MinY) / 2;
  R := XGroupRowCentre(FPosition, FDirection, W, FMinX, FMinY, True);
end;

procedure TXGroup.LastRowCenter(out R: TAffineVector);
var W: Single;
begin
  W := (FGameObjectsGrid.MaxY + FGameObjectsGrid.MinY) / 2;
  R := XGroupRowCentre(FPosition, FDirection, W, FMinX, FMinY, False);
end;

procedure TXGroup.RightSidePoint(out R: TAffineVector);
var W: Single; Dir, Rt: TAffineVector;
begin
  W := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  Dir := VNormalize(FDirection);
  VNormalize(RotateY3(Dir, Pi / 2));
  Rt := VNormalize(RotateY3(Dir, -Pi / 2));
  R := VAdd(FPosition, VScale(Rt, W * FMinX));
end;

procedure TXGroup.LeftSidePoint(out R: TAffineVector);
var W: Single; Dir, L: TAffineVector;
begin
  W := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  Dir := VNormalize(FDirection);
  L := VNormalize(RotateY3(Dir, Pi / 2));
  VNormalize(RotateY3(Dir, -Pi / 2));
  R := VAdd(FPosition, VScale(L, W * FMinX));
end;

function TXGroup.HasDirectPath(Target: TXGroup): Boolean;
var A, B: TAffineVector;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  A := FPosition;
  B := Target.FPosition;
  Result := CanPass(A, B, 1.0);
end;

procedure TXGroup.TurnPosition(const ADirection: TAffineVector; out R: TAffineVector; A, B: Single);
var Dir, Pos: TAffineVector;
begin
  Dir := ADirection;
  FastCalcCentralPosition;
  Pos := FPosition;
  WalkablePoint(Pos, Dir, A * B, 1.0, R);
end;

procedure TXGroup.TurnTo(Target: TXGroup);
begin
  if Target <> nil then
  begin
    FastCalcCentralPosition;
    Target.FastCalcCentralPosition;
    FTargetDirection := VNormalize(VSub(Target.FPosition, FPosition));
    Sub_007B7264;
  end;
end;

function TXGroup.TargetDirectionAngle: Single;
begin
  Result := AxisAngle(FTargetDirection);
end;

function TXGroup.TargetBackAngle: Single;
var V: TAffineVector;
begin
  V[0] := -FTargetDirection[0]; V[1] := -FTargetDirection[1]; V[2] := -FTargetDirection[2];
  Result := AxisAngle(V);
end;

procedure TXGroup.ComeToNoTest(Target: TXGroup; out R: TAffineVector; ADistance: Single);
var D: TAffineVector;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  D := NormDir(FPosition, Target.FPosition);
  D := VScale(D, ADistance);
  R := VAdd(Target.FPosition, D);
end;

procedure TXGroup.ComeTo(Target: TXGroup; out R: TAffineVector; ADistance: Single);
var D, P: TAffineVector;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  D := NormDir(FPosition, Target.FPosition);
  P := Target.FPosition;
  WalkablePoint(P, D, ADistance, 1.0, R);
end;

procedure TXGroup.Evade(Target: TXGroup; out R: TAffineVector; ADistance: Single);
var D, P, N: TAffineVector;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  D := VSub(Target.FPosition, FPosition);
  N := VNormalize(D);
  D[0] := -N[0]; D[1] := -N[1]; D[2] := -N[2];
  P := FPosition;
  WalkablePoint(P, D, ADistance, 1.0, R);
end;

function TXGroup.AngleTo(Target: TXGroup): Single;
var V: TAffineVector;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  V := VNormalize(VSub(Target.FPosition, FPosition));
  Result := AxisAngle(V);
end;

function TXGroup.DirectionAngle: Single;
begin
  Result := AxisAngle(FDirection);
end;

procedure TXGroup.WalkablePoint(const Origin, Heading: TAffineVector; ADistance, AStep: Single; out Output: TAffineVector);
var
  I, Count: Integer;
  CellX, CellY, PrevX, PrevY: Integer;
  StartPoint, EndPoint, Current: TAffineVector;
begin
  StartPoint := VAdd(Origin, VScale(VNormalize(Heading), AStep / 10));
  EndPoint := VAdd(StartPoint, VScale(VNormalize(Heading), ADistance));
  Count := RoundS(Distance2D(StartPoint, EndPoint) / AStep);
  Output := Origin;
  if Count <> 0 then
  begin
    PrevX := -1;
    PrevY := -1;
    for I := 0 to Count do
    begin
      Current := Lerp3(StartPoint, EndPoint, I / Count);
      TXWorld(FCollisionInterface.FWorld).Sub_007D9374(Current, CellX, CellY);
      if (CellX <> PrevX) or (PrevY <> CellY) then
      begin
        if not FCollisionInterface.Sub_0084A7D8(CellX, CellY) then
          Exit;
        PrevX := CellX;
        PrevY := CellY;
      end;
      Output := Current;
    end;
  end
  else
  begin
    Current := Lerp3(StartPoint, EndPoint, 0.5);
    TXWorld(FCollisionInterface.FWorld).Sub_007D9374(Current, CellX, CellY);
    if FCollisionInterface.Sub_0084A7D8(CellX, CellY) then
      Output := Current;
  end;
end;


function TXGroup.Sub_007B493C(P: TXGroup): Boolean;
var
  R, Flag: Boolean;
  HW, HH, S: Single;
  X1, X2, X3, X4, I: Integer;
  Rv, Lv, D, P1, P2, N: TAffineVector;
  C: array[0..3] of TAffineVector;
begin
  R := False;
  X1 := FGameObjectsGrid.MinX; X2 := FGameObjectsGrid.MaxX; X3 := FGameObjectsGrid.MinY; X4 := FGameObjectsGrid.MaxY;
  HW := (X1 + X2) / 2;
  HH := (X3 + X4) / 2;
  D := VNormalize(FDirection);
  Rv := VNormalize(RotateY3(D, Pi / 2));
  Lv := VNormalize(RotateY3(D, -Pi / 2));
  C[0] := VAdd(VAdd(FPosition, VScale(D, (HH + 1) * FMinY)), VScale(Rv, (HW + 1) * FMinX));
  C[1] := VAdd(VAdd(FPosition, VScale(D, (HH + 1) * FMinY)), VScale(Lv, (HW + 1) * FMinX));
  C[2] := VAdd(VSub(FPosition, VScale(D, (HH + 1) * FMinY)), VScale(Rv, (HW + 1) * FMinX));
  C[3] := VAdd(VSub(FPosition, VScale(D, (HH + 1) * FMinY)), VScale(Lv, (HW + 1) * FMinX));
  X1 := P.FGameObjectsGrid.MinX; X2 := P.FGameObjectsGrid.MaxX; X3 := P.FGameObjectsGrid.MinY; X4 := P.FGameObjectsGrid.MaxY;
  HW := (X1 + X2) / 2;
  HH := (X3 + X4) / 2;
  D := VNormalize(P.FDirection);
  Rv := VNormalize(RotateY3(D, Pi / 2));
  Lv := VNormalize(RotateY3(D, -Pi / 2));
  P1 := VAdd(VAdd(P.FPosition, VScale(D, (HH + 1) * P.FMinY)), VScale(Rv, (HW + 1) * P.FMinX));
  P2 := VAdd(VAdd(P.FPosition, VScale(D, (HH + 1) * P.FMinY)), VScale(Lv, (HW + 1) * P.FMinX));
  N := Cross3(VSub(P1, C[0]), D);
  S := N[1];
  Flag := False;
  for I := 0 to 3 do
  begin
    N := Cross3(VSub(P1, C[I]), D);
    if NotTrue(N[1] * S >= 0) then begin Flag := True; Break; end;  { 7B4E82 }
    N := Cross3(VSub(P2, C[I]), D);
    if NotTrue(N[1] * S >= 0) then begin Flag := True; Break; end;  { 7B4EBF }
  end;
  if Flag then
    for I := 0 to 3 do
      if VDot(VSub(C[I], P1), D) > 0 then
      begin
        R := True;
        Break;
      end;
  Result := R;
end;

function TXGroup.GetFormationRows: Integer;
begin
  Result := FGameObjectsGrid.Sub_007C2238(FField0819);
end;

procedure TXGroup.Sub_007B4F3C(out R: TAffineVector);
begin
  R := RotateY3(FField0821, -Pi / 2);
end;

function TXGroup.Sub_007B4F3C: TAffineVector;
begin
  Sub_007B4F3C(Result);
end;

procedure TXGroup.GetTargetPosition(ATrack: Boolean; out R: TAffineVector);
var N: Integer;
begin
  if ATrack then
  begin
    N := TrackCount;
    if N > 0 then
      TrackPosition(N - 1, R)
    else
      R := FTargetPosition;
  end
  else
    R := FTargetPosition;
end;

procedure TXGroup.GetCurrentCentralPosition(ATrack: Boolean; out R: TAffineVector);
var N: Integer;
begin
  if ATrack then
  begin
    N := TrackCount;
    if N > 0 then
      TrackPosition(N - 1, R)
    else
      R := FTargetPosition;
  end
  else
    FirstRowCenter(R);
end;

procedure TXGroup.GetDirectDirection(ATrack: Boolean; out R: TAffineVector);
var N: Integer; A: Single;
begin
  if ATrack then
  begin
    N := TrackCount;
    if N > 0 then
    begin
      TrackAngle(N - 1, A);
      R := AngleToDirection(A + 180);
    end
    else
      R := FTargetDirection;
  end
  else
    R := FTargetDirection;
end;

procedure TXGroup.GetDirection(ATrack: Boolean; out R: TAffineVector);
var N: Integer; A: Single;
begin
  if ATrack then
  begin
    N := TrackCount;
    if N > 0 then
    begin
      TrackAngle(N - 1, A);
      R := AngleToDirection(A + 180);
    end
    else
      R := FDirection;
  end
  else
    R := FDirection;
end;

procedure TXGroup.Sub_007B50B8;
var I: Integer; GO: TXGameObject;
begin
  FStateTargetPosition.Sub_00890D00(FField0822);
  FStateTargetAngle := FField0820;
  if G_008FA508.RecordManager.Sub_00732EF8(Self) then
  begin
    if FStretchWallMode then
    begin
      for I := 0 to GetCountGameObjects - 1 do
      begin
        GO := TXGameObject(FGameObjects.FList^[I]);
        TXTrackPoint(GO.FField0495).Sub_007D6E70(TXTrackPoint(GO.FField0495).F164);
      end;
    end
    else
      for I := 0 to GetCountGameObjects - 1 do
        TXTrackPoint(TXGameObject(FGameObjects.FList^[I]).FField0495).Sub_007D6E70(nil);
    FGameObjectsGrid.Sub_007C2544(FField0819);
    FGameObjectsGrid.Sub_007C0540;
  end;
end;

function TXGroup.AddAction: TXStateMachineStack;
begin
  Result := TXStateMachineStack.Create;
  FActions.Push(Result);
end;

function TXGroup.ActionCount: Integer;
begin
  Result := FActions.FCount;
end;

function TXGroup.GetAction(Index: Integer): TXStateMachineStack;
begin
  if Cardinal(Index) < Cardinal(FActions.FCount) then { the original compares Index unsigned }
    Result := TXStateMachineStack(FActions.Get(Index))
  else
    Result := nil;
end;

procedure TXGroup.RemoveAction(Index: Integer);
begin
  if Cardinal(Index) < Cardinal(FActions.FCount) then { the original compares Index unsigned }
    FActions.DeleteAndFree(Index);
end;

procedure TXGroup.ClearActions;
begin
  FActions.Clean;
end;

procedure TXGroup.AddTrack;
var V: TVector;
begin
  if G_008FA508.RecordManager.Sub_00732850(Self) then
  begin
    V[0] := FField0822[0];
    V[1] := FField0822[2];
    V[2] := FField0820;
    V[3] := FField0819;
    TVectorList(FField0953).Add(V);
  end;
end;

procedure TXGroup.ClearTrack;
begin
  if G_008FA508.RecordManager.Sub_007328E4(Self) then
    TVectorList(FField0953).Clear;
end;

procedure TXGroup.DeleteTrack(Index: Integer);
begin
  if G_008FA508.RecordManager.Sub_00732978(Self, Index) then
    if Cardinal(Index) < Cardinal(FField0953.FCount) then { unsigned as the original }
      FField0953.Delete(Index);
end;

function TXGroup.TrackPosition(Index: Integer; out P: TAffineVector): Boolean;
var V: TVector;
begin
  Result := Cardinal(Index) < Cardinal(FField0953.FCount); { unsigned as the original }
  if Result then
  begin
    V := TVectorList(FField0953).Get(Index);
    P[0] := V[0];
    P[1] := 0;
    P[2] := V[1];
  end
  else
    P := cNullVector;
end;

function TXGroup.TrackAngle(Index: Integer; out A: Single): Boolean;
var V: TVector;
begin
  Result := Cardinal(Index) < Cardinal(FField0953.FCount); { unsigned as the original }
  if Result then
  begin
    V := TVectorList(FField0953).Get(Index);
    A := V[2];
  end
  else
    A := 0;
end;

function TXGroup.TrackCols(Index: Integer; out C: Integer): Boolean;
var V: TVector;
begin
  Result := Cardinal(Index) < Cardinal(FField0953.FCount); { unsigned as the original }
  if Result then
  begin
    V := TVectorList(FField0953).Get(Index);
    C := RoundS(V[3]);
  end
  else
    C := 0;
end;

function TXGroup.TrackCount: Integer;
begin
  Result := FField0953.FCount;
end;

procedure TXGroup.SetDesignTime(Value: Boolean);
begin
  FDesignTime := Value;
end;


function TXGroup.CanPass(const A, B: TAffineVector; AStep: Single): Boolean;
var
  I, Steps, LastX, LastY, J, X, Y, V: Integer;
  World: TXWorld;
  HalfW, HalfH, Level: Integer;
  Mode: Byte;
  Cells: TXWorldCells;
  P, A1, B1: TAffineVector;
  Cell: TXCell;
  Item: TXCollisionInterface;
begin
  Result := False;
  HalfW := 0; { PORT: read before it is set in the native code (stack garbage there) }
  HalfH := 0;
  if VSameEps(B, A) then
  begin
    X := FloorS(2 * A[0]) + HalfW;
    Y := FloorS(2 * A[2]) + HalfH;
    Result := FCollisionInterface.Sub_0084A7D8(X, Y);
    Exit;
  end;
  A1 := VAdd(A, VScale(NormDir(B, A), AStep / 10));
  B1 := VAdd(B, VScale(NormDir(A, B), AStep / 10));
  Steps := RoundS(Distance2D(A1, B1) / AStep);
  World := TXWorld(FCollisionInterface.FWorld);
  HalfW := World.FWidth div 2;
  HalfH := World.FHeight div 2;
  Mode := Ord(FCollisionInterface.FTestPriorityOption);
  Level := FCollisionInterface.FPriority;
  Cells := World.FCells;
  if Steps <> 0 then
  begin
    LastX := -1;
    LastY := -1;
    for I := 0 to Steps do
    begin
      P := Lerp3(A1, B1, I / Steps);
      X := FloorS(2 * P[0]) + HalfW;
      if (X < 0) or (X >= World.FWidth) then Break;
      Y := FloorS(2 * P[2]) + HalfH;
      if (Y < 0) or (Y >= World.FHeight) then Break;
      if (X <> LastX) or (Y <> LastY) then
      begin
        Cell := Cells[Y][X];
        V := Cell.FTag;
        if V <> 1 then
        begin
          case Mode of
            2: if V <= Level then Exit;
            3: if V < Level then Exit;
            4: if V <> Level then Exit;
            5: if V > Level then Exit;
            6: if V >= Level then Exit;
            7: if V = Level then Exit;
          end;
          for J := Cell.FCount - 1 downto 0 do
          begin
            Item := TXCollisionInterface(Cell.FList^[J]);
            if Pointer(Item) <> Pointer(Self) then
              case Mode of
                2: if Item.FPriority <= Level then Exit;
                3: if Item.FPriority < Level then Exit;
                4: if Item.FPriority <> Level then Exit;
                5: if Item.FPriority > Level then Exit;
                6: if Item.FPriority >= Level then Exit;
                7: if Item.FPriority = Level then Exit;
              end;
          end;
        end;
        LastX := X;
        LastY := Y;
      end;
    end;
    Result := True;
  end
  else
  begin
    P := Lerp3(A1, B1, 0.5);
    X := FloorS(2 * P[0]) + HalfW;
    Y := FloorS(2 * P[2]) + HalfH;
    Result := FCollisionInterface.Sub_0084A7D8(X, Y);
  end;
end;

function TXGroup.CanPassPriority(const A, B: TAffineVector; APriority: Integer; AStep: Single): Boolean;
var Old: Integer;
begin
  Old := FCollisionInterface.FPriority;
  FCollisionInterface.FPriority := APriority;
  Result := CanPass(A, B, AStep);
  FCollisionInterface.FPriority := Old;
end;

function TXGroup.Sub_007B59F8(const A, B: TAffineVector; var AOut: TAffineVector; R: Single): Boolean;
var I, K, N: Integer; CellX, CellY, LastX, LastY: Integer; P1, P2: TAffineVector;
begin
  Result := True;
  if VSameEps(B, A) then
  begin
    TXWorld(FCollisionInterface.FWorld).Sub_007D9374(A, CellX, CellY);
    Result := FCollisionInterface.Sub_0084A7D8(CellX, CellY);
    AOut := B;
    Exit;
  end;
  P1 := VAdd(A, VScale(NormDir(B, A), R / 10));
  P2 := VAdd(B, VScale(NormDir(A, B), R / 10));
  N := RoundS(Distance2D(P1, P2) / R);
  if N <> 0 then
  begin
    LastX := -1;
    LastY := -1;
    K := 0;
    for I := 0 to N do
    begin
      AOut := Lerp3(P1, P2, I / N);
      TXWorld(FCollisionInterface.FWorld).Sub_007D9374(AOut, CellX, CellY);
      if (CellX <> LastX) or (LastY <> CellY) then
      begin
        if not FCollisionInterface.Sub_0084A7D8(CellX, CellY) then
        begin
          Result := False;
          Break;
        end;
        LastX := CellX;
        LastY := CellY;
      end;
      Inc(K);
    end;
    LastX := -1;
    LastY := -1;
    for I := K to N do
    begin
      AOut := Lerp3(P1, P2, I / N);
      TXWorld(FCollisionInterface.FWorld).Sub_007D9374(AOut, CellX, CellY);
      if (CellX <> LastX) or (LastY <> CellY) then
      begin
        if FCollisionInterface.Sub_0084A7D8(CellX, CellY) then
        begin
          Result := True;
          Exit;
        end;
        LastX := CellX;
        LastY := CellY;
      end;
    end;
  end
  else
  begin
    TXWorld(FCollisionInterface.FWorld).Sub_007D9374(Lerp3(P1, P2, 0.5), CellX, CellY);
    if not FCollisionInterface.Sub_0084A7D8(CellX, CellY) then
    begin
      Result := False;
      AOut := Lerp3(P1, P2, 0.5);
    end;
  end;
end;

function SignedUnit(V: Single): Single;
begin
  if NotTrue(V >= 0) then  { 7B5CC0 }
    Result := -1
  else
    Result := 1;
end;

function TXGroup.Sub_007B5D74(const P1, P2: TAffineVector; var Res: TAffineVector): Byte;
var
  PtX, PtY, Pt2X, Pt2Y: Integer;
  Len, T, Len2, S1, S2: Single;
  V1, V2, V3, D1, D2, D3, E1, E2, E3: TVec2;
  B: Boolean;
  CellSize, W, H: Integer;
  Cells: TXWorld;
  Dir, Cur, Next, C, Step: TAffineVector;

  { native $007B5CE0 (nested): the cell or a diagonal pair of its neighbours is walkable }
  function Walkable(X, Y: Integer): Boolean;
  begin
    Result := FCollisionInterface.Sub_0084A7D8(X, Y) or
      ((FCollisionInterface.Sub_0084A7D8(X + 1, Y) or FCollisionInterface.Sub_0084A7D8(X - 1, Y)) and
       (FCollisionInterface.Sub_0084A7D8(X, Y + 1) or FCollisionInterface.Sub_0084A7D8(X, Y - 1)));
  end;

  function PointResult: Byte;
  begin
    Res := P1;
    Cells.Sub_007D9374(Res, PtX, PtY);
    if (PtY >= H) or (PtY < 0) or (PtX >= W) or (PtX < 0) then
      Result := 1
    else if not Walkable(PtX, PtY) then
      Result := 2
    else
      Result := 0;
  end;

begin
  Cells := TXWorld(FCollisionInterface.FWorld);
  W := Cells.FWidth;
  H := Cells.FHeight;
  Dir := VSub(P2, P1);
  Dir[1] := 0;
  Len := VLength(Dir);
  if NotTrue(Len >= cXMathEpsilon) then  { 7B5DE7 }
    Exit(PointResult);
  ScaleV(Dir, 1 / Len);
  Next := P1;
  Cur := P1;
  Step := VScale(Dir, 0.05);
  S1 := SignedUnit(Dir[0]);
  S2 := SignedUnit(Dir[2]);
  D1.X := -S1 * 0.25;
  D1.Y := 0.25 * S2;
  D2.X := 0.25 * S1;
  D2.Y := 0.25 * S2;
  D3.X := 0.25 * S1;
  D3.Y := -S2 * 0.25;
  CellSize := Cells.FBlockSize;
  E1 := D1;
  E2 := D2;
  E3 := D3;
  Scale2D(E1, CellSize);
  Scale2D(E2, CellSize);
  Scale2D(E3, CellSize);
  Len2 := Len * Len;
  if NotTrue(Distance2D(P1, P2) >= cXMathEpsilon) then  { 7B5FA0 }
    Exit(PointResult);
  while True do
  begin
    if VDist2XZ(Cur, P1) >= Len2 then
    begin
      Res := P2;
      Break;
    end;
    Res := Next;
    T := 2 * Next[0];
    if Abs(RoundS(T) - T) < cXMathEpsilon then
      if Dir[0] < 0 then Res[0] := Res[0] - 0.05 else Res[0] := 0.05 + Res[0];
    T := 2 * Next[2];
    if Abs(RoundS(T) - T) < cXMathEpsilon then
      if Dir[2] < 0 then Res[2] := Res[2] - 0.05 else Res[2] := 0.05 + Res[2];
    Cells.Sub_007D9374(Res, PtX, PtY);
    if (PtY >= H) or (PtY < 0) or (PtX >= W) or (PtX < 0) then
    begin
      Result := 1;
      Res := Cur;
      Exit;
    end;
    if not Walkable(PtX, PtY) then
    begin
      Result := 2;
      Res := Cur;
      Exit;
    end;
    if not Cells.Sub_007D7CA8(PtY, PtX) then
    begin
      Pt2X := (PtX div CellSize) * CellSize + CellSize div 2;
      Pt2Y := (PtY div CellSize) * CellSize + CellSize div 2;
      C := Cells.Sub_007D9440(Point(Pt2X, Pt2Y));
      C[0] := C[0] - 0.25;
      C[2] := C[2] - 0.25;
      V1.X := C[0] + E1.X; V1.Y := C[2] + E1.Y;
      V2.X := C[0] + E2.X; V2.Y := C[2] + E2.Y;
      V3.X := C[0] + E3.X; V3.Y := C[2] + E3.Y;
    end
    else
    begin
      C := Cells.Sub_007D9440(Point(PtX, PtY));
      V1.X := C[0] + D1.X; V1.Y := C[2] + D1.Y;
      V2.X := C[0] + D2.X; V2.Y := C[2] + D2.Y;
      V3.X := C[0] + D3.X; V3.Y := C[2] + D3.Y;
    end;
    B := LineIntersection(Cur[0], Cur[2], V1.X, V1.Y, V2.X, V2.Y, P1[0], P1[2], P2[0], P2[2]);
    if LineIntersection(Res[0], Res[2], V2.X, V2.Y, V3.X, V3.Y, P1[0], P1[2], P2[0], P2[2]) then
    begin
      if (not B) or (VDist2XZ(Res, P1) < VDist2XZ(Cur, P1)) then
        Cur := Res;
    end
    else if not B then
      Cur := Next;
    if VDist2XZ(Cur, P1) >= Len2 then
    begin
      Res := P2;
      Break;
    end;
    Next := VAdd(Cur, Step);
  end;
  Result := 0;
  Res[1] := 0;
end;

function TXGroup.Sub_007B63E4(O: TXGroup; APriority: Integer; S: Single): Boolean;
var HA, HB, T: Single; A, B, C: TAffineVector; I, N: Integer;
begin
  if O <> nil then
  begin
    Result := True;
    FastCalcCentralPosition;
    O.FastCalcCentralPosition;
    A := FPosition;
    B := O.FPosition;
    if (APriority <> 0) and not CanPassPriority(A, B, APriority, 1) then
      Result := False
    else
    begin
      HA := TXTerrain(G_008FA508.Map.GetTerrain).Sub_0080FFE0(A[0], -A[2]);
      HB := TXTerrain(G_008FA508.Map.GetTerrain).Sub_0080FFE0(B[0], -B[2]);
      HA := HA + S;
      HB := HB + S;
      N := RoundS(Distance2D(FPosition, O.FPosition) / cOneSingle);
      if N = 0 then
        Result := True
      else
        for I := 0 to N do
        begin
          C := Lerp3(A, B, I / N);
          T := LerpS(HA, HB, I / N);
          C[1] := TXTerrain(G_008FA508.Map.GetTerrain).Sub_0081118C(C[0], -C[2]);
          if C[1] > T then
          begin
            Result := False;
            Exit;
          end;
        end;
    end;
  end
  else
    Result := False;
end;

function TXGroup.Sub_007B658C(O: TXGroup; APriority: Integer): Boolean;
var A, B: TAffineVector;
begin
  Result := False;
  if O <> nil then
  begin
    FastCalcCentralPosition;
    O.FastCalcCentralPosition;
    A := FPosition;
    B := O.FPosition;
    if APriority <> 0 then
      Result := CanPassPriority(A, B, APriority, 1.0);
  end;
end;


procedure TXGroup.SetFormationDirection(const ADir: TAffineVector);
var I: Integer; V, D, C, T: TAffineVector; A: Single; GO: TXGameObject;
begin
  if FDesignTime then
  begin
    for I := 0 to GetCountGameObjects - 1 do
    begin
      GO := TXGameObject(FGameObjects.FList^[I]);
      V := ADir;
      V[1] := 0;
      D := GO.Sub_007CC45C;
      A := RadToDegS(ArcCosS(VAngleCosine(V, D)));
      C := Cross3(ADir, D);
      T := C;
      if T[1] > 0 then
        GO.Sub_007CCA74(A)
      else
        GO.Sub_007CCA74(-A);
    end;
  end
  else
    for I := 0 to GetCountGameObjects - 1 do
    begin
      GO := TXGameObject(FGameObjects.FList^[I]);
      TXTrackPoint(GO.FField0495).Sub_007D2788(3);
      TXTrackPoint(GO.FField0495).F80 := ADir;
    end;
  FField0635 := ADir;
end;

procedure TXGroup.SetMinX(Value: Single);
begin
  if (FMinX < Value) or (FMinX > Value) then  { 7BDE69 }
    FFormationChanged := True;
  FMinX := Value;
end;

procedure TXGroup.SetMinY(Value: Single);
begin
  if (FMinY < Value) or (FMinY > Value) then  { 7BDE91 }
    FFormationChanged := True;
  FMinY := Value;
end;

procedure TXGroup.SetOffsetX(Value: Single);
begin
  if (FOffsetX < Value) or (FOffsetX > Value) then  { 7BDEB9 }
    FFormationChanged := True;
  FOffsetX := Value;
end;

procedure TXGroup.SetOffsetY(Value: Single);
begin
  if (FOffsetY < Value) or (FOffsetY > Value) then  { 7BDEE1 }
    FFormationChanged := True;
  FOffsetY := Value;
end;

procedure TXGroup.SetRandomOffset(Value: Boolean);
begin
  if Value <> FRandomOffset then
    FFormationChanged := True;
  FRandomOffset := Value;
end;

procedure TXGroup.SetMovementMode(Value: TXMovementMode);
begin
  FMovementMode := Value;
end;

procedure TXGroup.SetAngle(Value: Single);
begin
  FAngle := Value;
end;

function TXGroup.AreaObject(Index: Integer): TObject;
begin
  if (Index >= 0) and (Index < AreaCount) then
    Result := FField0526.FList^[Index]
  else
    Result := nil;
end;

function TXGroup.AreaCount: Integer;
begin
  Result := FField0526.FCount;
end;

procedure TXGroup.AreaClear;
begin
  FField0526.Clear;
end;

procedure TXGroup.QueryArea(CX, CZ, W, H: Single);
var I: Integer;
begin
  AreaClear;
  TXSpacePartition(TXPlayer(GetPlayer).Sub_0078E3D0).QueryDecalsRect(   { 0x822F50 }
    FField0526, CX - W / 2, CZ - H / 2, CX + W / 2, CZ + H / 2);
  for I := FField0526.FCount - 1 downto 0 do
    if Pointer(FField0526.FList^[I]) = Pointer(Self) then
      FField0526.Delete(I);
end;

procedure TXGroup.SetPicked(Value: Boolean);
var I: Integer;
begin
  if Value <> FPicked then
  begin
    FPicked := Value;
    for I := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.FList^[I]).FPicked := FPicked;
  end;
end;

procedure TXGroup.RebuildCommands;
var I: Integer;
begin
  if not FNoRebuildCmds then
  begin
    FCmds.Clear;
    for I := 0 to GetCountGameObjects - 1 do
      if TXGameObject(FGameObjects.FList^[I]).Sub_007C73D0 <> nil then
        FCmds.Sub_00849518(TXCmds(TXGameObject(FGameObjects.FList^[I]).Sub_007C73D0));
  end;
end;

function TXGroup.HasGameObjectNamed(const AName: String): Boolean;
var I: Integer; S: String;
begin
  Result := False;
  for I := 0 to GetCountGameObjects - 1 do
  begin
    S := TXGameObject(FGameObjects.FList^[I]).Sub_007C7DB8;
    if SameText(AName, S) then
    begin
      Result := True;
      Break;
    end;
  end;
end;

function TXGroup.Nearest(AObject: TOSWBaseSceneObject): TXGameObject;
var I: Integer; Best, D: Single;
begin
  Result := nil;
  Best := 3.4E38;
  if AObject <> nil then
    for I := 0 to GetCountGameObjects - 1 do
    begin
      D := AObject.Sub_004CA604(TXGameObject(FGameObjects.FList^[I]));
      if NotTrue(D >= Best) then  { 7BE199 }
      begin
        Best := D;
        Result := TXGameObject(FGameObjects.FList^[I]);
      end;
    end;
end;

{ corners of the group rectangle (native $007BE1C0..$007BE7F8). Current corners start from FPosition with the
  moving direction (FDirection while game objects move, else FTargetDirection); target corners start from
  FTargetPosition with FTargetDirection. ALeft = side vector rotated by +Pi/2. }
procedure TXGroup.CornerPoint(ATarget: Boolean; ALeft, AFront: Boolean; out R: TAffineVector);
var W, H: Single; D, S, Base, Q: TAffineVector;
begin
  if ATarget then
  begin
    D := VNormalize(FTargetDirection);
    Base := FTargetPosition;
  end
  else
  begin
    if FMovementGameObjects > 0 then
      D := VNormalize(FDirection)
    else
      D := VNormalize(FTargetDirection);
    Base := FPosition;
  end;
  if ALeft then
    S := VNormalize(RotateY3(D, Pi / 2))
  else
    S := VNormalize(RotateY3(D, -Pi / 2));
  W := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  H := (FGameObjectsGrid.MaxY + FGameObjectsGrid.MinY) / 2;
  if AFront then
    Q := VAdd(Base, VScale(D, H * FMinY))
  else
    Q := VSub(Base, VScale(D, H * FMinY));
  R := VAdd(Q, VScale(S, W * FMinX));
end;

procedure TXGroup.TopLeft(out R: TAffineVector);     begin CornerPoint(False, True, True, R); end;
procedure TXGroup.TopRight(out R: TAffineVector);    begin CornerPoint(False, False, True, R); end;
procedure TXGroup.BottomLeft(out R: TAffineVector);  begin CornerPoint(False, True, False, R); end;
procedure TXGroup.BottomRight(out R: TAffineVector); begin CornerPoint(False, False, False, R); end;
procedure TXGroup.FrontRight(out R: TAffineVector);  begin CornerPoint(True, True, True, R); end;
procedure TXGroup.FrontLeft(out R: TAffineVector);   begin CornerPoint(True, False, True, R); end;
procedure TXGroup.BackRight(out R: TAffineVector);   begin CornerPoint(True, True, False, R); end;
procedure TXGroup.BackLeft(out R: TAffineVector);    begin CornerPoint(True, False, False, R); end;

function QuadDistance(const PA, PB: array of TAffineVector): Single;
var I, J: Integer; D: Single;
begin
  Result := 3.4E38;
  if XMath.Sub_0050EF78(PA[0], PA[1], PA[2], PA[3], PB[0][0], PB[0][2]) = 1 then
    Exit(0);
  if XMath.Sub_0050EF78(PB[0], PB[1], PB[2], PB[3], PA[0][0], PA[0][2]) = 1 then
    Exit(0);
  for I := 0 to 3 do
    for J := 0 to 3 do
    begin
      D := OSWGeometry.Sub_004A5D98(PA[I], PA[(I + 1) mod 4], PB[J], PB[(J + 1) mod 4]);
      if NotTrue(D >= Result) then  { 7BEA9E, 7BED1C }
        Result := D;
    end;
end;

function TXGroup.TargetDistance(B: TXGroup): Single;
var PA, PB: array[0..3] of TAffineVector;
begin
  FrontRight(PA[0]); FrontLeft(PA[1]); BackLeft(PA[2]); BackRight(PA[3]);
  B.FrontRight(PB[0]); B.FrontLeft(PB[1]); B.BackLeft(PB[2]); B.BackRight(PB[3]);
  Result := QuadDistance(PA, PB);
end;

function TXGroup.FormationDepth: Single;
begin
  Result := (FGameObjectsGrid.MaxY - FGameObjectsGrid.MinY + 1) * FMinY;
end;

function TXGroup.FormationWidth: Single;
begin
  Result := (FGameObjectsGrid.MaxX - FGameObjectsGrid.MinX + 1) * FMinX;
end;

function TXGroup.FastDistance(Target: TXGroup): Single;
begin
  FastCalcCentralPosition;
  Target.FastCalcCentralPosition;
  Result := Distance2D(FPosition, Target.FPosition);
end;

function TXGroup.Distance(B: TXGroup): Single;
var PA, PB: array[0..3] of TAffineVector;
begin
  FastCalcCentralPosition;
  B.FastCalcCentralPosition;
  TopLeft(PA[0]); TopRight(PA[1]); BottomRight(PA[2]); BottomLeft(PA[3]);
  B.TopLeft(PB[0]); B.TopRight(PB[1]); B.BottomRight(PB[2]); B.BottomLeft(PB[3]);
  Result := QuadDistance(PA, PB);
end;

function TXGroup.CircularRadius: Single;
var Last, Cnt, N: Integer;
begin
  Last := GetCountGameObjects - 1;
  if Last >= 1 then
    Dec(Last);
  Cnt := 1;
  N := 0;
  while Last > N do
  begin
    Inc(Cnt);
    N := N + TruncS(6.283185307179586 * FMinY * Cnt / FMinX);
  end;
  Result := Cnt * FMinY;
end;

function TXGroup.Sub_007BEDC0(const B, C, D, E: TAffineVector; P6: TXGroup): Boolean;
var
  LC, L10, L14, L18, L1C, L20, L24: Single;
  I, J: Integer;
  QQ, RR: array[0..1, 0..3] of TAffineVector;
  RD, Dif, Ctr, RE: TAffineVector;
begin
  FastCalcCentralPosition;
  P6.FastCalcCentralPosition;
  RD := D;
  OSWGeometry.Sub_004A3A84(RD, cYVector, Pi / 2);
  RE := E;
  OSWGeometry.Sub_004A3A84(RE, cYVector, Pi / 2);
  L20 := 0;
  if FCircularBuilded and P6.FCircularBuilded then
  begin
    L20 := CircularRadius * FIntersectionKoef;
    L24 := P6.CircularRadius * P6.FIntersectionKoef;
    Result := L20 + L24 > Distance2D(B, C);
    Exit;
  end;
  if not FCircularBuilded and not P6.FCircularBuilded then
  begin
    LC := P6.FGameObjectsGrid.Width * P6.FMinX;
    L10 := P6.FGameObjectsGrid.Height * P6.FMinY;
    L14 := FGameObjectsGrid.Width * FMinX;
    L18 := FGameObjectsGrid.Height * FMinY;
    QQ[1][0] := VAdd(B, VScale(RD, L14 / 2));
    QQ[1][1] := VAdd(QQ[1][0], VScale(D, -L18));
    QQ[1][2] := VAdd(QQ[1][1], VScale(RD, -L14));
    QQ[1][3] := VAdd(QQ[1][2], VScale(D, L18));
    Ctr := Weighted3(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for J := 0 to 3 do
    begin
      Dif := VSub(QQ[1][J], Ctr);
      RR[1][J] := VAdd(Ctr, VScale(Dif, Self.FIntersectionKoef));
    end;
    QQ[0][0] := VAdd(C, VScale(RE, LC / 2));
    QQ[0][1] := VAdd(QQ[0][0], VScale(E, -L10));
    QQ[0][2] := VAdd(QQ[0][1], VScale(RE, -LC));
    QQ[0][3] := VAdd(QQ[0][2], VScale(E, L10));
    Ctr := Weighted3(QQ[0][0], QQ[0][2], 0.5, 0.5);
    for J := 0 to 3 do
    begin
      Dif := VSub(QQ[0][J], Ctr);
      RR[0][J] := VAdd(Ctr, VScale(Dif, P6.FIntersectionKoef));
    end;
    Result := NotTrue(XMath.Sub_00510088(RR[1], RR[0]) >= cXMathEpsilon);  { 7BF303 }
    Exit;
  end
  else if FCircularBuilded then
  begin
    L20 := CircularRadius * FIntersectionKoef;
    LC := P6.FGameObjectsGrid.Width * P6.FMinX;
    L10 := P6.FGameObjectsGrid.Height * P6.FMinY;
    QQ[1][0] := VAdd(C, VScale(RE, LC / 2));
    QQ[1][1] := VAdd(QQ[1][0], VScale(E, -L10));
    QQ[1][2] := VAdd(QQ[1][1], VScale(RE, -LC));
    QQ[1][3] := VAdd(QQ[1][2], VScale(E, L10));
    Ctr := Weighted3(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for I := 0 to 3 do
    begin
      Dif := VSub(QQ[1][I], Ctr);
      RR[1][I] := VAdd(Ctr, VScale(Dif, P6.FIntersectionKoef));
    end;
    Ctr := B;
  end
  else if P6.FCircularBuilded then
  begin
    L20 := P6.CircularRadius * P6.FIntersectionKoef;
    L14 := FGameObjectsGrid.Width * FMinX;
    L18 := FGameObjectsGrid.Height * FMinY;
    QQ[1][0] := VAdd(B, VScale(RD, L14 / 2));
    QQ[1][1] := VAdd(QQ[1][0], VScale(D, -L18));
    QQ[1][2] := VAdd(QQ[1][1], VScale(RD, -L14));
    QQ[1][3] := VAdd(QQ[1][2], VScale(D, L18));
    Ctr := Weighted3(QQ[1][0], QQ[1][2], 0.5, 0.5);
    for I := 0 to 3 do
    begin
      Dif := VSub(QQ[1][I], Ctr);
      RR[1][I] := VAdd(Ctr, VScale(Dif, Self.FIntersectionKoef));
    end;
    Ctr := C;
  end;
  Result := False;
  if XMath.Sub_0050EF78(QQ[1][0], QQ[1][1], QQ[1][2], QQ[1][3], Ctr[0], Ctr[2]) = 1 then
    Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      L1C := OSWGeometry.Sub_004A5AD4(Ctr, QQ[1][I], QQ[1][(I + 1) mod 4]);
      if NotTrue(L1C >= L20) then  { 7BF7CF }
      begin
        Result := True;
        Exit;
      end;
    end;
end;

function TXGroup.RelativeQuarterPoint(X, Z, AAngle: Single): Byte;
var S, T, D, V, Cr: TAffineVector; C, CY: Single;
begin
  if AAngle > 90 then
    AAngle := 90;
  S := FPosition;
  S[1] := 0;
  SetVec3(T, X, 0, Z);
  D := FDirection;
  V := VSub(T, S);
  NormalizeV(D);
  NormalizeV(V);
  C := VDot(D, V);
  Cr := Cross3(D, V);
  CY := Cr[1];
  if NotTrue(Cos(AAngle * 0.5 * (Pi / 180)) >= C) then
    Result := 2
  else if Cos((180 - AAngle * 0.5) * (Pi / 180)) > C then
    Result := 0
  else if CY < 0 then
    Result := 3
  else
    Result := 1;
end;

function TXGroup.Quarter(Other: TXGroup; AAngle: Single): Byte;
var W: Single; D, L, R, PR, PL: TAffineVector;
begin
  if Other = nil then
    Exit(2);
  W := (FGameObjectsGrid.MinX + FGameObjectsGrid.MaxX) / 2;
  D := VNormalize(FDirection);
  L := VNormalize(RotateY3(D, Pi / 2));
  R := VNormalize(RotateY3(D, -Pi / 2));
  PR := VAdd(FPosition, VScale(R, W * FMinX));
  PL := VAdd(FPosition, VScale(L, W * FMinX));
  if PointInCone(PR, R, Other.FPosition, AAngle) then
    Result := 1
  else if PointInCone(PL, L, Other.FPosition, AAngle) then
    Result := 3
  else if NotTrue(VAngleCosine(D, VSub(Other.FPosition, FPosition)) >= 0) then  { 7BFA1A }
    Result := 0
  else
    Result := 2;
end;

function TXGroup.Retreat(ARadius, ADistance: Single): TAffineVector;
var
  N, I: Integer;
  DA, DB, DC: Single;
  Dir, Start, Finish, A, B, C: TAffineVector;
  Other: TXGroup;
begin
  N := 0;
  Result := FPosition;
  Dir := cNullVector;
  for I := 0 to EnemyCount - 1 do
  begin
    Other := EnemyGroup(I);
    if NotTrue(EnemyDistance(I) > ARadius) and (Other.FTagControl <> 8) then
    begin
      Dir := VAdd(NormDir(FPosition, Other.FPosition), Dir);
      Inc(N);
    end;
  end;
  if N <> 0 then
    Dir := VNormalize(VScale(Dir, 1 / N))
  else
  begin
    Dir[0] := -FDirection[0]; Dir[1] := -FDirection[1]; Dir[2] := -FDirection[2];
  end;
  Start := FPosition;
  Finish := VAdd(FPosition, VScale(Dir, ADistance));
  if CanPass(Start, Finish, 1.0) then
    Result := Finish
  else
  begin
    WalkablePoint(FPosition, Dir, ADistance, 1.0, A);
    WalkablePoint(FPosition, RotateY3(Dir, Pi / 4), ADistance, 1.0, B);
    WalkablePoint(FPosition, RotateY3(Dir, -Pi / 4), ADistance, 1.0, C);
    DA := Distance2D(FPosition, A);
    DB := Distance2D(FPosition, B);
    DC := Distance2D(FPosition, C);
    if (DA >= DB) and (DA >= DC) then
      Result := A
    else if (DB >= DA) and (DB >= DC) then
      Result := B
    else
      Result := C;
  end;
end;

function TXGroup.Radius: Single;
var TL, TR, BL: TAffineVector; A, B: Single;
begin
  TopLeft(TL);
  TopRight(TR);
  BottomLeft(BL);
  A := VDistance(TL, TR) / 2;
  B := VDistance(TL, BL) / 2;
  Result := Sqrt(A * A + B * B);
end;

procedure TXGroup.SetStateTargetAngle(Value: Single);
begin
  FStateTargetAngle := Value;
end;

function TXGroup.Sub_007BFD2C(GO: TXGameObject): Integer;
begin
  Result := FGameObjects.IndexOf(GO);
end;

procedure TXGroup.NotifyMovement(GO: TXGameObject; AMoving: Boolean);
begin
  if GameObjectFlag48(GO) and not AMoving then
  begin
    if FMovementGameObjects > 0 then
    begin
      Dec(FMovementGameObjects);
      if FMovementGameObjects = 0 then
        FLastMovementTime := G_008FA508.NewTime;
    end;
  end
  else if not GameObjectFlag48(GO) and AMoving then
    Inc(FMovementGameObjects);
end;

procedure TXGroup.NotifyIndex(GO: TXGameObject; AIndex: Integer);
begin
  if AIndex = FAlignIndex then
  begin
    Inc(FAlignCount);
    if FGameObjects.FCount <= FAlignCount then
    begin
      Inc(FAlignIndex);
      FAlignCount := 0;
      FUnitMinAlign := nil;
      FUnitMaxAlign := nil;
    end;
  end;
end;

procedure TXGroup.NotifyTrack(GO: TXGameObject; ATrack: Integer);
var I, K: Integer; TP: TXTrackPoint;
begin
  if FMakeCollectingPoints then
  begin
    Inc(FCollectingCount);
    if FGameObjects.FCount <= FCollectingCount then
    begin
      Inc(FCollectingIndex);
      FAlignIndex := FCollectingIndex;
      FUnitMinAlign := nil;
      FUnitMaxAlign := nil;
      for I := 0 to FGameObjects.FCount - 1 do
      begin
        TP := TXTrackPoint(TXGameObject(FGameObjects.Get(I)).FField0495);
        K := TP.Sub_007D3118(ATrack);
        if K >= 0 then
          TXTrackPoint(TXGameObject(FGameObjects.FList^[I]).FField0495).Sub_007D1DAC(K);
      end;
      ResetTrack(ATrack);
    end;
  end;
end;

procedure TXGroup.RemoveTrack(GO: TXGameObject);
var TP: TXTrackPoint;
begin
  if FMakeCollectingPoints and TXTrackPoint(GO.FField0495).Sub_007D1968 and (FCollectingCount > 0) then
  begin
    Dec(FCollectingCount);
    if FGameObjects.FCount <= FCollectingCount then
    begin
      TP := TXTrackPoint(GO.FField0495);
      ResetTrack(TP.Sub_007D5A2C(TP.F44 - 1).F10);
    end;
  end;
end;

procedure TXGroup.ResetTrack(AValue: Integer);
begin
  FCollectingCount := 0;
  ExecuteState(FStateCollectingPointReached);
end;

procedure TXGroup.SetDirect(const APosition, ADirection: TAffineVector);
begin
  FTargetPosition := APosition;
  FTargetDirection := ADirection;
end;

procedure TXGroup.SetCentral(const APosition, ADirection: TAffineVector);
begin
  FPosition := APosition;
  FDirection := ADirection;
  FField0611 := G_008FA508.NewTime;
end;

procedure TXGroup.SetVisible(Value: Boolean);
var I: Integer;
begin
  if Value <> FVisible then
  begin
    FVisible := Value;
    for I := 0 to GetCountGameObjects - 1 do
      TXGameObject(FGameObjects.FList^[I]).Visible := FVisible;
  end;
end;

procedure TXGroup.ResetLastTimeFastCalcCentralPosition;
begin
  FField0611 := 0;
end;

procedure TXGroup.SetPath(const ATarget: TAffineVector; ANodes: TXTrackNodeList);
begin
  FFindPath := False;
  FDirectPath := False;
  FField0568 := ANodes.TrackPoints;
  if CanPass(FPosition, ATarget, 0.5) then
  begin
    FField0568.Clear;
    FField0568.Add(FPosition);
    FField0568.Add(ATarget);
    FDirectPath := True;
    if FDirectPathColPointCancel then
      FMakeCollectingPoints := False;
  end
  else
    ANodes.Sub_007E5AA4(Self, FPosition, ATarget);
  if FField0568.FCount > 0 then
  begin
    FFindPath := True;
    Run(ATarget);
  end;
  FField0568 := nil;
end;


{ ---- TXGroups ---- }

procedure TXGroups.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

function TXGroups.GetStateMachine: TXStateMachine;
begin
  if FPlayer <> nil then
    Result := TXPlayer(FPlayer).F28
  else
    Result := nil;
end;

function TXGroups.GetInterval: Integer;
begin
  if FPlayer <> nil then
    Result := TXPlayer(FPlayer).F38
  else
    Result := 100;
end;

function TXGroups.GetDateTimeManager: TXDateTimeManager;
begin
  if FPlayer <> nil then
    Result := TXDateTimeManager(TXPlayer(FPlayer).Sub_0078E3DC)
  else
    Result := nil;
end;

constructor TXGroups.Create(APlayer: TObject);
begin
  inherited Create(TXGroup);
  FPlayer := APlayer;
end;

destructor TXGroups.Destroy;
begin
  inherited Destroy;
end;

function TXGroups.GroupAt(Index: Integer): TXGroup;
begin
  Result := TXGroup(GetItem(Index));
end;

function TXGroups.Sub_007C00F0(Index: Integer): TXGroup; begin Result := GroupAt(Index); end;
function TXGroups.Sub_007C0104(const AName: String): TXGroup; begin Result := FindGroup(AName); end;

function TXGroups.FindGroup(const AName: String): TXGroup;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GroupAt(I).FName, AName) then
    begin
      Result := GroupAt(I);
      Break;
    end;
end;

function TXGroups.AddGroup: TXGroup;
begin
  Result := Add as TXGroup;
end;

procedure TXGroups.ExecuteTick(const DT: Double);
var I: Integer;
begin
  for I := 0 to Count - 1 do
    GroupAt(I).Sub_007B0518(DT);
end;

procedure TXGroups.Load(Stream: TStream; ALegacy: Byte);
var S: AnsiString; N, I: LongInt;
begin
  if Stream <> nil then
  begin
    Clear;
    ValueReader.ReadNativeString(Stream, S);
    Stream.Read(N, 4);
    for I := N - 1 downto 0 do
      AddGroup.Load(Stream, ALegacy);
  end;
end;

procedure TXGroups.Save(Stream: TStream; ALegacy: Byte);
var N, I: LongInt;
begin
  if Stream <> nil then
  begin
    ValueReader.WriteNativeString(Stream, TXPlayer(FPlayer).F0C);
    N := Count;
    Stream.Write(N, 4);
    for I := 0 to Count - 1 do
      GroupAt(I).Save(Stream, ALegacy);
  end;
end;

procedure TXGroup.SetCollectingIndex(Value: Integer);
begin
  FCollectingIndex := Max(1, Value);
end;


{ ---- streaming. The layout below is the original group record of saves and replays: keep every Read/Write
  size and order. ---- }

procedure TXGroup.Load(Stream: TStream; ALegacy: Byte);
var
  I, N, ID, Revision, Key: LongInt;
  S: AnsiString;
  Scalar, Delay: Single;
  B: Boolean;
  Obj: TObject;
  V: LongInt;
begin
  if Stream = nil then Exit;
  ClearGameObjects;
  ValueReader.ReadNativeString(Stream, S);
  FName := S;
  Stream.Read(N, 4);
  if ALegacy > 0 then
  begin
    for I := 0 to N - 1 do
    begin
      Stream.Read(ID, 4);
      Obj := TXSpacePartition(TXPlayer(GetPlayer).Sub_0078E3D0).Sub_00828528(ID);
      if (Obj <> nil) and (Obj is TXGameObject) then
        AddGameObject(TXGameObject(Obj));
    end;
  end
  else
    for I := 0 to N - 1 do
    begin
      ValueReader.ReadNativeString(Stream, S);
      AddGameObject(TXGameObject(TXPlayer(GetPlayer).Sub_0078E3F4(S)));
    end;
  FStateMachine.Sub_00863780(Stream);
  FStateMachine.FField0842 := Self;
  Stream.Read(Fpriority, 4);
  Stream.Read(FInterval, 4);
  Stream.Read(FDeltaTime, 8);
  Stream.Read(FEnabled, 1);
  Stream.Read(B, 1);
  Stream.Read(FTagControl, 4);
  Stream.Read(FMinX, 4);
  Stream.Read(FMinY, 4);
  Stream.Read(FField0307, 4);
  Stream.Read(FField0308, 4);
  Stream.Read(FAngle, 4);
  Stream.Read(FOffsetX, 4);
  Stream.Read(FOffsetY, 4);
  Stream.Read(FMovementMode, 1);
  FGameObjectsGrid.Sub_007C258C(Stream);
  Stream.Read(Scalar, 4);
  FStateTargetPosition.X := Scalar;
  Stream.Read(Scalar, 4);
  FStateTargetPosition.Y := Scalar;
  Stream.Read(Scalar, 4);
  FStateTargetPosition.Z := Scalar;
  Stream.Read(FPosition[0], 4);
  Stream.Read(FPosition[1], 4);
  Stream.Read(FPosition[2], 4);
  Stream.Read(FNearestPoint, 1);
  Stream.Read(FDesignTime, 1);
  Stream.Read(FTargetPosition[0], 4);
  Stream.Read(FTargetPosition[1], 4);
  Stream.Read(FTargetPosition[2], 4);
  Stream.Read(FTargetDirection[0], 4);
  Stream.Read(FTargetDirection[1], 4);
  Stream.Read(FTargetDirection[2], 4);
  Stream.Read(FField0635[0], 4);
  Stream.Read(FField0635[1], 4);
  Stream.Read(FField0635[2], 4);
  Stream.Read(FRandomOffset, 1);
  Stream.Read(FFindPath, 1);
  Stream.Read(FPermitWidthReflection, 1);
  Stream.Read(FPermitHeightReflection, 1);
  Stream.Read(FPicked, 1);
  Stream.Read(FSmoothPointsStart, 1);
  Stream.Read(FSmoothPointsEnd, 1);
  Stream.Read(FMakeCollectingPoints, 1);
  Stream.Read(FUseArrowAngle, 1);
  Stream.Read(FStretchFactor, 4);
  FCmds.Sub_008494A4(Stream);
  Stream.Read(FTag, 4);
  Stream.Read(FTagFloat, 4);
  ValueReader.ReadNativeString(Stream, S);
  FTagString := S;
  Stream.Read(FCircular, 1);
  Stream.Read(FCollectingCount, 4);
  Stream.Read(FStateTargetAngle, 4);
  Stream.Read(FLastMovementTime, 4);
  FLastMovementTime := G_008FA508.NewTime - FLastMovementTime;
  Stream.Read(FPosition, 12);
  Stream.Read(FDirection, 12);
  Stream.Read(FPositionChanged, 1);
  Stream.Read(FPosCorrected, 1);
  ValueReader.ReadNativeString(Stream, S);
  FStateCollectingPointReached := S;
  Stream.Read(FCircularBuilded, 1);
  Stream.Read(FBaseReflect, 1);
  Stream.Read(FFinalReflect, 1);
  Stream.Read(B, 1);
  if B then
  begin
    FCollisionInterface.Sub_0084DC1C(Stream);
    FCollisionInterface.FMask.Sub_0084A298(Stream);
  end;
  Revision := ValueReader.ReadStreamInteger(Stream);
  if Revision >= 1 then
  begin
    Stream.Read(FField0819, 4);
    Stream.Read(FField0822, 12);
    Stream.Read(FField0820, 4);
    Stream.Read(FField0821, 12);
    Stream.Read(FField0825, 1);
    Stream.Read(FExtPointsBuild, 1);
    Stream.Read(FExtPointsMinDist, 4);
    Stream.Read(FExtPointsMaxDist, 4);
    Stream.Read(FExtPointsAngle, 4);
    Stream.Read(FCollectingPointsMinAngle, 4);
    Stream.Read(V, 4);
    SetVisible(V = 0);
    if Revision = 1 then
    begin
      Stream.Seek(Int64(56), soCurrent);
      FCollectingCount := 1;
      FAlignIndex := 1;
    end;
  end;
  if Revision >= 2 then
  begin
    Stream.Read(FCollectingCount, 4);
    Stream.Read(FCollectingIndex, 4);
    Stream.Read(FAlignCount, 4);
    Stream.Read(FAlignIndex, 4);
    Stream.Read(FEnabledAlignToFlagman, 1);
    FField0953.SetCount(ValueReader.ReadStreamInteger(Stream));
    for I := 0 to FField0953.FCount - 1 do
      Stream.Read(TVectorList(FField0953).FList^[I], 16);
    ClearActions;
    for I := ValueReader.ReadStreamInteger(Stream) - 1 downto 0 do
      AddAction.Sub_00865A2C(Stream, nil);
    FFlagman := GetGameObject(ValueReader.ReadStreamInteger(Stream));
    FUnitMinAlign := GetGameObject(ValueReader.ReadStreamInteger(Stream));
    FUnitMaxAlign := GetGameObject(ValueReader.ReadStreamInteger(Stream));
  end;
  if Revision >= 3 then
  begin
    Stream.Read(FDirectPath, 1);
    Stream.Read(FDirectPathColPointCancel, 1);
  end;
  if Revision >= 4 then
  begin
    Stream.Read(Delay, 4);
    Stream.Read(Key, 4);
    if Delay > 0 then
      TXPlayer(GetPlayer).Sub_0078F704(Self, Key, Delay);
  end;
  if Revision >= 5 then
  begin
    Stream.Read(B, 1);
    FGameObjectsGrid.FHasLocked := B;
  end;
  if Revision >= 6 then
  begin
    Stream.Read(FBVRayCastIntersected, 4);
    Stream.Read(B, 1);
    FStretchWallMode := B;
  end;
  if Revision >= 7 then
    Stream.Read(FNoRebuildCmds, 1);
  FFormationChanged := True;
end;

procedure TXGroup.Save(Stream: TStream; ALegacy: Byte);
var
  I, N: LongInt;
  B: Boolean;
  F: Single;
  S: AnsiString;
begin
  if Stream = nil then Exit;
  ValueReader.WriteNativeString(Stream, FName);
  N := GetCountGameObjects;
  Stream.Write(N, 4);
  if ALegacy > 0 then
  begin
    for I := 0 to GetCountGameObjects - 1 do
      Stream.Write(GetGameObject(I).FUniqueID, 4);
  end
  else
    for I := 0 to GetCountGameObjects - 1 do
    begin
      S := GetGameObject(I).Sub_007C7D48;
      ValueReader.WriteNativeString(Stream, S);
    end;
  FStateMachine.Sub_00863620(Stream);
  Stream.Write(Fpriority, 4);
  Stream.Write(FInterval, 4);
  Stream.Write(FDeltaTime, 8);
  Stream.Write(FEnabled, 1);
  B := False; { PORT: the native code writes an uninitialised stack byte here; Load discards it }
  Stream.Write(B, 1);
  Stream.Write(FTagControl, 4);
  Stream.Write(FMinX, 4);
  Stream.Write(FMinY, 4);
  Stream.Write(FField0307, 4);
  Stream.Write(FField0308, 4);
  Stream.Write(FAngle, 4);
  Stream.Write(FOffsetX, 4);
  Stream.Write(FOffsetY, 4);
  Stream.Write(FMovementMode, 1);
  FGameObjectsGrid.Sub_007C2708(Stream);
  F := FStateTargetPosition.X; Stream.Write(F, 4);
  F := FStateTargetPosition.Y; Stream.Write(F, 4);
  F := FStateTargetPosition.Z; Stream.Write(F, 4);
  Stream.Write(FPosition[0], 4);
  Stream.Write(FPosition[1], 4);
  Stream.Write(FPosition[2], 4);
  Stream.Write(FNearestPoint, 1);
  Stream.Write(FDesignTime, 1);
  Stream.Write(FTargetPosition[0], 4);
  Stream.Write(FTargetPosition[1], 4);
  Stream.Write(FTargetPosition[2], 4);
  Stream.Write(FTargetDirection[0], 4);
  Stream.Write(FTargetDirection[1], 4);
  Stream.Write(FTargetDirection[2], 4);
  Stream.Write(FField0635[0], 4);
  Stream.Write(FField0635[1], 4);
  Stream.Write(FField0635[2], 4);
  Stream.Write(FRandomOffset, 1);
  Stream.Write(FFindPath, 1);
  Stream.Write(FPermitWidthReflection, 1);
  Stream.Write(FPermitHeightReflection, 1);
  Stream.Write(FPicked, 1);
  Stream.Write(FSmoothPointsStart, 1);
  Stream.Write(FSmoothPointsEnd, 1);
  Stream.Write(FMakeCollectingPoints, 1);
  Stream.Write(FUseArrowAngle, 1);
  Stream.Write(FStretchFactor, 4);
  FCmds.Sub_00849440(Stream);
  Stream.Write(FTag, 4);
  Stream.Write(FTagFloat, 4);
  ValueReader.WriteNativeString(Stream, FTagString);
  Stream.Write(FCircular, 1);
  Stream.Write(FCollectingCount, 4);
  Stream.Write(FStateTargetAngle, 4);
  F := G_008FA508.NewTime - FLastMovementTime;
  Stream.Write(F, 4);
  Stream.Write(FPosition, 12);
  Stream.Write(FDirection, 12);
  Stream.Write(FPositionChanged, 1);
  Stream.Write(FPosCorrected, 1);
  ValueReader.WriteNativeString(Stream, FStateCollectingPointReached);
  Stream.Write(FCircularBuilded, 1);
  Stream.Write(FBaseReflect, 1);
  Stream.Write(FFinalReflect, 1);
  B := False;
  Stream.Write(B, 1);
  if B then
  begin
    FCollisionInterface.Sub_0084DE08(Stream);
    FCollisionInterface.FMask.Sub_0084A348(Stream);
  end;
  ValueReader.WriteInteger(Stream, 7);
  Stream.Write(FField0819, 4);
  Stream.Write(FField0822, 12);
  Stream.Write(FField0820, 4);
  Stream.Write(FField0821, 12);
  Stream.Write(FField0825, 1);
  Stream.Write(FExtPointsBuild, 1);
  Stream.Write(FExtPointsMinDist, 4);
  Stream.Write(FExtPointsMaxDist, 4);
  Stream.Write(FExtPointsAngle, 4);
  Stream.Write(FCollectingPointsMinAngle, 4);
  N := (Ord(FVisible) xor 1) and $7F;
  Stream.Write(N, 4);
  Stream.Write(FCollectingCount, 4);
  Stream.Write(FCollectingIndex, 4);
  Stream.Write(FAlignCount, 4);
  Stream.Write(FAlignIndex, 4);
  Stream.Write(FEnabledAlignToFlagman, 1);
  ValueReader.WriteInteger(Stream, FField0953.FCount);
  for I := 0 to FField0953.FCount - 1 do
    Stream.Write(TVectorList(FField0953).FList^[I], 16);
  ValueReader.WriteInteger(Stream, FActions.FCount);
  for I := 0 to FActions.FCount - 1 do
    GetAction(I).Sub_008658DC(Stream, nil);
  ValueReader.WriteInteger(Stream, FGameObjects.IndexOf(FFlagman));
  ValueReader.WriteInteger(Stream, FGameObjects.IndexOf(FUnitMinAlign));
  ValueReader.WriteInteger(Stream, FGameObjects.IndexOf(FUnitMaxAlign));
  Stream.Write(FDirectPath, 1);
  Stream.Write(FDirectPathColPointCancel, 1);
  Stream.Write(FDirectDelayExecuteTime, 4);
  Stream.Write(FDirectDelayExecuteState, 4);
  Stream.Write(FGameObjectsGrid.FHasLocked, 1);
  Stream.Write(FBVRayCastIntersected, 4);
  Stream.Write(FStretchWallMode, 1);
  Stream.Write(FNoRebuildCmds, 1);
end;


function TP(GO: TXGameObject): TXTrackPoint; inline;
begin
  Result := TXTrackPoint(GO.FField0495);
end;

function GroupRandom(G: TXGroup): Single; inline;
begin
  Result := TXPlayer(G.GetPlayer).Sub_0078EE24;
end;

{ places the game objects on their formation points (native $007B65FC) }
procedure TXGroup.Sub_007B65FC;
var
  X0, X1, Y0, Y1: Integer;
  XC: Single;
  J, K, N: Integer;
  PX, PZ, Ang, R: Single;
  S, C: Extended;
  O, P: TAffineVector;
  G: TXGameObject;
  Q1: TXTrackPoint;
  Cnt, J2, I, I2, M: Integer;
begin
  if G_008FA508.RecordManager.Sub_00732A2C(Self) then
  begin
    FCollectingCount := 0;
    if FStretchWallMode then
    begin
      for N := 0 to GetCountGameObjects - 1 do
      begin
        G := TXGameObject(FGameObjects.FList^[N]);
        P := TXCastleWallCell(TP(G).F160).FPosition;
        if FDesignTime then
        begin
          G.Sub_007CFD1C(P);
          TP(G).Sub_007D5AC0;
          TP(G).Sub_007D1D34(0);
          TP(G).FE8 := 0;
          TP(G).Sub_007D1AA0(0);
          TP(G).Sub_007D5A40(P);
          G.FField0379 := False;
          G.Sub_007C7FE8(G.Position);
        end
        else
        begin
          Q1 := TP(G);
          Q1.Sub_007D5A2C(Q1.Sub_007D1E20 - 1).FPosition := P;
        end;
        TP(G).Sub_007D223C;
        G.FField0226 := True;
      end;
      if FDesignTime then
        SetFormationDirection(FTargetDirection);
    end
    else
    begin
      FCircularBuilded := FCircular;
      if FCircularBuilded then
      begin
        Cnt := 1;
        N := 0;
        while GetCountGameObjects > N do
        begin
          Inc(Cnt);
          N := N + TruncS(2 * Pi * FMinY * Cnt / FMinX);
        end;
        R := Cnt * FMinY;
        N := TruncS(2 * Pi * R / FMinX);
        for K := 0 to N - 1 do
        begin
          P := VAdd(VScale(RotateY3(FTargetDirection, K * (2 * Pi) / N), R), FTargetPosition);
          if not CanPass(FTargetPosition, P, 0.5) then
          begin
            FCircularBuilded := False;
            Break;
          end;
        end;
      end;
      if not FCircularBuilded then
      begin
        O := FTargetPosition;
        if FUseArrowAngle then
          SetVec3(FTargetDirection, Cos((FAngle + 90.0) * (Pi / 180)), 0, -Sin((FAngle + 90.0) * (Pi / 180)));
        NormalizeV(FTargetDirection);
        Ang := ArcCosS(VAngleCosine(cZNegVector, FTargetDirection));
        if NotTrue(Cross3(cZNegVector, FTargetDirection)[1] >= 0.0) then  { 7B693B }
          Ang := -Ang;
        SinCos(Ang, S, C);
        X0 := FGameObjectsGrid.MinX;
        X1 := FGameObjectsGrid.MaxX;
        Y0 := FGameObjectsGrid.MinY;
        Y1 := FGameObjectsGrid.MaxY;
        XC := (X0 + X1) / 2.0;
        for M := Y0 to Y1 do
          for J2 := X0 to X1 do
            if FGameObjectsGrid.Sub_007C126C(M, J2) <> nil then
            begin
              PX := (J2 - XC) * FMinX;
              PZ := M * FMinY;
              if FRandomOffset then
              begin
                PX := (GroupRandom(Self) - 0.5) * 2.0 * FOffsetX + PX;
                PZ := (GroupRandom(Self) - 0.5) * 2.0 * FOffsetY + PZ;
              end;
              G := TXGameObject(FGameObjectsGrid.Sub_007C126C(M, J2));
              if FDesignTime then
              begin
                G.Position.X := C * PX + S * PZ + O[0];
                G.Position.Z := C * PZ - S * PX + O[2];
                TP(G).Sub_007D5AC0;
                TP(G).Sub_007D1D34(0);
                TP(G).FE8 := 0;
                TP(G).Sub_007D1AA0(0);
                TP(G).Sub_007D5A40(MakeVec3(G.Position.X, 0, G.Position.Z));
                TP(G).Sub_007D223C;
                G.FField0226 := True;
                G.FField0379 := False;
                G.Sub_007C7FE8(G.Position);
              end
              else
              begin
                if TP(G).Sub_007D1E20 > 0 then
                  TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
                TP(G).Sub_007D5A40(MakeVec3(C * PX + S * PZ + O[0], 0, C * PZ - S * PX + O[2]));
                if not TP(G).Sub_007D1CF8 then
                  TP(G).Sub_007D1D34(TP(G).FE8);
                TP(G).Sub_007D223C;
              end;
            end;
        if FDesignTime then
          SetFormationDirection(FTargetDirection);
      end
      else
      begin
        FField0303.Assign(FGameObjects);
        for I := 0 to FField0303.FCount - 2 do
          for J2 := I + 1 to FField0303.FCount - 1 do
          begin
            if TXGameObject(FField0303.FList^[I]).Sub_007C7E80 >= 500 then
            begin
              if TXGameObject(FField0303.FList^[J2]).Sub_007C7E80 < TXGameObject(FField0303.FList^[I]).Sub_007C7E80 then
                FField0303.Exchange(I, J2);
            end
            else if TXGameObject(FField0303.FList^[J2]).Sub_007C7E80 < 500 then
              if TXGameObject(FField0303.FList^[J2]).Sub_007C7E80 > TXGameObject(FField0303.FList^[I]).Sub_007C7E80 then
                FField0303.Exchange(I, J2);
          end;
        M := GetCountGameObjects - 1;
        if (M >= 1) and (TXGameObject(FField0303.FList^[M]).Sub_007C7E80 >= 500) then
          Dec(M);
        Cnt := 1;
        N := 0;
        while M > N do
        begin
          Inc(Cnt);
          N := N + TruncS(2 * Pi * FMinY * Cnt / FMinX);
        end;
        for J := 1 to Cnt do
        begin
          R := J * FMinY;
          N := TruncS(2 * Pi * R / FMinX);
          for K := 0 to N - 1 do
          begin
            P := VAdd(VScale(RotateY3(FTargetDirection, K * (2 * Pi) / N), R), FTargetPosition);
            if FRandomOffset then
              RandomOffsetXZ(P);
            G := TXGameObject(FField0303.FList^[M]);
            if FDesignTime then
            begin
              G.Position.Sub_00890D00(P);
              TP(G).Sub_007D5AC0;
              TP(G).Sub_007D1D34(0);
              TP(G).FE8 := 0;
              TP(G).Sub_007D1AA0(0);
              TP(G).Sub_007D5A40(MakeVec3(G.Position.X, 0, G.Position.Z));
              TP(G).Sub_007D223C;
              G.FField0226 := True;
              G.FField0379 := False;
              G.Sub_007C7FE8(G.Position);
            end
            else
            begin
              P[1] := 0;
              if TP(G).Sub_007D1E20 > 0 then
                TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
              TP(G).Sub_007D5A40(P);
              TP(G).Sub_007D223C;
            end;
            Dec(M);
            if M < 0 then Break;
          end;
          if M < 0 then Break;
        end;
        if TXGameObject(FField0303.FList^[GetCountGameObjects - 1]).Sub_007C7E80 >= 500 then
        begin
          P := FTargetPosition;
          if FRandomOffset then
            RandomOffsetXZ(P);
          G := TXGameObject(FField0303.FList^[GetCountGameObjects - 1]);
          if FDesignTime then
          begin
            G.Position.Sub_00890D00(P);
            TP(G).Sub_007D5AC0;
            TP(G).Sub_007D1D34(0);
            TP(G).FE8 := 0;
            TP(G).Sub_007D1AA0(0);
            TP(G).Sub_007D5A40(MakeVec3(G.Position.X, 0, G.Position.Z));
            TP(G).Sub_007D223C;
          end
          else
          begin
            P[1] := 0;
            if TP(G).Sub_007D1E20 > 0 then
              TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
            TP(G).Sub_007D5A40(P);
            TP(G).Sub_007D223C;
          end;
        end;
      end;
    end;
    if FDesignTime and (FFlagman <> nil) then
      for I2 := 0 to GetCountGameObjects - 1 do
      begin
        G := TXGameObject(FGameObjects.FList^[I2]);
        if TP(G).F12C >= 0 then
        begin
          G.Position.Sub_00890D00(TP(FFlagman).Sub_007D5D78(TP(G).F12C));
          G.FField0379 := False;
          G.Sub_007CBA68(True);
        end;
      end;
    FField0611 := 0;
    FastCalcCentralPosition;
  end;
end;

{ random formation jitter: X before Z, as the native code draws them }
procedure TXGroup.RandomOffsetXZ(var V: TAffineVector);
var RX, RZ: Single;
begin
  RX := (GroupRandom(Self) - 0.5) * 2.0 * FOffsetX + V[0];
  RZ := (GroupRandom(Self) - 0.5) * 2.0 * FOffsetY + V[2];
  SetVec3(V, RX, V[1], RZ);
end;


{ builds the collecting (track) points of the formation at the target (native $007B7264) }
procedure TXGroup.Sub_007B7264;
var
  S0, S4, S8, SC, S10, S1C, S24: Single;
  I14, I18: Integer;
  I4C, I50, N54: Integer;
  V60, V6C, V78, V84, V90, V9C, VA8, VB4, VC0: TAffineVector;
  J, I, X, IEnd: Integer;
  G: TXGameObject;
begin
  if not G_008FA508.RecordManager.Sub_00732BDC(Self) then Exit;
  FCollectingCount := 0;
  FCircularBuilded := FCircular;
  FPosCorrected := False;
  if FCircularBuilded then
  begin
    J := 1;
    N54 := 0;
    while GetCountGameObjects > N54 do
    begin
      Inc(J);
      N54 := N54 + TruncS(2 * Pi * FMinY * J / FMinX);
    end;
    S0 := J * FMinY;
    N54 := TruncS(2 * Pi * S0 / FMinX);
    for I50 := 0 to N54 - 1 do
    begin
      V9C := VAdd(VScale(RotateY3(FTargetDirection, I50 * (2 * Pi) / N54), S0), FTargetPosition);
      if not CanPass(FTargetPosition, V9C, 0.5) then
      begin
        FCircularBuilded := False;
        Break;
      end;
    end;
  end;
  if not FCircularBuilded then
  begin
    if FUseArrowAngle then
      SetVec3(FTargetDirection, Cos((FAngle + 90) * (Pi / 180)), 0, -Sin((FAngle + 90) * (Pi / 180)));
    NormalizeV(FTargetDirection);
    V60 := VNormalize(RotateY3(FTargetDirection, 1.5707963705062866));
    V6C := VNormalize(RotateY3(FTargetDirection, -1.5707963705062866));
    I14 := FGameObjectsGrid.MinX;
    I18 := FGameObjectsGrid.MaxX;
    I := FGameObjectsGrid.MinY;
    J := FGameObjectsGrid.MaxY;
    S1C := (I14 + I18) / 2;
    VA8 := FTargetPosition;
    SC := (J - I + 1) * FMinY;
    WalkablePoint(FTargetPosition, VNegate(FTargetDirection), SC * 2, cHalfSingle, VB4);
    S4 := VLength(VSub(FTargetPosition, VB4));
    WalkablePoint(FTargetPosition, FTargetDirection, SC * 2, cHalfSingle, VC0);
    S8 := VLength(VSub(FTargetPosition, VC0));
    if NotTrue(S4 > SC) then
    begin
      if NotTrue(S8 + S4 > SC) then
      begin
        SC := S8 + S4;
        VA8 := VC0;
      end
      else
        VA8 := VAdd(FTargetPosition, VScale(FTargetDirection, SC - S4 - cHalfSingle));
      FPosCorrected := True;
    end;
    S10 := SC / (J - I + 1);
    IEnd := J;
    for I := I to IEnd do
    begin
      S24 := I * S10;
      V90 := VAdd(VA8, VScale(VNegate(FTargetDirection), S24));
      if S1C * FMinX > 0.5 then
      begin
        WalkablePoint(V90, V60, S1C * FMinX, cHalfSingle, V78);
        WalkablePoint(V90, V6C, S1C * FMinX, cHalfSingle, V84);
      end
      else
      begin
        V78 := VAdd(V90, VScale(V60, S1C * FMinX));
        V84 := VAdd(V90, VScale(V6C, S1C * FMinX));
      end;
      for X := I14 to I18 do
        if FGameObjectsGrid.Sub_007C126C(I, X) <> nil then
        begin
          if I18 - I14 <> 0 then
            V9C := Lerp3(V84, V78, (I18 - X) / (I18 - I14))
          else
            V9C := Lerp3(V84, V78, 0.5);
          V9C[1] := 0;
          if FRandomOffset then
          begin
            V9C[0] := (GroupRandom(Self) - 0.5) * 2 * FOffsetX + V9C[0];
            V9C[2] := (GroupRandom(Self) - 0.5) * 2 * FOffsetY + V9C[2];
          end;
          G := TXGameObject(FGameObjectsGrid.Sub_007C126C(I, X));
          if TP(G).Sub_007D1E20 > 0 then
            TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
          TP(G).Sub_007D5A40(V9C);
          TP(G).Sub_007D223C;
        end;
    end;
  end
  else
  begin
    FField0303.Assign(FGameObjects);
    for I := 0 to FField0303.FCount - 2 do
      for X := I + 1 to FField0303.FCount - 1 do
        if TXGameObject(FField0303.FList^[I]).Sub_007C7E80 >= 500 then
        begin
          if TXGameObject(FField0303.FList^[X]).Sub_007C7E80 < TXGameObject(FField0303.FList^[I]).Sub_007C7E80 then
            FField0303.Exchange(I, X);
        end
        else if TXGameObject(FField0303.FList^[X]).Sub_007C7E80 < 500 then
          if TXGameObject(FField0303.FList^[X]).Sub_007C7E80 > TXGameObject(FField0303.FList^[I]).Sub_007C7E80 then
            FField0303.Exchange(I, X);
    I := GetCountGameObjects - 1;
    if (I >= 1) and (TXGameObject(FField0303.FList^[I]).Sub_007C7E80 >= 500) then
      Dec(I);
    J := 1;
    N54 := 0;
    while I > N54 do
    begin
      Inc(J);
      N54 := N54 + TruncS(2 * Pi * FMinY * J / FMinX);
    end;
    for I4C := 1 to J do
    begin
      S0 := I4C * FMinY;
      N54 := TruncS(2 * Pi * S0 / FMinX);
      for I50 := 0 to N54 - 1 do
      begin
        V9C := VAdd(VScale(RotateY3(FTargetDirection, I50 * (2 * Pi) / N54), S0), FTargetPosition);
        V9C[1] := 0;
        if FRandomOffset then
          RandomOffsetXZ(V9C);
        G := TXGameObject(FField0303.FList^[I]);
        if TP(G).Sub_007D1E20 > 0 then
          TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
        TP(G).Sub_007D5A40(V9C);
        TP(G).Sub_007D223C;
        Dec(I);
        if I < 0 then Break;
      end;
      if I < 0 then Break;
    end;
    if TXGameObject(FField0303.FList^[GetCountGameObjects - 1]).Sub_007C7E80 >= 500 then
    begin
      V9C := FTargetPosition;
      V9C[1] := 0;
      if FRandomOffset then
        RandomOffsetXZ(V9C);
      G := TXGameObject(FField0303.FList^[GetCountGameObjects - 1]);
      if TP(G).Sub_007D1E20 > 0 then
        TP(G).Sub_007D5A8C(TP(G).Sub_007D1E20 - 1);
      TP(G).Sub_007D5A40(V9C);
      TP(G).Sub_007D223C;
    end;
  end;
end;


{ ---- helpers used by Run (and VNegate also by Sub_007B7264): FPU paths of the vector-geometry routines the native
  Run calls (OSWGeometry VectorNegate $004A3564, NegateVector $004A359C, VectorDistance $004A3910,
  VectorDistance2 $004A3950, VectorCombine $004A27A4, Floor $004A6AA0). ---- }

const
  cZVector: TAffineVector = (0, 0, 1);      { native $008F4A80 }

{ distance with the differences kept unrounded (native $004A3910) }
function VDist3(const A, B: TAffineVector): Single;
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;

{ squared distance (native $004A3950) }
function VDist3Sq(const A, B: TAffineVector): Single;
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

{ A + B * F (native $004A27A4) }
function VCombine(const A, B: TAffineVector; F: Single): TAffineVector; inline;
begin
  Result[0] := B[0] * F + A[0];
  Result[1] := B[1] * F + A[1];
  Result[2] := B[2] * F + A[2];
end;

{ moves the group to ATarget: path search through the collision world, the corridor of the formation along the
  path and the track points of every game object (native $007B7D4C) }
procedure TXGroup.Run(ATarget: TAffineVector);
var
  N, J, I2, K: Integer;
  U: TXTrackPoint;
  U2, GM: TXGameObject;
  Hit: TObject;
  World: TXWorld;
  Path: TXPath;
  L0, L4, L8, LC, L10, L14, L18, P48, P4C: TAffineVectorList;
  L1C: TSingleList;
  L20: TIntegerList;
  L28, L2C, L30, L34: Integer;
  L38, L3C, L40, L44, L48, L50, L58, L5C: Single;
  L4C, L4D, L8C: Boolean;
  L60, L64, L68, L6C, L70, L74: Integer;
  L78, L7C, L80, L84, L98, LAC, LB0: Single;
  L8D: TXPathCell;
  L9C, LA0, LA4, LA8, LB8, LBC, LC0: Integer;
  LF0, LFC, L108, L114, L120, L12C, L138, L144, L150, L174, L180, L18C, L198, L1A4, L1B0, L1BC, L1C8,
    L1D4, L1E0, L1EC, L1F8, L204, L210, L21C: TAffineVector;
begin
  if FField0568 = nil then
  begin
    FFindPath := False;
    FDirectPath := False;
  end;
  FCollectingIndex := 1;
  FAlignIndex := FCollectingIndex;
  World := TXWorld(FCollisionInterface.FWorld);
  Path := FCollisionInterface.FPath;
  LA4 := World.FWidth;
  LA8 := World.FHeight;
  K := G_008FA508.Map.Member0046;
  K := RoundS(Sqrt(K));
  L5C := G_008FA508.Map.FWidth div 2;
  if ATarget[0] > L5C then
    ATarget[0] := L5C
  else if -L5C > ATarget[0] then
    ATarget[0] := -L5C;
  L5C := G_008FA508.Map.FHeight div 2;
  if ATarget[2] > L5C then
    ATarget[2] := L5C
  else if -L5C > ATarget[2] then
    ATarget[2] := -L5C;
  L9C := FloorS(K * ATarget[2]) + LA8 div 2;
  LA0 := FloorS(K * ATarget[0]) + LA4 div 2;
  Path.Sub_0085D154(L9C, LA0, 10, L68, L6C);
  if (L9C <> L68) or (LA0 <> L6C) then
  begin
    ATarget[0] := L6C / K - (LA4 div 2) / K + 1 / K / 2;
    ATarget[2] := L68 / K - (LA8 div 2) / K + 1 / K / 2;
  end;
  if FDesignTime then
  begin
    FTargetPosition := ATarget;
    if FUseArrowAngle then
      SetVec3(FTargetDirection, Cos((FAngle + 90) * (Pi / 180)), 0, -Sin((FAngle + 90) * (Pi / 180)));
    NormalizeV(FTargetDirection);
    Sub_007B65FC;
    FFindPath := True;
    FDirectPath := True;
    if FDirectPathColPointCancel then
      FMakeCollectingPoints := False;
    FCollectingCount := 0;
    Exit;
  end;
  FastCalcCentralPosition;
  L28 := FGameObjectsGrid.MinX;
  L2C := FGameObjectsGrid.MaxX;
  L30 := FGameObjectsGrid.MinY;
  L34 := FGameObjectsGrid.MaxY;
  L38 := (L28 + L2C) / 2;
  L3C := (L30 + L34) / 2;
  if not FAdditingMode then
  begin
    if FCCDirToPos then
      L21C := FDirection
    else
      L21C := FTargetDirection;
    L210 := ATarget;
    L204 := FPosition;
    L9C := FloorS(K * L204[2]) + LA8 div 2;
    LA0 := FloorS(K * L204[0]) + LA4 div 2;
    if not FCollisionInterface.Sub_0084A7D8(LA0, L9C) then
    begin
      if G_008FA508.GameManager.Sub_0073FA38(0, VCombine(L204, cYVector, 50), VCombine(L204, cYVector, -10),
        Hit, L114) then
      begin
        L204 := TOSWBaseSceneObject(Hit).Position.Sub_00890D28;
        L9C := FloorS(K * L204[2]) + LA8 div 2;
        LA0 := FloorS(K * L204[0]) + LA4 div 2;
        if not FCollisionInterface.Sub_0084A7D8(LA0, L9C) then
        begin
          LF0 := TOSWBaseSceneObject(Hit).Up.Sub_00890D28;
          NegateV(LF0);
          FCollisionInterface.Sub_0084B10C(L204, LF0, 100, L180, L18C);   { 0x7B83F6: NearP = L180, FarP = L18C }
          L204 := L18C;
        end;
      end
      else
      begin
        Path.Sub_0085D154(L9C, LA0, 10, L68, L6C);
        if (L9C <> L68) or (LA0 <> L6C) then
        begin
          L204[0] := L6C / K - (LA4 div 2) / K + 1 / K / 2;
          L204[2] := L68 / K - (LA8 div 2) / K + 1 / K / 2;
        end;
      end;
    end;
  end
  else
  begin
    L21C := FTargetDirection;
    L210 := ATarget;
    L204 := FTargetPosition;
  end;
  if VSameEps(L204, L210) then
  begin
    if not G_008FA508.RecordManager.Sub_007324DC(Self, ATarget) then Exit;
    FTargetPosition := ATarget;
    if not FAdditingMode then
      for L68 := 0 to GetCountGameObjects - 1 do
      begin
        U := TP(TXGameObject(FGameObjects.FList^[L68]));
        U.Sub_007D5AC0;
        U.Sub_007D1D34(0);
        U.FE8 := 0;
        U.Sub_007D23CC(False);
      end;
    Sub_007B7264;
    if not FAdditingMode then
      for L68 := 0 to GetCountGameObjects - 1 do
        TP(TXGameObject(FGameObjects.FList^[L68])).Sub_007D1D34(0);
    FCollectingCount := 0;
    FFindPath := True;
    FDirectPath := True;
    if FDirectPathColPointCancel then
      FMakeCollectingPoints := False;
  end
  else
  begin
    L0 := World.FField0309;
    L0.SetCount(0);
    if FField0568 <> nil then
      L0.Assign(FField0568)
    else if CanPass(L204, L210, 0.5) then
    begin
      L0.Clear;
      L0.Add(L204);
      L0.Add(L210);
      FDirectPath := True;
      if FDirectPathColPointCancel then
        FMakeCollectingPoints := False;
    end
    else
    begin
      World.Sub_007D9374(L204, Path.FStart.X, Path.FStart.Y);
      World.Sub_007D9374(L210, Path.FGoal.X, Path.FGoal.Y);
      if not FCollisionInterface.Sub_0084A7D8(Path.FStart.X, Path.FStart.Y) then
      begin
        L114 := L204;
        L9C := FloorS(K * L114[2]) + LA8 div 2;
        LA0 := FloorS(K * L114[0]) + LA4 div 2;
        Path.Sub_0085D154(L9C, LA0, 10, L68, L6C);
        if (L9C <> L68) or (LA0 <> L6C) then
        begin
          L114[0] := L6C / K - (LA4 div 2) / K + 1 / K / 2;
          L114[2] := L68 / K - (LA8 div 2) / K + 1 / K / 2;
        end;
        World.Sub_007D9374(L114, Path.FStart.X, Path.FStart.Y);
      end;
      World.Sub_007D9374(L210, L8D.X, L8D.Y);
      LB8 := TXCollisionInterface(Path.FCollision).FPriority;
      TXCollisionInterface(Path.FCollision).FPriority := FCollisionInterface.FPriority;
      if FCollisionInterface.Sub_0084A7D8(L8D.X, L8D.Y) then
        if Path.Sub_0085DDF0 then
          Path.Sub_0085F800(L0);
      TXCollisionInterface(Path.FCollision).FPriority := LB8;
    end;
    if L0.FCount > 1 then
    begin
      if not G_008FA508.RecordManager.Sub_007324DC(Self, ATarget) then Exit;
      FCollectingCount := 0;
      if not FAdditingMode then
        for L68 := 0 to GetCountGameObjects - 1 do
        begin
          U := TP(TXGameObject(FGameObjects.FList^[L68]));
          U.Sub_007D5AC0;
          U.Sub_007D1D34(0);
          U.FE8 := 0;
          U.Sub_007D23CC(False);
        end;
      FFindPath := True;
      L4 := World.FField1017[0];
      L8 := World.FField1017[1];
      LC := World.FField1017[2];
      L10 := World.FField1017[3];
      L14 := World.FField1017[4];
      L18 := World.FField1017[5];
      L1C := World.FField0587;
      P48 := World.FField0713[0];
      P4C := World.FField0713[1];
      L20 := World.FField0583;
      L4.SetCount(0);
      L8.SetCount(0);
      LC.SetCount(0);
      L10.SetCount(0);
      L14.SetCount(0);
      L18.SetCount(0);
      L1C.SetCount(0);
      P48.SetCount(0);
      P4C.SetCount(0);
      L20.SetCount(0);
      L98 := 0.5;
      if L38 * FMinX < 0.5 then
        L98 := 0.1;
      if L38 = 0 then
        L40 := L98 * 2
      else
        L40 := L38 * FMinX;
      { drop the path points that can be reached directly }
      if FField0568 = nil then
      begin
        L68 := 0;
        while L0.FCount - 1 > L68 do
        begin
          L6C := L68 + 2;
          while L0.FCount > L6C do
          begin
            LF0 := VSub(L0.FList^[L6C], L0.FList^[L68]);
            WalkablePoint(L0.FList^[L68], LF0, VDist3(L0.FList^[L68], L0.FList^[L6C]), L98, L174);
            if VDist3Sq(L174, L0.FList^[L6C]) >= L98 then Break;
            L0.Delete(L6C - 1);
          end;
          Inc(L68);
        end;
      end;
      { left and right borders of the corridor }
      for L68 := 0 to L0.FCount - 2 do
      begin
        LF0 := VSub(L0.FList^[L68 + 1], L0.FList^[L68]);
        LF0[1] := 0;
        NormalizeV(LF0);
        LFC := VNormalize(RotateY3(LF0, 1.5707964));
        L108 := VNormalize(RotateY3(LF0, -1.5707964));
        L4.Add(VAdd(L0.FList^[L68], VScale(LFC, L40)));
        L8.Add(VAdd(L0.FList^[L68], VScale(L108, L40)));
      end;
      if L0.FCount > 1 then
      begin
        LF0 := VSub(L0.FList^[L0.FCount - 1], L0.FList^[L0.FCount - 2]);
        LF0[1] := 0;
        NormalizeV(LF0);
        LFC := VNormalize(RotateY3(LF0, 1.5707964));
        L108 := VNormalize(RotateY3(LF0, -1.5707964));
        L4.Add(VAdd(L0.FList^[L0.FCount - 1], VScale(LFC, L40)));
        L8.Add(VAdd(L0.FList^[L0.FCount - 1], VScale(L108, L40)));
      end;
      for L68 := 0 to L0.FCount - 2 do
      begin
        if Segments2DIntersect(L4.FList^[L68][0], L4.FList^[L68][2], L0.FList^[L68][0], L0.FList^[L68][2],
          L4.FList^[L68 + 1][0], L4.FList^[L68 + 1][2], L0.FList^[L68 + 1][0], L0.FList^[L68 + 1][2], L78, L7C) then
        begin
          SetVec3(L174, L78, 0, L7C);
          L4.FList^[L68] := L174;
          L4.FList^[L68 + 1] := L174;
        end;
        if Segments2DIntersect(L8.FList^[L68][0], L8.FList^[L68][2], L0.FList^[L68][0], L0.FList^[L68][2],
          L8.FList^[L68 + 1][0], L8.FList^[L68 + 1][2], L0.FList^[L68 + 1][0], L0.FList^[L68 + 1][2], L78, L7C) then
        begin
          SetVec3(L174, L78, 0, L7C);
          L8.FList^[L68] := L174;
          L8.FList^[L68 + 1] := L174;
        end;
      end;
      { cross sections of the corridor along each path segment }
      for L68 := 0 to L0.FCount - 2 do
      begin
        L50 := Distance2D(L0.FList^[L68 + 1], L0.FList^[L68]);
        LF0 := VSub(L0.FList^[L68 + 1], L0.FList^[L68]);
        NormalizeV(LF0);
        LFC := VNormalize(RotateY3(LF0, 1.5707964));
        L108 := VNormalize(RotateY3(LF0, -1.5707964));
        L14.Clear;
        L18.Clear;
        L5C := OSWGeometry.Sub_004A59E8(L4.FList^[L68 + 1], L0.FList^[L68], LFC);
        L1B0 := L0.FList^[L68];
        if L5C > L50 then
          L1BC := L0.FList^[L68 + 1]
        else
          L1BC := VAdd(L0.FList^[L68], VScale(LF0, L5C));
        L44 := Distance2D(L0.FList^[L68], L4.FList^[L68]);
        if VSameEps(L4.FList^[L68 + 1], L4.FList^[L68]) then
          L48 := L44
        else
          L48 := OSWGeometry.Sub_004A59E8(L1BC, L4.FList^[L68], VNormalize(VSub(L4.FList^[L68 + 1], L4.FList^[L68])));
        N := TruncS(Distance2D(L1B0, L1BC) / L98);
        if N > 0 then
          for L60 := 0 to N do
          begin
            WalkablePoint(Lerp3(L1B0, L1BC, L60 / N), LFC, LerpS(L44, L48, L60 / N), L98, L174);
            L14.Add(L174);
          end
        else
        begin
          WalkablePoint(L1B0, LFC, L44, L98, L174);
          L14.Add(L174);
        end;
        L5C := OSWGeometry.Sub_004A59E8(L8.FList^[L68 + 1], L0.FList^[L68], L108);
        L1B0 := L0.FList^[L68];
        if L5C > L50 then
          L1BC := L0.FList^[L68 + 1]
        else
          L1BC := VAdd(L0.FList^[L68], VScale(LF0, L5C));
        L44 := Distance2D(L0.FList^[L68], L8.FList^[L68]);
        if VSameEps(L8.FList^[L68 + 1], L8.FList^[L68]) then
          L48 := L44
        else
          L48 := OSWGeometry.Sub_004A59E8(L1BC, L8.FList^[L68], VNormalize(VSub(L8.FList^[L68 + 1], L8.FList^[L68])));
        N := TruncS(Distance2D(L1B0, L1BC) / L98);
        if N > 0 then
          for L60 := 0 to N do
          begin
            WalkablePoint(Lerp3(L1B0, L1BC, L60 / N), L108, LerpS(L44, L48, L60 / N), L98, L174);
            L18.Add(L174);
          end
        else
        begin
          WalkablePoint(L1B0, L108, L44, L98, L174);
          L18.Add(L174);
        end;
        LC.Clear;
        L10.Clear;
        GameUnit318.Sub_00596FE0(L14, L108, LC);
        GameUnit318.Sub_00596FE0(L18, LFC, L10);
        L80 := ArcCosS(VAngleCosine(LF0, cXVector));
        if NotTrue(Cross3(LF0, cXVector)[1] >= 0) then  { 7B9A0F }
          L80 := -L80;
        L5C := VDist3(L14.FList^[0], L18.FList^[0]);
        L198 := LC.FList^[0];
        LC.Translate(VNegate(LC.FList^[0]));
        GameUnit318.Sub_00597658(LC, L14, L80);
        L1A4 := L10.FList^[0];
        L10.Translate(VNegate(L10.FList^[0]));
        GameUnit318.Sub_00597658(L10, L18, L80);
        L18.Translate(VScale(cZVector, L5C));
        GameUnit318.Sub_005974E8(L14, L18, L1C);
        for L60 := 0 to L1C.FCount - 1 do
        begin
          GameUnit318.Sub_00597308(L14, L18, L180, L1C.FList^[L60], L18C);
          L180 := RotateY3(L180, -L80);
          L180 := VAdd(L180, L198);
          L180[1] := 0;
          L18C := VAdd(L18C, VScale(VNegate(cZVector), L5C));
          L18C := RotateY3(L18C, -L80);
          L18C := VAdd(L18C, L1A4);
          L18C[1] := 0;
          P48.Add(L180);
          P4C.Add(L18C);
          L20.Add(L68);
        end;
        L150 := LF0;
      end;
      { widen the cross sections that are narrower than the formation }
      for L68 := 0 to P48.FCount - 2 do
      begin
        if Distance2D(P48.FList^[L68], P4C.FList^[L68]) > cXMathEpsilon then
        begin
          LFC := VNormalize(VSub(P48.FList^[L68], P4C.FList^[L68]));
          L108 := VNormalize(VSub(P4C.FList^[L68], P48.FList^[L68]));
        end
        else
        begin
          LFC := cXVector;
          L108 := VNegate(LFC);
        end;
        L12C := P4C.FList^[L68];
        L120 := P48.FList^[L68];
        XMath.Sub_0050E24C(L0.FList^[L20.FList^[L68 + 1] + 1][0], L0.FList^[L20.FList^[L68 + 1] + 1][2],
          L0.FList^[L20.FList^[L68 + 1]][0], L0.FList^[L20.FList^[L68 + 1]][2],
          P48.FList^[L68 + 1][0], P48.FList^[L68 + 1][2], P4C.FList^[L68 + 1][0], P4C.FList^[L68 + 1][2],
          L174[0], L174[2]);
        XMath.Sub_0050E24C(L0.FList^[L20.FList^[L68] + 1][0], L0.FList^[L20.FList^[L68] + 1][2],
          L0.FList^[L20.FList^[L68]][0], L0.FList^[L20.FList^[L68]][2],
          P48.FList^[L68][0], P48.FList^[L68][2], P4C.FList^[L68][0], P4C.FList^[L68][2],
          L120[0], L120[2]);
        L174[1] := 0;
        L120[1] := 0;
        L12C := L120;
        L8C := False;
        L6C := L68 + 1;
        while (P48.FCount - 1 > L6C) and not L8C do
        begin
          L8C := XMath.Sub_0050E24C(P48.FList^[L68][0], P48.FList^[L68][2], P4C.FList^[L68][0], P4C.FList^[L68][2],
            P48.FList^[L6C][0], P48.FList^[L6C][2], P4C.FList^[L6C][0], P4C.FList^[L6C][2], L1C8[0], L1C8[2]);
          L1C8[1] := 0;
          if NotTrue(Distance2D(L1C8, P4C.FList^[L68]) <= L40 * 4) then  { 7BA161 }
            L8C := False;
          Inc(L6C);
        end;
        L4D := True;
        L4C := True;
        if VSameEps(LFC, cNullVector) or VSameEps(L108, cNullVector) then
        begin
          L4D := False;
          L4C := False;
        end;
        while (Distance2D(L120, L12C) <= L40 * 2) and (L4D or L4C) do
        begin
          if L4D then
          begin
            if L8C then
              if NotTrue(VAngleCosine(VSub(P48.FList^[L68], L1C8), VSub(L120, L1C8)) >= 0) then  { 7BA23D }
                L4D := False;
            if L4D then
              P48.FList^[L68] := L120
            else
              P48.FList^[L68] := L1C8;
            L120 := VAdd(L120, VScale(LFC, L98));
            if L4D then
              if ((P48.FCount - 1 > L68) and not CanPass(L120, P48.FList^[L68 + 1], L98)) or
                ((L68 > 0) and not CanPass(L120, P48.FList^[L68 - 1], L98)) then
                L4D := False;
          end;
          if L4C then
          begin
            if L8C then
              if NotTrue(VAngleCosine(VSub(P4C.FList^[L68], L1C8), VSub(L12C, L1C8)) >= 0) then  { 7BA3D7 }
                L4C := False;
            if L4C then
              P4C.FList^[L68] := L12C
            else
              P4C.FList^[L68] := L1C8;
            L12C := VAdd(L12C, VScale(L108, L98));
            if L4C then
              if ((P48.FCount - 1 > L68) and not CanPass(L12C, P4C.FList^[L68 + 1], L98)) or
                ((L68 > 0) and not CanPass(L12C, P4C.FList^[L68 - 1], L98)) then
                L4C := False;
          end;
        end;
      end;
      { drop the cross sections the whole formation can skip }
      if FField0568 = nil then
      begin
        L68 := 0;
        while P48.FCount - 1 > L68 do
        begin
          L6C := L68 + 2;
          while L6C < P48.FCount do
          begin
            L8C := True;
            for J := L28 to L2C do
            begin
              if L2C - L28 <> 0 then
                L180 := Lerp3(P48.FList^[L68], P4C.FList^[L68], (J - L28) / (L2C - L28))
              else
                L180 := Lerp3(P48.FList^[L68], P4C.FList^[L68], 0.5);
              if L2C - L28 <> 0 then
                L18C := Lerp3(P48.FList^[L6C], P4C.FList^[L6C], (J - L28) / (L2C - L28))
              else
                L18C := Lerp3(P48.FList^[L6C], P4C.FList^[L6C], 0.5);
              if not CanPass(L180, L18C, L98) then
              begin
                L8C := False;
                Break;
              end;
            end;
            if not L8C then Break;
            P48.Delete(L6C - 1);
            P4C.Delete(L6C - 1);
            L20.Delete(L6C - 1);
          end;
          Inc(L68);
        end;
      end;
      for L68 := 0 to P48.FCount - 2 do
      begin
        if Distance2D(P48.FList^[L68], P4C.FList^[L68]) > cXMathEpsilon then
        begin
          LFC := VNormalize(VSub(P48.FList^[L68], P4C.FList^[L68]));
          L108 := VNormalize(VSub(P4C.FList^[L68], P48.FList^[L68]));
        end
        else
        begin
          LFC := cXVector;
          L108 := VNegate(LFC);
        end;
        L12C := P4C.FList^[L68];
        L120 := P48.FList^[L68];
        L8C := False;
        L6C := L68 + 1;
        while (P48.FCount - 1 > L6C) and not L8C do
        begin
          L8C := XMath.Sub_0050E24C(P48.FList^[L68][0], P48.FList^[L68][2], P4C.FList^[L68][0], P4C.FList^[L68][2],
            P48.FList^[L6C][0], P48.FList^[L6C][2], P4C.FList^[L6C][0], P4C.FList^[L6C][2], L1C8[0], L1C8[2]);
          L1C8[1] := 0;
          if NotTrue(Distance2D(L1C8, P4C.FList^[L68]) <= L40 * 4) then  { 7BA956 }
            L8C := False;
          Inc(L6C);
        end;
        L4D := True;
        L4C := True;
        if VSameEps(LFC, cNullVector) or VSameEps(L108, cNullVector) then
        begin
          L4D := False;
          L4C := False;
        end;
        L12C := VAdd(L12C, VScale(VNormalize(L108), L98 / 10));
        L120 := VAdd(L120, VScale(VNormalize(LFC), L98 / 10));
        while (Distance2D(L120, L12C) <= L40 * 2) and (L4D or L4C) do
        begin
          if L4D then
          begin
            if L8C then
              if NotTrue(VAngleCosine(VSub(P48.FList^[L68], L1C8), VSub(L120, L1C8)) >= 0) then  { 7BAB2A }
                L4D := False;
            if L4D then
              P48.FList^[L68] := L120
            else
              P48.FList^[L68] := L1C8;
            L120 := VAdd(L120, VScale(LFC, L98));
            if L4D then
              if ((P48.FCount - 1 > L68) and not CanPass(L120, P48.FList^[L68 + 1], L98)) or
                ((L68 > 0) and not CanPass(L120, P48.FList^[L68 - 1], L98)) then
                L4D := False;
          end;
          if L4C then
          begin
            if L8C then
              if NotTrue(VAngleCosine(VSub(P4C.FList^[L68], L1C8), VSub(L12C, L1C8)) >= 0) then  { 7BACC4 }
                L4C := False;
            if L4C then
              P4C.FList^[L68] := L12C
            else
              P4C.FList^[L68] := L1C8;
            L12C := VAdd(L12C, VScale(L108, L98));
            if L4C then
              if ((P48.FCount - 1 > L68) and not CanPass(L12C, P4C.FList^[L68 + 1], L98)) or
                ((L68 > 0) and not CanPass(L12C, P4C.FList^[L68 - 1], L98)) then
                L4C := False;
          end;
        end;
      end;
      FBaseReflect := False;
      FFinalReflect := False;
      if (L0.FCount > 1) and NotTrue(VAngleCosine(FTargetDirection, VSub(L0.FList^[1], L204)) >= 0) then  { 7BAE7F }
        FBaseReflect := True;
      if P48.FCount > 0 then
        FTargetPosition := Lerp3(P48.FList^[P48.FCount - 1], P4C.FList^[P4C.FCount - 1], 0.5)
      else
        FTargetPosition := L210;
      LF0 := FTargetDirection;
      FTargetDirection := L150;
      if FUseArrowAngle then
        SetVec3(FTargetDirection, Cos((FAngle + 90) * (Pi / 180)), 0, -Sin((FAngle + 90) * (Pi / 180)));
      NormalizeV(FTargetDirection);
      if L0.FCount > 1 then
      begin
        L174 := VSub(L0.FList^[L0.FCount - 1], L0.FList^[L0.FCount - 2]);
        if (VLength(L174) > 0) and NotTrue(VAngleCosine(FTargetDirection, L174) >= 0) then  { 7BB002 }
          FFinalReflect := True;
      end;
      if FBaseReflect and FPermitWidthReflection then
        FGameObjectsGrid.Sub_007C1EDC;
      if FBaseReflect and FPermitHeightReflection then
        FGameObjectsGrid.Sub_007C1F90;
      { track points along the corridor }
      L74 := 0;
      for L60 := 0 to P48.FCount - 1 do
      begin
        L180 := P48.FList^[L60];
        L18C := P4C.FList^[L60];
        if Distance2D(L180, L18C) > L40 * 2 then
        begin
          L50 := (Distance2D(L180, L18C) - L40 * 2) / 2 * 0.95;
          L180 := VAdd(L180, VScale(VNormalize(VSub(L18C, L180)), L50));
          L18C := VAdd(L18C, VScale(VNormalize(VSub(L180, L18C)), L50));
        end;
        for L70 := L34 downto L30 do
          for J := L28 to L2C do
            if FGameObjectsGrid.Sub_007C126C(L70, J) <> nil then
            begin
              if L2C - L28 <> 0 then
                L174 := Lerp3(L180, L18C, (J - L28) / (L2C - L28))
              else
                L174 := Lerp3(L18C, L18C, 0.5);
              L174[1] := 0;
              TP(TXGameObject(FGameObjectsGrid.Sub_007C126C(L70, J))).Sub_007D5A40(L174);
            end;
        if FMakeCollectingPoints then
        begin
          L5C := Distance2D(P48.FList^[L60], P4C.FList^[L60]);
          if P48.FCount - 1 > L60 then
            L58 := Distance2D(P48.FList^[L60 + 1], P4C.FList^[L60 + 1]);
        end;
        if FMakeCollectingPoints and (P48.FCount - 1 > L60) and (FStretchFactor * L40 * 2 < L5C) and
          (FStretchFactor * L40 * 2 < L58) then
        begin
          L180 := Lerp3(P48.FList^[L60], P4C.FList^[L60], 0.5);
          L18C := Lerp3(P48.FList^[L60 + 1], P4C.FList^[L60 + 1], 0.5);
          if not VSameEps(L180, L18C) then
            LF0 := VNormalize(VSub(L18C, L180))
          else if not VSameEps(P48.FList^[L60 + 1], P48.FList^[L60]) then
            LF0 := VNormalize(VSub(P48.FList^[L60 + 1], P48.FList^[L60]))
          else
          begin
            LF0 := VNormalize(VSub(P4C.FList^[L60], P48.FList^[L60]));
            OSWGeometry.Sub_004A3A84(LF0, cYVector, 1.5707964);
          end;
          LFC := RotateY3(LF0, 1.5707964);
          L108 := RotateY3(LF0, -1.5707964);
          L120 := P48.FList^[L60];
          L12C := VAdd(L120, L108);
          XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
          SetVec3(L198, L78, 0, L7C);
          if NotTrue(VAngleCosine(VSub(L18C, L180), VSub(L198, L180)) >= 0) then   { 0x7BB64F ff., jae: NaN too }
          begin
            L12C := P4C.FList^[L60];
            L120 := VAdd(L12C, LFC);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L198, L78, 0, L7C);
            if NotTrue(VAngleCosine(VSub(L18C, L180), VSub(L198, L180)) >= 0) then   { 0x7BB64F ff., jae: NaN too }
              L198 := L180;
          end;
          L120 := P48.FList^[L60 + 1];
          L12C := VAdd(L120, L108);
          XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
          SetVec3(L1A4, L78, 0, L7C);
          if NotTrue(VAngleCosine(VSub(L18C, L180), VSub(L18C, L1A4)) >= 0) then   { 0x7BB64F ff., jae: NaN too }
          begin
            L12C := P4C.FList^[L60 + 1];
            L120 := VAdd(L12C, LFC);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L1A4, L78, 0, L7C);
            if NotTrue(VAngleCosine(VSub(L18C, L180), VSub(L18C, L1A4)) >= 0) then   { 0x7BB64F ff., jae: NaN too }
              L1A4 := L18C;
          end;
          if L60 = 0 then
          begin
            L1D4 := VAdd(VAdd(L204, VScale(LF0, (L3C + 1.1) * FMinY)), VScale(LFC, L38 * FMinX));
            L1E0 := VAdd(VAdd(L204, VScale(LF0, (L3C + 1.1) * FMinY)), VScale(L108, L38 * FMinX));
            L1EC := VAdd(VSub(L204, VScale(LF0, (L3C + 1) * FMinY)), VScale(L108, L38 * FMinX));
            L1F8 := VAdd(VSub(L204, VScale(LF0, (L3C + 1) * FMinY)), VScale(LFC, L38 * FMinX));
            L120 := VAdd(L1D4, LFC);
            L12C := VAdd(L1D4, L108);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L174, L78, 0, L7C);
            L198 := L174;
            L120 := VAdd(L1E0, LFC);
            L12C := VAdd(L1E0, L108);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L174, L78, 0, L7C);
            if Distance2D(L18C, L174) < Distance2D(L18C, L198) then
              L198 := L174;
            L120 := VAdd(L1EC, LFC);
            L12C := VAdd(L1EC, L108);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L174, L78, 0, L7C);
            if Distance2D(L18C, L174) < Distance2D(L18C, L198) then
              L198 := L174;
            L120 := VAdd(L1F8, LFC);
            L12C := VAdd(L1F8, L108);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L174, L78, 0, L7C);
            if Distance2D(L18C, L174) < Distance2D(L18C, L198) then
              L198 := L174;
            L120 := VAdd(L198, LFC);
            L12C := VAdd(L198, L108);
            XMath.Sub_0050E24C(L180[0], L180[2], L18C[0], L18C[2], L120[0], L120[2], L12C[0], L12C[2], L78, L7C);
            SetVec3(L198, L78, 0, L7C);
          end;
          if (VAngleCosine(LF0, VSub(L1A4, L198)) > 0) and (Distance2D(L198, L1A4) > (L34 - L30 + 1) * FMinY) then
          begin
            Inc(L74);
            for L70 := L34 downto L30 do
            begin
              L120 := VAdd(VAdd(L198, VScale(LF0, (L34 - L70) * FMinY)), LFC);
              L12C := VAdd(VAdd(L198, VScale(LF0, (L34 - L70) * FMinY)), L108);
              XMath.Sub_0050E24C(P48.FList^[L60][0], P48.FList^[L60][2], P48.FList^[L60 + 1][0], P48.FList^[L60 + 1][2],
                L120[0], L120[2], L12C[0], L12C[2], L180[0], L180[2]);
              XMath.Sub_0050E24C(P4C.FList^[L60][0], P4C.FList^[L60][2], P4C.FList^[L60 + 1][0], P4C.FList^[L60 + 1][2],
                L120[0], L120[2], L12C[0], L12C[2], L18C[0], L18C[2]);
              L180[1] := 0;
              L18C[1] := 0;
              if Distance2D(L180, L18C) > L40 * 2 then
              begin
                L50 := (Distance2D(L180, L18C) - L40 * 2) / 2 * 0.95;
                L180 := VAdd(L180, VScale(VNormalize(VSub(L18C, L180)), L50));
                L18C := VAdd(L18C, VScale(VNormalize(VSub(L180, L18C)), L50));
              end;
              for J := L28 to L2C do
                if FGameObjectsGrid.Sub_007C126C(L70, J) <> nil then
                begin
                  if L2C - L28 <> 0 then
                    L174 := Lerp3(L180, L18C, (J - L28) / (L2C - L28))
                  else
                    L174 := Lerp3(L180, L18C, 0.5);
                  L174[1] := 0;
                  if FRandomOffset then
                    if L70 = L34 then
                    begin
                      { X drawn before Z, as the native code does }
                      L78 := GroupRandom(Self) * LF0[0] / 2 * FOffsetX + L174[0];
                      L7C := GroupRandom(Self) * LF0[2] / 2 * FOffsetY + L174[2];
                      SetVec3(L174, L78, L174[1], L7C);
                    end
                    else
                      RandomOffsetXZ(L174);
                  TP(TXGameObject(FGameObjectsGrid.Sub_007C126C(L70, J))).Sub_007D5A40(L174).F10 := L74;
                end;
            end;
          end;
        end;
      end;
      if FFinalReflect and FPermitWidthReflection then
        FGameObjectsGrid.Sub_007C1EDC;
      if FFinalReflect and FPermitHeightReflection then
        FGameObjectsGrid.Sub_007C1F90;
      { final formation at the target }
      FCircularBuilded := FCircular and (GetCountGameObjects > 2);
      FPosCorrected := False;
      if FStretchWallMode then
      begin
        for L60 := 0 to GetCountGameObjects - 1 do
        begin
          GM := TXGameObject(FGameObjects.FList^[L60]);
          L174 := TXCastleWallCell(TP(GM).F160).FPosition;
          TP(GM).Sub_007D5A2C(TP(GM).Sub_007D1E20 - 1).FPosition := L174;
        end;
      end
      else if not FCircularBuilded then
      begin
        FPosCorrected := False;
        LFC := RotateY3(FTargetDirection, 1.5707964);
        L108 := RotateY3(FTargetDirection, -1.5707964);
        L144 := FTargetPosition;
        WalkablePoint(FTargetPosition, VNegate(FTargetDirection), (L34 - L30 + 1) * FMinY, L98, L138);
        if (L34 - L30) * FMinY > Distance2D(L138, FTargetPosition) then
        begin
          WalkablePoint(FTargetPosition, FTargetDirection, (L34 - L30 + 1) * FMinY - Distance2D(L138, FTargetPosition),
            L98, L144);
          FPosCorrected := True;
        end;
        for L70 := L30 to L34 do
        begin
          L114 := VAdd(L144, VScale(VNegate(FTargetDirection), (L70 - L30) * FMinY));
          L120 := L114;
          L12C := L120;
          L4D := True;
          L4C := True;
          if VSameEps(LFC, cNullVector) or VSameEps(L108, cNullVector) then
          begin
            L4D := False;
            L4C := False;
          end;
          { PORT: L180/L18C keep their previous values when the loop below does not assign them, as natively }
          while (Distance2D(L120, L12C) < L40 * 2) and (L4D or L4C) do
          begin
            if L4D then
            begin
              L120 := VAdd(L120, VScale(LFC, L98));
              if not CanPass(L120, P48.FList^[P48.FCount - 1], L98) then
                L4D := False;
            end;
            if L4D and (Distance2D(L120, L12C) <= L40 * 2) then
              L180 := L120;
            if L4C then
            begin
              L12C := VAdd(L12C, VScale(L108, L98));
              if not CanPass(L12C, P4C.FList^[P4C.FCount - 1], L98) then
                L4C := False;
            end;
            if L4C and (Distance2D(L120, L12C) <= L40 * 2) then
              L18C := L12C;
          end;
          if NotTrue(Max(FMinX, FMinY) * 2 >= Abs(L40 * 2 - Distance2D(L180, L18C))) or  { 7BCB87 }
            NotTrue(Distance2D(Lerp3(L180, L18C, 0.5), L114) <= Max(FMinX, FMinY) * 2) then  { 7BCBE4 }
            FPosCorrected := True;
          for J := L28 to L2C do
            if FGameObjectsGrid.Sub_007C126C(L70, J) <> nil then
            begin
              if L2C - L28 <> 0 then
                L174 := Lerp3(L180, L18C, (J - L28) / (L2C - L28))
              else
                L174 := Lerp3(L180, L18C, 0.5);
              L174[1] := 0;
              if FRandomOffset then
                RandomOffsetXZ(L174);
              TP(TXGameObject(FGameObjectsGrid.Sub_007C126C(L70, J))).Sub_007D5A40(L174);
            end;
        end;
      end
      else
      begin
        FField0303.Assign(FGameObjects);
        for L68 := 0 to FField0303.FCount - 2 do
          for L6C := L68 + 1 to FField0303.FCount - 1 do
            if TXGameObject(FField0303.FList^[L68]).Sub_007C7E80 >= 500 then
            begin
              if TXGameObject(FField0303.FList^[L6C]).Sub_007C7E80 < TXGameObject(FField0303.FList^[L68]).Sub_007C7E80 then
                FField0303.Exchange(L68, L6C);
            end
            else if TXGameObject(FField0303.FList^[L6C]).Sub_007C7E80 < 500 then
              if TXGameObject(FField0303.FList^[L6C]).Sub_007C7E80 > TXGameObject(FField0303.FList^[L68]).Sub_007C7E80 then
                FField0303.Exchange(L68, L6C);
        L64 := GetCountGameObjects - 1;
        if (L64 >= 1) and (TXGameObject(FField0303.FList^[L64]).Sub_007C7E80 >= 500) then
          Dec(L64);
        I2 := 1;
        L60 := 0;
        while L60 < L64 do
        begin
          Inc(I2);
          Inc(L60, TruncS(2 * Pi * FMinY * I2 / FMinX));
        end;
        L68 := L64 - 1;
        for L70 := 1 to I2 do
        begin
          L84 := L70 * FMinY;
          L60 := TruncS(2 * Pi * L84 / FMinX);
          for J := 0 to L60 - 1 do
          begin
            L174 := VAdd(VScale(RotateY3(FTargetDirection, J * (2 * Pi) / L60), L84), FTargetPosition);
            L174[1] := 0;
            if FRandomOffset then
              RandomOffsetXZ(L174);
            TP(TXGameObject(FField0303.FList^[L68])).Sub_007D5A40(L174);
            Dec(L68);
            if L68 < 1 then Break;
          end;
          if L68 < 1 then Break;
        end;
        if TXGameObject(FField0303.FList^[GetCountGameObjects - 1]).Sub_007C7E80 >= 500 then
        begin
          L174 := FTargetPosition;
          L174[1] := 0;
          if FRandomOffset then
            RandomOffsetXZ(L174);
          TP(TXGameObject(FField0303.FList^[GetCountGameObjects - 1])).Sub_007D5A40(L174);
        end;
      end;
      { smoothing of the track ends }
      if FSmoothPointsEnd then
        for L60 := 0 to GetCountGameObjects - 1 do
        begin
          U := TP(TXGameObject(FGameObjects.FList^[L60]));
          L8C := True;
          while (U.Sub_007D1E20 > 2) and L8C do
          begin
            L180 := U.Sub_007D5A2C(U.Sub_007D1E20 - 1).FPosition;
            L18C := U.Sub_007D5A2C(U.Sub_007D1E20 - 3).FPosition;
            L180[1] := 0;
            L18C[1] := 0;
            if CanPass(L180, L18C, L98) then
            begin
              if U.Sub_007D5A2C(U.Sub_007D1E20 - 2).F10 > 0 then
                L8C := False
              else
                U.Sub_007D5A8C(U.Sub_007D1E20 - 2);
            end
            else
              L8C := False;
          end;
        end;
      if FSmoothPointsStart then
        for L68 := 0 to GetCountGameObjects - 1 do
        begin
          GM := TXGameObject(FGameObjects.FList^[L68]);
          U := TP(GM);
          if U.Sub_007D1E20 > 1 then
          begin
            L70 := 0;
            L1BC := U.Sub_007D5A2C(L70 + 1).FPosition;
            L1B0 := GM.Position.Sub_00890D28;
            while (U.Sub_007D1E20 - 1 > L70) and (U.Sub_007D5A2C(L70).F10 = 0) and CanPass(L1B0, L1BC, L98) do
            begin
              Inc(L70);
              if U.Sub_007D1E20 - 1 > L70 then
                L1BC := U.Sub_007D5A2C(L70 + 1).FPosition;
            end;
            U.Sub_007D1D34(L70);
            U.FE8 := L70;
          end
          else if U.Sub_007D1E20 - 1 = 0 then
          begin
            U.Sub_007D1D34(0);
            U.FE8 := 0;
          end;
          U.Sub_007D223C;
        end;
      if FNearestPoint then
        for L68 := L30 to L34 do
          for L6C := L28 to L2C do
            if FGameObjectsGrid.Sub_007C126C(L68, L6C) <> nil then
            begin
              U2 := TXGameObject(FGameObjectsGrid.Sub_007C126C(L68, L6C));
              for I2 := TP(U2).F44 + 1 to TP(U2).Sub_007D1E20 - 1 do
                if VDist2XZ(U2.Position.Sub_00890D28, TP(U2).Sub_007D5A2C(I2).FPosition) <
                  VDist2XZ(U2.Position.Sub_00890D28, TP(U2).Sub_007D5A2C(TP(U2).F44).FPosition) then
                begin
                  TP(U2).Sub_007D1D34(I2);
                  TP(U2).FE8 := I2;
                end;
              if not FExtPointsBuild then
                TP(U2).Sub_007D5C00;
            end;
      { extra points of the units that have to turn round at the end }
      if FExtPointsBuild then
      begin
        LAC := (L34 - L30 + 1) * FExtPointsMinDist;
        if FFinalReflect then
          for L68 := L30 to L34 do
          begin
            for L6C := L28 to L2C do
            begin
              U2 := TXGameObject(FGameObjectsGrid.Sub_007C126C(L68, L6C));
              if U2 <> nil then
              begin
                L180 := U2.Sub_007CC1B8;
                L180[1] := 0;
                L18C := U2.Sub_007CC45C;
                if ArcCosS(VAngleCosine(L180, L18C)) > FExtPointsAngle then
                begin
                  LB0 := GroupRandom(Self) * FExtPointsMaxDist - FExtPointsMaxDist / 2 + LAC;
                  if FExtPointsMinDist * 0.5 <= LB0 then
                  begin
                    TP(U2).Sub_007D23CC(True);
                    TP(U2).Sub_007D23D8(VAdd(U2.Position.Sub_00890D28, VScale(U2.Sub_007CC45C, LB0)));
                  end;
                end;
                TP(U2).Sub_007D5C00;
              end;
            end;
            LAC := LAC - FExtPointsMinDist;
          end
        else
          for L68 := L34 downto L30 do
          begin
            for L6C := L2C downto L28 do
            begin
              U2 := TXGameObject(FGameObjectsGrid.Sub_007C126C(L68, L6C));
              if U2 <> nil then
              begin
                L180 := U2.Sub_007CC1B8;
                L180[1] := 0;
                L18C := U2.Sub_007CC45C;
                if ArcCosS(VAngleCosine(L180, L18C)) > FExtPointsAngle then
                begin
                  LB0 := GroupRandom(Self) * FExtPointsMaxDist - FExtPointsMaxDist / 2 + LAC;
                  if FExtPointsMinDist * 0.5 <= LB0 then
                  begin
                    TP(U2).Sub_007D23CC(True);
                    TP(U2).Sub_007D23D8(VAdd(U2.Position.Sub_00890D28, VScale(U2.Sub_007CC45C, LB0)));
                  end;
                end;
                TP(U2).Sub_007D5C00;
              end;
            end;
            LAC := LAC - FExtPointsMinDist;
          end;
      end
      else if not FNearestPoint then
        for L68 := 0 to GetCountGameObjects - 1 do
          TP(TXGameObject(FGameObjects.FList^[L68])).Sub_007D5C00;
    end
    else
    begin
      FFindPath := False;
      FDirectPath := False;
    end;
  end;
  { units that cannot reach their first track point directly: route them over the track nodes }
  if FBVRayCastIntersected > 0 then
    for L68 := 0 to GetCountGameObjects - 1 do
    begin
      U2 := TXGameObject(FGameObjects.FList^[L68]);
      L204 := U2.Position.Sub_00890D28;
      if TP(U2).F44 > -1 then
        L210 := TP(U2).Sub_007D5A2C(TP(U2).F44).FPosition
      else
        L210 := TP(U2).Sub_007D5A2C(0).FPosition;
      if Sub_007B5D74(L204, L210, L114) <> 0 then
      begin
        G_008FA508.Sub_007175F0(L7C, L204[0], L204[2]);
        if NotTrue(Abs(L7C - L204[1]) >= 1) then  { 7BDAD4 }
          LBC := 0
        else
          LBC := 1;
        G_008FA508.Sub_007175F0(L210[1], L210[0], L210[2]);
        if G_008FA508.GameManager.Sub_0073FA38(0, VCombine(L210, cYVector, 50), VCombine(L210, cYVector, -10),
          Hit, L114) then
          LC0 := 1
        else
          LC0 := 0;
        if World.FTrackNodes.Sub_007E5FA8.Sub_007E580C(L204, L210, True, LBC, LC0) then
        begin
          for L6C := TP(U2).F44 - 1 downto 0 do
            TP(U2).Sub_007D5A8C(L6C);
          for L6C := 0 to World.FTrackNodes.Sub_007E5FA8.TrackPoints.FCount - 1 do
            TP(U2).Sub_007D5A50(L6C, World.FTrackNodes.Sub_007E5FA8.TrackPoints.Get(L6C));
          TP(U2).Sub_007D1D34(0);
          TP(U2).Sub_007D223C;
        end
        else
        begin
          TP(U2).Sub_007D1D34(0);
          TP(U2).Sub_007D223C;
        end;
      end;
    end;
end;


function Sub_007B03FC(Handle: Integer; Players: TObject): TXGroup;
begin
  Result := DecodeGroupHandle(Handle, Players);
end;

function Sub_007B5CB0(V: Single): Single;
begin
  Result := SignedUnit(V);
end;

function TXGroup.Sub_007B03C0: Integer;
begin
  Result := Handle;
end;

function TXGroup.Sub_007B049C: TObject;
begin
  Result := GetPlayer;
end;

function TXGroup.Sub_007B04A4: String;
begin
  Result := GetPlayerName;
end;

procedure TXGroup.Sub_007B04D4;
begin
  CancelCollecting;
end;

procedure TXGroup.Sub_007B0508;
begin
  UpdateStateMachine;
end;

procedure TXGroup.Sub_007B15D8(Value: TXStateMachine);
begin
  SetStateMachine(Value);
end;

function TXGroup.Sub_007B1CE0: String;
begin
  Result := GetDisplayName;
end;

procedure TXGroup.Sub_007B1D38(Value: Integer);
begin
  SetAlignIndex(Value);
end;

function TXGroup.Sub_007B1D58(Index: Integer): TXGameObject;
begin
  Result := GetGameObject(Index);
end;

procedure TXGroup.Sub_007B1D74(GO: TXGameObject);
begin
  AddGameObject(GO);
end;

procedure TXGroup.Sub_007B1DD0(GO: TXGameObject);
begin
  RemoveGameObject(GO);
end;

procedure TXGroup.Sub_007B1DF0(Index: Integer);
begin
  DeleteGameObject(Index);
end;

procedure TXGroup.Sub_007B1ED0(GO: TXGameObject);
begin
  RemoveGameObjectNoRebuild(GO);
end;

procedure TXGroup.Sub_007B1EEC(Value: TXGameObject);
begin
  SetFlagman(Value);
end;

function TXGroup.Sub_007B1F14(GO: TXGameObject): Integer;
begin
  Result := IndexOfGameObject(GO);
end;

procedure TXGroup.Sub_007B1F20;
begin
  ClearGameObjects;
end;

function TXGroup.Sub_007B1F4C: Integer;
begin
  Result := GetCountGameObjects;
end;

procedure TXGroup.Sub_007B1F54(Value: TObject);
begin
  SetStateTargetObject(Value);
end;

procedure TXGroup.Sub_007B1F58(Value: TOSWCoordinates);
begin
  SetStateTargetPosition(Value);
end;

procedure TXGroup.Sub_007B1F64(const AState: String; ATarget: TObject; APosition: TAffineVector);
begin
  SetGroupState(AState, ATarget, APosition);
end;

procedure TXGroup.Sub_007B1FA4(const AState: String);
begin
  SetState(AState);
end;

procedure TXGroup.Sub_007B1FB0(const AState: String);
begin
  ExecuteState(AState);
end;

procedure TXGroup.Sub_007B2004(AIndex: Integer);
begin
  ExecuteStateIndex(AIndex);
end;

procedure TXGroup.Sub_007B2058(const AState: String; ADelay: Single);
begin
  DelayState(AState, ADelay);
end;

procedure TXGroup.Sub_007B20D8;
begin
  CancelDelay;
end;

procedure TXGroup.Sub_007B2100(MaxDistance: Single);
begin
  RebuildEnemies(MaxDistance);
end;

function TXGroup.Sub_007B2288: Integer;
begin
  Result := EnemyCount;
end;

function TXGroup.Sub_007B229C(I: Integer): TXGroup;
begin
  Result := EnemyGroup(I);
end;

function TXGroup.Sub_007B22C4(I: Integer): Single;
begin
  Result := EnemyDistance(I);
end;

function TXGroup.Sub_007B22FC(I: Integer): Byte;
begin
  Result := EnemyQuarter(I);
end;

function TXGroup.Sub_007B2328(I: Integer): Byte;
begin
  Result := EnemyOtherQuarter(I);
end;

procedure TXGroup.Sub_007B24BC(MaxDistance: Single);
begin
  RebuildFriends(MaxDistance);
end;

function TXGroup.Sub_007B2568: Integer;
begin
  Result := FriendCount;
end;

function TXGroup.Sub_007B257C(I: Integer): TXGroup;
begin
  Result := FriendGroup(I);
end;

function TXGroup.Sub_007B25AC(I: Integer): Single;
begin
  Result := FriendDistance(I);
end;

function TXGroup.Sub_007B25E4(I: Integer): Byte;
begin
  Result := FriendQuarter(I);
end;

function TXGroup.Sub_007B2610(I: Integer): Byte;
begin
  Result := FriendOtherQuarter(I);
end;

function TXGroup.Sub_007B263C: Single;
begin
  Result := MinEnemyDistance;
end;

function TXGroup.Sub_007B2670: Single;
begin
  Result := MinFriendDistance;
end;

function TXGroup.Sub_007B26A4: TXGroup;
begin
  Result := MinEnemyGroup;
end;

function TXGroup.Sub_007B26CC: TXGroup;
begin
  Result := MinFriendGroup;
end;

function TXGroup.Sub_007B26F4(AQuarter: Byte; MaxDistance: Single): Integer;
begin
  Result := CountFriendsInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B274C(AQuarter: Byte; MaxDistance: Single): Integer;
begin
  Result := CountEnemiesInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B27A4(AQuarter: Byte; MaxDistance: Single): Integer;
begin
  Result := NearestFriendInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B2824(AQuarter: Byte; MaxDistance: Single): Integer;
begin
  Result := NearestEnemyInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B28A4(MaxDistance: Single): Integer;
begin
  Result := NearestFriend(MaxDistance);
end;

function TXGroup.Sub_007B2910(MaxDistance: Single): Integer;
begin
  Result := NearestEnemy(MaxDistance);
end;

function TXGroup.Sub_007B297C(MaxDistance: Single): Boolean;
begin
  Result := ExistsFriend(MaxDistance);
end;

function TXGroup.Sub_007B29C0(MaxDistance: Single): Boolean;
begin
  Result := ExistsEnemy(MaxDistance);
end;

function TXGroup.Sub_007B2A04(AQuarter: Byte; MaxDistance: Single): Boolean;
begin
  Result := ExistsFriendInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B2A5C(AQuarter: Byte; MaxDistance: Single): Boolean;
begin
  Result := ExistsEnemyInQuarter(AQuarter, MaxDistance);
end;

function TXGroup.Sub_007B2AB4(MaxDistance: Single): Integer;
begin
  Result := NearestInFront(MaxDistance);
end;

function TXGroup.Sub_007B2B38(MaxDistance: Single): Integer;
begin
  Result := NearestFacing(MaxDistance);
end;

function TXGroup.Sub_007B2BB8(Target: TXGroup): TXGroup;
begin
  Result := FriendBetween(Target);
end;

function TXGroup.Sub_007B32AC(Target: TXGroup): TXGroup;
begin
  Result := EnemyBetween(Target);
end;

procedure TXGroup.Sub_007B2C40(out P1, P2, P3, P4: TAffineVector);
begin
  Corners(P1, P2, P3, P4);
end;

function TXGroup.Sub_007B2EB4(Target: TXGroup): TXGroup;
begin
  Result := FriendCrossing(Target);
end;

function TXGroup.Sub_007B3334(Target: TXGroup): TXGroup;
begin
  Result := EnemyCrossing(Target);
end;

function TXGroup.Sub_007B3010(Target: TXGroup; Angle: Single): TXGroup;
begin
  Result := FriendInCone(Target, Angle);
end;

function TXGroup.Sub_007B3490(Target: TXGroup; Angle: Single): TXGroup;
begin
  Result := EnemyInCone(Target, Angle);
end;

function TXGroup.Sub_007B372C(const First, Last: TAffineVector): TXGroup;
begin
  Result := Between(First, Last);
end;

procedure TXGroup.Sub_007B3958;
begin
  UpdateDirection;
end;

procedure TXGroup.Sub_007B39F0;
begin
  UpdatePosition;
end;

procedure TXGroup.Sub_007B3A80;
begin
  CalcCentralPosition;
end;

procedure TXGroup.Sub_007B3C28;
begin
  FastCalcCentralPosition;
end;

procedure TXGroup.Sub_007B40C4(out R: TAffineVector);
begin
  FirstRowCenter(R);
end;

procedure TXGroup.Sub_007B4218(out R: TAffineVector);
begin
  LastRowCenter(R);
end;

procedure TXGroup.Sub_007B436C(out R: TAffineVector);
begin
  RightSidePoint(R);
end;

procedure TXGroup.Sub_007B4414(out R: TAffineVector);
begin
  LeftSidePoint(R);
end;

function TXGroup.Sub_007B44BC(Target: TXGroup): Boolean;
begin
  Result := HasDirectPath(Target);
end;

procedure TXGroup.Sub_007B4520(const ADirection: TAffineVector; out R: TAffineVector; A, B: Single);
begin
  TurnPosition(ADirection, R, A, B);
end;

procedure TXGroup.Sub_007B4578(Target: TXGroup);
begin
  TurnTo(Target);
end;

function TXGroup.Sub_007B45D0: Single;
begin
  Result := TargetDirectionAngle;
end;

function TXGroup.Sub_007B4644: Single;
begin
  Result := TargetBackAngle;
end;

procedure TXGroup.Sub_007B46C8(Target: TXGroup; out R: TAffineVector; ADistance: Single);
begin
  ComeToNoTest(Target, R, ADistance);
end;

procedure TXGroup.Sub_007B472C(Target: TXGroup; out R: TAffineVector; ADistance: Single);
begin
  ComeTo(Target, R, ADistance);
end;

procedure TXGroup.Sub_007B4788(Target: TXGroup; out R: TAffineVector; ADistance: Single);
begin
  Evade(Target, R, ADistance);
end;

function TXGroup.Sub_007B480C(Target: TXGroup): Single;
begin
  Result := AngleTo(Target);
end;

function TXGroup.Sub_007B48C8: Single;
begin
  Result := DirectionAngle;
end;

procedure TXGroup.Sub_007B5434(const Origin, Heading: TAffineVector; ADistance, AStep: Single; out Output: TAffineVector);
begin
  WalkablePoint(Origin, Heading, ADistance, AStep, Output);
end;

function TXGroup.Sub_007B4F2C: Integer;
begin
  Result := GetFormationRows;
end;

procedure TXGroup.Sub_007B4F58(ATrack: Boolean; out R: TAffineVector);
begin
  GetTargetPosition(ATrack, R);
end;

function TXGroup.Sub_007B4F58(ATrack: Boolean): TAffineVector;
begin
  Sub_007B4F58(ATrack, Result);
end;

procedure TXGroup.Sub_007B4FA4(ATrack: Boolean; out R: TAffineVector);
begin
  GetCurrentCentralPosition(ATrack, R);
end;

function TXGroup.Sub_007B4FA4(ATrack: Boolean): TAffineVector;
begin
  Sub_007B4FA4(ATrack, Result);
end;

procedure TXGroup.Sub_007B4FE8(ATrack: Boolean; out R: TAffineVector);
begin
  GetDirectDirection(ATrack, R);
end;

function TXGroup.Sub_007B4FE8(ATrack: Boolean): TAffineVector;
begin
  Sub_007B4FE8(ATrack, Result);
end;

procedure TXGroup.Sub_007B5050(ATrack: Boolean; out R: TAffineVector);
begin
  GetDirection(ATrack, R);
end;

function TXGroup.Sub_007B5050(ATrack: Boolean): TAffineVector;
begin
  Sub_007B5050(ATrack, Result);
end;

function TXGroup.Sub_007B516C: TXStateMachineStack;
begin
  Result := AddAction;
end;

function TXGroup.Sub_007B5190: Integer;
begin
  Result := ActionCount;
end;

function TXGroup.Sub_007B519C(Index: Integer): TXStateMachineStack;
begin
  Result := GetAction(Index);
end;

procedure TXGroup.Sub_007B51D8(Index: Integer);
begin
  RemoveAction(Index);
end;

procedure TXGroup.Sub_007B5210;
begin
  ClearActions;
end;

procedure TXGroup.Sub_007B521C;
begin
  AddTrack;
end;

procedure TXGroup.Sub_007B5274;
begin
  ClearTrack;
end;

procedure TXGroup.Sub_007B529C(Index: Integer);
begin
  DeleteTrack(Index);
end;

function TXGroup.Sub_007B52EC(Index: Integer; out P: TAffineVector): Boolean;
begin
  Result := TrackPosition(Index, P);
end;

function TXGroup.Sub_007B5364(Index: Integer; out A: Single): Boolean;
begin
  Result := TrackAngle(Index, A);
end;

function TXGroup.Sub_007B53C0(Index: Integer; out C: Integer): Boolean;
begin
  Result := TrackCols(Index, C);
end;

function TXGroup.Sub_007B5424: Integer;
begin
  Result := TrackCount;
end;

procedure TXGroup.Sub_007B5430(Value: Boolean);
begin
  SetDesignTime(Value);
end;

function TXGroup.Sub_007B55D0(const A, B: TAffineVector; AStep: Single): Boolean;
begin
  Result := CanPass(A, B, AStep);
end;

function TXGroup.Sub_007B59C0(const A, B: TAffineVector; APriority: Integer; AStep: Single): Boolean;
begin
  Result := CanPassPriority(A, B, APriority, AStep);
end;

procedure TXGroup.Sub_007BDCFC(const ADir: TAffineVector);
begin
  SetFormationDirection(ADir);
end;

procedure TXGroup.Sub_007BDE58(Value: Single);
begin
  SetMinX(Value);
end;

procedure TXGroup.Sub_007BDE80(Value: Single);
begin
  SetMinY(Value);
end;

procedure TXGroup.Sub_007BDEA8(Value: Single);
begin
  SetOffsetX(Value);
end;

procedure TXGroup.Sub_007BDED0(Value: Single);
begin
  SetOffsetY(Value);
end;

procedure TXGroup.Sub_007BDEF8(Value: Boolean);
begin
  SetRandomOffset(Value);
end;

procedure TXGroup.Sub_007BDF10(Value: TXMovementMode);
begin
  SetMovementMode(Value);
end;

procedure TXGroup.Sub_007BDF18(Value: Single);
begin
  SetAngle(Value);
end;

function TXGroup.Sub_007BDF28(Index: Integer): TObject;
begin
  Result := AreaObject(Index);
end;

function TXGroup.Sub_007BDF54: Integer;
begin
  Result := AreaCount;
end;

procedure TXGroup.Sub_007BDF60;
begin
  AreaClear;
end;

procedure TXGroup.Sub_007BDF6C(CX, CZ, W, H: Single);
begin
  QueryArea(CX, CZ, W, H);
end;

procedure TXGroup.Sub_007BE014(Value: Boolean);
begin
  SetPicked(Value);
end;

procedure TXGroup.Sub_007BE054;
begin
  RebuildCommands;
end;

function TXGroup.Sub_007BE0B4(const AName: String): Boolean;
begin
  Result := HasGameObjectNamed(AName);
end;

function TXGroup.Sub_007BE14C(AObject: TOSWBaseSceneObject): TXGameObject;
begin
  Result := Nearest(AObject);
end;

procedure TXGroup.Sub_007BE1C0(out R: TAffineVector);
begin
  TopLeft(R);
end;

procedure TXGroup.Sub_007BE2AC(out R: TAffineVector);
begin
  TopRight(R);
end;

procedure TXGroup.Sub_007BE398(out R: TAffineVector);
begin
  BottomLeft(R);
end;

procedure TXGroup.Sub_007BE484(out R: TAffineVector);
begin
  BottomRight(R);
end;

procedure TXGroup.Sub_007BE570(out R: TAffineVector);
begin
  FrontRight(R);
end;

procedure TXGroup.Sub_007BE648(out R: TAffineVector);
begin
  FrontLeft(R);
end;

procedure TXGroup.Sub_007BE720(out R: TAffineVector);
begin
  BackRight(R);
end;

procedure TXGroup.Sub_007BE7F8(out R: TAffineVector);
begin
  BackLeft(R);
end;

function TXGroup.Sub_007BE8D0(B: TXGroup): Single;
begin
  Result := TargetDistance(B);
end;

function TXGroup.Sub_007BEAC4: Single;
begin
  Result := FormationDepth;
end;

function TXGroup.Sub_007BEAEC: Single;
begin
  Result := FormationWidth;
end;

function TXGroup.Sub_007BEB14(Target: TXGroup): Single;
begin
  Result := FastDistance(Target);
end;

function TXGroup.Sub_007BEB40(B: TXGroup): Single;
begin
  Result := Distance(B);
end;

function TXGroup.Sub_007BED44: Single;
begin
  Result := CircularRadius;
end;

function TXGroup.Sub_007BF7F0(X, Z, AAngle: Single): Byte;
begin
  Result := RelativeQuarterPoint(X, Z, AAngle);
end;

function TXGroup.Sub_007BF904(Other: TXGroup; AAngle: Single): Byte;
begin
  Result := Quarter(Other, AAngle);
end;

function TXGroup.Sub_007BFA38(ARadius, ADistance: Single): TAffineVector;
begin
  Result := Retreat(ARadius, ADistance);
end;

function TXGroup.Sub_007BFC9C: Single;
begin
  Result := Radius;
end;

procedure TXGroup.Sub_007BFD1C(Value: Single);
begin
  SetStateTargetAngle(Value);
end;

procedure TXGroup.Sub_007BFD38(GO: TXGameObject; AMoving: Boolean);
begin
  NotifyMovement(GO, AMoving);
end;

procedure TXGroup.Sub_007BFD90(GO: TXGameObject; AIndex: Integer);
begin
  NotifyIndex(GO, AIndex);
end;

procedure TXGroup.Sub_007BFDCC(GO: TXGameObject; ATrack: Integer);
begin
  NotifyTrack(GO, ATrack);
end;

procedure TXGroup.Sub_007BFE68(GO: TXGameObject);
begin
  RemoveTrack(GO);
end;

procedure TXGroup.Sub_007BFEC4(AValue: Integer);
begin
  ResetTrack(AValue);
end;

procedure TXGroup.Sub_007BFED8(const APosition, ADirection: TAffineVector);
begin
  SetDirect(APosition, ADirection);
end;

procedure TXGroup.Sub_007BFF00(const APosition, ADirection: TAffineVector);
begin
  SetCentral(APosition, ADirection);
end;

procedure TXGroup.Sub_007BFF48(Value: Boolean);
begin
  SetVisible(Value);
end;

procedure TXGroup.Sub_007BFF88;
begin
  ResetLastTimeFastCalcCentralPosition;
end;

procedure TXGroup.Sub_007BFF98(const ATarget: TAffineVector; ANodes: TXTrackNodeList);
begin
  SetPath(ATarget, ANodes);
end;

procedure TXGroup.Sub_007C02D8(Value: Integer);
begin
  SetCollectingIndex(Value);
end;

procedure TXGroup.Sub_007B0598(Stream: TStream; ALegacy: Byte);
begin
  Load(Stream, ALegacy);
end;

procedure TXGroup.Sub_007B0E38(Stream: TStream; ALegacy: Byte);
begin
  Save(Stream, ALegacy);
end;

procedure TXGroup.Sub_007B7D4C(ATarget: TAffineVector);
begin
  Run(ATarget);
end;

{ the native initialization/finalization sections only maintain the compiler's unit reference counter
  ($009051DC); nothing to port. }

end.
