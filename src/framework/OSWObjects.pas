unit OSWObjects;
interface
uses Classes, Types, OSWOpenGLTokens, OSWScene, OSWMisc, OSWGeometry, OSWTexture, OSWState, OSWSerializer, OSWContext, OSWVectorLists, OSWSilhouette, OSWVectorTypes;
type
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;

  TVertexRec = record // @size $38
    Position: TVector3f; // @offset $00
    Normal: TVector3f; // @offset $0C
    Binormal: TVector3f; // @offset $18
    Tangent: TVector3f; // @offset $24
    TexCoord: TVector2f; // @offset $30
  end;
  PVertexRec = ^TVertexRec;

  TOSWDummyCube = class(TOSWCameraInvariantObject) // @size $C8
  private
    FCubeSize: Single; // @offset $B0
    FEdgeColor: TOSWColor; // @offset $B4
    FVisibleAtRunTime: Boolean; // @offset $B8
    FAmalgamate: Boolean; // @offset $B9
    FGroupList: TOSWListHandle; // @offset $BC
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent; // @offset $C0
  protected
    procedure SetCubeSize(const Value: Single); // @addr $875708
    procedure SetEdgeColor(const Value: TOSWColor); // @addr $875734
    procedure SetVisibleAtRunTime(const Value: Boolean); // @addr $875758
    procedure SetAmalgamate(const Value: Boolean); // @addr $875770
  public
    constructor Create(AOwner: TComponent); override; // @addr $8753B8 @slot $2C
    destructor Destroy; override; // @addr $875450
    procedure Assign(Source: TPersistent); override; // @addr $87548C @slot $08
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $8754E0 @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $875510 @slot $64
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $87551C @slot $90
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $875544 @slot $98
    procedure StructureChanged; override; // @addr $875644 @slot $A0
    function BarycenterAbsolutePosition: TVector; override; // @addr $875664 @slot $50 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
  published
    property CubeSize: Single read FCubeSize write SetCubeSize;
    property EdgeColor: TOSWColor read FEdgeColor write SetEdgeColor;
    property VisibleAtRunTime: Boolean read FVisibleAtRunTime write SetVisibleAtRunTime default False;
    property Amalgamate: Boolean read FAmalgamate write SetAmalgamate default False;
    property CamInvarianceMode default cimNone;
    property OnVisibilityDetermination: TOSWVisibilityDeterminationEvent read FOnVisibilityDetermination write FOnVisibilityDetermination;
  end;

  TPlaneStyle = (psSingleQuad, psTileTexture); // @size $01
  TPlaneStyles = set of TPlaneStyle; // @size $01

  TOSWPlane = class(TOSWCustomSceneObject) // @size $D4
  private
    FXOffset: Single; // @offset $A8
    FYOffset: Single; // @offset $AC
    FXScope: Single; // @offset $B0
    FYScope: Single; // @offset $B4
    FWidth: Single; // @offset $B8
    FHeight: Single; // @offset $BC
    FXTiles: Cardinal; // @offset $C0
    FYTiles: Cardinal; // @offset $C4
    FStyle: TPlaneStyles; // @offset $C8
    FMesh: array of array of TVertexRec; // @offset $CC
    FNoZWrite: Boolean; // @offset $D0
    procedure SetHeight(Value: Single); // @unbound
    procedure SetWidth(Value: Single); // @unbound
    procedure SetXOffset(Value: Single); // @unbound
    procedure SetXScope(Value: Single); // @unbound
    procedure SetXTiles(Value: Cardinal); // @unbound
    procedure SetYOffset(Value: Single); // @unbound
    procedure SetYScope(Value: Single); // @unbound
    procedure SetYTiles(Value: Cardinal); // @unbound
    procedure SetStyle(Value: TPlaneStyles); // @unbound
    procedure SetNoZWrite(Value: Boolean); // @unbound
    function StoreXScope: Boolean; // @unbound
    function StoreYScope: Boolean; // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
  published
    property Height: Single read FHeight write SetHeight;
    property Width: Single read FWidth write SetWidth;
    property XOffset: Single read FXOffset write SetXOffset;
    property XScope: Single read FXScope write SetXScope stored StoreXScope;
    property XTiles: Cardinal read FXTiles write SetXTiles default 1;
    property YOffset: Single read FYOffset write SetYOffset;
    property YScope: Single read FYScope write SetYScope stored StoreYScope;
    property YTiles: Cardinal read FYTiles write SetYTiles default 1;
    property Style: TPlaneStyles read FStyle write SetStyle default [psSingleQuad, psTileTexture];
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
  public
    procedure BuildList(var rci: TRenderContextInfo); override; // @unbound
    procedure Assign(Source: TPersistent); override; // @unbound
    function AxisAlignedDimensionsUnscaled : TVector; override; // @unbound @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function RayCastIntersect(const rayStart, rayVector : TVector; intersectPoint : PVector4f; intersectNormal : PVector4f) : Boolean; override; // @unbound
    function GenerateSilhouette(const silhouetteParameters : TOSWSilhouetteParameters) : TOSWSilhouette; override; // @unbound
    function ScreenRect(buf: TOSWSceneBuffer): TRect; // @unbound
    function PointDistance(const aPoint : TVector) : Single; // @unbound
  end;

  TOSWSprite = class(TOSWCustomSceneObject) // @size $17C
  public
    FWidth: Single; // @offset $A8
    FHeight: Single; // @offset $AC
    FRotation: Single; // @offset $B0
    FTurn: Single; // @offset $B4
    FAlphaChannel: Single; // @offset $B8
    FMirrorU: Boolean; // @offset $BC
    FMirrorV: Boolean; // @offset $BD
    FNoZWrite: Boolean; // @offset $BE
    FNoZTest: Boolean; // @offset $BF
    FUseLifeColor: Boolean; // @offset $C0
    FLerpScale: Boolean; // @offset $C1
    FLerpRotation: Boolean; // @offset $C2
    FStartScale: Single; // @offset $C4
    FStartRotation: Single; // @offset $C8
    FStartColor: TOSWColor; // @offset $CC
    FStartTime: Single; // @offset $D0
    FStartPower: Single; // @offset $D4
    FLifeColor: TOSWColor; // @offset $D8
    FLifeTime: Single; // @offset $DC
    FEndScale: Single; // @offset $E0
    FEndRotation: Single; // @offset $E4
    FEndColor: TOSWColor; // @offset $E8
    FEndTime: Single; // @offset $EC
    FEndPower: Single; // @offset $F0
    FBirthTime: Single; // @offset $F4
    FCurrTime: Single; // @offset $F8
    FOnEndTimeReached: TNotifyEvent; // @offset $100
    FTimeLoop: Boolean; // @offset $108
    FTimeLoopBackward: Boolean; // @offset $109
    FTimeBounceBackward: Boolean; // @offset $10A
    FSleepTime: Single; // @offset $10C
    FStartPosition: TAffineVector; // @offset $110
    FEndPosition: TAffineVector; // @offset $11C
    FLerpPosition: Boolean; // @offset $128
    FLerpAround: Boolean; // @offset $129
    FTexScale: TAffineVector; // @offset $12C
    FTexScroll: TAffineVector; // @offset $138
    FTexOffset: TAffineVector; // @offset $144
    FTurnTime: Single; // @offset $150
    FTurnDelta: Single; // @offset $154
    FScrollTime: Single; // @offset $158
    FScrollDelta: Single; // @offset $15C
    FAlphaStartFactor: Single; // @offset $160
    FAlphaEndFactor: Single; // @offset $164
    FAlphaTime: Single; // @offset $168
    FAlphaDelta: Single; // @offset $16C
    FAlphaPower: Single; // @offset $170
    FAlphaReset: Boolean; // @offset $174
    FAlphaDisabled: Boolean; // @offset $175
    FAlphaInvisible: Boolean; // @offset $176
    FEnabled: Boolean; // @offset $177
    FAlphaFactor: Single; // @offset $178
    procedure SetWidth(Value: Single); // @addr $876B7C
    procedure SetHeight(Value: Single); // @addr $876B9C
    procedure SetRotation(Value: Single); // @addr $876BBC
    procedure SetAlphaChannel(Value: Single); // @addr $876BDC
    procedure SetNoZWrite(Value: Boolean); // @addr $876C54
    procedure SetNoZTest(Value: Boolean); // @addr $876C5C
    procedure SetMirrorU(Value: Boolean); // @addr $876C64
    procedure SetMirrorV(Value: Boolean); // @addr $876C6C
    procedure SetSquareSize(Value: Single); // @addr $876CB0
    function GetCurrTimeColor: TVector; // @addr $876CCC @ida "void __usercall $name(TOSWSprite *Self@<eax>, float *Result@<edx>);"
    function GetCurrTimeScale: Single; // @addr $876E48
    function GetCurrTimeRotation: Single; // @addr $876FB4
    function GetCurrTimePosition: TAffineVector; // @addr $877100 @ida "void __usercall $name(TOSWSprite *Self@<eax>, float *Result@<edx>);"
    procedure AssignData(Source: TPersistent); // @addr $875A64
    procedure SetStartColor(Value: TOSWColor); // @addr $876C8C
    procedure SetLifeColor(Value: TOSWColor); // @addr $876C98
    procedure SetEndColor(Value: TOSWColor); // @addr $876CA4
    constructor Create(AOwner: TComponent); override; // @addr $87579C @slot $2C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $8767D4 @slot $98
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8767FC @slot $30
    function StoreAlphaChannel: Boolean; // @addr $876C38
    function GetFrontProperties: TOSWFaceProperties; // @addr $876C74
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $875E00 @slot $90
    destructor Destroy; override; // @addr $875A1C
    procedure Assign(Source: TPersistent); override; // @addr $875D78 @slot $08
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $875DBC @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
  published
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property Rotation: Single read FRotation write SetRotation;
    property Turn: Single read FTurn write FTurn;
    property AlphaChannel: Single read FAlphaChannel write SetAlphaChannel stored StoreAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
    property NoZTest: Boolean read FNoZTest write SetNoZTest;
    property MirrorU: Boolean read FMirrorU write SetMirrorU default False;
    property MirrorV: Boolean read FMirrorV write SetMirrorV default False;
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
    property AlphaBlend: Single read FAlphaFactor write FAlphaFactor;
  public
    procedure SetSize(const width, height : Single); // @unbound
  end;

  TOSWPointStyle = (psSquare, psRound, psSmooth, psSmoothAdditive, psSquareAdditive); // @size $01

  TOSWPointParameters = class(TOSWUpdateAbleObject) // @size $2C
  private
    FEnabled: Boolean; // @offset $18
    FMinSize: Single; // @offset $1C
    FMaxSize: Single; // @offset $20
    FFadeTresholdSize: Single; // @offset $24
    FDistanceAttenuation: TOSWCoordinates; // @offset $28
    procedure SetEnabled(Value: Boolean); // @unbound
    procedure SetMinSize(Value: Single); // @unbound
    procedure SetMaxSize(Value: Single); // @unbound
    procedure SetFadeTresholdSize(Value: Single); // @unbound
    procedure SetDistanceAttenuation(Value: TOSWCoordinates); // @unbound
  public
    constructor Create(AOwner: TPersistent); override; // @unbound
    destructor Destroy; override; // @unbound
  published
    property Enabled: Boolean read FEnabled write SetEnabled default False;
    property MinSize: Single read FMinSize write SetMinSize stored False;
    property MaxSize: Single read FMaxSize write SetMaxSize stored False;
    property FadeTresholdSize: Single read FFadeTresholdSize write SetFadeTresholdSize stored False;
    property DistanceAttenuation: TOSWCoordinates read FDistanceAttenuation write SetDistanceAttenuation;
  public
    procedure Assign(Source : TPersistent); override; // @unbound
    procedure DefineProperties(Filer: TFiler); override; // @unbound
    procedure ReadData(Stream: TStream); // @unbound
    procedure WriteData(Stream: TStream); // @unbound
    procedure Apply; // @unbound
    procedure UnApply; // @unbound
  end;

  TOSWPoints = class(TOSWImmaterialSceneObject) // @size $C0
  private
    FPositions: TAffineVectorList; // @offset $A8
    FColors: TVectorList; // @offset $AC
    FSize: Single; // @offset $B0
    FStyle: TOSWPointStyle; // @offset $B4
    FPointParameters: TOSWPointParameters; // @offset $B8
    FStatic: Boolean; // @offset $BC
    FNoZWrite: Boolean; // @offset $BD
    procedure SetNoZWrite(Value: Boolean); // @unbound
    procedure SetStatic(Value: Boolean); // @unbound
    procedure SetSize(Value: Single); // @unbound
    procedure SetStyle(Value: TOSWPointStyle); // @unbound
    function StoreSize: Boolean; // @unbound
    procedure SetPointParameters(Value: TOSWPointParameters); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
  published
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
    property Static: Boolean read FStatic write SetStatic;
    property Size: Single read FSize write SetSize stored StoreSize;
    property Style: TOSWPointStyle read FStyle write SetStyle default psSquare;
    property PointParameters: TOSWPointParameters read FPointParameters write SetPointParameters;
  public
    procedure Assign(Source : TPersistent); override; // @unbound
    procedure BuildList(var rci: TRenderContextInfo); override; // @unbound
    procedure SetPositions(const val : TAffineVectorList); // @unbound
    procedure SetColors(const val : TVectorList); // @unbound
    property Positions: TAffineVectorList read FPositions write SetPositions;
    property Colors: TVectorList read FColors write SetColors;
  end;

  TLineNodesAspect = (lnaInvisible, lnaAxes, lnaCube, lnaDodecahedron); // @size $01
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop); // @size $01

  TOSWLinesNode = class(TOSWNode) // @size $20
  public
    FColor: TOSWColor; // @offset $1C
    constructor Create(Collection: TCollection); override; // @addr $87780C @slot $1C
    destructor Destroy; override; // @addr $877898
    procedure Assign(Source: TPersistent); override; // @addr $8778C8 @slot $08
    procedure SetColor(Value: TOSWColor); // @addr $8778F8
    procedure OnColorChange(Sender: TObject); // @addr $877904
    function StoreColor: Boolean; // @addr $87791C
  published
    property Color: TOSWColor read FColor write SetColor stored StoreColor;
  end;

  TOSWLinesNodes = class(TOSWNodes) // @size $1C
  public
    constructor Create(AOwner: TComponent); reintroduce; // @addr $877950
    procedure NotifyChange; override; // @addr $87798C @slot $28
  end;

  TOSWLineBase = class(TOSWImmaterialSceneObject) // @size $DC @methodorder source
  private
    FLineColor: TOSWColor; // @offset $A8
    FLinePattern: Word; // @offset $AC
    FLineWidth: Single; // @offset $B0
    FAntiAliased: Boolean; // @offset $B4
    FSavedLineWidth: Single; // @offset $B8
    FSavedStippleFactor: Integer; // @offset $BC
    FSavedStipplePattern: Word; // @offset $C0
    FSavedColor: TVector; // @offset $C4
    FSavedBlendSource: TBlendFunction; // @offset $D4
    FSavedBlendDestination: TDstBlendFunction; // @offset $D5
    FSavedLighting: Boolean; // @offset $D6
    FSavedLineSmooth: Boolean; // @offset $D7
    FSavedLineStipple: Boolean; // @offset $D8
    FSavedBlend: Boolean; // @offset $D9
  protected
    procedure SetLineColor(const Value: TOSWColor); // @addr $877384
    procedure SetLinePattern(const Value: Word); // @addr $8773A4
    procedure SetLineWidth(const Value: Single); // @addr $8773C0
    function StoreLineWidth: Boolean; // @addr $8773EC
    procedure SetAntiAliased(const Value: Boolean); // @addr $877408
  public
    constructor Create(AOwner: TComponent); override; // @addr $8772B4 @slot $2C
    destructor Destroy; override; // @addr $877330
    procedure Assign(Source: TPersistent); override; // @addr $877420 @slot $08
    procedure NotifyChange(Sender: TObject); override; // @addr $877360 @slot $34
    procedure SetupLineStyle(var RCI: TRenderContextInfo); // @addr $877478
    procedure RestoreLineStyle(var RCI: TRenderContextInfo); // @addr $877624
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $8776B8
  published
    property AntiAliased: Boolean read FAntiAliased write SetAntiAliased default False;
    property LineColor: TOSWColor read FLineColor write SetLineColor;
    property LinePattern: Word read FLinePattern write SetLinePattern default $FFFF;
    property LineWidth: Single read FLineWidth write SetLineWidth stored StoreLineWidth;
    property Visible: Boolean read FVisible write SetVisible default True;
  public
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TOSWNodedLines = class(TOSWLineBase) // @size $100
  public
    FNodes: TOSWLinesNodes; // @offset $E0
    FNodesAspect: TLineNodesAspect; // @offset $E4
    FNodeColor: TOSWColor; // @offset $E8
    FNodeSize: Single; // @offset $EC
    FPreviousNodeColor: TVector; // @offset $F0
    procedure AddNode(const Value: TVector); overload; // @addr $877D88
    procedure SetNodesAspect(Value: TLineNodesAspect); // @addr $877AA8
    procedure SetNodeColor(Value: TOSWColor); // @addr $877AC0
    procedure SetNodes(Value: TOSWLinesNodes); // @addr $877B54
    procedure SetNodeSize(Value: Single); // @addr $877B70
    function StoreNodeSize: Boolean; // @addr $877BAC
    constructor Create(AOwner: TComponent); override; // @addr $8779C0 @slot $2C
    destructor Destroy; override; // @addr $877A6C
    procedure Assign(Source: TPersistent); override; // @addr $877BC8 @slot $08
    procedure OnNodeColorChanged(Sender: TObject); // @addr $877AE0
    procedure DrawNode(var RCI: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor); // @addr $877C28
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $877D34 @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
  published
    property Nodes: TOSWLinesNodes read FNodes write SetNodes;
    property NodeColor: TOSWColor read FNodeColor write SetNodeColor;
    property NodesAspect: TLineNodesAspect read FNodesAspect write SetNodesAspect default lnaAxes;
    property NodeSize: Single read FNodeSize write SetNodeSize stored StoreNodeSize;
  public
    procedure AddNode(const coords : TOSWCoordinates); overload; // @unbound @identity AddNodeCoordinates
    procedure AddNode(const X, Y, Z: Single); overload; // @unbound @identity AddNodeXYZ
    procedure AddNode(const value : TAffineVector); overload; // @unbound @identity AddNodeAffine
  end;

  TLinesOption = (loUseNodeColorForLines, loColorLogicXor); // @size $01
  TLinesOptions = set of TLinesOption; // @size $01

  TOSWLines = class(TOSWNodedLines) // @size $114
  public
    FDivision: Integer; // @offset $100
    FLineSplineMode: TLineSplineMode; // @offset $104
    FLineOptions: TLinesOptions; // @offset $105
    FNURBSOrder: Integer; // @offset $108
    FNURBSTolerance: Single; // @offset $10C
    FNURBSKnots: TSingleList; // @offset $110
    constructor Create(AOwner: TComponent); override; // @addr $877DB0 @slot $2C
    destructor Destroy; override; // @addr $877E1C
    procedure SetDivision(Value: Integer); // @addr $877E4C
    procedure SetOptions(Value: TLinesOptions); // @addr $877E74
    procedure SetSplineMode(Value: TLineSplineMode); // @addr $877E8C
    procedure Assign(Source: TPersistent); override; // @addr $877EA4 @slot $08
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $877F38 @slot $90
  published
    property Division: Integer read FDivision write SetDivision default 10;
    property SplineMode: TLineSplineMode read FLineSplineMode write SetSplineMode default lsmLines;
    property Options: TLinesOptions read FLineOptions write SetOptions;
  public
    procedure SetNURBSOrder(const val : Integer); // @unbound
    procedure SetNURBSTolerance(const val : Single); // @unbound
  end;

  TCubePart = (cpTop, cpBottom, cpFront, cpBack, cpLeft, cpRight); // @size $01
  TCubeParts = set of TCubePart; // @size $01

  TOSWCube = class(TOSWCustomSceneObject) // @size $B8
  private
    FCubeSize: TAffineVector; // @offset $A8
    FParts: TCubeParts; // @offset $B4
    FNormalDirection: TNormalDirection; // @offset $B5
    procedure SetCubeWidth(Value: Single); // @unbound
    procedure SetCubeHeight(Value: Single); // @unbound
    procedure SetCubeDepth(Value: Single); // @unbound
    procedure SetNormalDirection(Value: TNormalDirection); // @unbound
    procedure SetParts(Value: TCubeParts); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
  published
    property CubeWidth: Single read FCubeSize[0] write SetCubeWidth stored False;
    property CubeHeight: Single read FCubeSize[1] write SetCubeHeight stored False;
    property CubeDepth: Single read FCubeSize[2] write SetCubeDepth stored False;
    property NormalDirection: TNormalDirection read FNormalDirection write SetNormalDirection default ndOutside;
    property Parts: TCubeParts read FParts write SetParts default [cpTop, cpBottom, cpFront, cpBack, cpLeft, cpRight];
  public
    procedure BuildList(var rci : TRenderContextInfo); override; // @unbound
    function GenerateSilhouette( const silhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @unbound
    procedure Assign(Source: TPersistent); override; // @unbound
    function AxisAlignedDimensionsUnscaled : TVector; override; // @unbound @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function RayCastIntersect(const rayStart, rayVector : TVector; intersectPoint : PVector4f; intersectNormal : PVector4f) : Boolean; override; // @unbound
    procedure DefineProperties(Filer: TFiler); override; // @unbound
    procedure ReadData(Stream: TStream); // @unbound
    procedure WriteData(Stream: TStream); // @unbound
  end;

  TNormalSmoothing = (nsFlat, nsSmooth, nsNone); // @size $01

  TOSWQuadricObject = class(TOSWCustomSceneObject) // @size $AC
  protected
    FNormals: TNormalSmoothing; // @offset $A8
    FNormalDirection: TNormalDirection; // @offset $A9
    constructor Create(AOwner: TComponent); override; // @addr $878614 @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $878688 @slot $08
    procedure SetNormals(Value: TNormalSmoothing); // @addr $878658
    procedure SetNormalDirection(Value: TNormalDirection); // @addr $878670
  published
    property Normals: TNormalSmoothing read FNormals write SetNormals default nsSmooth;
    property NormalDirection: TNormalDirection read FNormalDirection write SetNormalDirection default ndOutside;
  public
    procedure SetupQuadricParams(quadric : PGLUQuadric); // @unbound
    procedure SetNormalQuadricOrientation(quadric : PGLUQuadric); // @unbound
    procedure SetInvertedQuadricOrientation(quadric : PGLUQuadric); // @unbound
  end;

  TAngleLimit1 = -90..90; // @size $01
  TAngleLimit2 = 0..360; // @size $02
  TCapType = (ctNone, ctCenter, ctFlat); // @size $01

  TOSWSphere = class(TOSWQuadricObject) // @size $C4
  public
    FRadius: Single; // @offset $B0
    FSlices: Integer; // @offset $B4
    FStacks: Integer; // @offset $B8
    FTop: TAngleLimit1; // @offset $BC
    FBottom: TAngleLimit1; // @offset $BD
    FStart: TAngleLimit2; // @offset $BE
    FStop: TAngleLimit2; // @offset $C0
    FTopCap: TCapType; // @offset $C2
    FBottomCap: TCapType; // @offset $C3
    constructor Create(AOwner: TComponent); override; // @addr $8786CC @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $879334 @slot $08
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $8793B8 @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure SetBottom(Value: TAngleLimit1); // @addr $879220
    procedure SetBottomCap(Value: TCapType); // @addr $879238
    procedure SetRadius(Value: Single); // @addr $879250
    procedure SetStart(Value: TAngleLimit2); // @addr $8792CC
    procedure SetStop(Value: TAngleLimit2); // @addr $8792E8
    procedure SetTop(Value: TAngleLimit1); // @addr $879304
    procedure SetTopCap(Value: TCapType); // @addr $87931C
    procedure SetSlices(Value: Integer); // @addr $87927C
    procedure SetStacks(Value: Integer); // @addr $8792A4
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $878FEC @slot $64
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @addr $8790A8 @slot $68
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $878740 @slot $90
  published
    property Bottom: TAngleLimit1 read FBottom write SetBottom default -90;
    property BottomCap: TCapType read FBottomCap write SetBottomCap default ctNone;
    property Radius: Single read FRadius write SetRadius;
    property Slices: Integer read FSlices write SetSlices default 16;
    property Stacks: Integer read FStacks write SetStacks default 16;
    property Start: TAngleLimit2 read FStart write SetStart default 0;
    property Stop: TAngleLimit2 read FStop write SetStop default 360;
    property Top: TAngleLimit1 read FTop write SetTop default 90;
    property TopCap: TCapType read FTopCap write SetTopCap default ctNone;
  end;

  TOSWPolygonBase = class(TOSWCustomSceneObject) // @size $B4
  private
    FDivision: Integer; // @offset $A8
    FSplineMode: TLineSplineMode; // @offset $AC
    procedure SetNodes(Value: TOSWNodes); // @unbound
    procedure SetDivision(Value: Integer); // @unbound
    procedure SetSplineMode(Value: TLineSplineMode); // @unbound
  protected
    FNodes: TOSWNodes; // @offset $B0
    procedure CreateNodes; dynamic; // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
  published
    property Nodes: TOSWNodes read FNodes write SetNodes;
    property Division: Integer read FDivision write SetDivision default 10;
    property SplineMode: TLineSplineMode read FSplineMode write SetSplineMode default lsmLines;
  public
    procedure Assign(Source: TPersistent); override; // @unbound
    procedure NotifyChange(Sender : TObject); override; // @unbound
    procedure AddNode(const coords : TOSWCoordinates); overload; // @unbound @identity AddNodeCoordinates
    procedure AddNode(const X, Y, Z: Single); overload; // @unbound @identity AddNodeXYZ
    procedure AddNode(const value : TVector); overload; // @unbound @identity AddNodeVector
    procedure AddNode(const value : TAffineVector); overload; // @unbound @identity AddNodeAffine
  end;

  TMirrorOption = (moUseStencil, moOpaque, moMirrorPlaneClip, moClearZBuffer); // @size $01
  TMirrorOptions = set of TMirrorOption; // @size $01

  TOSWMirror = class(TOSWCustomSceneObject) // @size $C8
  private
    FMirrorObject: TOSWBaseSceneObject; // @offset $A8
    FWidth: Single; // @offset $AC
    FHeight: Single; // @offset $B0
    FRendering: Boolean; // @offset $B4
    FMirrorOptions: TMirrorOptions; // @offset $B5
    FOnBeginRenderingMirrors: TNotifyEvent; // @offset $B8
    FOnEndRenderingMirrors: TNotifyEvent; // @offset $C0
    procedure SetMirrorObject(Value: TOSWBaseSceneObject); // @unbound
    procedure SetMirrorOptions(Value: TMirrorOptions); // @unbound
    procedure SetHeight(Value: Single); // @unbound
    procedure SetWidth(Value: Single); // @unbound
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
  published
    property MirrorObject: TOSWBaseSceneObject read FMirrorObject write SetMirrorObject;
    property MirrorOptions: TMirrorOptions read FMirrorOptions write SetMirrorOptions default [moUseStencil];
    property Height: Single read FHeight write SetHeight;
    property Width: Single read FWidth write SetWidth;
    property OnBeginRenderingMirrors: TNotifyEvent read FOnBeginRenderingMirrors write FOnBeginRenderingMirrors;
    property OnEndRenderingMirrors: TNotifyEvent read FOnEndRenderingMirrors write FOnEndRenderingMirrors;
  public
    procedure Assign(Source: TPersistent); override; // @unbound
    function AxisAlignedDimensionsUnscaled: TVector; override; // @unbound @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure BuildList(var rci : TRenderContextInfo); override; // @unbound
    procedure ClearZBufferArea(var rci: TRenderContextInfo); // @unbound
    procedure DoRender(var rci : TRenderContextInfo; renderSelf, renderChildren : Boolean); override; // @unbound
  end;

  TOSWTeapot = class(TOSWCustomSceneObject) // @size $AC
  private
    FGrid: Cardinal; // @offset $A8
  public
    constructor Create(AOwner: TComponent); override; // @unbound
  public
    procedure BuildList(var rci : TRenderContextInfo); override; // @unbound
  end;

  TOSWDodecahedron = class(TOSWCustomSceneObject) // @size $A8
  public
    procedure BuildList(var RCI: TRenderContextInfo); override; // @unbound
  end;

procedure CubeWireframeBuildList(var RCI: TRenderContextInfo; Size: Single; Stipple: Boolean; const Color: TVector); // @addr $875028
procedure IcosahedronBuildList; // @unbound
procedure DodecahedronBuildList; // @addr $875304

var
  TangentAttributeName: AnsiString = 'Tangent'; // @addr $8FAD8C
  BinormalAttributeName: AnsiString = 'Binormal'; // @addr $8FAD90

implementation

uses SysUtils, OSWXOpenGL, OSWOpenGL, OSWSpline, XDateTimeManager;

const
  cDefaultPointSize: Single = 1.0; // @unbound

{ @routine $875028 CubeWireframeBuildList }
procedure CubeWireframeBuildList(var RCI: TRenderContextInfo; Size: Single; Stipple: Boolean; const Color: TVector);
var
  Lo, Hi, SavedWidth: Single;
  SavedFactor: Integer;
  SavedPattern: Word;
  SavedFace, SavedMode: Cardinal;
  SavedSource: TBlendFunction;
  SavedDestination: TDstBlendFunction;
  SavedLighting, SavedSmooth, SavedStipple, SavedBlend, SavedMaterial: Boolean;
  SavedColor: TVector;
begin
  SavedLighting := stLighting in RCI.States.EnabledStates;
  SavedSmooth := stLineSmooth in RCI.States.EnabledStates;
  SavedWidth := RCI.States.LineWidth;
  SavedMaterial := stColorMaterial in RCI.States.EnabledStates;
  SavedFace := RCI.States.ColorMaterialFace;
  SavedMode := RCI.States.ColorMaterialMode;
  glGetFloatv($0B00, @SavedColor);
  RCI.States.Disable(stLighting);
  RCI.States.Enable(stLineSmooth);
  if Stipple then
  begin
    SavedStipple := stLineStipple in RCI.States.EnabledStates;
    SavedBlend := stBlend in RCI.States.EnabledStates;
    SavedSource := RCI.States.BlendSourceAlpha;
    SavedDestination := RCI.States.BlendDestinationAlpha;
    SavedFactor := RCI.States.LineStippleFactor;
    SavedPattern := RCI.States.LineStipplePattern;
    RCI.States.Enable(stLineStipple);
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetLineStippleFactor(1);
    RCI.States.SetLineStipplePattern($CCCC);
  end;
  RCI.States.SetLineWidth(1);
  Hi := 0.5 * Size;
  Lo := -Hi;
  RCI.States.ResetGLMaterialColors;
  RCI.States.SetGLColorMaterial($0404, $1600);
  RCI.States.Enable(stColorMaterial);
  glColor4fv(@Color);
  glBegin(3);
  glVertex3f(Hi, Lo, Lo);
  glVertex3f(Hi, Hi, Lo);
  glVertex3f(Hi, Hi, Hi);
  glVertex3f(Hi, Lo, Hi);
  glVertex3f(Hi, Lo, Lo);
  glVertex3f(Lo, Lo, Lo);
  glVertex3f(Lo, Lo, Hi);
  glVertex3f(Lo, Hi, Hi);
  glVertex3f(Lo, Hi, Lo);
  glVertex3f(Hi, Hi, Lo);
  glEnd;
  glBegin(1);
  glVertex3f(Hi, Hi, Hi);
  glVertex3f(Lo, Hi, Hi);
  glVertex3f(Lo, Lo, Lo);
  glVertex3f(Lo, Hi, Lo);
  glVertex3f(Hi, Lo, Hi);
  glVertex3f(Lo, Lo, Hi);
  glEnd;
  glColor4fv(@SavedColor);
  RCI.States.SetGLState(stColorMaterial, SavedMaterial);
  RCI.States.SetGLColorMaterial(SavedFace, SavedMode);
  RCI.States.SetLineWidth(SavedWidth);
  if Stipple then
  begin
    RCI.States.SetLineStipplePattern(SavedPattern);
    RCI.States.SetLineStippleFactor(SavedFactor);
    RCI.States.SetGLState(stBlend, SavedBlend);
    RCI.States.SetBlendFunc(SavedSource, SavedDestination);
    RCI.States.SetGLState(stLineStipple, SavedStipple);
  end;
  RCI.States.SetGLState(stLineSmooth, SavedSmooth);
  RCI.States.SetGLState(stLighting, SavedLighting);
end;
{ @end $875028 }

{ @routine $875304 DodecahedronBuildList }
procedure DodecahedronBuildList;
const
  DodecahedronA = 1.61803398875 * 0.3;
  DodecahedronB = 0.61803398875 * 0.3;
  DodecahedronC = 0.3;
  DodecahedronVertices: packed array[0..19] of TAffineVector = (
    (-DodecahedronA, 0, DodecahedronB), (-DodecahedronA, 0, -DodecahedronB),
    (DodecahedronA, 0, -DodecahedronB), (DodecahedronA, 0, DodecahedronB),
    (DodecahedronB, -DodecahedronA, 0), (-DodecahedronB, -DodecahedronA, 0),
    (-DodecahedronB, DodecahedronA, 0), (DodecahedronB, DodecahedronA, 0),
    (0, DodecahedronB, -DodecahedronA), (0, -DodecahedronB, -DodecahedronA),
    (0, -DodecahedronB, DodecahedronA), (0, DodecahedronB, DodecahedronA),
    (-DodecahedronC, -DodecahedronC, DodecahedronC), (-DodecahedronC, -DodecahedronC, -DodecahedronC),
    (DodecahedronC, -DodecahedronC, -DodecahedronC), (DodecahedronC, -DodecahedronC, DodecahedronC),
    (-DodecahedronC, DodecahedronC, DodecahedronC), (-DodecahedronC, DodecahedronC, -DodecahedronC),
    (DodecahedronC, DodecahedronC, -DodecahedronC), (DodecahedronC, DodecahedronC, DodecahedronC)); // @addr $8FAD94
  DodecahedronFaces: packed array[0..11] of packed array[0..4] of Byte = (
    (0, 12, 10, 11, 16), (1, 17, 8, 9, 13),
    (2, 14, 9, 8, 18), (3, 19, 11, 10, 15),
    (4, 14, 2, 3, 15), (5, 12, 0, 1, 13),
    (6, 17, 1, 0, 16), (7, 19, 3, 2, 18),
    (8, 17, 6, 7, 18), (9, 14, 4, 5, 13),
    (10, 12, 5, 4, 15), (11, 19, 7, 6, 16)); // @addr $8FAE84

var
  I, J: Integer;
  Normal: TAffineVector;
  Face: PByteArray;
begin
  for I := 0 to 11 do
  begin
    Face := @DodecahedronFaces[I, 0];
    Normal := CalcPlaneNormal(DodecahedronVertices[Face^[0]], DodecahedronVertices[Face^[1]], DodecahedronVertices[Face^[2]]);
    glNormal3fv(@Normal);
    glBegin(4);
    for J := 1 to 3 do
    begin
      glVertex3fv(@DodecahedronVertices[Face^[0]]);
      glVertex3fv(@DodecahedronVertices[Face^[J]]);
      glVertex3fv(@DodecahedronVertices[Face^[J + 1]]);
    end;
    glEnd;
  end;
end;
{ @end $875304 }

procedure IcosahedronBuildList;
const
   A = 0.5;
   B = 0.30901699437; // 1/(1+Sqrt(5))
const
   vertices : packed array [0..11] of TAffineVector =
      (( 0,-B,-A), ( 0,-B, A), ( 0, B,-A), ( 0, B, A),
       (-A, 0,-B), (-A, 0, B), ( A, 0,-B), ( A, 0, B),
       (-B,-A, 0), (-B, A, 0), ( B,-A, 0), ( B, A, 0));


   triangles : packed array [0..19] of packed array [0..2] of Byte =
      (( 2, 9,11), ( 3,11, 9), ( 3, 5, 1), ( 3, 1, 7),
       ( 2, 6, 0), ( 2, 0, 4), ( 1, 8,10), ( 0,10, 8),
       ( 9, 4, 5), ( 8, 5, 4), (11, 7, 6), (10, 6, 7),
       ( 3, 9, 5), ( 3, 7,11), ( 2, 4, 9), ( 2,11, 6),
       ( 0, 8, 4), ( 0, 6,10), ( 1, 5, 8), ( 1,10, 7));

var
   i, j : Integer;
   n : TAffineVector;
   faceIndices : PByteArray;
begin
   for i:=0 to 19 do begin
      faceIndices:=@triangles[i, 0];

      n:=CalcPlaneNormal(vertices[faceIndices[0]],
                         vertices[faceIndices[1]],
                         vertices[faceIndices[2]]);
      glNormal3fv(@N);

      glBegin(GL_TRIANGLES);
      for j:=0 to 2 do
         glVertex3fv(@vertices[faceIndices[j]]);
      glEnd;
   end;
end;

{ @routine $8753B8 TOSWDummyCube_Create }
constructor TOSWDummyCube.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FCubeSize := 1;
  FEdgeColor := TOSWColor.Create(Self);
  FEdgeColor.Initialize(clrWhite);
  FGroupList := TOSWListHandle.Create;
  CamInvarianceMode := cimNone;
end;
{ @end $8753B8 }

{ @routine $875450 TOSWDummyCube_Destroy }
destructor TOSWDummyCube.Destroy;
begin
  FGroupList.Free;
  FEdgeColor.Free;
  inherited Destroy;
end;
{ @end $875450 }

{ @routine $87548C TOSWDummyCube_Assign }
procedure TOSWDummyCube.Assign(Source: TPersistent);
begin
  if Source is TOSWDummyCube then
    with TOSWDummyCube(Source) do
    begin
      Self.FCubeSize := FCubeSize;
      Self.FEdgeColor.SetColorVector(FEdgeColor.Channels);
      Self.FVisibleAtRunTime := FVisibleAtRunTime;
    end;
  inherited Assign(Source);
end;
{ @end $87548C }

{ @routine $8754E0 TOSWDummyCube_AxisAlignedDimensionsUnscaled }
function TOSWDummyCube.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := Abs(FCubeSize) * 0.5;
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;
{ @end $8754E0 }

{ @routine $875510 TOSWDummyCube_RayCastIntersect }
function TOSWDummyCube.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
begin
  Result := False;
end;
{ @end $875510 }

{ @routine $87551C TOSWDummyCube_BuildList }
procedure TOSWDummyCube.BuildList(var RCI: TRenderContextInfo);
begin
  if (csDesigning in ComponentState) or FVisibleAtRunTime then
    CubeWireframeBuildList(RCI, FCubeSize, True, FEdgeColor.Channels);
end;
{ @end $87551C }

{ @routine $875544 TOSWDummyCube_DoRender }
procedure TOSWDummyCube.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if not Assigned(FOnVisibilityDetermination) or FOnVisibilityDetermination(Self, RCI) then
  begin
    if FAmalgamate and not RCI.Amalgamating then
    begin
      if FGroupList.Handle = 0 then
      begin
        FGroupList.AllocateHandle;
        glNewList(FGroupList.Handle, $1300);
        RCI.Amalgamating := True;
        try
          inherited DoRender(RCI, RenderSelf, RenderChildren);
        finally
          RCI.Amalgamating := False;
          glEndList;
        end;
      end;
      glCallList(FGroupList.Handle);
    end
    else
      inherited DoRender(RCI, RenderSelf, RenderChildren);
  end;
end;
{ @end $875544 }

{ @routine $875644 TOSWDummyCube_StructureChanged }
procedure TOSWDummyCube.StructureChanged;
begin
  if FAmalgamate then
    FGroupList.DestroyHandle;
  inherited StructureChanged;
end;
{ @end $875644 }

{ @routine $875664 TOSWDummyCube_BarycenterAbsolutePosition }
function TOSWDummyCube.BarycenterAbsolutePosition: TVector;
var
  I: Integer;
begin
  if GetCount > 0 then
  begin
    Result := Get(0).BarycenterAbsolutePosition;
    for I := 1 to GetCount - 1 do
      Result := VectorAdd(Result, Get(I).BarycenterAbsolutePosition);
    ScaleVector(Result, 1 / GetCount);
  end
  else
    Result := GetAbsolutePosition;
end;
{ @end $875664 }

{ @routine $875708 TOSWDummyCube_SetCubeSize }
procedure TOSWDummyCube.SetCubeSize(const Value: Single);
begin
  if Value <> FCubeSize then
  begin
    FCubeSize := Value;
    StructureChanged;
  end;
end;
{ @end $875708 }

{ @routine $875734 TOSWDummyCube_SetEdgeColor }
procedure TOSWDummyCube.SetEdgeColor(const Value: TOSWColor);
begin
  if Value <> FEdgeColor then
  begin
    FEdgeColor.Assign(Value);
    StructureChanged;
  end;
end;
{ @end $875734 }

{ @routine $875758 TOSWDummyCube_SetVisibleAtRunTime }
procedure TOSWDummyCube.SetVisibleAtRunTime(const Value: Boolean);
begin
  if Value <> FVisibleAtRunTime then
  begin
    FVisibleAtRunTime := Value;
    StructureChanged;
  end;
end;
{ @end $875758 }

{ @routine $875770 TOSWDummyCube_SetAmalgamate }
procedure TOSWDummyCube.SetAmalgamate(const Value: Boolean);
begin
  if Value <> FAmalgamate then
  begin
    FAmalgamate := Value;
    if not Value then
      FGroupList.DestroyHandle;
    inherited StructureChanged;
  end;
end;
{ @end $875770 }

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
   if Assigned(Source) and (Source is TOSWPlane) then begin
      FWidth:=TOSWPlane(Source).FWidth;
      FHeight:=TOSWPlane(Source).FHeight;
      FXOffset:=TOSWPlane(Source).FXOffset;
      FXScope:=TOSWPlane(Source).FXScope;
      FXTiles:=TOSWPlane(Source).FXTiles;
      FYOffset:=TOSWPlane(Source).FYOffset;
      FYScope:=TOSWPlane(Source).FYScope;
      FYTiles:=TOSWPlane(Source).FYTiles;
      FStyle:=TOSWPlane(Source).FStyle;
      StructureChanged;
   end;
   inherited Assign(Source);
end;

function TOSWPlane.AxisAlignedDimensionsUnscaled : TVector;
begin
   Result[0]:=0.5*Abs(FWidth);
   Result[1]:=0.5*Abs(FHeight);
   Result[2]:=0;
end;

function TOSWPlane.RayCastIntersect(const rayStart, rayVector : TVector;
                                   intersectPoint : PVector4f;
                                   intersectNormal : PVector4f) : Boolean;
var
   locRayStart, locRayVector, ip : TVector;
   t : Single;
begin
   locRayStart:=AbsoluteToLocal(rayStart);
   locRayVector:=AbsoluteToLocal(rayVector);
   if locRayStart[2]>=0 then begin
      // ray start over plane
      if locRayVector[2]<0 then begin
         t:=locRayStart[2]/locRayVector[2];
         ip[0]:=locRayStart[0]-t*locRayVector[0];
         ip[1]:=locRayStart[1]-t*locRayVector[1];
         if (Abs(ip[0])<=0.5*Width) and (Abs(ip[1])<=0.5*Height) then begin
            Result:=True;
            if Assigned(intersectNormal) then
               intersectNormal^:=AbsoluteDirection;
         end else Result:=False;
      end else Result:=False;
   end else begin
      // ray start below plane
      if locRayVector[2]>0 then begin
         t:=locRayStart[2]/locRayVector[2];
         ip[0]:=locRayStart[0]-t*locRayVector[0];
         ip[1]:=locRayStart[1]-t*locRayVector[1];
         if (Abs(ip[0])<=0.5*Width) and (Abs(ip[1])<=0.5*Height) then begin
            Result:=True;
            if Assigned(intersectNormal) then
               intersectNormal^:=VectorNegate(AbsoluteDirection);
         end else Result:=False;
      end else Result:=False;
   end;
   if Result and Assigned(intersectPoint) then begin
      ip[2]:=0;
      ip[3]:=1;
      intersectPoint^:=LocalToAbsolute(ip);
   end;
end;

function TOSWPlane.GenerateSilhouette(const silhouetteParameters : TOSWSilhouetteParameters) : TOSWSilhouette;
var
   hw, hh : single;
begin
   Result := TOSWSilhouette.Create;

   hw:=FWidth*0.5;
   hh:=FHeight*0.5;

   with Result.Vertices do begin
      AddPoint( hw,  hh);
      AddPoint( hw, -hh);
      AddPoint(-hw, -hh);
      AddPoint(-hw,  hh);
   end;

   with Result.Indices do begin
      Add(0, 1);
      Add(1, 2);
      Add(2, 3);
      Add(3, 0);
   end;

   if silhouetteParameters.CappingRequired then with Result.CapIndices do begin
      Add(0, 1, 2);
      Add(2, 3, 0);
   end;
end;

procedure TOSWPlane.BuildList(var rci: TRenderContextInfo);
var
  HalfWidth, HalfHeight, PositionXStep, PositionYStep, PX, PY: Single;
  S0, S1, T0, T1, SStep, TStep, S, T: Single;
  X, Y: Integer;
  MeshVertex: PVertexRec;

  procedure EmitVertex(Vertex: PVertexRec);
  begin
    xglTexCoord2fv(@Vertex^.TexCoord);
    glVertex3fv(@Vertex^.Position);
  end;

begin
  HalfWidth := FWidth * 0.5;
  HalfHeight := FHeight * 0.5;
  glNormal3fv(@ZVector);
  if psTileTexture in FStyle then
  begin
    S0 := FXOffset;
    S1 := FXTiles * FXScope + FXOffset;
    T0 := FYOffset;
    T1 := FYTiles * FYScope + FYOffset;
  end
  else
  begin
    S0 := 0;
    T0 := S0;
    S1 := FXScope;
    T1 := FYScope;
  end;
  if NoZWrite then rci.States.SetDepthWriteMask(False);
  if psSingleQuad in FStyle then
  begin
    glBegin(GL_TRIANGLES);
    xglTexCoord2f(S1, T1);
    glVertex2f(HalfWidth, HalfHeight);
    xglTexCoord2f(S0, T1);
    glVertex2f(-HalfWidth, HalfHeight);
    xglTexCoord2f(S0, T0);
    glVertex2f(-HalfWidth, -HalfHeight);
    glVertex2f(-HalfWidth, -HalfHeight);
    xglTexCoord2f(S1, T0);
    glVertex2f(HalfWidth, -HalfHeight);
    xglTexCoord2f(S1, T1);
    glVertex2f(HalfWidth, HalfHeight);
    glEnd;
    Exit;
  end;
  SStep := (S1 - S0) / FXTiles;
  TStep := (T1 - T0) / FYTiles;
  PositionXStep := FWidth / FXTiles;
  PositionYStep := FHeight / FYTiles;
  if FMesh = nil then
  begin
    SetLength(FMesh, FYTiles + 1, FXTiles + 1);
    for Y := 0 to FYTiles do
    begin
      T := Y * TStep;
      PY := Y * PositionYStep - HalfHeight;
      for X := 0 to FXTiles do
      begin
        S := X * SStep;
        PX := X * PositionXStep - HalfWidth;
        FMesh[Y, X].Position := AffineVectorMake(PX, PY, 0);
        FMesh[Y, X].TexCoord := Vector2fMake(S, T);
      end;
    end;
  end;
  glBegin(GL_TRIANGLES);
  for Y := 0 to FYTiles - 1 do
    for X := 0 to FXTiles - 1 do
    begin
      MeshVertex := @FMesh[Y, X];
      EmitVertex(MeshVertex);
      MeshVertex := @FMesh[Y, X + 1];
      EmitVertex(MeshVertex);
      MeshVertex := @FMesh[Y + 1, X];
      EmitVertex(MeshVertex);
      MeshVertex := @FMesh[Y + 1, X + 1];
      EmitVertex(MeshVertex);
      MeshVertex := @FMesh[Y + 1, X];
      EmitVertex(MeshVertex);
      MeshVertex := @FMesh[Y, X + 1];
      EmitVertex(MeshVertex);
    end;
  glEnd;
  if NoZWrite then rci.States.SetDepthWriteMask(True);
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

function TOSWPlane.ScreenRect(buf: TOSWSceneBuffer): TRect;
var
   v : array [0..3] of TVector;
   hw, hh : Single;
begin
   if Assigned(buf) then begin
      hw:=FWidth*0.5;
      hh:=FHeight*0.5;
      v[0]:=LocalToAbsolute(PointMake(-hw, -hh, 0));
      v[1]:=LocalToAbsolute(PointMake( hw, -hh, 0));
      v[2]:=LocalToAbsolute(PointMake( hw,  hh, 0));
      v[3]:=LocalToAbsolute(PointMake(-hw,  hh, 0));
      buf.WorldToScreen(@v[0], 4);
      Result.Left  :=Round(MinFloat([v[0][0], v[1][0], v[2][0], v[3][0]]));
      Result.Right :=Round(MaxFloat([v[0][0], v[1][0], v[2][0], v[3][0]]));
      Result.Top   :=Round(MinFloat([v[0][1], v[1][1], v[2][1], v[3][1]]));
      Result.Bottom:=Round(MaxFloat([v[0][1], v[1][1], v[2][1], v[3][1]]));
   end else FillChar(Result, SizeOf(TRect), 0);
end;

function TOSWPlane.PointDistance(const aPoint : TVector) : Single;
begin
   Result:=VectorDotProduct(VectorSubtract(aPoint, GetAbsolutePosition),
                            AbsoluteDirection);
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

procedure TOSWPlane.SetXOffset(Value: Single);
begin
  if Value <> FXOffset then
  begin
    FXOffset := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetXScope(Value: Single);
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

function TOSWPlane.StoreXScope: Boolean;
begin
  Result := FXScope <> 1;
end;

procedure TOSWPlane.SetXTiles(Value: Cardinal);
begin
  if FXTiles <> Value then
  begin
    FXTiles := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetYOffset(Value: Single);
begin
  if Value <> FYOffset then
  begin
    FYOffset := Value;
    FMesh := nil;
    StructureChanged;
  end;
end;

procedure TOSWPlane.SetYScope(Value: Single);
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

function TOSWPlane.StoreYScope: Boolean;
begin
  Result := FYScope <> 1;
end;

procedure TOSWPlane.SetYTiles(Value: Cardinal);
begin
  if FYTiles <> Value then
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

{ @routine $87579C TOSWSprite_Create }
constructor TOSWSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FAlphaChannel := 1;
  FWidth := 1;
  FHeight := 1;
  FUseLifeColor := True;
  FStartColor := TOSWColor.CreateInitialized(Self, clrWhite, nil);
  FStartTime := 0;
  FStartPower := 1;
  FLifeColor := TOSWColor.CreateInitialized(Self, clrWhite, nil);
  FLifeTime := 0;
  FEndColor := TOSWColor.CreateInitialized(Self, clrWhite, nil);
  FEndTime := 0;
  FEndPower := 1;
  FBirthTime := 0;
  FCurrTime := 0;
  FOnEndTimeReached := nil;
  FTimeLoop := False;
  FTimeLoopBackward := False;
  FTimeBounceBackward := False;
  FTurn := 0;
  FLerpScale := False;
  FLerpRotation := False;
  FStartScale := 1;
  FStartRotation := 0;
  FEndScale := 1;
  FEndRotation := 0;
  FSleepTime := 0;
  FStartPosition := NullVector;
  FEndPosition := NullVector;
  FLerpPosition := False;
  FLerpAround := False;
  FTexScale := XYZVector;
  FTexScroll := NullVector;
  FTexOffset := NullVector;
  FTurnTime := 0;
  FTurnDelta := 0;
  FScrollTime := 0;
  FScrollDelta := 0;
  FAlphaStartFactor := 1;
  FAlphaEndFactor := 0;
  FAlphaTime := 0;
  FAlphaDelta := 0;
  FAlphaPower := 1;
  FAlphaReset := False;
  FAlphaDisabled := False;
  FAlphaInvisible := False;
  FEnabled := True;
  FAlphaFactor := 1;
end;
{ @end $87579C }

{ @routine $875A1C TOSWSprite_Destroy }
destructor TOSWSprite.Destroy;
begin
  FStartColor.Free;
  FLifeColor.Free;
  FEndColor.Free;
  inherited Destroy;
end;
{ @end $875A1C }

{ @routine $875A64 TOSWSprite_AssignData }
procedure TOSWSprite.AssignData(Source: TPersistent);
begin
  if Source is TOSWSprite then
    with TOSWSprite(Source) do
    begin
      Self.FWidth := FWidth;
      Self.FHeight := FHeight;
      Self.FRotation := FRotation;
      Self.FTurn := FTurn;
      Self.FAlphaChannel := FAlphaChannel;
      Self.FNoZWrite := FNoZWrite;
      Self.FNoZTest := FNoZTest;
      Self.FMirrorU := FMirrorU;
      Self.FMirrorV := FMirrorV;
      Self.FUseLifeColor := FUseLifeColor;
      Self.SetStartColor(FStartColor);
      Self.FStartTime := FStartTime;
      Self.FStartPower := FStartPower;
      Self.SetLifeColor(FLifeColor);
      Self.FLifeTime := FLifeTime;
      Self.SetEndColor(FEndColor);
      Self.FEndTime := FEndTime;
      Self.FEndPower := FEndPower;
      Self.FTimeLoop := FTimeLoop;
      Self.FTimeLoopBackward := FTimeLoopBackward;
      Self.FTimeBounceBackward := FTimeBounceBackward;
      Self.Material.SetLibMaterialName(Material.LibMaterialName);
      Self.SetMatrix(GetMatrix);
      Self.SetVisible(FVisible);
      Self.FLerpScale := FLerpScale;
      Self.FLerpRotation := FLerpRotation;
      Self.FStartScale := FStartScale;
      Self.FStartRotation := FStartRotation;
      Self.FEndScale := FEndScale;
      Self.FEndRotation := FEndRotation;
      Self.FSleepTime := FSleepTime;
      Self.FStartPosition := FStartPosition;
      Self.FEndPosition := FEndPosition;
      Self.FLerpPosition := FLerpPosition;
      Self.FLerpAround := FLerpAround;
      Self.FTexScale := FTexScale;
      Self.FTexScroll := FTexScroll;
      Self.FTexOffset := FTexOffset;
      Self.FTurnTime := FTurnTime;
      Self.FTurnDelta := FTurnDelta;
      Self.FScrollTime := FScrollTime;
      Self.FScrollDelta := FScrollDelta;
      Self.FAlphaStartFactor := FAlphaStartFactor;
      Self.FAlphaEndFactor := FAlphaEndFactor;
      Self.FAlphaTime := FAlphaTime;
      Self.FAlphaDelta := FAlphaDelta;
      Self.FAlphaPower := FAlphaPower;
      Self.FAlphaReset := FAlphaReset;
      Self.FAlphaDisabled := FAlphaDisabled;
      Self.FAlphaInvisible := FAlphaInvisible;
      Self.FEnabled := FEnabled;
    end;
end;
{ @end $875A64 }

{ @routine $875D78 TOSWSprite_Assign }
procedure TOSWSprite.Assign(Source: TPersistent);
begin
  if Source is TOSWSprite then
  begin
    AssignData(Source);
    FOnEndTimeReached := TOSWSprite(Source).FOnEndTimeReached;
  end;
  inherited Assign(Source);
end;
{ @end $875D78 }

{ @routine $875DBC TOSWSprite_AxisAlignedDimensionsUnscaled }
function TOSWSprite.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := Abs(FWidth) * 0.5;
  Result[1] := Abs(FHeight) * 0.5;
  Result[2] := Abs(FWidth) * 0.5;
end;
{ @end $875DBC }

{ @routine $875E00 TOSWSprite_BuildList }
procedure TOSWSprite.BuildList(var RCI: TRenderContextInfo);
var
  Right, Up: TAffineVector;
  HalfWidth, HalfHeight, Factor, Angle, AlphaFactor: Single;
  U0, V0, U1, V1: Integer;
  SavedDepthTest, SavedDepthWrite: ByteBool;
  ModelView, TextureMatrix: TMatrix;
  Color: TVector;
  Normal, P1, P2, P3, P4: TAffineVector;
  PositionOffset, StartOffset, EndOffset: TAffineVector;
begin
  if not VectorEquals(XYZVector, FTexScale) or not VectorEquals(NullVector, FTexOffset) then
  begin
    glMatrixMode($1702);
    glPushMatrix;
    glMatrixMode($1700);
    TextureMatrix := CreateScaleAndTranslationMatrix(VectorMake(FTexScale, 1),
      VectorMake(FTexOffset, 0));
    RCI.States.SetGLTextureMatrix(TextureMatrix);
  end;
  if FNoZWrite then
  begin
    SavedDepthWrite := RCI.States.DepthWriteMask;
    RCI.States.SetDepthWriteMask(False);
  end;
  if FNoZTest then
  begin
    SavedDepthTest := stDepthTest in RCI.States.EnabledStates;
    RCI.States.UnSetGLState(stDepthTest);
  end;
  if FUseLifeColor then
    Color := FLifeColor.Channels
  else
    Color := GetFrontProperties.Diffuse.Channels;
  if FAlphaChannel <> 1 then Color[3] := FAlphaChannel;
  HalfWidth := FWidth * 0.5;
  HalfHeight := FHeight * 0.5;
  Angle := FRotation;
  if FLerpPosition then
  begin
    StartOffset := VectorSubtract(FStartPosition, FPosition.GetAsAffineVector);
    EndOffset := VectorSubtract(FEndPosition, FPosition.GetAsAffineVector);
    PositionOffset := NullVector;
  end;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    Factor := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    Color := VectorLerp(FStartColor.Channels, Color, Factor);
    if FLerpScale and (FStartScale <> 1) then
    begin
      HalfWidth := OSWGeometry.Lerp(HalfWidth * FStartScale, HalfWidth, Factor);
      HalfHeight := OSWGeometry.Lerp(HalfHeight * FStartScale, HalfHeight, Factor);
    end;
    if FLerpRotation and (FStartRotation <> Angle) then
      Angle := OSWGeometry.Lerp(FStartRotation, Angle, Factor);
    if FLerpPosition then
      PositionOffset := VectorLerp(StartOffset, PositionOffset, Factor);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    Factor := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime,
      FEndPower);
    Color := VectorLerp(Color, FEndColor.Channels, Factor);
    if FLerpScale and (FEndScale <> 1) then
    begin
      HalfWidth := OSWGeometry.Lerp(HalfWidth, HalfWidth * FEndScale, Factor);
      HalfHeight := OSWGeometry.Lerp(HalfHeight, HalfHeight * FEndScale, Factor);
    end;
    if FLerpRotation and (FEndRotation <> Angle) then
      Angle := OSWGeometry.Lerp(Angle, FEndRotation, Factor);
    if FLerpPosition then
      PositionOffset := VectorLerp(PositionOffset, EndOffset, Factor);
  end;
  if FAlphaTime > 0 then
  begin
    AlphaFactor := OSWGeometry.Lerp(FAlphaStartFactor, FAlphaEndFactor,
      OSWGeometry.Power(ClampValue(FAlphaDelta, 0, 1), FAlphaPower));
    Color[3] := Color[3] * AlphaFactor;
  end;
  Color[3] := Color[3] * FAlphaFactor;
  if stLighting in RCI.States.EnabledStates then
  begin
    RCI.States.SetGLMaterialDiffuseColor($0404, Color);
    RCI.States.SetGLMaterialEmissionColor($0404, Color);
  end
  else
    glColor4fv(@Color);

  glGetFloatv($0BA6, @ModelView);
  Right[0] := ModelView[0][0];
  Up[0] := ModelView[0][1];
  Right[1] := ModelView[1][0];
  Up[1] := ModelView[1][1];
  Right[2] := ModelView[2][0];
  Up[2] := ModelView[2][1];
  ScaleVector(Right, HalfWidth / VectorLength(Right));
  ScaleVector(Up, HalfHeight / VectorLength(Up));
  if FMirrorU then
  begin
    U0 := 1;
    U1 := 0;
  end
  else
  begin
    U0 := 0;
    U1 := 1;
  end;
  if FMirrorV then
  begin
    V0 := 1;
    V1 := 0;
  end
  else
  begin
    V0 := 0;
    V1 := 1;
  end;
  if (Angle <> 0) or FLerpPosition then glPushMatrix;
  if FLerpAround then
  begin
    if Angle <> 0 then
      glRotatef(Angle, ModelView[0][2], ModelView[1][2], ModelView[2][2]);
    if FLerpPosition then
      glTranslatef(PositionOffset[0], PositionOffset[1], PositionOffset[2]);
  end
  else
  begin
    if FLerpPosition then
      glTranslatef(PositionOffset[0], PositionOffset[1], PositionOffset[2]);
    if Angle <> 0 then
      glRotatef(Angle, ModelView[0][2], ModelView[1][2], ModelView[2][2]);
  end;

  P1 := AffineVectorMake(Right[0] + Up[0], Right[1] + Up[1], Right[2] + Up[2]);
  P2 := AffineVectorMake(-Right[0] + Up[0], -Right[1] + Up[1], -Right[2] + Up[2]);
  P3 := AffineVectorMake(-Right[0] - Up[0], -Right[1] - Up[1], -Right[2] - Up[2]);
  P4 := AffineVectorMake(Right[0] - Up[0], Right[1] - Up[1], Right[2] - Up[2]);
  CalcPlaneNormal(P1, P2, P3, Normal);
  glBegin(7);
  xglTexCoord2f(U1, V1);
  glNormal3fv(@Normal);
  glVertex3fv(@P1);
  xglTexCoord2f(U0, V1);
  glNormal3fv(@Normal);
  glVertex3fv(@P2);
  xglTexCoord2f(U0, V0);
  glNormal3fv(@Normal);
  glVertex3fv(@P3);
  xglTexCoord2f(U1, V0);
  glNormal3fv(@Normal);
  glVertex3fv(@P4);
  glEnd;
  if (Angle <> 0) or FLerpPosition then glPopMatrix;
  if FNoZTest then RCI.States.SetGLState(stDepthTest, SavedDepthTest);
  if FNoZWrite then RCI.States.SetDepthWriteMask(SavedDepthWrite);
  if not VectorEquals(XYZVector, FTexScale) or not VectorEquals(NullVector, FTexOffset) then
  begin
    glMatrixMode($1702);
    glPopMatrix;
    glMatrixMode($1700);
  end;
end;
{ @end $875E00 }

{ @routine $8767D4 TOSWSprite_DoRender }
procedure TOSWSprite.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, RenderSelf, RenderChildren);
  glTexEnvi($2300, $2200, $2100);
end;
{ @end $8767D4 }

{ @routine $8767FC TOSWSprite_DoProgress }
procedure TOSWSprite.DoProgress(const Times: TProgressTimes);
var
  EndTime: Double;
begin
  inherited DoProgress(Times);
  if FEnabled then
  begin
    if FTurn <> 0 then
    begin
      if FTurnTime > 0 then
        FTurnDelta := ActiveManager.GetCurrentIntervalFactor * Times.DeltaTime / FTurnTime + FTurnDelta
      else
        FTurnDelta := 1;
      if FTurnDelta >= 1 then
      begin
        FRotation := FRotation + FTurn;
        FTurnDelta := 0;
      end;
    end;
    if not VectorEquals(NullVector, FTexScroll) then
    begin
      if FScrollTime > 0 then
        FScrollDelta := ActiveManager.GetCurrentIntervalFactor * Times.DeltaTime / FScrollTime + FScrollDelta
      else
        FScrollDelta := 1;
      if FScrollDelta >= 1 then
      begin
        FTexOffset := VectorAdd(FTexOffset, FTexScroll);
        FTexOffset := Frac(FTexOffset);
        FScrollDelta := 0;
      end;
    end;
    if FAlphaTime > 0 then
    begin
      FAlphaDelta := ActiveManager.GetCurrentIntervalFactor * Times.DeltaTime / FAlphaTime + FAlphaDelta;
      if FAlphaDelta > 1 then
      begin
        if FAlphaReset then
        begin
          FAlphaTime := 0;
          FAlphaDelta := 0;
        end;
        if FAlphaEndFactor = 0 then
        begin
          if FAlphaInvisible and FVisible then
            SetVisible(False);
          if FAlphaDisabled and FEnabled then
            FEnabled := False;
        end;
      end;
    end;
    if FStartTime + FLifeTime + FEndTime > 0 then
    begin
      if FTimeBounceBackward then
      begin
        FBirthTime := (Times.NewTime - FCurrTime) * 2 + FBirthTime;
        if FBirthTime > FCurrTime then
        begin
          FBirthTime := Times.NewTime;
          FTimeBounceBackward := False;
          if Assigned(FOnEndTimeReached) then
            FOnEndTimeReached(Self);
          if not FTimeLoop then
          begin
            FStartTime := 0;
            FLifeTime := 0;
            FEndTime := 0;
          end;
        end;
      end;
      if FBirthTime = 0 then
        FBirthTime := Times.NewTime;
      EndTime := FBirthTime + FStartTime + FLifeTime + FEndTime;
      if Times.NewTime > EndTime + FSleepTime then
      begin
        FCurrTime := Times.NewTime;
        if Assigned(FOnEndTimeReached) then
          FOnEndTimeReached(Self);
        if FTimeLoop then
        begin
          if FTimeLoopBackward then
            FTimeBounceBackward := True
          else
          begin
            FTimeBounceBackward := False;
            FBirthTime := Times.NewTime;
          end;
        end
        else
        begin
          FStartTime := 0;
          FLifeTime := 0;
          FEndTime := 0;
        end;
      end
      else if Times.NewTime <= EndTime then
        FCurrTime := Times.NewTime;
    end;
  end;
end;
{ @end $8767FC }

{ @routine $876B7C TOSWSprite_SetWidth }
procedure TOSWSprite.SetWidth(Value: Single);
begin
  if FWidth <> Value then
    FWidth := Value;
end;
{ @end $876B7C }

{ @routine $876B9C TOSWSprite_SetHeight }
procedure TOSWSprite.SetHeight(Value: Single);
begin
  if FHeight <> Value then
    FHeight := Value;
end;
{ @end $876B9C }

{ @routine $876BBC TOSWSprite_SetRotation }
procedure TOSWSprite.SetRotation(Value: Single);
begin
  if FRotation <> Value then
    FRotation := Value;
end;
{ @end $876BBC }

{ @routine $876BDC TOSWSprite_SetAlphaChannel }
procedure TOSWSprite.SetAlphaChannel(Value: Single);
begin
  if Value = FAlphaChannel then Exit;
  if Value < 0 then
    FAlphaChannel := 0
  else if Value > 1 then
    FAlphaChannel := 1
  else
    FAlphaChannel := Value;
end;
{ @end $876BDC }

{ @routine $876C38 TOSWSprite_StoreAlphaChannel }
function TOSWSprite.StoreAlphaChannel: Boolean;
begin
  Result := FAlphaChannel <> 1;
end;
{ @end $876C38 }

{ @routine $876C54 TOSWSprite_SetNoZWrite }
procedure TOSWSprite.SetNoZWrite(Value: Boolean);
begin
  FNoZWrite := Value;
end;
{ @end $876C54 }

{ @routine $876C5C TOSWSprite_SetNoZTest }
procedure TOSWSprite.SetNoZTest(Value: Boolean);
begin
  FNoZTest := Value;
end;
{ @end $876C5C }

{ @routine $876C64 TOSWSprite_SetMirrorU }
procedure TOSWSprite.SetMirrorU(Value: Boolean);
begin
  FMirrorU := Value;
end;
{ @end $876C64 }

{ @routine $876C6C TOSWSprite_SetMirrorV }
procedure TOSWSprite.SetMirrorV(Value: Boolean);
begin
  FMirrorV := Value;
end;
{ @end $876C6C }

{ @routine $876C74 TOSWSprite_GetFrontProperties }
function TOSWSprite.GetFrontProperties: TOSWFaceProperties;
begin
  if Material.LibMaterial <> nil then
    Result := Material.LibMaterial.Material.FrontProperties
  else
    Result := Material.FrontProperties;
end;
{ @end $876C74 }

{ @routine $876C8C TOSWSprite_SetStartColor }
procedure TOSWSprite.SetStartColor(Value: TOSWColor);
begin
  FStartColor.Assign(Value);
end;
{ @end $876C8C }

{ @routine $876C98 TOSWSprite_SetLifeColor }
procedure TOSWSprite.SetLifeColor(Value: TOSWColor);
begin
  FLifeColor.Assign(Value);
end;
{ @end $876C98 }

{ @routine $876CA4 TOSWSprite_SetEndColor }
procedure TOSWSprite.SetEndColor(Value: TOSWColor);
begin
  FEndColor.Assign(Value);
end;
{ @end $876CA4 }

procedure TOSWSprite.SetSize(const width, height : Single);
begin
   FWidth:=width;
   FHeight:=height;
end;

{ @routine $876CB0 TOSWSprite_SetSquareSize }
procedure TOSWSprite.SetSquareSize(Value: Single);
begin
  FWidth := Value;
  FHeight := Value;
end;
{ @end $876CB0 }

{ @routine $876CCC TOSWSprite_GetCurrTimeColor }
function TOSWSprite.GetCurrTimeColor: TVector;
var
  T: Single;
  Color: TVector;
begin
  if FUseLifeColor then
    Color := FLifeColor.Channels
  else
    Color := GetFrontProperties.Diffuse.Channels;
  if FAlphaChannel <> 1 then
    Color[3] := FAlphaChannel;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    Color := VectorLerp(FStartColor.Channels, Color, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    Color := VectorLerp(Color, FEndColor.Channels, T);
  end;
  Result := Color;
end;
{ @end $876CCC }

{ @routine $876E48 TOSWSprite_GetCurrTimeScale }
function TOSWSprite.GetCurrTimeScale: Single;
var
  Scale, T: Single;
begin
  Scale := 1;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FLerpScale and (FStartScale <> 1) then
      Scale := OSWGeometry.Lerp(Scale * FStartScale, Scale, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FLerpScale and (FEndScale <> 1) then
      Scale := OSWGeometry.Lerp(Scale, Scale * FEndScale, T);
  end;
  Result := Scale;
end;
{ @end $876E48 }

{ @routine $876FB4 TOSWSprite_GetCurrTimeRotation }
function TOSWSprite.GetCurrTimeRotation: Single;
var
  Rotation, T: Single;
begin
  Rotation := FRotation;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FLerpRotation and (FStartRotation <> Rotation) then
      Rotation := OSWGeometry.Lerp(FStartRotation, Rotation, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FLerpRotation and (FEndRotation <> Rotation) then
      Rotation := OSWGeometry.Lerp(Rotation, FEndRotation, T);
  end;
  Result := Rotation;
end;
{ @end $876FB4 }

{ @routine $877100 TOSWSprite_GetCurrTimePosition }
function TOSWSprite.GetCurrTimePosition: TAffineVector;
var
  UnusedTime, T: Single;
  Position, StartOffset, EndOffset: TAffineVector;
begin
  Position := NullVector;
  if FLerpPosition then
  begin
    StartOffset := VectorSubtract(FStartPosition, FPosition.AsAffineVector);
    EndOffset := VectorSubtract(FEndPosition, FPosition.AsAffineVector);
  end;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FLerpPosition then
      Position := VectorLerp(StartOffset, Position, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := OSWGeometry.Power((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FLerpPosition then
      Position := VectorLerp(Position, EndOffset, T);
  end;
  Result := Position;
end;
{ @end $877100 }

constructor TOSWPointParameters.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FMinSize := 0;
  FMaxSize := 128;
  FFadeTresholdSize := 1;
  FDistanceAttenuation := TOSWCoordinates.CreateInitialized(Self, XHmgVector, csVector);
end;

destructor TOSWPointParameters.Destroy;
begin
  FDistanceAttenuation.Free;
  inherited Destroy;
end;

procedure TOSWPointParameters.Assign(Source : TPersistent);
begin
   if Source is TOSWPointParameters then begin
      FMinSize:=TOSWPointParameters(Source).FMinSize;
      FMaxSize:=TOSWPointParameters(Source).FMaxSize;
      FFadeTresholdSize:=TOSWPointParameters(Source).FFadeTresholdSize;
      FDistanceAttenuation.Assign(TOSWPointParameters(Source).DistanceAttenuation);
   end;
end;

procedure TOSWPointParameters.DefineProperties(Filer: TFiler);
var
   defaultParams : Boolean;
begin
   inherited;
   defaultParams:=(FMaxSize=128) and (FMinSize=0) and (FFadeTresholdSize=1);
   Filer.DefineBinaryProperty('PointParams', ReadData, WriteData,
                              not defaultParams);
end;

procedure TOSWPointParameters.ReadData(Stream: TStream);
begin
   with Stream do begin
      Read(FMinSize, SizeOf(Single));
      Read(FMaxSize, SizeOf(Single));
      Read(FFadeTresholdSize, SizeOf(Single));
   end;
end;

procedure TOSWPointParameters.WriteData(Stream: TStream);
begin
   with Stream do begin
      Write(FMinSize, SizeOf(Single));
      Write(FMaxSize, SizeOf(Single));
      Write(FFadeTresholdSize, SizeOf(Single));
   end;
end;

procedure TOSWPointParameters.Apply;
begin
   if Enabled and GL_ARB_point_parameters then begin
      glPointParameterfARB(GL_POINT_SIZE_MIN_ARB, FMinSize);
      glPointParameterfARB(GL_POINT_SIZE_MAX_ARB, FMaxSize);
      glPointParameterfARB(GL_POINT_FADE_THRESHOLD_SIZE_ARB, FFadeTresholdSize);
      glPointParameterfvARB(GL_DISTANCE_ATTENUATION_ARB, PGLfloat(FDistanceAttenuation.AsAddress));
   end;
end;

procedure TOSWPointParameters.UnApply;
begin
   if Enabled and GL_ARB_point_parameters then begin
      glPointParameterfARB(GL_POINT_SIZE_MIN_ARB, 0);
      glPointParameterfARB(GL_POINT_SIZE_MAX_ARB, 128);
      glPointParameterfARB(GL_POINT_FADE_THRESHOLD_SIZE_ARB, 1);
      glPointParameterfvARB(GL_DISTANCE_ATTENUATION_ARB, @XVector);
   end;
end;

procedure TOSWPointParameters.SetEnabled(Value: Boolean);
begin
  if Value <> FEnabled then
    FEnabled := Value;
end;

procedure TOSWPointParameters.SetMinSize(Value: Single);
begin
  if Value <> FMinSize then
  begin
    if Value < 0 then
      FMinSize := 0
    else
      FMinSize := Value;
  end;
end;

procedure TOSWPointParameters.SetMaxSize(Value: Single);
begin
  if Value <> FMaxSize then
  begin
    if Value < 0 then
      FMaxSize := 0
    else
      FMaxSize := Value;
  end;
end;

procedure TOSWPointParameters.SetFadeTresholdSize(Value: Single);
begin
  if Value <> FFadeTresholdSize then
  begin
    if Value < 0 then
      FFadeTresholdSize := 0
    else
      FFadeTresholdSize := Value;
  end;
end;

procedure TOSWPointParameters.SetDistanceAttenuation(Value: TOSWCoordinates);
begin
  FDistanceAttenuation.Assign(Value);
end;

constructor TOSWPoints.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FStyle := psSquare;
  FSize := cDefaultPointSize;
  FPositions := TAffineVectorList.Create;
  FPositions.Add(NullVector);
  FColors := TVectorList.Create;
  FPointParameters := TOSWPointParameters.Create(Self);
end;

destructor TOSWPoints.Destroy;
begin
  FPointParameters.Free;
  FColors.Free;
  FPositions.Free;
  inherited Destroy;
end;

procedure TOSWPoints.Assign(Source : TPersistent);
begin
   if Source is TOSWPoints then begin
      FSize:=TOSWPoints(Source).FSize;
      FStyle:=TOSWPoints(Source).FStyle;
      FPositions.Assign(TOSWPoints(Source).FPositions);
      FColors.Assign(TOSWPoints(Source).FColors);
      StructureChanged
   end;
   inherited Assign(Source);
end;

procedure TOSWPoints.BuildList(var rci: TRenderContextInfo);
var
  n: Integer;
  v: TVector;
  PreviousSize: Single;
  PreviousLighting, PreviousDepthMask, PreviousPointSmooth, PreviousAlphaTest, PreviousBlend: Boolean;
  PreviousColor: TVector;
  PreviousReference: Single;
  PreviousAlphaFunc: TComparisonFunction;
  PreviousSource: TBlendFunction;
  PreviousDestination: TDstBlendFunction;
begin
  n := FPositions.Count;
  if n = 0 then
    Exit;

  glGetFloatv(GL_CURRENT_COLOR, @PreviousColor);
  case FColors.Count of
    0:
      glColor4f(1, 1, 1, 1);
    1:
      glColor4fv(FColors.Data);
  else
    if FColors.Count < n then
      n := FColors.Count;
    glColorPointer(4, GL_FLOAT, 0, FColors.Data);
    glEnableClientState(GL_COLOR_ARRAY);
  end;
  if FColors.Count < 2 then
    glDisableClientState(GL_COLOR_ARRAY);

  PreviousLighting := stLighting in rci.States.EnabledStates;
  PreviousDepthMask := rci.States.DepthWriteMask;
  PreviousSize := rci.States.FPointSize;
  PreviousPointSmooth := stPointSmooth in rci.States.EnabledStates;
  PreviousAlphaTest := stAlphaTest in rci.States.EnabledStates;
  PreviousAlphaFunc := rci.States.AlphaFunction;
  PreviousReference := rci.States.AlphaReference;
  PreviousBlend := stBlend in rci.States.EnabledStates;
  PreviousSource := rci.States.BlendSourceAlpha;
  PreviousDestination := rci.States.BlendDestinationAlpha;
  rci.States.Disable(stLighting);
  if n = 0 then
  begin
    v := NullHmgPoint;
    glVertexPointer(3, GL_FLOAT, 0, @v);
    n := 1;
  end
  else
    glVertexPointer(3, GL_FLOAT, 0, FPositions.Data);
  glEnableClientState(GL_VERTEX_ARRAY);

  if NoZWrite then
    rci.States.SetDepthWriteMask(False);
  rci.States.SetPointSize(FSize);
  PointParameters.Apply;
  if GL_EXT_compiled_vertex_array and (n > 64) then
    glLockArraysEXT(0, n);
  case FStyle of
    psSquare:
      begin
        // square point (simplest method, fastest)
        rci.States.Disable(stBlend);
      end;
    psRound:
      begin
        rci.States.Enable(stPointSmooth);
        rci.States.Enable(stAlphaTest);
        rci.States.SetGLAlphaFunction(cfGreater, 0.5);
        rci.States.Disable(stBlend);
      end;
    psSmooth:
      begin
        rci.States.Enable(stPointSmooth);
        rci.States.Enable(stAlphaTest);
        rci.States.SetGLAlphaFunction(cfNotEqual, 0.0);
        rci.States.Enable(stBlend);
        rci.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      end;
    psSmoothAdditive:
      begin
        rci.States.Enable(stPointSmooth);
        rci.States.Enable(stAlphaTest);
        rci.States.SetGLAlphaFunction(cfNotEqual, 0.0);
        rci.States.Enable(stBlend);
        rci.States.SetBlendFunc(bfSrcAlpha, bfOne);
      end;
    psSquareAdditive:
      begin
        rci.States.Enable(stBlend);
        rci.States.SetBlendFunc(bfSrcAlpha, bfOne);
      end;
  else
    Assert(False);
  end;
  glDrawArrays(GL_POINTS, 0, n);
  if GL_EXT_compiled_vertex_array and (n > 64) then
    glUnlockArraysEXT;
  PointParameters.UnApply;
  if NoZWrite then rci.States.SetDepthWriteMask(PreviousDepthMask);
  glDisableClientState(GL_VERTEX_ARRAY);
  if FColors.Count > 1 then
    glDisableClientState(GL_COLOR_ARRAY);
  rci.States.SetGLState(stBlend, PreviousBlend);
  rci.States.SetBlendFunc(PreviousSource, PreviousDestination);
  rci.States.SetGLState(stAlphaTest, PreviousAlphaTest);
  rci.States.SetGLState(stPointSmooth, PreviousPointSmooth);
  rci.States.SetPointSize(PreviousSize);
  rci.States.SetGLState(stLighting, PreviousLighting);
  rci.States.SetGLAlphaFunction(PreviousAlphaFunc, PreviousReference);
  glColor4fv(@PreviousColor);
end;

function TOSWPoints.StoreSize: Boolean;
begin
  Result := FSize <> cDefaultPointSize;
end;

procedure TOSWPoints.SetNoZWrite(Value: Boolean);
begin
  if FNoZWrite <> Value then
  begin
    FNoZWrite := Value;
    StructureChanged;
  end;
end;

procedure TOSWPoints.SetStatic(Value: Boolean);
begin
  if FStatic <> Value then
  begin
    FStatic := Value;
    if Value then
      ObjectStyle := ObjectStyle - [osDirectDraw]
    else
      ObjectStyle := ObjectStyle + [osDirectDraw];
    StructureChanged;
  end;
end;

procedure TOSWPoints.SetSize(Value: Single);
begin
  if FSize <> Value then
  begin
    FSize := Value;
    StructureChanged;
  end;
end;

procedure TOSWPoints.SetPositions(const val : TAffineVectorList);
begin
   FPositions.Assign(val);
   StructureChanged;
end;

procedure TOSWPoints.SetColors(const val : TVectorList);
begin
   FColors.Assign(val);
   StructureChanged;
end;

procedure TOSWPoints.SetStyle(Value: TOSWPointStyle);
begin
  if FStyle <> Value then
  begin
    FStyle := Value;
    StructureChanged;
  end;
end;

procedure TOSWPoints.SetPointParameters(Value: TOSWPointParameters);
begin
  FPointParameters.Assign(Value);
end;

{ @routine $8772B4 TOSWLineBase_Create }
constructor TOSWLineBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLineColor := TOSWColor.Create(Self);
  LineColor.Initialize(clrWhite);
  FLinePattern := $FFFF;
  FAntiAliased := False;
  FLineWidth := 1;
end;
{ @end $8772B4 }

{ @routine $877330 TOSWLineBase_Destroy }
destructor TOSWLineBase.Destroy;
begin
  LineColor.Free;
  inherited Destroy;
end;
{ @end $877330 }

{ @routine $877360 TOSWLineBase_NotifyChange }
procedure TOSWLineBase.NotifyChange(Sender: TObject);
begin
  if Sender = LineColor then
    StructureChanged;
  inherited NotifyChange(Sender);
end;
{ @end $877360 }

{ @routine $877384 TOSWLineBase_SetLineColor }
procedure TOSWLineBase.SetLineColor(const Value: TOSWColor);
begin
  LineColor.SetColorVector(Value.Channels);
  StructureChanged;
end;
{ @end $877384 }

{ @routine $8773A4 TOSWLineBase_SetLinePattern }
procedure TOSWLineBase.SetLinePattern(const Value: Word);
begin
  if FLinePattern <> Value then
  begin
    FLinePattern := Value;
    StructureChanged;
  end;
end;
{ @end $8773A4 }

{ @routine $8773C0 TOSWLineBase_SetLineWidth }
procedure TOSWLineBase.SetLineWidth(const Value: Single);
begin
  if FLineWidth <> Value then
  begin
    FLineWidth := Value;
    StructureChanged;
  end;
end;
{ @end $8773C0 }

{ @routine $8773EC TOSWLineBase_StoreLineWidth }
function TOSWLineBase.StoreLineWidth: Boolean;
begin
  Result := FLineWidth <> 1;
end;
{ @end $8773EC }

{ @routine $877408 TOSWLineBase_SetAntiAliased }
procedure TOSWLineBase.SetAntiAliased(const Value: Boolean);
begin
  if FAntiAliased <> Value then
  begin
    FAntiAliased := Value;
    StructureChanged;
  end;
end;
{ @end $877408 }

{ @routine $877420 TOSWLineBase_Assign }
procedure TOSWLineBase.Assign(Source: TPersistent);
begin
  if Source is TOSWLineBase then
    with TOSWLineBase(Source) do
    begin
      Self.FLineColor := FLineColor;
      Self.FLinePattern := FLinePattern;
      Self.FLineWidth := FLineWidth;
      Self.FAntiAliased := FAntiAliased;
    end;
  inherited Assign(Source);
end;
{ @end $877420 }

{ @routine $877478 TOSWLineBase_SetupLineStyle }
procedure TOSWLineBase.SetupLineStyle(var RCI: TRenderContextInfo);
begin
  FSavedLighting := stLighting in RCI.States.EnabledStates;
  FSavedLineStipple := stLineStipple in RCI.States.EnabledStates;
  FSavedBlend := stBlend in RCI.States.EnabledStates;
  FSavedBlendSource := RCI.States.BlendSourceAlpha;
  FSavedBlendDestination := RCI.States.BlendDestinationAlpha;
  FSavedStipplePattern := RCI.States.LineStipplePattern;
  FSavedStippleFactor := RCI.States.LineStippleFactor;
  FSavedLineSmooth := stLineSmooth in RCI.States.EnabledStates;
  FSavedLineWidth := RCI.States.LineWidth;
  glGetFloatv($0B00, @FSavedColor);
  RCI.States.Disable(stLighting);
  if FLinePattern <> $FFFF then
  begin
    RCI.States.Enable(stLineStipple);
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetLineStippleFactor(1);
    RCI.States.SetLineStipplePattern(FLinePattern);
  end
  else
    RCI.States.Disable(stLineStipple);
  if FAntiAliased then
  begin
    RCI.States.Enable(stLineSmooth);
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  end
  else
    RCI.States.Disable(stLineSmooth);
  RCI.States.SetLineWidth(FLineWidth);
  if LineColor.Channels[3] <> 1 then
  begin
    if not FAntiAliased then
    begin
      RCI.States.Enable(stBlend);
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    end;
    glColor4fv(LineColor.AsAddress);
  end
  else
    glColor3fv(LineColor.AsAddress);
end;
{ @end $877478 }

{ @routine $877624 TOSWLineBase_RestoreLineStyle }
procedure TOSWLineBase.RestoreLineStyle(var RCI: TRenderContextInfo);
begin
  glColor4fv(@FSavedColor);
  RCI.States.SetLineWidth(FSavedLineWidth);
  RCI.States.SetGLState(stLineSmooth, FSavedLineSmooth);
  RCI.States.SetLineStippleFactor(FSavedStippleFactor);
  RCI.States.SetLineStipplePattern(FSavedStipplePattern);
  RCI.States.SetGLState(stBlend, FSavedBlend);
  RCI.States.SetBlendFunc(FSavedBlendSource, FSavedBlendDestination);
  RCI.States.SetGLState(stLineStipple, FSavedLineStipple);
  RCI.States.SetGLState(stLighting, FSavedLighting);
end;
{ @end $877624 }

{ @routine $8776B8 TOSWLineBase_LoadFromStruct }
function TOSWLineBase.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Pattern: Integer;
  Flag: Boolean;
  Value: AnsiString;
  Color: TVector;
  Width: Single;
begin
  Result := False;
  if Node = nil then Exit;
  Flag := False;
  Node.DoAsBoolean(Flag, 'AntiAliased');
  SetAntiAliased(Flag);
  Color := NullHmgVector;
  Node.DoAsColor(Color, 'LineColor', 4);
  LineColor.SetColorVector(Color);
  Pattern := $FFFF;
  Node.DoAsInteger(Pattern, 'LinePattern');
  SetLinePattern(Word(Pattern));
  Width := 1;
  Node.DoAsSingle(Width, 'LineWidth');
  SetLineWidth(Width);
  Flag := False;
  Node.DoAsBoolean(Flag, 'Visible');
  SetVisible(Flag);
  Result := True;
end;
{ @end $8776B8 }

function TOSWLineBase.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Pattern: Integer;
  Flag: Boolean;
  Value: AnsiString;
  Width: Single;
  Color: TVector;
begin
  Result := False;
  if Node = nil then Exit;
  Flag := FAntiAliased;
  Node.DoAsBoolean(Flag, 'AntiAliased');
  Color := FLineColor.Channels;
  Node.DoAsColor(Color, 'LineColor', 4);
  Pattern := FLinePattern;
  Node.DoAsInteger(Pattern, 'LinePattern');
  Width := FLineWidth;
  Node.DoAsSingle(Width, 'LineWidth');
  Flag := FVisible;
  Node.DoAsBoolean(Flag, 'Visible');
  Result := True;
end;

{ @routine $87780C TOSWLinesNode_Create }
constructor TOSWLinesNode.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FColor := TOSWColor.Create(Self);
  FColor.Initialize((TOSWLinesNodes(Collection).GetOwner as TOSWLines).FNodeColor.Channels);
  FColor.OnNotifyChange := OnColorChange;
end;
{ @end $87780C }

{ @routine $877898 TOSWLinesNode_Destroy }
destructor TOSWLinesNode.Destroy;
begin
  FColor.Free;
  inherited Destroy;
end;
{ @end $877898 }

{ @routine $8778C8 TOSWLinesNode_Assign }
procedure TOSWLinesNode.Assign(Source: TPersistent);
begin
  if Source is TOSWLinesNode then
    FColor.Assign(TOSWLinesNode(Source).Color);
  inherited Assign(Source);
end;
{ @end $8778C8 }

{ @routine $8778F8 TOSWLinesNode_SetColor }
procedure TOSWLinesNode.SetColor(Value: TOSWColor);
begin
  FColor.Assign(Value);
end;
{ @end $8778F8 }

{ @routine $877904 TOSWLinesNode_OnColorChange }
procedure TOSWLinesNode.OnColorChange(Sender: TObject);
begin
  (Collection as TOSWNodes).NotifyChange;
end;
{ @end $877904 }

{ @routine $87791C TOSWLinesNode_StoreColor }
function TOSWLinesNode.StoreColor: Boolean;
begin
  Result := not VectorEquals((TOSWLinesNodes(Collection).GetOwner as TOSWLines).FNodeColor.Channels,
    FColor.Channels);
end;
{ @end $87791C }

{ @routine $877950 TOSWLinesNodes_Create }
constructor TOSWLinesNodes.Create(AOwner: TComponent);
begin
  inherited Create(AOwner, TOSWLinesNode);
end;
{ @end $877950 }

{ @routine $87798C TOSWLinesNodes_NotifyChange }
procedure TOSWLinesNodes.NotifyChange;
begin
  if GetOwner <> nil then
    (GetOwner as TOSWBaseSceneObject).StructureChanged;
end;
{ @end $87798C }

{ @routine $8779C0 TOSWNodedLines_Create }
constructor TOSWNodedLines.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNodes := TOSWLinesNodes.Create(Self);
  FNodeColor := TOSWColor.Create(Self);
  FNodeColor.Initialize(clrBlue);
  FNodeColor.OnNotifyChange := OnNodeColorChanged;
  FPreviousNodeColor := clrBlue;
  FNodesAspect := lnaAxes;
  FNodeSize := 1;
end;
{ @end $8779C0 }

{ @routine $877A6C TOSWNodedLines_Destroy }
destructor TOSWNodedLines.Destroy;
begin
  Nodes.Free;
  FNodeColor.Free;
  inherited Destroy;
end;
{ @end $877A6C }

{ @routine $877AA8 TOSWNodedLines_SetNodesAspect }
procedure TOSWNodedLines.SetNodesAspect(Value: TLineNodesAspect);
begin
  if Value <> FNodesAspect then
  begin
    FNodesAspect := Value;
    StructureChanged;
  end;
end;
{ @end $877AA8 }

{ @routine $877AC0 TOSWNodedLines_SetNodeColor }
procedure TOSWNodedLines.SetNodeColor(Value: TOSWColor);
begin
  FNodeColor.SetColorVector(Value.Channels);
  StructureChanged;
end;
{ @end $877AC0 }

{ @routine $877AE0 TOSWNodedLines_OnNodeColorChanged }
procedure TOSWNodedLines.OnNodeColorChanged(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Nodes.Count - 1 do
    if VectorEquals(TOSWLinesNode(Nodes.GetItems(I)).Color.Channels, FPreviousNodeColor) then
      TOSWLinesNode(Nodes.GetItems(I)).Color.Assign(FNodeColor);
  SetVector(FPreviousNodeColor, FNodeColor.Channels);
end;
{ @end $877AE0 }

{ @routine $877B54 TOSWNodedLines_SetNodes }
procedure TOSWNodedLines.SetNodes(Value: TOSWLinesNodes);
begin
  Nodes.Assign(Value);
  StructureChanged;
end;
{ @end $877B54 }

{ @routine $877B70 TOSWNodedLines_SetNodeSize }
procedure TOSWNodedLines.SetNodeSize(Value: Single);
begin
  if Value <= 0 then
    FNodeSize := 1
  else
    FNodeSize := Value;
  StructureChanged;
end;
{ @end $877B70 }

{ @routine $877BAC TOSWNodedLines_StoreNodeSize }
function TOSWNodedLines.StoreNodeSize: Boolean;
begin
  Result := FNodeSize <> 1;
end;
{ @end $877BAC }

{ @routine $877BC8 TOSWNodedLines_Assign }
procedure TOSWNodedLines.Assign(Source: TPersistent);
begin
  if Source is TOSWNodedLines then
    with TOSWNodedLines(Source) do
    begin
      Self.SetNodes(Nodes);
      Self.FNodesAspect := FNodesAspect;
      Self.FNodeColor.SetColorVector(FNodeColor.Channels);
      Self.FNodeSize := FNodeSize;
    end;
  inherited Assign(Source);
end;
{ @end $877BC8 }

{ @routine $877C28 TOSWNodedLines_DrawNode }
procedure TOSWNodedLines.DrawNode(var RCI: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor);
begin
  glPushMatrix;
  glTranslatef(X, Y, Z);
  case FNodesAspect of
    lnaAxes: AxesBuildList(RCI, $CCCC, FNodeSize * 0.5);
    lnaCube: CubeWireframeBuildList(RCI, FNodeSize, False, Color.Channels);
    lnaDodecahedron:
      if FNodeSize <> 1 then
      begin
        glPushMatrix;
        glScalef(FNodeSize, FNodeSize, FNodeSize);
        RCI.States.SetGLMaterialColors($0404, OSWTexture.clrBlack, OSWTexture.clrGray20,
          Color.Channels, OSWTexture.clrBlack, 0);
        DodecahedronBuildList;
        glPopMatrix;
      end
      else
      begin
        RCI.States.SetGLMaterialColors($0404, OSWTexture.clrBlack, OSWTexture.clrGray20,
          Color.Channels, OSWTexture.clrBlack, 0);
        DodecahedronBuildList;
      end;
  end;
  glPopMatrix;
end;
{ @end $877C28 }

{ @routine $877D34 TOSWNodedLines_AxisAlignedDimensionsUnscaled }
function TOSWNodedLines.AxisAlignedDimensionsUnscaled: TVector;
var
  I: Integer;
begin
  RstVector(Result);
  for I := 0 to Nodes.Count - 1 do
    MaxVector(Result, VectorAbs(Nodes.GetItems(I).Coordinates));
end;
{ @end $877D34 }

procedure TOSWNodedLines.AddNode(const coords : TOSWCoordinates); // @identity AddNodeCoordinates
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   if Assigned(coords) then
      n.AsVector:=coords.AsVector;
   StructureChanged;
end;

procedure TOSWNodedLines.AddNode(const X, Y, Z: Single); // @identity AddNodeXYZ
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   n.AsVector:=VectorMake(X, Y, Z, 1);
   StructureChanged;
end;

{ @routine $877D88 TOSWNodedLines_AddNode }
procedure TOSWNodedLines.AddNode(const Value: TVector);
var
  Node: TOSWNode;
begin
  Node := Nodes.Add;
  Node.AsVector := Value;
  StructureChanged;
end;
{ @end $877D88 }

procedure TOSWNodedLines.AddNode(const value : TAffineVector); // @identity AddNodeAffine
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   n.AsVector:=VectorMake(value, 0);
   StructureChanged;
end;

{ @routine $877DB0 TOSWLines_Create }
constructor TOSWLines.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDivision := 10;
  FLineSplineMode := lsmLines;
  FNURBSKnots := TSingleList.Create;
  FNURBSOrder := 0;
  FNURBSTolerance := 50;
end;
{ @end $877DB0 }

{ @routine $877E1C TOSWLines_Destroy }
destructor TOSWLines.Destroy;
begin
  FNURBSKnots.Free;
  inherited Destroy;
end;
{ @end $877E1C }

{ @routine $877E4C TOSWLines_SetDivision }
procedure TOSWLines.SetDivision(Value: Integer);
begin
  if Value <> FDivision then
  begin
    if Value < 1 then
      FDivision := 1
    else
      FDivision := Value;
    StructureChanged;
  end;
end;
{ @end $877E4C }

{ @routine $877E74 TOSWLines_SetOptions }
procedure TOSWLines.SetOptions(Value: TLinesOptions);
begin
  FLineOptions := Value;
  StructureChanged;
end;
{ @end $877E74 }

{ @routine $877E8C TOSWLines_SetSplineMode }
procedure TOSWLines.SetSplineMode(Value: TLineSplineMode);
begin
  if Value <> FLineSplineMode then
  begin
    FLineSplineMode := Value;
    StructureChanged;
  end;
end;
{ @end $877E8C }

procedure TOSWLines.SetNURBSOrder(const val : Integer);
begin
   if val<>FNURBSOrder then begin
      FNURBSOrder:=val;
      StructureChanged;
   end;
end;

procedure TOSWLines.SetNURBSTolerance(const val : Single);
begin
   if val<>FNURBSTolerance then begin
      FNURBSTolerance:=val;
      StructureChanged;
   end;
end;

{ @routine $877EA4 TOSWLines_Assign }
procedure TOSWLines.Assign(Source: TPersistent);
begin
  if Source is TOSWLines then
    with TOSWLines(Source) do
    begin
      Self.FDivision := FDivision;
      Self.FLineSplineMode := FLineSplineMode;
      Self.FLineOptions := FLineOptions;
    end;
  inherited Assign(Source);
end;
{ @end $877EA4 }

{ @routine $877F38 TOSWLines_BuildList }
procedure TOSWLines.BuildList(var RCI: TRenderContextInfo);
var
  I, N: Integer;
  X, Y, Z, Step: Single;
  Spline: TCubicSpline;
  VertexColor: TVector;
  NodeBuffer: array of TAffineVector;
  ColorBuffer: array of TVector;
  Renderer: Pointer;
  BlendEnabled, LogicEnabled: Boolean;
  SavedLogic: TLogicOp;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
begin
  if Nodes.Count > 1 then
  begin
    SetupLineStyle(RCI);
    LogicEnabled := stColorLogicOp in RCI.States.EnabledStates;
    SavedLogic := RCI.States.FLogicOperation;
    if loColorLogicXor in FLineOptions then
    begin
      RCI.States.Enable(stColorLogicOp);
      RCI.States.SetLogicOpMode(loXOr);
    end;

    if (FLineSplineMode = lsmBezierSpline) or (FLineSplineMode = lsmNURBSCurve) then
    begin
      SetLength(NodeBuffer, Nodes.Count);
      SetLength(ColorBuffer, Nodes.Count);
      for I := 0 to Nodes.Count - 1 do
        with TOSWLinesNode(Nodes.GetItems(I)) do
        begin
          NodeBuffer[I] := GetAsAffineVector;
          ColorBuffer[I] := Color.Channels;
        end;
    end;

    if FLineSplineMode = lsmBezierSpline then
    begin
      RCI.States.PushAttrib($10000);
      glEnable($0D97);
      glEnable($0D90);
      glMap1f($0D97, 0, 1, 3, Nodes.Count, @NodeBuffer[0]);
      glMap1f($0D90, 0, 1, 4, Nodes.Count, @ColorBuffer[0]);
    end;

    if (FLineSplineMode = lsmNURBSCurve) and (FDivision >= 2) then
    begin
      if (FNURBSOrder > 0) and (FNURBSKnots.Count > 0) then
      begin
        Renderer := gluNewNurbsRenderer;
        try
          gluNurbsProperty(Renderer, $1876B, FNURBSTolerance);
          gluNurbsProperty(Renderer, $1876C, 100012);
          gluBeginCurve(Renderer);
          gluNurbsCurve(Renderer, FNURBSKnots.Count, @FNURBSKnots.Data^[0],
            3, @NodeBuffer[0], FNURBSOrder, $0D97);
          gluEndCurve(Renderer);
        finally
          gluDeleteNurbsRenderer(Renderer);
        end;
      end;
    end
    else
    begin
      if FLineSplineMode = lsmSegments then
        glBegin(1)
      else if FLineSplineMode = lsmLoop then
        glBegin(2)
      else
        glBegin(3);

      if (FDivision < 2) or (FLineSplineMode in [lsmLines, lsmSegments, lsmLoop]) then
      begin
        if loUseNodeColorForLines in FLineOptions then
        begin
          for I := 0 to Nodes.Count - 1 do
            with TOSWLinesNode(Nodes.GetItems(I)) do
            begin
              glColor4fv(Color.AsAddress);
              glVertex3f(Coordinates[0], Coordinates[1], Coordinates[2]);
            end;
        end
        else
          for I := 0 to Nodes.Count - 1 do
            with Nodes.GetItems(I) do
              glVertex3f(Coordinates[0], Coordinates[1], Coordinates[2]);
      end
      else if FLineSplineMode = lsmCubicSpline then
      begin
        Spline := Nodes.CreateNewCubicSpline;
        try
          Step := 1 / FDivision;
          for I := 0 to (Nodes.Count - 1) * FDivision do
          begin
            Spline.SplineXYZ(I * Step, X, Y, Z);
            if loUseNodeColorForLines in FLineOptions then
            begin
              N := I div FDivision;
              if N < Nodes.Count - 1 then
                VectorLerp(TOSWLinesNode(Nodes.GetItems(N)).Color.Channels,
                  TOSWLinesNode(Nodes.GetItems(N + 1)).Color.Channels,
                  (I mod FDivision) * Step, VertexColor)
              else
                SetVector(VertexColor, TOSWLinesNode(Nodes.GetItems(Nodes.Count - 1)).Color.Channels);
              glColor4fv(@VertexColor);
            end;
            glVertex3f(X, Y, Z);
          end;
        finally
          Spline.Free;
        end;
      end
      else if FLineSplineMode = lsmBezierSpline then
      begin
        Step := 1 / FDivision;
        for I := 0 to FDivision do
          glEvalCoord1f(I * Step);
      end;
      glEnd;
    end;

    RCI.States.Disable(stColorLogicOp);
    if FLineSplineMode = lsmBezierSpline then
      RCI.States.PopAttrib;
    if Length(NodeBuffer) > 0 then
    begin
      SetLength(NodeBuffer, 0);
      SetLength(ColorBuffer, 0);
    end;
    RCI.States.SetGLState(stColorLogicOp, LogicEnabled);
    RCI.States.SetLogicOpMode(SavedLogic);
    RestoreLineStyle(RCI);

    if FNodesAspect <> lnaInvisible then
    begin
      BlendEnabled := stBlend in RCI.States.EnabledStates;
      BlendSource := RCI.States.BlendSourceAlpha;
      BlendDestination := RCI.States.BlendDestinationAlpha;
      if not RCI.IgnoreBlendingRequests then
      begin
        RCI.States.Enable(stBlend);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      end;
      for I := 0 to Nodes.Count - 1 do
        with TOSWLinesNode(Nodes.GetItems(I)) do
          DrawNode(RCI, Coordinates[0], Coordinates[1], Coordinates[2], Color);
      RCI.States.SetGLState(stBlend, BlendEnabled);
      RCI.States.SetBlendFunc(BlendSource, BlendDestination);
    end;
  end;
end;
{ @end $877F38 }

constructor TOSWCube.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCubeSize := XYZVector;
  FParts := [cpTop, cpBottom, cpFront, cpBack, cpLeft, cpRight];
  FNormalDirection := ndOutside;
  ObjectStyle := ObjectStyle + [osDirectDraw];
end;

procedure TOSWCube.BuildList(var rci : TRenderContextInfo);
var
   hw, hh, hd, nd  : Single;
begin
   if FNormalDirection=ndInside then
      nd:=-1
   else nd:=1;
   hw:=FCubeSize[0]*0.5;
   hh:=FCubeSize[1]*0.5;
   hd:=FCubeSize[2]*0.5;

   glBegin(GL_QUADS);
   if cpFront in FParts then begin
      glNormal3f(  0,  0, nd);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f( hw,      hh,    hd);
      xglTexCoord2fv(@YTexPoint);      glVertex3f(-hw*nd,   hh*nd, hd);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f(-hw,     -hh,    hd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f( hw*nd,  -hh*nd, hd);
   end;
   if cpBack in FParts then begin
      glNormal3f(  0,  0, -nd);
      xglTexCoord2fv(@YTexPoint);      glVertex3f( hw,     hh,    -hd);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f( hw*nd, -hh*nd, -hd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f(-hw,    -hh,    -hd);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f(-hw*nd,  hh*nd, -hd);
   end;
   if cpLeft in FParts then begin
      glNormal3f(-nd,  0,  0);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f(-hw,  hh,     hd);
      xglTexCoord2fv(@YTexPoint);      glVertex3f(-hw,  hh*nd, -hd*nd);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f(-hw, -hh,    -hd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f(-hw, -hh*nd,  hd*nd);
   end;
   if cpRight in FParts then begin
      glNormal3f(nd,  0,  0);
      xglTexCoord2fv(@YTexPoint);      glVertex3f(hw,  hh,     hd);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f(hw, -hh*nd,  hd*nd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f(hw, -hh,    -hd);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f(hw,  hh*nd, -hd*nd);
   end;
   if cpTop in FParts then begin
      glNormal3f(  0, nd,  0);
      xglTexCoord2fv(@YTexPoint);      glVertex3f(-hw,    hh, -hd);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f(-hw*nd, hh,  hd*nd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f( hw,    hh,  hd);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f( hw*nd, hh, -hd*nd);
   end;
   if cpBottom in FParts then begin
      glNormal3f(  0, -nd,  0);
      xglTexCoord2fv(@NullTexPoint);   glVertex3f(-hw,    -hh, -hd);
      xglTexCoord2fv(@XTexPoint);      glVertex3f( hw*nd, -hh, -hd*nd);
      xglTexCoord2fv(@XYTexPoint);     glVertex3f( hw,    -hh,  hd);
      xglTexCoord2fv(@YTexPoint);      glVertex3f(-hw*nd, -hh,  hd*nd);
   end;
   glEnd;
end;

function TOSWCube.GenerateSilhouette(
  const silhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
   hw, hh, hd : Single;
   connectivity : TConnectivity;
   sil : TOSWSilhouette;
begin
   Connectivity := TConnectivity.Create(true);

   hw:=FCubeSize[0]*0.5;
   hh:=FCubeSize[1]*0.5;
   hd:=FCubeSize[2]*0.5;

   if cpFront in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake( hw,  hh, hd),
        AffineVectorMake(-hw,  hh, hd),
        AffineVectorMake(-hw, -hh, hd),
        AffineVectorMake( hw, -hh, hd));
   end;
   if cpBack in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake(hw,  hh, -hd),
        AffineVectorMake( hw, -hh, -hd),
        AffineVectorMake(-hw, -hh, -hd),
        AffineVectorMake(-hw,  hh, -hd));
   end;
   if cpLeft in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake(-hw,  hh,  hd),
        AffineVectorMake(-hw,  hh, -hd),
        AffineVectorMake(-hw, -hh, -hd),
        AffineVectorMake(-hw, -hh,  hd));
   end;
   if cpRight in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake(hw,  hh,  hd),
        AffineVectorMake(hw, -hh,  hd),
        AffineVectorMake(hw, -hh, -hd),
        AffineVectorMake(hw,  hh, -hd));
   end;
   if cpTop in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake(-hw, hh, -hd),
        AffineVectorMake(-hw, hh,  hd),
        AffineVectorMake( hw, hh,  hd),
        AffineVectorMake( hw, hh, -hd));
   end;
   if cpBottom in FParts then begin
      Connectivity.AddQuad(
        AffineVectorMake(-hw, -hh, -hd),
        AffineVectorMake( hw, -hh, -hd),
        AffineVectorMake( hw, -hh,  hd),
        AffineVectorMake(-hw, -hh,  hd));
   end;

   sil := nil;
   Connectivity.CreateSilhouette(
      silhouetteParameters, sil, false);

   result := sil;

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
  if FNormalDirection <> Value then
  begin
    FNormalDirection := Value;
    StructureChanged;
  end;
end;

procedure TOSWCube.Assign(Source: TPersistent);
begin
   if Assigned(Source) and (Source is TOSWCube) then begin
      FCubeSize:=TOSWCube(Source).FCubeSize;
      FParts:=TOSWCube(Source).FParts;
      FNormalDirection:=TOSWCube(Source).FNormalDirection;
   end;
   inherited Assign(Source);
end;

function TOSWCube.AxisAlignedDimensionsUnscaled : TVector;
begin
   Result[0]:=FCubeSize[0]*0.5;
   Result[1]:=FCubeSize[1]*0.5;
   Result[2]:=FCubeSize[2]*0.5;
   Result[3]:=0;
end;

function TOSWCube.RayCastIntersect(const rayStart, rayVector : TVector;
                                  intersectPoint : PVector4f;
                                  intersectNormal : PVector4f) : Boolean;
var
   p     : array [0..5] of TVector;
   rv    : TVector;
   rs, r : TVector;
   i     : Integer;
   t, e  : Single;
   eSize : TAffineVector;
begin
   rs:=AbsoluteToLocal(rayStart);
   SetVector(rv, VectorNormalize(AbsoluteToLocal(rayVector)));
   e:=0.5+0.0001; //Small value for floating point imprecisions
   eSize[0]:=FCubeSize[0]*e;
   eSize[1]:=FCubeSize[1]*e;
   eSize[2]:=FCubeSize[2]*e;
   p[0]:=XHmgVector;
   p[1]:=YHmgVector;
   p[2]:=ZHmgVector;
   SetVector(p[3], -1,  0,  0, 0);
   SetVector(p[4],  0, -1,  0, 0);
   SetVector(p[5],  0,  0, -1, 0);
   for i:=0 to 5 do begin
      if VectorDotProduct(p[i], rv)>0 then begin
         t:=- (p[i][0]*rs[0]+p[i][1]*rs[1]+p[i][2]*rs[2]+0.5*FCubeSize[i mod 3])
             /(p[i][0]*rv[0]+p[i][1]*rv[1]+p[i][2]*rv[2]);
         MakePoint(r, rs[0]+t*rv[0], rs[1]+t*rv[1], rs[2]+t*rv[2]);
         if  (Abs(r[0])<=eSize[0])
         and (Abs(r[1])<=eSize[1])
         and (Abs(r[2])<=eSize[2])
         and (VectorDotProduct(VectorSubtract(r,rs),rv)>0) then begin
            if Assigned(intersectPoint) then
               MakePoint(intersectPoint^, LocalToAbsolute(r));
            if Assigned(intersectNormal) then
               MakeVector(intersectNormal^, LocalToAbsolute(VectorNegate(p[i])));
            Result:=True;
            Exit;
         end;
      end;
   end;
   Result:=False;
end;

procedure TOSWCube.DefineProperties(Filer: TFiler);
begin
   inherited;
   Filer.DefineBinaryProperty('CubeSize', ReadData, WriteData,
                              (FCubeSize[0]<>1) or (FCubeSize[1]<>1) or (FCubeSize[2]<>1));
end;

procedure TOSWCube.ReadData(Stream: TStream);
begin
   with Stream do begin
      Read(FCubeSize, SizeOf(TAffineVector));
   end;
end;

procedure TOSWCube.WriteData(Stream: TStream);
begin
   with Stream do begin
      Write(FCubeSize, SizeOf(TAffineVector));
   end;
end;

{ @routine $878614 TOSWQuadricObject_Create }
constructor TOSWQuadricObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNormals := nsSmooth;
  FNormalDirection := ndOutside;
end;
{ @end $878614 }

{ @routine $878658 TOSWQuadricObject_SetNormals }
procedure TOSWQuadricObject.SetNormals(Value: TNormalSmoothing);
begin
  if FNormals <> Value then
  begin
    FNormals := Value;
    StructureChanged;
  end;
end;
{ @end $878658 }

{ @routine $878670 TOSWQuadricObject_SetNormalDirection }
procedure TOSWQuadricObject.SetNormalDirection(Value: TNormalDirection);
begin
  if FNormalDirection <> Value then
  begin
    FNormalDirection := Value;
    StructureChanged;
  end;
end;
{ @end $878670 }

procedure TOSWQuadricObject.SetupQuadricParams(quadric : PGLUQuadric);
const
   cNormalSmoothinToEnum : array [nsFlat..nsNone] of TGLEnum = (
         GLU_FLAT, GLU_SMOOTH, GLU_NONE );
begin
   gluQuadricDrawStyle(Quadric, GLU_FILL);
   gluQuadricNormals(Quadric, cNormalSmoothinToEnum[FNormals]);
   SetNormalQuadricOrientation(Quadric);
   gluQuadricTexture(Quadric, True);
end;

procedure TOSWQuadricObject.SetNormalQuadricOrientation(quadric : PGLUQuadric);
const
   cNormalDirectionToEnum : array [ndInside..ndOutside] of TGLEnum =
      (GLU_INSIDE, GLU_OUTSIDE);
begin
   gluQuadricOrientation(quadric, cNormalDirectionToEnum[FNormalDirection]);
end;

procedure TOSWQuadricObject.SetInvertedQuadricOrientation(quadric : PGLUQuadric);
const
   cNormalDirectionToEnum : array [ndInside..ndOutside] of TGLEnum =
      (GLU_OUTSIDE, GLU_INSIDE);
begin
   gluQuadricOrientation(quadric, cNormalDirectionToEnum[FNormalDirection]);
end;

{ @routine $878688 TOSWQuadricObject_Assign }
procedure TOSWQuadricObject.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWQuadricObject) then
    with TOSWQuadricObject(Source) do
    begin
      Self.FNormals := FNormals;
      Self.FNormalDirection := FNormalDirection;
    end;
  inherited Assign(Source);
end;
{ @end $878688 }

{ @routine $8786CC TOSWSphere_Create }
constructor TOSWSphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRadius := 0.5;
  FSlices := 16;
  FStacks := 16;
  FTop := 90;
  FBottom := -90;
  FStart := 0;
  FStop := 360;
end;
{ @end $8786CC }

{ @routine $878740 TOSWSphere_BuildList }
procedure TOSWSphere.BuildList(var RCI: TRenderContextInfo);
var
  V1, V2, N1: TAffineVector;
  AngTop, AngBottom, AngStart, AngStop, StepV, StepH: Extended;
  SinP, CosP, SinP2, CosP2, SinT, CosT, Phi, Phi2, Theta: Extended;
  uTexCoord, uTexFactor, vTexFactor, vTexCoord0, vTexCoord1: Single;
  I, J: Integer;
  DoReverse: Boolean;
begin
  DoReverse := (FNormalDirection=ndInside);
  if DoReverse then
    RCI.States.InvertGLFrontFace;
  AngTop := DegToRad(FTop);
  AngBottom := DegToRad(FBottom);
  AngStart := DegToRad(FStart);
  AngStop := DegToRad(FStop);
  StepH := (AngStop - AngStart) / FSlices;
  StepV := (AngTop - AngBottom) / FStacks;
  glPushMatrix;
  glScalef(FRadius, FRadius, FRadius);
  if (FTop < 90) and (FTopCap in [ctCenter, ctFlat]) then begin
    glBegin(6);
    OSWGeometry.SinCos(AngTop, SinP, CosP);
    xglTexCoord2f(0.5, 0.5);
    if DoReverse then
      glNormal3f(0, -1, 0)
    else glNormal3f(0, 1, 0);
    if FTopCap = ctCenter then
      glVertex3f(0, 0, 0)
    else begin
      glVertex3f(0, SinP, 0);
      N1 := YVector;
      if DoReverse then
        N1[1] := -N1[1];
    end;
    V1[1] := SinP;
    Theta := AngStart;
    for I := 0 to FSlices do begin
      OSWGeometry.SinCos(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V1[2] := CosP * CosT;
      if FTopCap=ctCenter then begin
        N1 := VectorPerpendicular(YVector, V1);
        if DoReverse then NegateVector(N1);
      end;
      xglTexCoord2f(SinT * 0.5+0.5, CosT * 0.5+0.5);
      glNormal3fv(@N1);
      glVertex3fv(@V1);
      Theta := Theta + StepH;
    end;
    glEnd;
  end;
  Phi := AngTop;
  Phi2 := Phi-StepV;
  uTexFactor := 1/FSlices;
  vTexFactor := 1/FStacks;

  for J := 0 to FStacks-1 do begin
    Theta := AngStart;
    OSWGeometry.SinCos(Phi, SinP, CosP);
    OSWGeometry.SinCos(Phi2, SinP2, CosP2);
    V1[1] := SinP;
    V2[1] := SinP2;
    vTexCoord0 := 1-j * vTexFactor;
    vTexCoord1 := 1-(j+1) * vTexFactor;

    glBegin(5);
    for i := 0 to FSlices do begin

      OSWGeometry.SinCos(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V2[0] := CosP2 * SinT;
      V1[2] := CosP * CosT;
      V2[2] := CosP2 * CosT;

      uTexCoord := i * uTexFactor;
      xglTexCoord2f(uTexCoord, vTexCoord0);
      if DoReverse then begin
        N1 := VectorNegate(V1);
        glNormal3fv(@N1);
      end else glNormal3fv(@V1);
      glVertex3fv(@V1);

      xglTexCoord2f(uTexCoord, vTexCoord1);
      if DoReverse then begin
        N1 := VectorNegate(V2);
        glNormal3fv(@N1);
      end else glNormal3fv(@V2);
      glVertex3fv(@V2);

      Theta := Theta+StepH;
    end;
    glEnd;
    Phi := Phi2;
    Phi2 := Phi2 - StepV;
  end;
  if (FBottom > -90) and (FBottomCap in [ctCenter, ctFlat]) then begin
    glBegin(6);
    OSWGeometry.SinCos(AngBottom, SinP, CosP);
    xglTexCoord2f(0.5, 0.5);
    if DoReverse then
      glNormal3f(0, 1, 0)
    else glNormal3f(0, -1, 0);
    if FBottomCap = ctCenter then
      glVertex3f(0, 0, 0)
    else begin
      glVertex3f(0, SinP, 0);
      if DoReverse then
        MakeVector(N1, 0, -1, 0)
      else N1 := YVector;
    end;
    V1[1] := SinP;
    Theta := AngStop;
    for I := 0 to FSlices do begin
      OSWGeometry.SinCos(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V1[2] := CosP * CosT;
      if FTopCap = ctCenter then begin
        N1 := VectorPerpendicular(AffineVectorMake(0, -1, 0), V1);
        if DoReverse then NegateVector(N1);
      end;
      xglTexCoord2f(SinT * 0.5+0.5, CosT * 0.5+0.5);
      glNormal3fv(@N1);
      glVertex3fv(@V1);
      Theta := Theta - StepH;
    end;
    glEnd;
  end;
  if DoReverse then
    RCI.States.InvertGLFrontFace;
  glPopMatrix;
end;
{ @end $878740 }

{ @routine $878FEC TOSWSphere_RayCastIntersect }
function TOSWSphere.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  FirstHit, SecondHit: TVector;
  LocalStart, LocalVector: TVector;
begin
  SetVector(LocalStart, AbsoluteToLocal(RayStart));
  SetVector(LocalVector, AbsoluteToLocal(RayVector));
  NormalizeVector(LocalVector);
  if RayCastSphereIntersect(LocalStart, LocalVector, NullHmgVector, FRadius, FirstHit, SecondHit) > 0 then
  begin
    Result := True;
    if Assigned(IntersectPoint) then
      SetVector(IntersectPoint^, LocalToAbsolute(FirstHit));
    if Assigned(IntersectNormal) then
    begin
      FirstHit[3] := 0;
      SetVector(IntersectNormal^, LocalToAbsolute(FirstHit));
    end;
  end
  else
    Result := False;
end;
{ @end $878FEC }

{ @routine $8790A8 TOSWSphere_GenerateSilhouette }
function TOSWSphere.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  I, J: Integer;
  S, C, AngleFactor: Single;
  SVector, TVector: TAffineVector;
  Segments: Integer;
begin
  Segments := MaxInteger(FStacks, FSlices);
  SVector := VectorCrossProduct(SilhouetteParameters.SeenFrom, XVector);
  if VectorLength(SVector) < 1E-3 then
    SVector := VectorCrossProduct(SilhouetteParameters.SeenFrom, YVector);
  TVector := VectorCrossProduct(SilhouetteParameters.SeenFrom, SVector);
  NormalizeVector(SVector);
  NormalizeVector(TVector);
  Result := TOSWSilhouette.Create;
  AngleFactor := (2 * Pi) / Segments;
  for I := 0 to Segments - 1 do
  begin
    OSWGeometry.SinCos(I * AngleFactor, FRadius, S, C);
    Result.Vertices.AddPoint(VectorCombine(SVector, TVector, S, C));
    J := (I + 1) mod Segments;
    Result.Indices.Add(I, J);
    if SilhouetteParameters.CappingRequired then
      Result.CapIndices.Add(Segments, I, J);
  end;
  if SilhouetteParameters.CappingRequired then
    Result.Vertices.Add(NullHmgPoint);
end;
{ @end $8790A8 }

{ @routine $879220 TOSWSphere_SetBottom }
procedure TOSWSphere.SetBottom(Value: TAngleLimit1);
begin
  if FBottom <> Value then
  begin
    FBottom := Value;
    StructureChanged;
  end;
end;
{ @end $879220 }

{ @routine $879238 TOSWSphere_SetBottomCap }
procedure TOSWSphere.SetBottomCap(Value: TCapType);
begin
  if FBottomCap <> Value then
  begin
    FBottomCap := Value;
    StructureChanged;
  end;
end;
{ @end $879238 }

{ @routine $879250 TOSWSphere_SetRadius }
procedure TOSWSphere.SetRadius(Value: Single);
begin
  if Value <> FRadius then
  begin
    FRadius := Value;
    StructureChanged;
  end;
end;
{ @end $879250 }

{ @routine $87927C TOSWSphere_SetSlices }
procedure TOSWSphere.SetSlices(Value: Integer);
begin
  if FSlices <> Value then
  begin
    if Value <= 0 then
      FSlices := 1
    else
      FSlices := Value;
    StructureChanged;
  end;
end;
{ @end $87927C }

{ @routine $8792A4 TOSWSphere_SetStacks }
procedure TOSWSphere.SetStacks(Value: Integer);
begin
  if FStacks <> Value then
  begin
    if Value <= 0 then
      FStacks := 1
    else
      FStacks := Value;
    StructureChanged;
  end;
end;
{ @end $8792A4 }

{ @routine $8792CC TOSWSphere_SetStart }
procedure TOSWSphere.SetStart(Value: TAngleLimit2);
begin
  if FStart <> Value then
  begin
    FStart := Value;
    StructureChanged;
  end;
end;
{ @end $8792CC }

{ @routine $8792E8 TOSWSphere_SetStop }
procedure TOSWSphere.SetStop(Value: TAngleLimit2);
begin
  if FStop <> Value then
  begin
    FStop := Value;
    StructureChanged;
  end;
end;
{ @end $8792E8 }

{ @routine $879304 TOSWSphere_SetTop }
procedure TOSWSphere.SetTop(Value: TAngleLimit1);
begin
  if FTop <> Value then
  begin
    FTop := Value;
    StructureChanged;
  end;
end;
{ @end $879304 }

{ @routine $87931C TOSWSphere_SetTopCap }
procedure TOSWSphere.SetTopCap(Value: TCapType);
begin
  if FTopCap <> Value then
  begin
    FTopCap := Value;
    StructureChanged;
  end;
end;
{ @end $87931C }

{ @routine $879334 TOSWSphere_Assign }
procedure TOSWSphere.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWSphere) then
    with TOSWSphere(Source) do
    begin
      Self.FRadius := FRadius;
      Self.FSlices := FSlices;
      Self.FStacks := FStacks;
      Self.FBottom := FBottom;
      Self.FTop := FTop;
      Self.FStart := FStart;
      Self.FStop := FStop;
    end;
  inherited Assign(Source);
end;
{ @end $879334 }

{ @routine $8793B8 TOSWSphere_AxisAlignedDimensionsUnscaled }
function TOSWSphere.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := Abs(FRadius);
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;
{ @end $8793B8 }

// @unit-initialization $879420
// @unit-finalization $8793DC
constructor TOSWPolygonBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  CreateNodes;
  FDivision := 10;
  FSplineMode := lsmLines;
end;

procedure TOSWPolygonBase.CreateNodes;
begin
  FNodes := TOSWNodes.Create(Self);
end;

destructor TOSWPolygonBase.Destroy;
begin
  FNodes.Free;
  inherited Destroy;
end;

procedure TOSWPolygonBase.Assign(Source: TPersistent);
begin
   if Source is TOSWPolygonBase then begin
      SetNodes(TOSWPolygonBase(Source).FNodes);
      FDivision:=TOSWPolygonBase(Source).FDivision;
      FSplineMode:=TOSWPolygonBase(Source).FSplineMode;
   end;
   inherited Assign(Source);
end;

procedure TOSWPolygonBase.NotifyChange(Sender : TObject);
begin
   if Sender=Nodes then StructureChanged;
   inherited;
end;

procedure TOSWPolygonBase.SetDivision(Value: Integer);
begin
  if Value <> FDivision then
  begin
    if Value < 1 then
      FDivision := 1
    else
      FDivision := Value;
    StructureChanged;
  end;
end;

procedure TOSWPolygonBase.SetNodes(Value: TOSWNodes);
begin
  FNodes.Assign(Value);
  StructureChanged;
end;

procedure TOSWPolygonBase.SetSplineMode(Value: TLineSplineMode);
begin
  if FSplineMode <> Value then
  begin
    FSplineMode := Value;
    StructureChanged;
  end;
end;

procedure TOSWPolygonBase.AddNode(const coords : TOSWCoordinates); // @identity AddNodeCoordinates
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   if Assigned(coords) then
      n.AsVector:=coords.AsVector;
   StructureChanged;
end;

procedure TOSWPolygonBase.AddNode(const X, Y, Z: Single); // @identity AddNodeXYZ
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   n.AsVector:=VectorMake(X, Y, Z, 1);
   StructureChanged;
end;

procedure TOSWPolygonBase.AddNode(const value : TVector); // @identity AddNodeVector
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   n.AsVector:=value;
   StructureChanged;
end;

procedure TOSWPolygonBase.AddNode(const value : TAffineVector); // @identity AddNodeAffine
var
   n : TOSWNode;
begin
   n:=Nodes.Add;
   n.AsVector:=VectorMake(value, 0);
   StructureChanged;
end;

constructor TOSWMirror.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWidth := 1;
  FHeight := 1;
  FMirrorOptions := [moUseStencil];
  ObjectStyle := ObjectStyle + [osDirectDraw];
  Material.FrontProperties.Diffuse.Initialize(VectorMake(1, 1, 1, 0.1));
  Material.BlendingMode := bmTransparency;
end;

procedure TOSWMirror.DoRender(var rci : TRenderContextInfo;
                          renderSelf, renderChildren : Boolean);
var
   oldProxySubObject: Boolean;
   refMat, curMat: TMatrix;
   clipPlane: TDoubleHmgPlane;
   bgColor, cameraPosBackup, cameraDirectionBackup: TVector;
   savedStencil, savedTexture, savedDepth, savedDepthMask, savedCull,
     savedNormalize, savedClip: Boolean;
   savedFunction: TComparisonFunction;
   savedStencilMask: Cardinal;
   savedReference: Integer;
   savedFail, savedDepthFail, savedPass: TStencilOp;
   savedClearValue: Cardinal;
begin
   if FRendering then Exit;
   FRendering:=True;
   try
      oldProxySubObject:=rci.proxySubObject;
      rci.proxySubObject:=True;

      if VectorDotProduct(VectorSubtract(rci.cameraPosition, GetAbsolutePosition), AbsoluteDirection)>0 then begin

         savedStencil := stStencilTest in rci.States.EnabledStates;
         savedFunction := rci.States.FStencilFunction;
         savedStencilMask := rci.States.FStencilValueMask;
         savedReference := rci.States.FStencilReference;
         savedFail := rci.States.FStencilFail;
         savedDepthFail := rci.States.FStencilDepthFail;
         savedPass := rci.States.FStencilDepthPass;
         savedClearValue := rci.States.FStencilClearValue;
         savedTexture := stTexture2D in rci.States.EnabledStates;
         savedDepth := stDepthTest in rci.States.EnabledStates;
         savedDepthMask := rci.States.DepthWriteMask;
         savedCull := stCullFace in rci.States.EnabledStates;
         savedNormalize := stNormalize in rci.States.EnabledStates;
         savedClip := stClipPlane0 in rci.States.EnabledStates;

         // "Render" stencil mask
         if MirrorOptions<>[] then begin
            if (moUseStencil in MirrorOptions) then begin
               rci.States.Enable(stStencilTest);
               rci.States.SetStencilClearValue(0);
               glClear(GL_STENCIL_BUFFER_BIT);
               rci.States.SetStencilFunc(cfAlways, 1, 1);
               rci.States.SetStencilOp(soReplace, soZero, soReplace);
            end;
            if (moOpaque in MirrorOptions) then begin
               bgColor:=ConvertWinColor(Scene.CurrentBuffer.FBackgroundColor, 1);
               rci.States.SetGLMaterialColors(GL_FRONT, bgColor, clrBlack, clrBlack, clrBlack, 0);
               rci.States.UnSetGLState(stTexture2D);
            end else begin
               glColorMask(False, False, False, False);
            end;
            rci.States.Enable(stDepthTest);
            rci.States.SetDepthWriteMask(False);

            BuildList(rci);

            rci.States.SetDepthWriteMask(True);
            if (moUseStencil in MirrorOptions) then begin
               rci.States.SetStencilFunc(cfEqual, 1, 1);
               rci.States.SetStencilOp(soKeep, soKeep, soKeep);
            end;

            if (moClearZBuffer in MirrorOptions) then
               ClearZBufferArea(rci);

            if not (moOpaque in MirrorOptions) then
               glColorMask(True, True, True, True);
         end;

         // Mirror lights
         glPushMatrix;
         glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);
         refMat:=MakeReflectionMatrix(AffineVectorMake(GetAbsolutePosition),
                                      AffineVectorMake(AbsoluteDirection));
         glMultMatrixf(@refMat);
         Scene.SetupLights(Scene.CurrentBuffer.GetLimit(limLights));

         // mirror geometry and render master
         glGetFloatv(GL_MODELVIEW_MATRIX, @curMat);
         glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);
         Scene.CurrentBuffer.PushModelViewMatrix(curMat);

         rci.States.Disable(stCullFace);
         rci.States.Enable(stNormalize);

         if moMirrorPlaneClip in MirrorOptions then begin
            rci.States.Enable(stClipPlane0);
            SetPlane(clipPlane, PlaneMake(AffineVectorMake(GetAbsolutePosition),
                                          VectorNegate(AffineVectorMake(AbsoluteDirection))));
            glClipPlane(GL_CLIP_PLANE0, @clipPlane);
         end;

         cameraPosBackup:=rci.cameraPosition;
         cameraDirectionBackup:=rci.cameraDirection;
         rci.cameraPosition:=VectorTransform(rci.cameraPosition, refMat);
         rci.cameraDirection:=VectorTransform(rci.cameraDirection, refMat);

         glMultMatrixf(@refMat);

         if Assigned(FOnBeginRenderingMirrors) then
            FOnBeginRenderingMirrors(Self);
         if Assigned(FMirrorObject) then begin
            if FMirrorObject.FParent<>nil then
               glMultMatrixf(PGLFloat(FMirrorObject.FParent.AbsoluteMatrixAsAddress));
            glMultMatrixf(PGLFloat(FMirrorObject.FMatrix));
            FMirrorObject.DoRender(rci, renderSelf, True);
         end else begin
            Scene.Objects.DoRender(rci, renderSelf, True);
         end;
         if Assigned(FOnBeginRenderingMirrors) then
            FOnBeginRenderingMirrors(Self);

         rci.cameraPosition:=cameraPosBackup;
         rci.cameraDirection:=cameraDirectionBackup;

         // Restore to "normal"
         Scene.CurrentBuffer.PopModelViewMatrix;
         glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);
         Scene.SetupLights(Scene.CurrentBuffer.GetLimit(limLights));

         glPopMatrix;
         rci.States.SetGLState(stClipPlane0, savedClip);
         rci.States.SetGLState(stNormalize, savedNormalize);
         rci.States.SetGLState(stCullFace, savedCull);
         rci.States.SetGLState(stDepthTest, savedDepth);
         rci.States.SetDepthWriteMask(savedDepthMask);
         rci.States.SetGLState(stTexture2D, savedTexture);
         rci.States.SetGLState(stStencilTest, savedStencil);
         rci.States.SetStencilFunc(savedFunction, savedReference, savedStencilMask);
         rci.States.SetStencilOp(savedFail, savedDepthFail, savedPass);
         rci.States.ResetGLMaterialColors;
         rci.States.ResetGLCurrentTexture;

         rci.proxySubObject:=oldProxySubObject;

         // start rendering self
         if renderSelf then begin
            Material.Apply(rci);
            repeat
               BuildList(rci);
            until not Material.UnApply(rci);
         end;

      end;

      if renderChildren then
         Self.RenderChildren(0, GetCount-1, rci);

      if Assigned(FMirrorObject) then
         FMirrorObject.Effects.RenderPostEffects(Scene.CurrentBuffer, rci);
   finally
      FRendering:=False;
   end;
end;

procedure TOSWMirror.BuildList(var rci : TRenderContextInfo);
var
   hw, hh : Single;
begin
    hw:=FWidth*0.5;
    hh:=FHeight*0.5;
    glNormal3fv(@ZVector);
    glBegin(GL_QUADS);
      glVertex3f( hw,  hh, 0);
      glVertex3f(-hw,  hh, 0);
      glVertex3f(-hw, -hh, 0);
      glVertex3f( hw, -hh, 0);
    glEnd;
end;

procedure TOSWMirror.ClearZBufferArea(var rci: TRenderContextInfo);
var
   worldMat : TMatrix;
   p : TAffineVector;
   savedDepthFunc: TComparisonFunction;
begin
   with Scene.CurrentBuffer do begin
      glPushMatrix;
      worldMat:=Self.AbsoluteMatrix;
      glMatrixMode(GL_PROJECTION);
      glPushMatrix;
      glLoadIdentity;
      glOrtho(0, Width, 0, Height, 1, -1);
      glMatrixMode(GL_MODELVIEW);
      glLoadIdentity;

      savedDepthFunc := rci.States.DepthFunc;
      rci.States.SetDepthFunc(cfAlways);
      glColorMask(False, False, False, False);

      glBegin(GL_QUADS);
         p:=WorldToScreen(VectorTransform(AffineVectorMake(Self.Width*0.5, Self.Height*0.5, 0), worldMat));
         glVertex3f(p[0], p[1], 0.999);
         p:=WorldToScreen(VectorTransform(AffineVectorMake(-Self.Width*0.5, Self.Height*0.5, 0), worldMat));
         glVertex3f(p[0], p[1], 0.999);
         p:=WorldToScreen(VectorTransform(AffineVectorMake(-Self.Width*0.5, -Self.Height*0.5, 0), worldMat));
         glVertex3f(p[0], p[1], 0.999);
         p:=WorldToScreen(VectorTransform(AffineVectorMake(Self.Width*0.5, -Self.Height*0.5, 0), worldMat));
         glVertex3f(p[0], p[1], 0.999);
      glEnd;

      glColorMask(True, True, True, True);
      rci.States.SetDepthFunc(savedDepthFunc);

      glMatrixMode(GL_PROJECTION);
      glPopMatrix;
      glMatrixMode(GL_MODELVIEW);
      glPopMatrix;
   end;
end;

procedure TOSWMirror.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMirrorObject) then
    SetMirrorObject(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWMirror.SetMirrorObject(Value: TOSWBaseSceneObject);
begin
  if Value <> FMirrorObject then
  begin
    if Assigned(FMirrorObject) then
      FMirrorObject.RemoveFreeNotification(Self);
    FMirrorObject := Value;
    if Assigned(FMirrorObject) then
      FMirrorObject.FreeNotification(Self);
  end;
end;

procedure TOSWMirror.SetWidth(Value: Single);
begin
  if FWidth <> Value then
    FWidth := Value;
end;

procedure TOSWMirror.SetHeight(Value: Single);
begin
  if FHeight <> Value then
    FHeight := Value;
end;

procedure TOSWMirror.Assign(Source: TPersistent);
begin
   if Assigned(Source) and (Source is TOSWMirror) then begin
      FWidth:=TOSWMirror(Source).FWidth;
      FHeight:=TOSWMirror(Source).FHeight;
      FMirrorOptions:=TOSWMirror(Source).FMirrorOptions;
      MirrorObject:=TOSWMirror(Source).MirrorObject;
   end;
   inherited Assign(Source);
end;

function TOSWMirror.AxisAlignedDimensionsUnscaled: TVector;
begin
   Result:=VectorMake(0.5*Abs(FWidth),
                      0.5*Abs(FHeight), 0, 0);
end;

procedure TOSWMirror.SetMirrorOptions(Value: TMirrorOptions);
begin
  if FMirrorOptions <> Value then
    FMirrorOptions := Value;
end;

constructor TOSWTeapot.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FGrid := 5;
end;

procedure TOSWTeapot.BuildList(var rci : TRenderContextInfo);

const
   PatchData : array[0..9, 0..15] of Integer =
      ((102, 103, 104, 105,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14, 15), // rim
       ( 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27), // body
       ( 24, 25, 26, 27, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40), // body
       ( 96, 96, 96, 96, 97, 98, 99, 100, 101, 101, 101, 101,  0,  1,  2,  3), // lid
       (  0,  1,  2,  3, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117), // lid
       (118, 118, 118, 118, 124, 122, 119, 121, 123, 126, 125, 120, 40, 39, 38, 37), // bottom
       ( 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56), // handle
       ( 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 28, 65, 66, 67), // handle
       ( 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83), // spout
       ( 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95));// spout

   CPData : array[0..126, 0..2] of Single =
      ((0.2, 0, 2.7), (0.2, -0.112, 2.7), (0.112, -0.2, 2.7), (0, -0.2, 2.7), (1.3375, 0, 2.53125),
       (1.3375, -0.749, 2.53125), (0.749, -1.3375, 2.53125), (0, -1.3375, 2.53125),
       (1.4375, 0, 2.53125), (1.4375, -0.805, 2.53125), (0.805, -1.4375, 2.53125),
       (0, -1.4375, 2.53125), (1.5, 0, 2.4), (1.5, -0.84, 2.4), (0.84, -1.5, 2.4), (0, -1.5, 2.4),
       (1.75, 0, 1.875), (1.75, -0.98, 1.875), (0.98, -1.75, 1.875), (0, -1.75, 1.875), (2, 0, 1.35),
       (2, -1.12, 1.35), (1.12, -2, 1.35), (0, -2, 1.35), (2, 0, 0.9), (2, -1.12, 0.9), (1.12, -2, 0.9),
       (0, -2, 0.9), (-2, 0, 0.9), (2, 0, 0.45), (2, -1.12, 0.45), (1.12, -2, 0.45), (0, -2, 0.45),
       (1.5, 0, 0.225), (1.5, -0.84, 0.225), (0.84, -1.5, 0.225), (0, -1.5, 0.225), (1.5, 0, 0.15),
       (1.5, -0.84, 0.15), (0.84, -1.5, 0.15), (0, -1.5, 0.15), (-1.6, 0, 2.025), (-1.6, -0.3, 2.025),
       (-1.5, -0.3, 2.25), (-1.5, 0, 2.25), (-2.3, 0, 2.025), (-2.3, -0.3, 2.025), (-2.5, -0.3, 2.25),
       (-2.5, 0, 2.25), (-2.7, 0, 2.025), (-2.7, -0.3, 2.025), (-3, -0.3, 2.25), (-3, 0, 2.25),
       (-2.7, 0, 1.8), (-2.7, -0.3, 1.8), (-3, -0.3, 1.8), (-3, 0, 1.8), (-2.7, 0, 1.575),
       (-2.7, -0.3, 1.575), (-3, -0.3, 1.35), (-3, 0, 1.35), (-2.5, 0, 1.125), (-2.5, -0.3, 1.125),
       (-2.65, -0.3, 0.9375), (-2.65, 0, 0.9375), (-2, -0.3, 0.9), (-1.9, -0.3, 0.6), (-1.9, 0, 0.6),
       (1.7, 0, 1.425), (1.7, -0.66, 1.425), (1.7, -0.66, 0.6), (1.7, 0, 0.6), (2.6, 0, 1.425),
       (2.6, -0.66, 1.425), (3.1, -0.66, 0.825), (3.1, 0, 0.825), (2.3, 0, 2.1), (2.3, -0.25, 2.1),
       (2.4, -0.25, 2.025), (2.4, 0, 2.025), (2.7, 0, 2.4), (2.7, -0.25, 2.4), (3.3, -0.25, 2.4),
       (3.3, 0, 2.4), (2.8, 0, 2.475), (2.8, -0.25, 2.475), (3.525, -0.25, 2.49375),
       (3.525, 0, 2.49375), (2.9, 0, 2.475), (2.9, -0.15, 2.475), (3.45, -0.15, 2.5125),
       (3.45, 0, 2.5125), (2.8, 0, 2.4), (2.8, -0.15, 2.4), (3.2, 0.15, 2.4), (3.2, 0, 2.4),
       (0, 0, 3.15), (0.8, 0, 3.15), (0.8, -0.45, 3.15), (0.45, -0.8, 3.15), (0, -0.8, 3.15),
       (0, 0, 2.85), (1.4, 0, 2.4), (1.4, -0.784, 2.4), (0.784, -1.4, 2.4), (0, -1.4, 2.4),
       (0.4, 0, 2.55), (0.4, -0.224, 2.55), (0.224, -0.4, 2.55), (0, -0.4, 2.55), (1.3, 0, 2.55),
       (1.3, -0.728, 2.55), (0.728, -1.3, 2.55), (0, -1.3, 2.55), (1.3, 0, 2.4), (1.3, -0.728, 2.4),
       (0.728, -1.3, 2.4), (0, -1.3, 2.4), (0, 0, 0), (1.425, -0.798, 0), (1.5, 0, 0.075), (1.425, 0, 0),
       (0.798, -1.425, 0), (0, -1.5, 0.075), (0, -1.425, 0), (1.5, -0.84, 0.075), (0.84, -1.5, 0.075));

   Tex : array [0..1, 0..1, 0..1] of Single =
      (((0, 0), (1, 0)), ((0, 1), (1, 1)));

var
   P, Q, R, S : array [0..3, 0..3, 0..2] of Single;
   I, J, K, L, GRD : Integer;

begin
   if FGrid < 2 then FGrid:=2;
   GRD:=FGrid;
   glPushMatrix;
   glTranslatef(0, -0.25, 0);
   glRotatef(-90, 1, 0, 0);
   glScalef(0.15, 0.15, 0.15);
   rci.States.InvertGLFrontFace;
   rci.States.Enable(stAutoNormal);
   glEnable(GL_MAP2_VERTEX_3);
   glEnable(GL_MAP2_TEXTURE_COORD_2);
   for I:=0 to 9 do begin
      for J:=0 to 3 do begin
         for K:=0 to 3 do begin
            for L:=0 to 2 do begin
               P[J, K, L]:=CPData[PatchData[I, J*4+K], L];
               Q[J, K, L]:=CPData[PatchData[I, J*4+(3-K)], L];
               if L = 1 then Q[J, K, L]:=-Q[J, K, L];
               if I < 6 then begin
                  R[J, K, L]:=CPData[PatchData[I, J*4+(3-K)], L];
                  if L = 0 then R[J, K, L]:=-R[J, K, L];
                  S[J, K, L]:=CPData[PatchData[I, J*4+K], L];
                  if L < 2 then S[J, K, L]:=-S[J, K, L];
               end;
            end;
         end;
      end;
      glMapGrid2f(GRD, 0, 1, GRD, 0, 1);
      glMap2f(GL_MAP2_TEXTURE_COORD_2, 0, 1, 2, 2, 0, 1, 4, 2, @Tex[0, 0, 0]);
      glMap2f(GL_MAP2_VERTEX_3, 0, 1, 3, 4, 0, 1, 12, 4, @P[0, 0, 0]);
      glEvalMesh2(GL_FILL, 0, GRD, 0, GRD);
      glMap2f(GL_MAP2_VERTEX_3, 0, 1, 3, 4, 0, 1, 12, 4, @Q[0, 0, 0]);
      glEvalMesh2(GL_FILL, 0, GRD, 0, GRD);
      if I < 6 then begin
         glMap2f(GL_MAP2_VERTEX_3, 0, 1, 3, 4, 0, 1, 12, 4, @R[0, 0, 0]);
         glEvalMesh2(GL_FILL, 0, GRD, 0, GRD);
         glMap2f(GL_MAP2_VERTEX_3, 0, 1, 3, 4, 0, 1, 12, 4, @S[0, 0, 0]);
         glEvalMesh2(GL_FILL, 0, GRD, 0, GRD);
      end;
   end;
   rci.States.Disable(stAutoNormal);
   glDisable(GL_MAP2_VERTEX_3);
   glDisable(GL_MAP2_TEXTURE_COORD_2);
   rci.States.InvertGLFrontFace;
   glPopMatrix;
end;

procedure TOSWDodecahedron.BuildList(var RCI: TRenderContextInfo);
begin
  DodecahedronBuildList;
end;

initialization
end.
