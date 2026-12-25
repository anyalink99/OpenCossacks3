unit XStretchBrush;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWScene, OSWObjects, XTypes,
  XCollisionMask, XMaterialLibraryInterface, XGameObject, XArrowBrush, XGroup;

type
  TXStretchGroupInfo = class;
  TXStretchGroupInfoList = class;
  TXStretchGroupCollection = class;
  TXStretchLogicBase = class;
  TXStretchBrush = class;
  TXStretchLogicLine = class;
  TXStretchLogicLinesCollection = class;
  TXFormationLogicBase = class;
  TXFormationLogicPoint = class;
  TXFormationLogicPointDot = class;
  TXFormationLogicRotate = class;
  TXFormationLogicClassicDefence = class;
  TXFormationLogicClassicAttack = class;
  TXFormationLogicDeepDefence = class;
  TXFormationLogicDeepAttack = class;
  TXFormationLogicRightFlankDefence = class;
  TXFormationLogicRightFlankAttack = class;
  TXFormationLogicLeftFlankDefence = class;
  TXFormationLogicLeftFlankAttack = class;
  TXFormationLogicLine = class;
  TXFormationLogicAntiCover = class;
  TStretchResult = (srOk, srOutStretch, srOutWorld, srOkFinished);

  { InstanceSize 112 }
  TXStretchGroupInfo = class(TObject)
  public
    FGroup: TXGroup; // +4
    Columns: Integer; // +8
    Angle: Single; // +C
    GroupIndex: Integer; // +10
    Target: TAffineVector; // +14
    Direction: TAffineVector; // +20
    TrackMode: Boolean; // +2C
    Member1263: Boolean; // +2D
    Width: Single; // +30
    Depth: Single; // +34
    Rows: Integer; // +38
    Across: TAffineVector; // +3C
    Position: TAffineVector; // +48
    Member1264: TXGameObject; // +54
    Member1262: TAffineVector; // +58
    Member1033: Boolean; // +64
    Member1261: Single; // +68
    Occupied: array of array of Boolean; // +6C
    procedure CopyFromGroup; // @00903C34
    procedure CopyToGroup; // @00903E00
    destructor Destroy; override; // @00903F44
    constructor Create; // @00903E68
    procedure Assign(AStretchGroupInfo: TXStretchGroupInfo); // @00903F78
    property Group: TXGroup read FGroup write FGroup; // ?
  end;

  { InstanceSize 28 }
  TXStretchGroupInfoList = class(TPersistentObjectList)
  public
    constructor Create; // @0090CC74
    destructor Destroy; override; // @0090CCB0
    procedure RemoveGroup(AGroup: TXGroup); // @0090CCDC
    function GetItems(Index: Integer): TXStretchGroupInfo; // @0090CD08
    procedure Assign(AStretchGroupInfoList: TXStretchGroupInfoList); // @0090CD28
    function AddStretchGroupInfo: TXStretchGroupInfo; // @0090CD70
  end;

  { InstanceSize 68 }
  TXStretchGroupCollection = class(TObject)
  public
    Infos: TXStretchGroupInfoList; // +4
    Completed: Boolean; // +8
    Member1141: array of Integer; // +C
    Owner: TObject; // +10
    Member0004: Boolean; // +14
    FField0824: Boolean; // +15
    Member1139: TAffineVector; // +18
    Member1138: TAffineVector; // +24
    Member1241: Boolean; // +30
    Center: TAffineVector; // +34
    FField0985: Boolean; // +40
    constructor Create(AObject: TObject); virtual; // @0090CD90
    procedure Assign(Source: TXStretchGroupCollection); virtual; // @0090CEC4
    destructor Destroy; override; // @0090CE28
    procedure AddGroup(AGroup: TXGroup); virtual; // @0090CE5C
    procedure AssignGroups(AStretchGroupCollection: TXStretchGroupCollection); virtual; // @0090CE80
    procedure DeleteGroup(Index: Integer); virtual; // @0090CF3C
    procedure ClearGroups; virtual; // @0090CF28
    procedure RemoveGroup(AGroup: TXGroup); // @0090CF68
    procedure Exchange(Index, Index2: Integer); // @0090CF84
    function GetGroupByIndex(Index: Integer): TXGroup; // @0090CFB8
    function GetGroupsCount: Integer; // @0090CFEC
    function IndexOf(AGroup: TXGroup): Integer; // @0090CFF4
    function GetRowsCount: Integer; // @0090D02C
    procedure SetRowsCount(Count: Integer); // @0090D03C
    function GetRowPriority(Index: Integer): Integer; // @0090D074
    procedure SetRowPriority(Index, Index2: Integer);
    function GetRowIndexByPriority(Index: Integer): Integer;
    function IndexOfGroup(AGroup: TXGroup): Integer; // @0090D094
    procedure CopyFromTemporary; // @0090D0C8
    procedure CopyToTemporary; // @0090D0F4
    procedure SortByDir(V: TAffineVector); // @0090D120
    procedure Reflect;
    function GridFormatExists(AGridFormat: TXGridFormat): Boolean; // @0090D220
    function ClampX(Value: Single): Single; // @0090D260
    function Clampz(Value: Single): Single; // @0090D2CC
    property GroupByIndex[Index: Integer]: TXGroup read GetGroupByIndex; // ?
    property GroupsCount: Integer read GetGroupsCount; // ?
    property RowsCount: Integer read GetRowsCount write SetRowsCount;
    property RowPriority[Index: Integer]: Integer read GetRowPriority; // ?
  end;

  { InstanceSize 32 }
  TXStretchLogicBase = class(TObject)
  public
    FMinDistance: Single; // +4
    FMaxDistance: Single; // +8
    FFarDistance: Single; // +C
    Direction: TAffineVector; // +10
    FUseDirection: Boolean; // +1C
    FUseFarDistance: Boolean; // +1D
    constructor Create; virtual; // @009040A8
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); virtual; abstract;
    function RaycastGameObjects: Boolean; virtual; // @00904104
    procedure Assign(AStretchLogicBase: TXStretchLogicBase); // @00904108
    function DirToStretchAngle(const V: TAffineVector): Single; // @0090413C
    function StretchAngleToDir(var Value: Single): TAffineVector; // @009041C4 ?
    property FarDistance: Single read FFarDistance write FFarDistance; // ?
    property MaxDistance: Single read FMaxDistance write FMaxDistance; // ?
    property MinDistance: Single read FMinDistance write FMinDistance; // ?
    property UseDirection: Boolean read FUseDirection write FUseDirection; // ?
    property UseFarDistance: Boolean read FUseFarDistance write FUseFarDistance; // ?
  end;

  { InstanceSize 272 }
  TXStretchBrush = class(TOSWBaseSceneObject)
  public
    FField0364: TXStretchGroupInfoList; // +A0
    FField0368: Boolean; // +A4
    FField0985: Boolean; // +A5
    FDefaultMaterialName: string; // +A8
    FMaterialLibrary: TXMaterialLibraryInterface; // +AC
    FField0972: TOSWLibMaterial; // +B0
    FMatUnitPosName: string; // +B4
    FBorder: TOSWLineBase; // +B8
    FField0543: TNotifyEvent; // +C0
    FDrawBorder: Boolean; // +C8
    FArrow: TXArrowBrush; // +CC
    FArrowLength: Single; // +D0
    FArrowOffset: Single; // +D4
    FTargetArrow: TXArrowBrush; // +D8
    FTargetArrowLength: Single; // +DC
    FTargetArrowOffset: Single; // +E0
    FFadeTime: Single; // +E4
    FFadeInTime: Single; // +E8
    FField0274: Single; // +EC
    FField0272: Single; // +F0
    FField0278: Boolean; // +F4
    FField0277: Boolean; // +F5
    FFadeIn: Boolean; // +F6
    FField0846: Boolean; // +F7
    FArrowAttackMatName: string; // +F8
    FArrowMoveMatName: string; // +FC
    FArrowTestHeight: Single; // +100
    FArrowTestWidth: Single; // +104
    FMinTargetAngle: Single; // +108
    FAddMode: Boolean; // +10C
    FField0982: Boolean; // +10D
    constructor Create(AOwner: TComponent); override; // @00904210
    destructor Destroy; override; // @00904374
    function Blended: Boolean; override; // @009043B0
    procedure BuildList(var rci: TRenderContextInfo); override; // @00904EE8
    procedure DefaultGetLineNode(var Value: Single; Value2, Value3: Single); // @009079A4
    procedure Hide(Value: Boolean); // @009079B0
    procedure Show; // @00907A04
    procedure SetFadeTime(Value: Single); // @00907A48
    procedure SetFadeInTime(Value: Single); // @00907AA4
    procedure SetGroupsInfo(AStretchGroupCollection: TXStretchGroupCollection); // @00907AFC
    procedure SetDrawBorder(Value: Boolean); // @00907B4C
    function GetDrawArrow: Boolean;
    procedure SetDrawArrow(Value: Boolean); // @00907B68
    procedure SetMatLibrary(AMaterialLibraryInterface: TXMaterialLibraryInterface); // @00907B74
    procedure SetMatUnitPosName(const Value: string); // @00907BCC
    procedure LoadFromFile(P0: string); // @0090B1CC
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @0090B244
    procedure SaveToFile(FileName: string);
    procedure SaveToStruct(Node: TOSWParserStruct);
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @0090B9AC
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @0090B9BC
    property DrawArrow: Boolean read GetDrawArrow write SetDrawArrow;
    property AddMode: Boolean read FAddMode write FAddMode; // ?
    property Arrow: TXArrowBrush read FArrow write FArrow; // ?
    property ArrowAttackMatName: string read FArrowAttackMatName write FArrowAttackMatName; // ?
    property ArrowLength: Single read FArrowLength write FArrowLength; // ?
    property ArrowMoveMatName: string read FArrowMoveMatName write FArrowMoveMatName; // ?
    property ArrowOffset: Single read FArrowOffset write FArrowOffset; // ?
    property ArrowTestHeight: Single read FArrowTestHeight write FArrowTestHeight; // ?
    property ArrowTestWidth: Single read FArrowTestWidth write FArrowTestWidth; // ?
    property Border: TOSWLineBase read FBorder write FBorder; // ?
    property DefaultMaterialName: string read FDefaultMaterialName write FDefaultMaterialName; // ?
    property DrawBorder: Boolean read FDrawBorder write SetDrawBorder;
    property FadeIn: Boolean read FFadeIn write FFadeIn; // ?
    property FadeInTime: Single read FFadeInTime write SetFadeInTime;
    property FadeTime: Single read FFadeTime write SetFadeTime;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write FMaterialLibrary; // ?
    property MatUnitPosName: string read FMatUnitPosName write SetMatUnitPosName;
    property MinTargetAngle: Single read FMinTargetAngle write FMinTargetAngle; // ?
    property TargetArrow: TXArrowBrush read FTargetArrow write FTargetArrow; // ?
    property TargetArrowLength: Single read FTargetArrowLength write FTargetArrowLength; // ?
    property TargetArrowOffset: Single read FTargetArrowOffset write FTargetArrowOffset; // ?
    property GroupsInfo: TXStretchGroupCollection write SetGroupsInfo; // ?
    property MatLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMatLibrary; // ?
  end;

  { InstanceSize 104 }
  TXStretchLogicLine = class(TXStretchLogicBase)
  public
    Member0061: TXStretchGroupCollection; // +20
    StartPoint: TAffineVector; // +24
    EndPoint: TAffineVector; // +30
    Member1064: Single; // +3C
    LineDirection: TAffineVector; // +40
    Across: TAffineVector; // +4C
    LineLength: Single; // +58
    Member1103: Single; // +5C
    Angle: Single; // +60
    FField0305: TObject; // +64
    constructor Create; override; // @00907C1C
    procedure SortByDistance(Flag: Boolean); // @00907C8C
    procedure SortByFormation;
    function MovePosition(Index: Integer; Value: Boolean): Boolean; // @00907D9C
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @009080C4
    procedure DoAlignStretchLine(Index, Index2: Integer); // @009084E4
    function DoStretchIng(Index, Index2, Index3: Integer): TStretchResult; // @009088C8
    function CollisionLine(AGroup: TXGroup; const V, V2, V3: TAffineVector; var V4: TAffineVector): Boolean; // @00908CD4
  end;

  { InstanceSize 80 }
  TXStretchLogicLinesCollection = class(TXStretchLogicBase)
  public
    StartPoint: TAffineVector; // +20
    EndPoint: TAffineVector; // +2C
    FLine: TXStretchLogicLine; // +38
    FFormation: TXFormationLogicBase; // +3C
    FRowCount: Integer; // +40
    FRows: TPersistentObjectList; // +44
    FField1014: Boolean; // +48
    FField1015: TObject; // +4C
    constructor Create; override; // @0090BA4C
    destructor Destroy; override; // @0090BAAC
    procedure SortGroupsByFormation(AStretchGroupCollection: TXStretchGroupCollection); // @0090BC9C
    procedure ProgressWallMode(AStretchGroupCollection: TXStretchGroupCollection); // @0090C324
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @0090C82C
    function GetRow(Index: Integer): TXStretchGroupCollection; // @0090CBE4
    procedure SetRowsCount(Value: Integer); // @0090CC04
    procedure SetCurrentFormation(Value: TXFormationLogicBase); // @0090CC48
    function GetStretchTransferDist: Single;
    procedure SetStretchTransferDist(Value: Single); // @0090CC64
    property Row[Index: Integer]: TXStretchGroupCollection read GetRow; // ?
    property Formation: TXFormationLogicBase read FFormation write FFormation; // ?
    property Line: TXStretchLogicLine read FLine write FLine; // ?
    property RowCount: Integer read FRowCount write FRowCount; // ?
    property Rows: TPersistentObjectList read FRows write FRows; // ?
    property RowsCount: Integer write SetRowsCount; // ?
    property CurrentFormation: TXFormationLogicBase read FFormation write SetCurrentFormation; // ?
    property StretchTransferDist: Single write SetStretchTransferDist; // ?
  end;

  { InstanceSize 72 }
  TXFormationLogicBase = class(TXStretchLogicBase)
  public
    FRowDistance: Single; // +20
    FDirectionInverted: Boolean; // +24
    Position: TAffineVector; // +28
    FGroups: TXStretchGroupCollection; // +34
    FCollisionInterface: TXCollisionInterface; // +38
    FMaxWidth: Single; // +3C
    FKindOneWidth: Single; // +40
    FOtherKindsWidth: Single; // +44
    constructor Create; override; // @0090D338
    destructor Destroy; override; // @0090D3E8
    procedure SortGroupsByPriority; // @0090D71C
    procedure SortByDistance(const V: TAffineVector); overload; // @0090D770
    procedure SortByDistance(Index, Index2: Integer; const V: TAffineVector); overload; // @0090D828
    function ArcherCount: Integer;
    function InFanTryCount: Integer;
    function CAValryCount: Integer;
    function CountByPriority(Index: Integer): Integer; // @0090DE40
    function FirstIndexByPriority(Index: Integer): Integer; // @0090DE80
    function GetNextRowPosition(const V, V2: TAffineVector; Index: Integer): TAffineVector; // @0090DEC4
    procedure GetFlanksPositions(const V, V2: TAffineVector; Index: Integer; const V3, V4: TAffineVector); // @0090E024
    function PutGroupIncEnter(AGroup: TXGroup; V, V2: TAffineVector; Value: Single): Boolean; // @0090E228
    procedure BuildGroupSinCenter(const P1, P2: TAffineVector; A1: Integer; A2: Single); // @0090E3C0
    procedure BuildGroupSinFlanks(const P1, P2, A1: TAffineVector; A2: Integer); // @0090E738
    procedure BuildGroupSinRightFlank(const V, V2: TAffineVector; Index: Integer); // @0090E83C
    procedure BuildGroupSinLeftFlank(const V, V2: TAffineVector; Index: Integer); // @0090E8BC
    procedure ReflectGroups(Index, Index2: Integer); // @0090E924
    procedure ArrangeGroups(const P1, P2: TAffineVector; From, ToI: Integer; Lim: Single); // @0090EB58
    procedure UpdateGroups; // @0090F2A0
    function GetUncollidedPositionInRadius(var V: TAffineVector): Boolean; // @0090F2A4
    procedure SetDirection; virtual; // @0090F558
    procedure SetGroupsDirections; // @0090FD44
    function CheckExit: Boolean; // @0090FDE0
    function GetGroupsRadius(const V, V2: TAffineVector; AStretchGroupCollection: TXStretchGroupCollection): Single; // @00910010
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @0091013C
    procedure CalcBoundingWidth; // @009103E0
    procedure SetGroupStretchBrushWidth(AGroup: TXGroup; Value: Single);
    property CollisionInterface: TXCollisionInterface read FCollisionInterface write FCollisionInterface; // ?
    property DirectionInverted: Boolean read FDirectionInverted write FDirectionInverted; // ?
    property Groups: TXStretchGroupCollection read FGroups write FGroups; // ?
    property KindOneWidth: Single read FKindOneWidth write FKindOneWidth; // ?
    property MaxWidth: Single read FMaxWidth write FMaxWidth; // ?
    property OtherKindsWidth: Single read FOtherKindsWidth write FOtherKindsWidth; // ?
    property RowDistance: Single read FRowDistance write FRowDistance; // ?
  end;

  { InstanceSize 84 }
  TXFormationLogicPoint = class(TXFormationLogicBase)
  public
    FMaxDistance: Single; // +48
    FMinDistance: Single; // +4C
    FMaxAngle: Single; // +50
    procedure SetDirection; override; // @00908F08
    constructor Create; override; // @00909688
    function NeedModification: Boolean; // @0090985C
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @009099B4
    property MaxAngle: Single read FMaxAngle write FMaxAngle; // ?
    property MaxDistance: Single read FMaxDistance write FMaxDistance; // ?
    property MinDistance: Single read FMinDistance write FMinDistance; // ?
  end;

  { InstanceSize 72 }
  TXFormationLogicPointDot = class(TXFormationLogicBase)
  public
    constructor Create; override; // @00912EF0
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00912F28
    procedure SetDirection; override; // @009130D0
  end;

  { InstanceSize 180 }
  TXFormationLogicRotate = class(TXFormationLogicBase)
  public
    FReactionRadius: Single; // +48
    FStretchRadius: Single; // +4C
    FUseStretchRadius: Boolean; // +50
    FStretchResult: Integer; // +54
    FAlignPosition: Boolean; // +58
    FAlignDefDirection: Boolean; // +59
    FBlockRadius: Single; // +5C
    DefaultDirection: TAffineVector; // +60
    FSamplingDirRadius: Single; // +6C
    FDeltaAngle: Single; // +70
    FFindFreePosition: Boolean; // +74
    FUsePointFormation: Boolean; // +75
    FUseLinesFormation: Boolean; // +76
    FShift: Single; // +78
    FRowShift: Single; // +7C
    FField0475: Single; // +80
    FMaxGroupsDist: Single; // +84
    FMaxGroupsAngle: Single; // +88
    FUseReflect: Boolean; // +8C
    FStaticDir: Boolean; // +8D
    Center: TAffineVector; // +90
    PreviousDirection: TAffineVector; // +9C
    FField0222: TAffineVector; // +A8
    constructor Create; override; // @009130D4
    function GetCentralPos(AGroup: TXGroup): TAffineVector; // @009131F0
    procedure LocAteGroups(V, V2, V3: TAffineVector; I1, I2: Integer; MaxD: Single; var Value: Single); // @00913238
    procedure SetupPointFormation(Value: Boolean); // @00913420
    procedure SetupLinesFormation(Value: Boolean); // @009138AC
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); overload; override; // @00913C28
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection; Value: Boolean); overload; // @00913C30
    function RaycastGameObjects: Boolean; override; // @00914410
    property CentralPos[AGroup: TXGroup]: TAffineVector read GetCentralPos; // ?
    property AlignDefDirection: Boolean read FAlignDefDirection write FAlignDefDirection; // ?
    property AlignPosition: Boolean read FAlignPosition write FAlignPosition; // ?
    property BlockRadius: Single read FBlockRadius write FBlockRadius; // ?
    property DeltaAngle: Single read FDeltaAngle write FDeltaAngle; // ?
    property FindFreePosition: Boolean read FFindFreePosition write FFindFreePosition; // ?
    property MaxGroupsAngle: Single read FMaxGroupsAngle write FMaxGroupsAngle; // ?
    property MaxGroupsDist: Single read FMaxGroupsDist write FMaxGroupsDist; // ?
    property ReactionRadius: Single read FReactionRadius write FReactionRadius; // ?
    property RowShift: Single read FRowShift write FRowShift; // ?
    property SamplingDirRadius: Single read FSamplingDirRadius write FSamplingDirRadius; // ?
    property Shift: Single read FShift write FShift; // ?
    property StaticDir: Boolean read FStaticDir write FStaticDir; // ?
    property StretchRadius: Single read FStretchRadius write FStretchRadius; // ?
    property StretchResult: Integer read FStretchResult write FStretchResult; // ?
    property UseLinesFormation: Boolean read FUseLinesFormation write FUseLinesFormation; // ?
    property UsePointFormation: Boolean read FUsePointFormation write FUsePointFormation; // ?
    property UseReflect: Boolean read FUseReflect write FUseReflect; // ?
    property UseStretchRadius: Boolean read FUseStretchRadius write FUseStretchRadius; // ?
    property upPointFormation: Boolean write SetupPointFormation; // ?
    property upLinesFormation: Boolean write SetupLinesFormation; // ?
  end;

  { InstanceSize 72 }
  TXFormationLogicClassicDefence = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @009104A8
  end;

  { InstanceSize 72 }
  TXFormationLogicClassicAttack = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00910770
  end;

  { InstanceSize 72 }
  TXFormationLogicDeepDefence = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00910A3C
  end;

  { InstanceSize 72 }
  TXFormationLogicDeepAttack = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00910B80
  end;

  { InstanceSize 72 }
  TXFormationLogicRightFlankDefence = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00910CC4
  end;

  { InstanceSize 72 }
  TXFormationLogicRightFlankAttack = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00910F08
  end;

  { InstanceSize 72 }
  TXFormationLogicLeftFlankDefence = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00911150
  end;

  { InstanceSize 72 }
  TXFormationLogicLeftFlankAttack = class(TXFormationLogicBase)
  public
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @00911398
  end;

  { InstanceSize 72 }
  TXFormationLogicLine = class(TXFormationLogicBase)
  public
    procedure SortByDistance(const V: TAffineVector); // @009115E4
    procedure BuildInFanTryGroupSinCenter(const P1, P2: TAffineVector; A1: Single); // @009116E8
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @009117B4
  end;

  { InstanceSize 96 }
  TXFormationLogicAntiCover = class(TXFormationLogicBase)
  public
    FCovers: TXStretchGroupCollection; // +48
    FBound4C: Integer; // +4C
    FBound50: Integer; // +50
    FBound54: Integer; // +54
    FBound58: Integer; // +58
    FField5C: Integer; // +5C
    function GetSortedGroups(Index: Integer): TXGroup; // @00911920
    constructor Create; override; // @0091192C
    destructor Destroy; override; // @00911998
    procedure SortGroupsByLastMovementTime; // @009119C8
    function IsGroupInSortedGroups(AGroup: TXGroup): Boolean;
    function IsRightPosition(V, V2: TAffineVector; AGroup: TXGroup; var AOut: TXGroup): Boolean; // @00911A7C
    procedure PutGroup(AGroup: TXGroup); // @00911E14
    function CalculateRightPos(AGroup, AGroup2: TXGroup; const V: TAffineVector; Index: Integer): Boolean; // @00911FCC
    procedure Process(AStretchGroupCollection: TXStretchGroupCollection); override; // @009125C8
    property SortedGroups[Index: Integer]: TXGroup read GetSortedGroups; // ?
    property Bound4C: Integer read FBound4C write FBound4C; // ?
    property Bound50: Integer read FBound50 write FBound50; // ?
    property Bound54: Integer read FBound54 write FBound54; // ?
    property Bound58: Integer read FBound58 write FBound58; // ?
    property Covers: TXStretchGroupCollection read FCovers write FCovers; // ?
  end;

procedure StretchBrushReset(AGroup: TXGroup); // @00903ACC
function StretchBrushCanInc(AGroup: TXGroup): Boolean; // @00903B88
function StretchBrushGroupWidth(AGroup: TXGroup; Index: Integer): Single; // @00903BE8
function StretchBrushGroupHeight(AGroup: TXGroup): Single; // @00903C0C

implementation

procedure TXStretchGroupInfo.CopyFromGroup; {@00903C34}
begin
end;

procedure TXStretchGroupInfo.CopyToGroup; {@00903E00}
begin
end;

destructor TXStretchGroupInfo.Destroy; {@00903F44}
begin
end;

constructor TXStretchGroupInfo.Create; {@00903E68}
begin
end;

procedure TXStretchGroupInfo.Assign(AStretchGroupInfo: TXStretchGroupInfo); {@00903F78}
begin
end;

constructor TXStretchGroupInfoList.Create; {@0090CC74}
begin
end;

destructor TXStretchGroupInfoList.Destroy; {@0090CCB0}
begin
end;

procedure TXStretchGroupInfoList.RemoveGroup(AGroup: TXGroup); {@0090CCDC}
begin
end;

function TXStretchGroupInfoList.GetItems(Index: Integer): TXStretchGroupInfo; {@0090CD08}
begin
end;

procedure TXStretchGroupInfoList.Assign(AStretchGroupInfoList: TXStretchGroupInfoList); {@0090CD28}
begin
end;

function TXStretchGroupInfoList.AddStretchGroupInfo: TXStretchGroupInfo; {@0090CD70}
begin
end;

constructor TXStretchGroupCollection.Create(AObject: TObject); {@0090CD90}
begin
end;

procedure TXStretchGroupCollection.Assign(Source: TXStretchGroupCollection); {@0090CEC4}
begin
end;

destructor TXStretchGroupCollection.Destroy; {@0090CE28}
begin
end;

procedure TXStretchGroupCollection.AddGroup(AGroup: TXGroup); {@0090CE5C}
begin
end;

procedure TXStretchGroupCollection.AssignGroups(AStretchGroupCollection: TXStretchGroupCollection); {@0090CE80}
begin
end;

procedure TXStretchGroupCollection.DeleteGroup(Index: Integer); {@0090CF3C}
begin
end;

procedure TXStretchGroupCollection.ClearGroups; {@0090CF28}
begin
end;

procedure TXStretchGroupCollection.RemoveGroup(AGroup: TXGroup); {@0090CF68}
begin
end;

procedure TXStretchGroupCollection.Exchange(Index, Index2: Integer); {@0090CF84}
begin
end;

function TXStretchGroupCollection.GetGroupByIndex(Index: Integer): TXGroup; {@0090CFB8}
begin
end;

function TXStretchGroupCollection.GetGroupsCount: Integer; {@0090CFEC}
begin
end;

function TXStretchGroupCollection.IndexOf(AGroup: TXGroup): Integer; {@0090CFF4}
begin
end;

function TXStretchGroupCollection.GetRowsCount: Integer; {@0090D02C}
begin
end;

procedure TXStretchGroupCollection.SetRowsCount(Count: Integer); {@0090D03C}
begin
end;

function TXStretchGroupCollection.GetRowPriority(Index: Integer): Integer; {@0090D074}
begin
end;

procedure TXStretchGroupCollection.SetRowPriority(Index, Index2: Integer);
begin
end;

function TXStretchGroupCollection.GetRowIndexByPriority(Index: Integer): Integer;
begin
end;

function TXStretchGroupCollection.IndexOfGroup(AGroup: TXGroup): Integer; {@0090D094}
begin
end;

procedure TXStretchGroupCollection.CopyFromTemporary; {@0090D0C8}
begin
end;

procedure TXStretchGroupCollection.CopyToTemporary; {@0090D0F4}
begin
end;

procedure TXStretchGroupCollection.SortByDir(V: TAffineVector); {@0090D120}
begin
end;

procedure TXStretchGroupCollection.Reflect;
begin
end;

function TXStretchGroupCollection.GridFormatExists(AGridFormat: TXGridFormat): Boolean; {@0090D220}
begin
end;

function TXStretchGroupCollection.ClampX(Value: Single): Single; {@0090D260}
begin
end;

function TXStretchGroupCollection.Clampz(Value: Single): Single; {@0090D2CC}
begin
end;

constructor TXStretchLogicBase.Create; {@009040A8}
begin
end;

function TXStretchLogicBase.RaycastGameObjects: Boolean; {@00904104}
begin
end;

procedure TXStretchLogicBase.Assign(AStretchLogicBase: TXStretchLogicBase); {@00904108}
begin
end;

function TXStretchLogicBase.DirToStretchAngle(const V: TAffineVector): Single; {@0090413C}
begin
end;

function TXStretchLogicBase.StretchAngleToDir(var Value: Single): TAffineVector; {@009041C4}
begin
end;

constructor TXStretchBrush.Create(AOwner: TComponent); {@00904210}
begin
end;

destructor TXStretchBrush.Destroy; {@00904374}
begin
end;

function TXStretchBrush.Blended: Boolean; {@009043B0}
begin
end;

procedure TXStretchBrush.BuildList(var rci: TRenderContextInfo); {@00904EE8}
begin
end;

procedure TXStretchBrush.DefaultGetLineNode(var Value: Single; Value2, Value3: Single); {@009079A4}
begin
end;

procedure TXStretchBrush.Hide(Value: Boolean); {@009079B0}
begin
end;

procedure TXStretchBrush.Show; {@00907A04}
begin
end;

procedure TXStretchBrush.SetFadeTime(Value: Single); {@00907A48}
begin
end;

procedure TXStretchBrush.SetFadeInTime(Value: Single); {@00907AA4}
begin
end;

procedure TXStretchBrush.SetGroupsInfo(AStretchGroupCollection: TXStretchGroupCollection); {@00907AFC}
begin
end;

procedure TXStretchBrush.SetDrawBorder(Value: Boolean); {@00907B4C}
begin
end;

function TXStretchBrush.GetDrawArrow: Boolean;
begin
  Result := FArrow.Visible;
end;

procedure TXStretchBrush.SetDrawArrow(Value: Boolean); {@00907B68}
begin
end;

procedure TXStretchBrush.SetMatLibrary(AMaterialLibraryInterface: TXMaterialLibraryInterface); {@00907B74}
begin
end;

procedure TXStretchBrush.SetMatUnitPosName(const Value: string); {@00907BCC}
begin
end;

procedure TXStretchBrush.LoadFromFile(P0: string); {@0090B1CC}
begin
end;

procedure TXStretchBrush.LoadFromStruct(AParserStruct: TOSWParserStruct); {@0090B244}
begin
end;

procedure TXStretchBrush.SaveToFile(FileName: string);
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
  if Node <> nil then
  begin
    Node.WriteAsBoolean('DrawBorder', FDrawBorder);
    Node.WriteAsBoolean('DrawArrow', GetDrawArrow);
    Node.WriteAsSingle('ArrowLength', FArrowLength);
    Node.WriteAsSingle('ArrowOffset', FArrowOffset);
    Node.WriteAsString('MatUnitPosName', FMatUnitPosName);
    Node.WriteAsString('MatDefName', FDefaultMaterialName);
    Node.WriteAsString('StretchArrMoveName', FArrowMoveMatName);
    Node.WriteAsString('StretchArrAttackName', FArrowAttackMatName);
    Node.WriteAsSingle('TargetArrowLength', FTargetArrowLength);
    Node.WriteAsSingle('TargetArrowOffset', FTargetArrowOffset);
    Node.WriteAsSingle('ArrowTestWidth', FArrowTestWidth);
    Node.WriteAsSingle('ArrowTestHeight', FArrowTestHeight);
    Node.WriteAsSingle('FadeTime', FFadeTime);
    Node.WriteAsSingle('FadeInTime', FFadeInTime);
    Node.WriteAsSingle('MinTargetAngle', FMinTargetAngle);
    FBorder.SaveToStruct(Node.AddChild('BorderSetup'));
    FArrow.SaveToStruct(Node.AddChild('ArrowSetup'));
    FTargetArrow.SaveToStruct(Node.AddChild('TargetArrowSetup'));
  end;
end;

procedure TXStretchBrush.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@0090B9AC}
begin
end;

procedure TXStretchBrush.DoProgress(const ProgressTime: TProgressTimes); {@0090B9BC}
begin
end;

constructor TXStretchLogicLine.Create; {@00907C1C}
begin
end;

procedure TXStretchLogicLine.SortByDistance(Flag: Boolean); {@00907C8C}
begin
end;

procedure TXStretchLogicLine.SortByFormation;
begin
end;

function TXStretchLogicLine.MovePosition(Index: Integer; Value: Boolean): Boolean; {@00907D9C}
begin
end;

procedure TXStretchLogicLine.Process(AStretchGroupCollection: TXStretchGroupCollection); {@009080C4}
begin
end;

procedure TXStretchLogicLine.DoAlignStretchLine(Index, Index2: Integer); {@009084E4}
begin
end;

function TXStretchLogicLine.DoStretchIng(Index, Index2, Index3: Integer): TStretchResult; {@009088C8}
begin
end;

function TXStretchLogicLine.CollisionLine(AGroup: TXGroup; const V, V2, V3: TAffineVector; var V4: TAffineVector): Boolean; {@00908CD4}
begin
end;

constructor TXStretchLogicLinesCollection.Create; {@0090BA4C}
begin
end;

destructor TXStretchLogicLinesCollection.Destroy; {@0090BAAC}
begin
end;

procedure TXStretchLogicLinesCollection.SortGroupsByFormation(AStretchGroupCollection: TXStretchGroupCollection); {@0090BC9C}
begin
end;

procedure TXStretchLogicLinesCollection.ProgressWallMode(AStretchGroupCollection: TXStretchGroupCollection); {@0090C324}
begin
end;

procedure TXStretchLogicLinesCollection.Process(AStretchGroupCollection: TXStretchGroupCollection); {@0090C82C}
begin
end;

function TXStretchLogicLinesCollection.GetRow(Index: Integer): TXStretchGroupCollection; {@0090CBE4}
begin
end;

procedure TXStretchLogicLinesCollection.SetRowsCount(Value: Integer); {@0090CC04}
begin
end;

procedure TXStretchLogicLinesCollection.SetCurrentFormation(Value: TXFormationLogicBase); {@0090CC48}
begin
end;

function TXStretchLogicLinesCollection.GetStretchTransferDist: Single;
begin
end;

procedure TXStretchLogicLinesCollection.SetStretchTransferDist(Value: Single); {@0090CC64}
begin
end;

constructor TXFormationLogicBase.Create; {@0090D338}
begin
end;

destructor TXFormationLogicBase.Destroy; {@0090D3E8}
begin
end;

procedure TXFormationLogicBase.SortGroupsByPriority; {@0090D71C}
begin
end;

procedure TXFormationLogicBase.SortByDistance(const V: TAffineVector); {@0090D770}
begin
end;

procedure TXFormationLogicBase.SortByDistance(Index, Index2: Integer; const V: TAffineVector); {@0090D828}
begin
end;

function TXFormationLogicBase.ArcherCount: Integer;
begin
end;

function TXFormationLogicBase.InFanTryCount: Integer;
begin
end;

function TXFormationLogicBase.CAValryCount: Integer;
begin
end;

function TXFormationLogicBase.CountByPriority(Index: Integer): Integer; {@0090DE40}
begin
end;

function TXFormationLogicBase.FirstIndexByPriority(Index: Integer): Integer; {@0090DE80}
begin
end;

function TXFormationLogicBase.GetNextRowPosition(const V, V2: TAffineVector; Index: Integer): TAffineVector; {@0090DEC4}
begin
end;

procedure TXFormationLogicBase.GetFlanksPositions(const V, V2: TAffineVector; Index: Integer; const V3, V4: TAffineVector); {@0090E024}
begin
end;

function TXFormationLogicBase.PutGroupIncEnter(AGroup: TXGroup; V, V2: TAffineVector; Value: Single): Boolean; {@0090E228}
begin
end;

procedure TXFormationLogicBase.BuildGroupSinCenter(const P1, P2: TAffineVector; A1: Integer; A2: Single); {@0090E3C0}
begin
end;

procedure TXFormationLogicBase.BuildGroupSinFlanks(const P1, P2, A1: TAffineVector; A2: Integer); {@0090E738}
begin
end;

procedure TXFormationLogicBase.BuildGroupSinRightFlank(const V, V2: TAffineVector; Index: Integer); {@0090E83C}
begin
end;

procedure TXFormationLogicBase.BuildGroupSinLeftFlank(const V, V2: TAffineVector; Index: Integer); {@0090E8BC}
begin
end;

procedure TXFormationLogicBase.ReflectGroups(Index, Index2: Integer); {@0090E924}
begin
end;

procedure TXFormationLogicBase.ArrangeGroups(const P1, P2: TAffineVector; From, ToI: Integer; Lim: Single); {@0090EB58}
begin
end;

procedure TXFormationLogicBase.UpdateGroups; {@0090F2A0}
begin
end;

function TXFormationLogicBase.GetUncollidedPositionInRadius(var V: TAffineVector): Boolean; {@0090F2A4}
begin
end;

procedure TXFormationLogicBase.SetDirection; {@0090F558}
begin
end;

procedure TXFormationLogicBase.SetGroupsDirections; {@0090FD44}
begin
end;

function TXFormationLogicBase.CheckExit: Boolean; {@0090FDE0}
begin
end;

function TXFormationLogicBase.GetGroupsRadius(const V, V2: TAffineVector; AStretchGroupCollection: TXStretchGroupCollection): Single; {@00910010}
begin
end;

procedure TXFormationLogicBase.Process(AStretchGroupCollection: TXStretchGroupCollection); {@0091013C}
begin
end;

procedure TXFormationLogicBase.CalcBoundingWidth; {@009103E0}
begin
end;

procedure TXFormationLogicBase.SetGroupStretchBrushWidth(AGroup: TXGroup; Value: Single);
begin
end;

procedure TXFormationLogicPoint.SetDirection; {@00908F08}
begin
end;

constructor TXFormationLogicPoint.Create; {@00909688}
begin
end;

function TXFormationLogicPoint.NeedModification: Boolean; {@0090985C}
begin
end;

procedure TXFormationLogicPoint.Process(AStretchGroupCollection: TXStretchGroupCollection); {@009099B4}
begin
end;

constructor TXFormationLogicPointDot.Create; {@00912EF0}
begin
end;

procedure TXFormationLogicPointDot.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00912F28}
begin
end;

procedure TXFormationLogicPointDot.SetDirection; {@009130D0}
begin
end;

constructor TXFormationLogicRotate.Create; {@009130D4}
begin
end;

function TXFormationLogicRotate.GetCentralPos(AGroup: TXGroup): TAffineVector; {@009131F0}
begin
end;

procedure TXFormationLogicRotate.LocAteGroups(V, V2, V3: TAffineVector; I1, I2: Integer; MaxD: Single; var Value: Single); {@00913238}
begin
end;

procedure TXFormationLogicRotate.SetupPointFormation(Value: Boolean); {@00913420}
begin
end;

procedure TXFormationLogicRotate.SetupLinesFormation(Value: Boolean); {@009138AC}
begin
end;

procedure TXFormationLogicRotate.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00913C28}
begin
end;

procedure TXFormationLogicRotate.Process(AStretchGroupCollection: TXStretchGroupCollection; Value: Boolean); {@00913C30}
begin
end;

function TXFormationLogicRotate.RaycastGameObjects: Boolean; {@00914410}
begin
end;

procedure TXFormationLogicClassicDefence.Process(AStretchGroupCollection: TXStretchGroupCollection); {@009104A8}
begin
end;

procedure TXFormationLogicClassicAttack.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00910770}
begin
end;

procedure TXFormationLogicDeepDefence.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00910A3C}
begin
end;

procedure TXFormationLogicDeepAttack.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00910B80}
begin
end;

procedure TXFormationLogicRightFlankDefence.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00910CC4}
begin
end;

procedure TXFormationLogicRightFlankAttack.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00910F08}
begin
end;

procedure TXFormationLogicLeftFlankDefence.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00911150}
begin
end;

procedure TXFormationLogicLeftFlankAttack.Process(AStretchGroupCollection: TXStretchGroupCollection); {@00911398}
begin
end;

procedure TXFormationLogicLine.SortByDistance(const V: TAffineVector); {@009115E4}
begin
end;

procedure TXFormationLogicLine.BuildInFanTryGroupSinCenter(const P1, P2: TAffineVector; A1: Single); {@009116E8}
begin
end;

procedure TXFormationLogicLine.Process(AStretchGroupCollection: TXStretchGroupCollection); {@009117B4}
begin
end;

function TXFormationLogicAntiCover.GetSortedGroups(Index: Integer): TXGroup; {@00911920}
begin
end;

constructor TXFormationLogicAntiCover.Create; {@0091192C}
begin
end;

destructor TXFormationLogicAntiCover.Destroy; {@00911998}
begin
end;

procedure TXFormationLogicAntiCover.SortGroupsByLastMovementTime; {@009119C8}
begin
end;

function TXFormationLogicAntiCover.IsGroupInSortedGroups(AGroup: TXGroup): Boolean;
begin
end;

function TXFormationLogicAntiCover.IsRightPosition(V, V2: TAffineVector; AGroup: TXGroup; var AOut: TXGroup): Boolean; {@00911A7C}
begin
end;

procedure TXFormationLogicAntiCover.PutGroup(AGroup: TXGroup); {@00911E14}
begin
end;

function TXFormationLogicAntiCover.CalculateRightPos(AGroup, AGroup2: TXGroup; const V: TAffineVector; Index: Integer): Boolean; {@00911FCC}
begin
end;

procedure TXFormationLogicAntiCover.Process(AStretchGroupCollection: TXStretchGroupCollection); {@009125C8}
begin
end;

procedure StretchBrushReset(AGroup: TXGroup); {@00903ACC}
begin
end;

function StretchBrushCanInc(AGroup: TXGroup): Boolean; {@00903B88}
begin
end;

function StretchBrushGroupWidth(AGroup: TXGroup; Index: Integer): Single; {@00903BE8}
begin
end;

function StretchBrushGroupHeight(AGroup: TXGroup): Single; {@00903C0C}
begin
end;

end.
