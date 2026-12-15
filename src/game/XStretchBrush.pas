unit XStretchBrush;

interface

uses XSelectionBrush, OSWGeometry, OSWScene, XCollisionMask, OSWPersistentClasses, Classes, OSWMisc, OSWState,
  OSWObjects, OSWTexture, OSWSerializer, XArrowBrush, XMaterialLibraryInterface, XGroup, XGameObject, XTypes;

type
  TStretchResult = (srOk, srOutStretch, srOutWorld, srOkFinished); // @size $01
  TXFormationLogicBase = class;

  TXStretchGroupInfo = class(TObject) // @size $70
  public
    procedure CopyToGroup; // @addr $79211C
    procedure Assign(Source: TXStretchGroupInfo); // @addr $792294
    destructor Destroy; override; // @addr $792260
    constructor Create; // @addr $792184
    procedure CopyFromGroup; // @addr $791F50
  public
    FGroup: TXGroup; // @offset $04
    Columns: Integer; // @offset $08
    Angle: Single; // @offset $0C
    GroupIndex: Integer; // @offset $10
    Target: TAffineVector; // @offset $14
    Direction: TAffineVector; // @offset $20
    TrackMode: Boolean; // @offset $2C
    WallMode: Boolean; // @offset $2D
    Width: Single; // @offset $30
    Depth: Single; // @offset $34
    Rows: Integer; // @offset $38
    Across: TAffineVector; // @offset $3C
    Position: TAffineVector; // @offset $48
    WallObject: TXGameObject; // @offset $54
    WallHit: TAffineVector; // @offset $58
    HasWall: Boolean; // @offset $64
    WallHeight: Single; // @offset $68
    Occupied: array of array of Boolean; // @offset $6C
  published
    property group: TXGroup read FGroup write FGroup;
    property StretchBrushCols: Integer read Columns write Columns;
    property StretchBrushTrgAngle: Single read Angle write Angle;
    property StretchBrushTag: Integer read GroupIndex write GroupIndex;
    property StretchBrushAddMode: Boolean read TrackMode write TrackMode;
    property StretchWallMode: Boolean read WallMode write WallMode;
    property TmpStretchWidth: Single read Width write Width;
    property TmpStretchHeight: Single read Depth write Depth;
    property TmpStretchRows: Integer read Rows write Rows;
    property GameObject: TXGameObject read WallObject write WallObject;
    property Intersected: Boolean read HasWall write HasWall;
    property ZOffset: Single read WallHeight write WallHeight;
  end;

  TXStretchGroupInfoList = class(TPersistentObjectList) // @size $1C
  public
    procedure Assign(Source: TXStretchGroupInfoList); // @addr $79ACA8
    function AddStretchGroupInfo: TXStretchGroupInfo; // @addr $79ACF0
    function GetItems(Index: Integer): TXStretchGroupInfo; // @addr $79AC88
    procedure RemoveGroup(Group: TXGroup); // @addr $79AC5C
    destructor Destroy; override; // @addr $79AC30
    constructor Create; reintroduce; // @addr $79ABF4
  end;

  TXStretchGroupCollection = class(TObject) // @size $44
  public
    Infos: TXStretchGroupInfoList; // @offset $04
    Completed: Boolean; // @offset $08
    RowPriorities: array of Integer; // @offset $0C
    Owner: TObject; // @offset $10
    AdditiveMode: Boolean; // @offset $14
    FStretchBrushRestrictMode: Boolean; // @offset $15
    RestrictMin: TAffineVector; // @offset $18
    RestrictMax: TAffineVector; // @offset $24
    UseCenter: Boolean; // @offset $30
    Center: TAffineVector; // @offset $34
    FUsePlayerBounds: Boolean; // @offset $40
    function GetGroupByIndex(Index: Integer): TXGroup; // @addr $79AF38
    function GetGroupsCount: Integer; // @addr $79AF6C
    function GetRowsCount: Integer; // @addr $79AFAC
    procedure SetRowsCount(Count: Integer); // @addr $79AFBC
    function GetRowPriority(Row: Integer): Integer; // @unbound
    procedure SetRowPriority(Row, Priority: Integer); // @addr $79AFF4
    function GetRowIndexByPriority(Priority: Integer): Integer; // @unbound
    constructor Create(AOwner: TObject); virtual; // @addr $79AD10 @slot $00
    destructor Destroy; override; // @addr $79ADA8
    procedure Assign(Source: TXStretchGroupCollection); virtual; // @addr $79AE44 @slot $04
    procedure AddGroup(Group: TXGroup); virtual; // @addr $79ADDC @slot $08
    procedure AssignGroups(Source: TXStretchGroupCollection); virtual; // @addr $79AE00 @slot $0C
    procedure DeleteGroup(Index: Integer); virtual; // @addr $79AEBC @slot $10
    procedure ClearGroups; virtual; // @addr $79AEA8 @slot $14
    procedure RemoveGroup(Group: TXGroup); // @addr $79AEE8
    procedure Exchange(First, Second: Integer); // @addr $79AF04
    function IndexOf(Group: TXGroup): Integer; // @addr $79AF74
    function IndexOfGroup(Group: TXGroup): Integer; // @addr $79B014
    procedure Reflect; // @unbound
    procedure CopyFromTemporary; // @addr $79B048
    procedure CopyToTemporary; // @addr $79B074
    procedure SortByDir(Direction: TAffineVector); // @addr $79B0A0 @ida "void __usercall $name(void *Self@<eax>, const float *Direction@<edx>);"
    function GridFormatExists(Formation: TXGridFormat): Boolean; // @addr $79B1A0
    function ClampX(X: Single): Single; // @addr $79B1E0
    function ClampZ(Z: Single): Single; // @addr $79B24C
  end;

  TXStretchLogicBase = class(TObject) // @size $20
  public
    constructor Create; virtual; // @addr $7923C4 @slot $00
    procedure Assign(Source: TXStretchLogicBase); // @addr $792424
    procedure Process(Groups: TXStretchGroupCollection); virtual; abstract; // @slot $04
  public
    RowSpacing: Single; // @offset $04
    MinimumSpan: Single; // @offset $08
    MaximumSpan: Single; // @offset $0C
    Direction: TAffineVector; // @offset $10
    UseDirection: Boolean; // @offset $1C
    UseCollision: Boolean; // @offset $1D
    class function RayCastGameObjects: Boolean; virtual; // @addr $792420 @slot $08
    function DirToStretchAngle(Direction: TAffineVector): Single; // @addr $792458 @ida "float __usercall $name@<st0>(void *Self@<eax>, const float *Direction@<edx>);"
    function StretchAngleToDir(Angle: Single): TAffineVector; // @addr $7924E0 @ida "void __userpurge $name(void *Self@<eax>, float *Result@<edx>, float Angle@<^0>);"
  end;


  TXStretchBrush = class(TOSWBaseSceneObject) // @size $110
  public
    FGroupInfos: TXStretchGroupInfoList; // @offset $A0
    FGroupsComplete: Boolean; // @offset $A4
    FUsePlayerBounds: Boolean; // @offset $A5
    FDefaultMaterialName: AnsiString; // @offset $A8
    FMaterialLibrary: TXMaterialLibraryInterface; // @offset $AC
    FUnitPositionMaterial: TOSWLibMaterial; // @offset $B0
    FUnitPositionMaterialName: AnsiString; // @offset $B4
    FBorder: TOSWLineBase; // @offset $B8
    FOnGroundHeight: TXGetLineNodeEvent; // @offset $C0
    FDrawBorder: Boolean; // @offset $C8
    FArrow: TXArrowBrush; // @offset $CC
    FArrowLength: Single; // @offset $D0
    FArrowOffset: Single; // @offset $D4
    FTargetArrow: TXArrowBrush; // @offset $D8
    FTargetArrowLength: Single; // @offset $DC
    FTargetArrowOffset: Single; // @offset $E0
    FFadeTime: Single; // @offset $E4
    FFadeInTime: Single; // @offset $E8
    FFadeOutRemaining: Single; // @offset $EC
    FFadeInElapsed: Single; // @offset $F0
    FFadingOut: Boolean; // @offset $F4
    FFadingIn: Boolean; // @offset $F5
    FFadeIn: Boolean; // @offset $F6
    FTargetMode: Boolean; // @offset $F7
    FAttackArrowMaterialName: AnsiString; // @offset $F8
    FMoveArrowMaterialName: AnsiString; // @offset $FC
    FArrowTestHeight: Single; // @offset $100
    FArrowTestWidth: Single; // @offset $104
    FMinTargetAngle: Single; // @offset $108
    constructor Create(AOwner: TComponent); override; // @addr $79252C @slot $2C
    destructor Destroy; override; // @addr $792690
    function Blended: Boolean; override; // @addr $7926CC @slot $48
    procedure RenderBrush(var RCI: TRenderContextInfo; Group: TXGroup; Position: TAffineVector;
      Angle, Width, Length, Alpha: Single); // @addr $7926D0 @ida "void __userpurge $name(TXStretchBrush *Self@<eax>, TRenderContextInfo *RCI@<edx>, TXGroup *Group@<ecx>, TAffineVector *Position@<^16>, float Angle@<^12>, float Width@<^8>, float Length@<^4>, float Alpha@<^0>);"
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $793204 @slot $90
    function GetDrawArrow: Boolean; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToFile(FileName: AnsiString); // @unbound
    procedure SetGroupsInfo(Value: TXStretchGroupCollection); // @addr $795E18
    procedure SetDrawBorder(Value: Boolean); // @addr $795E68
    procedure DefaultGetLineNode(const X, Y: Single; var Height: Single); // @addr $795CC0
    procedure SetDrawArrow(const Value: Boolean); // @addr $795E78
    procedure SetMatLibrary(Value: TXMaterialLibraryInterface); // @addr $795E84
    procedure SetMatUnitPosName(const Value: AnsiString); // @addr $795EDC
    procedure LoadFromFile(FileName: AnsiString); // @addr $7994DC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $799554
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $79993C @slot $30
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $79992C @slot $98
    procedure Hide(Immediate: Boolean); // @addr $795CCC
    procedure Show; // @addr $795D20
    procedure SetFadeTime(Value: Single); // @addr $795D64
    procedure SetFadeInTime(Value: Single); // @addr $795DC0
  public
    FAddMode: Boolean; // @offset $10C
    FUseGrid: Boolean; // @offset $10D
  end;

  TXStretchLogicLine = class(TXStretchLogicBase) // @size $68
  public
    CurrentGroups: TXStretchGroupCollection; // @offset $20
    StartPoint: TAffineVector; // @offset $24
    EndPoint: TAffineVector; // @offset $30
    MaxPlacementShift: Single; // @offset $3C
    LineDirection: TAffineVector; // @offset $40
    Across: TAffineVector; // @offset $4C
    LineLength: Single; // @offset $58
    PlacementDepth: Single; // @offset $5C
    Angle: Single; // @offset $60
    FFormationOwner: TObject; // @offset $64
    constructor Create; override; // @addr $795F2C
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $7963D4
    procedure SortByDistance(MatchPriority: Boolean); // @addr $795F9C
    procedure SortByFormation; // @unbound
    function MovePosition(Index: Integer; var StartsRow: Boolean): Boolean; // @addr $7960AC
    function DoStretching(First, Last, Index: Integer): TStretchResult; // @addr $796BD8
    procedure DoAlignStretchLine(First, Last: Integer); // @addr $7967F4
    function CollisionLine(Group: TXGroup; const Start, Finish, Axis: TAffineVector;
      var Previous: TAffineVector): Boolean; // @addr $796FE4
    function TestCollisionLine(Group: TXGroup; Start, Axis: TAffineVector; Distance: Single;
      var Position: TAffineVector): TXCollisionTestState; // @addr $7970D8 @ida "unsigned char __userpurge $name@<al>(TXStretchLogicLine *Self@<eax>, TXGroup *Group@<edx>, const TAffineVector *Start@<ecx>, const TAffineVector *Axis@<^0>, float Distance@<^4>, TAffineVector *Position@<^8>);"
  end;

  TXStretchLogicLinesCollection = class(TXStretchLogicBase) // @size $50
  public
    FStartPoint: TAffineVector; // @offset $20
    FEndPoint: TAffineVector; // @offset $2C
    FLine: TXStretchLogicLine; // @offset $38
    FFormation: TXFormationLogicBase; // @offset $3C
    FRowCount: Integer; // @offset $40
    FRows: TPersistentObjectList; // @offset $44
    FWallMode: Boolean; // @offset $48
    FWallObject: TObject; // @offset $4C
    constructor Create; override; // @addr $7999CC @slot $00
    destructor Destroy; override; // @addr $799A2C
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79A7AC @slot $04
    function GetRow(Index: Integer): TXStretchGroupCollection; // @addr $79AB64
    procedure SetRowsCount(Count: Integer); // @addr $79AB84
    procedure SetCurrentFormation(Value: TXFormationLogicBase); // @addr $79ABC8
    function GetStretchTransferDist: Single; // @addr $79ABD4
    procedure SetStretchTransferDist(Value: Single); // @addr $79ABE4
    procedure SortGroupsByFormation(Groups: TXStretchGroupCollection); // @addr $799C1C
    procedure ProgressWallMode(Groups: TXStretchGroupCollection); // @addr $79A2A4
  end;

  TXFormationLogicBase = class(TXStretchLogicBase) // @size $48
  public
    function TestOutOfWorldLine(Group: TXGroup; Origin, Axis: TAffineVector; Distance: Single; var Point: TAffineVector): TXCollisionTestState; // @unbound
    function ArcherCount: Integer; // @unbound
    function InfantryCount: Integer; // @unbound
    function CavalryCount: Integer; // @unbound
    procedure SetGroupStretchBrushWidth(Group: TXGroup; Width: Single); // @unbound
    function CheckExit: Boolean; // @addr $79DD60
    destructor Destroy; override; // @addr $79B368
    constructor Create; override; // @addr $79B2B8
    procedure SetGroupsDirections; // @addr $79DCC4
    procedure GetFlanksPositions(const Origin, Across: TAffineVector; Priority: Integer; var Right, Left: TAffineVector); // @addr $79BFA4
    function GetNextRowPosition(const Origin, Across: TAffineVector; Priority: Integer): TAffineVector; // @addr $79BE44 @ida "void __userpurge $name(void *Self@<eax>, float *Origin@<edx>, float *Across@<ecx>, int Priority@<^4>, float *Result@<^0>);"
    procedure ReflectGroups(First, Last: Integer); // @addr $79C8A4
    procedure BuildGroupsInLeftFlank(const Edge, Across: TAffineVector; Priority: Integer); // @addr $79C83C
    procedure BuildGroupsInRightFlank(const Edge, Across: TAffineVector; Priority: Integer); // @addr $79C7BC
    procedure BuildGroupsInFlanks(const Right, Left, Across: TAffineVector; Priority: Integer); // @addr $79C6B8
    procedure ArrangeGroups(const Origin, Across: TAffineVector; First, Last: Integer; Width: Single); // @addr $79CAD8
    function FormationCollisionLine(CollisionInterface: TXCollisionInterface; const Start, Finish, Axis: TAffineVector;
      var Previous: TAffineVector): Boolean; // @addr $79B3A4
    function FirstIndexByPriority(Priority: Integer): Integer; // @addr $79BE00
    function CountByPriority(Priority: Integer): Integer; // @addr $79BDC0
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79E0BC
    procedure BuildGroupsInCenter(const Origin, Across: TAffineVector; Priority: Integer; Width: Single); // @addr $79C340
    function GetUncollidedPositionInRadius(var Point: TAffineVector): Boolean; // @addr $79D224
    function CollisionLine(CollisionInterface: TXCollisionInterface;
      const Start, Finish, Axis: TAffineVector; var Previous: TAffineVector): Boolean; // @addr $79DEB0
    function GetGroupsRadius(const Center, Axis: TAffineVector; Groups: TXStretchGroupCollection): Single; // @addr $79DF90
    procedure CalcBoundingWidth; // @addr $79E360
    procedure SortGroupsByPriority; // @addr $79B69C
    procedure SortByDistance(const Across: TAffineVector); overload; // @addr $79B6F0
    procedure SortByDistance(First, Last: Integer; const Across: TAffineVector); overload; // @addr $79B7A8 @identity SortByDistance_Range
    procedure UpdateGroups; // @addr $79D220
  public
    LastRowDepth: Single; // @offset $20
    procedure SetDirection; virtual; // @addr $79D4D8 @slot $0C
  public
    FReverseDirection: Boolean; // @offset $24
    Position: TAffineVector; // @offset $28
    CurrentGroups: TXStretchGroupCollection; // @offset $34
    Collision: TXCollisionInterface; // @offset $38
    FMaxWidth: Single; // @offset $3C
    FlankWidth: Single; // @offset $40
    RowWidth: Single; // @offset $44
    function TestCollisionLine(Group: TXGroup; Origin, Axis: TAffineVector; Distance: Single; var Point: TAffineVector): TXCollisionTestState; // @addr $79B5B0 @ida "unsigned char __userpurge $name@<al>(void *Self@<eax>, TXGroup *Group@<edx>, float *Origin@<ecx>, float *Axis@<^8>, float Distance@<^4>, float *Point@<^0>);"
    function PutGroupInCenter(Group: TXGroup; Origin, Axis: TAffineVector; Width: Single): Boolean; // @addr $79C1A8 @ida "bool __userpurge $name@<al>(void *Self@<eax>, TXGroup *Group@<edx>, float *Origin@<ecx>, float *Axis@<^4>, float Width@<^0>);"
  end;

  TXFormationLogicPoint = class(TXFormationLogicBase) // @size $54
  public
    MaxGroupDistance: Single; // @offset $48
    MinGroupDistance: Single; // @offset $4C
    MaxDirectionSpread: Single; // @offset $50
    constructor Create; override; // @addr $797998
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $797CC4
    procedure SetDirection; override; // @addr $797218 @slot $0C
    function NeedModification: Boolean; // @addr $797B6C
  published
    property MaxDistance: Single read MaxGroupDistance write MaxGroupDistance;
    property MinDistance: Single read MinGroupDistance write MinGroupDistance;
    property MaxAngle: Single read MaxDirectionSpread write MaxDirectionSpread;
  end;

  TXFormationLogicPointDot = class(TXFormationLogicBase) // @size $48
  public
    constructor Create; override; // @addr $7A0E70
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $7A0EA8
    procedure SetDirection; override; // @addr $7A1050
  end;

  TXFormationLogicRotate = class(TXFormationLogicBase) // @size $B4
  public
    FReactionRadius: Single; // @offset $48
    FStretchRadius: Single; // @offset $4C
    FUseStretchRadius: Boolean; // @offset $50
    FStretchResult: Integer; // @offset $54
    FAlignPosition: Boolean; // @offset $58
    FAlignDefDirection: Boolean; // @offset $59
    FBlockRadius: Single; // @offset $5C
    FDefaultDirection: TAffineVector; // @offset $60
    FSamplingDirRadius: Single; // @offset $6C
    FDeltaAngle: Single; // @offset $70
    FFindFreePosition: Boolean; // @offset $74
    FUsePointFormation: Boolean; // @offset $75
    FUseLinesFormation: Boolean; // @offset $76
    FShift: Single; // @offset $78
    FRowShift: Single; // @offset $7C
    FMinMovement: Single; // @offset $80
    FMaxGroupsDist: Single; // @offset $84
    FMaxGroupsAngle: Single; // @offset $88
    FUseReflect: Boolean; // @offset $8C
    FStaticDir: Boolean; // @offset $8D
    FCenter: TAffineVector; // @offset $90
    FPreviousDirection: TAffineVector; // @offset $9C
    FDesiredDirection: TAffineVector; // @offset $A8
    constructor Create; override; // @addr $7A1054 @slot $00
    class function RayCastGameObjects: Boolean; override; // @addr $7A2390 @slot $08
    procedure Process(Groups: TXStretchGroupCollection); overload; override; // @addr $7A1BA8 @slot $04
    procedure Process(Groups: TXStretchGroupCollection; Move: Boolean); overload; // @addr $7A1BB0 @identity Process_Move
    function GetCentralPos(Group: TXGroup): TAffineVector; // @addr $7A1170 @ida "void __usercall $name(TXFormationLogicRotate *Self@<eax>, TXGroup *Group@<edx>, TAffineVector *Result@<ecx>);"
    procedure LocateGroups(Position, Across, Direction: TAffineVector; First, Last: Integer;
      MaxWidth: Single; var Width: Single); // @addr $7A11B8 @ida "void __userpurge $name(TXFormationLogicRotate *Self@<eax>, TAffineVector *Position@<edx>, TAffineVector *Across@<ecx>, TAffineVector *Direction@<^16>, int First@<^12>, int Last@<^8>, float MaxWidth@<^4>, float *Width@<^0>);"
    procedure SetupPointFormation(Move: Boolean); // @addr $7A13A0
    procedure SetupLinesFormation(Move: Boolean); // @addr $7A182C
  published
    property ReactionRadius: Single read FReactionRadius write FReactionRadius;
    property StretchRadius: Single read FStretchRadius write FStretchRadius;
    property UseStretchRadius: Boolean read FUseStretchRadius write FUseStretchRadius;
    property StretchResult: Integer read FStretchResult write FStretchResult;
    property AlignPosition: Boolean read FAlignPosition write FAlignPosition;
    property AlignDefDirection: Boolean read FAlignDefDirection write FAlignDefDirection;
    property BlockRadius: Single read FBlockRadius write FBlockRadius;
    property SamplingDirRadius: Single read FSamplingDirRadius write FSamplingDirRadius;
    property DeltaAngle: Single read FDeltaAngle write FDeltaAngle;
    property FindFreePosition: Boolean read FFindFreePosition write FFindFreePosition;
    property UsePointFormation: Boolean read FUsePointFormation write FUsePointFormation;
    property UseLinesFormation: Boolean read FUseLinesFormation write FUseLinesFormation;
    property Shift: Single read FShift write FShift;
    property RowShift: Single read FRowShift write FRowShift;
    property MinGroupsDist: Single read FMinMovement write FMinMovement;
    property MaxGroupsDist: Single read FMaxGroupsDist write FMaxGroupsDist;
    property MaxGroupsAngle: Single read FMaxGroupsAngle write FMaxGroupsAngle;
    property UseReflect: Boolean read FUseReflect write FUseReflect;
    property StaticDir: Boolean read FStaticDir write FStaticDir;
  end;

  TXFormationLogicClassicDefence = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79E428
  end;

  TXFormationLogicClassicAttack = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79E6F0
  end;

  TXFormationLogicDeepDefence = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79E9BC
  end;

  TXFormationLogicDeepAttack = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79EB00
  end;

  TXFormationLogicRightFlankDefence = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79EC44
  end;

  TXFormationLogicRightFlankAttack = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79EE88
  end;

  TXFormationLogicLeftFlankDefence = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79F0D0
  end;

  TXFormationLogicLeftFlankAttack = class(TXFormationLogicBase) // @size $48
  public
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79F318
  end;

  TXFormationLogicLine = class(TXFormationLogicBase) // @size $48
  public
    procedure BuildInfantryGroupsInCenter(const Origin, Across: TAffineVector; Width: Single); // @addr $79F668
    procedure SortByDistance(const Across: TAffineVector); // @addr $79F564
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $79F734
  end;

  TXFormationLogicAntiCover = class(TXFormationLogicBase) // @size $60
  public
    FPlacementGroups: TXStretchGroupCollection; // @offset $48
    FMinRow: Integer; // @offset $4C
    FMaxRow: Integer; // @offset $50
    FMinColumn: Integer; // @offset $54
    FMaxColumn: Integer; // @offset $58
    FSearchLayer: Integer; // @offset $5C
    constructor Create; override; // @addr $79F8AC @slot $00
    destructor Destroy; override; // @addr $79F918
    procedure Process(Groups: TXStretchGroupCollection); override; // @addr $7A0548 @slot $04
    function IsGroupInSortedGroups(Group: TXGroup): Boolean; // @unbound
    function GetSortedGroups(Index: Integer): TXGroup; // @addr $79F8A0
    procedure SortGroupsByLastMovementTime; // @addr $79F948
    procedure PutGroup(Group: TXGroup); // @addr $79FD94
    function IsRightPosition(Position, Direction: TAffineVector; Group: TXGroup;
      var BlockingGroup: TXGroup): Boolean; // @addr $79F9FC @ida "bool __userpurge $name@<al>(TXFormationLogicAntiCover *Self@<eax>, TAffineVector *Position@<edx>, TAffineVector *Direction@<ecx>, TXGroup *Group@<^4>, TXGroup **BlockingGroup@<^0>);"
    function CalculateRightPos(Group, Other: TXGroup; Direction: TAffineVector;
      Depth: Integer): Boolean; // @addr $79FF4C @ida "bool __userpurge $name@<al>(TXFormationLogicAntiCover *Self@<eax>, TXGroup *Group@<edx>, TXGroup *Other@<ecx>, TAffineVector *Direction@<^4>, int Depth@<^0>);"
  published
    property xMin: Integer read FMinRow write FMinRow;
    property xMax: Integer read FMaxRow write FMaxRow;
    property yMin: Integer read FMinColumn write FMinColumn;
    property yMax: Integer read FMaxColumn write FMaxColumn;
    property Wave: Integer read FSearchLayer write FSearchLayer;
  end;

function StretchBrushGroupWidth(Group: TXGroup; ExtraColumns: Integer): Single; // @addr $791F04


function StretchBrushGroupHeight(Group: TXGroup): Single; // @addr $791F28
procedure StretchBrushReset(Group: TXGroup); // @addr $791DE8
function StretchBrushCanInc(Group: TXGroup): Boolean; // @addr $791EA4

implementation

uses XGameObjectsGrid, XMath, XPlayer, XProject, XPath, OSWVectorLists, SysUtils,
  XCastleCollection, XWallConstructor, OSWOpenGL, OSWXOpenGL, XWorld;

{ @routine $791DE8 StretchBrushReset }
procedure StretchBrushReset(Group: TXGroup);
begin
  if Group.GameObjectsGrid.FStaticGrid then Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width
  else
  begin
    if Group.GameObjectsGrid.RequestedFormation = gfWedge then Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width
    else if Group.GameObjectsGrid.RequestedFormation = gfChess then
      Group.FStretchBrushGroupCols := MinInteger(Group.GameObjectsGrid.MinimumColumns, 2 * Group.GetCountGameObjects)
    else Group.FStretchBrushGroupCols := MinInteger(Group.GameObjectsGrid.MinimumColumns, Group.GetCountGameObjects);
  end;
  if Group.FStretchBrushGroupCols <= 0 then Group.FStretchBrushGroupCols := 1;
  Group.FStretchBrushGroupTargetPosition := NullVector;
  Group.FStretchBrushGroupTargetAngle := 0;
  Group.FStretchBrushGroupTargetDirection := ZVector;
end;
{ @end $791DE8 }

{ @routine $791EA4 StretchBrushCanInc }
function StretchBrushCanInc(Group: TXGroup): Boolean;
begin
  if Group.GameObjectsGrid.RequestedFormation = gfWedge then
  begin
    Result := False;
    Exit;
  end;
  if Group.GameObjectsGrid.RequestedFormation = gfChess then
    Result := (Group.GameObjectsGrid.MaximumColumns > Group.FStretchBrushGroupCols)
      and (Group.FStretchBrushGroupCols < 2 * Group.GetCountGameObjects)
  else
    Result := (Group.GameObjectsGrid.MaximumColumns > Group.FStretchBrushGroupCols)
      and (Group.FStretchBrushGroupCols < Group.GetCountGameObjects);
end;
{ @end $791EA4 }

{ @routine $791F04 StretchBrushGroupWidth }
function StretchBrushGroupWidth(Group: TXGroup; ExtraColumns: Integer): Single;
begin
  Result := (Group.FStretchBrushGroupCols + ExtraColumns) * Group.MinX;
end;
{ @end $791F04 }

{ @routine $791F28 StretchBrushGroupHeight }
function StretchBrushGroupHeight(Group: TXGroup): Single;
begin
  Result := Group.GetStretchBrushRows * Group.MinY;
end;
{ @end $791F28 }

{ @routine $791F50 TXStretchGroupInfo_CopyFromGroup }
procedure TXStretchGroupInfo.CopyFromGroup;
var
  Row, Column: Integer;
begin
  Columns := Group.FStretchBrushGroupCols;
  Angle := Group.FStretchBrushGroupTargetAngle;
  GroupIndex := Group.FStretchBrushGroupIndex;
  Target := Group.FStretchBrushGroupTargetPosition;
  Direction := Group.FStretchBrushGroupTargetDirection;
  TrackMode := Group.FStretchBrushTrackMode;
  WallMode := Group.FStretchBrushGroupWallMode;
  Width := StretchBrushGroupWidth(Group, 0);
  Depth := StretchBrushGroupHeight(Group);
  Rows := Group.GameObjectsGrid.CalcRows(Columns);
  Across := VectorRotateAroundY(Direction, -Pi / 2);
  Position := Group.Position;
  if WallMode and TXProject(TXPlayer(Group.GetPlayer).FOwner.Project).RayTrace(
    nil, AffineVectorMake(Target[0], Target[1] + 100, Target[2]), Target, TObject(WallObject), WallHit) then
  begin
    HasWall := True;
    WallHeight := WallHit[1];
  end
  else
  begin
    HasWall := False;
    WallObject := nil;
  end;
  SetLength(Occupied, Group.GameObjectsGrid.Height, Group.GameObjectsGrid.Width);
  with Group.GameObjectsGrid do
    for Row := 0 to Height - 1 do
      for Column := 0 to Width - 1 do
        Occupied[Row, Column] := GetGameObject(Row, Column) <> nil;
end;
{ @end $791F50 }

{ @routine $79211C TXStretchGroupInfo_CopyToGroup }
procedure TXStretchGroupInfo.CopyToGroup;
begin
  Group.FStretchBrushGroupCols := Columns;
  Group.FStretchBrushGroupTargetAngle := Angle;
  Group.FStretchBrushGroupIndex := GroupIndex;
  Group.FStretchBrushGroupTargetPosition := Target;
  Group.FStretchBrushGroupTargetDirection := Direction;
  Group.FStretchBrushTrackMode := TrackMode;
  Group.FStretchBrushGroupWallMode := WallMode;
end;
{ @end $79211C }

{ @routine $792184 TXStretchGroupInfo_Create }
constructor TXStretchGroupInfo.Create;
begin
  inherited Create;
  Group := nil;
  Columns := 0;
  Angle := 0;
  GroupIndex := 0;
  Target := NullVector;
  Direction := NullVector;
  TrackMode := False;
  WallMode := False;
  Width := 0;
  Depth := 0;
  Rows := 0;
  Across := NullVector;
  Position := NullVector;
  WallObject := nil;
  WallHit := NullVector;
  HasWall := False;
  WallHeight := 0;
end;
{ @end $792184 }

{ @routine $792260 TXStretchGroupInfo_Destroy }
destructor TXStretchGroupInfo.Destroy;
begin
  Occupied := nil;
  inherited Destroy;
end;
{ @end $792260 }

{ @routine $792294 TXStretchGroupInfo_Assign }
procedure TXStretchGroupInfo.Assign(Source: TXStretchGroupInfo);
var
  WidthCount, Height, X, Y: Integer;
begin
  Group := Source.Group;
  Columns := Source.Columns;
  Angle := Source.Angle;
  GroupIndex := Source.GroupIndex;
  Target := Source.Target;
  Direction := Source.Direction;
  TrackMode := Source.TrackMode;
  WallMode := Source.WallMode;
  Width := Source.Width;
  Depth := Source.Depth;
  Rows := Source.Rows;
  Across := Source.Across;
  Position := Source.Position;
  WallObject := Source.WallObject;
  WallHit := Source.WallHit;
  HasWall := Source.HasWall;
  WallHeight := Source.WallHeight;
  Height := High(Source.Occupied) + 1;
  if Height > 0 then WidthCount := High(Source.Occupied[0]) + 1 else WidthCount := 0;
  SetLength(Occupied, Height, WidthCount);
  for Y := 0 to Height - 1 do
    for X := 0 to WidthCount - 1 do Occupied[Y, X] := False;
  Occupied := Source.Occupied;
end;
{ @end $792294 }

{ @routine $7923C4 TXStretchLogicBase_Create }
constructor TXStretchLogicBase.Create;
begin
  RowSpacing := 0.5;
  MinimumSpan := 5.5;
  MaximumSpan := 20;
  SetVector(Direction, 1, 0, 0);
  UseDirection := False;
  UseCollision := True;
end;
{ @end $7923C4 }

{ @routine $792420 TXStretchLogicBase_RayCastGameObjects }
class function TXStretchLogicBase.RayCastGameObjects: Boolean;
begin
  Result := True;
end;
{ @end $792420 }

{ @routine $792424 TXStretchLogicBase_Assign }
procedure TXStretchLogicBase.Assign(Source: TXStretchLogicBase);
begin
  RowSpacing := Source.RowSpacing;
  MinimumSpan := Source.MinimumSpan;
  MaximumSpan := Source.MaximumSpan;
  Direction := Source.Direction;
  UseDirection := Source.UseDirection;
  UseCollision := Source.UseCollision;
end;
{ @end $792424 }

{ @routine $792458 TXStretchLogicBase_DirToStretchAngle }
function TXStretchLogicBase.DirToStretchAngle(Direction: TAffineVector): Single;
var
  Cross, Axis: TAffineVector;
begin
  Axis := VectorScale(ZVector, -1);
  Result := OSWGeometry.RadToDeg(OSWGeometry.ArcCos(VectorAngleCosine(Axis, Direction)));
  Cross := VectorCrossProduct(Direction, Axis);
  if Cross[1] >= 0 then Result := 360 - Result;
end;
{ @end $792458 }

{ @routine $7924E0 TXStretchLogicBase_StretchAngleToDir }
function TXStretchLogicBase.StretchAngleToDir(Angle: Single): TAffineVector;
var
  Axis: TAffineVector;
begin
  Axis := VectorScale(ZVector, -1);
  RotateVectorAroundY(Axis, OSWGeometry.DegToRad(Angle));
  Result := Axis;
end;
{ @end $7924E0 }

{ @routine $79252C TXStretchBrush_Create }
constructor TXStretchBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FGroupInfos := TXStretchGroupInfoList.Create;
  FUnitPositionMaterial := nil;
  FGroupsComplete := False;
  FBorder := TOSWLineBase.Create(Self);
  FBorder.ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  FArrow := TXArrowBrush(AddNewChild(TXArrowBrush));
  FArrow.SetVisible(True);
  FArrowLength := 1;
  FArrowOffset := 0.05;
  FTargetArrow := TXArrowBrush(AddNewChild(TXArrowBrush));
  FTargetArrow.SetVisible(True);
  FTargetArrowLength := 1;
  FTargetArrowOffset := 0.05;
  FOnGroundHeight := nil;
  FDirection.SetAsVector(PointMake(0, 0, 1));
  FPosition.SetCoordinate(1, 0);
  ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
  SetDrawBorder(True);
  FFadeTime := 1;
  FFadeInTime := 1;
  FFadeOutRemaining := 0;
  FFadeInElapsed := 0;
  FFadeIn := False;
  FUseGrid := False;
end;
{ @end $79252C }

{ @routine $792690 TXStretchBrush_Destroy }
destructor TXStretchBrush.Destroy;
begin
  FGroupInfos.Free;
  FBorder.Free;
  inherited Destroy;
end;
{ @end $792690 }

{ @routine $7926CC TXStretchBrush_Blended }
function TXStretchBrush.Blended: Boolean;
begin
  Result := True;
end;
{ @end $7926CC }

{ @routine $7926D0 TXStretchBrush_RenderBrush }
procedure TXStretchBrush.RenderBrush(var RCI: TRenderContextInfo; Group: TXGroup;
  Position: TAffineVector; Angle, Width, Length, Alpha: Single);
const
  Columns = 10;
  Rows = 10;
var
  EnemyFound: Boolean;
  I: Integer;
  GetHeight: TXGetLineNodeEvent;
  Surface: TOSWMaterial;
  DefaultMaterial, Material: TOSWLibMaterial;
  HalfWidthVector, DepthVector, ArrowEnd, ArrowStart: TAffineVector;
  Left, Right, FarRight, FarLeft: TAffineVector;
  UnusedPoints: array[0..1] of TAffineVector;
  Color: TVector;
  UnusedHeight: Single;
  Column, Row: Integer;
begin
  if RCI.IgnoreMaterials or (FMaterialLibrary = nil) or not FGroupsComplete then Exit;
  if Assigned(FOnGroundHeight) then GetHeight := FOnGroundHeight
  else GetHeight := Self.DefaultGetLineNode;
  if FFadingOut then FArrow.FOpacity := FFadeOutRemaining / FFadeTime * Alpha
  else if FFadingIn then FArrow.FOpacity := FFadeInElapsed / FFadeInTime * Alpha
  else FArrow.FOpacity := Alpha;
  FArrow.FOverrideOpacity := True;
  FArrow.FOnGetHeight := GetHeight;

  DefaultMaterial := FMaterialLibrary.MaterialLibrary.LibMaterialByName(FDefaultMaterialName);
  HalfWidthVector := VectorScale(AngleToDirection(Angle + 90), Width / 2);
  DepthVector := VectorScale(AngleToDirection(Angle), Length);
  if (Group.FStretchMatIndex < FMaterialLibrary.GetCountMaterials) and
     (Group.FStretchMatIndex >= 0) then
    Material := FMaterialLibrary.MaterialLibrary.Materials.GetItems(Group.FStretchMatIndex)
  else Material := DefaultMaterial;
  if Material = nil then Exit;

  Surface := Material.Material;
  Surface.Apply(RCI);
  RCI.States.SetGLState(stBlend);
  RCI.States.SetGLState(stAlphaTest);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  RCI.States.SetGLColorMaterial($408, $1602);
  if Surface.LibMaterial <> nil then
    Color := Surface.LibMaterial.Material.FrontProperties.Diffuse.Channels
  else Color := Surface.FrontProperties.Diffuse.Channels;
  if FFadingOut then Color[3] := Color[3] * FFadeOutRemaining / FFadeTime * Alpha
  else if FFadingIn then Color[3] := Color[3] * FFadeInElapsed / FFadeInTime * Alpha
  else Color[3] := Color[3] * Alpha;
  glColor4fv(@Color);
  repeat
    for Column := 0 to Columns - 1 do
    begin
      Left := VectorSubtract(Position, HalfWidthVector);
      Left := VectorAdd(Left, VectorScale(HalfWidthVector, 2 * Column / Columns));
      Right := VectorAdd(Left, VectorScale(HalfWidthVector, 2 / Columns));
      GetHeight(Left[0], -Left[2], Left[1]);
      GetHeight(Right[0], -Right[2], Right[1]);
      glBegin(5);
      glNormal3fv(@YVector);
      xglTexCoord2f((Column + 1) / Columns, 0);
      glVertex3fv(@Right);
      xglTexCoord2f(Column / Columns, 0);
      glVertex3fv(@Left);
      for Row := 0 to Rows - 1 do
      begin
        FarRight := VectorAdd(Right, VectorScale(DepthVector, 1 / Rows));
        FarLeft := VectorAdd(Left, VectorScale(DepthVector, 1 / Rows));
        GetHeight(FarRight[0], -FarRight[2], FarRight[1]);
        GetHeight(FarLeft[0], -FarLeft[2], FarLeft[1]);
        xglTexCoord2f((Column + 1) / Columns, (Row + 1) / Rows);
        glVertex3fv(@FarRight);
        xglTexCoord2f(Column / Columns, (Row + 1) / Rows);
        glVertex3fv(@FarLeft);
        Left := FarLeft;
        Right := FarRight;
      end;
      glEnd;
    end;
  until not Surface.UnApply(RCI);

  if FDrawBorder then
  begin
    FBorder.SetupLineStyle(RCI);
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    Color := FBorder.LineColor.Channels;
    if FFadingOut then Color[3] := Color[3] * FFadeOutRemaining / FFadeTime * Alpha
    else if FFadingIn then Color[3] := Color[3] * FFadeInElapsed / FFadeInTime * Alpha
    else Color[3] := Color[3] * Alpha;
    glColor4fv(@Color);
    glBegin(3);
    Left := VectorSubtract(Position, HalfWidthVector);
    Left := VectorAdd(Left, VectorScale(HalfWidthVector, 2 * Column / Columns));
    GetHeight(Left[0], -Left[2], Left[1]);
    Right := Left;
    for Column := 0 to Columns - 1 do
    begin
      glVertex3fv(@Right);
      Right := VectorSubtract(Right, VectorScale(HalfWidthVector, 2 / Columns));
      GetHeight(Right[0], -Right[2], Right[1]);
    end;
    for Row := 0 to Rows - 1 do
    begin
      glVertex3fv(@Right);
      Right := VectorAdd(Right, VectorScale(DepthVector, 1 / Rows));
      GetHeight(Right[0], -Right[2], Right[1]);
    end;
    for Column := 0 to Columns - 1 do
    begin
      glVertex3fv(@Right);
      Right := VectorAdd(Right, VectorScale(HalfWidthVector, 2 / Columns));
      GetHeight(Right[0], -Right[2], Right[1]);
    end;
    for Row := 0 to Rows - 1 do
    begin
      glVertex3fv(@Right);
      Right := VectorSubtract(Right, VectorScale(DepthVector, 1 / Rows));
      GetHeight(Right[0], -Right[2], Right[1]);
    end;
    glVertex3fv(@Left);
    glEnd;
    FBorder.RestoreLineStyle(RCI);
  end;

  if FArrow.FVisible then
  begin
    if FFadingOut then FArrow.FOpacity := FFadeOutRemaining / FFadeTime * Alpha
    else if FFadingIn then FArrow.FOpacity := FFadeInElapsed / FFadeInTime * Alpha
    else FArrow.FOpacity := Alpha;
    FArrow.FOverrideOpacity := True;
    if (FArrowTestWidth <= 0) or (FArrowTestHeight <= 0) then
      FArrow.SetMaterialName(FMoveArrowMaterialName)
    else
    begin
      EnemyFound := False;
      Group.GetNearestObjectsInArea(Position[0], Position[2], FArrowTestWidth, FArrowTestHeight);
      for I := 0 to Group.CountNearestObjects - 1 do
        if Group.GetNearestObject(I) is TXGameObject then
          if (TXGameObject(Group.GetNearestObject(I)).FGroup <> nil) and
             TXPlayer(Group.GetPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(Group.GetNearestObject(I)).FOwnerPlayer)) then
          begin
            EnemyFound := True;
            Break;
          end;
      if EnemyFound then FArrow.SetMaterialName(FAttackArrowMaterialName)
      else FArrow.SetMaterialName(FMoveArrowMaterialName);
    end;
    ArrowStart := VectorScale(AngleToDirection(Angle + 180), FArrowOffset);
    ArrowEnd := VectorScale(AngleToDirection(Angle + 180), FArrowLength + FArrowOffset);
    FArrow.FStartPoint.AsAffineVector := VectorAdd(Position, ArrowStart);
    FArrow.FEndPoint.AsAffineVector := VectorAdd(Position, ArrowEnd);
    FArrow.BuildList(RCI);
  end;
end;
{ @end $7926D0 }

{ @routine $793204 TXStretchBrush_BuildList }
procedure TXStretchBrush.BuildList(var RCI: TRenderContextInfo);
var
  HalfWidthVector, DepthVector, Direction, Offset: TAffineVector;
  Left, Right, FarRight, FarLeft: TAffineVector;
  // The native frame has unused storage on both sides of the track position.
  UnreferencedBeforeTrackPosition: array[0..35] of Byte;
  TrackPosition: TAffineVector;
  UnreferencedAfterTrackPosition: array[0..11] of Byte;
  Color: TVector;
  GetHeight: TXGetLineNodeEvent;
  J, Column, Row: Integer;
  Surface: TOSWMaterial;
  DefaultMaterial, LibMaterial: TOSWLibMaterial;
  DrawArrow: Boolean;
  TrackAngle, TextureWidth, TextureHeight: Single;
  TrackCols, Columns, Rows, I, TrackIndex: Integer;
  Cell: TXCastleWallCell;
begin
  if RCI.IgnoreMaterials or (FMaterialLibrary = nil) or not FGroupsComplete then Exit;
  if Assigned(FOnGroundHeight) then GetHeight := FOnGroundHeight
  else GetHeight := DefaultGetLineNode;
  if not FTargetMode then
  begin
    if FFadingOut then FArrow.FOpacity := FFadeOutRemaining / FFadeTime
    else if FFadingIn then FArrow.FOpacity := FFadeInElapsed / FFadeInTime;
    FArrow.FOverrideOpacity := FFadingOut;
    FArrow.FOnGetHeight := GetHeight;
    DefaultMaterial := FMaterialLibrary.MaterialLibrary.LibMaterialByName(FDefaultMaterialName);
    for I := 0 to FGroupInfos.Count - 1 do
    begin
      HalfWidthVector := VectorScale(FGroupInfos.GetItems(I).Direction, FGroupInfos.GetItems(I).Width / 2);
      DepthVector := VectorScale(FGroupInfos.GetItems(I).Across, FGroupInfos.GetItems(I).Depth);
      if (FGroupInfos.GetItems(I).Group.FStretchMatIndex < FMaterialLibrary.GetCountMaterials) and
         (FGroupInfos.GetItems(I).Group.FStretchMatIndex >= 0) then
        LibMaterial := FMaterialLibrary.MaterialLibrary.Materials.GetItems(FGroupInfos.GetItems(I).Group.FStretchMatIndex)
      else LibMaterial := DefaultMaterial;
      if LibMaterial <> nil then
      begin
        Surface := LibMaterial.Material;
        Surface.Apply(RCI);
        Columns := FGroupInfos.GetItems(I).Columns;
        Rows := FGroupInfos.GetItems(I).Rows;
        if FFadingOut or FFadingIn then
        begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          RCI.States.SetGLColorMaterial($408, $1602);
          if Surface.LibMaterial <> nil then
            Color := Surface.LibMaterial.Material.FrontProperties.Diffuse.Channels
          else Color := Surface.FrontProperties.Diffuse.Channels;
          if FFadingOut then Color[3] := Color[3] * FFadeOutRemaining / FFadeTime
          else Color[3] := Color[3] * FFadeInElapsed / FFadeInTime;
          glColor4fv(@Color);
        end;
        repeat
          if FGroupInfos.GetItems(I).WallMode then
          begin
            for J := 0 to FGroupInfos.GetItems(I).Group.GetCountGameObjects - 1 do
            begin
              if FUsePlayerBounds then Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FTargetWallCell)
              else if TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FWantWallCell <> nil then
                Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FWantWallCell)
              else Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FActiveWallCell);
              if Cell <> nil then
              begin
                TrackPosition := Cell.Position;
                glBegin(5);
                glNormal3fv(@YVector);
                Left := VectorAdd(Cell.Position, VectorScale(Cell.Wall.GetWallDirection, Cell.Wall.CellLength * 0.5));
                Left := VectorSubtract(Left, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth * 0.5));
                Right := VectorSubtract(Left, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth));
                FarRight := VectorSubtract(Right, VectorScale(Cell.Wall.GetWallDirection, Cell.Wall.CellLength));
                FarLeft := VectorAdd(FarRight, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth));
                if FGroupInfos.GetItems(I).HasWall then
                begin
                  Left[1] := FGroupInfos.GetItems(I).WallHeight;
                  Right[1] := FGroupInfos.GetItems(I).WallHeight;
                  FarRight[1] := FGroupInfos.GetItems(I).WallHeight;
                  FarLeft[1] := FGroupInfos.GetItems(I).WallHeight;
                end
                else
                begin
                  GetHeight(Left[0], -Left[2], Left[1]);
                  GetHeight(Right[0], -Right[2], Right[1]);
                  GetHeight(FarRight[0], -FarRight[2], FarRight[1]);
                  GetHeight(FarLeft[0], -FarLeft[2], FarLeft[1]);
                end;
                xglTexCoord2f(0, 1);
                glVertex3fv(@Right);
                xglTexCoord2f(0, 0);
                glVertex3fv(@Left);
                xglTexCoord2f(1, 1);
                glVertex3fv(@FarRight);
                xglTexCoord2f(1, 0);
                glVertex3fv(@FarLeft);
                glEnd;
              end;
            end;
          end
          else
          begin
            if FUseGrid then glBegin(4);
            for Column := 0 to Columns - 1 do
            begin
              Left := VectorSubtract(FGroupInfos.GetItems(I).Target, HalfWidthVector);
              Left := VectorAdd(Left, VectorScale(HalfWidthVector, 2 * Column / Columns));
              Right := VectorAdd(Left, VectorScale(HalfWidthVector, 2 / Columns));
              if FGroupInfos.GetItems(I).HasWall then
              begin
                Left[1] := FGroupInfos.GetItems(I).WallHeight;
                Right[1] := FGroupInfos.GetItems(I).WallHeight;
              end
              else
              begin
                GetHeight(Left[0], -Left[2], Left[1]);
                GetHeight(Right[0], -Right[2], Right[1]);
              end;
              if not FUseGrid then glBegin(5);
              glNormal3fv(@YVector);
              if not FUseGrid then
              begin
                xglTexCoord2f((Column + 1) / Columns, 0);
                glVertex3fv(@Right);
                xglTexCoord2f(Column / Columns, 0);
                glVertex3fv(@Left);
              end;
              for Row := 0 to Rows - 1 do
              begin
                FarRight := VectorAdd(Right, VectorScale(DepthVector, 1 / Rows));
                FarLeft := VectorAdd(Left, VectorScale(DepthVector, 1 / Rows));
                if FGroupInfos.GetItems(I).HasWall then
                begin
                  FarRight[1] := FGroupInfos.GetItems(I).WallHeight;
                  FarLeft[1] := FGroupInfos.GetItems(I).WallHeight;
                end
                else
                begin
                  GetHeight(FarRight[0], -FarRight[2], FarRight[1]);
                  GetHeight(FarLeft[0], -FarLeft[2], FarLeft[1]);
                end;
                if not FUseGrid then
                begin
                  xglTexCoord2f((Column + 1) / Columns, (Row + 1) / Rows);
                  glVertex3fv(@FarRight);
                  xglTexCoord2f(Column / Columns, (Row + 1) / Rows);
                  glVertex3fv(@FarLeft);
                end
                else
                begin
                  if FGroupInfos.GetItems(I).Occupied[Row, Column] then
                  begin
                    xglTexCoord2f((Column + 1) / Columns, Row / Rows);
                    glVertex3fv(@Right);
                    xglTexCoord2f((Column + 1) / Columns, (Row + 1) / Rows);
                    glVertex3fv(@FarRight);
                    xglTexCoord2f(Column / Columns, Row / Rows);
                    glVertex3fv(@Left);
                    xglTexCoord2f(Column / Columns, (Row + 1) / Rows);
                    glVertex3fv(@FarLeft);
                    xglTexCoord2f((Column + 1) / Columns, (Row + 1) / Rows);
                    glVertex3fv(@FarRight);
                    xglTexCoord2f(Column / Columns, Row / Rows);
                    glVertex3fv(@Left);
                  end;
                end;
                Left := FarLeft;
                Right := FarRight;
              end;
              if not FUseGrid then glEnd;
            end;
            if FUseGrid then glEnd;
          end;
        until not Surface.UnApply(RCI);
        if FUnitPositionMaterial <> nil then
        begin
          FUnitPositionMaterial.Material.Apply(RCI);
          if FFadingOut or FFadingIn then
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
            RCI.States.SetGLColorMaterial($408, $1602);
            if FUnitPositionMaterial.Material.LibMaterial <> nil then
              Color := FUnitPositionMaterial.Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
            else Color := FUnitPositionMaterial.Material.FrontProperties.Diffuse.Channels;
            if FFadingOut then Color[3] := Color[3] * FFadeOutRemaining / FFadeTime
            else Color[3] := Color[3] * FFadeInElapsed / FFadeInTime;
            glColor4fv(@Color);
          end;
          repeat
            if FGroupInfos.GetItems(I).WallMode then
            begin
              for J := 0 to FGroupInfos.GetItems(I).Group.GetCountGameObjects - 1 do
              begin
                if FUsePlayerBounds then Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FTargetWallCell)
                else if TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FWantWallCell <> nil then
                  Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FWantWallCell)
                else Cell := TXCastleWallCell(TXGameObject(FGroupInfos.GetItems(I).Group.GetGameObject(J)).FMoveData.FActiveWallCell);
                if Cell <> nil then
                begin
                  TrackPosition := Cell.Position;
                  glBegin(5);
                  glNormal3fv(@YVector);
                  Left := VectorAdd(Cell.Position, VectorScale(Cell.Wall.GetWallDirection, Cell.Wall.CellLength * 0.5));
                  Left := VectorSubtract(Left, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth * 0.5));
                  Right := VectorSubtract(Left, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth));
                  FarRight := VectorSubtract(Right, VectorScale(Cell.Wall.GetWallDirection, Cell.Wall.CellLength));
                  FarLeft := VectorAdd(FarRight, VectorScale(Cell.Wall.GetWallFace, Cell.Wall.CellDepth));
                  if FGroupInfos.GetItems(I).HasWall then
                  begin
                    Left[1] := FGroupInfos.GetItems(I).WallHeight;
                    Right[1] := FGroupInfos.GetItems(I).WallHeight;
                    FarRight[1] := FGroupInfos.GetItems(I).WallHeight;
                    FarLeft[1] := FGroupInfos.GetItems(I).WallHeight;
                  end
                  else
                  begin
                    GetHeight(Left[0], -Left[2], Left[1]);
                    GetHeight(Right[0], -Right[2], Right[1]);
                    GetHeight(FarRight[0], -FarRight[2], FarRight[1]);
                    GetHeight(FarLeft[0], -FarLeft[2], FarLeft[1]);
                  end;
                  xglTexCoord2f(0, 1);
                  glVertex3fv(@Right);
                  xglTexCoord2f(0, 0);
                  glVertex3fv(@Left);
                  xglTexCoord2f(1, 1);
                  glVertex3fv(@FarRight);
                  xglTexCoord2f(1, 0);
                  glVertex3fv(@FarLeft);
                  glEnd;
                end;
              end;
            end
            else
            begin
              if FUseGrid then glBegin(4);
              for Column := 0 to Columns - 1 do
              begin
                Left := VectorSubtract(FGroupInfos.GetItems(I).Target, HalfWidthVector);
                Left := VectorAdd(Left, VectorScale(HalfWidthVector, 2 * Column / Columns));
                Right := VectorAdd(Left, VectorScale(HalfWidthVector, 2 / Columns));
                if FGroupInfos.GetItems(I).HasWall then
                begin
                  Left[1] := FGroupInfos.GetItems(I).WallHeight;
                  Right[1] := FGroupInfos.GetItems(I).WallHeight;
                end
                else
                begin
                  GetHeight(Left[0], -Left[2], Left[1]);
                  GetHeight(Right[0], -Right[2], Right[1]);
                end;
                if not FUseGrid then glBegin(5);
                glNormal3fv(@YVector);
                if not FUseGrid then
                begin
                  xglTexCoord2f(FGroupInfos.GetItems(I).Columns * ((Column + 1) / Columns), 0);
                  glVertex3fv(@Right);
                  xglTexCoord2f(FGroupInfos.GetItems(I).Columns * (Column / Columns), 0);
                  glVertex3fv(@Left);
                end;
                for Row := 0 to Rows - 1 do
                begin
                  FarRight := VectorAdd(Right, VectorScale(DepthVector, 1 / Rows));
                  FarLeft := VectorAdd(Left, VectorScale(DepthVector, 1 / Rows));
                  if FGroupInfos.GetItems(I).HasWall then
                  begin
                    FarRight[1] := FGroupInfos.GetItems(I).WallHeight;
                    FarLeft[1] := FGroupInfos.GetItems(I).WallHeight;
                  end
                  else
                  begin
                    GetHeight(FarRight[0], -FarRight[2], FarRight[1]);
                    GetHeight(FarLeft[0], -FarLeft[2], FarLeft[1]);
                  end;
                  if FGroupInfos.GetItems(I).Group.GameObjectsGrid.FStaticGrid then
                  begin
                    TextureWidth := 1;
                    TextureHeight := 1;
                  end
                  else
                  begin
                    TextureWidth := FGroupInfos.GetItems(I).Columns;
                    TextureHeight := FGroupInfos.GetItems(I).Rows;
                  end;
                  if not FUseGrid then
                  begin
                    xglTexCoord2f((Column + 1) / Columns * TextureWidth, (Row + 1) / Rows * TextureHeight);
                    glVertex3fv(@FarRight);
                    xglTexCoord2f(Column / Columns * TextureWidth, (Row + 1) / Rows * TextureHeight);
                    glVertex3fv(@FarLeft);
                  end
                  else
                  begin
                    if FGroupInfos.GetItems(I).Occupied[Row, Column] then
                    begin
                      xglTexCoord2f(1, 0);
                      glVertex3fv(@Right);
                      xglTexCoord2f(0, 0);
                      glVertex3fv(@Left);
                      xglTexCoord2f(1, 1);
                      glVertex3fv(@FarRight);
                      xglTexCoord2f(0, 1);
                      glVertex3fv(@FarLeft);
                      xglTexCoord2f(0, 0);
                      glVertex3fv(@Left);
                      xglTexCoord2f(1, 1);
                      glVertex3fv(@FarRight);
                    end;
                  end;
                  Left := FarLeft;
                  Right := FarRight;
                end;
                if not FUseGrid then glEnd;
              end;
              if FUseGrid then glEnd;
            end;
          until not FUnitPositionMaterial.Material.UnApply(RCI);
        end;
        if FAddMode and not FUseGrid then
        begin
          if FFadingOut then FArrow.FOpacity := FFadeOutRemaining / FFadeTime
          else if FFadingIn then FArrow.FOpacity := FFadeInElapsed / FFadeInTime;
          FArrow.FOverrideOpacity := FFadingOut or FFadingIn;
          FArrow.SetMaterialName(FMoveArrowMaterialName);
          if FGroupInfos.GetItems(I).HasWall then
          begin
            Left := FGroupInfos.GetItems(I).Group.TargetPosition;
            Left[1] := FGroupInfos.GetItems(I).WallHeight;
            Right := FGroupInfos.GetItems(I).Target;
            Right[1] := FGroupInfos.GetItems(I).WallHeight;
          end
          else
          begin
            Left := FGroupInfos.GetItems(I).Group.TargetPosition;
            Left[1] := 0;
            Right := FGroupInfos.GetItems(I).Target;
            Right[1] := 0;
          end;
          if VectorNorm(VectorSubtract(Left, Right)) > 0.02 then
            RenderBrush(RCI, FGroupInfos.GetItems(I).Group, FGroupInfos.GetItems(I).Group.TargetPosition, FGroupInfos.GetItems(I).Group.FAngle,
              FGroupInfos.GetItems(I).Group.MinX * FGroupInfos.GetItems(I).Group.GameObjectsGrid.Width, FGroupInfos.GetItems(I).Group.MinY * FGroupInfos.GetItems(I).Group.GameObjectsGrid.Height, 0.3);
          if FGroupInfos.GetItems(I).Group.GetTrackPositionsCount > 0 then
          begin
            for TrackIndex := 0 to FGroupInfos.GetItems(I).Group.GetTrackPositionsCount - 2 do
            begin
              FGroupInfos.GetItems(I).Group.GetTrackPositionByIndex(TrackIndex, TrackPosition);
              FGroupInfos.GetItems(I).Group.GetTrackAngleByIndex(TrackIndex, TrackAngle);
              FGroupInfos.GetItems(I).Group.GetTrackColsByIndex(TrackIndex, TrackCols);
              RenderBrush(RCI, FGroupInfos.GetItems(I).Group, TrackPosition, TrackAngle, FGroupInfos.GetItems(I).Group.MinX * TrackCols,
                FGroupInfos.GetItems(I).Group.MinY * FGroupInfos.GetItems(I).Group.GameObjectsGrid.CalcRows(TrackCols), (TrackIndex + 1) * 0.7 / FGroupInfos.GetItems(I).Group.GetTrackPositionsCount + 0.3);
            end;
            if FGroupInfos.GetItems(I).HasWall then
            begin
              FGroupInfos.GetItems(I).Group.GetTrackPositionByIndex(FGroupInfos.GetItems(I).Group.GetTrackPositionsCount - 1, Left);
              Left[1] := FGroupInfos.GetItems(I).WallHeight;
              Right := FGroupInfos.GetItems(I).Target;
              Right[1] := FGroupInfos.GetItems(I).WallHeight;
            end
            else
            begin
              FGroupInfos.GetItems(I).Group.GetTrackPositionByIndex(FGroupInfos.GetItems(I).Group.GetTrackPositionsCount - 1, Left);
              Left[1] := 0;
              Right := FGroupInfos.GetItems(I).Target;
              Right[1] := 0;
            end;
            if VectorNorm(VectorSubtract(Left, Right)) > 0.02 then
            begin
              TrackPosition := Left;
              FGroupInfos.GetItems(I).Group.GetTrackAngleByIndex(FGroupInfos.GetItems(I).Group.GetTrackPositionsCount - 1, TrackAngle);
              FGroupInfos.GetItems(I).Group.GetTrackColsByIndex(FGroupInfos.GetItems(I).Group.GetTrackPositionsCount - 1, TrackCols);
              RenderBrush(RCI, FGroupInfos.GetItems(I).Group, TrackPosition, TrackAngle, FGroupInfos.GetItems(I).Group.MinX * TrackCols,
                FGroupInfos.GetItems(I).Group.MinY * FGroupInfos.GetItems(I).Group.GameObjectsGrid.CalcRows(TrackCols), 1);
            end;
          end;
        end;
        if FDrawBorder and not FGroupInfos.GetItems(I).WallMode and not FUseGrid then
        begin
          FBorder.SetupLineStyle(RCI);
          if FFadingOut or FFadingIn then
          begin
            RCI.States.Enable(stBlend);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
            Color := FBorder.LineColor.Channels;
            if FFadingOut then Color[3] := Color[3] * FFadeOutRemaining / FFadeTime
            else Color[3] := Color[3] * FFadeInElapsed / FFadeInTime;
            glColor4fv(@Color);
          end;
          glBegin(3);
          Left := VectorSubtract(FGroupInfos.GetItems(I).Target, HalfWidthVector);
          Left := VectorAdd(Left, VectorScale(HalfWidthVector, 2 * Column / Columns));
          if FGroupInfos.GetItems(I).HasWall then Left[1] := FGroupInfos.GetItems(I).WallHeight
          else GetHeight(Left[0], -Left[2], Left[1]);
          Right := Left;
          for Column := 0 to Columns - 1 do
          begin
            glVertex3fv(@Right);
            Right := VectorSubtract(Right, VectorScale(HalfWidthVector, 2 / Columns));
            if FGroupInfos.GetItems(I).HasWall then Right[1] := FGroupInfos.GetItems(I).WallHeight
            else GetHeight(Right[0], -Right[2], Right[1]);
          end;
          for Row := 0 to Rows - 1 do
          begin
            glVertex3fv(@Right);
            Right := VectorAdd(Right, VectorScale(DepthVector, 1 / Rows));
            if FGroupInfos.GetItems(I).HasWall then Right[1] := FGroupInfos.GetItems(I).WallHeight
            else GetHeight(Right[0], -Right[2], Right[1]);
          end;
          for Column := 0 to Columns - 1 do
          begin
            glVertex3fv(@Right);
            Right := VectorAdd(Right, VectorScale(HalfWidthVector, 2 / Columns));
            if FGroupInfos.GetItems(I).HasWall then Right[1] := FGroupInfos.GetItems(I).WallHeight
            else GetHeight(Right[0], -Right[2], Right[1]);
          end;
          for Row := 0 to Rows - 1 do
          begin
            glVertex3fv(@Right);
            Right := VectorSubtract(Right, VectorScale(DepthVector, 1 / Rows));
            if FGroupInfos.GetItems(I).HasWall then Right[1] := FGroupInfos.GetItems(I).WallHeight
            else GetHeight(Right[0], -Right[2], Right[1]);
          end;
          glVertex3fv(@Left);
          glEnd;
          FBorder.RestoreLineStyle(RCI);
        end;
        if FArrow.FVisible and not FGroupInfos.GetItems(I).WallMode then
        begin
          if FFadingOut then FArrow.FOpacity := FFadeOutRemaining / FFadeTime
          else if FFadingIn then FArrow.FOpacity := FFadeInElapsed / FFadeInTime;
          FArrow.FOverrideOpacity := FFadingOut or FFadingIn;
          if (FArrowTestWidth <= 0) or (FArrowTestHeight <= 0) then
            FArrow.SetMaterialName(FMoveArrowMaterialName)
          else
          begin
            DrawArrow := False;
            FGroupInfos.GetItems(I).Group.GetNearestObjectsInArea(FGroupInfos.GetItems(I).Target[0],
              FGroupInfos.GetItems(I).Target[2], FArrowTestWidth, FArrowTestHeight);
            for J := 0 to FGroupInfos.GetItems(I).Group.CountNearestObjects - 1 do
              if FGroupInfos.GetItems(I).Group.GetNearestObject(J) is TXGameObject then
                if (TXGameObject(FGroupInfos.GetItems(I).Group.GetNearestObject(J)).FGroup <> nil) and
                   TXPlayer(FGroupInfos.GetItems(I).Group.GetPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(FGroupInfos.GetItems(I).Group.GetNearestObject(J)).FOwnerPlayer)) then
                begin
                  DrawArrow := True;
                  Break;
                end;
            if DrawArrow then FArrow.SetMaterialName(FAttackArrowMaterialName)
            else FArrow.SetMaterialName(FMoveArrowMaterialName);
          end;
          Offset := VectorScale(FGroupInfos.GetItems(I).Across, -FArrowOffset);
          Direction := VectorScale(FGroupInfos.GetItems(I).Across, -(FArrowLength + FArrowOffset));
          FArrow.FStartPoint.AsAffineVector := VectorAdd(FGroupInfos.GetItems(I).Target, Offset);
          FArrow.FEndPoint.AsAffineVector := VectorAdd(FGroupInfos.GetItems(I).Target, Direction);
          FArrow.FFixedHeight := FGroupInfos.GetItems(I).HasWall;
          FArrow.FDrawHeight := FGroupInfos.GetItems(I).WallHeight;
          FArrow.BuildList(RCI);
        end;
      end;
    end;
  end
  else
  begin
    FTargetArrow.FOnGetHeight := GetHeight;
    if FFadingOut then FTargetArrow.FOpacity := FFadeOutRemaining / FFadeTime
    else if FFadingIn then FTargetArrow.FOpacity := FFadeInElapsed / FFadeInTime;
    FTargetArrow.FOverrideOpacity := FFadingOut or FFadingIn;
    for I := 0 to FGroupInfos.Count - 1 do
    begin
      Direction := VectorDirection(FGroupInfos.GetItems(I).Position, FGroupInfos.GetItems(I).Target);
      DrawArrow := True;
      if FMinTargetAngle > 0 then
        for J := 0 to I - 1 do
          if RadToDeg(ArcCos(VectorAngleCosine(Direction,
            VectorDirection(FGroupInfos.GetItems(J).Position, FGroupInfos.GetItems(J).Target)))) < FMinTargetAngle then
          begin
            DrawArrow := False;
            Break;
          end;
      if DrawArrow then
      begin
        Offset := VectorScale(Direction, -FTargetArrowOffset);
        Direction := VectorScale(Direction, -(FTargetArrowLength + FTargetArrowOffset));
        FTargetArrow.FStartPoint.AsAffineVector := VectorAdd(FGroupInfos.GetItems(I).Target, Direction);
        FTargetArrow.FEndPoint.AsAffineVector := VectorAdd(FGroupInfos.GetItems(I).Target, Offset);
        FTargetArrow.BuildList(RCI);
      end;
    end;
  end;
end;
{ @end $793204 }

{ @routine $795CC0 TXStretchBrush_DefaultGetLineNode }
procedure TXStretchBrush.DefaultGetLineNode(const X, Y: Single; var Height: Single);
begin
  Height := 0;
end;
{ @end $795CC0 }

{ @routine $795CCC TXStretchBrush_Hide }
procedure TXStretchBrush.Hide(Immediate: Boolean);
begin
  if (not Immediate) and FVisible and (not FFadingOut) and (FFadeTime > 0) then
  begin
    FFadeOutRemaining := FFadeTime;
    FFadingOut := True;
  end
  else
  begin
    SetVisible(False);
    FFadingOut := False;
  end;
end;
{ @end $795CCC }

{ @routine $795D20 TXStretchBrush_Show }
procedure TXStretchBrush.Show;
begin
  SetVisible(True);
  FFadingOut := False;
  if FFadeIn and (FFadeInTime > 0) then
  begin
    FFadingIn := True;
    FFadeInElapsed := 0;
  end;
end;
{ @end $795D20 }

{ @routine $795D64 TXStretchBrush_SetFadeTime }
procedure TXStretchBrush.SetFadeTime(Value: Single);
begin
  FFadeTime := Value;
  if FFadeTime < 0 then FFadeTime := 0;
  if (FFadeTime <= 0) and FFadingOut then
  begin
    FFadingOut := False;
    SetVisible(False);
  end;
end;
{ @end $795D64 }

{ @routine $795DC0 TXStretchBrush_SetFadeInTime }
procedure TXStretchBrush.SetFadeInTime(Value: Single);
begin
  FFadeInTime := Value;
  if FFadeInTime < 0 then FFadeInTime := 0;
  if (FFadeInElapsed > FFadeInTime) and FFadingIn then
  begin
    FFadeInElapsed := 0;
    FFadingIn := False;
  end;
end;
{ @end $795DC0 }

{ @routine $795E18 TXStretchBrush_SetGroupsInfo }
procedure TXStretchBrush.SetGroupsInfo(Value: TXStretchGroupCollection);
begin
  if Assigned(Value) and Value.Completed then
  begin
    Value.CopyToTemporary;
    FGroupInfos.Assign(Value.Infos);
    FGroupsComplete := Value.Completed;
    FUsePlayerBounds := Value.FUsePlayerBounds;
  end
  else
  begin
    FGroupsComplete := False;
    FGroupInfos.Clean;
  end;
end;
{ @end $795E18 }

{ @routine $795E68 TXStretchBrush_SetDrawBorder }
procedure TXStretchBrush.SetDrawBorder(Value: Boolean);
begin
  if FDrawBorder <> Value then FDrawBorder := Value;
end;
{ @end $795E68 }

function TXStretchBrush.GetDrawArrow: Boolean;
begin
  Result := FArrow.Visible;
end;

{ @routine $795E78 TXStretchBrush_SetDrawArrow }
procedure TXStretchBrush.SetDrawArrow(const Value: Boolean);
begin
  FArrow.SetVisible(Value);
end;
{ @end $795E78 }

{ @routine $795E84 TXStretchBrush_SetMatLibrary }
procedure TXStretchBrush.SetMatLibrary(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibrary := Value;
  FArrow.SetMatLibrary(FMaterialLibrary);
  FTargetArrow.SetMatLibrary(FMaterialLibrary);
  if FMaterialLibrary <> nil then
    FUnitPositionMaterial := FMaterialLibrary.GetMaterialLib(FUnitPositionMaterialName)
  else FUnitPositionMaterial := nil;
end;
{ @end $795E84 }

{ @routine $795EDC TXStretchBrush_SetMatUnitPosName }
procedure TXStretchBrush.SetMatUnitPosName(const Value: AnsiString);
begin
  if not SameText(FUnitPositionMaterialName, Value) then
  begin
    FUnitPositionMaterialName := Value;
    if FMaterialLibrary <> nil then
      FUnitPositionMaterial := FMaterialLibrary.GetMaterialLib(FUnitPositionMaterialName)
    else FUnitPositionMaterial := nil;
  end;
end;
{ @end $795EDC }

{ @routine $795F2C TXStretchLogicLine_Create }
constructor TXStretchLogicLine.Create;
begin
  inherited Create;
  StartPoint := NullVector;
  EndPoint := NullVector;
  Angle := 0;
  MaxPlacementShift := 8;
end;
{ @end $795F2C }

{ @routine $795F9C TXStretchLogicLine_SortByDistance }
procedure TXStretchLogicLine.SortByDistance(MatchPriority: Boolean);
var
  I, J: Integer;
  Group: TXGroup;
  Projection: TAffineVector;
begin
  CurrentGroups.Completed := False;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Projection := ProjectPointOnLine(Group.Position, StartPoint, LineDirection);
    Group.FTagFloat := VectorDotProduct(VectorSubtract(Projection, StartPoint), LineDirection);
  end;
  for I := 0 to CurrentGroups.GetGroupsCount - 2 do
    for J := I + 1 to CurrentGroups.GetGroupsCount - 1 do
      if not MatchPriority or
        (CurrentGroups.GetGroupByIndex(I).FPriority = CurrentGroups.GetGroupByIndex(J).FPriority) then
        if CurrentGroups.GetGroupByIndex(I).FTagFloat > CurrentGroups.GetGroupByIndex(J).FTagFloat then
          CurrentGroups.Exchange(I, J);
end;
{ @end $795F9C }

procedure TXStretchLogicLine.SortByFormation;
begin
end;

{ @routine $7960AC TXStretchLogicLine_MovePosition }
function TXStretchLogicLine.MovePosition(Index: Integer; var StartsRow: Boolean): Boolean;
var
  Width, Depth: Single;
  I: Integer;
  Position, Original, NextRow: TAffineVector;
  Shift: Single;
  Group, PreviousGroup: TXGroup;
  TraceResult: TXCollisionTestState;
begin
  Result := False;
  StartsRow := False;
  if Index > 0 then
  begin
    Group := CurrentGroups.GetGroupByIndex(Index - 1);
    Width := StretchBrushGroupWidth(Group, 0) / 2 + RowSpacing;
    Position := VectorAdd(Group.FStretchBrushGroupTargetPosition, VectorScale(LineDirection, Width));
  end
  else Position := StartPoint;
  Group := CurrentGroups.GetGroupByIndex(Index);
  Width := StretchBrushGroupWidth(Group, 0);
  Position := VectorAdd(Position, VectorScale(LineDirection, Width / 2));
  Original := Position;
  TraceResult := TestCollisionLine(Group, Position, LineDirection, 0.001, Position);
  Shift := VectorDistance2D(Position, Original);
  if (TraceResult = ctsEndWorld) and
    (VectorDotProduct(LineDirection, VectorSubtract(Position, StartPoint)) < 0.000001) then Exit;
  if (TraceResult = ctsEndWorld) or (Shift > MaxPlacementShift) then
    if Index > 0 then
    begin
      StartsRow := True;
      NextRow := StartPoint;
      if Index > 0 then
        for I := 0 to Index - 1 do
        begin
          PreviousGroup := CurrentGroups.GetGroupByIndex(I);
          Depth := StretchBrushGroupHeight(PreviousGroup) + RowSpacing;
          Position := VectorAdd(PreviousGroup.FStretchBrushGroupTargetPosition, VectorScale(Across, Depth));
          if VectorDotProduct(Across, VectorSubtract(Position, NextRow)) > 0 then NextRow := Position;
        end;
      Position := ProjectPointOnLine(NextRow, StartPoint, Across);
      Position := VectorAdd(Position, VectorScale(LineDirection, Width / 2));
      Original := Position;
      TraceResult := TestCollisionLine(Group, Position, LineDirection, 0.001, Position);
      Shift := VectorDistance2D(Position, Original);
      if (TraceResult = ctsEndWorld) or (Shift > MaxPlacementShift) then Exit;
    end;
  Group.FStretchBrushGroupTargetPosition := Position;
  Result := True;
end;
{ @end $7960AC }

{ @routine $7963D4 TXStretchLogicLine_Process }
procedure TXStretchLogicLine.Process(Groups: TXStretchGroupCollection);
var
  Last, RowStart, I: Integer;
  PriorFit, Fit: TStretchResult;
  StartsRow, Moved: Boolean;
  Forward, Rotation, Back, Target: TAffineVector;
  Group: TXGroup;
begin
  for I := 0 to Groups.GetGroupsCount - 1 do
    Groups.GetGroupByIndex(I).FPositionChanged := True;
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  PlacementDepth := 0;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if Group.GetCountGameObjects <= 0 then CurrentGroups.DeleteGroup(I);
  end;

  Last := CurrentGroups.GetGroupsCount - 1;
  if Last < 0 then Exit;
  LineDirection := VectorSubtract(EndPoint, StartPoint);
  LineDirection[1] := 0;
  LineLength := VectorLength(LineDirection);
  if LineLength < 0.000001 then
  begin
    SetVector(LineDirection, 0, 0, 1);
    LineLength := 1;
  end
  else ScaleVector(LineDirection, 1 / LineLength);
  Across := VectorRotateAroundY(LineDirection, -Pi / 2);
  SetVector(Forward, 0, 0, 1);
  Angle := RadToDeg(ArcCos(VectorAngleCosine(Forward, Across)));
  Rotation := VectorCrossProduct(Across, Forward);
  if Rotation[1] >= 0 then Angle := 360 - Angle;
  if (FFormationOwner = nil) or (FFormationOwner is TXFormationLogicPoint) then SortByDistance(False)
  else SortByDistance(True);

  RowStart := 0;
  for I := 0 to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    StretchBrushReset(Group);
    Group.FStretchBrushGroupTargetDirection := LineDirection;
    Moved := MovePosition(I, StartsRow);
    if not Moved then Exit;
    if StartsRow then
    begin
      if I - 1 < RowStart then Exit;
      PriorFit := srOk;
      repeat
        Fit := DoStretching(RowStart, I - 1, RowStart);
        if Fit = srOkFinished then Break;
        if Fit = srOutStretch then
        begin
          if PriorFit = srOutWorld then Exit;
          Break;
        end;
        PriorFit := Fit;
      until False;
      DoAlignStretchLine(RowStart, I - 1);
      RowStart := I;
    end;
  end;

  PriorFit := srOk;
  repeat
    Fit := DoStretching(RowStart, Last, RowStart);
    if Fit = srOkFinished then Break;
    if Fit = srOutStretch then
    begin
      if PriorFit = srOutWorld then Exit;
      Break;
    end;
    PriorFit := Fit;
  until False;
  DoAlignStretchLine(RowStart, Last);

  Back := StartPoint;
  for I := 0 to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Group.FStretchBrushGroupTargetAngle := Angle;
    Target := VectorAdd(Group.FStretchBrushGroupTargetPosition, VectorScale(Across, StretchBrushGroupHeight(Group) + RowSpacing));
    if VectorDotProduct(Across, VectorSubtract(Target, Back)) > 0 then Back := Target;
  end;
  Target := ProjectPointOnLine(Back, StartPoint, Across);
  Target := VectorSubtract(Target, StartPoint);
  PlacementDepth := VectorNorm(Target);
  if PlacementDepth > 0.000001 then PlacementDepth := Sqrt(PlacementDepth);
  for I := 0 to Groups.GetGroupsCount - 1 do
    Groups.GetGroupByIndex(I).FStretchBrushTrackMode := Groups.AdditiveMode;
  CurrentGroups.Completed := True;
end;
{ @end $7963D4 }

{ @routine $7967F4 TXStretchLogicLine_DoAlignStretchLine }
procedure TXStretchLogicLine.DoAlignStretchLine(First, Last: Integer);
var
  Group: TXGroup;
  Index, Limit: Integer;
  Point, Stop: TAffineVector;
  Width, Span, Remaining: Single;
  HasSpace: Boolean;
  HalfWidths: Single;
  I: Integer;
  Candidate: TXGroup;
begin
  for Index := First to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(Index);
    if VectorDotProduct(VectorSubtract(EndPoint, StartPoint),
      VectorSubtract(EndPoint, Group.FStretchBrushGroupTargetPosition)) >= 0 then
    begin
      HasSpace := True;
      for Limit := Index + 1 to Last do
      begin
        Candidate := CurrentGroups.GetGroupByIndex(Limit);
        if CollisionLine(Group, Group.FStretchBrushGroupTargetPosition,
          Candidate.FStretchBrushGroupTargetPosition, LineDirection, Stop) then
        begin
          HasSpace := False;
          Break;
        end;
      end;
      if HasSpace then
      begin
        Stop := ProjectPointOnLine(Group.FStretchBrushGroupTargetPosition, StartPoint, LineDirection);
        Stop := VectorSubtract(Group.FStretchBrushGroupTargetPosition, Stop);
        CollisionLine(Group, Group.FStretchBrushGroupTargetPosition,
          VectorAdd(EndPoint, Stop), LineDirection, Stop);
        Limit := Last;
      end
      else Limit := Limit - 1;

      Width := 0;
      for I := Index to Limit do
      begin
        Candidate := CurrentGroups.GetGroupByIndex(I);
        Width := StretchBrushGroupWidth(Candidate, 0) + Width;
      end;
      Width := (Limit - Index) * RowSpacing + Width;
      Span := VectorLength(VectorSubtract(Stop, Group.FStretchBrushGroupTargetPosition));
      Remaining := Span - Width;
      if Remaining > 0 then
      begin
        HasSpace := True;
        while HasSpace do
        begin
          HasSpace := False;
          for I := Index to Limit do
          begin
            Candidate := CurrentGroups.GetGroupByIndex(I);
            if (0.000001 + Remaining >= Candidate.MinX) and StretchBrushCanInc(Candidate) then
            begin
              Inc(Candidate.FStretchBrushGroupCols);
              HasSpace := True;
              Remaining := Remaining - Candidate.MinX;
            end;
          end;
        end;
        if Limit > Index then
        begin
          Remaining := Remaining / (Limit - Index) + RowSpacing;
          HalfWidths := StretchBrushGroupWidth(Group, 0) / 2 + StretchBrushGroupWidth(CurrentGroups.GetGroupByIndex(Index + 1), 0) / 2;
          Point := VectorAdd(Group.FStretchBrushGroupTargetPosition,
            VectorScale(LineDirection, HalfWidths + Remaining));
          for I := Index + 1 to Limit do
          begin
            Candidate := CurrentGroups.GetGroupByIndex(I);
            Candidate.FStretchBrushGroupTargetPosition := Point;
            if I < Last then
              HalfWidths := StretchBrushGroupWidth(Candidate, 0) / 2 + StretchBrushGroupWidth(CurrentGroups.GetGroupByIndex(I + 1), 0) / 2;
            Point := VectorAdd(Point, VectorScale(LineDirection, HalfWidths + Remaining));
          end;
        end;
      end;
    end;
  end;
end;
{ @end $7967F4 }

{ @routine $796BD8 TXStretchLogicLine_DoStretching }
function TXStretchLogicLine.DoStretching(First, Last, Index: Integer): TStretchResult;
var
  Width: Single;
  Widened: Boolean;
  Original, Target, Traced: TAffineVector;
  Group: TXGroup;
begin
  Result := srOkFinished;
  if Index <= Last then
  begin
    if Index > First then
    begin
      Group := CurrentGroups.GetGroupByIndex(Index - 1);
      Width := StretchBrushGroupWidth(Group, 0) / 2 + RowSpacing;
      Target := VectorAdd(Group.FStretchBrushGroupTargetPosition, VectorScale(LineDirection, Width));
      Width := StretchBrushGroupWidth(CurrentGroups.GetGroupByIndex(Index), 0) / 2;
      Target := VectorAdd(Target, VectorScale(LineDirection, Width));
    end
    else Target := CurrentGroups.GetGroupByIndex(Index).FStretchBrushGroupTargetPosition;

    Group := CurrentGroups.GetGroupByIndex(Index);
    Width := StretchBrushGroupWidth(Group, 0);
    TestCollisionLine(Group, Target, LineDirection, 0.001, Target);
    if VectorDotProduct(LineDirection,
      VectorSubtract(VectorAdd(Target, VectorScale(LineDirection, Width / 2)), EndPoint)) > 0 then
    begin
      Result := srOutStretch;
      Exit;
    end;

    Original := Group.FStretchBrushGroupTargetPosition;
    Widened := StretchBrushCanInc(Group);
    if Widened then
    begin
      Width := StretchBrushGroupWidth(Group, 1);
      Target := VectorAdd(Target, VectorScale(LineDirection, Group.MinX / 2));
      if TestCollisionLine(Group, Target, LineDirection, 0.001, Traced) <> ctsNone then
      begin
        if Index > First then Target := Traced
        else Widened := False;
      end
      else Widened := True;
      if VectorDotProduct(LineDirection,
        VectorSubtract(VectorAdd(Traced, VectorScale(LineDirection, Width / 2)), EndPoint)) > 0 then
      begin
        Result := srOutStretch;
        Exit;
      end;
      if Widened then Inc(Group.FStretchBrushGroupCols);
    end;

    Group.FStretchBrushGroupTargetPosition := Target;
    Result := DoStretching(First, Last, Index + 1);
    if Result <> srOk then
      if Result = srOkFinished then
      begin
        if StretchBrushCanInc(Group) then
          if Index = First then
          begin
            if Widened then
            begin
              Result := srOk;
              Exit;
            end;
          end
          else
          begin
            Result := srOk;
            Exit;
          end;
      end
      else if Result = srOutStretch then
      begin
        if Widened then Dec(Group.FStretchBrushGroupCols);
        Group.FStretchBrushGroupTargetPosition := Original;
      end
      else Group.FStretchBrushGroupTargetPosition := Target;
  end;
end;
{ @end $796BD8 }

{ @routine $796FE4 TXStretchLogicLine_CollisionLine }
function TXStretchLogicLine.CollisionLine(Group: TXGroup; const Start, Finish, Axis: TAffineVector;
  var Previous: TAffineVector): Boolean;
var
  Distance: Single;
  TraceStart, TraceDirection, Hit: TAffineVector;

  // @nested $796F18 Restrict
  procedure Restrict; // @addr $796F18
  begin
    if CurrentGroups.FStretchBrushRestrictMode then
    begin
      if Previous[0] < CurrentGroups.RestrictMin[0] then Previous[0] := CurrentGroups.RestrictMin[0];
      if Previous[2] < CurrentGroups.RestrictMin[2] then Previous[2] := CurrentGroups.RestrictMin[2];
      if Previous[0] > CurrentGroups.RestrictMax[0] then Previous[0] := CurrentGroups.RestrictMax[0];
      if Previous[2] > CurrentGroups.RestrictMax[2] then Previous[2] := CurrentGroups.RestrictMax[2];
    end;
  end;

begin
  Distance := VectorNorm(VectorSubtract(Finish, Start));
  if Distance > 0.00001 then Distance := Sqrt(Distance)
  else
  begin
    Result := False;
    Previous := Start;
    Exit;
  end;
  TraceStart := Start;
  TraceDirection := Axis;
  Result := Group.FCollisionInterface.TestLineSoft(TraceStart, TraceDirection, Distance, Previous, Hit) <> ctsNone;
  if not Result then Previous := VectorAdd(Start, VectorScale(Axis, Distance));
  Restrict;
end;
{ @end $796FE4 }

{ @routine $7970D8 TXStretchLogicLine_TestCollisionLine }
function TXStretchLogicLine.TestCollisionLine(Group: TXGroup; Start, Axis: TAffineVector; Distance: Single;
  var Position: TAffineVector): TXCollisionTestState;
var
  Previous, Hit, Current: TAffineVector;
  Status: TXCollisionTestState;
begin
  Position := Start;
  Current := Start;
  Result := ctsNone;
  repeat
    Status := Group.FCollisionInterface.TestLineSoft(Current, Axis, Distance, Previous, Hit);
    if Status = ctsEndWorld then
    begin
      Position := Previous;
      Result := ctsEndWorld;
      Break;
    end;
    if Status = ctsCollided then
    begin
      Result := ctsCollided;
      Current := VectorAdd(Hit, VectorScale(Axis, 0.005));
    end
    else Position := Current;
  until Status = ctsNone;
  if CurrentGroups.FStretchBrushRestrictMode then
  begin
    if Position[0] < CurrentGroups.RestrictMin[0] then
    begin
      Position[0] := CurrentGroups.RestrictMin[0];
      Result := ctsEndWorld;
    end;
    if Position[2] < CurrentGroups.RestrictMin[2] then
    begin
      Position[2] := CurrentGroups.RestrictMin[2];
      Result := ctsEndWorld;
    end;
    if Position[0] > CurrentGroups.RestrictMax[0] then
    begin
      Position[0] := CurrentGroups.RestrictMax[0];
      Result := ctsEndWorld;
    end;
    if Position[2] > CurrentGroups.RestrictMax[2] then
    begin
      Position[2] := CurrentGroups.RestrictMax[2];
      Result := ctsEndWorld;
    end;
  end;
end;
{ @end $7970D8 }

{ @routine $797218 TXFormationLogicPoint_SetDirection }
procedure TXFormationLogicPoint.SetDirection;
var
  AverageAngle, HeadingAngle, WorldWidth, WorldHeight, Radius, Distance: Single;
  AverageHeading, Cross, Center, Axis, Offset, Previous: TAffineVector;
  Cell: TPathPoint;
  Width, Height, Count, StartRow, StartColumn: Integer;
  Group: TXGroup;
  I: Integer;
  Path: TXPath;
begin
  Width := TXWorld(Collision.World).Width;
  Height := TXWorld(Collision.World).Height;
  WorldWidth := Width / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  WorldHeight := Height / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  if not IsInRangeF(Position[0], -WorldWidth / 2, WorldWidth / 2) then Exit;
  if not IsInRangeF(Position[2], -WorldHeight / 2, WorldHeight / 2) then Exit;
  StartRow := OSWGeometry.Floor(2 * Position[2]) + Height div 2;
  StartColumn := OSWGeometry.Floor(2 * Position[0]) + Width div 2;

  SetVector(Center, NullVector);
  SetVector(AverageHeading, NullVector);
  AverageAngle := 0;
  Count := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    StretchBrushReset(Group);
    Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
    HeadingAngle := RadToDeg(ArcCos(VectorAngleCosine(ZVector, Group.TargetDirection)));
    Cross := VectorCrossProduct(Group.TargetDirection, ZVector);
    if Cross[1] >= 0 then HeadingAngle := 360 - HeadingAngle;
    AverageAngle := AverageAngle + HeadingAngle;
    Group.FStretchBrushGroupTargetPosition := Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
    AddVector(Center, Group.FStretchBrushGroupTargetPosition);
    AddVector(AverageHeading, Group.TargetDirection);
    Inc(Count);
  end;
  AverageAngle := AverageAngle / Count;
  NormalizeAngle(AverageAngle);
  if VectorLength(AverageHeading) > 0.000001 then NormalizeVector(AverageHeading)
  else AverageHeading := XVector;
  ScaleVector(Center, 1 / Count);
  Offset := VectorSubtract(Position, Center);
  Offset[1] := 0;
  if VectorLength(Offset) < 0.000001 then Offset := XVector;
  Axis := VectorNormalize(VectorSubtract(Position, Center));
  Radius := GetGroupsRadius(Center, Offset, CurrentGroups);
  if not GetUncollidedPositionInRadius(Position) then
  begin
    Direction := VectorNormalize(Offset);
    Exit;
  end;
  if not GetUncollidedPositionInRadius(Center) then
  begin
    Direction := VectorNormalize(Offset);
    Exit;
  end;

  if CollisionLine(Collision, Center, Position, Axis, Previous) then
  begin
    Cell.X := OSWGeometry.Floor(2 * Center[0]) + Width div 2;
    Cell.Y := OSWGeometry.Floor(2 * Center[2]) + Height div 2;
    Collision.Path.FStartPoint := Cell;
    Cell.X := OSWGeometry.Floor(2 * Position[0]) + Width div 2;
    Cell.Y := OSWGeometry.Floor(2 * Position[2]) + Height div 2;
    Collision.Path.FEndPoint := Cell;
    if Collision.TestMaskWithWorld(Collision.Path.FStartPoint.X,
        Collision.Path.FStartPoint.Y) and
      Collision.TestMaskWithWorld(Collision.Path.FEndPoint.X,
        Collision.Path.FEndPoint.Y) then
    begin
      if Collision.Path.GetPath then
      begin
        Path := Collision.Path;
        MakeVector(Axis, Path.FWorldPoints[Path.FCount - 1].X, 0,
          Path.FWorldPoints[Path.FCount - 1].Y);
        MakeVector(Previous, Path.FWorldPoints[Path.FCount - 2].X, 0,
          Path.FWorldPoints[Path.FCount - 2].Y);
        Offset := VectorSubtract(Axis, Previous);
      end
      else
      begin
        if VectorLength(Offset) > 0.000001 then Direction := VectorNormalize(Offset)
        else Direction := XVector;
        Exit;
      end;
    end
    else
    begin
      if VectorLength(Offset) > 0.000001 then Direction := VectorNormalize(Offset)
      else Direction := XVector;
      Exit;
    end;
  end;

  if VectorLength(Offset) < 0.00001 then
  begin
    Direction := XVector;
    Exit;
  end;
  Distance := VectorLength(VectorSubtract(Position, Center));
  NormalizeVector(Offset);
  HeadingAngle := RadToDeg(ArcCos(VectorAngleCosine(ZVector, Offset)));
  Cross := VectorCrossProduct(Offset, ZVector);
  if Cross[1] >= 0 then HeadingAngle := 360 - HeadingAngle;
  FReverseDirection := Abs(NormalizeDegAngle(AverageAngle - HeadingAngle)) > 90;
  if Distance > Radius then Direction := Offset
  else
  begin
    Direction := AverageHeading;
    if FReverseDirection then ScaleVector(Direction, -1);
    Direction := VectorCombine(Offset, Direction, Distance / Radius, 1 - Distance / Radius);
    NormalizeVector(Direction);
  end;
end;
{ @end $797218 }

{ @routine $797998 TXFormationLogicPoint_Create }
constructor TXFormationLogicPoint.Create;
begin
  inherited Create;
  MinGroupDistance := 0;
  MaxGroupDistance := 3;
  MaxDirectionSpread := 10;
end;
{ @end $797998 }

{ @routine $797B6C TXFormationLogicPoint_NeedModification }
function TXFormationLogicPoint.NeedModification: Boolean;
var
  GapTooWide, AngleTooWide: Boolean;
  Group: TXGroup;
  I, NearestIndex: Integer;
  Distance, Cosine, MinCosine: Single;
  Remaining, Placed: TPersistentObjectList;

  // @nested $7979E0 FindMinDist
  function FindMinDist(Groups: TPersistentObjectList; Group: TXGroup; var Distance: Single): Integer; // @addr $7979E0
  var
    I: Integer;
    CandidateDistance: Single;
  begin
    Result := -1;
    Distance := -1;
    for I := 0 to Groups.Count - 1 do
    begin
      CandidateDistance := Group.GetDistanceTarget(TXGroup(Groups.List^[I]));
      if Distance < 0 then
      begin
        Distance := CandidateDistance;
        Result := I;
      end
      else if CandidateDistance < Distance then
      begin
        Distance := CandidateDistance;
        Result := I;
      end;
    end;
  end;

  // @nested $797A5C FindMinDistBetweenList
  function FindMinDistBetweenList(Placed, Remaining: TPersistentObjectList; var Distance: Single): Integer; // @addr $797A5C
  var
    I: Integer;
    CandidateDistance: Single;
  begin
    Result := -1;
    Distance := -1;
    for I := 0 to Remaining.Count - 1 do
    begin
      FindMinDist(Placed, TXGroup(Remaining.List^[I]), CandidateDistance);
      if Distance < 0 then
      begin
        Distance := CandidateDistance;
        Result := I;
      end
      else if CandidateDistance < Distance then
      begin
        Distance := CandidateDistance;
        Result := I;
      end;
    end;
  end;

  // @nested $797AD8 FindMinCos
  procedure FindMinCos(Index: Integer; var Cosine: Single); // @addr $797AD8
  var
    I: Integer;
    DotProduct: Single;
  begin
    Cosine := 360;
    for I := 0 to CurrentGroups.GetGroupsCount - 1 do
      if I <> Index then
      begin
        DotProduct := VectorDotProduct(CurrentGroups.GetGroupByIndex(Index).TargetDirection,
          CurrentGroups.GetGroupByIndex(I).TargetDirection);
        if DotProduct < Cosine then
        begin
          Cosine := DotProduct;
          if Cosine < MinCosine then Break;
        end;
      end;
  end;

begin
  AngleTooWide := False;
  GapTooWide := False;
  MinCosine := Cos(OSWGeometry.DegToRad(MaxDirectionSpread));
  Placed := TPersistentObjectList.Create;
  Remaining := TPersistentObjectList.Create;
  if CurrentGroups.GetGroupsCount > 1 then
  begin
    for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    begin
      FindMinCos(I, Cosine);
      if Cosine < MinCosine then
      begin
        AngleTooWide := True;
        Break;
      end;
    end;
    if not AngleTooWide then
    begin
      for I := 0 to CurrentGroups.GetGroupsCount - 1 do
        Remaining.Add(CurrentGroups.GetGroupByIndex(I));
      Group := TXGroup(Remaining.List^[0]);
      Remaining.Delete(0);
      Placed.Add(Group);
      while Remaining.Count > 0 do
      begin
        NearestIndex := FindMinDistBetweenList(Placed, Remaining, Distance);
        if (Distance > MaxGroupDistance) or (Distance <= MinGroupDistance) then
        begin
          GapTooWide := True;
          Break;
        end
        else
        begin
          Group := TXGroup(Remaining.List^[NearestIndex]);
          Remaining.Delete(NearestIndex);
          Placed.Add(Group);
        end;
      end;
    end;
  end;
  Placed.Free;
  Remaining.Free;
  Result := (GapTooWide <> False) or (AngleTooWide <> False);
end;
{ @end $797B6C }

{ @routine $797CC4 TXFormationLogicPoint_Process }
procedure TXFormationLogicPoint.Process(Groups: TXStretchGroupCollection);
var
  Group: TXGroup;
  Layer, FoundRow, FoundColumn, Row, Column, GridWidth, GridHeight: Integer;
  DirtyMinRow, DirtyMinColumn, DirtyMaxRow, DirtyMaxColumn: Integer;
  TargetCenter, FrontCenter, Offset, Axis, TravelDirection, Previous, Cross: TAffineVector;
  UnreferencedPlacementLocals: array[0..35] of Byte;
  Heading, AverageHeading, MovementHeading, ReferenceAxis, HitPoint: TAffineVector;
  DestinationAngle, HeadingAngle, GroupAngle, Radius, OffsetAngle,
    CellStep, Width, Depth, Distance: Single;
  Footprint: TQuad;
  Cell: TPathPoint;
  Reverse, UseFallbackDirection: Boolean;
  I, CellScale, WorldWidth, WorldHeight: Integer;
  Waypoints: TAffineVectorList;
  StartCenter: TAffineVector;
begin
  for I := 0 to Groups.GetGroupsCount - 1 do
  begin
    Groups.GetGroupByIndex(I).FPositionChanged := True;
    Groups.GetGroupByIndex(I).FStretchBrushTrackMode := Groups.AdditiveMode;
    Groups.GetGroupByIndex(I).FStretchBrushGroupWallMode := False;
  end;
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  if NeedModification then
  begin
    with TXPlayer(Groups.Owner).FOwner do
    begin
      ClassicAttack.Position := Position;
      UseFallbackDirection := ClassicAttack.UseDirection;
      ClassicAttack.UseDirection := False;
      ClassicAttack.Process(Groups);
      ClassicAttack.UseDirection := UseFallbackDirection;
    end;
    Exit;
  end;
  if (Collision.World = nil) or TXWorld(Collision.World).PathGridDirty then
  begin
    Collision.SetWorld(TXPlayer(Groups.Owner).GetWorld);
    GridWidth := TXWorld(Collision.World).Width;
    GridHeight := TXWorld(Collision.World).Height;
    Collision.Path.ClearMapCells(0, 0, GridHeight, GridWidth);
    TXWorld(Collision.World).PathGridDirty := False;
  end;
  CellScale := Round(Sqrt(TXProject(TXPlayer(Groups.Owner).FOwner.Project).FMap.CellsPerTile));
  GridWidth := TXWorld(Collision.World).Width;
  GridHeight := TXWorld(Collision.World).Height;
  WorldWidth := GridWidth div CellScale;
  WorldHeight := GridHeight div CellScale;
  DirtyMinRow := High(Integer);
  DirtyMinColumn := High(Integer);
  DirtyMaxRow := -High(Integer);
  DirtyMaxColumn := -High(Integer);
  if not IsInRangeF(Position[0], -WorldWidth / 2, WorldWidth / 2) then Exit;
  if not IsInRangeF(Position[2], -WorldHeight / 2, WorldHeight / 2) then Exit;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if Group.GetCountGameObjects <= 0 then CurrentGroups.DeleteGroup(I)
    else if Group.FCollisionInterface.Priority > Collision.Priority then
      Collision.Priority := Group.FCollisionInterface.Priority;
  end;
  if CurrentGroups.GetGroupsCount < 1 then Exit;
  CellStep := 1 / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  SetVector(TargetCenter, NullVector);
  SetVector(FrontCenter, NullVector);
  SetVector(StartCenter, NullVector);
  SetVector(AverageHeading, NullVector);
  SetVector(Heading, NullVector);
  SetVector(MovementHeading, NullVector);
  ReferenceAxis := VectorScale(ZVector, -1);
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    StretchBrushReset(Group);
    Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
    Group.FastCalcCentralPosition;
    MovementHeading := VectorAdd(MovementHeading, Group.GetLastTrackDirectionOrCentralDirection(Groups.AdditiveMode));
    Heading := VectorAdd(Heading, Group.GetLastTrackDirectionOrGrDirection(Groups.AdditiveMode));
    Group.FStretchBrushGroupTargetPosition := Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
    AddVector(TargetCenter, Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode));
    AddVector(FrontCenter, Group.GetLastTrackPositionOrCenterFirstRow(CurrentGroups.AdditiveMode));
    AddVector(StartCenter, Group.Position);
  end;
  NormalizeVector(Heading);
  NormalizeVector(MovementHeading);
  AverageHeading := Heading;
  HeadingAngle := RadToDeg(ArcCos(VectorAngleCosine(ReferenceAxis, Heading)));
  Cross := VectorCrossProduct(Heading, ReferenceAxis);
  if Cross[1] >= 0 then HeadingAngle := 360 - HeadingAngle;
  NormalizeVector(AverageHeading);
  ScaleVector(TargetCenter, 1 / CurrentGroups.GetGroupsCount);
  ScaleVector(FrontCenter, 1 / CurrentGroups.GetGroupsCount);
  ScaleVector(StartCenter, 1 / CurrentGroups.GetGroupsCount);
  Axis := VectorSubtract(Position, FrontCenter);
  Axis[1] := 0;
  if VectorLength(Axis) < 0.000001 then
  begin
    Direction := XVector;
    Exit;
  end;
  TravelDirection := VectorNormalize(VectorSubtract(Position, FrontCenter));
  Radius := GetGroupsRadius(FrontCenter, Axis, CurrentGroups);
  if not GetUncollidedPositionInRadius(Position) then
  begin
    Direction := XVector;
    Exit;
  end;
  if not GetUncollidedPositionInRadius(FrontCenter) then
  begin
    Direction := XVector;
    Exit;
  end;
  if not GetUncollidedPositionInRadius(StartCenter) then
  begin
    Direction := XVector;
    Exit;
  end;
  Row := OSWGeometry.Floor(2 * Position[2]) + GridHeight div 2;
  Column := OSWGeometry.Floor(2 * Position[0]) + GridWidth div 2;
  if CollisionLine(Collision, StartCenter, Position, TravelDirection, Previous) then
  begin
    Cell.X := OSWGeometry.Floor(2 * StartCenter[0]) + GridWidth div 2;
    Cell.Y := OSWGeometry.Floor(2 * StartCenter[2]) + GridHeight div 2;
    Collision.Path.FStartPoint := Cell;
    Cell.X := OSWGeometry.Floor(2 * Position[0]) + GridWidth div 2;
    Cell.Y := OSWGeometry.Floor(2 * Position[2]) + GridHeight div 2;
    Collision.Path.FEndPoint := Cell;
    if not Collision.TestMaskWithWorld(Collision.Path.FStartPoint.X,
        Collision.Path.FStartPoint.Y) or
      not Collision.TestMaskWithWorld(Collision.Path.FEndPoint.X,
        Collision.Path.FEndPoint.Y) or
      not Collision.Path.GetPath then Exit;
    Waypoints := TXWorld(Collision.World).FFormationWaypoints;
    Waypoints.SetCount(0);
    Collision.Path.BuildPathTrack(Waypoints);
    I := Waypoints.Count - 2;
    while I > 0 do
    begin
      if Groups.GetGroupByIndex(0).CheckLineSoft(Waypoints.Get(Waypoints.Count - 1),
        Waypoints.Get(I - 1), HitPoint) <> ctsNone then Break;
      I := I - 1;
    end;
    Axis := VectorSubtract(Waypoints.Get(Waypoints.Count - 1), Waypoints.Get(I));
  end;
  if VectorLength(Axis) < 0.00001 then
  begin
    CurrentGroups.Completed := True;
    Exit;
  end;
  Distance := VectorLength(VectorSubtract(Position, FrontCenter));
  NormalizeVector(Axis);
  DestinationAngle := RadToDeg(ArcCos(VectorAngleCosine(ReferenceAxis, Axis)));
  Cross := VectorCrossProduct(Axis, ReferenceAxis);
  if Cross[1] >= 0 then DestinationAngle := 360 - DestinationAngle;
  Reverse := Abs(NormalizeDegAngle(HeadingAngle - DestinationAngle)) > 90;
  Layer := 1;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    CurrentGroups.GetGroupByIndex(I).FTagFloat := -1;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if Groups.UseCenter then
    begin
      Offset := Groups.Center;
      Heading := Group.GetLastTrackDirectionOrGrDirection(Groups.AdditiveMode);
      NormalizeVector(Heading);
      Axis := Heading;
      DestinationAngle := RadToDeg(ArcCos(VectorAngleCosine(ReferenceAxis, Axis)));
      Cross := VectorCrossProduct(Axis, ReferenceAxis);
      if Cross[1] >= 0 then DestinationAngle := 360 - DestinationAngle;
      Reverse := Abs(NormalizeDegAngle(HeadingAngle - DestinationAngle)) > 90;
    end
    else Offset := VectorSubtract(Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode), TargetCenter);
    if VectorLength(Offset) > 0.000001 then
      OffsetAngle := RadToDeg(ArcCos(VectorAngleCosine(ReferenceAxis, Offset)))
    else OffsetAngle := 0;
    Cross := VectorCrossProduct(Offset, ReferenceAxis);
    if Cross[1] >= 0 then OffsetAngle := 360 - OffsetAngle;
    OffsetAngle := HeadingAngle - OffsetAngle;
    if Groups.UseCenter then
    begin
      Group.FStretchBrushGroupTargetAngle := DestinationAngle;
      Group.FStretchBrushGroupTargetDirection := VectorRotateAroundY(Heading, -Pi / 2);
    end
    else
    begin
      if Distance > Radius then
      begin
        Heading := Axis;
        Group.FStretchBrushGroupTargetAngle := DestinationAngle;
        Group.FStretchBrushGroupTargetDirection := VectorRotateAroundY(Heading, -Pi / 2);
        RotateVector(Offset, YVector, OSWGeometry.DegToRad(HeadingAngle - DestinationAngle));
        if Reverse then RotateVector(Offset, YVector, OSWGeometry.DegToRad(-2 * OffsetAngle));
      end
      else
      begin
        Heading := AverageHeading;
        if Reverse then ScaleVector(Heading, -1);
        Heading := VectorCombine(Axis, Heading, Distance / Radius, 1 - Distance / Radius);
        NormalizeVector(Heading);
        Group.FStretchBrushGroupTargetDirection := VectorRotateAroundY(Heading, -Pi / 2);
        GroupAngle := RadToDeg(ArcCos(VectorAngleCosine(ReferenceAxis, Heading)));
        Cross := VectorCrossProduct(Heading, ReferenceAxis);
        if Cross[1] >= 0 then GroupAngle := 360 - GroupAngle;
        Group.FStretchBrushGroupTargetAngle := GroupAngle;
        if not Reverse then
          RotateVector(Offset, YVector, OSWGeometry.DegToRad(HeadingAngle - GroupAngle))
        else RotateVector(Offset, YVector, OSWGeometry.DegToRad(HeadingAngle - GroupAngle));
        if Reverse then RotateVector(Offset, YVector, OSWGeometry.DegToRad(-2 * OffsetAngle));
      end;
    end;
    if Groups.UseCenter then
      Group.FStretchBrushGroupTargetPosition := VectorAdd(Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode), Offset)
    else Group.FStretchBrushGroupTargetPosition := VectorAdd(Position, Offset);
    if Group.FCollisionInterface.TestMaskWithWorld(
      OSWGeometry.Floor(2 * Group.FStretchBrushGroupTargetPosition[0] + GridWidth div 2),
      OSWGeometry.Floor(2 * Group.FStretchBrushGroupTargetPosition[2] + GridHeight div 2)) then
      if not Collision.Path.CheckGroupsIntersection(Groups, Group,
        OSWGeometry.Floor(2 * Group.FStretchBrushGroupTargetPosition[2] + GridHeight div 2),
        OSWGeometry.Floor(2 * Group.FStretchBrushGroupTargetPosition[0] + GridWidth div 2), I) then
      begin
        Group.FTagFloat := 0;
        Width := StretchBrushGroupWidth(Group, 0);
        Depth := StretchBrushGroupHeight(Group);
        Footprint[0] := VectorAdd(Group.FStretchBrushGroupTargetPosition,
          VectorScale(Group.FStretchBrushGroupTargetDirection, Width / 2));
        Footprint[1] := VectorAdd(Group.FStretchBrushGroupTargetPosition,
          VectorScale(Group.FStretchBrushGroupTargetDirection, -Width / 2));
        Footprint[2] := VectorAdd(Footprint[1], VectorScale(Group.GetStretchBrushVDir, Depth));
        Footprint[3] := VectorAdd(Footprint[2], VectorScale(Group.FStretchBrushGroupTargetDirection, Width));
        Collision.Path.PutQuad(Footprint, DirtyMinRow, DirtyMinColumn,
          DirtyMaxRow, DirtyMaxColumn);
      end;
  end;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FTagFloat = -1 then
    begin
      Group := CurrentGroups.GetGroupByIndex(I);
      Collision.Path.GetNearestCell(Row, Column, Layer, 60, 2,
        FoundRow, FoundColumn, Groups, Group, I, DirtyMinRow, DirtyMinColumn,
        DirtyMaxRow, DirtyMaxColumn);
      SetVector(Offset, (FoundColumn - GridWidth div 2) / 2 + CellStep / 2, 0,
        (FoundRow - GridHeight div 2) / 2 + CellStep / 2);
      if FoundRow = -1 then
      begin
        Collision.Path.ClearMapCells(DirtyMinRow, DirtyMinColumn, DirtyMaxRow, DirtyMaxColumn);
        Exit;
      end;
      Group.FStretchBrushGroupTargetPosition := Offset;
      Width := StretchBrushGroupWidth(Group, 0);
      Depth := StretchBrushGroupHeight(Group);
      Footprint[0] := VectorAdd(Group.FStretchBrushGroupTargetPosition,
        VectorScale(Group.FStretchBrushGroupTargetDirection, Width / 2));
      Footprint[1] := VectorAdd(Group.FStretchBrushGroupTargetPosition,
        VectorScale(Group.FStretchBrushGroupTargetDirection, -Width / 2));
      Footprint[2] := VectorAdd(Footprint[1], VectorScale(Group.GetStretchBrushVDir, Depth));
      Footprint[3] := VectorAdd(Footprint[2], VectorScale(Group.FStretchBrushGroupTargetDirection, Width));
      Collision.Path.PutQuad(Footprint, DirtyMinRow, DirtyMinColumn,
        DirtyMaxRow, DirtyMaxColumn);
    end;
  RotateVector(Heading, YVector, Pi / 2);
  for I := 0 to CurrentGroups.GetGroupsCount - 2 do
    if PointLineDistance(CurrentGroups.GetGroupByIndex(I + 1).FStretchBrushGroupTargetPosition,
      CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupTargetPosition, Heading) < 0.4 then
    begin
      Offset := PointLineClosestPoint(CurrentGroups.GetGroupByIndex(I + 1).FStretchBrushGroupTargetPosition,
        CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupTargetPosition, Heading);
      if CurrentGroups.GetGroupByIndex(I + 1).FCollisionInterface.TestMaskWithWorld(
        OSWGeometry.Floor(2 * Offset[0] + GridWidth div 2), OSWGeometry.Floor(2 * Offset[2] + GridHeight div 2)) then
        CurrentGroups.GetGroupByIndex(I + 1).FStretchBrushGroupTargetPosition := Offset;
    end;
  CurrentGroups.Completed := True;
  Collision.Path.ClearMapCells(DirtyMinRow, DirtyMinColumn, DirtyMaxRow, DirtyMaxColumn);
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    CurrentGroups.GetGroupByIndex(I).FStretchBrushTrackMode := CurrentGroups.AdditiveMode;
end;
{ @end $797CC4 }

{ @routine $7994DC TXStretchBrush_LoadFromFile }
procedure TXStretchBrush.LoadFromFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then LoadFromStruct(Parser.GetSection(0));
  Parser.Free;
end;
{ @end $7994DC }

{ @routine $799554 TXStretchBrush_LoadFromStruct }
procedure TXStretchBrush.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    SetMatUnitPosName('');
    FArrow.SetMaterialName('');
    FTargetArrow.SetMaterialName('');
    FBorder.LoadFromStruct(Node.GetChild('BorderSetup'));
    FArrow.LoadFromStruct(Node.GetChild('ArrowSetup'));
    FArrowLength := Node.ReadAsSingle('ArrowLength', 1);
    FArrowOffset := Node.ReadAsSingle('ArrowOffset', 0.05);
    SetMatUnitPosName(Node.ReadAsString('MatUnitPosName', ''));
    FDefaultMaterialName := Node.ReadAsString('MatDefName', '');
    FMoveArrowMaterialName := Node.ReadAsString('StretchArrMoveName', '');
    FAttackArrowMaterialName := Node.ReadAsString('StretchArrAttackName', '');
    SetDrawBorder(Node.ReadAsBoolean('DrawBorder', True));
    SetDrawArrow(Node.ReadAsBoolean('DrawArrow', True));
    FArrowTestWidth := Node.ReadAsSingle('ArrowTestWidth', 0);
    FArrowTestHeight := Node.ReadAsSingle('ArrowTestHeight', 0);
    FFadeTime := Node.ReadAsSingle('FadeTime', 0);
    FFadeInTime := Node.ReadAsSingle('FadeInTime', FFadeTime);
    FMinTargetAngle := Node.ReadAsSingle('MinTargetAngle', 0);
    FTargetArrow.LoadFromStruct(Node.GetChild('TargetArrowSetup'));
    FTargetArrowLength := Node.ReadAsSingle('TargetArrowLength', 1);
    FTargetArrowOffset := Node.ReadAsSingle('TargetArrowOffset', 0.05);
  end;
end;
{ @end $799554 }

procedure TXStretchBrush.SaveToFile(FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(FileName);
  Parser.Free;
end;

procedure TXStretchBrush.SaveToStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  with Node do
  begin
    WriteAsBoolean('DrawBorder', FDrawBorder);
    WriteAsBoolean('DrawArrow', GetDrawArrow);
    WriteAsSingle('ArrowLength', FArrowLength);
    WriteAsSingle('ArrowOffset', FArrowOffset);
    WriteAsString('MatUnitPosName', FUnitPositionMaterialName);
    WriteAsString('MatDefName', FDefaultMaterialName);
    WriteAsString('StretchArrMoveName', FMoveArrowMaterialName);
    WriteAsString('StretchArrAttackName', FAttackArrowMaterialName);
    WriteAsSingle('TargetArrowLength', FTargetArrowLength);
    WriteAsSingle('TargetArrowOffset', FTargetArrowOffset);
    WriteAsSingle('ArrowTestWidth', FArrowTestWidth);
    WriteAsSingle('ArrowTestHeight', FArrowTestHeight);
    WriteAsSingle('FadeTime', FFadeTime);
    WriteAsSingle('FadeInTime', FFadeInTime);
    WriteAsSingle('MinTargetAngle', FMinTargetAngle);
    FBorder.SaveToStruct(AddChild('BorderSetup'));
    FArrow.SaveToStruct(AddChild('ArrowSetup'));
    FTargetArrow.SaveToStruct(AddChild('TargetArrowSetup'));
  end;
end;

{ @routine $79992C TXStretchBrush_DoRender }
procedure TXStretchBrush.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, True, False);
end;
{ @end $79992C }

{ @routine $79993C TXStretchBrush_DoProgress }
procedure TXStretchBrush.DoProgress(const Times: TProgressTimes);
begin
  if FVisible then
  begin
    if FFadingOut then
    begin
      FFadeOutRemaining := FFadeOutRemaining - Times.DeltaTime;
      if FFadeOutRemaining < 0 then
      begin
        SetVisible(False);
        FFadingOut := False;
      end;
    end;
    if FFadingIn then
    begin
      FFadeInElapsed := FFadeInElapsed + Times.DeltaTime;
      if FFadeInElapsed > FFadeInTime then
      begin
        FFadeInElapsed := 0;
        FFadingIn := False;
      end;
    end;
  end;
  inherited DoProgress(Times);
end;
{ @end $79993C }

{ @routine $7999CC TXStretchLogicLinesCollection_Create }
constructor TXStretchLogicLinesCollection.Create;
begin
  inherited Create;
  FLine := TXStretchLogicLine.Create;
  FFormation := nil;
  FRows := TPersistentObjectList.Create;
  FRows.ReleaseStorageOnClear := False;
end;
{ @end $7999CC }

{ @routine $799A2C TXStretchLogicLinesCollection_Destroy }
destructor TXStretchLogicLinesCollection.Destroy;
begin
  inherited Destroy;
  FLine.Free;
  FRows.CleanFree;
end;
{ @end $799A2C }

{ @routine $799C1C TXStretchLogicLinesCollection_SortGroupsByFormation }
procedure TXStretchLogicLinesCollection.SortGroupsByFormation(Groups: TXStretchGroupCollection);
var
  FrontPriority, SecondPriority, First, Last, Tail: Integer;
  I, J, BackPriority, LastPriority, OtherIndex: Integer;
  Unmatched: Boolean;

  // @nested $799A64 SortGroupsByRows
  procedure SortGroupsByRows; // @addr $799A64
  var
    I, J: Integer;
  begin
    for I := 0 to Groups.GetGroupsCount - 1 do
      if Groups.GetGroupByIndex(I).FPriority = FrontPriority then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 0
      else if Groups.GetGroupByIndex(I).FPriority = SecondPriority then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 1
      else if Groups.GetGroupByIndex(I).FPriority = 1 then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 1
      else if Groups.GetGroupByIndex(I).FPriority = 3 then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 2;
    for I := 0 to Groups.GetGroupsCount - 1 do
      for J := I + 1 to Groups.GetGroupsCount - 1 do
        if Groups.GetGroupByIndex(I).FStretchBrushGroupIndex >
          Groups.GetGroupByIndex(J).FStretchBrushGroupIndex then Groups.Exchange(I, J);
    First := 0;
    Last := -1;
    for I := 0 to Groups.GetGroupsCount - 1 do
      if Groups.GetGroupByIndex(I).FStretchBrushGroupIndex = 1 then
      begin
        First := I;
        Last := Groups.GetGroupsCount - 1;
        Break;
      end;
  end;

begin
  if (FFormation is TXFormationLogicDeepDefence) or (FFormation is TXFormationLogicDeepAttack) then
  begin
    if FFormation is TXFormationLogicDeepDefence then
    begin
      FrontPriority := 2;
      SecondPriority := 0;
      BackPriority := 1;
    end
    else
    begin
      FrontPriority := 1;
      SecondPriority := 0;
      BackPriority := 2;
    end;
    LastPriority := 3;
    for I := 0 to Groups.GetGroupsCount - 1 do
      if Groups.GetGroupByIndex(I).FPriority = FrontPriority then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 0
      else if Groups.GetGroupByIndex(I).FPriority = SecondPriority then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 1
      else if Groups.GetGroupByIndex(I).FPriority = BackPriority then
        Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 2
      else Groups.GetGroupByIndex(I).FStretchBrushGroupIndex := 3;
  end
  else
  begin
    if (FFormation is TXFormationLogicClassicDefence) or (FFormation is TXFormationLogicClassicAttack) then
    begin
      if FFormation is TXFormationLogicClassicDefence then
      begin
        FrontPriority := 2;
        SecondPriority := 0;
      end
      else
      begin
        FrontPriority := 0;
        SecondPriority := 2;
      end;
      SortGroupsByRows;
      if Last > -1 then
      begin
        Tail := Groups.GetGroupsCount - 1;
        for I := First to Last do
          if Groups.GetGroupByIndex(I).FPriority <> 1 then
          begin
            Unmatched := True;
            for J := I + 1 to Last do
              if Groups.GetGroupByIndex(J).FPriority = 1 then
              begin
                Unmatched := False;
                Groups.Exchange(I, J);
                Break;
              end;
            if Unmatched then
            begin
              Tail := I;
              Break;
            end;
          end;
        Tail := Tail - First - 1;
        for I := Tail div 2 + 1 to Tail do
        begin
          J := First + I;
          OtherIndex := Last - (I - Tail div 2 - 1);
          Groups.Exchange(J, OtherIndex);
        end;
      end;
    end
    else
    begin
      if (FFormation is TXFormationLogicRightFlankDefence) or (FFormation is TXFormationLogicRightFlankAttack) then
      begin
        if FFormation is TXFormationLogicRightFlankDefence then
        begin
          FrontPriority := 2;
          SecondPriority := 0;
        end
        else
        begin
          FrontPriority := 0;
          SecondPriority := 2;
        end;
        SortGroupsByRows;
        for I := First to Last do
          if Groups.GetGroupByIndex(I).FPriority <> 1 then
          begin
            Unmatched := True;
            for J := I + 1 to Last do
              if Groups.GetGroupByIndex(J).FPriority = 1 then
              begin
                Unmatched := False;
                Groups.Exchange(I, J);
                Break;
              end;
            if Unmatched then Break;
          end;
      end
      else
      begin
        if (FFormation is TXFormationLogicLeftFlankDefence) or (FFormation is TXFormationLogicLeftFlankAttack) then
        begin
          if FFormation is TXFormationLogicLeftFlankDefence then
          begin
            FrontPriority := 2;
            SecondPriority := 0;
          end
          else
          begin
            FrontPriority := 0;
            SecondPriority := 2;
          end;
          SortGroupsByRows;
          for I := Last downto First do
            if Groups.GetGroupByIndex(I).FPriority <> 1 then
            begin
              Unmatched := True;
              for J := I - 1 downto First do
                if Groups.GetGroupByIndex(J).FPriority = 1 then
                begin
                  Unmatched := False;
                  Groups.Exchange(I, J);
                  Break;
                end;
              if Unmatched then Break;
            end;
        end;
      end;
    end;
  end;
end;
{ @end $799C1C }

{ @routine $79A2A4 TXStretchLogicLinesCollection_ProgressWallMode }
procedure TXStretchLogicLinesCollection.ProgressWallMode(Groups: TXStretchGroupCollection);
var
  MinX, MaxX, MinZ, MaxZ: Single;
  Position, Projection: TAffineVector;
  I, J: Integer;
  Castle: TXCastleItem;
  BestDistance, NearbyDistance, Distance: Single;
  GroupIndex, UnitIndex, Column, Row: Integer;
  A, B, Axis: TAffineVector;
  Wall: TXCastleWall;
  UnusedVector: TVector;
  Project: TXProject;
  FirstColumn, LastColumn, Placed: Integer;
  Block, NearbyBlock, Candidate: TXMainWallBlockItem;
  Obj: TXGameObject;

  // @nested $799FEC SetupCell
  function SetupCell(CheckOccupancy: Boolean): Integer; // @addr $799FEC
  var
    I: Integer;
  begin
    if Wall.GetGridGameObject(Column, Row) = nil then
    begin
      Result := -1;
      Exit;
    end;
    if CheckOccupancy and (Wall.GetGridGameObject(Column, Row).Occupant <> nil) and
      (Groups.IndexOf(TXGroup(TXGameObject(Wall.GetGridGameObject(Column, Row).Occupant).FGroup)) = -1) then
    begin
      Result := -1;
      Exit;
    end;
    TXGameObject(Groups.GetGroupByIndex(GroupIndex).GetGameObject(UnitIndex)).FMoveData.FTargetWallCell :=
      Wall.GetGridGameObject(Column, Row);
    if Wall.GetGridGameObject(Column, Row).Position[0] < MinX then MinX := Wall.GetGridGameObject(Column, Row).Position[0];
    if Wall.GetGridGameObject(Column, Row).Position[0] > MaxX then MaxX := Wall.GetGridGameObject(Column, Row).Position[0];
    if Wall.GetGridGameObject(Column, Row).Position[2] < MinZ then MinZ := Wall.GetGridGameObject(Column, Row).Position[2];
    if Wall.GetGridGameObject(Column, Row).Position[2] > MaxZ then MaxZ := Wall.GetGridGameObject(Column, Row).Position[2];
    UnitIndex := UnitIndex + 1;
    if Groups.GetGroupByIndex(GroupIndex).GetCountGameObjects <= UnitIndex then
    begin
      Groups.GetGroupByIndex(GroupIndex).FStretchBrushGroupTargetPosition :=
        AffineVectorMake((MaxX + MinX) / 2, 0, (MaxZ + MinZ) / 2);
      MinX := 3.4e38;
      MinZ := 3.4e38;
      MaxX := -3.4e38;
      MaxZ := -3.4e38;
      GroupIndex := GroupIndex + 1;
      UnitIndex := 0;
      if Groups.GetGroupsCount <= GroupIndex then
      begin
        for I := 0 to Groups.GetGroupsCount - 1 do
        begin
          Groups.GetGroupByIndex(I).FStretchBrushGroupWallMode := True;
          Groups.GetGroupByIndex(I).FStretchBrushGroupTargetAngle := DirectionToAngle(Wall.GetWallFace) - 180;
        end;
        Groups.Completed := True;
        Result := 1;
        Exit;
      end;
    end;
    Result := 0;
  end;

begin
  if Groups.GetGroupsCount = 0 then Exit;
  Project := TXProject(TXPlayer(Groups.Owner).FOwner.Project);
  MinX := 3.4e38;
  MinZ := 3.4e38;
  MaxX := -3.4e38;
  MaxZ := -3.4e38;
  Groups.SetRowsCount(1);
  SetRowsCount(Groups.GetRowsCount);
  GetRow(0).ClearGroups;
  A := FStartPoint;
  A[1] := 0;
  B := FEndPoint;
  B[1] := 0;
  Block := nil;
  NearbyBlock := nil;
  BestDistance := 2;
  NearbyDistance := 2;
  if VectorDistance2(A, B) > 0.000001 then
  begin
    Axis := VectorDirection(A, B);
    for I := 0 to TXWallConstructor(Project.WallConstructor).Castles.Count - 1 do
    begin
      Castle := TXWallConstructor(Project.WallConstructor).Castles.GetCastle(I);
      for J := 0 to Castle.FMainWallBlocks.Count - 1 do
      begin
        Candidate := Castle.FMainWallBlocks.GetMainWallBlock(J);
        if Candidate.FBlockType <> btWall then Continue;
        Obj := TXGameObject(TXWallConstructor(Project.WallConstructor).GetGameObjectByWallBlock(Candidate));
        if Abs(VectorDotProduct(Obj.GetVirtualDirectionTransformed, Axis)) < 0.86 then Continue;
        Position := Obj.FPosition.AsAffineVector;
        Position[1] := 0;
        Projection := ProjectPointOnLine(Position, A, Axis);
        if VectorDotProduct(VectorSubtract(Projection, A), VectorSubtract(Projection, B)) > 0 then
        begin
          if Block = nil then
          begin
            Distance := MinFloat(VectorDistance2D(Position, A), VectorDistance2D(Position, B));
            if NearbyDistance > Distance then
            begin
              NearbyBlock := Candidate;
              NearbyDistance := Distance;
            end;
          end;
        end
        else
        begin
          Distance := VectorDistance2D(Position, Projection);
          if BestDistance > Distance then
          begin
            Block := Candidate;
            BestDistance := Distance;
          end;
        end;
      end;
    end;
  end
  else
  begin
    if FWallObject = nil then Exit;
    Block := TXWallConstructor(Project.WallConstructor).GetWallBlockByGameObjectCustomName(TXGameObject(FWallObject).GetCustomName);
  end;
  Wall := TXWallConstructor(Project.WallConstructor).GetWallByWallBlock(Block);
  if Wall = nil then Wall := TXWallConstructor(Project.WallConstructor).GetWallByWallBlock(NearbyBlock);
  if (Wall <> nil) and (Wall.GetGridRows <> 0) and (Wall.GetGridCols <> 0) then
  begin
    FirstColumn := Wall.WorldToCol(FStartPoint);
    LastColumn := Wall.WorldToCol(FEndPoint);
    if FirstColumn > LastColumn then
    begin
      Column := LastColumn;
      LastColumn := FirstColumn;
      FirstColumn := Column;
    end;
    GroupIndex := 0;
    UnitIndex := 0;
    for Row := 0 to Wall.GetGridRows - 1 do
      for Column := FirstColumn to LastColumn do
      begin
        Placed := SetupCell(True);
        if Placed >= 0 then
          if Placed > 0 then Exit;
      end;
    while (FirstColumn > 0) or (Wall.GetGridCols - 1 > LastColumn) do
    begin
      Column := FirstColumn - 1;
      if Column >= 0 then
      begin
        FirstColumn := Column;
        for Row := 0 to Wall.GetGridRows - 1 do
        begin
          Placed := SetupCell(True);
          if Placed >= 0 then
            if Placed > 0 then Exit;
        end;
      end;
      Column := LastColumn + 1;
      if Wall.GetGridCols > Column then
      begin
        LastColumn := Column;
        for Row := 0 to Wall.GetGridRows - 1 do
        begin
          Placed := SetupCell(True);
          if Placed >= 0 then
            if Placed > 0 then Exit;
        end;
      end;
    end;
    repeat
      for Row := 0 to Wall.GetGridRows - 1 do
        for Column := 0 to Wall.GetGridCols - 1 do
        begin
          Placed := SetupCell(False);
          if Placed >= 0 then
            if Placed > 0 then Exit;
        end;
    until False;
  end;
end;
{ @end $79A2A4 }

{ @routine $79A7AC TXStretchLogicLinesCollection_Process }
procedure TXStretchLogicLinesCollection.Process(Groups: TXStretchGroupCollection);
var
  I, J, RowIndex: Integer;
  Group: TXGroup;
  Row: TXStretchGroupCollection;
  Start, Span: TAffineVector;
begin
  FLine.Assign(Self);
  Groups.Completed := False;
  if (FFormation <> nil) and not (FFormation is TXFormationLogicPoint) and not (FFormation is TXFormationLogicPointDot) then
  begin
    if (FFormation is TXFormationLogicDeepDefence) or (FFormation is TXFormationLogicDeepAttack) then
      Groups.SetRowsCount(4)
    else Groups.SetRowsCount(3);
  end;
  SetRowsCount(Groups.GetRowsCount);
  if Groups.GetRowsCount = 0 then Exit;
  for I := Groups.GetRowsCount - 1 downto 0 do GetRow(I).ClearGroups;
  for I := Groups.GetGroupsCount - 1 downto 0 do
  begin
    Group := Groups.GetGroupByIndex(I);
    if Group.GetCountGameObjects <= 0 then
    begin
      Groups.DeleteGroup(I);
      Continue;
    end;
    Group.FStretchBrushGroupWallMode := False;
    J := Groups.GetGroupsCount div Groups.GetRowsCount + 1;
    RowIndex := Groups.GetGroupsCount mod Groups.GetRowsCount;
    if I <= J * RowIndex then Group.FStretchBrushGroupIndex := I div J
    else Group.FStretchBrushGroupIndex := RowIndex + (I - J * RowIndex) div (J - 1);
  end;
  for I := 0 to Groups.GetGroupsCount - 2 do
  begin
    RowIndex := Groups.GetGroupByIndex(I).FStretchBrushGroupIndex;
    for J := I + 1 to Groups.GetGroupsCount - 1 do
      if RowIndex > Groups.GetGroupByIndex(J).FStretchBrushGroupIndex then
      begin
        RowIndex := Groups.GetGroupByIndex(J).FStretchBrushGroupIndex;
        Groups.Exchange(I, J);
      end;
  end;
  if (FFormation <> nil) and not (FFormation is TXFormationLogicPoint) then SortGroupsByFormation(Groups);
  for I := Groups.GetGroupsCount - 1 downto 0 do
  begin
    Group := Groups.GetGroupByIndex(I);
    GetRow(Group.FStretchBrushGroupIndex).AddGroup(Group);
  end;
  if FWallMode then ProgressWallMode(Groups)
  else if Groups.GetGroupsCount > 0 then
  begin
    Start := FStartPoint;
    Span := VectorSubtract(FEndPoint, FStartPoint);
    Span[1] := 0;
    for I := 0 to Groups.GetRowsCount - 1 do
    begin
      Row := GetRow(I);
      Row.AdditiveMode := Groups.AdditiveMode;
      Row.FStretchBrushRestrictMode := Groups.FStretchBrushRestrictMode;
      Row.RestrictMin := Groups.RestrictMin;
      Row.RestrictMax := Groups.RestrictMax;
      if Row.GetGroupsCount > 0 then
      begin
        FLine.StartPoint := Start;
        FLine.EndPoint := VectorAdd(Start, Span);
        FLine.Process(Row);
        if not Row.Completed then Exit;
        Start := VectorAdd(Start, VectorScale(FLine.Across, FLine.PlacementDepth));
      end;
    end;
    Groups.Completed := True;
  end;
end;
{ @end $79A7AC }

{ @routine $79AB64 TXStretchLogicLinesCollection_GetRow }
function TXStretchLogicLinesCollection.GetRow(Index: Integer): TXStretchGroupCollection;
begin
  if Index < FRowCount then Result := TXStretchGroupCollection(FRows.Get(Index))
  else Result := nil;
end;
{ @end $79AB64 }

{ @routine $79AB84 TXStretchLogicLinesCollection_SetRowsCount }
procedure TXStretchLogicLinesCollection.SetRowsCount(Count: Integer);
var
  I: Integer;
begin
  if Count > 32 then Count := 32;
  for I := FRows.Count to Count - 1 do
    FRows.Add(TXStretchGroupCollection.Create(nil));
  FRowCount := Count;
end;
{ @end $79AB84 }

{ @routine $79ABC8 TXStretchLogicLinesCollection_SetCurrentFormation }
procedure TXStretchLogicLinesCollection.SetCurrentFormation(Value: TXFormationLogicBase);
begin
  FFormation := Value;
  FLine.FFormationOwner := FFormation;
end;
{ @end $79ABC8 }

{ @routine $79ABD4 TXStretchLogicLinesCollection_GetStretchTransferDist }
function TXStretchLogicLinesCollection.GetStretchTransferDist: Single;
begin
  Result := FLine.MaxPlacementShift;
end;
{ @end $79ABD4 }

{ @routine $79ABE4 TXStretchLogicLinesCollection_SetStretchTransferDist }
procedure TXStretchLogicLinesCollection.SetStretchTransferDist(Value: Single);
begin
  FLine.MaxPlacementShift := Value;
end;
{ @end $79ABE4 }

{ @routine $79ABF4 TXStretchGroupInfoList_Create }
constructor TXStretchGroupInfoList.Create;
begin
  inherited Create;
  ReleaseStorageOnClear := False;
end;
{ @end $79ABF4 }

{ @routine $79AC30 TXStretchGroupInfoList_Destroy }
destructor TXStretchGroupInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $79AC30 }

{ @routine $79AC5C TXStretchGroupInfoList_RemoveGroup }
procedure TXStretchGroupInfoList.RemoveGroup(Group: TXGroup);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if TXStretchGroupInfo(List[I]).Group = Group then
    begin
      DeleteAndFree(I);
      Break;
    end;
end;
{ @end $79AC5C }

{ @routine $79AC88 TXStretchGroupInfoList_GetItems }
function TXStretchGroupInfoList.GetItems(Index: Integer): TXStretchGroupInfo;
begin
  if (Index >= 0) and (Index < Count) then Result := TXStretchGroupInfo(Items[Index])
  else Result := nil;
end;
{ @end $79AC88 }

{ @routine $79ACA8 TXStretchGroupInfoList_Assign }
procedure TXStretchGroupInfoList.Assign(Source: TXStretchGroupInfoList);
var
  Info: TXStretchGroupInfo;
  I: Integer;
begin
  Clean;
  for I := 0 to Source.Count - 1 do
  begin
    Info := AddStretchGroupInfo;
    Info.Assign(Source.GetItems(I));
  end;
end;
{ @end $79ACA8 }

{ @routine $79ACF0 TXStretchGroupInfoList_AddStretchGroupInfo }
function TXStretchGroupInfoList.AddStretchGroupInfo: TXStretchGroupInfo;
begin
  Result := TXStretchGroupInfo.Create;
  Add(Result);
end;
{ @end $79ACF0 }

{ @routine $79AD10 TXStretchGroupCollection_Create }
constructor TXStretchGroupCollection.Create(AOwner: TObject);
begin
  Owner := AOwner;
  Infos := TXStretchGroupInfoList.Create;
  Completed := False;
  SetRowsCount(1);
  FStretchBrushRestrictMode := False;
  RestrictMin := NullVector;
  RestrictMax := NullVector;
  UseCenter := False;
  Center := NullVector;
end;
{ @end $79AD10 }

{ @routine $79ADA8 TXStretchGroupCollection_Destroy }
destructor TXStretchGroupCollection.Destroy;
begin
  ClearGroups;
  Infos.Free;
  inherited Destroy;
end;
{ @end $79ADA8 }

{ @routine $79ADDC TXStretchGroupCollection_AddGroup }
procedure TXStretchGroupCollection.AddGroup(Group: TXGroup);
var
  Info: TXStretchGroupInfo;
begin
  if Assigned(Group) then
  begin
    Info := Infos.AddStretchGroupInfo;
    Info.Group := Group;
    Info.CopyFromGroup;
    Completed := False;
  end;
end;
{ @end $79ADDC }

{ @routine $79AE00 TXStretchGroupCollection_AssignGroups }
procedure TXStretchGroupCollection.AssignGroups(Source: TXStretchGroupCollection);
var
  I: Integer;
begin
  ClearGroups;
  for I := 0 to Source.GetGroupsCount - 1 do AddGroup(Source.GetGroupByIndex(I));
  Completed := Source.Completed;
end;
{ @end $79AE00 }

{ @routine $79AE44 TXStretchGroupCollection_Assign }
procedure TXStretchGroupCollection.Assign(Source: TXStretchGroupCollection);
begin
  RowPriorities := Source.RowPriorities;
  AdditiveMode := Source.AdditiveMode;
  FStretchBrushRestrictMode := Source.FStretchBrushRestrictMode;
  RestrictMin := Source.RestrictMin;
  RestrictMax := Source.RestrictMax;
  UseCenter := Source.UseCenter;
  Center := Source.Center;
end;
{ @end $79AE44 }

{ @routine $79AEA8 TXStretchGroupCollection_ClearGroups }
procedure TXStretchGroupCollection.ClearGroups;
begin
  Infos.Clean;
  Completed := False;
end;
{ @end $79AEA8 }

{ @routine $79AEBC TXStretchGroupCollection_DeleteGroup }
procedure TXStretchGroupCollection.DeleteGroup(Index: Integer);
begin
  if (GetGroupsCount > 0) and (Index < GetGroupsCount) then Infos.DeleteAndFree(Index);
end;
{ @end $79AEBC }

{ @routine $79AEE8 TXStretchGroupCollection_RemoveGroup }
procedure TXStretchGroupCollection.RemoveGroup(Group: TXGroup);
var
  Index: Integer;
begin
  Index := IndexOfGroup(Group);
  if Index >= 0 then DeleteGroup(Index);
end;
{ @end $79AEE8 }

{ @routine $79AF04 TXStretchGroupCollection_Exchange }
procedure TXStretchGroupCollection.Exchange(First, Second: Integer);
begin
  if (First < GetGroupsCount) and (Second < GetGroupsCount) then
  begin
    Infos.Exchange(First, Second);
    Completed := False;
  end;
end;
{ @end $79AF04 }

{ @routine $79AF38 TXStretchGroupCollection_GetGroupByIndex }
function TXStretchGroupCollection.GetGroupByIndex(Index: Integer): TXGroup;
begin
  if (GetGroupsCount > 0) and (Index < GetGroupsCount) then Result := Infos.GetItems(Index).Group
  else Result := nil;
end;
{ @end $79AF38 }

{ @routine $79AF6C TXStretchGroupCollection_GetGroupsCount }
function TXStretchGroupCollection.GetGroupsCount: Integer;
begin
  Result := Infos.Count;
end;
{ @end $79AF6C }

{ @routine $79AF74 TXStretchGroupCollection_IndexOf }
function TXStretchGroupCollection.IndexOf(Group: TXGroup): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := GetGroupsCount - 1 downto 0 do
    if Group = GetGroupByIndex(I) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $79AF74 }

{ @routine $79AFAC TXStretchGroupCollection_GetRowsCount }
function TXStretchGroupCollection.GetRowsCount: Integer;
begin
  Result := High(RowPriorities) + 1;
end;
{ @end $79AFAC }

{ @routine $79AFBC TXStretchGroupCollection_SetRowsCount }
procedure TXStretchGroupCollection.SetRowsCount(Count: Integer);
begin
  if Count > 32 then Count := 32
  else if Count < 1 then Count := 1;
  SetLength(RowPriorities, Count);
end;
{ @end $79AFBC }

{ @scaffold TXStretchGroupCollection_GetRowPriority }
function TXStretchGroupCollection.GetRowPriority(Row: Integer): Integer;
begin
  if Row < GetRowsCount then Result := RowPriorities[Row]
  else Result := 0;
end;
{ @endscaffold TXStretchGroupCollection_GetRowPriority }

{ @routine $79AFF4 TXStretchGroupCollection_SetRowPriority }
procedure TXStretchGroupCollection.SetRowPriority(Row, Priority: Integer);
begin
  if Row < GetRowsCount then RowPriorities[Row] := Priority;
end;
{ @end $79AFF4 }

{ @scaffold TXStretchGroupCollection_GetRowIndexByPriority }
function TXStretchGroupCollection.GetRowIndexByPriority(Priority: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := GetRowsCount - 1 downto 0 do
    if RowPriorities[I] = Priority then
    begin
      Result := I;
      Break;
    end;
end;
{ @endscaffold TXStretchGroupCollection_GetRowIndexByPriority }

{ @routine $79B014 TXStretchGroupCollection_IndexOfGroup }
function TXStretchGroupCollection.IndexOfGroup(Group: TXGroup): Integer;
begin
  for Result := GetGroupsCount - 1 downto 0 do
    if Group = GetGroupByIndex(Result) then Exit;
  Result := -1;
end;
{ @end $79B014 }

{ @routine $79B048 TXStretchGroupCollection_CopyFromTemporary }
procedure TXStretchGroupCollection.CopyFromTemporary;
var
  I: Integer;
begin
  for I := GetGroupsCount - 1 downto 0 do Infos.GetItems(I).CopyToGroup;
end;
{ @end $79B048 }

{ @routine $79B074 TXStretchGroupCollection_CopyToTemporary }
procedure TXStretchGroupCollection.CopyToTemporary;
var
  I: Integer;
begin
  for I := GetGroupsCount - 1 downto 0 do Infos.GetItems(I).CopyFromGroup;
end;
{ @end $79B074 }

{ @routine $79B0A0 TXStretchGroupCollection_SortByDir }
procedure TXStretchGroupCollection.SortByDir(Direction: TAffineVector);
var
  I, J: Integer;
  Group: TXGroup;
  Across, Projection, Target: TAffineVector;
begin
  Across := VectorRotateAroundY(Direction, Pi / 2);
  for I := GetGroupsCount - 1 downto 0 do
  begin
    Group := GetGroupByIndex(I);
    Target := Group.GetLastTrackPositionOrGrPosition(True);
    Projection := ProjectPointOnLine(Target, NullVector, Across);
    Group.FTagFloat := VectorDotProduct(VectorSubtract(Projection, NullVector), Across);
  end;
  for I := 0 to GetGroupsCount - 2 do
    for J := I + 1 to GetGroupsCount - 1 do
      if GetGroupByIndex(I).FTagFloat > GetGroupByIndex(J).FTagFloat then Exchange(I, J);
end;
{ @end $79B0A0 }

procedure TXStretchGroupCollection.Reflect;
var
  I: Integer;
begin
  for I := GetGroupsCount div 2 - 1 downto 0 do
    Exchange(I, GetGroupsCount - 1 - I);
end;

{ @routine $79B1A0 TXStretchGroupCollection_GridFormatExists }
function TXStretchGroupCollection.GridFormatExists(Formation: TXGridFormat): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := GetGroupsCount - 1 downto 0 do
    if GetGroupByIndex(I).GameObjectsGrid.RequestedFormation = Formation then
    begin
      Result := True;
      Break;
    end;
end;
{ @end $79B1A0 }

{ @routine $79B1E0 TXStretchGroupCollection_ClampX }
function TXStretchGroupCollection.ClampX(X: Single): Single;
var
  Minimum, Maximum: Single;
begin
  if FStretchBrushRestrictMode then
  begin
    Minimum := RestrictMin[0];
    Maximum := RestrictMax[0];
  end
  else
    with TXProject(TXPlayer(Owner).FOwner.Project).FMap do
    begin
      Minimum := -FWidth div 2;
      Maximum := FWidth div 2;
    end;
  Result := ClampValue(X, Minimum, Maximum);
end;
{ @end $79B1E0 }

{ @routine $79B24C TXStretchGroupCollection_ClampZ }
function TXStretchGroupCollection.ClampZ(Z: Single): Single;
var
  Minimum, Maximum: Single;
begin
  if FStretchBrushRestrictMode then
  begin
    Minimum := RestrictMin[2];
    Maximum := RestrictMax[2];
  end
  else
    with TXProject(TXPlayer(Owner).FOwner.Project).FMap do
    begin
      Minimum := -FHeight div 2;
      Maximum := FHeight div 2;
    end;
  Result := ClampValue(Z, Minimum, Maximum);
end;
{ @end $79B24C }

{ @routine $79B2B8 TXFormationLogicBase_Create }
constructor TXFormationLogicBase.Create;
begin
  inherited Create;
  CurrentGroups := nil;
  Collision := TXCollisionInterface.Create;
  Collision.SetMask(TXCollisionMask.Create(1, 1));
  Collision.Mask.SetItem(0, 0, True);
  Collision.FFlags := [coTest];
  Collision.Priority := 90;
  Collision.FMode := cttoPriority;
  Collision.PriorityComparison := ctpoGreater;
  FMaxWidth := 0;
  FlankWidth := 0;
  RowWidth := 0;
end;
{ @end $79B2B8 }

{ @routine $79B368 TXFormationLogicBase_Destroy }
destructor TXFormationLogicBase.Destroy;
var
  Mask: TXCollisionMask;
begin
  Mask := Collision.Mask;
  Collision.Free;
  Mask.Free;
  inherited Destroy;
end;
{ @end $79B368 }

function TXFormationLogicBase.TestOutOfWorldLine(Group: TXGroup; Origin, Axis: TAffineVector;
  Distance: Single; var Point: TAffineVector): TXCollisionTestState;
var
  Previous, Hit, Start: TAffineVector;
  Status: TXCollisionTestState;
  Width, Height, Resolution: Integer;
begin
  Point := Origin;
  Start := Origin;
  Width := TXWorld(Group.FCollisionInterface.World).Width;
  Height := TXWorld(Group.FCollisionInterface.World).Height;
  Resolution := System.Round(Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.WorldResolution));
  Width := Width div Resolution;
  Height := Height div Resolution;
  Result := ctsNone;
  repeat
    Status := Group.FCollisionInterface.TestLineSoft(Start, Axis, Distance, Previous, Hit);
    if Status = ctsNone then
    begin
      Point := Start;
      Result := ctsNone;
      Break;
    end;
    if (Status = ctsCollided) or (Status = ctsEndWorld) then
    begin
      Result := Status;
      Start := VectorAdd(Hit, VectorScale(Axis, 0.5));
    end
    else Point := Start;
    if not IsInRangeF(Start[0], -Width / 2, Width / 2) or
       not IsInRangeF(Start[2], -Height / 2, Height / 2) then
    begin
      Result := ctsEndWorld;
      Exit;
    end;
  until Status = ctsNone;
  Result := ctsNone;
end;

{ @routine $79B3A4 TXFormationLogicBase_FormationCollisionLine }
function TXFormationLogicBase.FormationCollisionLine(CollisionInterface: TXCollisionInterface;
  const Start, Finish, Axis: TAffineVector; var Previous: TAffineVector): Boolean;
var
  TraceStart, TraceAxis, Hit: TAffineVector;
  Distance: Single;
  Status: TXCollisionTestState;
begin
  Distance := VectorNorm(VectorSubtract(Finish, Start));
  if Distance > 0.00001 then
    Distance := Sqrt(Distance)
  else
  begin
    Result := False;
    Previous := Start;
    Exit;
  end;
  TraceStart := Start;
  TraceAxis := Axis;
  Status := CollisionInterface.TestLineSoft(TraceStart, TraceAxis, Distance, Previous, Hit);
  if Status = ctsNone then
  begin
    Previous := VectorAdd(Start, VectorScale(Axis, Distance));
    Result := True;
  end
  else if Status = ctsCollided then
  begin
    Previous := VectorAdd(Start, VectorScale(Axis, VectorDistance(TraceStart, Hit)));
    Result := True;
  end
  else Result := False;
end;
{ @end $79B3A4 }

{ @routine $79B5B0 TXFormationLogicBase_TestCollisionLine }
function TXFormationLogicBase.TestCollisionLine(Group: TXGroup; Origin, Axis: TAffineVector; Distance: Single; var Point: TAffineVector): TXCollisionTestState;
var
  Previous, Hit, Start: TAffineVector;
  Status: TXCollisionTestState;
  // @nested $79B4C8 Restrict
  procedure Restrict; // @addr $79B4C8 @ida "void __usercall $name(void *Frame@<^0>);"
  begin
    if CurrentGroups.FStretchBrushRestrictMode then
    begin
      if Point[0] < CurrentGroups.RestrictMin[0] then
      begin
        Point[0] := CurrentGroups.RestrictMin[0];
        Result := ctsEndWorld;
      end;
      if Point[2] < CurrentGroups.RestrictMin[2] then
      begin
        Point[2] := CurrentGroups.RestrictMin[2];
        Result := ctsEndWorld;
      end;
      if Point[0] > CurrentGroups.RestrictMax[0] then
      begin
        Point[0] := CurrentGroups.RestrictMax[0];
        Result := ctsEndWorld;
      end;
      if Point[2] > CurrentGroups.RestrictMax[2] then
      begin
        Point[2] := CurrentGroups.RestrictMax[2];
        Result := ctsEndWorld;
      end;
    end;
  end;
begin
  Point := Origin;
  Start := Origin;
  Result := ctsNone;
  repeat
    Status := Group.FCollisionInterface.TestLineSoft(Start, Axis, Distance, Previous, Hit);
    if Status = ctsEndWorld then
    begin
      Point := Previous;
      Result := ctsEndWorld;
      Restrict;
      Exit;
    end;
    if Status = ctsCollided then
    begin
      Result := ctsCollided;
      Start := VectorAdd(Hit, VectorScale(Axis, 0.005));
    end
    else Point := Start;
  until Status = ctsNone;
  Result := ctsNone;
  Restrict;
end;
{ @end $79B5B0 }

{ @routine $79B69C TXFormationLogicBase_SortGroupsByPriority }
procedure TXFormationLogicBase.SortGroupsByPriority;
var
  I: Integer;
begin
  I := 0;
  while I < CurrentGroups.GetGroupsCount - 1 do
  begin
    if CurrentGroups.GetGroupByIndex(I).FPriority > CurrentGroups.GetGroupByIndex(I + 1).FPriority then
    begin
      CurrentGroups.Exchange(I, I + 1);
      I := I - 2;
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;
{ @end $79B69C }

{ @routine $79B6F0 TXFormationLogicBase_SortByDistance }
procedure TXFormationLogicBase.SortByDistance(const Across: TAffineVector);
var
  First, Count: Integer;
begin
  First := FirstIndexByPriority(0);
  Count := CountByPriority(0);
  if Count > 0 then SortByDistance(First, First + Count - 1, Across);
  First := FirstIndexByPriority(2);
  Count := CountByPriority(2);
  if Count > 0 then SortByDistance(First, First + Count - 1, Across);
  First := FirstIndexByPriority(1);
  Count := CountByPriority(1);
  if Count > 0 then SortByDistance(First, First + Count - 1, Across);
  First := FirstIndexByPriority(3);
  Count := CountByPriority(3);
  if Count > 0 then SortByDistance(First, First + Count - 1, Across);
end;
{ @end $79B6F0 }

{ @routine $79B7A8 TXFormationLogicBase_SortByDistance_Range }
procedure TXFormationLogicBase.SortByDistance(First, Last: Integer; const Across: TAffineVector); // @identity SortByDistance_Range
var
  Midpoint, Half, I, J: Integer;
  Unused: TAffineVector; // The original frame reserves a vector before the projection.
  Projection, Gap, Heading, Side: TAffineVector;
  Group: TXGroup;

  // The Linux build retains this nested function at $08B90820.
  function GroupsCountByRow(Row: Integer): Integer;
  var
    Index: Integer;
  begin
    Result := 0;
    for Index := First to Last do
      if CurrentGroups.GetGroupByIndex(Index).FStretchBrushGroupIndex = Row then
        Inc(Result);
  end;

begin
  if First >= Last then Exit;
  Heading := NullVector;
  for I := First to Last do
  begin
    AddVector(Heading, CurrentGroups.GetGroupByIndex(I).TargetDirection);
    CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex := -1;
  end;
  if VectorLength(Heading) > 0.000001 then NormalizeVector(Heading)
  else Heading := XVector;
  Side := VectorRotateAroundY(Heading, -Pi / 2);
  for I := First to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Projection := ProjectPointOnLine(Group.TargetPosition, Position, Side);
    Group.FTagFloat := VectorDotProduct(VectorSubtract(Projection, Position), Side);
  end;
  for I := First to Last - 1 do
    for J := I + 1 to Last do
    begin
      if CurrentGroups.GetGroupByIndex(I).FTagFloat < CurrentGroups.GetGroupByIndex(J).FTagFloat then
        CurrentGroups.Exchange(I, J);
    end;

  Midpoint := (Last + First) div 2;
  for I := First to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Projection := ProjectPointOnLine(Group.TargetPosition, Position, Heading);
    Group.FTagFloat := VectorDotProduct(VectorSubtract(Projection, Position), Heading);
  end;
  for I := First to Last - 1 do
    for J := I + 1 to Last do
    begin
      if (CurrentGroups.GetGroupByIndex(I).FTagFloat < CurrentGroups.GetGroupByIndex(J).FTagFloat) and
        (((I - Midpoint) * (J - Midpoint) > 0) or (J = Midpoint)) then
        CurrentGroups.Exchange(I, J);
    end;

  CurrentGroups.GetGroupByIndex(First).FStretchBrushGroupIndex := 0;
  for I := First + 1 to Midpoint do
  begin
    Gap := VectorSubtract(CurrentGroups.GetGroupByIndex(I).TargetPosition,
      CurrentGroups.GetGroupByIndex(I - 1).TargetPosition);
    if Abs(VectorAngleCosine(Gap, CurrentGroups.GetGroupByIndex(I).TargetDirection)) < Cos(DegToRad(85)) then
      CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex :=
        CurrentGroups.GetGroupByIndex(I - 1).FStretchBrushGroupIndex
    else CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex :=
      CurrentGroups.GetGroupByIndex(I - 1).FStretchBrushGroupIndex + 1;
  end;
  CurrentGroups.GetGroupByIndex(Midpoint + 1).FStretchBrushGroupIndex := 0;
  for I := Midpoint + 2 to Last do
  begin
    Gap := VectorSubtract(CurrentGroups.GetGroupByIndex(I).TargetPosition,
      CurrentGroups.GetGroupByIndex(I - 1).TargetPosition);
    if Abs(VectorAngleCosine(Gap, CurrentGroups.GetGroupByIndex(I).TargetDirection)) < Cos(DegToRad(85)) then
      CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex :=
        CurrentGroups.GetGroupByIndex(I - 1).FStretchBrushGroupIndex
    else CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex :=
      CurrentGroups.GetGroupByIndex(I - 1).FStretchBrushGroupIndex + 1;
  end;

  for I := First to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Projection := ProjectPointOnLine(Group.TargetPosition, Position, Across);
    Group.FTagFloat := VectorDotProduct(VectorSubtract(Projection, Position), Across);
  end;
  for I := First to Last - 1 do
    for J := I + 1 to Last do
      if ((I - Midpoint) * (J - Midpoint) > 0) or (J = Midpoint) then
      begin
        if CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex =
          CurrentGroups.GetGroupByIndex(J).FStretchBrushGroupIndex then
          if CurrentGroups.GetGroupByIndex(I).FTagFloat > CurrentGroups.GetGroupByIndex(J).FTagFloat then
            CurrentGroups.Exchange(I, J);
      end;
  if VectorDotProduct(Side, Across) > 0 then
  begin
    Half := (Last - First) div 2;
    for I := First to First + Half do
      CurrentGroups.Exchange(I, Last + First - I);
    Half := (Last - Midpoint - 1) div 2;
    for I := Midpoint + 1 to Half + (Midpoint + 1) do
      CurrentGroups.Exchange(I, Last + Midpoint + 1 - I);
    Half := (Midpoint - First) div 2;
    for I := First to First + Half do
      CurrentGroups.Exchange(I, First + Midpoint - I);
  end;
end;
{ @end $79B7A8 }

function TXFormationLogicBase.ArcherCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = 2 then Result := Result + 1;
end;

function TXFormationLogicBase.InfantryCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = 0 then Result := Result + 1;
end;

function TXFormationLogicBase.CavalryCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = 1 then Result := Result + 1;
end;

{ @routine $79BDC0 TXFormationLogicBase_CountByPriority }
function TXFormationLogicBase.CountByPriority(Priority: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = Priority then Result := Result + 1;
end;
{ @end $79BDC0 }

{ @routine $79BE00 TXFormationLogicBase_FirstIndexByPriority }
function TXFormationLogicBase.FirstIndexByPriority(Priority: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = Priority then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $79BE00 }

{ @routine $79BE44 TXFormationLogicBase_GetNextRowPosition }
function TXFormationLogicBase.GetNextRowPosition(const Origin, Across: TAffineVector; Priority: Integer): TAffineVector;
var
  I: Integer;
  Group: TXGroup;
  Width, Depth, BestDistance: Single;
  Projected: TAffineVector;
begin
  Result := Origin;
  BestDistance := -1.4E-45;
  Group := nil;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = Priority then
    begin
      Group := CurrentGroups.GetGroupByIndex(I);
      Width := StretchBrushGroupWidth(Group, 0);
      Depth := StretchBrushGroupHeight(Group);
      Projected := ProjectPointOnLine(VectorAdd(Group.FStretchBrushGroupTargetPosition,
        VectorScale(Direction, -Depth)), Origin, VectorScale(Direction, -1));
      if VectorDistance(Origin, Projected) > BestDistance then
      begin
        BestDistance := VectorDistance(Origin, Projected);
        Result := Projected;
      end;
    end;
  if Assigned(Group) then Result := VectorAdd(Result, VectorScale(Direction, -RowSpacing));
  LastRowDepth := VectorDistance(Result, Origin);
end;
{ @end $79BE44 }

{ @routine $79BFA4 TXFormationLogicBase_GetFlanksPositions }
procedure TXFormationLogicBase.GetFlanksPositions(const Origin, Across: TAffineVector; Priority: Integer; var Right, Left: TAffineVector);
var
  Group: TXGroup;
  Width, Depth, Minimum, Maximum: Single;
  I: Integer;
  Axis, LowerPoint, UpperPoint: TAffineVector;
begin
  Axis := Across;
  Maximum := -3.4E38;
  Minimum := 3.4E38;
  Right := Origin;
  Left := Origin;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    if CurrentGroups.GetGroupByIndex(I).FPriority = Priority then
    begin
      Group := CurrentGroups.GetGroupByIndex(I);
      Width := StretchBrushGroupWidth(Group, 0);
      Depth := StretchBrushGroupHeight(Group);
      LowerPoint := ProjectPointOnLine(VectorAdd(Group.FStretchBrushGroupTargetPosition,
        VectorScale(Axis, -Width / 2)), Origin, VectorScale(Axis, 1));
      UpperPoint := ProjectPointOnLine(VectorAdd(Group.FStretchBrushGroupTargetPosition,
        VectorScale(Axis, Width / 2)), Origin, VectorScale(Axis, -1));
      if VectorDotProduct(Axis, VectorSubtract(LowerPoint, Origin)) < Minimum then
      begin
        Minimum := VectorDotProduct(Axis, VectorSubtract(LowerPoint, Origin));
        Right := LowerPoint;
      end;
      if VectorDotProduct(Axis, VectorSubtract(UpperPoint, Origin)) > Maximum then
      begin
        Maximum := VectorDotProduct(Axis, VectorSubtract(UpperPoint, Origin));
        Left := UpperPoint;
      end;
    end;
end;
{ @end $79BFA4 }

{ @routine $79C1A8 TXFormationLogicBase_PutGroupInCenter }
function TXFormationLogicBase.PutGroupInCenter(Group: TXGroup; Origin, Axis: TAffineVector; Width: Single): Boolean;
var
  GroupWidth, GroupDepth: Single;
  GridWidth, GridHeight: Integer;
  Left, Right: TAffineVector;
begin
  SetVector(Left, 3.4e38, 3.4e38, 3.4e38);
  SetVector(Right, 3.4e38, 3.4e38, 3.4e38);
  Result := False;
  with Group do
  begin
    GridWidth := TXWorld(FCollisionInterface.World).Width;
    GridHeight := TXWorld(FCollisionInterface.World).Height;
    GroupWidth := StretchBrushGroupWidth(Group, 0);
    GroupDepth := StretchBrushGroupHeight(Group);
    if FCollisionInterface.TestMaskWithWorld(OSWGeometry.Floor(2 * Origin[0]) + GridWidth div 2,
      OSWGeometry.Floor(2 * Origin[2]) + GridHeight div 2) then
    begin
      FStretchBrushGroupTargetPosition := Origin;
      Result := True;
    end
    else if (TestCollisionLine(Group, Origin, Axis, GroupWidth, Left) = ctsNone) or
            (TestCollisionLine(Group, Origin, VectorScale(Axis, -1), GroupWidth, Right) = ctsNone) then
    begin
      if VectorDistance(Right, Origin) < VectorDistance(Left, Origin) then Left := Right;
      FStretchBrushGroupTargetPosition := Left;
      Result := True;
    end;
  end;
end;
{ @end $79C1A8 }

{ @routine $79C340 TXFormationLogicBase_BuildGroupsInCenter }
procedure TXFormationLogicBase.BuildGroupsInCenter(const Origin, Across: TAffineVector; Priority: Integer; Width: Single);
var
  WorldWidth, WorldHeight, GroupWidth, GroupDepth, GridWidth, GridHeight: Single;
  First, Last: Integer;
  Placed: Boolean;
  Group: TXGroup;
  Axis, Point: TAffineVector;
begin
  GridWidth := TXWorld(Collision.World).Width;
  GridHeight := TXWorld(Collision.World).Height;
  WorldWidth := GridWidth / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  WorldHeight := GridHeight / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  if not IsInRangeF(Position[0], -WorldWidth / 2, WorldWidth / 2) then Exit;
  if not IsInRangeF(Position[2], -WorldHeight / 2, WorldHeight / 2) then Exit;
  Axis := Across;
  if CountByPriority(Priority) <= 0 then Exit;
  if CountByPriority(Priority) = 1 then
  begin
    Group := CurrentGroups.GetGroupByIndex(FirstIndexByPriority(Priority));
    Placed := PutGroupInCenter(Group, Origin, Across, Width);
  end
  else
  begin
    First := FirstIndexByPriority(Priority);
    Last := First + CountByPriority(Priority) div 2 + CountByPriority(Priority) mod 2 - 1;
    ScaleVector(Axis, -1);
    Group := CurrentGroups.GetGroupByIndex(First);
    GroupWidth := StretchBrushGroupWidth(Group, 0);
    GroupDepth := StretchBrushGroupHeight(Group);
    Point := VectorAdd(Origin, VectorScale(Axis, GroupWidth / 2 + RowSpacing / 2));
    if not IsInRangeF(Point[0], -WorldWidth / 2, WorldWidth / 2) or
       not IsInRangeF(Point[2], -WorldHeight / 2, WorldHeight / 2) then
    begin
      CurrentGroups.Completed := False;
      Exit;
    end;
    ReflectGroups(First, Last);
    ArrangeGroups(Origin, Axis, First, Last, Width / 2);
    First := Last + 1;
    Last := FirstIndexByPriority(Priority) + CountByPriority(Priority) - 1;
    ScaleVector(Axis, -1);
    Group := CurrentGroups.GetGroupByIndex(First);
    GroupWidth := StretchBrushGroupWidth(Group, 0);
    GroupDepth := StretchBrushGroupHeight(Group);
    Point := VectorAdd(Origin, VectorScale(Axis, GroupWidth / 2 + RowSpacing / 2));
    if not IsInRangeF(Point[0], -WorldWidth / 2, WorldWidth / 2) or
       not IsInRangeF(Point[2], -WorldHeight / 2, WorldHeight / 2) then
    begin
      CurrentGroups.Completed := False;
      Exit;
    end;
    ArrangeGroups(Origin, Axis, First, Last, Width / 2);
  end;
end;
{ @end $79C340 }

{ @routine $79C6B8 TXFormationLogicBase_BuildGroupsInFlanks }
procedure TXFormationLogicBase.BuildGroupsInFlanks(const Right, Left, Across: TAffineVector; Priority: Integer);
var
  First, Last: Integer;
  Axis: TAffineVector;
begin
  Axis := Across;
  if CountByPriority(Priority) > 0 then
  begin
    First := FirstIndexByPriority(1);
    Last := First + CountByPriority(Priority) div 2 + CountByPriority(Priority) mod 2 - 1;
    ScaleVector(Axis, -1);
    ReflectGroups(First, Last);
    ArrangeGroups(Right, Axis, First, Last, FlankWidth / 2);
    First := Last + 1;
    Last := FirstIndexByPriority(1) + CountByPriority(Priority) - 1;
    ScaleVector(Axis, -1);
    ArrangeGroups(Left, Axis, First, Last, FlankWidth / 2);
  end;
end;
{ @end $79C6B8 }

{ @routine $79C7BC TXFormationLogicBase_BuildGroupsInRightFlank }
procedure TXFormationLogicBase.BuildGroupsInRightFlank(const Edge, Across: TAffineVector; Priority: Integer);
var
  First, Last: Integer;
  Axis: TAffineVector;
begin
  Axis := Across;
  if CountByPriority(Priority) > 0 then
  begin
    First := FirstIndexByPriority(1);
    Last := First + CountByPriority(Priority) - 1;
    ScaleVector(Axis, -1);
    ReflectGroups(First, Last);
    ArrangeGroups(Edge, Axis, First, Last, FlankWidth);
  end;
end;
{ @end $79C7BC }

{ @routine $79C83C TXFormationLogicBase_BuildGroupsInLeftFlank }
procedure TXFormationLogicBase.BuildGroupsInLeftFlank(const Edge, Across: TAffineVector; Priority: Integer);
var
  First, Last: Integer;
  Axis: TAffineVector;
begin
  Axis := Across;
  if CountByPriority(Priority) > 0 then
  begin
    First := FirstIndexByPriority(1);
    Last := First + CountByPriority(Priority) - 1;
    ArrangeGroups(Edge, Axis, First, Last, FlankWidth);
  end;
end;
{ @end $79C83C }

{ @routine $79C8A4 TXFormationLogicBase_ReflectGroups }
procedure TXFormationLogicBase.ReflectGroups(First, Last: Integer);
var
  I, J, RunLength: Integer;
begin
  I := First;
  while I < Last do
  begin
    for J := I to Last do
      if CurrentGroups.GetGroupByIndex(J).FStretchBrushGroupIndex <> CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex then Break;
    RunLength := J - I;
    for J := 0 to RunLength div 2 - 1 do CurrentGroups.Exchange(I + J, I + RunLength - 1 - J);
    I := I + RunLength;
  end;
end;
{ @end $79C8A4 }

{ @routine $79CAD8 TXFormationLogicBase_ArrangeGroups }
procedure TXFormationLogicBase.ArrangeGroups(const Origin, Across: TAffineVector; First, Last: Integer; Width: Single);
var
  Point, RowOrigin, Cursor, Desired: TAffineVector;
  // The nested routine fixes the parent-frame offsets. The types of unused locals are unknown.
  UnreferencedRowA, UnreferencedRowB, UnreferencedRowC: TAffineVector;
  Projected, NextOrigin, Alternate: TAffineVector;
  UnreferencedExtents: array[0..1] of Single;
  UnreferencedHeight: Single;
  FirstShift: TAffineVector;
  GroupWidth, GroupDepth, UnreferencedWidth: Single;
  Priority: Integer;
  UnreferencedDepth, RowDepth: Single;
  Group: TXGroup;
  Placed, FirstInRow, RowShifted: Boolean;
  I, WorldWidth, WorldHeight: Integer;
  SideStatus: TXCollisionTestState;

  // @nested $79C934 TransferToNewRow
  procedure TransferToNewRow; // @addr $79C934
  begin
    Cursor := VectorAdd(RowOrigin, VectorScale(Direction, -RowDepth - RowSpacing));
    RowOrigin := Cursor;
    if not RowShifted then
    begin
      RowShifted := True;
      FirstShift := RowOrigin;
    end;
    if UseCollision and (VectorDistance2D(FirstShift, Cursor) > MaximumSpan) then
    begin
      Group.FStretchBrushGroupTargetPosition := Position;
      Placed := True;
    end;
    Cursor := VectorAdd(Cursor, VectorScale(Across, GroupWidth / 2 + RowSpacing / 2));
    Desired := Cursor;
    Cursor := VectorSubtract(Cursor, VectorScale(Across, GroupWidth / 2));
    RowDepth := 0;
    FirstInRow := True;
  end;

begin
  if First > Last then Exit;
  Cursor := Origin;
  RowOrigin := Origin;
  RowDepth := 0;
  RowShifted := False;
  Priority := CurrentGroups.GetGroupByIndex(First).FPriority;
  FirstShift := NullVector;
  for I := First to Last do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    WorldWidth := TXWorld(Group.FCollisionInterface.World).Width;
    WorldHeight := TXWorld(Group.FCollisionInterface.World).Height;
    GroupWidth := StretchBrushGroupWidth(Group, 0);
    GroupDepth := StretchBrushGroupHeight(Group);
    Desired := VectorAdd(Cursor, VectorScale(Across, GroupWidth / 2 + RowSpacing / 2));
    Placed := False;
    FirstInRow := True;
    while not Placed do
    begin
      Placed := False;
      if Width > 0 then
        if (VectorDistance2D(RowOrigin, Cursor) + GroupWidth > Width) and (I > First) then TransferToNewRow;
      if Group.FCollisionInterface.TestMaskWithWorld(OSWGeometry.Floor(2 * Desired[0]) + WorldWidth div 2,
        OSWGeometry.Floor(2 * Desired[2]) + WorldHeight div 2) then
      begin
        Group.FStretchBrushGroupTargetPosition := Desired;
        RowShifted := False;
        AddVector(Cursor, VectorScale(Across, GroupWidth + RowSpacing));
        if GroupDepth > RowDepth then RowDepth := GroupDepth;
        Placed := True;
        FirstInRow := False;
      end
      else
      begin
        SideStatus := TestCollisionLine(Group, Desired, Across, MinimumSpan, Point);
        if not IsInRangeF(Point[0], -WorldWidth div 4, WorldWidth div 4) or
          not IsInRangeF(Point[2], -WorldHeight div 4, WorldHeight div 4) then
        begin
          if I > First then
          begin
            Projected := ProjectPointOnLine(Point, RowOrigin, Across);
            Projected := VectorAdd(Projected, VectorScale(Direction, -RowDepth - RowSpacing));
          end
          else
          begin
            Projected := ProjectPointOnLine(Point, Position, Across);
            case Priority of
              2:
                begin
                  NextOrigin := GetNextRowPosition(Position, Across, 0);
                  Alternate := GetNextRowPosition(Position, Across, 1);
                end;
              0:
                begin
                  NextOrigin := GetNextRowPosition(Position, Across, 2);
                  Alternate := GetNextRowPosition(Position, Across, 1);
                end;
              1:
                begin
                  NextOrigin := GetNextRowPosition(Position, Across, 0);
                  Alternate := GetNextRowPosition(Position, Across, 2);
                end;
            end;
            if PointLineDistance(NextOrigin, Position, Across) <
               PointLineDistance(Alternate, Position, Across) then
              NextOrigin := Alternate;
            if PointLineDistance(NextOrigin, Position, Across) < 0.000001 then
              NextOrigin := GetNextRowPosition(Position, Across, Priority);
            if (PointLineDistance(NextOrigin, Position, Across) < 0.000001) or
              not IsInRangeF(NextOrigin[0], -WorldWidth div 4, WorldWidth div 4) or
              not IsInRangeF(NextOrigin[2], -WorldHeight div 4, WorldHeight div 4) then
            begin
              CurrentGroups.Completed := False;
              Exit;
            end;
            Projected := VectorAdd(Projected, VectorScale(Direction, -PointLineDistance(NextOrigin, Position, Across)));
          end;
          TransferToNewRow;
        end
        else
        begin
          if (SideStatus = ctsNone) and
            ((FirstInRow and (MinimumSpan - RowSpacing > VectorDistance(RowOrigin, Point))) or
             (not FirstInRow and (MinimumSpan - RowSpacing >
                VectorDistance(CurrentGroups.GetGroupByIndex(I - 1).FStretchBrushGroupTargetPosition, Point)))) then
          begin
            if FormationCollisionLine(Group.FCollisionInterface, Point,
              VectorAdd(Point, VectorScale(Across, GroupWidth / 2)), Across, NextOrigin) then
              Point := NextOrigin;
            Group.FStretchBrushGroupTargetPosition := Point;
            RowShifted := False;
            Cursor := VectorAdd(Point, VectorScale(Across, GroupWidth / 2 + RowSpacing));
            if GroupDepth > RowDepth then RowDepth := GroupDepth;
            Placed := True;
            FirstInRow := False;
          end
          else TransferToNewRow;
        end;
      end;
    end;
  end;
end;
{ @end $79CAD8 }

{ @routine $79D220 TXFormationLogicBase_UpdateGroups }
procedure TXFormationLogicBase.UpdateGroups;
begin
end;
{ @end $79D220 }

{ @routine $79D224 TXFormationLogicBase_GetUncollidedPositionInRadius }
function TXFormationLogicBase.GetUncollidedPositionInRadius(var Point: TAffineVector): Boolean;
var
  Row, Column, FoundRow, FoundColumn: Integer;
  Path: TXPath;
  Width, Height, CellScale: Integer;
begin
  Result := True;
  Path := Collision.Path;
  Width := TXWorld(Collision.World).Width;
  Height := TXWorld(Collision.World).Height;
  CellScale := TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile;
  CellScale := Round(Sqrt(CellScale));
  if (-Width div CellScale) / 2 > Point[0] then
    Point[0] := 1 / CellScale / 2 + (-Width div CellScale) / 2;
  if (Width div CellScale) / 2 < Point[0] then
    Point[0] := (Width div CellScale) / 2 - 1 / CellScale / 2;
  if (-Height div CellScale) / 2 > Point[2] then
    Point[2] := 1 / CellScale / 2 + (-Height div CellScale) / 2;
  if (Height div CellScale) / 2 < Point[2] then
    Point[2] := (Height div CellScale) / 2 - 1 / CellScale / 2;
  Row := Height div 2 + OSWGeometry.Floor(CellScale * Point[2]);
  Column := Width div 2 + OSWGeometry.Floor(CellScale * Point[0]);
  Path.GetNearestCell(Row, Column, 7 * CellScale, FoundRow, FoundColumn);
  if (FoundRow <> Row) or (FoundColumn <> Column) then
  begin
    Point[0] := FoundColumn / CellScale - (Width div 2) / CellScale + 1 / CellScale / 2;
    Point[2] := FoundRow / CellScale - (Height div 2) / CellScale + 1 / CellScale / 2;
    Result := True;
  end;
  if (FoundRow = -1) and (FoundColumn = -1) then Result := False;
end;
{ @end $79D224 }

{ @routine $79D4D8 TXFormationLogicBase_SetDirection }
procedure TXFormationLogicBase.SetDirection;
var
  AverageAngle, HeadingAngle, WorldWidth, WorldHeight, Radius, Distance: Single;
  UnusedDistance: Single;
  AverageHeading, Cross, Center, Axis, Offset, TraceHit, Previous: TAffineVector;
  Cell: TPathPoint;
  Width, Height, Count, StartRow, StartColumn: Integer;
  Group: TXGroup;
  I: Integer;
  Waypoints: TAffineVectorList;
begin
  Width := TXWorld(Collision.World).Width;
  Height := TXWorld(Collision.World).Height;
  WorldWidth := Width / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  WorldHeight := Height / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  if not IsInRangeF(Position[0], -WorldWidth / 2, WorldWidth / 2) then Exit;
  if not IsInRangeF(Position[2], -WorldHeight / 2, WorldHeight / 2) then Exit;
  StartRow := OSWGeometry.Floor(2 * Position[2]) + Height div 2;
  StartColumn := OSWGeometry.Floor(2 * Position[0]) + Width div 2;

  SetVector(Center, NullVector);
  SetVector(AverageHeading, NullVector);
  AverageAngle := 0;
  Count := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    StretchBrushReset(Group);
    Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
    HeadingAngle := RadToDeg(ArcCos(VectorAngleCosine(ZVector, Group.TargetDirection)));
    Cross := VectorCrossProduct(Group.TargetDirection, ZVector);
    if Cross[1] >= 0 then HeadingAngle := 360 - HeadingAngle;
    AverageAngle := AverageAngle + HeadingAngle;
    Group.FStretchBrushGroupTargetPosition := Group.GetLastTrackPositionOrCenterFirstRow(CurrentGroups.AdditiveMode);
    AddVector(Center, Group.FStretchBrushGroupTargetPosition);
    AddVector(AverageHeading, Group.Direction);
    Inc(Count);
  end;
  AverageAngle := AverageAngle / Count;
  NormalizeAngle(AverageAngle);
  NormalizeVector(AverageHeading);
  ScaleVector(Center, 1 / Count);
  Offset := VectorSubtract(Position, Center);
  Offset[1] := 0;
  if VectorLength(Offset) < 0.000001 then Offset := XVector;
  Axis := VectorNormalize(VectorSubtract(Position, Center));
  Radius := GetGroupsRadius(Center, Offset, CurrentGroups);
  if not GetUncollidedPositionInRadius(Position) then
  begin
    Direction := VectorNormalize(Offset);
    Exit;
  end;
  if not GetUncollidedPositionInRadius(Center) then
  begin
    Direction := VectorNormalize(Offset);
    Exit;
  end;

  if CollisionLine(Collision, Center, Position, Axis, Previous) then
  begin
    Cell.X := OSWGeometry.Floor(2 * Center[0]) + Width div 2;
    Cell.Y := OSWGeometry.Floor(2 * Center[2]) + Height div 2;
    Collision.Path.FStartPoint := Cell;
    Cell.X := OSWGeometry.Floor(2 * Position[0]) + Width div 2;
    Cell.Y := OSWGeometry.Floor(2 * Position[2]) + Height div 2;
    Collision.Path.FEndPoint := Cell;
    if Collision.TestMaskWithWorld(Collision.Path.FStartPoint.X,
        Collision.Path.FStartPoint.Y) and
      Collision.TestMaskWithWorld(Collision.Path.FEndPoint.X,
        Collision.Path.FEndPoint.Y) then
    begin
      if Collision.Path.GetPath then
      begin
        Waypoints := TXWorld(Collision.World).FFormationWaypoints;
        Waypoints.SetCount(0);
        Collision.Path.BuildPathTrack(Waypoints);
        I := Waypoints.Count - 2;
        while I > 0 do
        begin
          if CurrentGroups.GetGroupByIndex(0).CheckLineSoft(
            Waypoints.Get(Waypoints.Count - 1), Waypoints.Get(I - 1), TraceHit) <> ctsNone then Break;
          I := I - 1;
        end;
        Offset := VectorSubtract(Waypoints.Get(Waypoints.Count - 1), Waypoints.Get(I));
      end
      else
      begin
        if VectorLength(Offset) > 0.000001 then Direction := VectorNormalize(Offset)
        else Direction := XVector;
        Exit;
      end;
    end
    else
    begin
      if VectorLength(Offset) > 0.000001 then Direction := VectorNormalize(Offset)
      else Direction := XVector;
      Exit;
    end;
  end;

  if VectorLength(Offset) < 0.00001 then
  begin
    Direction := XVector;
    Exit;
  end;
  Distance := VectorLength(VectorSubtract(Position, Center));
  NormalizeVector(Offset);
  HeadingAngle := RadToDeg(ArcCos(VectorAngleCosine(ZVector, Offset)));
  Cross := VectorCrossProduct(Offset, ZVector);
  if Cross[1] >= 0 then HeadingAngle := 360 - HeadingAngle;
  FReverseDirection := Abs(NormalizeDegAngle(AverageAngle - HeadingAngle)) > 90;
  if Distance > Radius then Direction := Offset
  else
  begin
    Direction := AverageHeading;
    if FReverseDirection then ScaleVector(Direction, -1);
    Direction := VectorCombine(Offset, Direction, Distance / Radius, 1 - Distance / Radius);
    NormalizeVector(Direction);
  end;
end;
{ @end $79D4D8 }

{ @routine $79DCC4 TXFormationLogicBase_SetGroupsDirections }
procedure TXFormationLogicBase.SetGroupsDirections;
var
  I: Integer;
  Group: TXGroup;
  Axis: TAffineVector;
  Heading: Single;
begin
  Heading := DirectionToAngle(Direction);
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Group.FStretchBrushGroupTargetAngle := Heading - 180;
    Axis := Direction;
    RotateVector(Axis, YVector, Pi / 2);
    Group.FStretchBrushGroupTargetDirection := Axis;
  end;
end;
{ @end $79DCC4 }

{ @routine $79DD60 TXFormationLogicBase_CheckExit }
function TXFormationLogicBase.CheckExit: Boolean;
var
  GridWidth, GridHeight: Integer;
  Width, Height: Single;
begin
  Result := False;
  if CurrentGroups.GetGroupsCount = 0 then
  begin
    Result := True;
    Exit;
  end;
  GridWidth := TXWorld(Collision.World).Width;
  GridHeight := TXWorld(Collision.World).Height;
  Width := GridWidth / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  Height := GridHeight / Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile);
  if not IsInRangeF(Position[0], -Width / 2, Width / 2) or not IsInRangeF(Position[2], -Height / 2, Height / 2) then Result := True;
  if not Collision.TestMaskWithWorld(OSWGeometry.Floor(2 * Position[0] + GridWidth div 2),
    OSWGeometry.Floor(2 * Position[2] + GridHeight div 2)) then Result := True;
end;
{ @end $79DD60 }

{ @routine $79DEB0 TXFormationLogicBase_CollisionLine }
function TXFormationLogicBase.CollisionLine(CollisionInterface: TXCollisionInterface;
  const Start, Finish, Axis: TAffineVector; var Previous: TAffineVector): Boolean;
var
  Distance: Single;
  TraceStart, TraceAxis, Hit: TAffineVector;
begin
  Distance := VectorNorm(VectorSubtract(Finish, Start));
  if Distance > 0.00001 then
    Distance := Sqrt(Distance)
  else
  begin
    Result := False;
    Previous := Start;
    Exit;
  end;
  TraceStart := Start;
  TraceAxis := Axis;
  Result := CollisionInterface.TestLineSoft(TraceStart, TraceAxis, Distance, Previous, Hit) <> ctsNone;
  if not Result then Previous := VectorAdd(Start, VectorScale(Axis, Distance));
end;
{ @end $79DEB0 }

{ @routine $79DF90 TXFormationLogicBase_GetGroupsRadius }
function TXFormationLogicBase.GetGroupsRadius(const Center, Axis: TAffineVector;
  Groups: TXStretchGroupCollection): Single;
var
  Depth, Width, Distance: Single;
  Index: Integer;
  Edge: TAffineVector;
  Group: TXGroup;
begin
  Result := -3.4e38;
  for Index := 0 to Groups.GetGroupsCount - 1 do
  begin
    Group := Groups.GetGroupByIndex(Index);
    Width := StretchBrushGroupWidth(Group, 0);
    Depth := StretchBrushGroupHeight(Group);
    Distance := VectorDistance(Center, Group.FStretchBrushGroupTargetPosition);
    if Distance > Result then Result := Distance;
    Edge := VectorAdd(Group.FStretchBrushGroupTargetPosition,
      VectorScale(Group.FStretchBrushGroupTargetDirection, Width / 2));
    Distance := VectorDistance(Center, Edge);
    if Distance > Result then Result := Distance;
    Edge := VectorAdd(Group.FStretchBrushGroupTargetPosition,
      VectorScale(Group.FStretchBrushGroupTargetDirection, -Width / 2));
    Distance := VectorDistance(Center, Edge);
    if Distance > Result then Result := Distance;
  end;
end;
{ @end $79DF90 }

{ @routine $79E0BC TXFormationLogicBase_Process }
procedure TXFormationLogicBase.Process(Groups: TXStretchGroupCollection);
var
  I: Integer;
  Group: TXGroup;
  Across, Cross: TAffineVector;
  Angle: Single;
  GridWidth, GridHeight: Integer;
begin
  for I := 0 to Groups.GetGroupsCount - 1 do
  begin
    Groups.GetGroupByIndex(I).FStretchBrushTrackMode := Groups.AdditiveMode;
    Groups.GetGroupByIndex(I).FStretchBrushGroupWallMode := False;
  end;
  for I := 0 to Groups.GetGroupsCount - 1 do
    Groups.GetGroupByIndex(I).FPositionChanged := True;
  if (Collision.World = nil) or TXWorld(Collision.World).PathGridDirty then
  begin
    Collision.SetWorld(TXPlayer(Groups.Owner).GetWorld);
    GridWidth := TXWorld(Collision.World).Width;
    GridHeight := TXWorld(Collision.World).Height;
    Collision.Path.ClearMapCells(0, 0, GridHeight, GridWidth);
    TXWorld(Collision.World).PathGridDirty := False;
  end;
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  CalcBoundingWidth;
  if Groups.GetGroupsCount = 0 then Exit;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if (Group.FPriority <> 0) and (Group.FPriority <> 2) and (Group.FPriority <> 1) and (Group.FPriority <> 3) then
      Group.FPriority := 0;
    if Group.GetCountGameObjects <= 0 then CurrentGroups.DeleteGroup(I);
  end;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    StretchBrushReset(Group);
    Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
  end;
  UpdateGroups;
  GetUncollidedPositionInRadius(Position);
  if not UseDirection then SetDirection
  else
    for I := 0 to CurrentGroups.GetGroupsCount - 1 do
      CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupTargetPosition :=
        CurrentGroups.GetGroupByIndex(I).GetLastTrackPositionOrCenterFirstRow(CurrentGroups.AdditiveMode);
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  SortGroupsByPriority;
  SortByDistance(Across);
  Angle := RadToDeg(ArcCos(VectorAngleCosine(XVector, Across)));
  Cross := VectorCrossProduct(Across, XVector);
  if Cross[1] >= 0 then Angle := 360 - Angle;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Group.FStretchBrushGroupTargetAngle := Angle - 180;
  end;
end;
{ @end $79E0BC }

{ @routine $79E360 TXFormationLogicBase_CalcBoundingWidth }
procedure TXFormationLogicBase.CalcBoundingWidth;
var
  MainArea, FlankArea: Single;
  I: Integer;
begin
  if FMaxWidth > 0 then
  begin
    MainArea := 0;
    FlankArea := 0;
    for I := 0 to CurrentGroups.GetGroupsCount - 1 do
      with CurrentGroups.GetGroupByIndex(I) do
      begin
        if FPriority = 1 then
          FlankArea := GameObjectsGrid.Width * MinX * MinY * GameObjectsGrid.Height + FlankArea
        else
          MainArea := GameObjectsGrid.Width * MinX * MinY * GameObjectsGrid.Height + MainArea;
      end;
    RowWidth := FMaxWidth * MainArea / (MainArea + FlankArea);
    FlankWidth := FMaxWidth * FlankArea / (MainArea + FlankArea);
  end
  else
  begin
    RowWidth := 0;
    FlankWidth := 0;
  end;
end;
{ @end $79E360 }

procedure TXFormationLogicBase.SetGroupStretchBrushWidth(Group: TXGroup; Width: Single);
var
  Columns: Integer;
begin
  if Width > 0 then
  begin
    Columns := OSWGeometry.Floor(Width / Group.MinX);
    Columns := MaxInteger(Columns, Group.GameObjectsGrid.MinimumColumns);
    if IsInRange(Columns, Group.GameObjectsGrid.MinimumColumns, Group.GameObjectsGrid.MaximumColumns) then
      Group.FStretchBrushGroupCols := Columns;
  end;
end;

{ @routine $79E428 TXFormationLogicClassicDefence_Process }
procedure TXFormationLogicClassicDefence.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 2, RowWidth);
  Center := GetNextRowPosition(Position, Across, 2);
  BuildGroupsInCenter(Center, Across, 0, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 0);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if CountByPriority(0) + CountByPriority(2) = 0 then Center := ThirdOrigin
  else if CountByPriority(0) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Right) < VectorDistance(Center, Right2) then Right := Right2;
    if VectorDistance(Center, Right) < VectorDistance(Center, Right3) then Right := Right3;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left2) then Left := Left2;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left3) then Left := Left3;
    BuildGroupsInFlanks(Right, Left, Across, 1);
  end;
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79E428 }

{ @routine $79E6F0 TXFormationLogicClassicAttack_Process }
procedure TXFormationLogicClassicAttack.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 0, RowWidth);
  Center := GetNextRowPosition(Position, Across, 0);
  BuildGroupsInCenter(Center, Across, 2, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 2);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if (CountByPriority(0) = 0) and (CountByPriority(2) = 0) then Center := ThirdOrigin
  else if CountByPriority(2) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Right) < VectorDistance(Center, Right2) then Right := Right2;
    if VectorDistance(Center, Right) < VectorDistance(Center, Right3) then Right := Right3;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left2) then Left := Left2;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left3) then Left := Left3;
    BuildGroupsInFlanks(Right, Left, Across, 1);
  end;
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79E6F0 }

{ @routine $79E9BC TXFormationLogicDeepDefence_Process }
procedure TXFormationLogicDeepDefence.Process(Groups: TXStretchGroupCollection);
var
  Center, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 2, FMaxWidth);
  Center := GetNextRowPosition(Position, Across, 2);
  BuildGroupsInCenter(Center, Across, 0, FMaxWidth);
  if CountByPriority(0) = 0 then Center := GetNextRowPosition(Position, Across, 2);
  Center := GetNextRowPosition(Center, Across, 0);
  BuildGroupsInCenter(Center, Across, 1, FMaxWidth);
  Center := GetNextRowPosition(Center, Across, 1);
  BuildGroupsInCenter(Center, Across, 3, FMaxWidth);
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79E9BC }

{ @routine $79EB00 TXFormationLogicDeepAttack_Process }
procedure TXFormationLogicDeepAttack.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2: TAffineVector;
  Center, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 1, FMaxWidth);
  Center := GetNextRowPosition(Position, Across, 1);
  BuildGroupsInCenter(Center, Across, 0, FMaxWidth);
  if CountByPriority(0) = 0 then Center := GetNextRowPosition(Position, Across, 1);
  Center := GetNextRowPosition(Center, Across, 0);
  BuildGroupsInCenter(Center, Across, 2, FMaxWidth);
  Center := GetNextRowPosition(Center, Across, 2);
  BuildGroupsInCenter(Center, Across, 3, FMaxWidth);
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79EB00 }

{ @routine $79EC44 TXFormationLogicRightFlankDefence_Process }
procedure TXFormationLogicRightFlankDefence.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 2, RowWidth);
  Center := GetNextRowPosition(Position, Across, 2);
  BuildGroupsInCenter(Center, Across, 0, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 0);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if (CountByPriority(0) = 0) and (CountByPriority(2) = 0) then Center := ThirdOrigin
  else if CountByPriority(0) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Right) < VectorDistance(Center, Right2) then Right := Right2;
    if VectorDistance(Center, Right) < VectorDistance(Center, Right3) then Right := Right3;
    BuildGroupsInRightFlank(Right, Across, 1);
  end;
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79EC44 }

{ @routine $79EE88 TXFormationLogicRightFlankAttack_Process }
procedure TXFormationLogicRightFlankAttack.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 0, RowWidth);
  Center := GetNextRowPosition(Position, Across, 0);
  BuildGroupsInCenter(Center, Across, 2, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 2);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if CountByPriority(0) + CountByPriority(2) = 0 then Center := ThirdOrigin
  else if CountByPriority(2) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Right) < VectorDistance(Center, Right2) then Right := Right2;
    if VectorDistance(Center, Right) < VectorDistance(Center, Right3) then Right := Right3;
    BuildGroupsInRightFlank(Right, Across, 1);
    SetGroupsDirections;
  end;
  Groups.Completed := True;
end;
{ @end $79EE88 }

{ @routine $79F0D0 TXFormationLogicLeftFlankDefence_Process }
procedure TXFormationLogicLeftFlankDefence.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 2, RowWidth);
  Center := GetNextRowPosition(Position, Across, 2);
  BuildGroupsInCenter(Center, Across, 0, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 0);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if CountByPriority(0) + CountByPriority(2) = 0 then Center := ThirdOrigin
  else if CountByPriority(0) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Left) < VectorDistance(Center, Left2) then Left := Left2;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left3) then Left := Left3;
    BuildGroupsInLeftFlank(Left, Across, 1);
  end;
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79F0D0 }

{ @routine $79F318 TXFormationLogicLeftFlankAttack_Process }
procedure TXFormationLogicLeftFlankAttack.Process(Groups: TXStretchGroupCollection);
var
  Right, Left, Right2, Left2, Right3, Left3, Center, ThirdOrigin, Across: TAffineVector;
  UnreferencedRowLocals: array[0..7] of Byte;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  CurrentGroups.Completed := True;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  BuildGroupsInCenter(Position, Across, 0, RowWidth);
  Center := GetNextRowPosition(Position, Across, 0);
  BuildGroupsInCenter(Center, Across, 2, RowWidth);
  ThirdOrigin := GetNextRowPosition(Center, Across, 2);
  BuildGroupsInCenter(ThirdOrigin, Across, 3, RowWidth);
  if CountByPriority(0) + CountByPriority(2) = 0 then Center := ThirdOrigin
  else if CountByPriority(2) = 0 then Center := Position;
  if CountByPriority(0) + CountByPriority(2) + CountByPriority(3) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Center, Across, 0, Right, Left);
    GetFlanksPositions(Center, Across, 2, Right2, Left2);
    GetFlanksPositions(Center, Across, 3, Right3, Left3);
    if VectorDistance(Center, Left) < VectorDistance(Center, Left2) then Left := Left2;
    if VectorDistance(Center, Left) < VectorDistance(Center, Left3) then Left := Left3;
    BuildGroupsInLeftFlank(Left, Across, 1);
  end;
  SetGroupsDirections;
  Groups.Completed := True;
end;
{ @end $79F318 }

{ @routine $79F564 TXFormationLogicLine_SortByDistance }
procedure TXFormationLogicLine.SortByDistance(const Across: TAffineVector);
var
  I: Integer;
  Group: TXGroup;
  Projection: TAffineVector;
begin
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    Projection := ProjectPointOnLine(Group.FStretchBrushGroupTargetPosition, Position, Across);
    Group.FTagFloat := VectorDistance(Projection, Position);
  end;
  I := 0;
  while I < CurrentGroups.GetGroupsCount - 1 do
  begin
    if CurrentGroups.GetGroupByIndex(I).FTagFloat > CurrentGroups.GetGroupByIndex(I + 1).FTagFloat then
    begin
      CurrentGroups.Exchange(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
  I := 0;
  while I < CurrentGroups.GetGroupsCount - 1 do
  begin
    if (CurrentGroups.GetGroupByIndex(I).FPriority = 1) and (CurrentGroups.GetGroupByIndex(I + 1).FPriority <> 1) then
    begin
      CurrentGroups.Exchange(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;
{ @end $79F564 }

{ @routine $79F668 TXFormationLogicLine_BuildInfantryGroupsInCenter }
procedure TXFormationLogicLine.BuildInfantryGroupsInCenter(const Origin, Across: TAffineVector; Width: Single);
var
  First, Last, PriorityIndex: Integer;
  Axis: TAffineVector;
begin
  Axis := Across;
  PriorityIndex := FirstIndexByPriority(1);
  if PriorityIndex > 0 then
  begin
    First := 0;
    Last := (PriorityIndex - 1) div 2 + (PriorityIndex - 1) mod 2 - 1;
    ScaleVector(Axis, -1);
    ArrangeGroups(Origin, Axis, First, Last, Width / 2);
    First := Last + 1;
    Last := PriorityIndex - 1;
    ScaleVector(Axis, -1);
    ArrangeGroups(Origin, Axis, First, Last, Width / 2);
  end;
end;
{ @end $79F668 }

{ @routine $79F734 TXFormationLogicLine_Process }
procedure TXFormationLogicLine.Process(Groups: TXStretchGroupCollection);
var
  Center, ThirdOrigin, Across, Right, Left, Right2, Left2: TAffineVector;
  UnreferencedRowLocals: array[0..7] of Byte;
begin
  inherited Process(Groups);
  if CheckExit then Exit;
  Across := Direction;
  RotateVector(Across, YVector, -Pi / 2);
  SortByDistance(Across);
  CurrentGroups.Completed := True;
  BuildInfantryGroupsInCenter(Position, Across, RowWidth);
  if CountByPriority(0) + CountByPriority(2) = 0 then
    BuildGroupsInCenter(Position, Across, 1, FMaxWidth)
  else
  begin
    GetFlanksPositions(Position, Across, 0, Right, Left);
    GetFlanksPositions(Position, Across, 2, Right2, Left2);
    if VectorDistance(Position, Right) < VectorDistance(Position, Right2) then Right := Right2;
    if VectorDistance(Position, Left) < VectorDistance(Position, Left2) then Left := Left2;
    BuildGroupsInFlanks(Right, Left, Across, 1);
  end;
  SetGroupsDirections;
end;
{ @end $79F734 }

{ @routine $79F8A0 TXFormationLogicAntiCover_GetSortedGroups }
function TXFormationLogicAntiCover.GetSortedGroups(Index: Integer): TXGroup;
begin
  Result := FPlacementGroups.GetGroupByIndex(Index);
end;
{ @end $79F8A0 }

{ @routine $79F8AC TXFormationLogicAntiCover_Create }
constructor TXFormationLogicAntiCover.Create;
begin
  inherited Create;
  FPlacementGroups := TXStretchGroupCollection.Create(nil);
  FMinRow := High(Integer);
  FMinColumn := High(Integer);
  FMaxRow := -High(Integer);
  FMaxColumn := -High(Integer);
  FSearchLayer := 1;
end;
{ @end $79F8AC }

{ @routine $79F918 TXFormationLogicAntiCover_Destroy }
destructor TXFormationLogicAntiCover.Destroy;
begin
  FPlacementGroups.Destroy;
  inherited Destroy;
end;
{ @end $79F918 }

{ @routine $79F948 TXFormationLogicAntiCover_SortGroupsByLastMovementTime }
procedure TXFormationLogicAntiCover.SortGroupsByLastMovementTime;
var
  I, J, FirstCorrected: Integer;
begin
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    for J := I + 1 to FPlacementGroups.GetGroupsCount - 1 do
      if FPlacementGroups.GetGroupByIndex(J).FLastMovementTime >
         FPlacementGroups.GetGroupByIndex(I).FLastMovementTime then
        FPlacementGroups.Exchange(I, J);
  FirstCorrected := 0;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    if GetSortedGroups(I).FPosCorrected then
    begin
      FPlacementGroups.Exchange(I, FirstCorrected);
      Inc(FirstCorrected);
    end;
end;
{ @end $79F948 }

function TXFormationLogicAntiCover.IsGroupInSortedGroups(Group: TXGroup): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    if GetSortedGroups(I) = Group then
    begin
      Result := True;
      Break;
    end;
end;

{ @routine $79F9FC TXFormationLogicAntiCover_IsRightPosition }
function TXFormationLogicAntiCover.IsRightPosition(Position, Direction: TAffineVector;
  Group: TXGroup; var BlockingGroup: TXGroup): Boolean;
var
  WorldHeight: Integer;
  Extension, CrossX, CrossZ: Single;
  GroupDirection, OtherDirection, WallStart, WallFinish, GetDirectionByBlueComponent: TAffineVector;
  WallObject: TObject;
  I, CellScale: Integer;
begin
  Result := True;
  I := TXWorld(Collision.World).Width;
  WorldHeight := TXWorld(Collision.World).Height;
  CellScale := Round(Sqrt(TXProject(TXPlayer(CurrentGroups.Owner).FOwner.Project).FMap.CellsPerTile));
  I := OSWGeometry.Floor(CellScale * Position[0]) + I div 2;
  CellScale := OSWGeometry.Floor(CellScale * Position[2]) + WorldHeight div 2;
  if not Collision.TestMaskWithWorld(I, CellScale) then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    if GetSortedGroups(I).GetCountGameObjects > 0 then
      if GetSortedGroups(I) <> Group then
      begin
        GroupDirection[0] := -Sin(OSWGeometry.DegToRad(Group.FStretchBrushGroupTargetAngle));
        GroupDirection[1] := 0;
        GroupDirection[2] := -Cos(OSWGeometry.DegToRad(Group.FStretchBrushGroupTargetAngle));
        OtherDirection[0] := -Sin(OSWGeometry.DegToRad(GetSortedGroups(I).FStretchBrushGroupTargetAngle));
        OtherDirection[1] := 0;
        OtherDirection[2] := -Cos(OSWGeometry.DegToRad(GetSortedGroups(I).FStretchBrushGroupTargetAngle));
        if GetSortedGroups(I).FPosCorrected or (GetSortedGroups(I).FTag > -1) then
          if Group.IsIntersection(Position, GetSortedGroups(I).FStretchBrushGroupTargetPosition,
            Direction, OtherDirection, GetSortedGroups(I)) then
          begin
            Result := False;
            BlockingGroup := GetSortedGroups(I);
            Exit;
          end;
      end;
  WallStart := Position;
  WallStart[1] := WallStart[1] + 100;
  if TXProject(TXPlayer(Group.GetPlayer).FOwner.Project).RayTrace(
    nil, WallStart, Position, WallObject, WallFinish) and TXGameObject(WallObject).GetBVRayCastIntersectEnabled then
  begin
    BlockingGroup := nil;
    Result := False;
    Exit;
  end;
  with TXWallConstructor(TXProject(TXPlayer(Group.GetPlayer).FOwner.Project).WallConstructor) do
    for I := 0 to CastleWalls.Count - 1 do
    begin
      WallStart := TXCastleWall(CastleWalls[I]).Start;
      WallFinish := TXCastleWall(CastleWalls[I]).Finish;
      GetDirectionByBlueComponent := VectorSubtract(WallFinish, WallStart);
      NormalizeVector(GetDirectionByBlueComponent);
      Extension := TXCastleWall(CastleWalls[I]).Block.FSize;
      Extension := 2 * Extension;
      WallStart := VectorSubtract(WallStart, VectorScale(GetDirectionByBlueComponent, Extension));
      WallFinish := VectorAdd(WallFinish, VectorScale(GetDirectionByBlueComponent, Extension));
      if LineIntersection(WallStart[0], WallStart[2], WallFinish[0], WallFinish[2],
        Position[0], Position[2], Group.TargetPosition[0], Group.TargetPosition[2],
        CrossX, CrossZ) then
      begin
        BlockingGroup := nil;
        Result := False;
        Exit;
      end;
    end;
end;
{ @end $79F9FC }

{ @routine $79FD94 TXFormationLogicAntiCover_PutGroup }
procedure TXFormationLogicAntiCover.PutGroup(Group: TXGroup);
var
  Width, Depth: Single;
  Heading, Across: TAffineVector;
  Quad: TQuad;
begin
  Width := Group.GameObjectsGrid.Width * Group.MinX;
  Depth := Group.GameObjectsGrid.Height * Group.MinY;
  Heading[0] := -Sin(OSWGeometry.DegToRad(Group.FStretchBrushGroupTargetAngle));
  Heading[1] := 0;
  Heading[2] := -Cos(OSWGeometry.DegToRad(Group.FStretchBrushGroupTargetAngle));
  Across := Heading;
  RotateVector(Across, YVector, Pi / 2);
  Quad[0] := VectorAdd(Group.FStretchBrushGroupTargetPosition, VectorScale(Across, Width / 2));
  Quad[1] := VectorAdd(Quad[0], VectorScale(Heading, -Depth));
  Quad[2] := VectorAdd(Quad[1], VectorScale(Across, -Width));
  Quad[3] := VectorAdd(Quad[2], VectorScale(Heading, Depth));
  Collision.Path.PutQuad(Quad, FMinRow, FMinColumn, FMaxRow, FMaxColumn);
end;
{ @end $79FD94 }

{ @routine $79FF4C TXFormationLogicAntiCover_CalculateRightPos }
function TXFormationLogicAntiCover.CalculateRightPos(Group, Other: TXGroup; Direction: TAffineVector;
  Depth: Integer): Boolean;
var
  OtherWidth, OtherLength, GroupWidth, GroupLength: Single;
  Position, Across, OriginalPosition, BlockingDirection: TAffineVector;
  Sides: array[0..3] of TXRelativeQuarter;
  BlockingGroups: array[0..3] of TXGroup;
  I: Integer;
begin
  Result := False;
  if Other = nil then Exit;
  for I := 0 to High(BlockingGroups) do BlockingGroups[I] := nil;
  if not Other.CircularBuilded then
  begin
    OtherWidth := Other.GameObjectsGrid.Width * Other.MinX;
    OtherLength := Other.GameObjectsGrid.Height * Other.MinY;
  end
  else
  begin
    OtherWidth := Other.GetCircularRadius * 2;
    OtherLength := OtherWidth;
  end;
  if not Group.CircularBuilded then
  begin
    GroupWidth := Group.GameObjectsGrid.Width * Group.MinX;
    GroupLength := Group.GameObjectsGrid.Height * Group.MinY;
  end
  else
  begin
    GroupWidth := Group.GetCircularRadius * 2;
    GroupLength := GroupWidth;
  end;
  Across := Direction;
  RotateVector(Across, YVector, Pi / 2);
  Sides[0] := Other.GetRelativeQuarterPointExt(Group.Position[0], Group.Position[2], 30);
  case Sides[0] of
    rqLeft:
      begin
        Sides[1] := rqRight;
        Sides[2] := rqFront;
        Sides[3] := rqBack;
      end;
    rqRight:
      begin
        Sides[1] := rqLeft;
        Sides[2] := rqFront;
        Sides[3] := rqBack;
      end;
    rqBack:
      begin
        Sides[1] := rqFront;
        Sides[2] := rqLeft;
        Sides[3] := rqRight;
      end;
    rqFront:
      begin
        Sides[1] := rqBack;
        Sides[2] := rqLeft;
        Sides[3] := rqRight;
      end;
  end;
  for I := 0 to High(Sides) do
  begin
    case Sides[I] of
      rqLeft: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Across, -(OtherWidth / 2 + GroupWidth / 2 + RowSpacing)));
      rqRight: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Across, OtherWidth / 2 + GroupWidth / 2 + RowSpacing));
      rqBack: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Direction, -(OtherLength + RowSpacing)));
      rqFront: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Direction, GroupLength + RowSpacing));
    end;
    if IsRightPosition(Position, Direction, Group, BlockingGroups[I]) then
    begin
      Group.FStretchBrushGroupTargetPosition := Position;
      Group.FStretchBrushGroupTargetAngle := RadToDeg(AngleBySinCos(-Direction[0], -Direction[2]));
      Group.FStretchBrushGroupTargetDirection := Across;
      PutGroup(Group);
      Group.FTagFloat := 0;
      Result := True;
      Exit;
    end;
  end;

  case Sides[0] of
    rqLeft: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
         VectorScale(Across, -(OtherWidth / 2 + GroupWidth / 2 + RowSpacing)));
    rqRight: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
         VectorScale(Across, OtherWidth / 2 + GroupWidth / 2 + RowSpacing));
    rqBack: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
         VectorScale(Direction, -(OtherLength + RowSpacing)));
    rqFront: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
         VectorScale(Direction, GroupLength + RowSpacing));
  end;
  OriginalPosition := Group.FStretchBrushGroupTargetPosition;
  for I := 0 to High(Sides) do
  begin
    case Sides[I] of
      rqLeft: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Across, -(OtherWidth / 2 + GroupWidth / 2 + RowSpacing)));
      rqRight: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Across, OtherWidth / 2 + GroupWidth / 2 + RowSpacing));
      rqBack: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Direction, -(OtherLength + RowSpacing)));
      rqFront: Position := VectorAdd(Other.FStretchBrushGroupTargetPosition,
           VectorScale(Direction, GroupLength + RowSpacing));
    end;
    Group.FStretchBrushGroupTargetPosition := Position;
    if (BlockingGroups[I] <> nil) and (Depth + 1 < 3) then
    begin
      BlockingDirection[0] := -Sin(OSWGeometry.DegToRad(BlockingGroups[I].FStretchBrushGroupTargetAngle));
      BlockingDirection[1] := 0;
      BlockingDirection[2] := -Cos(OSWGeometry.DegToRad(BlockingGroups[I].FStretchBrushGroupTargetAngle));
      Across := BlockingDirection;
      RotateVector(Across, YVector, Pi / 2);
      if CalculateRightPos(Group, BlockingGroups[I], BlockingDirection, Depth + 1) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;
{ @end $79FF4C }

{ @routine $7A0548 TXFormationLogicAntiCover_Process }
procedure TXFormationLogicAntiCover.Process(Groups: TXStretchGroupCollection);
var
  Selected, Chosen: TXGroup;
  SelectedIndex, I: Integer;
  Heading, Across, GroupDirection, OtherDirection, GroupPosition, OtherPosition: TAffineVector;
  RecentTime: Single;
  NeedsPlacement: Boolean;
  GridWidth, GridHeight: Integer;
begin
  for I := 0 to Groups.GetGroupsCount - 1 do
  begin
    Groups.GetGroupByIndex(I).FPositionChanged := False;
    Groups.GetGroupByIndex(I).FStretchBrushGroupWallMode := False;
    Selected := Groups.GetGroupByIndex(I).GetMinDistHandleToFriendGroup;
  end;
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  if Groups.GetGroupsCount < 1 then Exit;
  if (Collision.World = nil) or TXWorld(Collision.World).PathGridDirty then
  begin
    Collision.SetWorld(TXPlayer(Groups.Owner).GetWorld);
    GridWidth := TXWorld(Collision.World).Width;
    GridHeight := TXWorld(Collision.World).Height;
    Collision.Path.ClearMapCells(0, 0, GridHeight, GridWidth);
    TXWorld(Collision.World).PathGridDirty := False;
  end;
  FMinRow := High(Integer);
  FMinColumn := High(Integer);
  FMaxRow := -High(Integer);
  FMaxColumn := -High(Integer);
  FSearchLayer := 1;
  FPlacementGroups.ClearGroups;
  for I := 0 to Groups.GetGroupsCount - 1 do
  begin
    FPlacementGroups.AddGroup(Groups.GetGroupByIndex(I));
    Groups.GetGroupByIndex(I).FTag := -1;
  end;
  NeedsPlacement := False;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    if not GetSortedGroups(I).FPosCorrected then
    begin
      NeedsPlacement := True;
      Break;
    end;
  if not NeedsPlacement then Exit;
  SortGroupsByLastMovementTime;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
  begin
    GetSortedGroups(I).FastCalcCentralPosition;
    Chosen := GetSortedGroups(I);
    StretchBrushReset(Chosen);
    GroupDirection := GetSortedGroups(I).TargetDirection;
    GetSortedGroups(I).FStretchBrushGroupTargetAngle :=
      RadToDeg(AngleBySinCos(-GroupDirection[0], -GroupDirection[2]));
    if not GetSortedGroups(I).CircularBuilded then
      GetSortedGroups(I).FStretchBrushGroupTargetPosition :=
        GetSortedGroups(I).GetLastTrackPositionOrCenterFirstRow(CurrentGroups.AdditiveMode)
    else
      GetSortedGroups(I).FStretchBrushGroupTargetPosition :=
        GetSortedGroups(I).GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
    Across := GroupDirection;
    RotateVector(Across, YVector, Pi / 2);
    GetSortedGroups(I).FStretchBrushGroupTargetDirection := Across;
    Chosen.FStretchBrushGroupCols := Chosen.GameObjectsGrid.Width;
  end;
  for I := 0 to TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).Count - 1 do
    if (FPlacementGroups.IndexOf(TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).GetItems(I)) = -1)
      and (TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).GetItems(I).MovementGameObjects = 0) then
    begin
      TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).GetItems(I).FastCalcCentralPosition;
      FPlacementGroups.AddGroup(TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).GetItems(I));
      TXGroups(TXPlayer(CurrentGroups.Owner).FGroups).GetItems(I).FTag := 1;
    end;
  FPlacementGroups.CopyToTemporary;
  RecentTime := -3.4e38;
  Selected := nil;
  for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
    if GetSortedGroups(I).FPosCorrected and (GetSortedGroups(I).FTag = -1) then
    begin
      Selected := GetSortedGroups(I);
      Break;
    end;
  if Selected = nil then
    for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
      if (GetSortedGroups(I).FTag = -1)
        and (GetSortedGroups(I).FLastMovementTime > RecentTime) then
      begin
        RecentTime := GetSortedGroups(I).FLastMovementTime;
        Selected := GetSortedGroups(I);
      end;
  Heading := Selected.TargetDirection;
  Across := Heading;
  RotateVector(Across, YVector, Pi / 2);
  Selected.FTag := 0;
  Selected.FStretchBrushGroupTargetAngle := RadToDeg(AngleBySinCos(-Heading[0], -Heading[2]));
  Selected.FStretchBrushGroupTargetDirection := Across;
  PutGroup(Selected);
  NeedsPlacement := True;
  while NeedsPlacement do
  begin
    Chosen := nil;
    for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
      if GetSortedGroups(I).FTag = 0 then
      begin
        Chosen := GetSortedGroups(I);
        SelectedIndex := I;
        Break;
      end;
    if Chosen = nil then
      for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
        if GetSortedGroups(I).FPosCorrected and (GetSortedGroups(I).FTag = -1) then
        begin
          Chosen := GetSortedGroups(I);
          SelectedIndex := I;
          Selected := Chosen;
          Heading := Selected.TargetDirection;
          Across := Heading;
          RotateVector(Across, YVector, Pi / 2);
          Break;
        end;
    if Chosen = nil then
      for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
        if (GetSortedGroups(I).FTag = -1) and not GetSortedGroups(I).FPosCorrected then
        begin
          Chosen := GetSortedGroups(I);
          SelectedIndex := I;
          Selected := Chosen;
          Heading := Selected.TargetDirection;
          Across := Heading;
          RotateVector(Across, YVector, Pi / 2);
          Break;
        end;
    if (Chosen = nil) or (Chosen.GetCountGameObjects = 0) then Break;
    for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
      if (I <> SelectedIndex) and (GetSortedGroups(I).GetCountGameObjects > 0)
        and (GetSortedGroups(I).FTag = -1) and not GetSortedGroups(I).FPosCorrected then
      begin
        GroupDirection[0] := -Sin(OSWGeometry.DegToRad(Chosen.FStretchBrushGroupTargetAngle));
        GroupDirection[1] := 0;
        GroupDirection[2] := -Cos(OSWGeometry.DegToRad(Chosen.FStretchBrushGroupTargetAngle));
        OtherDirection[0] := -Sin(OSWGeometry.DegToRad(GetSortedGroups(I).FStretchBrushGroupTargetAngle));
        OtherDirection[1] := 0;
        OtherDirection[2] := -Cos(OSWGeometry.DegToRad(GetSortedGroups(I).FStretchBrushGroupTargetAngle));
        if not Chosen.CircularBuilded then
          GroupPosition := Chosen.FStretchBrushGroupTargetPosition
        else GroupPosition := Chosen.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
        if not GetSortedGroups(I).CircularBuilded then
          OtherPosition := GetSortedGroups(I).FStretchBrushGroupTargetPosition
        else OtherPosition := GetSortedGroups(I).GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
        if Chosen.IsIntersection(GroupPosition, OtherPosition, GroupDirection, OtherDirection, GetSortedGroups(I)) then
        begin
          if CalculateRightPos(GetSortedGroups(I), Chosen, Heading, 0) then
            GetSortedGroups(I).FPositionChanged := True;
          GetSortedGroups(I).FTag := 0;
        end;
      end;
    Chosen.FTag := 1;
    NeedsPlacement := False;
    for I := 0 to FPlacementGroups.GetGroupsCount - 1 do
      if GetSortedGroups(I).FTag < 1 then
      begin
        NeedsPlacement := True;
        Break;
      end;
  end;
  CurrentGroups.Completed := True;
  for I := Groups.GetGroupsCount to FPlacementGroups.GetGroupsCount - 1 do
    FPlacementGroups.Infos.GetItems(I).CopyToGroup;
  Collision.Path.ClearMapCells(FMinRow, FMinColumn, FMaxRow, FMaxColumn);
end;
{ @end $7A0548 }

{ @routine $7A0E70 TXFormationLogicPointDot_Create }
constructor TXFormationLogicPointDot.Create;
begin
  inherited Create;
end;
{ @end $7A0E70 }

{ @routine $7A0EA8 TXFormationLogicPointDot_Process }
procedure TXFormationLogicPointDot.Process(Groups: TXStretchGroupCollection);
var
  Group: TXGroup;
  I: Integer;
  Heading: TAffineVector;
  UnreferencedPlacementLocals: array[0..15] of Byte;
begin
  for I := 0 to Groups.GetGroupsCount - 1 do
  begin
    Groups.GetGroupByIndex(I).FPositionChanged := True;
    Groups.GetGroupByIndex(I).FStretchBrushTrackMode := Groups.AdditiveMode;
    Groups.GetGroupByIndex(I).FStretchBrushGroupWallMode := False;
  end;
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  if Groups.GetGroupsCount = 0 then Exit;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if Group.GetCountGameObjects <= 0 then
    begin
      CurrentGroups.DeleteGroup(I);
      Continue;
    end;
    StretchBrushReset(Group);
    Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
    Group.FStretchBrushGroupTargetPosition := Position;
    Heading := VectorDirection(Position, Group.Position);
    Group.FStretchBrushGroupTargetAngle := ArcCos(VectorAngleCosine(ZVector, Heading));
    if VectorCrossProduct(Heading, ZVector)[1] >= 0 then
      Group.FStretchBrushGroupTargetAngle := 2 * Pi - Group.FStretchBrushGroupTargetAngle;
    Group.FStretchBrushGroupTargetAngle := RadToDeg(Group.FStretchBrushGroupTargetAngle);
    Group.FStretchBrushGroupTargetDirection := VectorRotateAroundY(Heading, Pi / 2);
    Group.FStretchBrushTrackMode := Groups.AdditiveMode;
  end;
  CurrentGroups.Completed := True;
end;
{ @end $7A0EA8 }

{ @routine $7A1050 TXFormationLogicPointDot_SetDirection }
procedure TXFormationLogicPointDot.SetDirection;
begin
end;
{ @end $7A1050 }

{ @routine $7A1054 TXFormationLogicRotate_Create }
constructor TXFormationLogicRotate.Create;
begin
  inherited Create;
  FReactionRadius := 0;
  FAlignPosition := False;
  FAlignDefDirection := True;
  FBlockRadius := 0;
  FDefaultDirection := XVector;
  FSamplingDirRadius := 0;
  FDeltaAngle := 0;
  FFindFreePosition := True;
  FUsePointFormation := True;
  FUseLinesFormation := True;
  Direction := NullVector;
  FShift := 0;
  FRowShift := 0;
  FMinMovement := 0.000001;
  FMaxGroupsDist := 0;
  FMaxGroupsAngle := -1;
  FUseReflect := False;
  FStaticDir := False;
  FCenter := NullVector;
  FPreviousDirection := NullVector;
  FDesiredDirection := NullVector;
end;
{ @end $7A1054 }

{ @routine $7A1170 TXFormationLogicRotate_GetCentralPos }
function TXFormationLogicRotate.GetCentralPos(Group: TXGroup): TAffineVector;
var
  Distance: Single;
  Offset: TAffineVector;
begin
  Distance := Group.GameObjectsGrid.Height * Group.MinY / 2;
  Offset := VectorScale(Group.TargetDirection, Distance);
  Result := VectorSubtract(Group.TargetPosition, Offset);
end;
{ @end $7A1170 }

{ @routine $7A11B8 TXFormationLogicRotate_LocateGroups }
procedure TXFormationLogicRotate.LocateGroups(Position, Across, Direction: TAffineVector;
  First, Last: Integer; MaxWidth: Single; var Width: Single);
var
  GroupDirection, PlacedPosition: TAffineVector;
  GroupWidth, GroupDepth, Angle, Extent: Single;
  I, Step: Integer;
  Group: TXGroup;
begin
  GroupDirection := VectorRotateAroundY(Direction, Pi / 2);
  Angle := DirToStretchAngle(GroupDirection);
  PlacedPosition := Position;
  First := ClampValue(First, 0, CurrentGroups.GetGroupsCount - 1);
  Last := ClampValue(Last, 0, CurrentGroups.GetGroupsCount - 1);
  if First < Last then Step := 1
  else if First > Last then Step := -1
  else Step := 0;
  I := First;
  repeat
    Group := CurrentGroups.GetGroupByIndex(I);
    if Group.FStretchBrushGroupIndex = 0 then
    begin
      GroupWidth := Group.GameObjectsGrid.Width * Group.MinX;
      GroupDepth := Group.GameObjectsGrid.Height * Group.MinY;
      Extent := VectorDistance2D(PlacedPosition, Position) + GroupWidth;
      if Extent > MaxWidth then Exit;
      GroupDirection := VectorAdd(PlacedPosition, VectorScale(Across, GroupWidth / 2));
      Group.FStretchBrushGroupTargetPosition := GroupDirection;
      Group.FStretchBrushGroupTargetAngle := Angle;
      Group.FStretchBrushGroupTargetDirection := Direction;
      Group.FStretchBrushGroupIndex := 1;
      PlacedPosition := VectorAdd(PlacedPosition, VectorScale(Across, GroupWidth + FShift));
      if GroupDepth > Width then Width := GroupDepth;
    end;
    I := I + Step;
  until (Step = 0) or (Step * (I - Last) > 0);
end;
{ @end $7A11B8 }

{ @routine $7A13A0 TXFormationLogicRotate_SetupPointFormation }
procedure TXFormationLogicRotate.SetupPointFormation(Move: Boolean);
var
  Offset, Across, GroupPosition, Cross, ScaledOffset: TAffineVector;
  HalfDepth, HeadingDelta, Heading, GroupAngle: Single;
  Cell: TCellPoint;
  HasFormation: Boolean;
  ActiveCollision: TXCollisionInterface;
  I: Integer;
begin
  Across := VectorRotateAroundY(FDesiredDirection, -Pi / 2);
  Heading := DirToStretchAngle(FDesiredDirection);
  HeadingDelta := RadToDeg(ArcCos(VectorAngleCosine(FPreviousDirection, FDesiredDirection)));
  Cross := VectorCrossProduct(FPreviousDirection, FDesiredDirection);
  if Cross[1] > 0 then HeadingDelta := 360 - HeadingDelta;
  if FUseReflect then FReverseDirection := VectorDotProduct(FDesiredDirection, FPreviousDirection) < 0
  else FReverseDirection := False;
  HasFormation := CurrentGroups.GridFormatExists(gfStatic);
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
    with CurrentGroups.GetGroupByIndex(I) do
    begin
      if GameObjectsGrid.RequestedFormation <> gfStatic then
      begin
        if not FStaticDir then
        begin
          FStretchBrushGroupTargetAngle := Heading;
          FStretchBrushGroupTargetDirection := Across;
        end
        else if HasFormation then
        begin
          FStretchBrushGroupTargetAngle := DirToStretchAngle(FPreviousDirection);
          FStretchBrushGroupTargetDirection := VectorRotateAroundY(FPreviousDirection, -Pi / 2);
        end
        else
        begin
          FStretchBrushGroupTargetAngle := Heading;
          FStretchBrushGroupTargetDirection := Across;
        end;
        FStretchBrushGroupTargetPosition := Self.Position;
      end
      else
      begin
        GroupAngle := RadToDeg(ArcCos(VectorAngleCosine(TargetDirection, FPreviousDirection)));
        Cross := VectorCrossProduct(TargetDirection, FPreviousDirection);
        if Cross[1] > 0 then GroupAngle := 360 - GroupAngle;
        if FAlignPosition then GroupPosition := GetCentralPos(CurrentGroups.GetGroupByIndex(I))
        else GroupPosition := CurrentGroups.GetGroupByIndex(I).TargetPosition;
        Offset := VectorSubtract(GroupPosition, FCenter);
        if not FStaticDir then
        begin
          RotateVectorAroundY(Offset, -OSWGeometry.DegToRad(HeadingDelta));
          if FReverseDirection then NegateVector(Offset);
          FStretchBrushGroupTargetAngle := Heading + GroupAngle;
          FStretchBrushGroupTargetDirection := VectorRotateAroundY(Across, OSWGeometry.DegToRad(GroupAngle));
        end
        else
        begin
          FStretchBrushGroupTargetAngle := DirToStretchAngle(TargetDirection);
          FStretchBrushGroupTargetDirection := VectorRotateAroundY(TargetDirection, -Pi / 2);
        end;
        FStretchBrushGroupTargetPosition := VectorAdd(Self.Position, Offset);
      end;
      if FAlignPosition then
      begin
        HalfDepth := GameObjectsGrid.Height * MinY / 2;
        if FReverseDirection then Offset := StretchAngleToDir(FStretchBrushGroupTargetAngle + Pi)
        else Offset := StretchAngleToDir(FStretchBrushGroupTargetAngle);
        ScaledOffset := VectorScale(Offset, HalfDepth);
        FStretchBrushGroupTargetPosition := VectorAdd(FStretchBrushGroupTargetPosition, ScaledOffset);
      end;
    end;
  if Move then
  begin
    Cell := TXWorld(Collision.World).PositionToWorld(Position);
    ActiveCollision := Collision;
    if not ActiveCollision.TestPriorityWithWorld(Cell.X, Cell.Y) and Collision.GetUncollidedPosition(Position, GroupPosition, -1) then
      Position := GroupPosition;
  end;
  CurrentGroups.Completed := True;
  FStretchResult := 1;
end;
{ @end $7A13A0 }

{ @routine $7A182C TXFormationLogicRotate_SetupLinesFormation }
procedure TXFormationLogicRotate.SetupLinesFormation(Move: Boolean);
var
  Middle, Count: Integer;
  FirstPosition, LastPosition, Side, Across, RowPosition: TAffineVector;
  GroupWidth, FormationAngle, MaxWidth, RowDepth: Single;
  I, Remaining: Integer;
begin
  Across := VectorRotateAroundY(FDesiredDirection, -Pi / 2);
  FormationAngle := DirToStretchAngle(FDesiredDirection);
  CurrentGroups.SortByDir(FPreviousDirection);
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
    CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex := 0;
  Remaining := CurrentGroups.GetGroupsCount;
  RowPosition := Position;
  while Remaining > 0 do
  begin
    Count := 0;
    Middle := -1;
    for I := 0 to CurrentGroups.GetGroupsCount - 1 do
      if CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex = 0 then
      begin
        Count := Count + 1;
        if (Remaining + 1) div 2 = Count then
        begin
          Middle := I;
          Break;
        end;
      end;
    if Middle < 0 then Break;
    with CurrentGroups.GetGroupByIndex(Middle) do
    begin
      FStretchBrushGroupTargetPosition := RowPosition;
      FStretchBrushGroupTargetAngle := FormationAngle;
      FStretchBrushGroupTargetDirection := Across;
      FStretchBrushGroupIndex := 1;
    end;
    if Remaining > 1 then
    begin
      with CurrentGroups.GetGroupByIndex(Middle) do
      begin
        GroupWidth := GameObjectsGrid.Width * MinX;
        RowDepth := GameObjectsGrid.Height * MinY;
      end;
      FirstPosition := VectorAdd(RowPosition, VectorScale(Across, GroupWidth / 2 + FShift));
      LastPosition := VectorAdd(RowPosition, VectorScale(Across, -GroupWidth / 2 - FShift));
      MaxWidth := FMaxWidth / 2 - GroupWidth / 2 - FShift;
      Side := Across;
      if Middle > 0 then LocateGroups(FirstPosition, Side, Across, Middle - 1, 0, MaxWidth, RowDepth);
      NegateVector(Side);
      if CurrentGroups.GetGroupsCount - 1 > Middle then
        LocateGroups(LastPosition, Side, Across, Middle + 1, CurrentGroups.GetGroupsCount - 1,
          MaxWidth, RowDepth);
      RowPosition := VectorSubtract(RowPosition, VectorScale(FDesiredDirection, RowDepth + FRowShift));
    end;
    Remaining := 0;
    for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
      if CurrentGroups.GetGroupByIndex(I).FStretchBrushGroupIndex = 0 then Remaining := Remaining + 1;
  end;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
    with CurrentGroups.GetGroupByIndex(I) do
      if FStretchBrushGroupIndex = 0 then
      begin
        FStretchBrushGroupTargetPosition := Self.Position;
        FStretchBrushGroupTargetAngle := FormationAngle;
        FStretchBrushGroupTargetDirection := Across;
      end;
  CurrentGroups.Completed := True;
  FStretchResult := 1;
end;
{ @end $7A182C }

{ @routine $7A1BA8 TXFormationLogicRotate_Process }
procedure TXFormationLogicRotate.Process(Groups: TXStretchGroupCollection);
begin
  Process(Groups, True);
end;
{ @end $7A1BA8 }

{ @routine $7A1BB0 TXFormationLogicRotate_Process_Move }
procedure TXFormationLogicRotate.Process(Groups: TXStretchGroupCollection; Move: Boolean); // @identity Process_Move
const
  DirectionEpsilon = 1e-6;
var
  FirstPosition, SecondPosition, BasePosition: TAffineVector;
  Distance, Angle: Single;
  Connected, HasTrackedGroups, TooClose, Spread, UsePoint: Boolean;
  AveragePosition: TAffineVector;
  Count, Columns, Rows, CellScale, I, J: Integer;
  Group: TXGroup;
begin
  CurrentGroups := Groups;
  CurrentGroups.Completed := False;
  FStretchResult := 0;
  if FUseStretchRadius and (VectorLength(Direction) < FStretchRadius) then
  begin
    FStretchResult := -1;
    Exit;
  end;
  if (Collision.World = nil) or TXWorld(Collision.World).PathGridDirty then
  begin
    Collision.SetWorld(TXPlayer(Groups.Owner).GetWorld);
    with TXWorld(Collision.World) do Collision.Path.ClearMapCells(0, 0, Height, Width);
    TXWorld(Collision.World).PathGridDirty := False;
  end;
  CellScale := Round(Sqrt(TXProject(TXPlayer(Groups.Owner).FOwner.Project).FMap.CellsPerTile));
  Columns := TXWorld(Collision.World).Width div CellScale;
  Rows := TXWorld(Collision.World).Height div CellScale;
  if not IsInRangeF(Position[0], -Columns / 2, Columns / 2) then Exit;
  if not IsInRangeF(Position[2], -Rows / 2, Rows / 2) then Exit;
  for I := CurrentGroups.GetGroupsCount - 1 downto 0 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if Group.GetCountGameObjects <= 0 then CurrentGroups.DeleteGroup(I);
  end;
  if CurrentGroups.GetGroupsCount < 1 then Exit;
  FCenter := NullVector;
  FPreviousDirection := NullVector;
  AveragePosition := NullVector;
  HasTrackedGroups := CurrentGroups.GridFormatExists(gfStatic);
  Count := 0;
  for I := 0 to CurrentGroups.GetGroupsCount - 1 do
  begin
    Group := CurrentGroups.GetGroupByIndex(I);
    if not HasTrackedGroups or (Group.GameObjectsGrid.RequestedFormation = gfStatic) then
    begin
      StretchBrushReset(Group);
      Group.FStretchBrushGroupCols := Group.GameObjectsGrid.Width;
      Group.FastCalcCentralPosition;
      if FAlignPosition then BasePosition := GetCentralPos(Group)
      else BasePosition := Group.GetLastTrackPositionOrGrPosition(CurrentGroups.AdditiveMode);
      AddVector(FCenter, BasePosition);
      AddVector(FPreviousDirection, Group.GetLastTrackDirectionOrGrDirection(CurrentGroups.AdditiveMode));
      AddVector(AveragePosition, Group.Position);
      Count := Count + 1;
    end;
  end;
  if VectorLength(FPreviousDirection) > DirectionEpsilon then NormalizeVector(FPreviousDirection)
  else FPreviousDirection := XVector;
  if Count > 1 then
  begin
    ScaleVector(FCenter, 1 / Count);
    ScaleVector(AveragePosition, 1 / Count);
  end;
  if FAlignDefDirection then BasePosition := AveragePosition
  else BasePosition := FCenter;
  if VectorLength(Direction) <= FReactionRadius then
  begin
    if VectorDistance2D(BasePosition, Position) < FBlockRadius then
    begin
      FStretchResult := -2;
      Exit;
    end;
    Direction := VectorSubtract(Position, BasePosition);
  end;
  if VectorLength(Direction) < FSamplingDirRadius then
  begin
    Angle := GetAngleBetweenVectors(Direction, FDefaultDirection);
    Angle := OSWGeometry.Round(Angle / FDeltaAngle) * FDeltaAngle;
    Direction := VectorRotateAroundY(FDefaultDirection, OSWGeometry.DegToRad(Angle));
    FDefaultDirection := Direction;
  end;
  FDesiredDirection := Direction;
  FDesiredDirection[1] := 0;
  if VectorLength(FDesiredDirection) < DirectionEpsilon then
  begin
    Direction := XVector;
    Exit;
  end;
  NormalizeVector(FDesiredDirection);
  if not FUsePointFormation and not FUseLinesFormation then
  begin
    FUsePointFormation := True;
    FUseLinesFormation := True;
  end;
  if FUsePointFormation and FUseLinesFormation then
    with CurrentGroups do
    begin
      TooClose := False;
      Spread := False;
      if FMaxGroupsAngle >= 0 then
        for I := GetGroupsCount - 1 downto 0 do
          for J := I - 1 downto 0 do
          begin
            Angle := RadToDeg(ArcCos(VectorAngleCosine(GetGroupByIndex(I).TargetDirection,
              GetGroupByIndex(J).TargetDirection)));
            if Angle > FMaxGroupsAngle then Spread := True;
          end;
      if not Spread then
      begin
        TooClose := False;
        for I := GetGroupsCount - 1 downto 0 do
          for J := 0 to I - 1 do
            if VectorDistance(GetGroupByIndex(I).TargetPosition,
              GetGroupByIndex(J).TargetPosition) < FMinMovement then TooClose := True;
        if not TooClose then
        begin
          Connected := False;
          for I := GetGroupsCount - 1 downto 0 do
            if GetGroupByIndex(I).GameObjectsGrid.RequestedFormation = gfStatic then
              if not Connected then
              begin
                GetGroupByIndex(I).FTagFloat := 1;
                Connected := True;
              end
              else GetGroupByIndex(I).FTagFloat := 0;
          while Connected do
          begin
            Connected := False;
            for I := GetGroupsCount - 1 downto 0 do
              if (GetGroupByIndex(I).GameObjectsGrid.RequestedFormation = gfStatic)
                and (GetGroupByIndex(I).FTagFloat = 0) then
              begin
                FirstPosition := GetGroupByIndex(I).TargetPosition;
                for J := GetGroupsCount - 1 downto 0 do
                  if GetGroupByIndex(J).FTagFloat = 1 then
                  begin
                    SecondPosition := GetGroupByIndex(J).TargetPosition;
                    Distance := VectorDistance2D(FirstPosition, SecondPosition);
                    if Distance < FMaxGroupsDist then
                    begin
                      GetGroupByIndex(I).FTagFloat := 1;
                      Connected := True;
                      Break;
                    end;
                  end;
              end;
          end;
          TooClose := False;
          for I := GetGroupsCount - 1 downto 0 do
            if (GetGroupByIndex(I).GameObjectsGrid.RequestedFormation = gfStatic)
              and (GetGroupByIndex(I).FTagFloat = 0) then
            begin
              TooClose := True;
              Break;
            end;
        end;
      end;
      UsePoint := not TooClose and not Spread;
    end
  else UsePoint := FUsePointFormation;
  if UsePoint then SetupPointFormation(Move)
  else SetupLinesFormation(Move);
end;
{ @end $7A1BB0 }

{ @routine $7A2390 TXFormationLogicRotate_RayCastGameObjects }
class function TXFormationLogicRotate.RayCastGameObjects: Boolean;
begin
  Result := False;
end;
{ @end $7A2390 }

// @unit-initialization $7A23C4
// @unit-finalization $7A2394
initialization
end.
