unit XGroup;

{ Batch 5 (XL): declared class layout for TXGroup; methods stay native. }

interface

uses Classes, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWVectorLists, XTypes,
  XGameObjectsGrid, XStateMachine, XCollisionMask, XCmd, XGameObject;

type
  TXGroup = class(TCollectionItem)
  private
    FName: String; { C }
    FGameObjects: TPersistentObjectList; { 10 }
    FGameObjectsGrid: TXGameObjectsGrid; { 14 }
    FStateMachine: TXStateMachine; { 18 }
    Fpriority: Integer; { 1C }
    FInterval: Integer; { 20 }
    FDeltaTime: Double; { 28 }
    FEnabled: Boolean; { 30 }
    FStateTargetObject: TObject; { 34 }
    FStateTargetPosition: TOSWCoordinates; { 38 }
    FTagControl: Integer; { 3C }
    FFormationSizeX: Single; { 40 }
    FFormationSizeY: Single; { 44 }
    FPosition: TAffineVector; { 48 }
    FDirection: TAffineVector; { 54 }
    FNearestPoint: Boolean; { 60 }
    FDesignTime: Boolean; { 61 }
    FTargetPosition: TAffineVector; { 64 }
    FTargetDirection: TAffineVector; { 70 }
    FPreviousTargetDirection: TAffineVector; { 7C }
    FMinX: Single; { 88 }
    FMinY: Single; { 8C }
    FOffsetX: Single; { 90 }
    FOffsetY: Single; { 94 }
    FRandomOffset: Boolean; { 98 }
    FMovementMode: TXMovementMode; { 99 }
    FAngle: Single; { 9C }
    FFindPath: Boolean; { A0 }
    FDirectPath: Boolean; { A1 }
    FDirectPathColPointCancel: Boolean; { A2 }
    FCircular: Boolean; { A3 }
    FCircularBuilded: Boolean; { A4 }
    FBaseReflect: Boolean; { A5 }
    FFinalReflect: Boolean; { A6 }
    FCollectingCount: Integer; { A8 }
    FCollectingIndex: Integer; { AC }
    FAlignCount: Integer; { B0 }
    FAlignIndex: Integer; { B4 }
    FPermitWidthReflection: Boolean; { B8 }
    FPermitHeightReflection: Boolean; { B9 }
    FMakeCollectingPoints: Boolean; { BA }
    FSmoothPointsStart: Boolean; { BB }
    FSmoothPointsEnd: Boolean; { BC }
    FUseArrowAngle: Boolean; { BD }
    FStretchFactor: Single; { C0 }
    FCollectingPointsMinAngle: Single; { C4 }
    FPosCorrected: Boolean; { C8 }
    FPicked: Boolean; { C9 }
    FCmds: TXCmds; { CC }
    FNearestObjects: TPersistentObjectList; { D0 }
    FStateTargetAngle: Single; { D4 }
    FTag: Integer; { D8 }
    FTagFloat: Single; { DC }
    FTagString: String; { E0 }
    FStretchBrushGroupCols: Integer; { E4 }
    FStretchBrushGroupTargetPosition: TAffineVector; { E8 }
    FStretchBrushGroupTargetAngle: Single; { F4 }
    FStretchBrushGroupTargetDirection: TAffineVector; { F8 }
    FStretchBrushTrackMode: LongBool; { 104 }
    FUnknown108: Integer; { 108 }
    FCollisionInterface: TXCollisionInterface; { 10C }
    FPositionUpdateTime: Double; { 110 }
    FEnemyGroups: TPersistentObjectList; { 118 }
    FFriendGroups: TPersistentObjectList; { 11C }
    FMinDistIndexToEnemyGroup: Integer; { 120 }
    FMinDistIndexToFriendGroup: Integer; { 124 }
    FEnemyUpdateTime: Double; { 128 }
    FFriendUpdateTime: Double; { 130 }
    FFullGroupUpdateTime: array[0..1] of Integer; { 138 }
    FRQFOV: Single; { 140 }
    FAdditingMode: Boolean; { 144 }
    FCCDirToPos: Boolean; { 145 }
    FMovementGameObjects: Integer; { 148 }
    FLastMovementTime: Single; { 14C }
    FPositionChanged: Boolean; { 150 }
    FArmyIndex: Integer; { 154 }
    FStateCollectingPointReached: String; { 158 }
    FFormationChanged: Boolean; { 15C }
    FStretchMatIndex: Integer; { 160 }
    FFlagman: TXGameObject; { 164 }
    FIntersectionKoef: Single; { 168 }
    FExtPointsBuild: Boolean; { 16C }
    FExtPointsMinDist: Single; { 170 }
    FExtPointsMaxDist: Single; { 174 }
    FExtPointsAngle: Single; { 178 }
    FTrackPositions: TBaseVectorList; { 17C }
    FActions: TPersistentObjectList; { 180 }
    FEnabledAlignToFlagman: Boolean; { 184 }
    FUnitMinAlign: TXGameObject; { 188 }
    FUnitMaxAlign: TXGameObject; { 18C }
    FFormationCandidates: TPersistentObjectList; { 190 }
    FVisible: Boolean; { 194 }
    FOverrideFormationPath: TAffineVectorList; { 198 }
    FBVRayCastIntersected: Integer; { 19C }
    FStretchWallMode: Boolean; { 1A0 }
    FDirectDelayExecuteTime: Single; { 1A4 }
    FDirectDelayExecuteState: Integer; { 1A8 }
    FNoRebuildCmds: Boolean; { 1AC }
    function dep_007B1F4C: Integer;
    procedure dep_007B15D8(Value: TXStateMachine);
    function dep_007B049C: TObject;
    function dep_007B04A4: String;
    procedure dep_007B1F54(Value: TObject);
    procedure dep_007B1F58(Value: TOSWCoordinates);
    procedure dep_007BFD1C(Value: Single);
    procedure dep_007B5430(Value: Boolean);
    procedure dep_007BDE58(Value: Single);
    procedure dep_007BDE80(Value: Single);
    procedure dep_007BDEA8(Value: Single);
    procedure dep_007BDED0(Value: Single);
    procedure dep_007BDEF8(Value: Boolean);
    procedure dep_007BDF10(Value: TXMovementMode);
    procedure dep_007BDF18(Value: Single);
    procedure dep_007C02D8(Value: Integer);
    procedure dep_007B1D38(Value: Integer);
    procedure dep_007BE014(Value: Boolean);
    procedure dep_007B1EEC(Value: TXGameObject);
    procedure dep_007BFF48(Value: Boolean);
  published
    property Name: String read FName write FName;
    property GameObjectsGrid: TXGameObjectsGrid read FGameObjectsGrid;
    property CountGameObjects: Integer read dep_007B1F4C;
    property StateMachine: TXStateMachine read FStateMachine write dep_007B15D8;
    property priority: Integer read Fpriority write Fpriority;
    property Tag: Integer read FTag write FTag;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property TagString: String read FTagString write FTagString;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property Player: TObject read dep_007B049C;
    property PlayerName: String read dep_007B04A4;
    property StateTargetObject: TObject read FStateTargetObject write dep_007B1F54;
    property StateTargetPosition: TOSWCoordinates read FStateTargetPosition write dep_007B1F58;
    property StateTargetAngle: Single read FStateTargetAngle write dep_007BFD1C;
    property StretchWallMode: Boolean read FStretchWallMode write FStretchWallMode;
    property TagControl: Integer read FTagControl write FTagControl;
    property DesignTime: Boolean read FDesignTime write dep_007B5430;
    property MinX: Single read FMinX write dep_007BDE58;
    property MinY: Single read FMinY write dep_007BDE80;
    property OffsetX: Single read FOffsetX write dep_007BDEA8;
    property OffsetY: Single read FOffsetY write dep_007BDED0;
    property RandomOffset: Boolean read FRandomOffset write dep_007BDEF8;
    property MovementMode: TXMovementMode read FMovementMode write dep_007BDF10;
    property Angle: Single read FAngle write dep_007BDF18;
    property NearestPoint: Boolean read FNearestPoint write FNearestPoint;
    property FindPath: Boolean read FFindPath;
    property DirectPath: Boolean read FDirectPath;
    property DirectPathColPointCancel: Boolean read FDirectPathColPointCancel write FDirectPathColPointCancel;
    property Circular: Boolean read FCircular write FCircular;
    property CircularBuilded: Boolean read FCircularBuilded write FCircularBuilded;
    property BaseReflect: Boolean read FBaseReflect;
    property FinalReflect: Boolean read FFinalReflect;
    property CollectingCount: Integer read FCollectingCount;
    property CollectingIndex: Integer read FCollectingIndex write dep_007C02D8;
    property AlignCount: Integer read FAlignCount;
    property AlignIndex: Integer read FAlignIndex write dep_007B1D38;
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
    property Picked: Boolean read FPicked write dep_007BE014;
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
    property Flagman: TXGameObject read FFlagman write dep_007B1EEC;
    property IntersectionKoef: Single read FIntersectionKoef write FIntersectionKoef;
    property ExtPointsBuild: Boolean read FExtPointsBuild write FExtPointsBuild;
    property ExtPointsMinDist: Single read FExtPointsMinDist write FExtPointsMinDist;
    property ExtPointsMaxDist: Single read FExtPointsMaxDist write FExtPointsMaxDist;
    property ExtPointsAngle: Single read FExtPointsAngle write FExtPointsAngle;
    property EnabledAlignToFlagman: Boolean read FEnabledAlignToFlagman write FEnabledAlignToFlagman;
    property UnitMinAlign: TXGameObject read FUnitMinAlign write FUnitMinAlign;
    property UnitMaxAlign: TXGameObject read FUnitMaxAlign write FUnitMaxAlign;
    property Visible: Boolean read FVisible write dep_007BFF48;
    property BVRayCastIntersected: Integer read FBVRayCastIntersected write FBVRayCastIntersected;
    property DirectDelayExecuteTime: Single read FDirectDelayExecuteTime write FDirectDelayExecuteTime;
    property DirectDelayExecuteState: Integer read FDirectDelayExecuteState write FDirectDelayExecuteState;
    property NoRebuildCmds: Boolean read FNoRebuildCmds write FNoRebuildCmds;
  end;

implementation

function TXGroup.dep_007B1F4C: Integer; begin end;
procedure TXGroup.dep_007B15D8(Value: TXStateMachine); begin end;
function TXGroup.dep_007B049C: TObject; begin end;
function TXGroup.dep_007B04A4: String; begin end;
procedure TXGroup.dep_007B1F54(Value: TObject); begin end;
procedure TXGroup.dep_007B1F58(Value: TOSWCoordinates); begin end;
procedure TXGroup.dep_007BFD1C(Value: Single); begin end;
procedure TXGroup.dep_007B5430(Value: Boolean); begin end;
procedure TXGroup.dep_007BDE58(Value: Single); begin end;
procedure TXGroup.dep_007BDE80(Value: Single); begin end;
procedure TXGroup.dep_007BDEA8(Value: Single); begin end;
procedure TXGroup.dep_007BDED0(Value: Single); begin end;
procedure TXGroup.dep_007BDEF8(Value: Boolean); begin end;
procedure TXGroup.dep_007BDF10(Value: TXMovementMode); begin end;
procedure TXGroup.dep_007BDF18(Value: Single); begin end;
procedure TXGroup.dep_007C02D8(Value: Integer); begin end;
procedure TXGroup.dep_007B1D38(Value: Integer); begin end;
procedure TXGroup.dep_007BE014(Value: Boolean); begin end;
procedure TXGroup.dep_007B1EEC(Value: TXGameObject); begin end;
procedure TXGroup.dep_007BFF48(Value: Boolean); begin end;

end.
