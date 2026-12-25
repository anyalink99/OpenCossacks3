unit OSWObjects;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWOpenGLTokens, OSWContext, OSWGeometry, OSWMisc, OSWVectorLists, OSWSerializer,
  OSWTexture, OSWSilhouette, OSWScene;

type
  TOSWDummyCube = class;
  TOSWPlane = class;
  TOSWSprite = class;
  TOSWLinesNode = class;
  TOSWLinesNodes = class;
  TOSWLineBase = class;
  TOSWNodedLines = class;
  TOSWLines = class;
  TOSWCube = class;
  TOSWQuadricObject = class;
  TOSWSphere = class;
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);
  TPlaneStyle = (psSingleQuad, psTileTexture);
  TPlaneStyles = set of TPlaneStyle;
  PPlaneVertexData = ^TPlaneVertexData;
  TPlaneVertexData = record
    Position, Normal, Tangent, Binormal: TAffineVector;
    TexCoord: TVector2f;
  end;
  TCubePart = (cpTop, cpBottom, cpFront, cpBack, cpLeft, cpRight);
  TCubeParts = set of TCubePart;
  TNormalSmoothing = (nsFlat, nsSmooth, nsNone);
  TAngleLimit1 = -90..90;
  TCapType = (ctNone, ctCenter, ctFlat);
  TAngleLimit2 = 0..360;
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;
  TLineNodesAspect = (lnaInvisible, lnaAxes, lnaCube, lnaDodecahedron);
  TLinesOption = (loUseNodeColorForLines, loColorLogicXor);
  TLinesOptions = set of TLinesOption;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  public
    FCubeSize: Single;
    FEdgeColor: TOSWColor;
    FVisibleAtRunTime: Boolean;
    FAmalgamate: Boolean;
    FGroupList: TOSWListHandle;
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent;
    procedure SetCamInvarianceMode(Value: TOSWCameraInvarianceMode); // @004E0584
    constructor Create(AOwner: TComponent); override; // @009F5188
    destructor Destroy; override; // @009F5220
    procedure Assign(Source: TPersistent); override; // @009F525C
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009F52B0
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @009F52E0
    procedure BuildList(var rci: TRenderContextInfo); override; // @009F52EC
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @009F5314
    procedure StructureChanged; override; // @009F5414
    function BarycenterAbsolutePosition: TVector; override; // @009F5434
    procedure SetCubeSize(Value: Single); // @009F54D8
    procedure SetEdgeColor(Value: TOSWColor); // @009F5504
    procedure SetVisibleAtRunTime(Value: Boolean); // @009F5528
    procedure SetAmalgamate(Value: Boolean); // @009F5540
    property CubeSize: Single read FCubeSize write SetCubeSize;
    property EdgeColor: TOSWColor read FEdgeColor write SetEdgeColor;
    property VisibleAtRunTime: Boolean read FVisibleAtRunTime write SetVisibleAtRunTime;
    property Amalgamate: Boolean read FAmalgamate write SetAmalgamate;
    property OnVisibilityDetermination: TOSWVisibilityDeterminationEvent read FOnVisibilityDetermination write FOnVisibilityDetermination;
    property GroupList: TOSWListHandle read FGroupList write FGroupList;
  end;

  TOSWPlane = class(TOSWCustomSceneObject)
  public
    FXOffset: Single;
    FYOffset: Single;
    FXScope: Single;
    FYScope: Single;
    FWidth: Single;
    FHeight: Single;
    FXTiles: Cardinal;
    FYTiles: Cardinal;
    FStyle: TPlaneStyles;
    FMesh: array of array of TPlaneVertexData;
    FNoZWrite: Boolean;
    constructor Create(AOwner: TComponent); override; // @009F556C
    procedure Assign(Source: TPersistent); override; // @009F55FC
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009F56A0
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @009F56D8
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @009F588C
    procedure BuildList(var rci: TRenderContextInfo); override; // @009F59C0
    procedure SetWidth(Value: Single); // @009F5E1C
    function ScreenRect(ASceneBuffer: TOSWSceneBuffer): TRect;
    function PointDistance(const V: TVector): Single;
    procedure SetHeight(Value: Single); // @009F5E5C
    procedure SetxOffset(Value: Single); // @009F5E9C
    procedure SetxScope(Value: Single); // @009F5EDC
    function StorexScope: Boolean; // @009F5F38
    procedure SetXTiles(Value: Cardinal); // @009F5F54
    procedure SetyOffset(Value: Single); // @009F5F84
    procedure SetyScope(Value: Single); // @009F5FC4
    function StoreyScope: Boolean; // @009F6020
    procedure SetYTiles(Value: Cardinal); // @009F603C
    procedure SetStyle(Value: TPlaneStyles); // @009F606C
    procedure SetNoZWrite(Value: Boolean); // @009F6094
    property Height: Single read FHeight write SetHeight;
    property Width: Single read FWidth write SetWidth;
    property XOffset: Single read FXOffset write SetxOffset;
    property XScope: Single read FXScope write SetxScope;
    property XTiles: Cardinal read FXTiles write SetXTiles;
    property YOffset: Single read FYOffset write SetyOffset;
    property YScope: Single read FYScope write SetyScope;
    property YTiles: Cardinal read FYTiles write SetYTiles;
    property Style: TPlaneStyles read FStyle write SetStyle;
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
  end;

  TOSWSprite = class(TOSWCustomSceneObject)
  public
    FWidth: Single;
    FHeight: Single;
    FRotation: Single;
    FTurn: Single;
    FAlphaChannel: Single;
    FMirrorU: Boolean;
    FMirrorV: Boolean;
    FNoZWrite: Boolean;
    FNoZTest: Boolean;
    FUseLifeColor: Boolean;
    FLerpScale: Boolean;
    FLerpRotation: Boolean;
    FStartScale: Single;
    FStartRotation: Single;
    FStartColor: TOSWColor;
    FStartTime: Single;
    FStartPower: Single;
    FLifeColor: TOSWColor;
    FLifeTime: Single;
    FEndScale: Single;
    FEndRotation: Single;
    FEndColor: TOSWColor;
    FEndTime: Single;
    FEndPower: Single;
    FBirthTime: Single;
    FCurrTime: Single;
    FOnEndTimeReached: TNotifyEvent;
    FTimeLoop: Boolean;
    FTimeLoopBackward: Boolean;
    FTimeBounceBackward: Boolean;
    FSleepTime: Single;
    StartOffset: TAffineVector;
    EndOffset: TAffineVector;
    FUseOffset: Boolean;
    FOffsetAfterRotation: Boolean;
    TexScale: TAffineVector;
    TexScroll: TAffineVector;
    TexOffset: TAffineVector;
    FTurnTime: Single;
    FTurnDelta: Single;
    FScrollTime: Single;
    FScrollDelta: Single;
    FAlphaStartFactor: Single;
    FAlphaEndFactor: Single;
    FAlphaTime: Single;
    FAlphaDelta: Single;
    FAlphaPower: Single;
    FAlphaReset: Boolean;
    FAlphaDisabled: Boolean;
    FAlphaInvisible: Boolean;
    FEnabled: Boolean;
    FAlphaBlend: Single;
    constructor Create(AOwner: TComponent); override; // @009F609C
    destructor Destroy; override; // @009F631C
    procedure AssignData(Source: TPersistent); // @009F6364
    procedure Assign(Source: TPersistent); override; // @009F6678
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009F66BC
    procedure BuildList(var rci: TRenderContextInfo); override; // @009F6700
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @009F70D4
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @009F70FC
    procedure SetWidth(Value: Single); // @009F747C
    procedure SetHeight(Value: Single); // @009F749C
    procedure SetRotation(Value: Single); // @009F74BC
    procedure SetAlphaChannel(Value: Single); // @009F74DC
    function StoreAlphaChannel: Boolean;
    procedure SetNoZWrite(Value: Boolean); // @009F7554
    procedure SetNoZTest(Value: Boolean); // @009F755C
    procedure SetMirrorU(Value: Boolean); // @009F7564
    procedure SetMirrorV(Value: Boolean); // @009F756C
    function GetFrontProperties: TOSWFaceProperties; // @009F7574
    procedure SetStartColor(Value: TOSWColor); // @009F758C
    procedure SetLifeColor(Value: TOSWColor); // @009F7598
    procedure SetEndColor(Value: TOSWColor); // @009F75A4
    procedure SetSize(Value, Value2: Single);
    procedure SetSquareSize(const Val: Single); // @009F75B0
    function GetCurrTimeColor: TVector; // @009F75CC
    function GetCurrTimeScale: Single; // @009F7748
    function GetCurrTimeRotation: Single; // @009F78B4
    function GetCurrTimePosition: TAffineVector; // @009F7A00
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property Rotation: Single read FRotation write SetRotation;
    property Turn: Single read FTurn write FTurn;
    property AlphaChannel: Single read FAlphaChannel write SetAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
    property NoZTest: Boolean read FNoZTest write SetNoZTest;
    property MirrorU: Boolean read FMirrorU write SetMirrorU;
    property MirrorV: Boolean read FMirrorV write SetMirrorV;
    property FrontProperties: TOSWFaceProperties read GetFrontProperties;
    property UseLifeColor: Boolean read FUseLifeColor write FUseLifeColor;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StartTime: Single read FStartTime write FStartTime;
    property StartPower: Single read FStartPower write FStartPower;
    property LifeColor: TOSWColor read FLifeColor write SetLifeColor;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property EndColor: TOSWColor read FEndColor write SetEndColor;
    property EndTime: Single read FEndTime write FEndTime;
    property EndPower: Single read FEndPower write FEndPower;
    property BirthTime: Single read FBirthTime write FBirthTime;
    property CurrTime: Single read FCurrTime write FCurrTime;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property TimeLoop: Boolean read FTimeLoop write FTimeLoop;
    property TimeLoopBackward: Boolean read FTimeLoopBackward write FTimeLoopBackward;
    property TimeBounceBackward: Boolean read FTimeBounceBackward write FTimeBounceBackward;
    property LerpScale: Boolean read FLerpScale write FLerpScale;
    property LerpRotation: Boolean read FLerpRotation write FLerpRotation;
    property StartScale: Single read FStartScale write FStartScale;
    property StartRotation: Single read FStartRotation write FStartRotation;
    property EndScale: Single read FEndScale write FEndScale;
    property EndRotation: Single read FEndRotation write FEndRotation;
    property SleepTime: Single read FSleepTime write FSleepTime;
    property TurnTime: Single read FTurnTime write FTurnTime;
    property TurnDelta: Single read FTurnDelta write FTurnDelta;
    property ScrollTime: Single read FScrollTime write FScrollTime;
    property ScrollDelta: Single read FScrollDelta write FScrollDelta;
    property AlphaStartFactor: Single read FAlphaStartFactor write FAlphaStartFactor;
    property AlphaEndFactor: Single read FAlphaEndFactor write FAlphaEndFactor;
    property AlphaTime: Single read FAlphaTime write FAlphaTime;
    property AlphaDelta: Single read FAlphaDelta write FAlphaDelta;
    property AlphaPower: Single read FAlphaPower write FAlphaPower;
    property AlphaReset: Boolean read FAlphaReset write FAlphaReset;
    property AlphaDisabled: Boolean read FAlphaDisabled write FAlphaDisabled;
    property AlphaInvisible: Boolean read FAlphaInvisible write FAlphaInvisible;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AlphaBlend: Single read FAlphaBlend write FAlphaBlend;
    property CurrTimeColor: TVector read GetCurrTimeColor;
    property CurrTimeScale: Single read GetCurrTimeScale;
    property CurrTimeRotation: Single read GetCurrTimeRotation;
    property CurrTimePosition: TAffineVector read GetCurrTimePosition;
    property OffsetAfterRotation: Boolean read FOffsetAfterRotation write FOffsetAfterRotation;
    property UseOffset: Boolean read FUseOffset write FUseOffset;
    property SquareSize: Single read FWidth write SetSquareSize;
  end;

  TOSWLinesNode = class(TOSWNode)
  public
    FColor: TOSWColor;
    constructor Create(Collection: TCollection); override; // @009F8234
    destructor Destroy; override; // @009F82C0
    procedure Assign(Source: TPersistent); override; // @009F82F0
    procedure SetColor(Value: TOSWColor); // @009F8320
    procedure OnColorChange(AObject: TObject); // @009F832C
    function StoreColor: Boolean; // @009F8344
    property Color: TOSWColor read FColor write SetColor;
  end;

  TOSWLinesNodes = class(TOSWNodes)
  public
    constructor Create(AOwner: TComponent); // @009F8378
    procedure NotifyChange; override; // @009F83B4
  end;

  TOSWLineBase = class(TOSWImmaterialSceneObject)
  public
    FLineColor: TOSWColor;
    FLinePattern: Word;
    FLineWidth: Single;
    FAntiAliased: Boolean;
    FOldLineWidth: Single;
    FOldStippleFactor: Integer;
    FOldStipplePattern: Word;
    OldColor: TVector;
    FOldBlendSrc: Byte;
    FOldBlendDst: Byte;
    FOldLighting: Boolean;
    FOldLineSmooth: Boolean;
    FOldLineStipple: Boolean;
    FOldBlend: Boolean;
    constructor Create(AOwner: TComponent); override; // @009F7BB4
    destructor Destroy; override; // @009F7C30
    procedure NotifyChange(Sender: TObject); override; // @009F7C60
    procedure SetLineColor(Value: TOSWColor); // @009F7C84
    procedure SetLinePattern(Value: Word); // @009F7CA4
    procedure SetLineWidth(Value: Single); // @009F7CC0
    function StoreLineWidth: Boolean;
    procedure SetAntiAliased(Value: Boolean); // @009F7D08
    procedure Assign(Source: TPersistent); override; // @009F7D20
    procedure SetupLineStyle(var rci: TRenderContextInfo); // @009F7D78
    procedure RestoreLineStyle(var rci: TRenderContextInfo); // @009F7F24
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @009F7FB8
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @009F810C
    property AntiAliased: Boolean read FAntiAliased write SetAntiAliased;
    property LineColor: TOSWColor read FLineColor write SetLineColor;
    property LinePattern: Word read FLinePattern write SetLinePattern;
    property LineWidth: Single read FLineWidth write SetLineWidth;
    property OldBlend: Boolean read FOldBlend write FOldBlend;
    property OldBlendDst: Byte read FOldBlendDst write FOldBlendDst;
    property OldBlendSrc: Byte read FOldBlendSrc write FOldBlendSrc;
    property OldLighting: Boolean read FOldLighting write FOldLighting;
    property OldLineSmooth: Boolean read FOldLineSmooth write FOldLineSmooth;
    property OldLineStipple: Boolean read FOldLineStipple write FOldLineStipple;
    property OldLineWidth: Single read FOldLineWidth write FOldLineWidth;
    property OldStippleFactor: Integer read FOldStippleFactor write FOldStippleFactor;
    property OldStipplePattern: Word read FOldStipplePattern write FOldStipplePattern;
  end;

  TOSWNodedLines = class(TOSWLineBase)
  public
    FNodes: TOSWLinesNodes;
    FNodesAspect: TLineNodesAspect;
    FNodeColor: TOSWColor;
    FNodeSize: Single;
    OldNodeColor: TVector;
    constructor Create(AOwner: TComponent); override; // @009F83E8
    destructor Destroy; override; // @009F8494
    procedure SetNodesAspect(Value: TLineNodesAspect); // @009F84D0
    procedure SetNodeColor(Value: TOSWColor); // @009F84E8
    procedure OnNodeColorChanged(Sender: TObject); // @009F8508
    procedure SetNodes(Value: TOSWLinesNodes); // @009F857C
    procedure SetNodeSize(Value: Single); // @009F8598
    function StoreNodeSize: Boolean;
    procedure Assign(Source: TPersistent); override; // @009F85F0
    procedure DrawNode(var rci: TRenderContextInfo; Value, Value2, Value3: Single; Color: TOSWColor); // @009F8650
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009F875C
    procedure AddNode(var P0: TOSWCoordinates); // @009F87B0
    property Nodes: TOSWLinesNodes read FNodes write SetNodes;
    property NodeColor: TOSWColor read FNodeColor write SetNodeColor;
    property NodesAspect: TLineNodesAspect read FNodesAspect write SetNodesAspect;
    property NodeSize: Single read FNodeSize write SetNodeSize;
  end;

  TOSWLines = class(TOSWNodedLines)
  public
    FDivision: Integer;
    FSplineMode: TLineSplineMode;
    FOptions: TLinesOptions;
    FNURBSOrder: Integer;
    FNURBSTolerance: Single;
    FNURBSKnots: TSingleList;
    constructor Create(AOwner: TComponent); override; // @009F87D8
    destructor Destroy; override; // @009F8844
    procedure SetDivision(Value: Integer); // @009F8874
    procedure SetOptions(Value: TLinesOptions); // @009F889C
    procedure SetSplineMode(Value: TLineSplineMode); // @009F88B4
    procedure SetNurbsOrder(Value: Integer);
    procedure SetNurbsTolerance(Value: Single);
    procedure Assign(Source: TPersistent); override; // @009F88CC
    procedure BuildList(var rci: TRenderContextInfo); override; // @009F8960
    property Division: Integer read FDivision write SetDivision;
    property SplineMode: TLineSplineMode read FSplineMode write SetSplineMode;
    property Options: TLinesOptions read FOptions write SetOptions;
    property NURBSKnots: TSingleList read FNURBSKnots write FNURBSKnots;
    property NURBSOrder: Integer read FNURBSOrder write FNURBSOrder;
    property NURBSTolerance: Single read FNURBSTolerance write FNURBSTolerance;
  end;

  TOSWCube = class(TOSWCustomSceneObject)
  public
    FCubeSize: TAffineVector;
    FParts: TCubeParts;
    FNormalDirection: TNormalDirection;
    constructor Create(AOwner: TComponent); override; // @009F903C
    procedure BuildList(var rci: TRenderContextInfo); override; // @009F90B8
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @009F9660
    procedure SetCubeWidth(Value: Single); // @009F9B00
    procedure SetCubeHeight(Value: Single); // @009F9B2C
    procedure SetCubeDepth(Value: Single); // @009F9B58
    procedure SetParts(Value: TCubeParts); // @009F9B84
    procedure SetNormalDirection(Value: TNormalDirection); // @009F9BAC
    procedure Assign(Source: TPersistent); override; // @009F9BC4
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009F9C2C
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @009F9C68
    procedure DefineProperties(Filer: TFiler); override; // @009F9EFC
    procedure ReadData(Stream: TStream); // @009F9F78
    procedure WriteData(Stream: TStream); // @009F9F8C
    property CubeWidth: Single read FCubeSize[0] write SetCubeWidth;
    property CubeHeight: Single read FCubeSize[1] write SetCubeHeight;
    property CubeDepth: Single read FCubeSize[2] write SetCubeDepth;
    property NormalDirection: TNormalDirection read FNormalDirection write SetNormalDirection;
    property Parts: TCubeParts read FParts write SetParts;
    property CubeSize: TAffineVector read FCubeSize write FCubeSize;
  end;

  TOSWQuadricObject = class(TOSWCustomSceneObject)
  public
    FNormals: TNormalSmoothing;
    FNormalDirection: TNormalDirection;
    procedure SetNormals(Value: TNormalSmoothing); // @009F9FE4
    procedure SetNormalDirection(Value: TNormalDirection); // @009F9FFC
    constructor Create(AOwner: TComponent); override; // @009F9FA0
    procedure SetNormalQuadricOrientation(Value: PGLUQuadric);
    procedure SetInvertedQuadricOrientation(Value: PGLUQuadric);
    procedure Assign(Source: TPersistent); override; // @009FA014
    property Normals: TNormalSmoothing read FNormals write SetNormals;
    property NormalDirection: TNormalDirection read FNormalDirection write SetNormalDirection;
  end;

  TOSWSphere = class(TOSWQuadricObject)
  public
    FRadius: Single;
    FSlices: Integer;
    FStacks: Integer;
    FTop: TAngleLimit1;
    FBottom: TAngleLimit1;
    FStart: TAngleLimit2;
    FStop: TAngleLimit2;
    FTopCap: TCapType;
    FBottomCap: TCapType;
    constructor Create(AOwner: TComponent); override; // @009FA058
    procedure BuildList(var rci: TRenderContextInfo); override; // @009FA0CC
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @009FA978
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @009FAA34
    procedure SetBottom(Value: TAngleLimit1); // @009FABAC
    procedure SetBottomCap(Value: TCapType); // @009FABC4
    procedure SetRadius(Value: Single); // @009FABDC
    procedure SetSlices(Value: Integer); // @009FAC08
    procedure SetStacks(Value: Integer); // @009FAC30
    procedure SetStart(Value: TAngleLimit2); // @009FAC58
    procedure SetStop(Value: TAngleLimit2); // @009FAC74
    procedure SetTop(Value: TAngleLimit1); // @009FAC90
    procedure SetTopCap(Value: TCapType); // @009FACA8
    procedure Assign(Source: TPersistent); override; // @009FACC0
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009FAD44
    property Bottom: TAngleLimit1 read FBottom write SetBottom;
    property BottomCap: TCapType read FBottomCap write SetBottomCap;
    property Radius: Single read FRadius write SetRadius;
    property Slices: Integer read FSlices write SetSlices;
    property Stacks: Integer read FStacks write SetStacks;
    property Start: TAngleLimit2 read FStart write SetStart;
    property Stop: TAngleLimit2 read FStop write SetStop;
    property Top: TAngleLimit1 read FTop write SetTop;
    property TopCap: TCapType read FTopCap write SetTopCap;
  end;

var
  TangentAttributeName: string; // @00A2F42C
  BinormalAttributeName: string; // @00A2F430

procedure CubeWireframeBuildList(var rci: TRenderContextInfo; Value: Single; const Value2: Boolean; const V: TVector); // @009F4DF8
procedure ICosahEDrOnBuildList; // @009F50D4

implementation

uses
  OSWOpenGL, OSWXOpenGL, OSWState, XDateTimeManager;

procedure TOSWDummyCube.SetCamInvarianceMode(Value: TOSWCameraInvarianceMode); {@004E0584}
begin
end;

procedure CubeWireframeBuildList(var rci: TRenderContextInfo; Value: Single; const Value2: Boolean; const V: TVector); {@009F4DF8}
begin
end;

procedure ICosahEDrOnBuildList; {@009F50D4}
begin
end;

constructor TOSWDummyCube.Create(AOwner: TComponent); {@009F5188}
begin
end;

destructor TOSWDummyCube.Destroy; {@009F5220}
begin
end;

procedure TOSWDummyCube.Assign(Source: TPersistent); {@009F525C}
begin
end;

function TOSWDummyCube.AxisAlignedDimensionsUnscaled: TVector; {@009F52B0}
begin
end;

function TOSWDummyCube.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@009F52E0}
begin
end;

procedure TOSWDummyCube.BuildList(var rci: TRenderContextInfo); {@009F52EC}
begin
end;

procedure TOSWDummyCube.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@009F5314}
begin
end;

procedure TOSWDummyCube.StructureChanged; {@009F5414}
begin
end;

function TOSWDummyCube.BarycenterAbsolutePosition: TVector; {@009F5434}
begin
end;

procedure TOSWDummyCube.SetCubeSize(Value: Single); {@009F54D8}
begin
end;

procedure TOSWDummyCube.SetEdgeColor(Value: TOSWColor); {@009F5504}
begin
end;

procedure TOSWDummyCube.SetVisibleAtRunTime(Value: Boolean); {@009F5528}
begin
end;

procedure TOSWDummyCube.SetAmalgamate(Value: Boolean); {@009F5540}
begin
end;

constructor TOSWPlane.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWidth := 1;
  FHeight := 1;
  FXTiles := 1;
  FYTiles := 1;
  FXScope := 1;
  FYScope := 1;
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FStyle := [psSingleQuad, psTileTexture];
end;

procedure TOSWPlane.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TOSWPlane) then
  begin
    FWidth := TOSWPlane(Source).FWidth;
    FHeight := TOSWPlane(Source).FHeight;
    FXOffset := TOSWPlane(Source).FXOffset;
    FXScope := TOSWPlane(Source).FXScope;
    FXTiles := TOSWPlane(Source).FXTiles;
    FYOffset := TOSWPlane(Source).FYOffset;
    FYScope := TOSWPlane(Source).FYScope;
    FYTiles := TOSWPlane(Source).FYTiles;
    FStyle := TOSWPlane(Source).FStyle;
    StructureChanged;
  end;
  inherited Assign(Source);
end;

function TOSWPlane.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := Abs(FWidth) * 0.5;
  Result[1] := Abs(FHeight) * 0.5;
  Result[2] := 0;
end;

function TOSWPlane.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
var
  LocalStart, LocalVector, Point, Normal: TVector;
  T: Single;
begin
  LocalStart := AbsoluteToLocal(RayStart);
  LocalVector := AbsoluteToLocal(RayVector);
  if LocalStart[2] >= 0 then
  begin
    if LocalVector[2] < 0 then
    begin
      T := LocalStart[2] / LocalVector[2];
      Point[0] := LocalStart[0] - T * LocalVector[0];
      Point[1] := LocalStart[1] - T * LocalVector[1];
      if (Abs(Point[0]) <= 0.5 * FWidth) and (Abs(Point[1]) <= 0.5 * FHeight) then
      begin
        Result := True;
        if IntersectNormal <> nil then
          IntersectNormal^ := AbsoluteDirection;
      end
      else
        Result := False;
    end
    else
      Result := False;
  end
  else
  begin
    if LocalVector[2] > 0 then
    begin
      T := LocalStart[2] / LocalVector[2];
      Point[0] := LocalStart[0] - T * LocalVector[0];
      Point[1] := LocalStart[1] - T * LocalVector[1];
      if (Abs(Point[0]) <= 0.5 * FWidth) and (Abs(Point[1]) <= 0.5 * FHeight) then
      begin
        Result := True;
        if IntersectNormal <> nil then
          IntersectNormal^ := VectorNegate(AbsoluteDirection);
      end
      else
        Result := False;
    end
    else
      Result := False;
  end;
  if Result and (IntersectPoint <> nil) then
  begin
    Point[2] := 0;
    Point[3] := 1;
    IntersectPoint^ := LocalToAbsolute(Point);
  end;
end;

function TOSWPlane.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  HW, HH: Single;
begin
  Result := TOSWSilhouette.Create;
  HW := FWidth * 0.5;
  HH := FHeight * 0.5;
  with Result.FVertices do
  begin
    AddPoint(HW, HH, 0);
    AddPoint(HW, -HH, 0);
    AddPoint(-HW, -HH, 0);
    AddPoint(-HW, HH, 0);
  end;
  with Result.FIndices do
  begin
    Add(0, 1);
    Add(1, 2);
    Add(2, 3);
    Add(3, 0);
  end;
  if SilhouetteParameters.CappingRequired then
    with Result.FCapIndices do
    begin
      Add(0, 1, 2);
      Add(2, 3, 0);
    end;
end;

procedure IssueVertex(var Vertex: TPlaneVertexData);
begin
  xglTexCoord2fv(@Vertex.TexCoord);
  glVertex3fv(@Vertex.Position);
end;

procedure TOSWPlane.BuildList(var rci: TRenderContextInfo);
var
  HW, HH, PosXFact, PosYFact, PX, PY, TX0, TX1, TY0, TY1, TexXFact, TexYFact, TX, TY: Single;
  X, Y: Integer;
  Vertex: PPlaneVertexData;
begin
  HW := FWidth * 0.5;
  HH := FHeight * 0.5;
  glNormal3fv(@ZVector);
  if psTileTexture in FStyle then
  begin
    TX0 := FXOffset;
    TX1 := FXTiles * FXScope + FXOffset;
    TY0 := FYOffset;
    TY1 := FYTiles * FYScope + FYOffset;
  end
  else
  begin
    TX0 := 0;
    TY0 := TX0;
    TX1 := FXScope;
    TY1 := FYScope;
  end;
  if FNoZWrite then
    rci.GLStates.SetDepthWriteMask(False);
  if psSingleQuad in FStyle then
  begin
    glBegin(GL_TRIANGLES);
    xglTexCoord2f(TX1, TY1);
    glVertex2f(HW, HH);
    xglTexCoord2f(TX0, TY1);
    glVertex2f(-HW, HH);
    xglTexCoord2f(TX0, TY0);
    glVertex2f(-HW, -HH);
    glVertex2f(-HW, -HH);
    xglTexCoord2f(TX1, TY0);
    glVertex2f(HW, -HH);
    xglTexCoord2f(TX1, TY1);
    glVertex2f(HW, HH);
    glEnd;
  end
  else
  begin
    TexXFact := (TX1 - TX0) / FXTiles;
    TexYFact := (TY1 - TY0) / FYTiles;
    PosXFact := FWidth / FXTiles;
    PosYFact := FHeight / FYTiles;
    if FMesh = nil then
    begin
      SetLength(FMesh, FYTiles + 1, FXTiles + 1);
      for Y := 0 to FYTiles do
      begin
        TY := Y * TexYFact;
        PY := Y * PosYFact - HH;
        for X := 0 to FXTiles do
        begin
          TX := X * TexXFact;
          PX := X * PosXFact - HW;
          FMesh[Y][X].Position := AffineVectorMake(PX, PY, 0);
          FMesh[Y][X].TexCoord := Vector2fMake(TX, TY);
        end;
      end;
    end;
    glBegin(GL_TRIANGLES);
    for Y := 0 to FYTiles - 1 do
      for X := 0 to FXTiles - 1 do
      begin
        Vertex := @FMesh[Y][X];
        IssueVertex(Vertex^);
        Vertex := @FMesh[Y][X + 1];
        IssueVertex(Vertex^);
        Vertex := @FMesh[Y + 1][X];
        IssueVertex(Vertex^);
        Vertex := @FMesh[Y + 1][X + 1];
        IssueVertex(Vertex^);
        Vertex := @FMesh[Y + 1][X];
        IssueVertex(Vertex^);
        Vertex := @FMesh[Y][X + 1];
        IssueVertex(Vertex^);
      end;
    glEnd;
    if FNoZWrite then // not restored after a single quad, as in the original
      rci.GLStates.SetDepthWriteMask(True);
  end;
end;

procedure TOSWPlane.SetWidth(Value: Single);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetHeight(Value: Single);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetxOffset(Value: Single);
begin
  if Value <> FXOffset then
  begin
    FXOffset := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetxScope(Value: Single);
begin
  if Value <> FXScope then
  begin
    FXScope := Value;
    if FXScope > 1 then
      FXScope := 1;
    FMesh := nil;
    StructureChanged;
  end;
end;

function TOSWPlane.StorexScope: Boolean;
begin
  Result := FXScope <> 1;
end;

procedure TOSWPlane.SetXTiles(Value: Cardinal);
begin
  if Value <> FXTiles then
  begin
    FXTiles := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetyOffset(Value: Single);
begin
  if Value <> FYOffset then
  begin
    FYOffset := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetyScope(Value: Single);
begin
  if Value <> FYScope then
  begin
    FYScope := Value;
    if FYScope > 1 then
      FYScope := 1;
    FMesh := nil;
    StructureChanged;
  end;
end;

function TOSWPlane.StoreyScope: Boolean;
begin
  Result := FYScope <> 1;
end;

procedure TOSWPlane.SetYTiles(Value: Cardinal);
begin
  if Value <> FYTiles then
  begin
    FYTiles := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetStyle(Value: TPlaneStyles);
begin
  if Value <> FStyle then
  begin
    FStyle := Value;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetNoZWrite(Value: Boolean);
begin
  FNoZWrite := Value;
end;

constructor TOSWSprite.Create(AOwner: TComponent); {@009F609C}
begin
end;

destructor TOSWSprite.Destroy; {@009F631C}
begin
end;

procedure TOSWSprite.AssignData(Source: TPersistent); {@009F6364}
begin
end;

procedure TOSWSprite.Assign(Source: TPersistent); {@009F6678}
begin
end;

function TOSWSprite.AxisAlignedDimensionsUnscaled: TVector; {@009F66BC}
begin
end;

procedure TOSWSprite.BuildList(var rci: TRenderContextInfo); {@009F6700}
begin
end;

procedure TOSWSprite.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@009F70D4}
begin
end;

procedure TOSWSprite.DoProgress(const ProgressTime: TProgressTimes); {@009F70FC}
begin
end;

procedure TOSWSprite.SetWidth(Value: Single); {@009F747C}
begin
end;

procedure TOSWSprite.SetHeight(Value: Single); {@009F749C}
begin
end;

procedure TOSWSprite.SetRotation(Value: Single); {@009F74BC}
begin
end;

procedure TOSWSprite.SetAlphaChannel(Value: Single); {@009F74DC}
begin
end;

procedure TOSWSprite.SetNoZWrite(Value: Boolean); {@009F7554}
begin
end;

procedure TOSWSprite.SetNoZTest(Value: Boolean); {@009F755C}
begin
end;

procedure TOSWSprite.SetMirrorU(Value: Boolean); {@009F7564}
begin
end;

procedure TOSWSprite.SetMirrorV(Value: Boolean); {@009F756C}
begin
end;

function TOSWSprite.GetFrontProperties: TOSWFaceProperties; {@009F7574}
begin
end;

procedure TOSWSprite.SetStartColor(Value: TOSWColor); {@009F758C}
begin
end;

procedure TOSWSprite.SetLifeColor(Value: TOSWColor); {@009F7598}
begin
end;

procedure TOSWSprite.SetEndColor(Value: TOSWColor); {@009F75A4}
begin
end;

procedure TOSWSprite.SetSquareSize(const Val: Single); {@009F75B0}
begin
end;

function TOSWSprite.GetCurrTimeColor: TVector; {@009F75CC}
begin
end;

function TOSWSprite.GetCurrTimeScale: Single; {@009F7748}
begin
end;

function TOSWSprite.GetCurrTimeRotation: Single; {@009F78B4}
begin
end;

function TOSWSprite.GetCurrTimePosition: TAffineVector; {@009F7A00}
begin
end;

constructor TOSWLineBase.Create(AOwner: TComponent); {@009F7BB4}
begin
end;

destructor TOSWLineBase.Destroy; {@009F7C30}
begin
end;

procedure TOSWLineBase.NotifyChange(Sender: TObject); {@009F7C60}
begin
end;

procedure TOSWLineBase.SetLineColor(Value: TOSWColor); {@009F7C84}
begin
end;

procedure TOSWLineBase.SetLinePattern(Value: Word); {@009F7CA4}
begin
end;

procedure TOSWLineBase.SetLineWidth(Value: Single); {@009F7CC0}
begin
end;

procedure TOSWLineBase.SetAntiAliased(Value: Boolean); {@009F7D08}
begin
end;

procedure TOSWLineBase.Assign(Source: TPersistent); {@009F7D20}
begin
end;

procedure TOSWLineBase.SetupLineStyle(var rci: TRenderContextInfo); {@009F7D78}
begin
end;

procedure TOSWLineBase.RestoreLineStyle(var rci: TRenderContextInfo); {@009F7F24}
begin
end;

function TOSWLineBase.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@009F7FB8}
begin
end;

function TOSWLineBase.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  B: Boolean;
  F: Single;
  V: TVector;
  S: string;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    B := FAntiAliased;
    AParserStruct.DoAsBoolean(B, 'AntiAliased');
    V := FLineColor.FColor;
    AParserStruct.DoAsColor(V, 'LineColor', 4);
    I := FLinePattern;
    AParserStruct.DoAsInteger(I, 'LinePattern');
    F := FLineWidth;
    AParserStruct.DoAsSingle(F, 'LineWidth');
    B := FVisible;
    AParserStruct.DoAsBoolean(B, 'Visible');
    Result := True;
  end;
end;

constructor TOSWLinesNode.Create(Collection: TCollection); {@009F8234}
begin
end;

destructor TOSWLinesNode.Destroy; {@009F82C0}
begin
end;

procedure TOSWLinesNode.Assign(Source: TPersistent); {@009F82F0}
begin
end;

procedure TOSWLinesNode.SetColor(Value: TOSWColor); {@009F8320}
begin
end;

procedure TOSWLinesNode.OnColorChange(AObject: TObject); {@009F832C}
begin
end;

function TOSWLinesNode.StoreColor: Boolean; {@009F8344}
begin
end;

constructor TOSWLinesNodes.Create(AOwner: TComponent); {@009F8378}
begin
end;

procedure TOSWLinesNodes.NotifyChange; {@009F83B4}
begin
end;

constructor TOSWNodedLines.Create(AOwner: TComponent); {@009F83E8}
begin
end;

destructor TOSWNodedLines.Destroy; {@009F8494}
begin
end;

procedure TOSWNodedLines.SetNodesAspect(Value: TLineNodesAspect); {@009F84D0}
begin
end;

procedure TOSWNodedLines.SetNodeColor(Value: TOSWColor); {@009F84E8}
begin
end;

procedure TOSWNodedLines.OnNodeColorChanged(Sender: TObject); {@009F8508}
begin
end;

procedure TOSWNodedLines.SetNodes(Value: TOSWLinesNodes); {@009F857C}
begin
end;

procedure TOSWNodedLines.SetNodeSize(Value: Single); {@009F8598}
begin
end;

procedure TOSWNodedLines.Assign(Source: TPersistent); {@009F85F0}
begin
end;

procedure TOSWNodedLines.DrawNode(var rci: TRenderContextInfo; Value, Value2, Value3: Single; Color: TOSWColor); {@009F8650}
begin
end;

function TOSWNodedLines.AxisAlignedDimensionsUnscaled: TVector; {@009F875C}
begin
end;

procedure TOSWNodedLines.AddNode(var P0: TOSWCoordinates); {@009F87B0}
begin
end;

constructor TOSWLines.Create(AOwner: TComponent); {@009F87D8}
begin
end;

destructor TOSWLines.Destroy; {@009F8844}
begin
end;

procedure TOSWLines.SetDivision(Value: Integer); {@009F8874}
begin
end;

procedure TOSWLines.SetOptions(Value: TLinesOptions); {@009F889C}
begin
end;

procedure TOSWLines.SetSplineMode(Value: TLineSplineMode); {@009F88B4}
begin
end;

procedure TOSWLines.Assign(Source: TPersistent); {@009F88CC}
begin
end;

procedure TOSWLines.BuildList(var rci: TRenderContextInfo); {@009F8960}
begin
end;

constructor TOSWCube.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCubeSize := XYZVector;
  FParts := [cpTop, cpBottom, cpFront, cpBack, cpLeft, cpRight];
  FNormalDirection := ndOutside;
  ObjectStyle := ObjectStyle + [osDirectDraw];
end;

procedure TOSWCube.BuildList(var rci: TRenderContextInfo);
var
  HW, HH, HD, ND: Single;
begin
  if FNormalDirection = ndInside then
    ND := -1
  else
    ND := 1;
  HW := FCubeSize[0] * 0.5;
  HH := FCubeSize[1] * 0.5;
  HD := FCubeSize[2] * 0.5;
  glBegin(GL_QUADS);
  if cpFront in FParts then
  begin
    glNormal3f(0, 0, ND);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(HW, HH, HD);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(-HW * ND, HH * ND, HD);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(-HW, -HH, HD);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(HW * ND, -HH * ND, HD);
  end;
  if cpBack in FParts then
  begin
    glNormal3f(0, 0, -ND);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(HW, HH, -HD);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(HW * ND, -HH * ND, -HD);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(-HW, -HH, -HD);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(-HW * ND, HH * ND, -HD);
  end;
  if cpLeft in FParts then
  begin
    glNormal3f(-ND, 0, 0);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(-HW, HH, HD);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(-HW, HH * ND, -HD * ND);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(-HW, -HH, -HD);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(-HW, -HH * ND, HD * ND);
  end;
  if cpRight in FParts then
  begin
    glNormal3f(ND, 0, 0);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(HW, HH, HD);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(HW, -HH * ND, HD * ND);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(HW, -HH, -HD);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(HW, HH * ND, -HD * ND);
  end;
  if cpTop in FParts then
  begin
    glNormal3f(0, ND, 0);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(-HW, HH, -HD);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(-HW * ND, HH, HD * ND);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(HW, HH, HD);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(HW * ND, HH, -HD * ND);
  end;
  if cpBottom in FParts then
  begin
    glNormal3f(0, -ND, 0);
    xglTexCoord2fv(@NullTexPoint);
    glVertex3f(-HW, -HH, -HD);
    xglTexCoord2fv(@XTexPoint);
    glVertex3f(HW * ND, -HH, -HD * ND);
    xglTexCoord2fv(@XYTexPoint);
    glVertex3f(HW, -HH, HD);
    xglTexCoord2fv(@YTexPoint);
    glVertex3f(-HW * ND, -HH, HD * ND);
  end;
  glEnd;
end;

function TOSWCube.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  HW, HH, HD: Single;
  Connectivity: TConnectivity;
  Silhouette: TOSWSilhouette;
begin
  Connectivity := TConnectivity.Create(True);
  HW := FCubeSize[0] * 0.5;
  HH := FCubeSize[1] * 0.5;
  HD := FCubeSize[2] * 0.5;
  if cpFront in FParts then
    Connectivity.AddQuad(AffineVectorMake(HW, HH, HD), AffineVectorMake(-HW, HH, HD),
      AffineVectorMake(-HW, -HH, HD), AffineVectorMake(HW, -HH, HD));
  if cpBack in FParts then
    Connectivity.AddQuad(AffineVectorMake(HW, HH, -HD), AffineVectorMake(HW, -HH, -HD),
      AffineVectorMake(-HW, -HH, -HD), AffineVectorMake(-HW, HH, -HD));
  if cpLeft in FParts then
    Connectivity.AddQuad(AffineVectorMake(-HW, HH, HD), AffineVectorMake(-HW, HH, -HD),
      AffineVectorMake(-HW, -HH, -HD), AffineVectorMake(-HW, -HH, HD));
  if cpRight in FParts then
    Connectivity.AddQuad(AffineVectorMake(HW, HH, HD), AffineVectorMake(HW, -HH, HD),
      AffineVectorMake(HW, -HH, -HD), AffineVectorMake(HW, HH, -HD));
  if cpTop in FParts then
    Connectivity.AddQuad(AffineVectorMake(-HW, HH, -HD), AffineVectorMake(-HW, HH, HD),
      AffineVectorMake(HW, HH, HD), AffineVectorMake(HW, HH, -HD));
  if cpBottom in FParts then
    Connectivity.AddQuad(AffineVectorMake(-HW, -HH, -HD), AffineVectorMake(HW, -HH, -HD),
      AffineVectorMake(HW, -HH, HD), AffineVectorMake(-HW, -HH, HD));
  Silhouette := nil;
  Connectivity.CreateSilhouette(SilhouetteParameters, Silhouette, False);
  Result := Silhouette;
  Connectivity.Free;
end;

procedure TOSWCube.SetCubeWidth(Value: Single);
begin
  if Value <> FCubeSize[0] then
  begin
    FCubeSize[0] := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.SetCubeHeight(Value: Single);
begin
  if Value <> FCubeSize[1] then
  begin
    FCubeSize[1] := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.SetCubeDepth(Value: Single);
begin
  if Value <> FCubeSize[2] then
  begin
    FCubeSize[2] := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.SetParts(Value: TCubeParts);
begin
  if Value <> FParts then
  begin
    FParts := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.SetNormalDirection(Value: TNormalDirection);
begin
  if Value <> FNormalDirection then
  begin
    FNormalDirection := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TOSWCube) then
  begin
    FCubeSize := TOSWCube(Source).FCubeSize;
    FParts := TOSWCube(Source).FParts;
    FNormalDirection := TOSWCube(Source).FNormalDirection;
  end;
  inherited Assign(Source);
end;

function TOSWCube.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := FCubeSize[0] * 0.5;
  Result[1] := FCubeSize[1] * 0.5;
  Result[2] := FCubeSize[2] * 0.5;
  Result[3] := 0;
end;

function TOSWCube.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
var
  P: array[0..5] of TVector;
  LocalVector, LocalStart, Point: TVector;
  Size: TAffineVector;
  I: Integer;
  T, HalfScale: Single;
begin
  LocalStart := AbsoluteToLocal(RayStart);
  SetVector(LocalVector, VectorNormalize(AbsoluteToLocal(RayVector)));
  HalfScale := 0.5001;
  Size[0] := FCubeSize[0] * HalfScale;
  Size[1] := FCubeSize[1] * HalfScale;
  Size[2] := FCubeSize[2] * HalfScale;
  P[0] := XHmgVector;
  P[1] := YHmgVector;
  P[2] := ZHmgVector;
  SetVector(P[3], -1, 0, 0, 0);
  SetVector(P[4], 0, -1, 0, 0);
  SetVector(P[5], 0, 0, -1, 0);
  for I := 0 to 5 do
    if VectorDotProduct(P[I], LocalVector) > 0 then
    begin
      T := -(P[I][0] * LocalStart[0] + P[I][1] * LocalStart[1] + P[I][2] * LocalStart[2] + 0.5 * FCubeSize[I mod 3]) /
        (P[I][0] * LocalVector[0] + P[I][1] * LocalVector[1] + P[I][2] * LocalVector[2]);
      MakePoint(Point, T * LocalVector[0] + LocalStart[0], T * LocalVector[1] + LocalStart[1],
        T * LocalVector[2] + LocalStart[2]);
      if (Abs(Point[0]) <= Size[0]) and (Abs(Point[1]) <= Size[1]) and (Abs(Point[2]) <= Size[2]) and
        (VectorDotProduct(VectorSubtract(Point, LocalStart), LocalVector) > 0) then
      begin
        if IntersectPoint <> nil then
          MakePoint(IntersectPoint^, LocalToAbsolute(Point));
        if IntersectNormal <> nil then
          MakeVector(IntersectNormal^, LocalToAbsolute(VectorNegate(P[I])));
        Result := True;
        Exit;
      end;
    end;
  Result := False;
end;

procedure TOSWCube.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('CubeSize', ReadData, WriteData,
    (FCubeSize[0] <> 1) or (FCubeSize[1] <> 1) or (FCubeSize[2] <> 1));
end;

procedure TOSWCube.ReadData(Stream: TStream);
begin
  Stream.Read(FCubeSize, SizeOf(FCubeSize));
end;

procedure TOSWCube.WriteData(Stream: TStream);
begin
  Stream.Write(FCubeSize, SizeOf(FCubeSize));
end;

constructor TOSWQuadricObject.Create(AOwner: TComponent); {@009F9FA0}
begin
end;

procedure TOSWQuadricObject.SetNormals(Value: TNormalSmoothing); {@009F9FE4}
begin
end;

procedure TOSWQuadricObject.SetNormalDirection(Value: TNormalDirection); {@009F9FFC}
begin
end;

procedure TOSWQuadricObject.Assign(Source: TPersistent); {@009FA014}
begin
end;

constructor TOSWSphere.Create(AOwner: TComponent); {@009FA058}
begin
end;

procedure TOSWSphere.BuildList(var rci: TRenderContextInfo); {@009FA0CC}
begin
end;

function TOSWSphere.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@009FA978}
begin
end;

function TOSWSphere.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; {@009FAA34}
begin
end;

procedure TOSWSphere.SetBottom(Value: TAngleLimit1); {@009FABAC}
begin
end;

procedure TOSWSphere.SetBottomCap(Value: TCapType); {@009FABC4}
begin
end;

procedure TOSWSphere.SetRadius(Value: Single); {@009FABDC}
begin
end;

procedure TOSWSphere.SetSlices(Value: Integer); {@009FAC08}
begin
end;

procedure TOSWSphere.SetStacks(Value: Integer); {@009FAC30}
begin
end;

procedure TOSWSphere.SetStart(Value: TAngleLimit2); {@009FAC58}
begin
end;

procedure TOSWSphere.SetStop(Value: TAngleLimit2); {@009FAC74}
begin
end;

procedure TOSWSphere.SetTop(Value: TAngleLimit1); {@009FAC90}
begin
end;

procedure TOSWSphere.SetTopCap(Value: TCapType); {@009FACA8}
begin
end;

procedure TOSWSphere.Assign(Source: TPersistent); {@009FACC0}
begin
end;

function TOSWSphere.AxisAlignedDimensionsUnscaled: TVector; {@009FAD44}
begin
end;

function TOSWPlane.ScreenRect(ASceneBuffer: TOSWSceneBuffer): TRect;
begin
end;

function TOSWPlane.PointDistance(const V: TVector): Single;
begin
end;

function TOSWSprite.StoreAlphaChannel: Boolean;
begin
end;

procedure TOSWSprite.SetSize(Value, Value2: Single);
begin
end;

function TOSWLineBase.StoreLineWidth: Boolean;
begin
end;

function TOSWNodedLines.StoreNodeSize: Boolean;
begin
end;

procedure TOSWLines.SetNurbsOrder(Value: Integer);
begin
end;

procedure TOSWLines.SetNurbsTolerance(Value: Single);
begin
end;

procedure TOSWQuadricObject.SetNormalQuadricOrientation(Value: PGLUQuadric);
begin
end;

procedure TOSWQuadricObject.SetInvertedQuadricOrientation(Value: PGLUQuadric);
begin
end;

end.
