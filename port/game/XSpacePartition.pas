unit XSpacePartition;

{$I oc3.inc}

{ The space partition of the game's scene: a grid of sectors (TXSpaceSector) over the map, one TXSpaceChild per
  scene child that records the sectors it overlaps, contact tracking between children, area queries, culling and
  the pooled render passes. Ported from the recovered bodies of the native unit (VMTs 0x81ECA4 TXSpaceChild,
  0x81ED00 TXSpaceSector, 0x81EE2C TXSpacePartition) and the disassembly of the game binary. Field order of the
  three classes is the native one.

  Calls into units that have no port in port/ yet go through the boundary routines at the top of the
  implementation, each marked "PORT: boundary <Unit> <VA>" (see XSpacePartition.needs.json). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWMisc, OSWScene,
  OSWTexture, XShaderLOD;

type
  TXSpacePartition = class;
  TXSpaceSector = class;
  TXSpaceChild = class;

  { 2D rectangle in the partition plane (Left/Top/Right/Bottom), the layout of TXSpaceSector's cached rectangles }
  TXSpaceRect = record
    Left, Top, Right, Bottom: Single;
  end;

  { axis aligned box (min corner, max corner), 24 bytes as streamed by TXSpaceChild.SaveToStream }
  TXSpaceAABB = record
    Min, Max: TAffineVector;
  end;

  TXSpaceSphere = record
    Center: TAffineVector;
    Radius: Single;
  end;

  { the eight homogeneous corners of a box }
  TXSpaceCube = array[0..7] of TVector;

  { four affine points (view/ground quadrilateral) }
  TXSpaceQuad = array[0..3] of TAffineVector;

  TXSpaceChangeEvent = procedure(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer) of object;
  TDirectRenderEvent = procedure(Sender: TObject; var rci: TRenderContextInfo) of object;
  TXSpaceDestroyEvent = procedure(Sender: TObject) of object;

  { contact tests, indexed [mode of A][mode of B] (mode 0 box, 1 sphere) }
  TXSpaceContactTest = function(A, B: TXSpaceChild): Boolean;
  TXSpaceContactMarginTest = function(A, B: TXSpaceChild; Margin: Single): Boolean;

  TXSpaceChild = class(TObject)
  public { private in the native class; the script API (XDScriptGameObject) reads these fields }
    FPartition: TXSpacePartition;                { 04 }
    FSectors: TPersistentObjectList;             { 08 }
    FSceneObject: TOSWBaseSceneObject;           { 0C }
    FRenderStamp: Integer;                       { 10 partition render stamp of the last pass }
    FField0976: Integer;                         { 14 partition progress stamp of the last progress }
  public { XAIRegion reads the cell rectangle }
    FField0154: Integer;                         { 18 cell rectangle left }
    FField0155: Integer;                         { 1C top }
    FField0152: Integer;                         { 20 right }
    FField0153: Integer;                         { 24 bottom }
  public
    FField0162: Boolean;                         { 28 enabled (contact tracking) }
    FContacts: TPersistentObjectList;            { 2C }
    FBoundingMode: Byte;                         { 30 0 box, 1 sphere }
    FBoundingData: Byte;                         { 31 0 from the object, 1 own box/radius }
    FBoundingSpace: Byte;                        { 32 0 plane, 1 space }
    FBoundsMin: TAffineVector;                   { 34 }
    FBoundsMax: TAffineVector;                   { 40 }
    FRadius: Single;                             { 4C }
    FField0167: Single;                          { 50 contact margin }
    FField0528: TObject;                         { 54 TXRenderPoolItem (near band) }
    FField0286: TObject;                         { 58 TXRenderPoolItem (far band) }
    FField0691: TXRenderShaderLODList;           { 5C }
    FField1002: Single;                          { 60 squared camera distance of the last pass }
    FEventAlignPad: Integer;                     { 64 layout-only: alignment pad before FOnDestroy }
    FOnDestroy: TXSpaceDestroyEvent;             { 68 (method pointer, the native Unknown68/6C pair) }
    FField0168: TObject;                         { 70 TXCollisionInertia }
    FField0170: Integer;                         { 74 partition contact stamp }
    FPriority: Integer;                          { 78 }
    FFlags: Byte;                                { 7C bit 0 custom box, 1 camera collision, 2 bypass cull, 3 custom transform }
    function GetBoxAsAABB: TXSpaceAABB;
  public
    constructor Create(APartition: TXSpacePartition; ASceneObject: TOSWBaseSceneObject);
    destructor Destroy; override;
    procedure RenderPass(var rci: TRenderContextInfo);
    procedure RenderPassSimple(var rci: TRenderContextInfo);
    procedure RenderPassNoDistance(var rci: TRenderContextInfo);
    procedure RenderPassActor(var rci: TRenderContextInfo);
    procedure DoProgress(const progressTime: TProgressTimes);
    function BarycenterSqrDistanceTo(const pt: TVector): Single;
    function OriginalBounds: TXSpaceAABB;
    function OriginalWorldBounds: TXSpaceAABB;
    function OriginalSphere: TXSpaceSphere;
    function OriginalRadius: Single;
    function OriginalRectangle: TXSpaceRect;
    function Bounds: TXSpaceAABB;
    function Cube: TXSpaceCube;
    function AxisPositionX: Single;
    function AxisPositionY: Single;
    procedure RemoveSector(Sector: TXSpaceSector; Notify: Boolean);
    procedure Invalidate(Notify: Boolean);
    procedure RemoveContact(Value: TXSpaceChild);
    procedure ClearContacts;
    function ContactCount: Integer;
    function Contact(Index: Integer): TXSpaceChild;
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToStream(Stream: TStream);
    procedure SetEnabled(Value: Boolean);
    procedure SetEnabledNoContacts(Value: Boolean);
    procedure SetBoundingMode(Value: Byte);
    procedure SetBoundingData(Value: Byte);
    procedure SetBoundingSpace(Value: Byte);
    procedure SetBox(const Value: TXSpaceAABB);
    procedure SetRadius(Value: Single);
    procedure SetCustomBox(Value: Boolean);
    procedure SetCustomBoxAndRefresh(Value: Boolean);
    function CustomBox: Boolean;
    procedure SetCameraCollision(Value: Boolean);
    function CameraCollision: Boolean;
    procedure SetBypassCull(Value: Boolean);
    function BypassCull: Boolean;
    procedure SetCustomTransform(Value: Boolean);
    function CustomTransform: Boolean;
    procedure UpdateContacts;
    procedure UpdateSectors;
    procedure SceneObjectChanged(Sender: TObject);
    property Partition: TXSpacePartition read FPartition;
    property SceneObject: TOSWBaseSceneObject read FSceneObject;
    property Sectors: TPersistentObjectList read FSectors;
    property Contacts: TPersistentObjectList read FContacts;
    property Enabled: Boolean read FField0162 write SetEnabled;
    property BoundingMode: Byte read FBoundingMode write SetBoundingMode;
    property BoundingData: Byte read FBoundingData write SetBoundingData;
    property BoundingSpace: Byte read FBoundingSpace write SetBoundingSpace;
    property Radius: Single read FRadius write SetRadius;
    property ContactMargin: Single read FField0167 write FField0167;
    property NearPoolItem: TObject read FField0528 write FField0528;
    property FarPoolItem: TObject read FField0286 write FField0286;
    property ShaderLODList: TXRenderShaderLODList read FField0691 write FField0691;
    property Distance: Single read FField1002 write FField1002;
    property OnDestroy: TXSpaceDestroyEvent read FOnDestroy write FOnDestroy;
    property CollisionObject: TObject read FField0168 write FField0168;
    property Priority: Integer read FPriority write FPriority;
  end;

  TXSpaceSector = class(TPersistentObjectList)
  private
    FPartition: TXSpacePartition;                { 1C }
    FX: Integer;                                 { 20 }
    FY: Integer;                                 { 24 }
    FFullyVisible: Boolean;                      { 28 }
    FVisible: Boolean;                           { 29 }
    FEnabledCount: Integer;                      { 2C }
    FWeight: Integer;                            { 30 }
    FRenderStamp: Integer;                       { 34 }
    FCenterX: Single;                            { 38 }
    FCenterY: Single;                            { 3C }
    FRect: TXSpaceRect;                          { 40 }
    FBorderRect: TXSpaceRect;                    { 50 }
  public
    constructor Create(APartition: TXSpacePartition); reintroduce;
    destructor Destroy; override;
    function CenterX: Single;
    function CenterY: Single;
    function RegularRect: TXSpaceRect;
    function BorderRect: TXSpaceRect;
    function Left: Single;
    function Right: Single;
    function Top: Single;
    function Bottom: Single;
    procedure SetWeight(Value: Integer);
    procedure RemoveChild(Child: TXSpaceChild; Notify: Boolean);
    function Child(Index: Integer): TXSpaceChild;
    procedure ClearChildren(Notify: Boolean);
    procedure CollectChildren(AList: TPersistentObjectList);
    procedure CollectObjects(AList: TPersistentObjectList; EnabledOnly: Boolean; GameObjectsOnly: Boolean;
      Player: Pointer);
    procedure CollectGroups(AList: TPersistentObjectList; Player: TObject);
    procedure CollectDistancesBorder(var rci: TRenderContextInfo);
    procedure CollectDistances(var rci: TRenderContextInfo);
    procedure CollectDistancesOthers(var rci: TRenderContextInfo);
    procedure RenderChildren(var rci: TRenderContextInfo);
    procedure RenderChildrenSimple(var rci: TRenderContextInfo);
    procedure RenderChildrenNoDistance(var rci: TRenderContextInfo);
    procedure RenderActors(var rci: TRenderContextInfo);
    procedure RenderOthers(var rci: TRenderContextInfo);
    procedure DoProgress(const progressTime: TProgressTimes);
    property Partition: TXSpacePartition read FPartition;
    property X: Integer read FX;
    property Y: Integer read FY;
    property FullyVisible: Boolean read FFullyVisible;
    property Visible: Boolean read FVisible;
    property EnabledCount: Integer read FEnabledCount;
    property Weight: Integer read FWeight write SetWeight;
  end;

  TXSpaceSectorArray = array of TXSpaceSector;
  TXSpaceSectorGrid = array of TXSpaceSectorArray;

  TXSpacePartition = class(TOSWBaseSceneObject)
  public { private in the native class; read by XDScriptGameObject }
    FProjector: TObject;                         { A0 (passed to XProject 0x716420) }
    FCountX: Integer;                            { A4 }
    FCountY: Integer;                            { A8 }
    FWidth: Single;                              { AC }
    FHeight: Single;                             { B0 }
    FSectorWidth: Single;                        { B4 }
    FSectorHeight: Single;                       { B8 }
    FSectors: TXSpaceSectorGrid;                 { BC }
    FSpaceChildren: TPersistentObjectList;       { C0 }
    FOutside: TPersistentObjectList;             { C4 }
    FVisibleLeft: Integer;                       { C8 }
    FVisibleTop: Integer;                        { CC }
    FVisibleRight: Integer;                      { D0 }
    FVisibleBottom: Integer;                     { D4 }
    FRangeLeft: Integer;                         { D8 }
    FRangeTop: Integer;                          { DC }
    FRangeRight: Integer;                        { E0 }
    FRangeBottom: Integer;                       { E4 }
  public { f2: read/written directly by XMiniMap (native field access) }
    FViewQuad: TXSpaceQuad;                      { E8 }
  public { private in the native class; read by XDScriptGameObject }
    FGroundQuad: TXSpaceQuad;                    { 118 }
    FProgressMode: Byte;                         { 148 }
    FSectorCulling: Byte;                        { 149 }
    FShowGrid: Byte;                             { 14A }
    FBaseColumnAxis: Byte;                       { 14B }
    FBaseRowAxis: Byte;                          { 14C }
    FColumnAxis: Byte;                           { 14D }
    FRowAxis: Byte;                              { 14E }
    FRenderStamp: Integer;                       { 150 }
    FProgressStamp: Integer;                     { 154 }
    FDepthSorted: TPersistentObjectList;         { 158 }
    FSingles: TSingleList;                       { 15C }
    FInProgress: Boolean;                        { 160 }
    FUnknownEvent168: TDirectRenderEvent;        { 168 }
    FUnknownEvent170: TDirectRenderEvent;        { 170 }
    FOnRender: TDirectRenderEvent;               { 178 }
    FUnknownEvent180: TDirectRenderEvent;        { 180 }
    FOnChange: TXSpaceChangeEvent;               { 188 }
    FGameObjects: TPersistentObjectList;         { 190 }
  public { f2: read by XPlayer }
    FAddedCount: Integer;                        { 194 }
  public { private in the native class; read by XDScriptGameObject }
    FFreeSlot: Integer;                          { 198 }
    FReuseFreeSlot: Boolean;                     { 19C }
    FSortedPool: TObject;                        { 1A0 TXRenderPoolCollection }
    FFinalPool: TObject;                         { 1A4 TXRenderPoolCollection }
    FSortedShaderPool: TObject;                  { 1A8 TXRenderShaderLODPoolCollection }
    FUnsortedPool: TObject;                      { 1AC TXRenderPoolCollection }
    FActorLODPool: TObject;                      { 1B0 TXRenderShaderLODPoolCollection }
    FSortItems: TPersistentObjectList;           { 1B4 }
    FIntegers: TIntegerList;                     { 1B8 }
    FContactStamp: Integer;                      { 1BC }
    FReflectionSectors: TPersistentObjectList;   { 1C0 }
    FOrder100Item: TObject;                      { 1C4 TXRenderPoolItem }
    FOrder200Item: TObject;                      { 1C8 TXRenderPoolItem }
    FOrder300Item: TObject;                      { 1CC TXRenderPoolItem }
    FOrder300Group: TObject;                     { 1D0 TXShaderPoolItem of FOrder300Item }
    FMaxHeight: Single;                          { 1D4 }
    FQueryResult: TPersistentObjectList;         { 1D8 }
    FFreeQueue: TPersistentObjectList;           { 1DC }
  public
    procedure CullSectors(var rci: TRenderContextInfo);                        { 825714, XHorizonRender calls it }
    function Sub_00828528(AUID: Integer): TObject;                             { 828528 game object by unique id }
  public { f4: pool callbacks read by XDecal, XWaterField (was protected) }
    procedure RenderSortedPools(var rci: TRenderContextInfo);
    procedure RenderShaderPools(var rci: TRenderContextInfo; UseShader: Boolean);
    procedure RenderActorLODPools(var rci: TRenderContextInfo; UseShader: Byte);
    procedure RenderUnsortedPools(var rci: TRenderContextInfo);
    procedure RenderFinalPools(var rci: TRenderContextInfo);
    procedure RenderOrder300Item(var rci: TRenderContextInfo; Group: TObject; Item: TObject; UseShader: Boolean);
    procedure RenderPoolItem(var rci: TRenderContextInfo; Item: TObject);
    procedure RenderDepthSorted(var rci: TRenderContextInfo; UseShader: Boolean);
    procedure RenderOutsideSimple(var rci: TRenderContextInfo);
    procedure RenderOutside(var rci: TRenderContextInfo);
    procedure RenderOutsideNoDistance(var rci: TRenderContextInfo);
    { render pool callbacks (TXRenderPoolItem.OnRender) }
    procedure PoolRenderImposters(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderMaterialObjects(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderObjects(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderWater(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderClampedObjects(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderLODActors(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderBatches(var rci: TRenderContextInfo; Item: TObject);
    procedure PoolRenderLODActorsByDistance(var rci: TRenderContextInfo; Item: TObject);
    procedure CollectOutsideDistances(var rci: TRenderContextInfo);
    procedure RenderReflection(var rci: TRenderContextInfo);
    procedure UpdateWaterReflection(var rci: TRenderContextInfo);
    procedure DrawGrid(var rci: TRenderContextInfo);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { overrides of virtual methods introduced by the ancestors, named Sub_<VA of the introducing body> }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;               { +30 DoProgress }
    function Sub_004C99EC: Boolean; override;                                            { +48 Blended }
    function Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override;  { +6C AddNewChild }
    function Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override;  { +70 AddNewChildFirst }
    procedure Sub_004C9E8C(AChild: TOSWBaseSceneObject); override;                      { +74 AddChild }
    procedure Sub_004C9A64; override;                                                    { +78 DeleteChildren }
    procedure Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject); override;     { +7C Insert }
    procedure Sub_004CBC20(AChild: TOSWBaseSceneObject; keepChildren: Boolean); override; { +80 Remove }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                     { +90 BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { +98 DoRender }
    procedure Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); override; { +9C }
    procedure Reset;

    procedure Clear;
    procedure BuildSectors;
    procedure SetDimensions(AWidth, AHeight, ASectorWidth, ASectorHeight: Single);
    procedure SortByDistance(AList: TPersistentObjectList; const Origin: TAffineVector);
    procedure RayCastObjects(AList: TPersistentObjectList; const RayStart, RayStop: TAffineVector);
    procedure RayCastSpheres(AList: TPersistentObjectList; const RayStart, RayStop: TAffineVector);
    function GetWidth: Single;
    function GetHeight: Single;
    function GetSectorWidth: Single;
    function GetSectorHeight: Single;
    procedure SetSectorCulling(Value: Byte);
    procedure SetReuseFreeSlot(Value: Boolean);
    function CellX(Value: Single): Integer;
    function CellY(Value: Single): Integer;
    function ColumnCenter(Col: Integer): Single;
    function RowCenter(Row: Integer): Single;
    procedure GetBounds(var MinX, MinY, MaxX, MaxY: Single);
    function ValidX(Col: Integer): Boolean;
    function ValidY(Row: Integer): Boolean;
    function SectorAt(X, Y: Single): TXSpaceSector;
    function Sector(Col, Row: Integer): TXSpaceSector;
    procedure CreateSpaceChildren;
    procedure RefreshSpaceChildren;
    function AddSpaceChild(AObject: TOSWBaseSceneObject): TXSpaceChild;
    procedure FreeSpaceChildren;
    function InsertSpaceChild(AIndex: Integer; AObject: TOSWBaseSceneObject): TXSpaceChild;
    procedure RemoveSpaceChild(AObject: TOSWBaseSceneObject);
    procedure QueryDecalsRect(AList: TPersistentObjectList; X1, Y1, X2, Y2: Single);
    procedure QueryDecalsCircle(AList: TPersistentObjectList; X, Y, ARadius: Single);
    procedure QueryDecalsAt(AList: TPersistentObjectList; X, Y: Single);
    procedure QueryActors(AList: TPersistentObjectList; EnabledOnly: Boolean; X, Y, ARadius: Single;
      VisibleOnly: Boolean; AOwner: TObject; TypeIndex: Integer; RelationPlayer: TObject;
      RequireEnemy, RequireFriend, RequireNeutral, ExcludeEnemy, ExcludeFriend, ExcludeNeutral: Boolean);
    procedure FilterDecalsAt(AList: TPersistentObjectList; X, Y, Padding: Single);
    procedure QueryObjects(AList: TPersistentObjectList; EnabledOnly: Boolean; X, Y, ARadius: Single;
      GameObjectsOnly: Boolean; Player: Pointer);
    procedure QueryGroupsRect(AList: TPersistentObjectList; Player: TObject; X1, Y1, X2, Y2: Single);
    function CubeIntersectsScreenRect(ALeft, ATop, ARight, ABottom: Integer; const ACube: TXSpaceCube;
      Precise: Boolean): Boolean;
    procedure QueryScreenRect(X1, Y1, X2, Y2: Integer; AList: TPersistentObjectList; Player: Integer);
    procedure QueryActorsQuad(const Quad: TXSpaceQuad; AList: TPersistentObjectList; AOwner: TObject);
    procedure QueryGroupsQuad(const Quad: TXSpaceQuad; AList: TPersistentObjectList; AOwner: TObject);
    function HasObjectNear(Player: Pointer; const TypeName: string; X, Y, ARadius: Single): Boolean;
    function HasDecalNear(const MaterialName: string; X, Y, ARadius: Single): Boolean;
    procedure UpdateMaxHeight;
    procedure UpdateMaxHeightProc;
    procedure ResetAdded;
    procedure BeginContact(AObject, AOther: TOSWBaseSceneObject);
    procedure EndContact(AObject, AOther: TOSWBaseSceneObject);
    function IndexOfGameObject(AObject: TObject): Integer;
    function GameObject(Slot: Integer): TObject;
    function RegisterGameObject(AObject: TObject): Integer;
    procedure ClearGameObjects;
    procedure MoveGameObject(AObject: TObject; Slot: Integer);
    procedure QueueFree(AObject: TObject);
    procedure ClearFreeQueue;

    property CountX: Integer read FCountX;
    property CountY: Integer read FCountY;
    property Sectors: TXSpaceSectorGrid read FSectors;
    property SpaceChildren: TPersistentObjectList read FSpaceChildren;
    property Outside: TPersistentObjectList read FOutside;
    property ColumnAxis: Byte read FColumnAxis;
    property RowAxis: Byte read FRowAxis;
    property RenderStamp: Integer read FRenderStamp;
    property ProgressStamp: Integer read FProgressStamp;
    property ContactStamp: Integer read FContactStamp;
    property DepthSorted: TPersistentObjectList read FDepthSorted;
    property Singles: TSingleList read FSingles;
    property SectorCulling: Byte read FSectorCulling write SetSectorCulling;
    property ReuseFreeSlot: Boolean read FReuseFreeSlot write SetReuseFreeSlot;
    { s7: read by the script API (XDScriptMap) }
    property ScriptGameObjects: TPersistentObjectList read FGameObjects;
    property ScriptFreeSlot: Integer read FFreeSlot;
    property ViewQuad: TXSpaceQuad read FViewQuad write FViewQuad;
    property GroundQuad: TXSpaceQuad read FGroundQuad write FGroundQuad;
    property Projector: TObject read FProjector write FProjector;
    property SortedPool: TObject read FSortedPool;
    property FinalPool: TObject read FFinalPool;
    property SortedShaderPool: TObject read FSortedShaderPool;
    property UnsortedPool: TObject read FUnsortedPool;
    property ActorLODPool: TObject read FActorLODPool;
    property MaxHeight: Single read FMaxHeight;
    property OnRender: TDirectRenderEvent read FOnRender write FOnRender;
    property OnChange: TXSpaceChangeEvent read FOnChange write FOnChange;
    property ProgressMode: Byte read FProgressMode write FProgressMode;
    property ShowGrid: Byte read FShowGrid write FShowGrid;
  end;

var
  { render statistics of the pooled passes (native globals 0x8FA6F4..0x8FA710) }
  vXSPImposterObjects: Integer = 0;   { 8FA6F4 }
  vXSPImposterBatches: Integer = 0;   { 8FA6F8 }
  vXSPPoolBatches: Integer = 0;       { 8FA6FC }
  vXSPPoolCount: Integer = 0;         { 8FA700 }
  vXSPCounter704: Integer = 0;        { 8FA704 (read by other units' render statistics) }
  vXSPShaderBatches: Integer = 0;     { 8FA708 }
  vXSPShaderItems: Integer = 0;       { 8FA70C }
  vXSPObjects: Integer = 0;           { 8FA710 }
  vXSPWaterReflectionCount: Integer = 0; { stands for the native global 0x8FAB8C (read through pointer 0x8FCBE4) }

{ OSWGeometryBB.BBIntersectsRay 0x4C5798 (exported for XDScriptGameObject) }
function Sub_004C5798(const BB: THmgBoundingBox; const Origin, Target: TAffineVector): Boolean;

{ the world (TXRenderTree) of a partition and its terrain border settings, the water manager of its terrain
  (exported for the unit tests) }
function WorldBorderEnabled(World: TObject): Boolean;
function WorldBorderExtend(World: TObject): Boolean;
function WorldBorderMargin(World: TObject): Single;
function WaterManager(Partition: TXSpacePartition): TObject;

{ the contact test of two kinds of shape (0 rectangle or box, 1 circle or sphere). ATable: 0 begin/plane, 1 begin/space,
  2 keep/plane, 3 keep/space (0x8FA6B4, 0x8FA6C4, 0x8FA6D4, 0x8FA6E4); for the tests }
function SpaceContactTest(ATable, KindA, KindB: Integer): Pointer;

implementation

uses
  OC3SyncGuard, D7Compare, D7Math, XMath, OSWOpenGL, OSWState, XGameObject, XPlayer, XRace, XDecal, XShadowMap,
  XLightShader,
  XViewFrustum, XWaterShader, XWater, XRenderPool,
  XCollisionInertia, XProject, XLODActor, XMeshObjectsLibrary, XRenderer, XHorizonRender, XTerrainBorders, XTerrain,
  OSWImposter, XBaseActor;

{ ---------------------------------------------------------------------------------------------------------------
  Local geometry helpers: Pascal versions of the OSWGeometry routines (native _Unit87) and OSWGeometryBB routines
  this unit calls, until those units export them. Same arithmetic as the native x87 code. }

const
  cXVector: TAffineVector = (1, 0, 0);            { OSWGeometry XVector 8F4A68 }
  cBigSentinel = 1048576.0;

function AffineVectorMake(X, Y, Z: Single): TAffineVector;          { 4A2144 }
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z;
end;

procedure SetVectorXYZ(var V: TAffineVector; X, Y, Z: Single);    { 4A2188 }
begin
  V[0] := X; V[1] := Y; V[2] := Z;
end;

procedure SetVector3(var Dest: TAffineVector; const Src: TVector);  { 4A21A0 }
begin
  Dest[0] := Src[0]; Dest[1] := Src[1]; Dest[2] := Src[2];
end;

function AffineVectorFromVector(const Src: TVector): TAffineVector; { 4A215C }
begin
  Result[0] := Src[0]; Result[1] := Src[1]; Result[2] := Src[2];
end;

procedure AddVector3(var V: TAffineVector; const D: TAffineVector);  { 4A23F8 }
begin
  V[0] := V[0] + D[0]; V[1] := V[1] + D[1]; V[2] := V[2] + D[2];
end;

procedure AddVector4(var V: TAffineVector; const D: TVector);        { 4A2414 }
begin
  V[0] := V[0] + D[0]; V[1] := V[1] + D[1]; V[2] := V[2] + D[2];
end;

function VectorSubtract(const A, B: TAffineVector): TAffineVector; { 4A2504 }
begin
  Result[0] := A[0] - B[0]; Result[1] := A[1] - B[1]; Result[2] := A[2] - B[2];
end;

procedure VectorSubtract4(const A, B: TVector; var Dest: TVector);  { 4A257C }
begin
  Dest[0] := A[0] - B[0]; Dest[1] := A[1] - B[1]; Dest[2] := A[2] - B[2]; Dest[3] := A[3] - B[3];
end;

function VectorCrossProduct(const A, B: TAffineVector): TAffineVector; { 4A2A60 }
begin
  Result[0] := A[1] * B[2] - A[2] * B[1];
  Result[1] := A[2] * B[0] - A[0] * B[2];
  Result[2] := A[0] * B[1] - A[1] * B[0];
end;

{ the distances come back as Extended, as in the original: a caller compares or adds them before they are rounded }
function VectorLength(const V: TAffineVector): Extended;            { 4A31FC }
begin
  Result := OSWGeometry.Sub_004A31FC(V);
end;

procedure NormalizeVector(var V: TAffineVector);                   { 4A328C }
begin
  OSWGeometry.Sub_004A328C(V);
end;

function VectorScale(const V: TAffineVector; F: Single): TAffineVector; { 4A368C }
begin
  Result[0] := V[0] * F; Result[1] := V[1] * F; Result[2] := V[2] * F;
end;

function VectorDistance(const A, B: TAffineVector): Extended;       { 4A3910 }
begin
  Result := OSWGeometry.Sub_004A3910(A, B);
end;

{ is A nearer to P than B? The first distance is stored as Single, the second is compared as it stands in the register
  (0x821715 / 0x82173E, 0x821A71 / 0x821A83, 0x821FAC / 0x821FBB) }
function Nearer(const P, A, B: TAffineVector): Boolean;
var
  D: Single;
begin
  D := VectorDistance(P, A);
  Result := VectorDistance(P, B) > D;
end;

{ is A farther from P than B? (0x82198D / 0x82199F, 0x821EDA / 0x821EE9) }
function Farther(const P, A, B: TAffineVector): Boolean;
var
  D: Single;
begin
  D := VectorDistance(P, A);
  Result := VectorDistance(P, B) < D;
end;

function VectorDistance2(const A, B: TVector): Single;              { 4A396C (W ignored) }
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

function VectorDistance2Affine(const A: TVector; const B: TAffineVector): Single;
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

function PlaneEvaluateDistance(const Plane: TVector; const P: TAffineVector): Extended; { 4A582C }
begin
  Result := (Plane[0] * P[0] + Plane[1] * P[1] + Plane[2] * P[2] + Plane[3]) /
    Sqrt(Plane[0] * Plane[0] + Plane[1] * Plane[1] + Plane[2] * Plane[2]);
end;

function PointPlaneDistance(const P, PlanePoint, PlaneNormal: TAffineVector): Extended; { 4A5954 }
begin
  Result := (P[0] - PlanePoint[0]) * PlaneNormal[0] + (P[1] - PlanePoint[1]) * PlaneNormal[1] +
    (P[2] - PlanePoint[2]) * PlaneNormal[2];
end;

function PointSegmentClosestPoint(const P, S0, S1: TAffineVector): TAffineVector; { 4A5A20 }
begin
  Result := OSWGeometry.Sub_004A5A20(P, S0, S1);
end;

function TruncInt(V: Single): Integer;                              { 4A698C (fistp, towards zero: $1F3F) }
begin
  Result := OSWGeometry.Sub_004A698C(V);
end;

{ 4A6A6C: the part towards zero, one more when the rest is negative. Not a ceiling: 2.5 gives 2 }
function CeilInt(V: Single): Integer;
begin
  Result := OSWGeometry.Sub_004A6A6C(V);
end;

function MinFloat(A, B: Single): Single;                            { 4A6B7C }
begin
  if A >= B then Result := B else Result := A;      { NaN: A }
end;

function MaxFloat(A, B: Single): Single;                            { 4A6BEC }
begin
  if A > B then Result := A else Result := B;
end;

function MinInteger(A, B: Integer): Integer;                        { 4A6D10 }
begin
  if B > A then Result := A else Result := B;
end;

function MaxInteger(A, B: Integer): Integer;                        { 4A6D18 }
begin
  if B < A then Result := A else Result := B;
end;

{ Math.SameValue 0x43A2F4; the original passes the epsilon as an Extended constant (1E-5, not Single(1E-5)) }
function SameValueEps(A, B: Single; Epsilon: Extended): Boolean;
begin
  Result := D7SameValue(A, B, Epsilon);
end;

procedure OffsetAABB3(var BB: TXSpaceAABB; const D: TAffineVector); { 4C541C }
begin
  AddVector3(BB.Min, D);
  AddVector3(BB.Max, D);
end;

procedure OffsetAABB4(var BB: TXSpaceAABB; const D: TVector);       { 4C5438 }
begin
  AddVector4(BB.Min, D);
  AddVector4(BB.Max, D);
end;

function IntersectAABBsAbsolute(const A, B: TXSpaceAABB): Boolean;  { 4C5454 }
begin
  Result := not ((A.Min[0] > B.Max[0]) or (A.Min[1] > B.Max[1]) or (A.Min[2] > B.Max[2]) or
    (B.Min[0] > A.Max[0]) or (B.Min[1] > A.Max[1]) or (B.Min[2] > A.Max[2]));
end;

procedure ExchangeAABBYZ(var BB: TXSpaceAABB);                       { 4C5A50 }
var
  Temp: Single;
begin
  Temp := BB.Min[1];
  BB.Min[1] := BB.Min[2];
  BB.Min[2] := Temp;
  Temp := BB.Max[1];
  BB.Max[1] := BB.Max[2];
  BB.Max[2] := Temp;
end;

const
  cBBPlans: array[0..5, 0..3] of Integer =
    ((0, 1, 2, 3), (4, 5, 6, 7), (0, 4, 7, 3), (1, 5, 6, 2), (0, 1, 5, 4), (2, 3, 7, 6));   { 8F4D50 }
  cDirPlan: array[0..5] of Integer = (0, 0, 1, 1, 2, 2);                                   { 8F4DB0 }

procedure SetPlanBB(var BB: TXSpaceCube; NumPlan: Integer; const Value: Double);          { 4C4D90 }
var
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    BB[cBBPlans[NumPlan][I]][cDirPlan[NumPlan]] := Value;
    BB[cBBPlans[NumPlan][I]][3] := 1;
  end;
end;

function AABBToCube(const B: TXSpaceAABB): TXSpaceCube;             { AABBToBB 4C5390 }
begin
  SetPlanBB(Result, 0, B.Max[0]);
  SetPlanBB(Result, 1, B.Min[0]);
  SetPlanBB(Result, 2, B.Max[1]);
  SetPlanBB(Result, 3, B.Min[1]);
  SetPlanBB(Result, 4, B.Max[2]);
  SetPlanBB(Result, 5, B.Min[2]);
end;

procedure TransformCube(var C: TXSpaceCube; const M: TMatrix);      { BBTransform 4C4F10 }
var
  I: Integer;
  V: TVector;
begin
  for I := 0 to 7 do
  begin
    V := C[I];
    C[I][0] := V[0] * M[0][0] + V[1] * M[1][0] + V[2] * M[2][0] + V[3] * M[3][0];
    C[I][1] := V[0] * M[0][1] + V[1] * M[1][1] + V[2] * M[2][1] + V[3] * M[3][1];
    C[I][2] := V[0] * M[0][2] + V[1] * M[1][2] + V[2] * M[2][2] + V[3] * M[3][2];
    C[I][3] := V[0] * M[0][3] + V[1] * M[1][3] + V[2] * M[2][3] + V[3] * M[3][3];
  end;
end;

{ OSWGeometryBB.AABBContainsBSphere 0x4C5608 <> scNoOverlap: BSphereToAABB 0x4C5528, then the overlap part of
  AABBContainsAABB 0x4C557C (strict comparisons) }
function AABBOverlapsSphere(const Main: TXSpaceAABB; const S: TXSpaceSphere): Boolean;
var
  T: TXSpaceAABB;
begin
  T.Min[0] := S.Center[0] - S.Radius; T.Min[1] := S.Center[1] - S.Radius; T.Min[2] := S.Center[2] - S.Radius;
  T.Max[0] := S.Center[0] + S.Radius; T.Max[1] := S.Center[1] + S.Radius; T.Max[2] := S.Center[2] + S.Radius;
  { 4C5586 .. 4C55DB, jae / jb: a NaN overlaps }
  Result := not ((Main.Min[0] >= T.Max[0]) or (Main.Min[1] >= T.Max[1]) or (Main.Min[2] >= T.Max[2]) or
    (T.Min[0] >= Main.Max[0]) or (T.Min[1] >= Main.Max[1]) or (T.Min[2] >= Main.Max[2]));
end;

{ OSWGeometryBB.BSphereContainsAABB 0x4C5628 <> scNoOverlap: the clipped centre (ClipToAABB 0x4C5720) lies closer
  than the radius }
function SphereOverlapsAABB(const Main: TXSpaceSphere; const Test: TXSpaceAABB): Boolean;
var
  C: TAffineVector;
begin
  C := Main.Center;
  { 4C5658, 4C567C, 4C5690, 4C56A4, 4C56B8, 4C56CC, 4C56E0, 4C56F4, 4C573A }
  if NotTrue(C[0] >= Test.Min[0]) then C[0] := Test.Min[0];
  if NotTrue(C[1] >= Test.Min[1]) then C[1] := Test.Min[1];  { 4C5749 }
  if NotTrue(C[2] >= Test.Min[2]) then C[2] := Test.Min[2];  { 4C575A }
  if C[0] > Test.Max[0] then C[0] := Test.Max[0];
  if C[1] > Test.Max[1] then C[1] := Test.Max[1];
  if C[2] > Test.Max[2] then C[2] := Test.Max[2];
  Result := NotTrue(Sqr(C[0] - Main.Center[0]) + Sqr(C[1] - Main.Center[1]) + Sqr(C[2] - Main.Center[2]) >=
    Sqr(Main.Radius));                                                    { 4C5708, jae: a NaN overlaps }
end;

{ OSWGeometry.RayCastTriangleIntersect 0x4A758C without the optional outputs (the W parts are 0) }
function RayCastTriangleIntersect(const RayStart, RayVector, P1, P2, P3: TAffineVector): Boolean;
const
  EPSILON2: Single = 1E-30;
var
  PVec, V1, V2, QVec, TVec: TAffineVector;
  T, U, V, Det, InvDet: Single;
begin
  V1 := VectorSubtract(P2, P1);
  V2 := VectorSubtract(P3, P1);
  PVec := VectorCrossProduct(RayVector, V2);
  Det := V1[0] * PVec[0] + V1[1] * PVec[1] + V1[2] * PVec[2];
  if NotTrue(Det >= EPSILON2) and NotTrue(Det <= -EPSILON2) then  { 4A75DD, 4A75ED }
  begin
    Result := False;
    Exit;
  end;
  InvDet := 1 / Det;
  TVec := VectorSubtract(RayStart, P1);
  U := (TVec[0] * PVec[0] + TVec[1] * PVec[1] + TVec[2] * PVec[2]) * InvDet;
  if NotTrue(U >= 0) or (U > 1) then  { 4A762D }
    Result := False
  else
  begin
    QVec := VectorCrossProduct(TVec, V1);
    V := (RayVector[0] * QVec[0] + RayVector[1] * QVec[1] + RayVector[2] * QVec[2]) * InvDet;
    Result := (V >= 0) and NotTrue(U + V > 1);  { 4A7680 }
    if Result then
    begin
      T := (V2[0] * QVec[0] + V2[1] * QVec[1] + V2[2] * QVec[2]) * InvDet;
      Result := T > 0;
    end;
  end;
end;

{ XMath 0x50FEF4: point inside a rectangle (borders included) }
function PointInRect(const R: TXSpaceRect; X, Y: Single): Boolean;
begin
  Result := (X <= R.Right) and (X >= R.Left) and (Y <= R.Bottom) and (Y >= R.Top);
end;

{ XMath 0x50FF30: rectangles overlap (borders included) }
function RectsIntersect(const A, B: TXSpaceRect): Boolean;
begin
  Result := not ((A.Left > B.Right) or (A.Top > B.Bottom) or (B.Left > A.Right) or (B.Top > A.Bottom));
end;

{ XMath 0x51004C: circles overlap }
function CirclesIntersect(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
begin
  Result := NotTrue(Sqr(X1 - X2) + Sqr(Y1 - Y2) > Sqr(R1 + R2));  { 51007F }
end;

{ XMath 0x50FF64: the circle (X, Y, Radius) meets the rectangle }
function CircleIntersectsRect(const R: TXSpaceRect; X, Y, ARadius: Single): Boolean;
var
  T: TXFloatRect;
begin
  T.Left := R.Left;
  T.Top := R.Top;
  T.Right := R.Right;
  T.Bottom := R.Bottom;
  Result := XMath.Sub_0050FF64(X, Y, ARadius, T);
end;

{ OSWGeometryBB.BBIntersectsRay 0x4C5798 }
function BBIntersectsRay(const BB: TXSpaceCube; const Origin, Target: TAffineVector): Boolean;
var
  Front, Back: array[0..3] of TAffineVector;
  Direction: TAffineVector;
  I: Integer;
begin
  Direction := VectorSubtract(Target, Origin);
  NormalizeVector(Direction);
  for I := 0 to 3 do
  begin
    Front[I] := AffineVectorFromVector(BB[I]);
    Back[I] := AffineVectorFromVector(BB[I + 4]);
  end;
  Result := True;
  if RayCastTriangleIntersect(Origin, Direction, Front[0], Front[1], Front[2]) then Exit;
  if RayCastTriangleIntersect(Origin, Direction, Front[0], Front[2], Front[3]) then Exit;
  if RayCastTriangleIntersect(Origin, Direction, Back[0], Back[1], Back[2]) then Exit;
  if RayCastTriangleIntersect(Origin, Direction, Back[0], Back[2], Back[3]) then Exit;
  for I := 0 to 3 do
  begin
    if RayCastTriangleIntersect(Origin, Direction, Front[I], Front[(I + 1) mod 4], Back[I]) then Exit;
    if RayCastTriangleIntersect(Origin, Direction, Back[I], Back[(I + 1) mod 4], Front[(I + 1) mod 4]) then Exit;
  end;
  Result := False;
end;

{ ---------------------------------------------------------------------------------------------------------------
  PORT: boundary routines into units that have no port in port/ yet. }

{ OSWState: the render state cache rci.GLStates (TOSWStateCache, VMT 0x88ED88); state numbers are TGLState ordinals }
procedure StateEnable(States: TObject; State: Integer);
begin
  TOSWStateCache(States).Sub_0088EF90(TGLState(State));
end;

procedure StateDisable(States: TObject; State: Integer);
begin
  TOSWStateCache(States).Sub_0088EFE8(TGLState(State));
end;

procedure StateSet(States: TObject; State: Integer; Value: Boolean);
begin
  TOSWStateCache(States).Sub_0088F0E0(TGLState(State), Value);
end;

procedure StateResetTexture(States: TObject; Value: Integer);
begin
  TOSWStateCache(States).Sub_0088F148(Value);
end;

procedure StateApplyShader(States: TObject; Shader: TObject; var rci: TRenderContextInfo; Sender: TObject);
begin
  TOSWStateCache(States).Sub_0088F1B8(TOSWUpdateAbleComponent(Shader), rci, Sender);
end;

procedure StateUnApplyShader(States: TObject; Shader: TObject; var rci: TRenderContextInfo);
begin
  TOSWStateCache(States).Sub_0088F244(TOSWUpdateAbleComponent(Shader), rci);
end;

procedure StateResetBlending(States: TObject);
begin
  TOSWStateCache(States).Sub_0088F7BC;
end;

procedure StateSetActiveTexture(States: TObject; Value: Byte);       { 0x88FAF8: depth write mask }
begin
  TOSWStateCache(States).Sub_0088FAF8(Boolean(Value));
end;

procedure StateSetAlphaFunction(States: TObject; Func: Byte; Ref: Single);
begin
  TOSWStateCache(States).Sub_0088FB34(Func, Ref);
end;

procedure StateSetBlendFunc(States: TObject; Src, Dst: Integer);
begin
  TOSWStateCache(States).Sub_0088FC8C(Src, Dst);
end;

function StateEnabled(States: TObject; State: Integer): Boolean;     { state set +8C }
begin
  Result := TGLState(State) in TOSWStateCache(States).States;
end;

procedure StateGetBlendFunc(States: TObject; var Src, Dst: Integer); { +150 / +154 }
begin
  Src := TOSWStateCache(States).ColorMaterialFace;
  Dst := TOSWStateCache(States).ColorMaterialMode;
end;

procedure StateGetAlphaFunction(States: TObject; var Func: Byte; var Ref: Single); { +128 / +12C }
begin
  Func := Byte(TOSWStateCache(States).AlphaFunc);
  Ref := TOSWStateCache(States).AlphaRef;
end;

function StateRenderMode(States: TObject): Integer;                  { +110 }
begin
  Result := TOSWStateCache(States).Prop110;
end;

function StateShaderFlags(States: TObject): Integer;                 { +108 (bit 2: shader bindings) }
var
  T: TOSWSpecialTags;
begin
  T := TOSWStateCache(States).SpecialTags;
  Result := PByte(@T)^;
end;

function StateActiveTexture(States: TObject): Byte;                  { +114: depth write mask }
begin
  Result := Byte(TOSWStateCache(States).DepthWriteMask);
end;

{ XCollisionInertia: the collision object of a child }
procedure CollisionAddContact(Collision: TObject; Other: TOSWBaseSceneObject);
begin
  TXCollisionInertia(Collision).Sub_0082C86C(Other);
end;

function CollisionPending(Collision: TObject): Boolean;
begin
  Result := TXCollisionInertia(Collision).Prop8D;                    { +8D }
end;

procedure CollisionFlush(Collision: TObject);
begin
  TXCollisionInertia(Collision).Sub_0082CF18;
end;

{ XProject 0x716420: project a screen point through the projector }
function ProjectScreenPoint(Projector: TObject; X, Y: Integer): TAffineVector;
begin
  Result := TXProject(Projector).Sub_00716420(X, Y);
end;

{ OSWScene: the scene's current buffer (scene +50) and its routines }
function SceneBuffer(Scene: TObject): TObject;
begin
  Result := TOSWScene(Scene).CurrentBuffer;                          { +50 }
end;

procedure SceneBufferSetDepthLists(Scene: TObject; Objects: TPersistentObjectList; Distances: TSingleList);
begin
  TOSWSceneBuffer(TOSWScene(Scene).CurrentBuffer).DeferredObjList := Objects;   { +1A4 }
  TOSWSceneBuffer(TOSWScene(Scene).CurrentBuffer).DeferredDistList := Distances; { +1A8 }
end;

function BufferScreenToWorld(Buffer: TObject; X, Y: Integer): TAffineVector;
begin
  Result := TOSWSceneBuffer(Buffer).Sub_004D1B94(X, Y);
end;

function SceneBufferProject(Buffer: TObject; const V: TAffineVector): TAffineVector;
begin
  Result := TOSWSceneBuffer(Buffer).Sub_004D1BE8(V);
end;

function SceneBufferHeight(Buffer: TObject): Integer;
begin
  Result := TOSWSceneBuffer(Buffer).Sub_004D1868;
end;

function SceneBufferViewMatrix(Buffer: TObject): PSingle;            { buffer +68 }
begin
  Result := PSingle(@TOSWSceneBuffer(Buffer).FModelViewMatrix);
end;

function BufferFrameStamp(Buffer: TObject): Integer;                 { buffer +140 }
begin
  Result := TOSWSceneBuffer(Buffer).FrameCount;
end;

{ the world of a partition: Parent (TXShadowMap) .Parent (TXRenderTree); its horizon render (+144: +104 enabled)
  with the terrain borders (+11C: +118 border size, +15C enabled), and the water manager of its terrain
  (+B4 TXTerrain, +E0 TXWaterManager) }
function WorldBorderEnabled(World: TObject): Boolean;
begin
  Result := TXRenderTree(World).FHorizonRender.FEnabled;
end;

function WorldBorderExtend(World: TObject): Boolean;
begin
  Result := TXRenderTree(World).FHorizonRender.FTerrainBorders.FEnabled;
end;

function WorldBorderMargin(World: TObject): Single;
begin
  Result := TXRenderTree(World).FHorizonRender.FTerrainBorders.FBorderSize;
end;

function WaterManager(Partition: TXSpacePartition): TObject;
begin
  Result := TXRenderTree(Partition.Parent.Parent).FTerrain.FE0;
end;

function WaterLevel(Water: TObject): Integer;
begin
  Result := TXWaterManager(Water).FField04;                         { water manager +4 (quality level) }
end;

function WaterShaderOf(Water: TObject): TObject;
begin
  Result := TXWaterManager(Water).Shader;                           { water manager +10 (TXWaterShader) }
end;

function WaterStamp(Water: TObject): Integer;
begin
  Result := TXWaterManager(Water).LastFrame;                        { water manager +1C }
end;

procedure SetWaterStamp(Water: TObject; Value: Integer);
begin
  TXWaterManager(Water).LastFrame := Value;
end;

procedure WaterShaderClearPending(Shader: TObject);                 { shader +170 := 0 }
begin
  TXWaterShader(Shader).Member1117 := False;
end;

procedure WaterBeginRender(Water: TObject; Sender: TObject; var rci: TRenderContextInfo);
begin
  TXWaterManager(Water).Sub_008520A8(Sender, rci);
end;

procedure WaterEndRender(Water: TObject; Sender: TObject; var rci: TRenderContextInfo);
begin
  TXWaterManager(Water).Sub_0085224C(Sender, rci);
end;

{ XWaterShader: 0x85600C (shader usable), 0x855FE0 (GL_EXT_framebuffer_object), 0x8564A0 (render the reflection) }
function WaterShader_0085600C(Shader: TObject): Boolean;
begin
  Result := TXWaterShader(Shader).Sub_0085600C;
end;

function WaterShader_00855FE0(Shader: TObject): Boolean;
begin
  Result := TXWaterShader(Shader).Sub_00855FE0;
end;

procedure WaterShader_008564A0(Shader: TObject; var rci: TRenderContextInfo);
begin
  TXWaterShader(Shader).Sub_008564A0(rci);
end;

function WaterReflectionCount: Integer;                              { pointer 0x8FCBE4 -> 0x8FAB8C }
begin
  Result := vXSPWaterReflectionCount; // PORT: native global 0x8FAB8C of XWater (name not known yet), see needs
end;

{ XLODActor / XMeshObjectsLibrary: batch begin/end of a LOD actor pool item's owner (+8) }
procedure LODActorBegin(Owner: TObject; var rci: TRenderContextInfo; Count: Integer);
begin
  TXLODActor(Owner).FMeshObjectsLibrary.Sub_0055B948;
  TXLODActor(Owner).Sub_00566078(rci, Count);
end;

procedure LODActorEnd(Owner: TObject; var rci: TRenderContextInfo);
begin
  TXLODActor(Owner).FMeshObjectsLibrary.Sub_0055B954(rci);
  TXLODActor(Owner).Sub_00566E78(rci);
  TXLODActor(Owner).FMeshObjectsLibrary.Sub_0055B988(rci);
end;

procedure WriteStreamZeros(Stream: TStream; Count: Integer);                 { 0x4C31D4 }
var
  Z, I: Integer;
  B: Byte;
begin
  Z := 0;
  for I := 1 to Count div 4 do Stream.Write(Z, 4);
  B := 0;
  for I := 1 to Count mod 4 do Stream.Write(B, 1);
end;

{ ---------------------------------------------------------------------------------------------------------------
  Contact tests (native tables 0x8FA6B4 begin/plane, 0x8FA6C4 begin/space, 0x8FA6D4 keep/plane, 0x8FA6E4
  keep/space; routines 0x81EF34..0x81F3A0) }

function ContactRectRect(A, B: TXSpaceChild): Boolean;                          { 81EF34 }
var
  RA, RB: TXSpaceRect;
begin
  RA := B.OriginalRectangle;
  RB := A.OriginalRectangle;
  Result := RectsIntersect(RB, RA);
end;

function ContactRectCircle(A, B: TXSpaceChild): Boolean;                        { 81EF64 }
begin
  Result := CircleIntersectsRect(A.OriginalRectangle, B.AxisPositionX, B.AxisPositionY, B.OriginalRadius);
end;

function ContactCircleRect(A, B: TXSpaceChild): Boolean;                        { 81F038 }
begin
  Result := CircleIntersectsRect(B.OriginalRectangle, A.AxisPositionX, A.AxisPositionY, A.OriginalRadius);
end;

function ContactCircleCircle(A, B: TXSpaceChild): Boolean;                      { 81EFB4 }
var
  MA, MB: PMatrix;
  AX, AY: Byte;
begin
  MA := A.FSceneObject.Sub_004CA154;
  MB := B.FSceneObject.Sub_004CA154;
  AX := A.FPartition.FColumnAxis;
  AY := A.FPartition.FRowAxis;
  Result := CirclesIntersect(MA^[3][AX], MA^[3][AY], A.OriginalRadius, MB^[3][AX], MB^[3][AY], B.OriginalRadius);
end;

function ContactBoxBox3D(A, B: TXSpaceChild): Boolean;                          { 81F088 }
begin
  Result := IntersectAABBsAbsolute(A.OriginalWorldBounds, B.OriginalWorldBounds);
end;

function ContactBoxSphere3D(A, B: TXSpaceChild): Boolean;                       { 81F0B8 }
begin
  Result := AABBOverlapsSphere(A.OriginalWorldBounds, B.OriginalSphere);
end;

function ContactSphereBox3D(A, B: TXSpaceChild): Boolean;                       { 81F138 }
begin
  Result := SphereOverlapsAABB(A.OriginalSphere, B.OriginalWorldBounds);
end;

function ContactSphereSphere3D(A, B: TXSpaceChild): Boolean;                    { 81F0EC }
var
  P: TVector;
  D2, RA: Single;
begin
  P := B.FSceneObject.Sub_004CA428;
  D2 := A.FSceneObject.Sub_004CA5E0(P);
  RA := A.OriginalRadius;
  Result := Sqr(B.OriginalRadius + RA) >= D2;
end;

function KeepRectRect(A, B: TXSpaceChild; Margin: Single): Boolean;             { 81F16C }
begin
  Result := RectsIntersect(A.OriginalRectangle, B.OriginalRectangle);
end;

function KeepRectCircle(A, B: TXSpaceChild; Margin: Single): Boolean;           { 81F1A4 }
begin
  Result := CircleIntersectsRect(A.OriginalRectangle, B.AxisPositionX, B.AxisPositionY, B.OriginalRadius + Margin);
end;

function KeepCircleRect(A, B: TXSpaceChild; Margin: Single): Boolean;           { 81F284 }
begin
  Result := CircleIntersectsRect(B.OriginalRectangle, A.AxisPositionX, A.AxisPositionY, A.OriginalRadius + Margin);
end;

function KeepCircleCircle(A, B: TXSpaceChild; Margin: Single): Boolean;         { 81F1F8 }
var
  MA, MB: PMatrix;
  AX, AY: Byte;
begin
  MA := A.FSceneObject.Sub_004CA154;
  MB := B.FSceneObject.Sub_004CA154;
  AX := A.FPartition.FColumnAxis;
  AY := A.FPartition.FRowAxis;
  Result := CirclesIntersect(MA^[3][AX], MA^[3][AY], A.OriginalRadius + Margin, MB^[3][AX], MB^[3][AY],
    B.OriginalRadius);
end;

function KeepBoxBox3D(A, B: TXSpaceChild; Margin: Single): Boolean;             { 81F2D8 }
begin
  Result := IntersectAABBsAbsolute(A.OriginalWorldBounds, B.OriginalWorldBounds);
end;

function KeepBoxSphere3D(A, B: TXSpaceChild; Margin: Single): Boolean;          { 81F310 }
begin
  Result := AABBOverlapsSphere(A.OriginalWorldBounds, B.OriginalSphere);
end;

function KeepSphereBox3D(A, B: TXSpaceChild; Margin: Single): Boolean;          { 81F3A0 }
begin
  Result := SphereOverlapsAABB(A.OriginalSphere, B.OriginalWorldBounds);
end;

function KeepSphereSphere3D(A, B: TXSpaceChild; Margin: Single): Boolean;       { 81F34C }
var
  P: TVector;
  D2, RA: Single;
begin
  P := B.FSceneObject.Sub_004CA428;
  D2 := A.FSceneObject.Sub_004CA5E0(P);
  RA := A.OriginalRadius;
  Result := Sqr(B.OriginalRadius + RA + Margin) >= D2;
end;

const
  cContactTests: array[0..1, 0..1] of TXSpaceContactTest =
    ((ContactRectRect, ContactRectCircle), (ContactCircleRect, ContactCircleCircle));
  cContactTests3D: array[0..1, 0..1] of TXSpaceContactTest =
    ((ContactBoxBox3D, ContactBoxSphere3D), (ContactSphereBox3D, ContactSphereSphere3D));
  cKeepTests: array[0..1, 0..1] of TXSpaceContactMarginTest =
    ((KeepRectRect, KeepRectCircle), (KeepCircleRect, KeepCircleCircle));
  cKeepTests3D: array[0..1, 0..1] of TXSpaceContactMarginTest =
    ((KeepBoxBox3D, KeepBoxSphere3D), (KeepSphereBox3D, KeepSphereSphere3D));

function SpaceContactTest(ATable, KindA, KindB: Integer): Pointer;
begin
  case ATable of
    0: Result := @cContactTests[KindA, KindB];
    1: Result := @cContactTests3D[KindA, KindB];
    2: Result := @cKeepTests[KindA, KindB];
  else
    Result := @cKeepTests3D[KindA, KindB];
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------
  TXSpaceChild }

constructor TXSpaceChild.Create(APartition: TXSpacePartition; ASceneObject: TOSWBaseSceneObject); { 81F3EC }
begin
  inherited Create;
  FPartition := APartition;
  FSceneObject := ASceneObject;
  FSceneObject.OnPicked := SceneObjectChanged;                    { scene object +88 (structure changed) }
  FSceneObject.OnAddedToParent := SceneObjectChanged;             { scene object +80 (transformation changed) }
  FSectors := TPersistentObjectList.Create;
  FSectors.OwnsItems := False;
  FRenderStamp := 0;
  FField0976 := 0;
  FField0162 := False;
  FContacts := TPersistentObjectList.Create;
  FContacts.OwnsItems := False;
  FSceneObject.TagObject := Self;                                 { scene object +98 }
  FBoundingMode := 0;
  FBoundingData := 0;
  FBoundingSpace := 0;
  FBoundsMin := AffineVectorMake(-0.5, -0.5, -0.5);
  FBoundsMax := AffineVectorMake(0.5, 0.5, 0.5);
  FRadius := 1;
  FField0167 := 0;
  FFlags := 0;
  FField0154 := 0;
  FField0155 := 0;
  FField0152 := 0;
  FField0153 := 0;
  FField0528 := nil;
  FField0286 := nil;
  FField0691 := nil;
  FField1002 := 0;
  FField0168 := nil;
  FField0170 := 0;
  UpdateSectors;
end;

destructor TXSpaceChild.Destroy;                                                 { 81F54C }
begin
  if Assigned(FOnDestroy) then FOnDestroy(Self);
  FSceneObject.TagObject := nil;
  Invalidate(True);
  FSectors.Free;
  FSceneObject.OnAddedToParent := nil;
  FSceneObject.OnPicked := nil;
  ClearContacts;
  FContacts.Free;
  if BypassCull then FPartition.FOutside.Sub_0089E038(Self);
  inherited Destroy;
end;

procedure TXSpaceChild.SceneObjectChanged(Sender: TObject);                      { 81F3DC / 81F3E4 }
begin
  UpdateSectors;
end;

procedure TXSpaceChild.RenderPass(var rci: TRenderContextInfo);                 { 81F5EC }
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FField1002 := VectorDistance2(rci.cameraPosition, FSceneObject.Sub_004CA480^);
    FRenderStamp := FPartition.FRenderStamp;
    if (FField0286 <> nil) and (FField1002 >= TXRenderPoolItem(FField0286).MinDistance) then
      TXRenderPoolItem(FField0286).List.Sub_0089DD90(Self)
    else if (FField0528 <> nil) and (FField1002 >= TXRenderPoolItem(FField0528).MinDistance) then
    begin
      if FField1002 < TXRenderPoolItem(FField0528).MaxDistance then
        TXRenderPoolItem(FField0528).List.Sub_0089DD90(Self);
    end
    else if FField0691 <> nil then
      FField0691.OnRender(Self, FField1002);
  end;
end;

procedure TXSpaceChild.RenderPassSimple(var rci: TRenderContextInfo);           { 81F680 }
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FField1002 := VectorDistance2(rci.cameraPosition, FSceneObject.Sub_004CA480^);
    FRenderStamp := FPartition.FRenderStamp;
    if (FField0528 <> nil) and (FField1002 >= TXRenderPoolItem(FField0528).SimpleMinDistance) then
    begin
      if FField1002 < TXRenderPoolItem(FField0528).SimpleMaxDistance then
        TXRenderPoolItem(FField0528).List.Sub_0089DD90(Self);
    end
    else if FField0691 <> nil then
      FField0691.OnRenderSimple(Self, FField1002);
  end;
end;

procedure TXSpaceChild.RenderPassNoDistance(var rci: TRenderContextInfo);       { 81F6F8 }
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FField1002 := 0;
    FRenderStamp := FPartition.FRenderStamp;
    if (FField0286 <> nil) and (FField1002 >= TXRenderPoolItem(FField0286).MinDistance) then
      TXRenderPoolItem(FField0286).List.Sub_0089DD90(Self)
    else if (FField0528 <> nil) and (FField1002 >= TXRenderPoolItem(FField0528).MinDistance) then
    begin
      if FField1002 < TXRenderPoolItem(FField0528).MaxDistance then
        TXRenderPoolItem(FField0528).List.Sub_0089DD90(Self);
    end
    else if FField0691 <> nil then
      FField0691.OnRender(Self, FField1002);
  end;
end;

procedure TXSpaceChild.RenderPassActor(var rci: TRenderContextInfo);            { 81F774 }
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FField1002 := 65536;
    FRenderStamp := FPartition.FRenderStamp;
    if FField0286 <> nil then
    begin
      FField1002 := TXRenderPoolItem(FField0286).MinDistance;
      TXRenderPoolItem(FField0286).List.Sub_0089DD90(Self);
    end
    else if FField0528 <> nil then
    begin
      FField1002 := TXRenderPoolItem(FField0528).MinDistance;
      TXRenderPoolItem(FField0528).List.Sub_0089DD90(Self);
    end
    else if FField0691 <> nil then
    begin
      FField1002 := FField0691.Sub_0054769C;
      FField0691.Sub_005476B8(Self);
    end;
  end;
end;

procedure TXSpaceChild.DoProgress(const progressTime: TProgressTimes);          { 81F7F0 }
begin
  if FPartition.FProgressStamp = FField0976 then Exit;
  FSceneObject.Sub_00890850(progressTime);
  FField0976 := FPartition.FProgressStamp;
end;

function TXSpaceChild.BarycenterSqrDistanceTo(const pt: TVector): Single;       { 81F818 }
begin
  Result := FSceneObject.Sub_004CA638(pt);
end;

function TXSpaceChild.GetBoxAsAABB: TXSpaceAABB;
begin
  Result.Min := FBoundsMin;
  Result.Max := FBoundsMax;
end;

function TXSpaceChild.OriginalBounds: TXSpaceAABB;                              { 81F82C }
begin
  if FBoundingData = 0 then
    Result := TXSpaceAABB(FSceneObject.Sub_004CA6AC)   { scene object virtual +58 }
  else
    Result := GetBoxAsAABB;
end;

function TXSpaceChild.OriginalWorldBounds: TXSpaceAABB;                         { 81F858 }
begin
  Result := OriginalBounds;
  OffsetAABB4(Result, FSceneObject.Sub_004CA480^);
end;

function TXSpaceChild.OriginalSphere: TXSpaceSphere;                            { 81F87C }
begin
  SetVector3(Result.Center, FSceneObject.Sub_004CA480^);
  Result.Radius := OriginalRadius;
end;

function TXSpaceChild.OriginalRadius: Single;                                   { 81F8A4 }
begin
  if FBoundingData = 0 then
    Result := FSceneObject.Sub_004CA7DC
  else
    Result := FRadius;
end;

function TXSpaceChild.OriginalRectangle: TXSpaceRect;                           { 81F8C4 }
var
  Box: TXSpaceAABB;
begin
  Box := OriginalBounds;
  OffsetAABB4(Box, FSceneObject.Sub_004CA480^);
  Result.Left := Box.Min[FPartition.FColumnAxis];
  Result.Top := Box.Min[FPartition.FRowAxis];
  Result.Right := Box.Max[FPartition.FColumnAxis];
  Result.Bottom := Box.Max[FPartition.FRowAxis];
end;

function TXSpaceChild.Bounds: TXSpaceAABB;                                      { 81F930 }
begin
  if (FFlags and 1) <> 0 then
    Result := GetBoxAsAABB
  else
    Result := TXSpaceAABB(FSceneObject.Sub_004CA6AC);
end;

function TXSpaceChild.Cube: TXSpaceCube;                                        { 81F95C }
var
  Box: TXSpaceAABB;
  Scale: TAffineVector;
  I: Integer;
begin
  if CustomBox then
  begin
    Box := Bounds;
    if CustomTransform then
    begin
      Scale := FSceneObject.Scale.Sub_00890D28;                   { TOSWCoordinates: affine copy }
      for I := 0 to 2 do
        if (Scale[I] < 0) or (Scale[I] > 0) then  { 81F9AE }
        begin
          Box.Min[I] := Box.Min[I] / Scale[I];
          Box.Max[I] := Box.Max[I] / Scale[I];
        end;
      ExchangeAABBYZ(Box);
      Result := AABBToCube(Box);
      TransformCube(Result, FSceneObject.Sub_004CA154^);
    end
    else
    begin
      OffsetAABB4(Box, FSceneObject.Sub_004CA480^);
      Result := AABBToCube(Box);
    end;
  end
  else
  begin
    THmgBoundingBox(Result) := FSceneObject.Sub_004CA7B8; { local bounding box (8 corners) }
    TransformCube(Result, FSceneObject.Sub_004CA154^);
  end;
end;

function TXSpaceChild.AxisPositionX: Single;                                    { 81FA30 }
begin
  Result := FSceneObject.Sub_004CA480^[FPartition.FColumnAxis];
end;

function TXSpaceChild.AxisPositionY: Single;                                    { 81FA54 }
begin
  Result := FSceneObject.Sub_004CA480^[FPartition.FRowAxis];
end;

procedure TXSpaceChild.RemoveSector(Sector: TXSpaceSector; Notify: Boolean);    { 81FA78 }
begin
  FSectors.Sub_0089E038(Sector);
  if Notify then Sector.RemoveChild(Self, False);
end;

procedure TXSpaceChild.Invalidate(Notify: Boolean);                             { 81FAA0 }
var
  OldLeft, OldTop, OldRight, OldBottom, I, Sum: Integer;
  S: TXSpaceSector;
begin
  OldLeft := FField0154;
  OldTop := FField0155;
  OldRight := FField0152;
  OldBottom := FField0153;
  FField0154 := 1;
  FField0155 := 1;
  FField0152 := -1;
  FField0153 := -1;
  Sum := 0;
  for I := FSectors.Count - 1 downto 0 do
  begin
    S := TXSpaceSector(FSectors.List^[I]);
    Inc(Sum, S.FWeight);
    RemoveSector(S, Notify);
  end;
  if (Sum > 0) and Assigned(FPartition.FOnChange) then
    FPartition.FOnChange(Self, OldLeft, OldTop, OldRight, OldBottom);
end;

procedure TXSpaceChild.RemoveContact(Value: TXSpaceChild);                      { 81FB4C }
begin
  if FContacts.Sub_0089E038(Value) >= 0 then
  begin
    Value.FContacts.Sub_0089E038(Self);
    if Value.FPriority > FPriority then
      FPartition.EndContact(Value.FSceneObject, FSceneObject)
    else
      FPartition.EndContact(FSceneObject, Value.FSceneObject);
  end;
end;

procedure TXSpaceChild.ClearContacts;                                           { 81FB94 }
var
  I: Integer;
begin
  for I := ContactCount - 1 downto 0 do
    RemoveContact(Contact(I));
end;

function TXSpaceChild.ContactCount: Integer;                                    { 81FBC4 }
begin
  Result := FContacts.Count;
end;

function TXSpaceChild.Contact(Index: Integer): TXSpaceChild;                    { 81FBCC }
begin
  Result := TXSpaceChild(FContacts.List^[Index]);
end;

procedure TXSpaceChild.LoadFromStream(Stream: TStream);                         { 81FBD8 }
var
  Value: Byte;
  AEnabled: Boolean;
begin
  Stream.Read(AEnabled, 1);
  Stream.Read(FBoundingMode, 1);
  Stream.Read(FBoundingData, 1);
  Stream.Read(FBoundingSpace, 1);
  Stream.Read(FBoundsMin, 12);
  Stream.Read(FBoundsMax, 12);
  Stream.Read(FRadius, 4);
  Stream.Read(Value, 1);
  SetCustomBoxAndRefresh(Value <> 0);
  Stream.Read(Value, 1);
  SetCameraCollision(Value <> 0);
  Stream.Read(FField0167, 4);
  Stream.Read(FPriority, 4);
  Stream.Read(Value, 1);
  SetBypassCull(Value <> 0);
  Stream.Read(Value, 1);
  SetCustomTransform(Value <> 0);
  Stream.Seek(2, soFromCurrent);
  SetEnabled(AEnabled);
end;

procedure TXSpaceChild.SaveToStream(Stream: TStream);                           { 81FCD8 }
var
  Flag: Boolean;
begin
  Stream.Write(FField0162, 1);
  Stream.Write(FBoundingMode, 1);
  Stream.Write(FBoundingData, 1);
  Stream.Write(FBoundingSpace, 1);
  Stream.Write(FBoundsMin, 12);
  Stream.Write(FBoundsMax, 12);
  Stream.Write(FRadius, 4);
  Flag := CustomBox;
  Stream.Write(Flag, 1);
  Flag := CameraCollision;
  Stream.Write(Flag, 1);
  Stream.Write(FField0167, 4);
  Stream.Write(FPriority, 4);
  Flag := BypassCull;
  Stream.Write(Flag, 1);
  Flag := CustomTransform;
  Stream.Write(Flag, 1);
  WriteStreamZeros(Stream, 2);
end;

procedure TXSpaceChild.SetEnabled(Value: Boolean);                              { 81FDCC }
var
  I: Integer;
  S: TXSpaceSector;
begin
  if Value <> FField0162 then
  begin
    ClearContacts;
    for I := FSectors.Count - 1 downto 0 do
    begin
      S := TXSpaceSector(FSectors.List^[I]);
      if Value then Inc(S.FEnabledCount)
      else if S.FEnabledCount > 0 then Dec(S.FEnabledCount);
    end;
    FField0162 := Value;
    if FField0162 then UpdateContacts;
  end;
end;

procedure TXSpaceChild.SetEnabledNoContacts(Value: Boolean);                    { 81FE20 }
var
  I: Integer;
  S: TXSpaceSector;
begin
  if Value <> FField0162 then
  begin
    if not Value then ClearContacts;
    for I := FSectors.Count - 1 downto 0 do
    begin
      S := TXSpaceSector(FSectors.List^[I]);
      if Value then Inc(S.FEnabledCount)
      else if S.FEnabledCount > 0 then Dec(S.FEnabledCount);
    end;
    FField0162 := Value;
  end;
end;

procedure TXSpaceChild.SetBoundingMode(Value: Byte);                            { 81FE6C }
begin
  if Value <> FBoundingMode then
  begin
    ClearContacts;
    FBoundingMode := Value;
    if FField0162 then UpdateContacts;
  end;
end;

procedure TXSpaceChild.SetBoundingData(Value: Byte);                            { 81FE94 }
begin
  if Value <> FBoundingData then
  begin
    ClearContacts;
    FBoundingData := Value;
    if FField0162 then UpdateContacts;
  end;
end;

procedure TXSpaceChild.SetBoundingSpace(Value: Byte);                           { 81FEBC }
begin
  if Value <> FBoundingSpace then
  begin
    ClearContacts;
    FBoundingSpace := Value;
    if FField0162 then UpdateContacts;
  end;
end;

function SameAffine(const A, B: TAffineVector): Boolean;
begin
  { as 0x4A3858: a NaN is equal }
  Result := not ((A[0] < B[0]) or (A[0] > B[0]) or (A[1] < B[1]) or (A[1] > B[1]) or (A[2] < B[2]) or (A[2] > B[2]));
end;

procedure TXSpaceChild.SetBox(const Value: TXSpaceAABB);                        { 81FEE4 }
begin
  if SameAffine(Value.Min, FBoundsMin) and SameAffine(Value.Max, FBoundsMax) then Exit;
  ClearContacts;
  FBoundsMin := Value.Min;
  FBoundsMax := Value.Max;
  if FField0162 and (FBoundingData = 1) and (FBoundingMode = 0) then UpdateContacts;
end;

procedure TXSpaceChild.SetRadius(Value: Single);                                { 81FF38 }
begin
  if (Value < FRadius) or (Value > FRadius) then  { 81FF47 }
  begin
    ClearContacts;
    FRadius := Value;
    if FField0162 and (FBoundingData = 1) and (FBoundingMode = 1) then UpdateContacts;
  end;
end;

procedure TXSpaceChild.SetCustomBox(Value: Boolean);                            { 81FF74 }
begin
  if Value <> CustomBox then
    if Value then FFlags := FFlags or 1 else FFlags := FFlags and not 1;
end;

procedure TXSpaceChild.SetCustomBoxAndRefresh(Value: Boolean);                  { 81FF94 }
begin
  if Value <> CustomBox then
  begin
    if Value then FFlags := FFlags or 1 else FFlags := FFlags and not 1;
    Invalidate(True);
    UpdateSectors;
  end;
end;

function TXSpaceChild.CustomBox: Boolean;                                       { 81FFC4 }
begin
  Result := (FFlags and 1) <> 0;
end;

procedure TXSpaceChild.SetCameraCollision(Value: Boolean);                      { 81FFCC }
begin
  if Value then FFlags := FFlags or 2 else FFlags := FFlags and not 2;
end;

function TXSpaceChild.CameraCollision: Boolean;                                 { 81FFE0 }
begin
  Result := (FFlags and 2) <> 0;
end;

procedure TXSpaceChild.SetBypassCull(Value: Boolean);                           { 81FFE8 }
begin
  if Value <> BypassCull then
    if Value then
    begin
      FFlags := FFlags or 4;
      FPartition.FOutside.Sub_0089DD90(Self);
    end
    else
    begin
      FFlags := FFlags and not 4;
      FPartition.FOutside.Sub_0089E038(Self);
    end;
end;

function TXSpaceChild.BypassCull: Boolean;                                      { 820028 }
begin
  Result := (FFlags and 4) <> 0;
end;

procedure TXSpaceChild.SetCustomTransform(Value: Boolean);                      { 820030 }
begin
  if Value <> CustomTransform then
    if Value then FFlags := FFlags or 8 else FFlags := FFlags and not 8;
end;

function TXSpaceChild.CustomTransform: Boolean;                                 { 820050 }
begin
  Result := (FFlags and 8) <> 0;
end;

procedure TXSpaceChild.UpdateContacts;                                          { 820058 }
var
  I, J: Integer;
  O: TXSpaceChild;
  S: TXSpaceSector;
  B: Boolean;
begin
  Inc(FPartition.FContactStamp);
  for I := FContacts.Count - 1 downto 0 do
  begin
    O := TXSpaceChild(FContacts.List^[I]);
    O.FField0170 := FPartition.FContactStamp;
    if (FBoundingSpace = 1) or (O.FBoundingSpace = 1) then
      B := cKeepTests3D[FBoundingMode][O.FBoundingMode](Self, O, FField0167 + O.FField0167)
    else
      B := cKeepTests[FBoundingMode][O.FBoundingMode](Self, O, FField0167 + O.FField0167);
    if not B then
    begin
      FContacts.Sub_0089DE54(I);
      O.FContacts.Sub_0089E038(Self);
      if O.FPriority > FPriority then
        FPartition.EndContact(O.FSceneObject, FSceneObject)
      else
        FPartition.EndContact(FSceneObject, O.FSceneObject);
    end
    else if (FField0168 <> nil) and (O.FField0168 <> nil) then
      CollisionAddContact(FField0168, O.FSceneObject);
  end;
  for I := FSectors.Count - 1 downto 0 do
  begin
    S := TXSpaceSector(FSectors.List^[I]);
    if S.FEnabledCount > 1 then
      for J := S.Count - 1 downto 0 do
      begin
        O := TXSpaceChild(S.List^[J]);
        if O.FField0162 and (O <> Self) and (O.FField0170 <> S.FPartition.FContactStamp) then
        begin
          O.FField0170 := S.FPartition.FContactStamp;
          if (FBoundingSpace = 1) or (O.FBoundingSpace = 1) then
            B := cContactTests3D[FBoundingMode][O.FBoundingMode](Self, O)
          else
            B := cContactTests[FBoundingMode][O.FBoundingMode](Self, O);
          if B then
          begin
            FContacts.Sub_0089DD90(O);
            O.FContacts.Sub_0089DD90(Self);
            if O.FPriority > FPriority then
              S.FPartition.BeginContact(O.FSceneObject, FSceneObject)
            else
              S.FPartition.BeginContact(FSceneObject, O.FSceneObject);
            if (FField0168 <> nil) and (O.FField0168 <> nil) then
              CollisionAddContact(FField0168, O.FSceneObject);
          end;
        end;
      end;
  end;
  if (FField0168 <> nil) and CollisionPending(FField0168) then
    CollisionFlush(FField0168);
end;

procedure TXSpaceChild.UpdateSectors;                                           { 8202A0 }
var
  X0, Y0, X1, Y1, OX0, OY0, OX1, OY1, Sum: Integer;
  HX, HY: Single;
  B: TXSpaceAABB;
  G: TXSpacePartition;
  S: TXSpaceSector;
  I, X, Y: Integer;
begin
  B := Bounds;
  OffsetAABB4(B, FSceneObject.Sub_004CA480^);
  G := FPartition;
  if G.FSectors = nil then Exit;
  HX := (G.FCountX div 2) * G.FSectorWidth + (G.FCountX mod 2) * 0.5 * G.FSectorWidth;
  HY := (G.FCountY div 2) * G.FSectorHeight + (G.FCountY mod 2) * 0.5 * G.FSectorHeight;
  X0 := TruncInt((B.Min[G.FColumnAxis] + HX) / G.FSectorWidth);
  Y0 := TruncInt((B.Min[G.FRowAxis] + HY) / G.FSectorHeight);
  X1 := TruncInt((B.Max[G.FColumnAxis] + HX) / G.FSectorWidth);
  Y1 := TruncInt((B.Max[G.FRowAxis] + HY) / G.FSectorHeight);
  if X0 < 0 then X0 := 0 else if G.FCountX <= X0 then X0 := G.FCountX - 1;
  if Y0 < 0 then Y0 := 0 else if G.FCountY <= Y0 then Y0 := G.FCountY - 1;
  if X1 < 0 then X1 := 0 else if G.FCountX <= X1 then X1 := G.FCountX - 1;
  if Y1 < 0 then Y1 := 0 else if G.FCountY <= Y1 then Y1 := G.FCountY - 1;
  if (X0 <> FField0154) or (Y0 <> FField0155) or (X1 <> FField0152) or (Y1 <> FField0153) or
    (FSectors.Count = 0) then
  begin
    Sum := 0;
    for I := FSectors.Count - 1 downto 0 do
    begin
      S := TXSpaceSector(FSectors.List^[I]);
      if (S.FX < X0) or (S.FX > X1) or (S.FY < Y0) or (S.FY > Y1) then
      begin
        Sum := Sum + S.FWeight;
        FSectors.Sub_0089DE54(I);
        S.RemoveChild(Self, False);
      end;
    end;
    OX0 := FField0154;
    OY0 := FField0155;
    OX1 := FField0152;
    OY1 := FField0153;
    FField0154 := X0;
    FField0155 := Y0;
    FField0152 := X1;
    FField0153 := Y1;
    for Y := Y0 to Y1 do
      for X := X0 to X1 do
        if (X < OX0) or (X > OX1) or (Y < OY0) or (Y > OY1) then
        begin
          S := FPartition.FSectors[X][Y];
          Sum := Sum + S.FWeight;
          FSectors.Sub_0089DD90(S);
          S.Sub_0089DD90(Self);
          if FField0162 then Inc(S.FEnabledCount);
        end;
    if (Sum > 0) and Assigned(FPartition.FOnChange) then
      FPartition.FOnChange(Self, OX0, OY0, OX1, OY1);
  end;
  if FField0162 then UpdateContacts;
end;

{ ---------------------------------------------------------------------------------------------------------------
  TXSpaceSector }

constructor TXSpaceSector.Create(APartition: TXSpacePartition);                 { 820600 }
begin
  inherited Create;
  FPartition := APartition;
  FEnabledCount := 0;
  FRenderStamp := 0;
  FX := 0;
  FCenterX := cBigSentinel;
  FCenterY := cBigSentinel;
  FRect.Left := cBigSentinel;
  FRect.Top := cBigSentinel;
  FRect.Right := cBigSentinel;
  FRect.Bottom := cBigSentinel;
  FBorderRect.Left := cBigSentinel;
  FBorderRect.Top := cBigSentinel;
  FBorderRect.Right := cBigSentinel;
  FBorderRect.Bottom := cBigSentinel;
end;

destructor TXSpaceSector.Destroy;                                               { 820690 }
begin
  ClearChildren(True);
  inherited Destroy;
end;

function TXSpaceSector.CenterX: Single;                                         { 8206C0 }
begin
  if FCenterX <> cBigSentinel then
    Result := FCenterX
  else
  begin
    FCenterX := (FX * FPartition.FSectorWidth + FPartition.FSectorWidth * 0.5) -
      (FPartition.FCountX div 2 * FPartition.FSectorWidth + FPartition.FCountX mod 2 * 0.5 * FPartition.FSectorWidth);
    Result := FCenterX;
  end;
end;

function TXSpaceSector.CenterY: Single;                                         { 82075C }
begin
  if FCenterY <> cBigSentinel then
    Result := FCenterY
  else
  begin
    FCenterY := (FY * FPartition.FSectorHeight + FPartition.FSectorHeight * 0.5) -
      (FPartition.FCountY div 2 * FPartition.FSectorHeight + FPartition.FCountY mod 2 * 0.5 * FPartition.FSectorHeight);
    Result := FCenterY;
  end;
end;

function TXSpaceSector.RegularRect: TXSpaceRect;                                { 8207F8 }
var
  CX, CY: Single;
begin
  if FRect.Left <> cBigSentinel then
    Result := FRect
  else
  begin
    CX := CenterX;
    CY := CenterY;
    FRect.Left := CX - FPartition.FSectorWidth * 0.5;
    FRect.Top := CY - FPartition.FSectorHeight * 0.5;
    FRect.Right := FPartition.FSectorWidth * 0.5 + CX;
    FRect.Bottom := FPartition.FSectorHeight * 0.5 + CY;
    Result := FRect;
  end;
end;

function TXSpaceSector.BorderRect: TXSpaceRect;                                 { 8208A4 }
var
  World: TOSWBaseSceneObject;
  CX, CY, Margin: Single;
begin
  { the world is the partition's grandparent: when its terrain border is enabled with the extend setting, the
    outer sectors reach the border margin }
  World := FPartition.Parent.Parent;
  if WorldBorderEnabled(World) and WorldBorderExtend(World) then
  begin
    if FBorderRect.Left <> cBigSentinel then
      Result := FBorderRect
    else
    begin
      CX := CenterX;
      CY := CenterY;
      Margin := WorldBorderMargin(World);
      if FX = 0 then
      begin
        FBorderRect.Left := CX - FPartition.FSectorWidth * 0.5 - Margin;
        FBorderRect.Right := FPartition.FSectorWidth * 0.5 + CX;
      end
      else if FX = FPartition.FCountX - 1 then
      begin
        FBorderRect.Left := CX - FPartition.FSectorWidth * 0.5;
        FBorderRect.Right := FPartition.FSectorWidth * 0.5 + CX + Margin;
      end
      else
      begin
        FBorderRect.Left := CX - FPartition.FSectorWidth * 0.5;
        FBorderRect.Right := FPartition.FSectorWidth * 0.5 + CX;
      end;
      if FY = 0 then
      begin
        FBorderRect.Top := CY - FPartition.FSectorHeight * 0.5 - Margin;
        FBorderRect.Bottom := FPartition.FSectorHeight * 0.5 + CY;
      end
      else if FY = FPartition.FCountY - 1 then
      begin
        FBorderRect.Top := CY - FPartition.FSectorHeight * 0.5;
        FBorderRect.Bottom := FPartition.FSectorHeight * 0.5 + CY + Margin;
      end
      else
      begin
        FBorderRect.Top := CY - FPartition.FSectorHeight * 0.5;
        FBorderRect.Bottom := FPartition.FSectorHeight * 0.5 + CY;
      end;
      Result := FBorderRect;
    end;
  end
  else
    Result := RegularRect;
end;

function TXSpaceSector.Left: Single;                                            { 820B0C }
begin
  Result := RegularRect.Left;
end;

function TXSpaceSector.Right: Single;                                           { 820B2C }
begin
  Result := RegularRect.Right;
end;

function TXSpaceSector.Top: Single;                                             { 820B4C }
begin
  Result := RegularRect.Top;
end;

function TXSpaceSector.Bottom: Single;                                          { 820B6C }
begin
  Result := RegularRect.Bottom;
end;

procedure TXSpaceSector.SetWeight(Value: Integer);                              { 820B8C }
begin
  if Value >= 0 then FWeight := Value;
end;

procedure TXSpaceSector.RemoveChild(Child: TXSpaceChild; Notify: Boolean);      { 820B94 }
begin
  if (Sub_0089E038(Child) >= 0) and Child.FField0162 and (FEnabledCount > 0) then
    Dec(FEnabledCount);
  if Notify then Child.RemoveSector(Self, False);
end;

function TXSpaceSector.Child(Index: Integer): TXSpaceChild;                     { 820BCC }
begin
  Result := TXSpaceChild(List^[Index]);
end;

procedure TXSpaceSector.ClearChildren(Notify: Boolean);                         { 820BD4 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  for I := Count - 1 downto 0 do
  begin
    C := TXSpaceChild(List^[I]);
    Sub_0089DE54(I);
    if Notify then C.RemoveSector(Self, False);
  end;
end;

procedure TXSpaceSector.CollectChildren(AList: TPersistentObjectList);          { 820C10 }
begin
  AList.Sub_0089DDF4(Self);
end;

procedure TXSpaceSector.CollectObjects(AList: TPersistentObjectList; EnabledOnly: Boolean;
  GameObjectsOnly: Boolean; Player: Pointer);                                   { 820C18 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  for I := 0 to Count - 1 do
  begin
    C := TXSpaceChild(List^[I]);
    if (not EnabledOnly) or C.FField0162 then
      if (not GameObjectsOnly) or (C.FSceneObject is TXGameObject) then
        if (not GameObjectsOnly) or (Player = nil) or (Pointer(TXGameObject(C.FSceneObject).OwnerPlayer) = Player) then
          AList.Sub_0089DD90(C);
  end;
end;

procedure TXSpaceSector.CollectGroups(AList: TPersistentObjectList; Player: TObject); { 820CA0 }
var
  I: Integer;
  C: TXSpaceChild;
  G: TXGameObject;
begin
  for I := 0 to Count - 1 do
  begin
    C := TXSpaceChild(List^[I]);
    if C.FSceneObject.Visible and (C.FSceneObject is TXGameObject) then
    begin
      G := TXGameObject(C.FSceneObject);
      if G.Group <> nil then
        if (Player = nil) or ((Player <> nil) and (TObject(G.OwnerPlayer) = Player)) then
          if AList.Sub_0089DF38(G.Group) = -1 then
            AList.Sub_0089DD90(G.Group);
    end;
  end;
end;

{ queue a child into its far/near pool item by its squared camera distance, or render it through its shader LOD
  list (the common tail of 0x81F5EC, 0x820D38, 0x820E9C, 0x820F74, 0x825418) }
procedure QueueByDistance(C: TXSpaceChild);
begin
  if (C.FField0286 <> nil) and (C.FField1002 >= TXRenderPoolItem(C.FField0286).MinDistance) then
    TXRenderPoolItem(C.FField0286).List.Sub_0089DD90(C)
  else if (C.FField0528 <> nil) and (C.FField1002 >= TXRenderPoolItem(C.FField0528).MinDistance) then
  begin
    if C.FField1002 < TXRenderPoolItem(C.FField0528).MaxDistance then
      TXRenderPoolItem(C.FField0528).List.Sub_0089DD90(C);
  end
  else if C.FField0691 <> nil then
    C.FField0691.OnRender(C, C.FField1002);
end;

procedure TXSpaceSector.CollectDistancesBorder(var rci: TRenderContextInfo);    { 820D38 }
var
  I: Integer;
  C: TXSpaceChild;
  X, Z: Single;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      C := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp > C.FRenderStamp) and C.FSceneObject.Visible then
      begin
        C.FField1002 := VectorDistance2(rci.cameraPosition, C.FSceneObject.Sub_004CA480^);
        X := C.FSceneObject.Sub_004CA480^[0];
        Z := C.FSceneObject.Sub_004CA480^[2];
        if (X < -C.FPartition.FWidth * 0.5) or (X > C.FPartition.FWidth * 0.5) or
          (Z < -C.FPartition.FHeight * 0.5) or (Z > C.FPartition.FHeight * 0.5) then
          C.FRenderStamp := C.FPartition.FRenderStamp + 1
        else
          C.FRenderStamp := C.FPartition.FRenderStamp;
        QueueByDistance(C);
      end;
    end;
end;

procedure TXSpaceSector.CollectDistances(var rci: TRenderContextInfo);          { 820E9C }
var
  I: Integer;
  C: TXSpaceChild;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      C := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp <> C.FRenderStamp) and C.FSceneObject.Visible then
      begin
        C.FField1002 := VectorDistance2(rci.cameraPosition, C.FSceneObject.Sub_004CA480^);
        C.FRenderStamp := C.FPartition.FRenderStamp;
        QueueByDistance(C);
      end;
    end;
end;

procedure TXSpaceSector.CollectDistancesOthers(var rci: TRenderContextInfo);    { 820F74 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      C := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp <> C.FRenderStamp) and C.FSceneObject.Visible and
        not (C.FSceneObject is TXGameObject) then
      begin
        C.FField1002 := VectorDistance2(rci.cameraPosition, C.FSceneObject.Sub_004CA480^);
        C.FRenderStamp := C.FPartition.FRenderStamp;
        QueueByDistance(C);
      end;
    end;
end;

{ the depth sort lists grow their growth delta to the number of candidates }
procedure GrowDepthLists(P: TXSpacePartition; N: Integer);
begin
  if N > P.FSingles.GrowthDelta then
  begin
    P.FSingles.GrowthDelta := N;
    P.FDepthSorted.GrowthDelta := P.FSingles.GrowthDelta;
  end;
end;

{ the sorting part of 0x821060 / 0x821254 / 0x825524 / 0x825228: objectsSorting 2 sorts all, 3 the blended
  objects, 4 all in reverse; Pass is the child's direct render pass }
procedure SortOrPass(P: TXSpacePartition; C: TXSpaceChild; var rci: TRenderContextInfo; Mode: Integer;
  NoDistance: Boolean);
begin
  if not C.FSceneObject.Visible then Exit;
  case Mode of
    3:
      if not C.FSceneObject.Sub_004C99EC then
      begin
        if NoDistance then C.RenderPassNoDistance(rci) else C.RenderPass(rci);
      end
      else
      begin
        P.FDepthSorted.Sub_0089DD90(C.FSceneObject);
        P.FSingles.Sub_004AA7AC(C.BarycenterSqrDistanceTo(rci.cameraPosition) + 1);
      end;
    2:
      begin
        P.FDepthSorted.Sub_0089DD90(C.FSceneObject);
        P.FSingles.Sub_004AA7AC(C.BarycenterSqrDistanceTo(rci.cameraPosition) + 1);
      end;
    4:
      begin
        P.FDepthSorted.Sub_0089DD90(C.FSceneObject);
        P.FSingles.Sub_004AA7AC(-1 - C.BarycenterSqrDistanceTo(rci.cameraPosition));
      end;
  end;
end;

procedure TXSpaceSector.RenderChildren(var rci: TRenderContextInfo);            { 821060 }
var
  I: Integer;
begin
  if Count <> 0 then
    case Ord(rci.objectsSorting) of
      1:
        for I := Count - 1 downto 0 do
          if TXSpaceChild(List^[I]).FSceneObject.Visible then
            TXSpaceChild(List^[I]).RenderPass(rci);
      2..4:
        begin
          GrowDepthLists(FPartition, Count);
          for I := Count - 1 downto 0 do
            SortOrPass(FPartition, TXSpaceChild(List^[I]), rci, Ord(rci.objectsSorting), False);
        end;
    end;
end;

procedure TXSpaceSector.RenderChildrenSimple(var rci: TRenderContextInfo);      { 82121C }
var
  I: Integer;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
      if TXSpaceChild(List^[I]).FSceneObject.Visible then
        TXSpaceChild(List^[I]).RenderPassSimple(rci);
end;

procedure TXSpaceSector.RenderChildrenNoDistance(var rci: TRenderContextInfo);  { 821254 }
var
  I: Integer;
begin
  if Count <> 0 then
    case Ord(rci.objectsSorting) of
      1:
        for I := Count - 1 downto 0 do
          if TXSpaceChild(List^[I]).FSceneObject.Visible then
            TXSpaceChild(List^[I]).RenderPassNoDistance(rci);
      2..4:
        begin
          GrowDepthLists(FPartition, Count);
          for I := Count - 1 downto 0 do
            SortOrPass(FPartition, TXSpaceChild(List^[I]), rci, Ord(rci.objectsSorting), True);
        end;
    end;
end;

procedure TXSpaceSector.RenderActors(var rci: TRenderContextInfo);              { 821410 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      C := TXSpaceChild(List^[I]);
      if C.FSceneObject.Visible and (C.FSceneObject is TXGameObject) then C.RenderPassActor(rci);
    end;
end;

procedure TXSpaceSector.RenderOthers(var rci: TRenderContextInfo);              { 821460 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      C := TXSpaceChild(List^[I]);
      if C.FSceneObject.Visible and not (C.FSceneObject is TXGameObject) then C.RenderPassNoDistance(rci);
    end;
end;

procedure TXSpaceSector.DoProgress(const progressTime: TProgressTimes);         { 8214B0 }
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    TXSpaceChild(List^[I]).DoProgress(progressTime);
end;

{ ---------------------------------------------------------------------------------------------------------------
  TXSpacePartition }

{ the light shader of the owning shadow map (Parent +190) and the save/select/restore sequence of the pooled passes }
type
  TXSPShaderSave = record
    Applied: TObject;
    ShaderID: Integer;
    Target: Byte;
  end;

function PartitionLightShader(P: TXSpacePartition): TXLightShader;
begin
  Result := TXShadowMap(P.Parent).LightShader;                        { +190 }
end;

procedure SaveAndUnapplyShader(P: TXSpacePartition; var rci: TRenderContextInfo; var S: TXSPShaderSave);
var
  L: TXLightShader;
begin
  L := PartitionLightShader(P);
  S.Applied := L.GetAppliedShader;
  S.ShaderID := L.ShaderID;                                            { +84 }
  S.Target := Byte(L.ShaderTarget);                                    { +81 }
  if S.Applied <> nil then
    StateUnApplyShader(rci.GLStates, L, rci);
end;

procedure RestoreAppliedShader(P: TXSpacePartition; var rci: TRenderContextInfo; const S: TXSPShaderSave);
var
  L: TXLightShader;
begin
  if S.Applied <> nil then
  begin
    L := PartitionLightShader(P);
    L.ShaderID := S.ShaderID;
    L.SetShaderTarget(S.Target);
    StateApplyShader(rci.GLStates, L, rci, P);
  end;
end;

{ select the light shader program of Index (0x85AF74 / 0x85B184) and apply it; nil when there is none }
function SelectShaderProgram(P: TXSpacePartition; var rci: TRenderContextInfo; Index: Integer): TObject;
var
  L: TXLightShader;
begin
  L := PartitionLightShader(P);
  Result := L.Sub_0085AF74(Index);
  if Result <> nil then
  begin
    L.Sub_0085B184(Index);
    StateApplyShader(rci.GLStates, L, rci, P);
  end;
end;

function ShaderPassEnabled(P: TXSpacePartition): Boolean;
var
  L: TXLightShader;
begin
  L := PartitionLightShader(P);
  Result := L.Enabled and L.GetGLSLSupport;                            { +30 }
end;

procedure TXSpacePartition.BuildSectors;                                         { 8214D8 }
var
  I, J: Integer;
begin
  Clear;
  FCountX := CeilInt(FWidth / FSectorWidth);
  FCountY := CeilInt(FHeight / FSectorHeight);
  SetLength(FSectors, FCountX, FCountY);
  for J := 0 to FCountY - 1 do
    for I := 0 to FCountX - 1 do
    begin
      FSectors[I][J] := TXSpaceSector.Create(Self);
      FSectors[I][J].FX := I;
      FSectors[I][J].FY := J;
    end;
  FRenderStamp := 0;
  FProgressStamp := 0;
  FContactStamp := 0;
  FMaxHeight := 0;
  RefreshSpaceChildren;
end;

procedure TXSpacePartition.Clear;                                                { 8215C8 }
var
  I, J: Integer;
begin
  if FSectors <> nil then
  begin
    for J := 0 to FCountY - 1 do
      for I := 0 to FCountX - 1 do
      begin
        FSectors[I][J].Destroy;
        FSectors[I][J] := nil;
      end;
    FSectors := nil;
  end;
  TXRenderPoolCollection(FSortedPool).Sub_00545CFC;
  TXRenderPoolCollection(FFinalPool).Sub_00545CFC;
  TXRenderShaderLODPoolCollection(FSortedShaderPool).Sub_00546100;
  TXRenderPoolCollection(FUnsortedPool).Sub_00545CFC;
  TXRenderShaderLODPoolCollection(FActorLODPool).Sub_00546100;
  FReflectionSectors.Sub_0089DE2C;                                     { Clear (virtual +48) }
end;

procedure TXSpacePartition.SetDimensions(AWidth, AHeight, ASectorWidth, ASectorHeight: Single); { 82167C }
begin
  FWidth := AWidth;
  FHeight := AHeight;
  FSectorWidth := ASectorWidth;
  FSectorHeight := ASectorHeight;
  FVisibleLeft := 0;
  FVisibleTop := 0;
  FVisibleRight := 0;
  FVisibleBottom := 0;
  BuildSectors;
end;

procedure TXSpacePartition.SortByDistance(AList: TPersistentObjectList; const Origin: TAffineVector); { 8216CC }
var
  I, J: Integer;
begin
  for I := 0 to AList.Count - 1 do
    for J := 0 to I - 1 do
      if Nearer(Origin, AffineVectorFromVector(TOSWBaseSceneObject(AList.Sub_0089DF30(I)).Sub_004CA480^),
        AffineVectorFromVector(TOSWBaseSceneObject(AList.Sub_0089DF30(J)).Sub_004CA480^)) then
        AList.Sub_0089DEC0(I, J);                                      { Exchange }
end;

{ the shape kind of a game object's data (object data +1C, +14): 1 is a sphere }
function GameObjectShapeKind(O: TXGameObject): Integer;
begin
  Result := O.ObjectData.CollisionMeshProperty.BoundingMode;          { FObjectData(+C8).(+1C).(+14) }
end;

procedure TXSpacePartition.RayCastObjects(AList: TPersistentObjectList; const RayStart, RayStop: TAffineVector); { 82176C }
var
  L: TXSpaceSector;
  Step, D, R, D2: Single;
  Cnt: Integer;
  Own: Pointer;
  Nxt, Cur, Dir, P: TAffineVector;
  Rec: TXSpaceCube;
  I, J: Integer;
  O: TXGameObject;
  Hit, Out_: Boolean;
begin
  Out_ := False;
  Dir := VectorSubtract(RayStop, RayStart);
  if VectorLength(Dir) > 0 then
    NormalizeVector(Dir)
  else
    Dir := cXVector;
  Step := 0.1;
  Cur := RayStart;
  while Nearer(RayStart, Cur, RayStop) do
  begin
    L := SectorAt(Cur[0], Cur[2]);
    if L = nil then Break;
    for I := L.Count - 1 downto 0 do
      if TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject is TXGameObject then
      begin
        O := TXGameObject(TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject);
        if O.Visible and O.Sub_007C7EAC then
        begin
          if GameObjectShapeKind(O) = 1 then
          begin
            R := O.Sub_004CA7DC;
            P := PointSegmentClosestPoint(AffineVectorFromVector(TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject.Sub_004CA480^),
              RayStart, RayStop);
            D := VectorDistance(AffineVectorFromVector(TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject.Sub_004CA480^), P);
            Hit := R * 1.0 > D;
          end
          else
          begin
            Rec := TXSpaceChild(L.Sub_0089DF30(I)).Cube;
            Hit := BBIntersectsRay(Rec, RayStart, RayStop);
          end;
          if Hit then
            if AList.Sub_0089DF38(TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject) = -1 then
              AList.Sub_0089DD90(TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject);
        end;
      end;
    Nxt := Cur;
    while (CellX(Cur[0]) = CellX(Nxt[0])) and (CellY(Cur[2]) = CellY(Nxt[2])) do
    begin
      AddVector3(Nxt, VectorScale(Dir, Step));
      if SyncGuardOn[sgStopEndlessRay] then   { PORT }
      begin
        Out_ := SyncRayIsOut(Nxt[0], Nxt[1], Nxt[2], Dir[0], Dir[1], Dir[2], GetWidth, GetHeight);
        if Out_ then Break;
      end;
      if Farther(RayStart, Cur, RayStop) then Break;
      if ((Nxt[0] * Dir[0] > 0) and (Abs(Nxt[0]) > GetWidth * 0.5)) or
        ((Nxt[2] * Dir[2] > 0) and (Abs(Nxt[2]) > GetHeight * 0.5)) then Break;
    end;
    if Out_ then Break;   { PORT }
    Cur := Nxt;
  end;
  for I := AList.Count - 1 downto 0 do
  begin
    O := TXGameObject(AList.Sub_0089DF30(I));
    R := O.Sub_004CA7DC;
    P := PointSegmentClosestPoint(AffineVectorFromVector(O.Sub_004CA480^), RayStart, RayStop);
    D := VectorDistance(AffineVectorFromVector(O.Sub_004CA480^), P);
    D2 := VectorDistance(P, RayStart);
    if D2 < 10 then
      R := R * D2 / 10;
    if D > R then
    begin
      Own := O.Group;                                                  { +AC }
      Cnt := 0;
      if Own <> nil then
        for J := 0 to AList.Count - 1 do
          if TXGameObject(AList.Sub_0089DF30(J)).Group = Own then
          begin
            Inc(Cnt);
            if Cnt >= 3 then Break;
          end;
      if Cnt < 3 then
        AList.Sub_0089DE54(I);
    end;
  end;
end;

procedure TXSpacePartition.RayCastSpheres(AList: TPersistentObjectList; const RayStart, RayStop: TAffineVector); { 821BB8 }

  procedure TestSector(L: TXSpaceSector);
  var
    I: Integer;
    R, D: Single;
    P: TAffineVector;
    O: TOSWBaseSceneObject;
  begin
    for I := L.Count - 1 downto 0 do
    begin
      O := TXSpaceChild(L.Sub_0089DF30(I)).FSceneObject;
      if O.Visible and (O is TXGameObject) then
      begin
        R := O.Sub_004CA804;
        P := PointSegmentClosestPoint(AffineVectorFromVector(O.Sub_004CA480^), RayStart, RayStop);
        D := VectorDistance(AffineVectorFromVector(O.Sub_004CA480^), P);
        if R * 1.0 > D then
          if AList.Sub_0089DF38(O) = -1 then
            AList.Sub_0089DD90(O);
      end;
    end;
  end;

var
  Step: Single;
  Nxt, Cur, Dir: TAffineVector;
  L: TXSpaceSector;
  Out_: Boolean;
begin
  Out_ := False;
  Dir := VectorSubtract(RayStop, RayStart);
  if VectorLength(Dir) > 0 then
    NormalizeVector(Dir)
  else
    Dir := cXVector;
  Step := 0.1;
  Cur := RayStart;
  if SameValueEps(RayStart[0], RayStop[0], 1E-5) and SameValueEps(RayStart[2], RayStop[2], 1E-5) then
  begin
    L := SectorAt(Cur[0], Cur[2]);
    if L = nil then Exit;
    TestSector(L);
    Exit;
  end;
  while Nearer(RayStart, Cur, RayStop) do
  begin
    L := SectorAt(Cur[0], Cur[2]);
    if L = nil then Exit;
    TestSector(L);
    Nxt := Cur;
    while (CellX(Cur[0]) = CellX(Nxt[0])) and (CellY(Cur[2]) = CellY(Nxt[2])) do
    begin
      AddVector3(Nxt, VectorScale(Dir, Step));
      if SyncGuardOn[sgStopEndlessRay] then   { PORT }
      begin
        Out_ := SyncRayIsOut(Nxt[0], Nxt[1], Nxt[2], Dir[0], Dir[1], Dir[2], GetWidth, GetHeight);
        if Out_ then Break;
      end;
      if Farther(RayStart, Cur, RayStop) then Break;
      if ((Nxt[0] * Dir[0] > 0) and (Abs(Nxt[0]) > GetWidth * 0.5)) or
        ((Nxt[2] * Dir[2] > 0) and (Abs(Nxt[2]) > GetHeight * 0.5)) then Break;
    end;
    if Out_ then Break;   { PORT }
    Cur := Nxt;
  end;
end;

function TXSpacePartition.GetWidth: Single;                                      { 821FE4 }
begin
  Result := FWidth;
end;

function TXSpacePartition.GetHeight: Single;                                     { 821FF4 }
begin
  Result := FHeight;
end;

function TXSpacePartition.GetSectorWidth: Single;                                { 822004 }
begin
  Result := FSectorWidth;
end;

function TXSpacePartition.GetSectorHeight: Single;                               { 822014 }
begin
  Result := FSectorHeight;
end;

procedure TXSpacePartition.SetSectorCulling(Value: Byte);                        { 822024 }
begin
  FSectorCulling := Value;
end;

procedure TXSpacePartition.SetReuseFreeSlot(Value: Boolean);                     { 82202C }
begin
  if Value <> FReuseFreeSlot then
  begin
    if not Value then FFreeSlot := 0;
    FReuseFreeSlot := Value;
  end;
end;

function TXSpacePartition.CellX(Value: Single): Integer;                         { 822048 }
begin
  Result := TruncInt((FCountX div 2 * FSectorWidth + Value + FCountX mod 2 * 0.5 * FSectorWidth) / FSectorWidth);
  if Result >= FCountX then Result := FCountX - 1
  else if Result < 0 then Result := 0;
end;

function TXSpacePartition.CellY(Value: Single): Integer;                         { 8220C4 }
begin
  Result := TruncInt((FCountY div 2 * FSectorHeight + Value + FCountY mod 2 * 0.5 * FSectorHeight) / FSectorHeight);
  if Result >= FCountY then Result := FCountY - 1
  else if Result < 0 then Result := 0;
end;

function TXSpacePartition.ColumnCenter(Col: Integer): Single;                    { 822140 }
begin
  Result := (Col * FSectorWidth + FSectorWidth * 0.5) -
    ((FCountX div 2) * FSectorWidth + (FCountX mod 2) * 0.5 * FSectorWidth);
end;

function TXSpacePartition.RowCenter(Row: Integer): Single;                       { 8221B0 }
begin
  Result := Row * FSectorHeight + FSectorHeight * 0.5 -
    (FCountY div 2 * FSectorHeight + FCountY mod 2 * 0.5 * FSectorHeight);
end;

procedure TXSpacePartition.GetBounds(var MinX, MinY, MaxX, MaxY: Single);        { 822220 }
begin
  { the native uses the column centre for both axes }
  MinX := ColumnCenter(0);
  MaxX := ColumnCenter(FCountX);
  MinY := ColumnCenter(0);
  MaxY := ColumnCenter(FCountY);
end;

function TXSpacePartition.ValidX(Col: Integer): Boolean;                         { 822274 }
begin
  Result := (Col >= 0) and (Col < FCountX);
end;

function TXSpacePartition.ValidY(Row: Integer): Boolean;                         { 822288 }
begin
  Result := (Row >= 0) and (Row < FCountY);
end;

function TXSpacePartition.SectorAt(X, Y: Single): TXSpaceSector;                 { 82229C }
begin
  Result := Sector(CellX(X), CellY(Y));
end;

function TXSpacePartition.Sector(Col, Row: Integer): TXSpaceSector;              { 8222C8 }
begin
  if ValidX(Col) and ValidY(Row) then
    Result := FSectors[Col][Row]
  else
    Result := nil;
end;

procedure TXSpacePartition.CreateSpaceChildren;                                  { 822300 }
var
  N, I: Integer;
begin
  FreeSpaceChildren;
  N := Sub_004C9D90;
  for I := 0 to N - 1 do
    AddSpaceChild(Sub_004C9D70(I));
end;

procedure TXSpacePartition.RefreshSpaceChildren;                                 { 822338 }
var
  I: Integer;
begin
  if FSpaceChildren.Count = Sub_004C9D90 then
  begin
    for I := 0 to FSpaceChildren.Count - 1 do
    begin
      TXSpaceChild(FSpaceChildren.Sub_0089DF30(I)).Invalidate(True);
      TXSpaceChild(FSpaceChildren.Sub_0089DF30(I)).UpdateSectors;
    end;
  end
  else
    CreateSpaceChildren;
end;

function TXSpacePartition.AddSpaceChild(AObject: TOSWBaseSceneObject): TXSpaceChild; { 822398 }
begin
  Result := nil; { the native leaves the result register undefined for nil }
  if AObject <> nil then
  begin
    Result := TXSpaceChild.Create(Self, AObject);
    FSpaceChildren.Sub_0089DD90(Result);
  end;
end;

procedure TXSpacePartition.FreeSpaceChildren;                                    { 8223C4 }
var
  I: Integer;
  C: TObject;
begin
  for I := FSpaceChildren.Count - 1 downto 0 do
  begin
    C := FSpaceChildren.Sub_0089DF30(I);
    FSpaceChildren.Sub_0089DE54(I);
    C.Destroy;
  end;
end;

function TXSpacePartition.InsertSpaceChild(AIndex: Integer; AObject: TOSWBaseSceneObject): TXSpaceChild; { 822408 }
begin
  Result := nil;
  if AObject <> nil then
  begin
    Result := TXSpaceChild.Create(Self, AObject);
    FSpaceChildren.Sub_0089DF80(AIndex, Result);
  end;
end;

procedure TXSpacePartition.RemoveSpaceChild(AObject: TOSWBaseSceneObject);       { 82243C }
var
  C: TObject;
begin
  if AObject = nil then Exit;
  C := FSpaceChildren.Sub_0089DF30(AObject.Sub_004CB730);
  FSpaceChildren.Sub_0089DE54(AObject.Sub_004CB730);
  C.Destroy;
end;


procedure TXSpacePartition.DrawGrid(var rci: TRenderContextInfo);                { 822480 }
var
  X0, Y0, X1, Y1: Integer;
  SrcBlend, DstBlend: Integer;
  B18, B19, B1A: Boolean;
  V1C, V28, Mn, Mx: TAffineVector;
  Buf: TVector;
  I: Integer;
begin
  Sub_00828E3C(FViewQuad, Mn, Mx);
  X0 := CellX(Mn[FColumnAxis]);
  Y0 := CellY(Mn[FRowAxis]);
  X1 := CellX(Mx[FColumnAxis]);
  Y1 := CellY(Mx[FRowAxis]);
  B18 := StateEnabled(rci.GLStates, 8);
  B19 := StateEnabled(rci.GLStates, 5);
  StateGetBlendFunc(rci.GLStates, SrcBlend, DstBlend);
  B1A := StateEnabled(rci.GLStates, 3);
  glGetFloatv(GL_CURRENT_COLOR, @Buf);
  StateDisable(rci.GLStates, 8);
  StateDisable(rci.GLStates, 5);
  StateResetBlending(rci.GLStates);
  StateSetBlendFunc(rci.GLStates, $404, $1600);
  StateEnable(rci.GLStates, 3);
  glColor4fv(@clrWhite);                                               { OSWTexture 0x8F590C }
  glBegin(GL_LINES);
  I := X0;
  while I <= X1 do
  begin
    SetVectorXYZ(V1C, 0, 0, 0);
    V1C[FColumnAxis] := Sector(I, Y0).Left;
    V1C[FRowAxis] := Sector(I, Y0).Top;
    SetVectorXYZ(V28, 0, 0, 0);
    V28[FColumnAxis] := Sector(I, Y1).Left;
    V28[FRowAxis] := Sector(I, Y1).Bottom;
    glVertex3f(V1C[0], V1C[1], V1C[2]);
    glVertex3f(V28[0], V28[1], V28[2]);
    Inc(I);
  end;
  { I is X1 + 1 after the loop (the native keeps the loop counter) }
  SetVectorXYZ(V1C, 0, 0, 0);
  V1C[FColumnAxis] := Sector(I - 1, Y0).Right;
  V1C[FRowAxis] := Sector(I - 1, Y0).Top;
  SetVectorXYZ(V28, 0, 0, 0);
  V28[FColumnAxis] := Sector(I - 1, Y1).Right;
  V28[FRowAxis] := Sector(I - 1, Y1).Bottom;
  glVertex3f(V1C[0], V1C[1], V1C[2]);
  glVertex3f(V28[0], V28[1], V28[2]);
  I := Y0;
  while I <= Y1 do
  begin
    SetVectorXYZ(V1C, 0, 0, 0);
    V1C[FColumnAxis] := Sector(X0, I).Left;
    V1C[FRowAxis] := Sector(X0, I).Top;
    SetVectorXYZ(V28, 0, 0, 0);
    V28[FColumnAxis] := Sector(X1, I).Right;
    V28[FRowAxis] := Sector(X1, I).Top;
    glVertex3f(V1C[0], V1C[1], V1C[2]);
    glVertex3f(V28[0], V28[1], V28[2]);
    Inc(I);
  end;
  SetVectorXYZ(V1C, 0, 0, 0);
  V1C[FColumnAxis] := Sector(X0, I - 1).Left;
  V1C[FRowAxis] := Sector(X0, I - 1).Bottom;
  SetVectorXYZ(V28, 0, 0, 0);
  V28[FColumnAxis] := Sector(X1, I - 1).Right;
  V28[FRowAxis] := Sector(X1, I - 1).Bottom;
  glVertex3f(V1C[0], V1C[1], V1C[2]);
  glVertex3f(V28[0], V28[1], V28[2]);
  glEnd;
  glColor4fv(@Buf);
  StateSet(rci.GLStates, 3, B1A);
  StateSetBlendFunc(rci.GLStates, SrcBlend, DstBlend);
  StateSet(rci.GLStates, 5, B19);
  StateSet(rci.GLStates, 8, B18);
end;

type
  PXSPObjectStyles = ^TOSWObjectStyles;

constructor TXSpacePartition.Create(AOwner: TComponent);                        { 822910 }
var
  L: TPersistentObjectList;
  StyleByte: Byte;
begin
  inherited Create(AOwner);
  Sub_004C9E6C;                                                        { create the children list (+60) }
  L := FChildren;                                                      { +60 }
  L.OwnsItems := False;
  L.Sub_0089E0C8($4000);                                               { SetCapacity }
  L.GrowthDelta := $800;
  StyleByte := 9;                                                      { const byte 0x822BF4: styles bits 0 and 3 }
  ObjectStyle := PXSPObjectStyles(@StyleByte)^;
  FSortedPool := TXRenderPoolCollection.Create;
  FFinalPool := TXRenderPoolCollection.Create;
  FSortedShaderPool := TXRenderShaderLODPoolCollection.Create;
  FUnsortedPool := TXRenderPoolCollection.Create;
  FActorLODPool := TXRenderShaderLODPoolCollection.Create;
  FProjector := nil;
  FWidth := 1;
  FHeight := 1;
  FSectorWidth := 1;
  FSectorHeight := 1;
  FSectors := nil;
  FSpaceChildren := TPersistentObjectList.Create;
  FSpaceChildren.OwnsItems := False;
  FOutside := TPersistentObjectList.Create;
  FOutside.OwnsItems := False;
  FGameObjects := TPersistentObjectList.Create;
  FGameObjects.OwnsItems := False;
  FGameObjects.Sub_0089E0C8($8000);
  FGameObjects.GrowthDelta := $1000;
  FGameObjects.Sub_0089E558(nil);                                     { Push: slot 0 stays unused }
  FAddedCount := 0;
  FFreeSlot := 0;
  FReuseFreeSlot := True;
  FProgressMode := 2;
  FSectorCulling := 1;
  FShowGrid := 0;
  FBaseColumnAxis := 0;
  FBaseRowAxis := 2;
  FColumnAxis := FBaseColumnAxis;
  FRowAxis := FBaseRowAxis;
  FVisibleLeft := 0;
  FVisibleTop := 0;
  FVisibleRight := 0;
  FVisibleBottom := 0;
  FRenderStamp := 0;
  FContactStamp := 0;
  FProgressStamp := 0;
  FInProgress := False;
  FSingles := TSingleList.Create;
  FSingles.ClearReleasesMemory := False;                              { +19 }
  FDepthSorted := TPersistentObjectList.Create;
  FDepthSorted.OwnsItems := False;
  FUnknownEvent168 := nil;
  FUnknownEvent170 := nil;
  FOnRender := nil;
  FUnknownEvent180 := nil;
  FIntegers := TIntegerList.Create;
  FIntegers.ClearReleasesMemory := False;
  FSortItems := TPersistentObjectList.Create;
  FSortItems.OwnsItems := False;
  FReflectionSectors := TPersistentObjectList.Create;
  FReflectionSectors.OwnsItems := False;
  BuildSectors;
  FQueryResult := TPersistentObjectList.Create;
  FQueryResult.OwnsItems := False;
  FFreeQueue := TPersistentObjectList.Create;
  FFreeQueue.OwnsItems := False;
end;

procedure TXSpacePartition.Reset;                                                { 822BF8 }
begin
  Sub_004C9A64;                                                        { DeleteChildren (virtual +78) }
  SetDimensions(1.0, 1.0, 1.0, 1.0);
  FProgressMode := 2;
  FSectorCulling := 1;
  FShowGrid := 0;
  FBaseColumnAxis := 0;
  FBaseRowAxis := 2;
  FColumnAxis := FBaseColumnAxis;
  FRowAxis := FBaseRowAxis;
  FVisibleLeft := 0;
  FVisibleTop := 0;
  FVisibleRight := 0;
  FVisibleBottom := 0;
  FRenderStamp := 0;
  FContactStamp := 0;
  FProgressStamp := 0;
  FInProgress := False;
  FMaxHeight := 0;
end;

destructor TXSpacePartition.Destroy;                                             { 822CA4 }
begin
  try
    Sub_004C9A64;
  except
  end;
  FreeSpaceChildren;
  Clear;
  FSpaceChildren.Destroy;
  FSingles.Free;
  FDepthSorted.Free;
  FIntegers.Free;
  FSortItems.Free;
  FGameObjects.Free;
  FGameObjects := nil;
  FSortedPool.Free;
  FFinalPool.Free;
  FSortedShaderPool.Free;
  FUnsortedPool.Free;
  FActorLODPool.Free;
  FReflectionSectors.Free;
  FQueryResult.Free;
  FFreeQueue.Free;
  { FOutside is not freed by the native destructor }
  try
    inherited Destroy;
  except
  end;
end;

procedure TXSpacePartition.Assign(Source: TPersistent);                          { 822E08 }
begin
  if Source is TXSpacePartition then
  begin
    with TXSpacePartition(Source) do
    begin
      Self.FWidth := FWidth;
      Self.FHeight := FHeight;
      Self.FSectorWidth := FSectorWidth;
      Self.FSectorHeight := FSectorHeight;
      Self.FProgressMode := FProgressMode;
      Self.FSectorCulling := FSectorCulling;
      Self.FShowGrid := FShowGrid;
      Self.FBaseColumnAxis := FBaseColumnAxis;
      Self.FBaseRowAxis := FBaseRowAxis;
      Self.FColumnAxis := Self.FBaseColumnAxis;
      Self.FRowAxis := Self.FBaseRowAxis;
      Self.FRenderStamp := FRenderStamp;
      Self.FContactStamp := FContactStamp;
      Self.FProgressStamp := FProgressStamp;
      Self.FInProgress := FInProgress;
      Self.FUnknownEvent168 := FUnknownEvent168;
      Self.FUnknownEvent170 := FUnknownEvent170;
      Self.FOnRender := FOnRender;
      Self.FUnknownEvent180 := FUnknownEvent180;
    end;
    BuildSectors;
  end
  else
    inherited Assign(Source);
end;

{ the rectangle of a found child: its bounds with Y and Z exchanged, moved to its position, in partition axes }
function ChildQueryRect(P: TXSpacePartition; C: TXSpaceChild): TXSpaceRect;
var
  Box: TXSpaceAABB;
  Translation: TAffineVector;
  Swap: Single;
begin
  SetVector3(Translation, C.FSceneObject.Sub_004CA480^);
  Box := C.Bounds;
  Swap := Box.Min[1]; Box.Min[1] := Box.Min[2]; Box.Min[2] := Swap;
  Swap := Box.Max[1]; Box.Max[1] := Box.Max[2]; Box.Max[2] := Swap;
  OffsetAABB3(Box, Translation);
  Result.Left := MinFloat(Box.Min[P.FColumnAxis], Box.Max[P.FColumnAxis]);
  Result.Top := MinFloat(Box.Min[P.FRowAxis], Box.Max[P.FRowAxis]);
  Result.Right := MaxFloat(Box.Max[P.FColumnAxis], Box.Min[P.FColumnAxis]);
  Result.Bottom := MaxFloat(Box.Max[P.FRowAxis], Box.Min[P.FRowAxis]);
end;

procedure TXSpacePartition.QueryDecalsRect(AList: TPersistentObjectList; X1, Y1, X2, Y2: Single); { 822F50 }
var
  I, Col, Row, RowMin, RowMax, ColMin, ColMax: Integer;
  QueryRect, CellRect, FoundRect: TXSpaceRect;
  C: TXSpaceChild;
begin
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    QueryRect.Left := MinFloat(X1, X2);
    QueryRect.Top := MinFloat(Y1, Y2);
    QueryRect.Right := MaxFloat(X2, X1);
    QueryRect.Bottom := MaxFloat(Y2, Y1);
    ColMin := CellX(QueryRect.Left);
    RowMin := CellY(QueryRect.Top);
    ColMax := CellX(QueryRect.Right);
    RowMax := CellY(QueryRect.Bottom);
    for Row := RowMin to RowMax do
      for Col := ColMin to ColMax do
      begin
        if (Col = 0) or (Col = FCountX - 1) or (Row = 0) or (Row = FCountY - 1) then
          CellRect := FSectors[Col][Row].BorderRect
        else
          CellRect := FSectors[Col][Row].RegularRect;
        if RectsIntersect(QueryRect, CellRect) then
          FSectors[Col][Row].CollectChildren(FQueryResult);
      end;
    for I := FQueryResult.Count - 1 downto 0 do
    begin
      C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
      if C.FSceneObject.Visible then
      begin
        FoundRect := ChildQueryRect(Self, C);
        if RectsIntersect(QueryRect, FoundRect) and (AList.Sub_0089DF38(C.FSceneObject) = -1) then
          AList.Sub_0089DD90(C.FSceneObject);
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryDecalsCircle(AList: TPersistentObjectList; X, Y, ARadius: Single); { 8231C0 }
var
  I, J, ColMin, RowMin, ColMax: Integer;
  QueryRect, CubeRect, FoundRect: TXSpaceRect;
  C: TXSpaceChild;
begin
  QueryRect.Left := X - ARadius;
  QueryRect.Right := X + ARadius;
  QueryRect.Top := Y - ARadius;
  QueryRect.Bottom := Y + ARadius;
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    ColMin := CellX(QueryRect.Left);
    RowMin := CellY(QueryRect.Top);
    ColMax := CellX(QueryRect.Right);
    for J := RowMin to CellY(QueryRect.Bottom) do
      for I := ColMin to ColMax do
      begin
        CubeRect := FSectors[I][J].RegularRect;
        FSectors[I][J].CollectChildren(FQueryResult);
      end;
    for I := FQueryResult.Count - 1 downto 0 do
    begin
      C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
      if C.FSceneObject.Visible then
      begin
        FoundRect := ChildQueryRect(Self, C);
        if CircleIntersectsRect(FoundRect, X, Y, ARadius) and (AList.Sub_0089DF38(C.FSceneObject) = -1) then
          AList.Sub_0089DD90(C.FSceneObject);
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryDecalsAt(AList: TPersistentObjectList; X, Y: Single); { 8233F4 }
var
  I: Integer;
  R: TXSpaceRect;
  S: TXSpaceSector;
  C: TXSpaceChild;
begin
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    S := SectorAt(X, Y);
    if S <> nil then
    begin
      S.CollectChildren(FQueryResult);
      for I := FQueryResult.Count - 1 downto 0 do
      begin
        C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
        if C.FSceneObject.Visible then
        begin
          R := ChildQueryRect(Self, C);
          if PointInRect(R, X, Y) then
            if AList.Sub_0089DF38(C.FSceneObject) = -1 then
              AList.Sub_0089DD90(C.FSceneObject);
        end;
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryActors(AList: TPersistentObjectList; EnabledOnly: Boolean; X, Y, ARadius: Single;
  VisibleOnly: Boolean; AOwner: TObject; TypeIndex: Integer; RelationPlayer: TObject;
  RequireEnemy, RequireFriend, RequireNeutral, ExcludeEnemy, ExcludeFriend, ExcludeNeutral: Boolean); { 823584 }
var
  Col, Row, I, ColMin, RowMin, ColMax, RowMax: Integer;
  QueryRect, CubeRect, FoundRect: TXSpaceRect;
  C: TXSpaceChild;
  Actor: TXGameObject;
  Rel: TXPlayer;
begin
  QueryRect.Left := X - ARadius;
  QueryRect.Right := X + ARadius;
  QueryRect.Top := Y - ARadius;
  QueryRect.Bottom := Y + ARadius;
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    ColMin := CellX(QueryRect.Left);
    RowMin := CellY(QueryRect.Top);
    ColMax := CellX(QueryRect.Right);
    RowMax := CellY(QueryRect.Bottom);
    for Row := RowMin to RowMax do
      for Col := ColMin to ColMax do
      begin
        CubeRect := FSectors[Col][Row].RegularRect;
        FSectors[Col][Row].CollectObjects(FQueryResult, EnabledOnly, True, AOwner);
      end;
    Rel := TXPlayer(RelationPlayer);
    for I := FQueryResult.Count - 1 downto 0 do
    begin
      C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
      Actor := TXGameObject(C.FSceneObject);
      if ((not VisibleOnly) or Actor.Visible) and ((TypeIndex = -1) or (TXRace(Actor.Sub_007C73FC).FTag = TypeIndex) { race +0C }) and
        ((not ((Rel <> nil) and RequireEnemy)) or Rel.Sub_0078EBD8(TXPlayer(Actor.OwnerPlayer))) and
        ((not ((Rel <> nil) and RequireFriend)) or Rel.Sub_0078EB78(TXPlayer(Actor.OwnerPlayer))) and
        ((not ((Rel <> nil) and RequireNeutral)) or Rel.Sub_0078EBF8(TXPlayer(Actor.OwnerPlayer))) and
        ((not ((Rel <> nil) and ExcludeEnemy)) or not Rel.Sub_0078EBD8(TXPlayer(TXPlayer(Actor.OwnerPlayer)))) and
        ((not ((Rel <> nil) and ExcludeFriend)) or not Rel.Sub_0078EB78(TXPlayer(Actor.OwnerPlayer))) and
        ((not ((Rel <> nil) and ExcludeNeutral)) or not Rel.Sub_0078EBF8(TXPlayer(Actor.OwnerPlayer))) then
      begin
        FoundRect := ChildQueryRect(Self, C);
        if CircleIntersectsRect(FoundRect, X, Y, ARadius) and (AList.Sub_0089DF38(C.FSceneObject) = -1) then
          AList.Sub_0089DD90(C.FSceneObject);
      end;
    end;
  end;
end;

procedure TXSpacePartition.FilterDecalsAt(AList: TPersistentObjectList; X, Y, Padding: Single); { 8238CC }
var
  Swap: Single;
  I: Integer;
  Box: TXSpaceAABB;
  Translation: TAffineVector;
  R: TXSpaceRect;
  S: TXSpaceSector;
  C: TXSpaceChild;
begin
  if AList <> nil then
  begin
    S := SectorAt(X, Y);
    if S <> nil then
    begin
      S.CollectChildren(AList);
      for I := AList.Count - 1 downto 0 do
      begin
        C := TXSpaceChild(AList.Sub_0089DF30(I));
        if C.FSceneObject.Visible then
        begin
          SetVector3(Translation, C.FSceneObject.Sub_004CA480^);
          Box := C.Bounds;
          Swap := Box.Min[1]; Box.Min[1] := Box.Min[2]; Box.Min[2] := Swap;
          Swap := Box.Max[1]; Box.Max[1] := Box.Max[2]; Box.Max[2] := Swap;
          OffsetAABB3(Box, Translation);
          if Padding <> 0 then
          begin
            Box.Min[0] := Box.Min[0] + -Padding; Box.Min[1] := Box.Min[1] + -Padding; Box.Min[2] := Box.Min[2] + -Padding;
            Box.Max[0] := Box.Max[0] + Padding; Box.Max[1] := Box.Max[1] + Padding; Box.Max[2] := Box.Max[2] + Padding;
          end;
          R.Left := MinFloat(Box.Min[FColumnAxis], Box.Max[FColumnAxis]);
          R.Top := MinFloat(Box.Min[FRowAxis], Box.Max[FRowAxis]);
          R.Right := MaxFloat(Box.Max[FColumnAxis], Box.Min[FColumnAxis]);
          R.Bottom := MaxFloat(Box.Max[FRowAxis], Box.Min[FRowAxis]);
          if not PointInRect(R, X, Y) then AList.Sub_0089DE54(I);
        end;
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryObjects(AList: TPersistentObjectList; EnabledOnly: Boolean; X, Y, ARadius: Single;
  GameObjectsOnly: Boolean; Player: Pointer);                                  { 823A60 }
var
  I, J, ColMin, RowMin, ColMax: Integer;
  QueryRect, CubeRect, FoundRect: TXSpaceRect;
  C: TXSpaceChild;
begin
  QueryRect.Left := X - ARadius;
  QueryRect.Right := X + ARadius;
  QueryRect.Top := Y - ARadius;
  QueryRect.Bottom := Y + ARadius;
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    ColMin := CellX(QueryRect.Left);
    RowMin := CellY(QueryRect.Top);
    ColMax := CellX(QueryRect.Right);
    for J := RowMin to CellY(QueryRect.Bottom) do
      for I := ColMin to ColMax do
      begin
        CubeRect := FSectors[I][J].RegularRect;
        FSectors[I][J].CollectObjects(FQueryResult, EnabledOnly, GameObjectsOnly, Player);
      end;
    for I := FQueryResult.Count - 1 downto 0 do
    begin
      C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
      if C.FSceneObject.Visible then
      begin
        FoundRect := ChildQueryRect(Self, C);
        if CircleIntersectsRect(FoundRect, X, Y, ARadius) and (AList.Sub_0089DF38(C.FSceneObject) = -1) then
          AList.Sub_0089DD90(C.FSceneObject);
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryGroupsRect(AList: TPersistentObjectList; Player: TObject; X1, Y1, X2, Y2: Single); { 823CA4 }
var
  I, J, ColMin, RowMin, ColMax: Integer;
  QueryRect, CubeRect: TXSpaceRect;
begin
  if AList <> nil then
  begin
    QueryRect.Left := MinFloat(X1, X2);
    QueryRect.Top := MinFloat(Y1, Y2);
    QueryRect.Right := MaxFloat(X2, X1);
    QueryRect.Bottom := MaxFloat(Y2, Y1);
    ColMin := CellX(QueryRect.Left);
    RowMin := CellY(QueryRect.Top);
    ColMax := CellX(QueryRect.Right);
    for J := RowMin to CellY(QueryRect.Bottom) do
      for I := ColMin to ColMax do
      begin
        CubeRect := FSectors[I][J].RegularRect;
        if RectsIntersect(QueryRect, CubeRect) then
          FSectors[I][J].CollectGroups(AList, Player);
      end;
  end;
end;

function TXSpacePartition.CubeIntersectsScreenRect(ALeft, ATop, ARight, ABottom: Integer; const ACube: TXSpaceCube;
  Precise: Boolean): Boolean;                                                  { 823FA0 }
var
  Inside: Boolean;
  MaxZIndex, MinZIndex, MinXIndex, MaxXIndex, I: Integer;
  Vertices: array[0..7] of TAffineVector;
  MinX, MaxX, MinZ, MaxZ: Single;
  Projected: TAffineVector;
  Buffer: TObject;

  function CheckCorner(Index: Integer): Boolean;                                { 823D98 }
  var
    Other, J: Integer;
    Quad: TXSpaceQuad;
  begin
    Result := False;
    Other := -1;
    for J := 0 to 7 do
      if (J <> Index) and (ACube[J][0] = ACube[Index][0]) and (ACube[J][2] = ACube[Index][2]) then
      begin
        Other := J;
        Break;
      end;
    if Other >= 0 then
    begin
      if ACube[Index][1] = ACube[MaxZIndex][1] then
      begin
        Quad[0] := Vertices[MaxZIndex]; Quad[1] := Vertices[Index];
        Quad[2] := Vertices[Other]; Quad[3] := Vertices[MinZIndex];
      end
      else
      begin
        Quad[0] := Vertices[MaxZIndex]; Quad[1] := Vertices[Other];
        Quad[2] := Vertices[Index]; Quad[3] := Vertices[MinZIndex];
      end;
      Result := Sub_00829120(Quad, Inside, ALeft, ARight, ATop, ABottom);
    end;
  end;

begin
  MinX := 2147483648.0;
  MaxX := -2147483648.0;
  MinZ := 2147483648.0;
  MaxZ := -2147483648.0;
  MinXIndex := -1;
  MaxXIndex := -1;
  MaxZIndex := -1;
  MinZIndex := -1;
  for I := 0 to 7 do
  begin
    Buffer := SceneBuffer(Scene);
    Projected := SceneBufferProject(Buffer, AffineVectorFromVector(ACube[I]));          { 0x4D1BE8 }
    Projected[2] := SceneBufferHeight(SceneBuffer(Scene)) - Projected[1];             { 0x4D1868 }
    Vertices[I] := Projected;
    if Projected[0] < MinX then begin MinX := Projected[0]; MinXIndex := I; end;
    if Projected[0] > MaxX then begin MaxX := Projected[0]; MaxXIndex := I; end;
    if Projected[2] < MinZ then begin MinZ := Projected[2]; MinZIndex := I; end;
    if Projected[2] > MaxZ then begin MaxZ := Projected[2]; MaxZIndex := I; end;
  end;
  if (ALeft > MaxX) or (ATop > MaxZ) or (ARight < MinX) or (ABottom < MinZ) then
    Result := False
  else
    Result := True;
  if Precise and Result then
  begin
    Inside := ((ALeft >= MinX) and (ARight <= MaxX) and (ATop >= MinZ) and (ABottom <= MaxZ)) or
      ((ALeft <= MinX) and (ARight >= MaxX) and (ATop <= MinZ) and (ABottom >= MaxZ));
    if (not Inside) and (MaxXIndex <> MinZIndex) and (MaxXIndex <> MaxZIndex) and (MinXIndex <> MinZIndex) and
      (MinXIndex <> MaxZIndex) then
    begin
      if (not CheckCorner(MinXIndex)) and (not CheckCorner(MaxXIndex)) then
        Result := False
      else
        Result := True;
    end;
  end;
end;

procedure TXSpacePartition.QueryScreenRect(X1, Y1, X2, Y2: Integer; AList: TPersistentObjectList; Player: Integer); { 8242A8 }
var
  X0, XE, LC, L10, L14, L18, I, J, K, Y0, YE: Integer;
  D, R: Single;
  F: Boolean;
  A, B, Box: TXSpaceQuad;
  RC: TXSpaceRect;
  Mn, Mx, Pos, V2, N: TAffineVector;
  BB: TXSpaceAABB;
  Cube8: TXSpaceCube;
  E: TXSpaceChild;
  Buffer: TObject;
begin
  if AList = nil then Exit;
  if FSectors = nil then Exit;
  FQueryResult.Sub_0089E0F0(0);
  LC := MinInteger(X1, X2);
  L10 := MaxInteger(X1, X2);
  L14 := MinInteger(Y1, Y2);
  L18 := MaxInteger(Y1, Y2);
  Buffer := SceneBuffer(Scene);
  A[0] := BufferScreenToWorld(Buffer, LC, L14);
  A[1] := BufferScreenToWorld(Buffer, L10, L14);
  A[2] := BufferScreenToWorld(Buffer, L10, L18);
  A[3] := BufferScreenToWorld(Buffer, LC, L18);
  B[0] := ProjectScreenPoint(FProjector, LC, L14);
  B[1] := ProjectScreenPoint(FProjector, L10, L14);
  B[2] := ProjectScreenPoint(FProjector, L10, L18);
  B[3] := ProjectScreenPoint(FProjector, LC, L18);
  for K := 0 to 3 do B[K][2] := -B[K][2];
  V2 := B[2];
  N := VectorCrossProduct(VectorSubtract(B[3], B[2]), VectorSubtract(A[2], B[2]));
  NormalizeVector(N);
  Sub_00829FC0(A, B, Box);
  Sub_00828E3C(Box, Mn, Mx);
  X0 := CellX(Mn[FColumnAxis]);
  Y0 := CellY(Mn[FRowAxis]);
  XE := CellX(Mx[FColumnAxis]);
  YE := CellY(Mx[FRowAxis]);
  for I := Y0 to YE do
    for J := X0 to XE do
    begin
      RC := FSectors[J][I].RegularRect;
      if Sub_00829120(Box, F, RC.Left, RC.Right, RC.Top, RC.Bottom) then
        FSectors[J][I].CollectObjects(FQueryResult, False, True, Pointer(PtrInt(Player)));
    end;
  for K := FQueryResult.Count - 1 downto 0 do
    TXSpaceChild(FQueryResult.Sub_0089DF30(K)).FSceneObject.TagFloat := 0;        { +9C visit mark }
  for K := FQueryResult.Count - 1 downto 0 do
  begin
    E := TXSpaceChild(FQueryResult.Sub_0089DF30(K));
    if E.FSceneObject.TagFloat = 0 then
    begin
      E.FSceneObject.TagFloat := 1;
      if E.FSceneObject.Visible then
      begin
        SetVector3(Pos, E.FSceneObject.Sub_004CA480^);
        D := PointPlaneDistance(Pos, V2, N);
        BB := E.Bounds;
        R := MaxFloat(VectorLength(BB.Min), VectorLength(BB.Max));
        if -R <= D then
        begin
          Cube8 := E.Cube;
          if CubeIntersectsScreenRect(LC, L14, L10, L18, Cube8, True) then
            AList.Sub_0089DD90(E.FSceneObject);
        end;
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryActorsQuad(const Quad: TXSpaceQuad; AList: TPersistentObjectList; AOwner: TObject); { 824778 }
var
  Inside: Boolean;
  I, Col, Row, RowMin, ColMin, ColMax: Integer;
  Rect: TXSpaceRect;
  Low, High: TAffineVector;
  C: TXSpaceChild;
begin
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    Sub_00828E3C(Quad, Low, High);
    ColMin := CellX(Low[FColumnAxis]);
    RowMin := CellY(Low[FRowAxis]);
    ColMax := CellX(High[FColumnAxis]);
    for Row := RowMin to CellY(High[FRowAxis]) do
      for Col := ColMin to ColMax do
      begin
        Rect := FSectors[Col][Row].RegularRect;
        if Sub_00829120(Quad, Inside, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom) then
          FSectors[Col][Row].CollectObjects(FQueryResult, False, True, AOwner);
      end;
    for I := FQueryResult.Count - 1 downto 0 do
      TXSpaceChild(FQueryResult.Sub_0089DF30(I)).FSceneObject.TagFloat := 0;
    for I := FQueryResult.Count - 1 downto 0 do
    begin
      C := TXSpaceChild(FQueryResult.Sub_0089DF30(I));
      if C.FSceneObject.TagFloat = 0 then
      begin
        C.FSceneObject.TagFloat := 1;
        if C.FSceneObject.Visible then
        begin
          Rect := ChildQueryRect(Self, C);
          if Sub_00829120(Quad, Inside, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom) then
            AList.Sub_0089DD90(C.FSceneObject);
        end;
      end;
    end;
  end;
end;

procedure TXSpacePartition.QueryGroupsQuad(const Quad: TXSpaceQuad; AList: TPersistentObjectList; AOwner: TObject); { 824A18 }
var
  Inside: Boolean;
  Col, Row, RowMin, ColMin, ColMax, I: Integer;
  Rect: TXSpaceRect;
  Low, High: TAffineVector;
  S: TXSpaceSector;
  G: TXGameObject;
begin
  if AList <> nil then
  begin
    FQueryResult.Sub_0089E0F0(0);
    Sub_00828E3C(Quad, Low, High);
    ColMin := CellX(Low[FColumnAxis]);
    RowMin := CellY(Low[FRowAxis]);
    ColMax := CellX(High[FColumnAxis]);
    for Row := RowMin to CellY(High[FRowAxis]) do
      for Col := ColMin to ColMax do
      begin
        S := FSectors[Col][Row];
        Rect := S.RegularRect;
        if Sub_00829120(Quad, Inside, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom) then
        begin
          if Inside then
            S.CollectGroups(AList, AOwner)
          else
            for I := S.Count - 1 downto 0 do
              if S.Child(I).FSceneObject.Visible and (S.Child(I).FSceneObject is TXGameObject) and
                (TXGameObject(S.Child(I).FSceneObject).Group <> nil) and
                ((AOwner = nil) or ((AOwner <> nil) and (TXGameObject(S.Child(I).FSceneObject).OwnerPlayer = AOwner))) then
              begin
                G := TXGameObject(S.Child(I).FSceneObject);
                if AList.Sub_0089DF38(G.Group) = -1 then
                begin
                  Rect := ChildQueryRect(Self, S.Child(I));
                  if Sub_00829120(Quad, Inside, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom) then
                    AList.Sub_0089DD90(TXGameObject(S.Child(I).FSceneObject).Group);
                end;
              end;
        end;
      end;
  end;
end;

function TXSpacePartition.HasObjectNear(Player: Pointer; const TypeName: string; X, Y, ARadius: Single): Boolean; { 824DA0 }
var
  I, J, K, X0, X1, Y0: Integer;
  Q, R: TXSpaceRect;
  S: TXSpaceSector;
  C: TXSpaceChild;
begin
  Result := False;
  Q.Left := X - ARadius;
  Q.Top := Y - ARadius;
  Q.Right := X + ARadius;
  Q.Bottom := Y + ARadius;
  X0 := CellX(Q.Left);
  Y0 := CellY(Q.Top);
  X1 := CellX(Q.Right);
  for J := Y0 to CellY(Q.Bottom) do
    for I := X0 to X1 do
    begin
      S := FSectors[I][J];
      for K := 0 to S.Count - 1 do
      begin
        C := TXSpaceChild(S.List^[K]);
        if C.FSceneObject.Visible and (C.FSceneObject is TXGameObject) and
          ((Player = nil) or (Pointer(TXGameObject(C.FSceneObject).OwnerPlayer) = Player)) and
          ((TypeName = '') or SameText(TXGameObject(C.FSceneObject).Sub_007C7DB8, TypeName)) then
        begin
          R := ChildQueryRect(Self, C);
          if CircleIntersectsRect(R, X, Y, ARadius) then
          begin
            Result := True;
            Exit;
          end;
        end;
      end;
    end;
end;

function TXSpacePartition.HasDecalNear(const MaterialName: string; X, Y, ARadius: Single): Boolean; { 824FF0 }
var
  I, J, K, X0, X1, Y0: Integer;
  Q, R: TXSpaceRect;
  S: TXSpaceSector;
  C: TXSpaceChild;
begin
  Result := False;
  Q.Left := X - ARadius;
  Q.Top := Y - ARadius;
  Q.Right := X + ARadius;
  Q.Bottom := Y + ARadius;
  X0 := CellX(Q.Left);
  Y0 := CellY(Q.Top);
  X1 := CellX(Q.Right);
  for J := Y0 to CellY(Q.Bottom) do
    for I := X0 to X1 do
    begin
      S := FSectors[I][J];
      for K := 0 to S.Count - 1 do
      begin
        C := TXSpaceChild(S.List^[K]);
        if C.FSceneObject.Visible and (C.FSceneObject is TXDecal) and
          ((MaterialName = '') or SameText(TXDecal(C.FSceneObject).GetSeasonLibMaterialName, MaterialName)) then
        begin
          R := ChildQueryRect(Self, C);
          if CircleIntersectsRect(R, X, Y, ARadius) then
          begin
            Result := True;
            Exit;
          end;
        end;
      end;
    end;
end;

procedure TXSpacePartition.RenderOutside(var rci: TRenderContextInfo);          { 825228 }
var
  I: Integer;
begin
  case Ord(rci.objectsSorting) of
    1:
      for I := FOutside.Count - 1 downto 0 do
        if TXSpaceChild(FOutside.List^[I]).FSceneObject.Visible then
          TXSpaceChild(FOutside.List^[I]).RenderPass(rci);
    2..4:
      begin
        if Sub_004C9D90 + FOutside.Count > FSingles.GrowthDelta then
        begin
          I := Sub_004C9D90 + FOutside.Count;
          FSingles.GrowthDelta := I;
          FDepthSorted.GrowthDelta := I;
        end;
        for I := FOutside.Count - 1 downto 0 do
          SortOrPass(Self, TXSpaceChild(FOutside.List^[I]), rci, Ord(rci.objectsSorting), False);
      end;
  end;
end;

procedure TXSpacePartition.CollectOutsideDistances(var rci: TRenderContextInfo); { 825418 }
var
  I: Integer;
  C: TXSpaceChild;
begin
  for I := FOutside.Count - 1 downto 0 do
  begin
    C := TXSpaceChild(FOutside.List^[I]);
    if (FRenderStamp <> C.FRenderStamp) and C.FSceneObject.Visible then
    begin
      C.FField1002 := VectorDistance2(rci.cameraPosition, C.FSceneObject.Sub_004CA480^);
      C.FRenderStamp := FRenderStamp;
      QueueByDistance(C);
    end;
  end;
end;

procedure TXSpacePartition.RenderOutsideSimple(var rci: TRenderContextInfo);    { 8254E8 }
var
  I: Integer;
begin
  for I := FOutside.Count - 1 downto 0 do
    if TXSpaceChild(FOutside.List^[I]).FSceneObject.Visible then
      TXSpaceChild(FOutside.List^[I]).RenderPassSimple(rci);
end;

procedure TXSpacePartition.RenderOutsideNoDistance(var rci: TRenderContextInfo); { 825524 }
var
  I: Integer;
begin
  case Ord(rci.objectsSorting) of
    1:
      for I := FOutside.Count - 1 downto 0 do
        if TXSpaceChild(FOutside.List^[I]).FSceneObject.Visible then
          TXSpaceChild(FOutside.List^[I]).RenderPassNoDistance(rci);
    2..4:
      begin
        if Sub_004C9D90 + FOutside.Count > FSingles.GrowthDelta then
        begin
          I := Sub_004C9D90 + FOutside.Count;
          FSingles.GrowthDelta := I;
          FDepthSorted.GrowthDelta := I;
        end;
        for I := FOutside.Count - 1 downto 0 do
          SortOrPass(Self, TXSpaceChild(FOutside.List^[I]), rci, Ord(rci.objectsSorting), True);
      end;
  end;
end;

{ the pooled render passes: the items of a render pool collection carry their child list (+4), owner (+8), library
  material (+C), render callback (+28) and order (+30) }

procedure RunPoolItem(var rci: TRenderContextInfo; Item: TXRenderPoolItem);
begin
  Item.OnRender(rci, Item);
  Item.List.Sub_0089E0F0(0);
end;

{ the partition's visible area culling of the shadow/reflection pass: the view quad decides the visible cell range,
  the ground quad the candidate range }
{ 0x828528: the unique id is the index in the game object list (0 and out of range give nil). }
function TXSpacePartition.Sub_00828528(AUID: Integer): TObject;
begin
  if (AUID > 0) and (AUID < FGameObjects.Count) then
    Result := FGameObjects.Sub_0089DF30(AUID)
  else
    Result := nil;
end;

procedure TXSpacePartition.CullSectors(var rci: TRenderContextInfo);           { 825714 }
var
  Saved: Integer;
  S61, S62, S60: Byte;
  Radius: Single;
  L10: Boolean;
  X11, X12, X18, X19: Byte;
  X14: Integer;
  A1, A2, A3, A4: TAffineVector;
  R: TXSpaceRect;
  V64, V70, N: TAffineVector;
  I, J: Integer;
  Cell: TXSpaceSector;
  Edge: Boolean;
begin
  if (FSectors = nil) or FInProgress or rci.ignoreMaterials then Exit;
  FOrder100Item := nil;
  FOrder200Item := nil;
  FOrder300Item := nil;
  FOrder300Group := nil;
  Saved := 0;
  Sub_00828E3C(FViewQuad, A1, A2);
  FVisibleLeft := CellX(A1[FColumnAxis]);
  FVisibleTop := CellY(A1[FRowAxis]);
  FVisibleRight := CellX(A2[FColumnAxis]);
  FVisibleBottom := CellY(A2[FRowAxis]);
  S62 := Ord(rci.visibilityCulling);
  if FSectorCulling = 0 then
    rci.visibilityCulling := TOSWVisibilityCulling(1)
  else
    rci.visibilityCulling := TOSWVisibilityCulling(2);
  S61 := Ord(rci.objectsSorting);
  rci.objectsSorting := TOSWObjectsSorting(1);
  Inc(FRenderStamp);
  S60 := Ord(rci.drawState);
  rci.drawState := TDrawState(2);
  Sub_00828E3C(FGroundQuad, A3, A4);
  FRangeLeft := CellX(A3[FColumnAxis]);
  FRangeTop := CellY(A3[FRowAxis]);
  FRangeRight := CellX(A4[FColumnAxis]);
  FRangeBottom := CellY(A4[FRowAxis]);
  Radius := Sqrt(Sqr(MaxFloat(FSectorWidth, FSectorHeight)) * 0.5);
  N := VectorCrossProduct(VectorSubtract(FViewQuad[2], FViewQuad[1]), VectorSubtract(FViewQuad[3], FViewQuad[1]));
  if not Visible then
  begin
    for J := FRangeTop to FRangeBottom do
      for I := FRangeLeft to FRangeRight do
      begin
        Cell := FSectors[I][J];
        if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
        begin
          Cell.FVisible := False;
          Cell.FRenderStamp := FRenderStamp;
          V70[0] := Cell.CenterX;
          V70[1] := 0;
          V70[2] := Cell.CenterY;
          R := Cell.RegularRect;
          V64[0] := R.Left;
          V64[1] := 0;
          V64[2] := R.Top;
          if (I < FVisibleLeft) or (I > FVisibleRight) or (J < FVisibleTop) or (J > FVisibleBottom) or
            (PlaneEvaluateDistance(rci.rcci.frustum.pFar, V70) <= Radius) then
            if VectorCrossProduct(VectorSubtract(FViewQuad[2], V64), VectorSubtract(FViewQuad[3], V64))[1] * N[1] > 0 then
              if Sub_00828FC0(FGroundQuad[0], FGroundQuad[1], FGroundQuad[2], FGroundQuad[3], V70[0], V70[2]) then
              begin
                Cell.FVisible := True;
                Cell.FFullyVisible := True;
                Cell.CollectDistancesOthers(rci);
              end;
        end;
      end;
  end
  else
  begin
    for J := FRangeTop to FRangeBottom do
      for I := FRangeLeft to FRangeRight do
      begin
        Cell := FSectors[I][J];
        if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
        begin
          Cell.FVisible := False;
          Cell.FRenderStamp := FRenderStamp;
          Edge := (I = 0) or (I = FCountX - 1) or (J = 0) or (J = FCountY - 1);
          if Edge then
          begin
            R := Cell.BorderRect;
            if Sub_00829120(FGroundQuad, L10, R.Left, R.Right, R.Top, R.Bottom) then
            begin
              Cell.FVisible := True;
              Cell.FFullyVisible := True;
              Cell.CollectDistancesBorder(rci);
            end;
          end
          else
          begin
            V70[0] := Cell.CenterX;
            V70[1] := 0;
            V70[2] := Cell.CenterY;
            R := Cell.RegularRect;
            V64[0] := R.Left;
            V64[1] := 0;
            V64[2] := R.Top;
            if (I < FVisibleLeft) or (I > FVisibleRight) or (J < FVisibleTop) or (J > FVisibleBottom) or
              (PlaneEvaluateDistance(rci.rcci.frustum.pFar, V70) <= Radius) then
              if VectorCrossProduct(VectorSubtract(FViewQuad[2], V64), VectorSubtract(FViewQuad[3], V64))[1] * N[1] > 0 then
                if Sub_00828FC0(FGroundQuad[0], FGroundQuad[1], FGroundQuad[2], FGroundQuad[3], V70[0], V70[2]) then
                begin
                  Cell.FVisible := True;
                  Cell.FFullyVisible := True;
                  Cell.CollectDistances(rci);
                end;
          end;
        end;
      end;
    CollectOutsideDistances(rci);
  end;
  RenderShaderPools(rci, False);
  RenderSortedPools(rci);
  RenderActorLODPools(rci, 0);
  RenderUnsortedPools(rci);
  RenderFinalPools(rci);
  if FOrder100Item <> nil then
  begin
    Saved := FRenderStamp;
    RunPoolItem(rci, TXRenderPoolItem(FOrder100Item));
  end;
  if FOrder300Item <> nil then RenderOrder300Item(rci, FOrder300Group, FOrder300Item, False);
  if FOrder200Item <> nil then RenderPoolItem(rci, FOrder200Item);
  if WaterReflectionCount > 0 then
  begin
    TXShadowMap(Parent).Sub_0081EAA8(rci, X11, X12, X14, X18, X19);
    UpdateWaterReflection(rci);
    TXShadowMap(Parent).Sub_0081EBA4(rci, X11, X12, X14, X18, X19);
  end;
  if FOrder100Item <> nil then FRenderStamp := Saved;
  rci.drawState := TDrawState(S60);
  rci.objectsSorting := TOSWObjectsSorting(S61);
  rci.visibilityCulling := TOSWVisibilityCulling(S62);
end;

procedure TXSpacePartition.PoolRenderImposters(var rci: TRenderContextInfo; Item: TObject); { 825E34 }
var
  It: TXRenderPoolItem;
  Imp: TImposter;
  S: TXSPShaderSave;
  I: Integer;
  O: TOSWBaseSceneObject;
  Pos, LocalCamera: TVector;
begin
  Inc(vXSPImposterBatches);
  It := TXRenderPoolItem(Item);
  Imp := TImposter(It.Owner);
  { rebuild the imposter texture with the light shader switched off when it is no longer valid }
  if not Imp.Sub_0055DCAC(rci, 0.2, 4000) or not Imp.Sub_0055DD98 then
  begin
    SaveAndUnapplyShader(Self, rci, S);
    Imp.FBuilder.Sub_0055F498(rci, Imp.FImpostoredObject, Imp.FMaterial, Imp);
    RestoreAppliedShader(Self, rci, S);
  end;
  Imp.Sub_0055D070(rci, It.List.Count);
  for I := It.List.Count - 1 downto 0 do
  begin
    O := TXSpaceChild(It.List.List^[I]).FSceneObject;
    Pos := O.Sub_004CA480^;
    Sub_004A257C(rci.cameraPosition, Pos, LocalCamera);
    if impoRotated in Imp.FBuilder.ImposterOptions then
      Imp.Sub_0055D85C(rci, O.Sub_004CA154^, I)
    else
      Imp.Sub_0055D604(Pos, LocalCamera, O.Scale.Sub_00890BF0, I);
  end;
  Inc(vXSPImposterObjects, It.List.Count);
  Inc(G008F61FC, It.List.Count * 2);
  Imp.Sub_0055DAF4(rci, It.List.Count);
end;

procedure TXSpacePartition.RenderFinalPools(var rci: TRenderContextInfo);       { 825FE0 }
var
  S: TXSPShaderSave;
  Program8: TObject;
  SavedAlphaTest: Boolean;
  SavedFunc: Byte;
  SavedRef: Single;
  I: Integer;
  It: TXRenderPoolItem;
  Items: TPersistentObjectList;
begin
  if rci.ignoreMaterials then Exit;
  SavedAlphaTest := StateEnabled(rci.GLStates, 0);
  StateGetAlphaFunction(rci.GLStates, SavedFunc, SavedRef);
  SaveAndUnapplyShader(Self, rci, S);
  if ShaderPassEnabled(Self) then
    Program8 := PartitionLightShader(Self).Sub_0085AF74(-7)
  else
    Program8 := nil;
  if Program8 <> nil then
  begin
    PartitionLightShader(Self).Sub_0085B184(-7);
    StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
  end;
  Items := TXRenderPoolCollection(FFinalPool).Items;
  for I := Items.Count - 1 downto 0 do
    if TXRenderPoolItem(Items.List^[I]).List.Count > 0 then
    begin
      It := TXRenderPoolItem(Items.List^[I]);
      RunPoolItem(rci, It);
    end;
  if Program8 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
  StateSet(rci.GLStates, 0, SavedAlphaTest);
  StateSetAlphaFunction(rci.GLStates, SavedFunc, SavedRef);
end;

procedure TXSpacePartition.PoolRenderMaterialObjects(var rci: TRenderContextInfo; Item: TObject); { 82618C }
var
  Applied, SavedCulling: Boolean;
  I: Integer;
  It: TXRenderPoolItem;
  C: TXSpaceChild;
begin
  It := TXRenderPoolItem(Item);
  rci.currentLibMaterial := It.LibMaterial;
  if not rci.ignoreMaterials then
  begin
    Applied := True;
    It.LibMaterial.Sub_004F00DC(rci);
    if (StateShaderFlags(rci.GLStates) and 4) <> 0 then
      It.LibMaterial.ShaderTexEx.Sub_004EEC6C(rci);
  end
  else if (Ord(It.LibMaterial.Material.BlendingMode) = 3) or (Ord(It.LibMaterial.Material.BlendingMode) = 4) then
  begin
    Applied := True;
    It.LibMaterial.Sub_004F00DC(rci);
  end
  else
  begin
    Applied := False;
    StateResetTexture(rci.GLStates, 0);
  end;
  SavedCulling := Ord(rci.visibilityCulling) <> 0;
  for I := It.List.Count - 1 downto 0 do
  begin
    C := TXSpaceChild(It.List.List^[I]);
    if TXSpaceSector(C.FSectors.List^[0]).FFullyVisible then
      rci.visibilityCulling := TOSWVisibilityCulling(1)
    else
      rci.visibilityCulling := TOSWVisibilityCulling(Ord(SavedCulling));
    C.FSceneObject.Sub_004CBD38(rci);                                  { Render }
  end;
  Inc(vXSPObjects, It.List.Count);
  rci.visibilityCulling := TOSWVisibilityCulling(Ord(SavedCulling));
  if Applied then
  begin
    if (StateShaderFlags(rci.GLStates) and 4) <> 0 then
      It.LibMaterial.ShaderTexEx.Sub_004EECC8(rci);
    It.LibMaterial.Sub_004F025C(rci);
  end;
  rci.currentLibMaterial := nil;
end;

procedure TXSpacePartition.RenderOrder300Item(var rci: TRenderContextInfo; Group: TObject; Item: TObject;
  UseShader: Boolean);                                                           { 826288 }
var
  V4: TObject;
  Old: Byte;
  S: TXSPShaderSave;
begin
  Old := Ord(rci.objectsSorting);
  rci.objectsSorting := TOSWObjectsSorting(1);
  SaveAndUnapplyShader(Self, rci, S);
  V4 := nil;
  if UseShader = True then
    V4 := SelectShaderProgram(Self, rci, TXShaderPoolItem(Group).ShaderIndex);
  RunPoolItem(rci, TXRenderPoolItem(Item));
  if V4 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
  rci.objectsSorting := TOSWObjectsSorting(Old);
end;

procedure TXSpacePartition.RenderShaderPools(var rci: TRenderContextInfo; UseShader: Boolean); { 8263A0 }
var
  I, J: Integer;
  L: TXShaderPoolCollection;
  X: TXShaderPoolItem;
  Y: TXRenderPoolCollection;
  Z: TXRenderPoolItem;
  Flag: Boolean;
  E, E2: TObject;
  S61: Byte;
  S: TXSPShaderSave;
begin
  S61 := Ord(rci.objectsSorting);
  rci.objectsSorting := TOSWObjectsSorting(1);
  if rci.ignoreMaterials then
    L := TXRenderShaderLODPoolCollection(FSortedShaderPool).ShaderPool1
  else
    L := TXRenderShaderLODPoolCollection(FSortedShaderPool).ShaderPool0;
  if UseShader then
  begin
    SaveAndUnapplyShader(Self, rci, S);
    if rci.ignoreMaterials then
      E := SelectShaderProgram(Self, rci, -7)
    else
      E := nil;
  end
  else
  begin
    S.Applied := nil;
    E := nil;
  end;
  for I := 0 to L.Items.Count - 1 do
  begin
    X := TXShaderPoolItem(L.Items.List^[I]);
    Flag := False;
    E2 := nil;
    Y := X.Pool;
    FIntegers.Sub_004A95B4(0);
    FSortItems.Sub_0089E0F0(0);
    if Y.Items.Count > FIntegers.GrowthDelta then
    begin
      FIntegers.GrowthDelta := Y.Items.Count;
      FSortItems.GrowthDelta := FIntegers.GrowthDelta;
    end;
    Inc(vXSPShaderItems, Y.Items.Count);
    for J := Y.Items.Count - 1 downto 0 do
      if TXRenderPoolItem(Y.Items.List^[J]).List.Count > 0 then
      begin
        if not Flag then
        begin
          E2 := nil;
          Flag := True;
          if UseShader = True then
            E2 := SelectShaderProgram(Self, rci, X.ShaderIndex);
        end;
        Inc(vXSPShaderBatches);
        Z := TXRenderPoolItem(Y.Items.List^[J]);
        if Z.Order = 0 then
          RunPoolItem(rci, Z)
        else
        begin
          FSortItems.Sub_0089DD90(Z);
          FIntegers.Sub_004AA56C(Z.Order);
        end;
      end;
    if FIntegers.Count > 0 then
    begin
      if FIntegers.Count > 1 then Sub_004A9348(0, FIntegers.Count - 1, FIntegers, FSortItems);
      for J := FSortItems.Count - 1 downto 0 do
      begin
        Z := TXRenderPoolItem(FSortItems.List^[J]);
        if Z.Order < 100 then
          RunPoolItem(rci, Z)
        else if Z.Order = 300 then
        begin
          FOrder300Item := Z;
          FOrder300Group := X;
        end;
      end;
    end;
    if E2 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  end;
  if E <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
  rci.objectsSorting := TOSWObjectsSorting(S61);
end;

procedure TXSpacePartition.PoolRenderObjects(var rci: TRenderContextInfo; Item: TObject); { 826740 }
var
  I: Integer;
begin
  for I := TXRenderPoolItem(Item).List.Count - 1 downto 0 do
    TXSpaceChild(TXRenderPoolItem(Item).List.List^[I]).FSceneObject.Sub_004CBD38(rci);
end;

procedure TXSpacePartition.RenderReflection(var rci: TRenderContextInfo);      { 826770 }
var
  W: TObject;
  I: Integer;
  Q: TXSpaceSector;
  E: TObject;
  S61, S62: Byte;
  LA, LB, LD, LE: Byte;
  LC: Integer;
begin
  W := WaterManager(Self);
  if (StateRenderMode(rci.GLStates) = 1) and not rci.ignoreMaterials and (W <> nil) and (WaterLevel(W) >= 2) and
    (Ord(rci.drawState) <> 2) and WaterShader_0085600C(WaterShaderOf(W)) and
    WaterShader_00855FE0(WaterShaderOf(W)) then
  begin
    S62 := Ord(rci.visibilityCulling);
    rci.visibilityCulling := TOSWVisibilityCulling(2);
    S61 := Ord(rci.objectsSorting);
    rci.objectsSorting := TOSWObjectsSorting(1);
    Inc(FRenderStamp);
    for I := FReflectionSectors.Count - 1 downto 0 do
    begin
      Q := TXSpaceSector(FReflectionSectors.List^[I]);
      if (Q.Count > 1) and (Q.FRenderStamp <> FRenderStamp) then
      begin
        Q.FRenderStamp := FRenderStamp;
        Q.RenderActors(rci);
      end;
    end;
    if ShaderPassEnabled(Self) then
      E := PartitionLightShader(Self).Sub_0085AF74(-7)
    else
      E := nil;
    TXShadowMap(Parent).Sub_0081EAA8(rci, LA, LB, LC, LD, LE);
    if WaterLevel(W) = 3 then
    begin
      if E <> nil then
      begin
        PartitionLightShader(Self).Sub_0085B184(-7);
        StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
      end;
      RenderShaderPools(rci, ShaderPassEnabled(Self));
      if E <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
      RenderSortedPools(rci);
      if E <> nil then
      begin
        PartitionLightShader(Self).Sub_0085B184(-7);
        StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
      end;
      RenderActorLODPools(rci, Ord(ShaderPassEnabled(Self)));
      if E <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
      TXRenderPoolCollection(FUnsortedPool).Sub_00545D08;
      RenderFinalPools(rci);
    end
    else
    begin
      if E <> nil then
      begin
        PartitionLightShader(Self).Sub_0085B184(-7);
        StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
      end;
      RenderShaderPools(rci, ShaderPassEnabled(Self));
      TXRenderPoolCollection(FSortedPool).Sub_00545D08;
      RenderActorLODPools(rci, Ord(ShaderPassEnabled(Self)));
      if E <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
      TXRenderPoolCollection(FUnsortedPool).Sub_00545D08;
      RenderFinalPools(rci);
    end;
    if FOrder300Item <> nil then TXRenderPoolItem(FOrder300Item).List.Sub_0089E0F0(0);
    if FOrder200Item <> nil then TXRenderPoolItem(FOrder200Item).List.Sub_0089E0F0(0);
    TXShadowMap(Parent).Sub_0081EBA4(rci, LA, LB, LC, LD, LE);
    RenderDepthSorted(rci, ShaderPassEnabled(Self));
    rci.objectsSorting := TOSWObjectsSorting(S61);
    rci.visibilityCulling := TOSWVisibilityCulling(S62);
  end;
end;

procedure TXSpacePartition.UpdateWaterReflection(var rci: TRenderContextInfo);  { 826AD8 }
var
  W: TObject;
begin
  W := WaterManager(Self);
  if not WaterShader_0085600C(WaterShaderOf(W)) then Exit;
  if not WaterShader_00855FE0(WaterShaderOf(W)) then Exit;
  if BufferFrameStamp(rci.buffer) <> WaterStamp(W) then
  begin
    SetWaterStamp(W, BufferFrameStamp(rci.buffer));
    WaterShader_008564A0(WaterShaderOf(W), rci);
  end
  else
    WaterShaderClearPending(WaterShaderOf(W));
end;

procedure TXSpacePartition.PoolRenderWater(var rci: TRenderContextInfo; Item: TObject); { 826B30 }
var
  M: TObject;
  C: TXSpaceChild;
  I, K, J, X: Integer;
  P: TXSpaceSector;
  It: TXRenderPoolItem;
begin
  It := TXRenderPoolItem(Item);
  M := WaterManager(Self);
  if (not rci.ignoreMaterials) and (M <> nil) and (Visible or (WaterLevel(M) = 0)) then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glLoadMatrixf(SceneBufferViewMatrix(SceneBuffer(rci.scene)));
    WaterBeginRender(M, Self, rci);
    if not WaterShader_0085600C(WaterShaderOf(M)) or not WaterShader_00855FE0(WaterShaderOf(M)) then
      glColor4f(1, 1, 1, 1);
    glBegin(GL_TRIANGLES);
    if (WaterLevel(M) > 1) and (Ord(rci.drawState) <> 2) and WaterShader_0085600C(WaterShaderOf(M)) and
      WaterShader_00855FE0(WaterShaderOf(M)) then
    begin
      FReflectionSectors.Sub_0089E0F0(0);
      Inc(FRenderStamp);
      for I := It.List.Count - 1 downto 0 do
      begin
        C := TXSpaceChild(It.List.List^[I]);
        if C.FSectors.Count > 0 then
        begin
          if C.FSectors.Count < (FVisibleRight - FVisibleLeft) * (FVisibleBottom - FVisibleTop) then
          begin
            for J := 0 to C.FSectors.Count - 1 do
            begin
              P := TXSpaceSector(C.FSectors.List^[J]);
              if (P.Count > 1) and (P.FRenderStamp <> FRenderStamp) then
              begin
                FReflectionSectors.Sub_0089DD90(P);
                P.FRenderStamp := FRenderStamp;
              end;
            end;
          end
          else
            for K := FVisibleTop to FVisibleBottom do
              for X := FVisibleLeft to FVisibleRight do
              begin
                P := FSectors[X][K];
                if (P.Count > 0) and (P.FRenderStamp <> FRenderStamp) then
                begin
                  FReflectionSectors.Sub_0089DD90(P);
                  P.FRenderStamp := FRenderStamp;
                end;
              end;
        end;
        C.FSceneObject.Sub_004CBF58(rci, True, True);                     { DoRender }
      end;
    end
    else
      for I := It.List.Count - 1 downto 0 do
        TXSpaceChild(It.List.List^[I]).FSceneObject.Sub_004CBF58(rci, True, True);
    glEnd;
    WaterEndRender(M, Self, rci);
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  end;
end;

procedure TXSpacePartition.PoolRenderClampedObjects(var rci: TRenderContextInfo; Item: TObject); { 826DF0 }
var
  S: Byte;
  I: Integer;
  It: TXRenderPoolItem;
begin
  It := TXRenderPoolItem(Item);
  S := StateActiveTexture(rci.GLStates);                                 { depth write mask +114 }
  StateSetActiveTexture(rci.GLStates, 0);
  It.LibMaterial.Sub_004F00DC(rci);
  if (StateShaderFlags(rci.GLStates) and 4) <> 0 then It.LibMaterial.ShaderTexEx.Sub_004EEC6C(rci);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, $2900);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, $2900);
  for I := It.List.Count - 1 downto 0 do
    TXSpaceChild(It.List.List^[I]).FSceneObject.Sub_004CBD38(rci);
  if (StateShaderFlags(rci.GLStates) and 4) <> 0 then It.LibMaterial.ShaderTexEx.Sub_004EECC8(rci);
  It.LibMaterial.Sub_004F025C(rci);
  StateSetActiveTexture(rci.GLStates, S);
end;

procedure TXSpacePartition.PoolRenderLODActors(var rci: TRenderContextInfo; Item: TObject); { 826EB8 }
var
  Frustum: TFrustum;
  I: Integer;
  X: TXSpaceChild;
  It: TXRenderPoolItem;
begin
  It := TXRenderPoolItem(Item);
  It.LibMaterial.Sub_004F00DC(rci);
  LODActorBegin(It.Owner, rci, It.List.Count);
  Frustum := rci.rcci.frustum;
  for I := It.List.Count - 1 downto 0 do
  begin
    X := TXSpaceChild(It.List.List^[I]);
    if TXSpaceSector(X.FSectors.List^[0]).FFullyVisible or Sub_004A7E38(PAffineVector(X.FSceneObject.Sub_004CA480)^, Frustum) then
      TXGameObject(X.FSceneObject).Sub_007C48B4(rci, X.FField1002);
  end;
  LODActorEnd(It.Owner, rci);
  It.LibMaterial.Sub_004F025C(rci);
end;

procedure TXSpacePartition.RenderPoolItem(var rci: TRenderContextInfo; Item: TObject); { 826F88 }
begin
  RunPoolItem(rci, TXRenderPoolItem(Item));
end;

procedure TXSpacePartition.RenderSortedPools(var rci: TRenderContextInfo);      { 826FA0 }
var
  P2: TObject;
  S: TXSPShaderSave;
  I: Integer;
  E: TXRenderPoolItem;
  Items: TPersistentObjectList;
begin
  SaveAndUnapplyShader(Self, rci, S);
  if ShaderPassEnabled(Self) then
    P2 := PartitionLightShader(Self).Sub_0085AF74(-7)
  else
    P2 := nil;
  if P2 <> nil then
  begin
    PartitionLightShader(Self).Sub_0085B184(-7);
    StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
  end;
  FIntegers.Sub_004A95B4(0);
  FSortItems.Sub_0089E0F0(0);
  Items := TXRenderPoolCollection(FSortedPool).Items;
  if Items.Count > FIntegers.GrowthDelta then
  begin
    FIntegers.GrowthDelta := Items.Count;
    FSortItems.GrowthDelta := FIntegers.GrowthDelta;
  end;
  vXSPPoolCount := Items.Count;
  for I := Items.Count - 1 downto 0 do
    if TXRenderPoolItem(Items.List^[I]).List.Count > 0 then
    begin
      Inc(vXSPPoolBatches);
      E := TXRenderPoolItem(Items.List^[I]);
      if E.Order = 0 then
        RunPoolItem(rci, E)
      else
      begin
        FSortItems.Sub_0089DD90(E);
        FIntegers.Sub_004AA56C(E.Order);
      end;
    end;
  if FIntegers.Count > 0 then
  begin
    if FIntegers.Count > 1 then
      Sub_004A9348(0, FIntegers.Count - 1, FIntegers, FSortItems);
    for I := FSortItems.Count - 1 downto 0 do
    begin
      E := TXRenderPoolItem(FSortItems.List^[I]);
      if E.Order < 100 then
        RunPoolItem(rci, E)
      else if E.Order = 100 then
        FOrder100Item := E
      else if E.Order = 200 then
        FOrder200Item := E;
    end;
  end;
  if P2 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
end;

procedure TXSpacePartition.PoolRenderBatches(var rci: TRenderContextInfo; Item: TObject); { 82720C }
var
  B: Boolean;
  I: Integer;
  It: TXRenderPoolItem;
begin
  It := TXRenderPoolItem(Item);
  rci.currentLibMaterial := It.LibMaterial;
  if not rci.ignoreMaterials then
  begin
    B := True;
    It.LibMaterial.Sub_004F00DC(rci);
    if (StateShaderFlags(rci.GLStates) and 4) <> 0 then It.LibMaterial.ShaderTexEx.Sub_004EEC6C(rci);
  end
  else if (Ord(It.LibMaterial.Material.BlendingMode) = 3) or (Ord(It.LibMaterial.Material.BlendingMode) = 4) then
  begin
    B := True;
    It.LibMaterial.Sub_004F00DC(rci);
  end
  else
  begin
    B := False;
    StateResetTexture(rci.GLStates, 0);
  end;
  Inc(vXSPObjects, It.List.Count);
  for I := It.List.Count - 1 downto 0 do
    TXGameObject(It.List.List^[I]).Sub_007C4798(rci);
  if B then
  begin
    if (StateShaderFlags(rci.GLStates) and 4) <> 0 then It.LibMaterial.ShaderTexEx.Sub_004EECC8(rci);
    It.LibMaterial.Sub_004F025C(rci);
  end;
  rci.currentLibMaterial := nil;
end;

procedure TXSpacePartition.RenderActorLODPools(var rci: TRenderContextInfo; UseShader: Byte); { 8272E0 }
var
  I, J: Integer;
  G: TXShaderPoolCollection;
  E: TXShaderPoolItem;
  Flag: Boolean;
  R1C, R24: TObject;
  S: TXSPShaderSave;
  L: TXRenderPoolCollection;
  It: TXRenderPoolItem;
begin
  if rci.ignoreMaterials then
    G := TXRenderShaderLODPoolCollection(FActorLODPool).ShaderPool1
  else
    G := TXRenderShaderLODPoolCollection(FActorLODPool).ShaderPool0;
  if UseShader <> 0 then
  begin
    SaveAndUnapplyShader(Self, rci, S);
    if rci.ignoreMaterials then
      R24 := SelectShaderProgram(Self, rci, -7)
    else
      R24 := nil;
  end
  else
  begin
    S.Applied := nil;
    R24 := nil;
  end;
  for I := 0 to G.Items.Count - 1 do
  begin
    E := TXShaderPoolItem(G.Items.List^[I]);
    Flag := False;
    R1C := nil;
    L := E.Pool;
    Inc(vXSPShaderItems, L.Items.Count);
    for J := L.Items.Count - 1 downto 0 do
      if TXRenderPoolItem(L.Items.List^[J]).List.Count > 0 then
      begin
        if not Flag then
        begin
          R1C := nil;
          Flag := True;
          if UseShader = 1 then
            R1C := SelectShaderProgram(Self, rci, E.ShaderIndex);
        end;
        Inc(vXSPShaderBatches);
        It := TXRenderPoolItem(L.Items.List^[J]);
        if It.Order = 0 then
          RunPoolItem(rci, It)
        else
        begin
          FSortItems.Sub_0089DD90(It);
          FIntegers.Sub_004AA56C(It.Order);
        end;
      end;
    if R1C <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  end;
  if R24 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
end;

procedure TXSpacePartition.PoolRenderLODActorsByDistance(var rci: TRenderContextInfo; Item: TObject); { 8275DC }
var
  I: Integer;
  E: TXGameObject;
  It: TXRenderPoolItem;
begin
  It := TXRenderPoolItem(Item);
  It.LibMaterial.Sub_004F00DC(rci);
  LODActorBegin(It.Owner, rci, It.List.Count);
  for I := It.List.Count - 1 downto 0 do
  begin
    E := TXGameObject(It.List.List^[I]);
    E.Sub_007C48B4(rci, VectorDistance2(rci.cameraPosition, E.Sub_004CA480^));
  end;
  LODActorEnd(It.Owner, rci);
  It.LibMaterial.Sub_004F025C(rci);
end;

procedure TXSpacePartition.RenderUnsortedPools(var rci: TRenderContextInfo);    { 827688 }
var
  S: TXSPShaderSave;
  S8: TObject;
  I: Integer;
  It: TXRenderPoolItem;
  Items: TPersistentObjectList;
begin
  SaveAndUnapplyShader(Self, rci, S);
  if ShaderPassEnabled(Self) then
    S8 := PartitionLightShader(Self).Sub_0085AF74(-7)
  else
    S8 := nil;
  if S8 <> nil then
  begin
    PartitionLightShader(Self).Sub_0085B184(-7);
    StateApplyShader(rci.GLStates, PartitionLightShader(Self), rci, Self);
  end;
  Items := TXRenderPoolCollection(FUnsortedPool).Items;
  Inc(vXSPPoolCount, Items.Count);
  for I := Items.Count - 1 downto 0 do
    if TXRenderPoolItem(Items.List^[I]).List.Count > 0 then
    begin
      Inc(vXSPPoolBatches);
      It := TXRenderPoolItem(Items.List^[I]);
      RunPoolItem(rci, It);
    end;
  if S8 <> nil then StateUnApplyShader(rci.GLStates, PartitionLightShader(Self), rci);
  RestoreAppliedShader(Self, rci, S);
end;

procedure TXSpacePartition.RenderDepthSorted(var rci: TRenderContextInfo; UseShader: Boolean); { 827814 }
var
  S: TXSPShaderSave;
  I: Integer;
begin
  if FSingles.Count <= 0 then Exit;
  if UseShader then
    SaveAndUnapplyShader(Self, rci, S)
  else
    S.Applied := nil;
  rci.partitionRendering := True;
  if FSingles.Count > 1 then
    Sub_004A9254(0, FSingles.Count - 1, FSingles, FDepthSorted);
  for I := FDepthSorted.Count - 1 downto 0 do
    TOSWBaseSceneObject(FDepthSorted.List^[I]).Sub_004CBD30(rci);         { virtual +94 }
  rci.partitionRendering := False;
  RestoreAppliedShader(Self, rci, S);
end;

procedure TXSpacePartition.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); { 827908 }
var
  L5: Boolean;
  J, I, L14: Integer;
  L15, L16: Byte;
  L17, L18, L1D, L1E: Byte;
  L1C: Integer;
  A30, A3C: TAffineVector;
  R4C: TXSpaceRect;
  Cell: TXSpaceSector;
  Mode: Integer;
begin
  if FSectors = nil then Exit;
  if (StateRenderMode(rci.GLStates) = 1) and not FInProgress then
  begin
    RenderReflection(rci);
    Exit;
  end;
  if FInProgress then Exit;
  SceneBufferSetDepthLists(Scene, FDepthSorted, FSingles);
  FOrder100Item := nil;
  FOrder300Item := nil;
  FOrder300Group := nil;
  FOrder200Item := nil;
  L14 := 0;
  if not rci.ignoreMaterials then
  begin
    Sub_00828E3C(FViewQuad, A30, A3C);
    FVisibleLeft := CellX(A30[FColumnAxis]);
    FVisibleTop := CellY(A30[FRowAxis]);
    FVisibleRight := CellX(A3C[FColumnAxis]);
    FVisibleBottom := CellY(A3C[FRowAxis]);
  end;
  L16 := Ord(rci.visibilityCulling);
  if FSectorCulling = 0 then
    rci.visibilityCulling := TOSWVisibilityCulling(1)
  else
    rci.visibilityCulling := TOSWVisibilityCulling(2);
  L15 := Ord(rci.objectsSorting);
  rci.objectsSorting := TOSWObjectsSorting(1);
  Inc(FRenderStamp);
  { 0: others only (partition not visible), 1: no distance (draw state 2), 2: simple (ignoring materials),
    3: full pass }
  if not Visible then Mode := 0
  else if Ord(rci.drawState) = 2 then Mode := 1
  else if rci.ignoreMaterials then Mode := 2
  else Mode := 3;
  for I := FVisibleTop to FVisibleBottom do
    for J := FVisibleLeft to FVisibleRight do
    begin
      Cell := FSectors[J][I];
      if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
      begin
        Cell.FRenderStamp := FRenderStamp;
        if FSectorCulling = 1 then
        begin
          R4C := Cell.RegularRect;
          if Sub_00829120(FViewQuad, L5, R4C.Left, R4C.Right, R4C.Top, R4C.Bottom) then
          begin
            Cell.FVisible := True;
            Cell.FFullyVisible := L5;
          end
          else
          begin
            Cell.FVisible := False;
            Continue;
          end;
        end
        else
        begin
          Cell.FVisible := True;
          Cell.FFullyVisible := FSectorCulling = 0;
        end;
        case Mode of
          0: Cell.RenderOthers(rci);
          1: Cell.RenderChildrenNoDistance(rci);
          2: Cell.RenderChildrenSimple(rci);
        else
          Cell.RenderChildren(rci);
        end;
      end;
    end;
  case Mode of
    1: RenderOutsideNoDistance(rci);
    2: RenderOutsideSimple(rci);
    3: RenderOutside(rci);
  end;
  if not rci.ignoreMaterials then
  begin
    RenderShaderPools(rci, ShaderPassEnabled(Self));
    TXShadowMap(Parent).Sub_0081EAA8(rci, L17, L18, L1C, L1D, L1E);
    RenderSortedPools(rci);
    TXShadowMap(Parent).Sub_0081EBA4(rci, L17, L18, L1C, L1D, L1E);
    RenderActorLODPools(rci, Ord(ShaderPassEnabled(Self)));
    TXShadowMap(Parent).Sub_0081EAA8(rci, L17, L18, L1C, L1D, L1E);
    RenderUnsortedPools(rci);
    RenderFinalPools(rci);
    if FOrder100Item <> nil then
    begin
      L14 := FRenderStamp;
      RunPoolItem(rci, TXRenderPoolItem(FOrder100Item));
    end;
    if FOrder300Item <> nil then
    begin
      TXShadowMap(Parent).Sub_0081EBA4(rci, L17, L18, L1C, L1D, L1E);
      RenderOrder300Item(rci, FOrder300Group, FOrder300Item, ShaderPassEnabled(Self));
      TXShadowMap(Parent).Sub_0081EAA8(rci, L17, L18, L1C, L1D, L1E);
    end;
    if FOrder200Item <> nil then RenderPoolItem(rci, FOrder200Item);
    if WaterReflectionCount > 0 then UpdateWaterReflection(rci);
    if FOrder100Item <> nil then FRenderStamp := L14;
    TXShadowMap(Parent).Sub_0081EBA4(rci, L17, L18, L1C, L1D, L1E);
  end
  else
  begin
    TXShadowMap(Parent).Sub_0081EAA8(rci, L17, L18, L1C, L1D, L1E);
    RenderShaderPools(rci, ShaderPassEnabled(Self));
    RenderSortedPools(rci);
    RenderActorLODPools(rci, Ord(ShaderPassEnabled(Self)));
    RenderUnsortedPools(rci);
    TXRenderPoolCollection(FFinalPool).Sub_00545D08;
    if FOrder100Item <> nil then TXRenderPoolItem(FOrder100Item).List.Sub_0089E0F0(0);
    if FOrder300Item <> nil then TXRenderPoolItem(FOrder300Item).List.Sub_0089E0F0(0);
    if FOrder200Item <> nil then TXRenderPoolItem(FOrder200Item).List.Sub_0089E0F0(0);
    TXShadowMap(Parent).Sub_0081EBA4(rci, L17, L18, L1C, L1D, L1E);
  end;
  RenderDepthSorted(rci, ShaderPassEnabled(Self));
  FDepthSorted.Sub_0089E0F0(0);
  FSingles.Sub_004A95B4(0);
  SceneBufferSetDepthLists(Scene, nil, nil);
  if Assigned(FOnRender) then FOnRender(Self, rci);
  rci.objectsSorting := TOSWObjectsSorting(L15);
  rci.visibilityCulling := TOSWVisibilityCulling(L16);
end;

procedure TXSpacePartition.UpdateMaxHeight;                                      { 82817C }
var
  A, B, C, D: Single;
  R: TVector;
  I: Integer;
begin
  FMaxHeight := 0;
  GetBounds(A, B, C, D);
  for I := Sub_004C9D90 - 1 downto 0 do
    if (Sub_004C9D70(I).Position.X >= A) and (Sub_004C9D70(I).Position.X <= C) and
      (Sub_004C9D70(I).Position.Z >= B) and (Sub_004C9D70(I).Position.Z <= D) then
    begin
      R := Sub_004C9D70(I).Sub_004CA664;                               { AxisAlignedDimensions }
      if R[1] > FMaxHeight then FMaxHeight := R[1];
    end;
end;

procedure TXSpacePartition.UpdateMaxHeightProc;                                  { 828254 }
begin
  UpdateMaxHeight;
end;

procedure TXSpacePartition.Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); { 82825C }
begin
  { children are rendered by the sectors }
end;

procedure TXSpacePartition.Sub_00890850(const progressTime: TProgressTimes);    { 828264 }
var
  I, J: Integer;
  C: TXSpaceSector;
begin
  if FSectors = nil then Exit;
  FInProgress := True;
  if (FProgressMode = 1) or (FSectorCulling <> 1) then
  begin
    Inc(FProgressStamp);
    inherited Sub_00890850(progressTime);                              { TOSWBaseSceneObject.DoProgress 0x4CBB04 }
  end
  else if (FProgressMode = 2) and (FSectors <> nil) then
  begin
    Inc(FProgressStamp);
    for J := FVisibleTop to FVisibleBottom do
      for I := FVisibleLeft to FVisibleRight do
      begin
        C := FSectors[I][J];
        if C.FVisible and (C.Count > 0) then
          C.DoProgress(progressTime);
      end;
    for I := FOutside.Count - 1 downto 0 do
      TXSpaceChild(FOutside.List^[I]).DoProgress(progressTime);
    if Behaviours <> nil then
      Behaviours.Sub_004CC900(progressTime);
    if Assigned(OnProgress) then
      OnProgress(Self, progressTime.deltaTime, progressTime.newTime);
  end;
  FFreeQueue.Sub_0089E1A0;                                             { Clean (virtual +4C): free the queued objects }
  FInProgress := False;
end;

procedure TXSpacePartition.Sub_004C9A0C(var rci: TRenderContextInfo);           { 82839C }
begin
  if FShowGrid = 0 then Exit;
  DrawGrid(rci);
end;

function TXSpacePartition.Sub_004C99EC: Boolean;                                 { 8283AC }
begin
  Result := True;
end;

function TXSpacePartition.Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; { 8283B0 }
begin
  Result := inherited Sub_004C9EE4(AChild);
end;

function TXSpacePartition.Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; { 8283B8 }
begin
  Result := inherited Sub_004C9F04(AChild);
end;

procedure TXSpacePartition.Sub_004C9E8C(AChild: TOSWBaseSceneObject);           { 8283C0 }
begin
  inherited Sub_004C9E8C(AChild);
  FAddedCount := FAddedCount + 1;
  AddSpaceChild(AChild);
  if Sub_004C9D90 <= FAddedCount then Exit;
  FAddedCount := Sub_004C9D90;
end;

procedure TXSpacePartition.Sub_004C9A64;                                         { 828400 }
var
  O: TOSWBaseSceneObject;
begin
  ClearGameObjects;
  ResetAdded;
  while Sub_004C9D90 > 0 do
  begin
    O := Sub_004C9D70(Sub_004C9D90 - 1);
    Sub_004CBC20(O, False);                                            { Remove (virtual +80) }
    O.Destroy;
  end;
end;

procedure TXSpacePartition.ResetAdded;                                           { 828450 }
begin
  FAddedCount := 0;
  FFreeSlot := 0;
end;

procedure TXSpacePartition.Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject); { 828464 }
begin
  inherited Sub_004CBBA0(AIndex, AChild);
  InsertSpaceChild(AIndex, AChild);
end;

procedure TXSpacePartition.Sub_004CBC20(AChild: TOSWBaseSceneObject; keepChildren: Boolean); { 828488 }
begin
  if (AChild is TXGameObject) and (TXGameObject(AChild).UniqueID > 0) then
  begin
    FGameObjects.Sub_0089E030(TXGameObject(AChild).UniqueID, nil);
    TXGameObject(AChild).UniqueID := 0;
  end;
  RemoveSpaceChild(AChild);
  inherited Sub_004CBC20(AChild, keepChildren);
end;

procedure TXSpacePartition.BeginContact(AObject, AOther: TOSWBaseSceneObject);  { 8284E4 }
begin
  TXGameObject(AObject).Sub_007CDB2C(AObject, TXGameObject(AOther));    { 0x8284E4: EAX := EDX, ECX kept }
end;

procedure TXSpacePartition.EndContact(AObject, AOther: TOSWBaseSceneObject);    { 8284EC }
begin
  TXGameObject(AObject).Sub_007CDF6C(AObject, TXGameObject(AOther));    { 0x8284EC }
end;

function TXSpacePartition.IndexOfGameObject(AObject: TObject): Integer;         { 8284F4 }
var
  I: Integer;
begin
  Result := -1;
  for I := FGameObjects.Count - 1 downto 0 do
    if FGameObjects.List^[I] = AObject then
    begin
      Result := I;
      Break;
    end;
end;

function TXSpacePartition.GameObject(Slot: Integer): TObject;                   { 828528 }
begin
  if (Slot > 0) and (Slot < FGameObjects.Count) then
    Result := FGameObjects.Sub_0089DF30(Slot)
  else
    Result := nil;
end;

function TXSpacePartition.RegisterGameObject(AObject: TObject): Integer;        { 828554 }
var
  O: TXGameObject;
  K: Integer;
begin
  if (AObject is TXGameObject) and TXGameObject(AObject).Active then
  begin
    O := TXGameObject(AObject);
    if O.UniqueID > 0 then
    begin
      K := O.UniqueID;
      if (K >= FGameObjects.Count) or (FGameObjects.Sub_0089DF30(K) <> O) then
        O.UniqueID := 0;
    end;
    if O.UniqueID <= 0 then
      if (FFreeSlot > 0) and (FFreeSlot < FGameObjects.Count) and (FGameObjects.Sub_0089DF30(FFreeSlot) = nil) then
      begin
        O.UniqueID := FFreeSlot;
        FGameObjects.Sub_0089E030(FFreeSlot, O);
        FFreeSlot := 0;
      end
      else
      begin
        O.UniqueID := FGameObjects.Count;
        FGameObjects.Sub_0089DD90(O);
      end;
    Result := O.UniqueID;
  end
  else
    Result := 0;
end;

procedure TXSpacePartition.ClearGameObjects;                                     { 828630 }
var
  I: Integer;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TXGameObject then
      TXGameObject(Sub_004C9D70(I)).UniqueID := 0;
  if FGameObjects <> nil then
  begin
    FGameObjects.Sub_0089DE2C;                                         { Clear (virtual +48) }
    FGameObjects.Sub_0089E558(nil);
  end;
end;

procedure TXSpacePartition.MoveGameObject(AObject: TObject; Slot: Integer);     { 828694 }
var
  I: Integer;
  O: TXGameObject;
begin
  O := TXGameObject(AObject);
  I := O.UniqueID;
  if (I > 0) and (I < FGameObjects.Count) and (FGameObjects.List^[I] = O) then
    FGameObjects.List^[O.UniqueID] := nil;
  O.UniqueID := 0;
  if Slot > 0 then
  begin
    if Slot >= FGameObjects.Count then
    begin
      if Slot >= FGameObjects.Capacity then FGameObjects.Sub_0089E0C8(Slot + $1000);
      FGameObjects.Sub_0089E0F0(Slot + 1);
    end;
    O.UniqueID := Slot;
    FGameObjects.List^[Slot] := O;
  end;
end;

procedure TXSpacePartition.QueueFree(AObject: TObject);                          { 828728 }
begin
  if FFreeQueue.Sub_0089DF38(AObject) = -1 then
    FFreeQueue.Sub_0089DD90(AObject);
end;

procedure TXSpacePartition.ClearFreeQueue;                                       { 828750 }
begin
  FFreeQueue.Sub_0089DE2C;                                             { Clear (virtual +48) }
end;


function Sub_004C5798(const BB: THmgBoundingBox; const Origin, Target: TAffineVector): Boolean;
begin
  Result := BBIntersectsRay(TXSpaceCube(BB), Origin, Target);
end;

end.
