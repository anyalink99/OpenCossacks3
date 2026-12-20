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
  private
    FPartition: TXSpacePartition;                { 04 }
    FSectors: TPersistentObjectList;             { 08 }
    FSceneObject: TOSWBaseSceneObject;           { 0C }
    FRenderStamp: Integer;                       { 10 partition render stamp of the last pass }
    FField0976: Integer;                         { 14 partition progress stamp of the last progress }
    FField0154: Integer;                         { 18 cell rectangle left }
    FField0155: Integer;                         { 1C top }
    FField0152: Integer;                         { 20 right }
    FField0153: Integer;                         { 24 bottom }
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
  private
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
    FViewQuad: TXSpaceQuad;                      { E8 }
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
    FAddedCount: Integer;                        { 194 }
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
  protected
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
    procedure CullSectors(var rci: TRenderContextInfo);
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
  vXSPShaderBatches: Integer = 0;     { 8FA708 }
  vXSPShaderItems: Integer = 0;       { 8FA70C }
  vXSPObjects: Integer = 0;           { 8FA710 }

implementation

uses
  gl, OSWState, XGameObject, XDecal, XShadowMap, XLightShader, XViewFrustum, XWaterShader, XWater, XRenderPool;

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

function VectorLength(const V: TAffineVector): Single;              { 4A31FC }
begin
  Result := Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
end;

procedure NormalizeVector(var V: TAffineVector);                   { 4A328C }
var
  L: Single;
begin
  L := Sqrt(V[0] * V[0] + V[1] * V[1] + V[2] * V[2]);
  if L <> 0 then
  begin
    L := 1 / L;
    V[0] := V[0] * L; V[1] := V[1] * L; V[2] := V[2] * L;
  end;
end;

function VectorScale(const V: TAffineVector; F: Single): TAffineVector; { 4A368C }
begin
  Result[0] := V[0] * F; Result[1] := V[1] * F; Result[2] := V[2] * F;
end;

function VectorDistance(const A, B: TAffineVector): Single;         { 4A3910 }
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;

function VectorDistance2(const A, B: TVector): Single;              { 4A396C (W ignored) }
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

function VectorDistance2Affine(const A: TVector; const B: TAffineVector): Single;
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

function PlaneEvaluateDistance(const Plane: TVector; const P: TAffineVector): Single; { 4A582C }
begin
  Result := (Plane[0] * P[0] + Plane[1] * P[1] + Plane[2] * P[2] + Plane[3]) /
    Sqrt(Plane[0] * Plane[0] + Plane[1] * Plane[1] + Plane[2] * Plane[2]);
end;

function PointPlaneDistance(const P, PlanePoint, PlaneNormal: TAffineVector): Single; { 4A5954 }
begin
  Result := (P[0] - PlanePoint[0]) * PlaneNormal[0] + (P[1] - PlanePoint[1]) * PlaneNormal[1] +
    (P[2] - PlanePoint[2]) * PlaneNormal[2];
end;

function PointSegmentClosestPoint(const P, S0, S1: TAffineVector): TAffineVector; { 4A5A20 }
var
  D, W: TAffineVector;
  C1, C2, T: Single;
begin
  D := VectorSubtract(S1, S0);
  W := VectorSubtract(P, S0);
  C1 := W[0] * D[0] + W[1] * D[1] + W[2] * D[2];
  if C1 <= 0 then
    Result := S0
  else
  begin
    C2 := D[0] * D[0] + D[1] * D[1] + D[2] * D[2];
    if C2 <= C1 then
      Result := S1
    else
    begin
      T := C1 / C2;
      Result[0] := S0[0] + D[0] * T; Result[1] := S0[1] + D[1] * T; Result[2] := S0[2] + D[2] * T;
    end;
  end;
end;

function FloorInt(V: Single): Integer;                              { 4A698C (fistp, round-down mode) }
begin
  Result := Trunc(V);
  if Frac(V) < 0 then Dec(Result);
end;

function CeilInt(V: Single): Integer;                               { 4A6A6C }
begin
  Result := FloorInt(V);
  if V - Result > 0 then Inc(Result);
end;

function MinFloat(A, B: Single): Single;                            { 4A6B7C }
begin
  if A < B then Result := A else Result := B;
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

function SameValueEps(A, B, Epsilon: Single): Boolean;              { Math.SameValue 0x43A2F4 }
begin
  Result := Abs(A - B) <= Epsilon;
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
  Result := (Main.Min[0] < T.Max[0]) and (Main.Min[1] < T.Max[1]) and (Main.Min[2] < T.Max[2]) and
    (T.Min[0] < Main.Max[0]) and (T.Min[1] < Main.Max[1]) and (T.Min[2] < Main.Max[2]);
end;

{ OSWGeometryBB.BSphereContainsAABB 0x4C5628 <> scNoOverlap: the clipped centre (ClipToAABB 0x4C5720) lies closer
  than the radius }
function SphereOverlapsAABB(const Main: TXSpaceSphere; const Test: TXSpaceAABB): Boolean;
var
  C: TAffineVector;
begin
  C := Main.Center;
  if C[0] < Test.Min[0] then C[0] := Test.Min[0];
  if C[1] < Test.Min[1] then C[1] := Test.Min[1];
  if C[2] < Test.Min[2] then C[2] := Test.Min[2];
  if C[0] > Test.Max[0] then C[0] := Test.Max[0];
  if C[1] > Test.Max[1] then C[1] := Test.Max[1];
  if C[2] > Test.Max[2] then C[2] := Test.Max[2];
  Result := Sqr(C[0] - Main.Center[0]) + Sqr(C[1] - Main.Center[1]) + Sqr(C[2] - Main.Center[2]) <
    Sqr(Main.Radius);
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
  if (Det < EPSILON2) and (Det > -EPSILON2) then
  begin
    Result := False;
    Exit;
  end;
  InvDet := 1 / Det;
  TVec := VectorSubtract(RayStart, P1);
  U := (TVec[0] * PVec[0] + TVec[1] * PVec[1] + TVec[2] * PVec[2]) * InvDet;
  if (U < 0) or (U > 1) then
    Result := False
  else
  begin
    QVec := VectorCrossProduct(TVec, V1);
    V := (RayVector[0] * QVec[0] + RayVector[1] * QVec[1] + RayVector[2] * QVec[2]) * InvDet;
    Result := (V >= 0) and (U + V <= 1);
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
  Result := Sqr(X1 - X2) + Sqr(Y1 - Y2) <= Sqr(R1 + R2);
end;

{ XMath 0x50FF64: the circle (X, Y, Radius) meets the rectangle: its centre lies in the rectangle's quad (XMath
  0x50EF78 = 1), or one of the four edges is closer than Radius (OSWGeometry PointSegmentDistance 0x4A5AD4).
  The native builds the quad's corners from the record pairs (0,4) (4,8) (8,C) (C,0) as (x, 0, z). }
function CircleIntersectsRect(const R: TXSpaceRect; X, Y, ARadius: Single): Boolean;
var
  F: array[0..3] of Single;
  C: array[0..3] of TAffineVector;
  P, T: TAffineVector;
  I: Integer;
begin
  F[0] := R.Left; F[1] := R.Top; F[2] := R.Right; F[3] := R.Bottom;
  for I := 0 to 3 do
    C[I] := AffineVectorMake(F[I], 0, F[(I + 1) mod 4]);
  Result := PointInRect(R, X, Y);  // PORT: XMath 0x50EF78 point-in-quad (area test) approximated by the box test
  if Result then Exit;
  P := AffineVectorMake(X, 0, Y);
  for I := 0 to 3 do
  begin
    T := PointSegmentClosestPoint(P, C[I], C[(I + 1) mod 4]);
    if VectorDistance(P, T) < ARadius then
    begin
      Result := True;
      Exit;
    end;
  end;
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

{ OSWState: the render state cache rci.GLStates (TOSWStateCache) }
procedure StateEnable(States: TObject; State: Integer);                      begin end; { PORT: boundary OSWState 0x88EF90 }
procedure StateDisable(States: TObject; State: Integer);                     begin end; { PORT: boundary OSWState 0x88EFE8 }
procedure StateSet(States: TObject; State: Integer; Value: Boolean);         begin end; { PORT: boundary OSWState 0x88F0E0 }
procedure StateResetTexture(States: TObject; Value: Integer);                begin end; { PORT: boundary OSWState 0x88F148 }
procedure StateApplyShader(States: TObject; Shader: TObject; var rci: TRenderContextInfo; Sender: TObject);
begin end; { PORT: boundary OSWState 0x88F1B8 }
procedure StateUnApplyShader(States: TObject; Shader: TObject; var rci: TRenderContextInfo);
begin end; { PORT: boundary OSWState 0x88F244 }
procedure StateResetBlending(States: TObject);                               begin end; { PORT: boundary OSWState 0x88F7BC }
procedure StateSetActiveTexture(States: TObject; Value: Byte);               begin end; { PORT: boundary OSWState 0x88FAF8 }
procedure StateSetAlphaFunction(States: TObject; Func: Byte; Ref: Single);  begin end; { PORT: boundary OSWState 0x88FB34 }
procedure StateSetBlendFunc(States: TObject; Src, Dst: Integer);            begin end; { PORT: boundary OSWState 0x88FC8C }

function StateEnabled(States: TObject; State: Integer): Boolean;              { State in TOSWStateCache.+8C }
begin
  Result := False; { PORT: boundary OSWState field +8C }
end;

procedure StateGetBlendFunc(States: TObject; var Src, Dst: Integer);        { +150 / +154 }
begin
  Src := 0; Dst := 0; { PORT: boundary OSWState fields +150/+154 }
end;

procedure StateGetAlphaFunction(States: TObject; var Func: Byte; var Ref: Single); { +128 / +12C }
begin
  Func := 0; Ref := 0; { PORT: boundary OSWState fields +128/+12C }
end;

function StateRenderMode(States: TObject): Integer;                          { +110 }
begin
  Result := 0; { PORT: boundary OSWState field +110 }
end;

function StateShaderFlags(States: TObject): Integer;                         { +108 (set: bit 2 shader bindings) }
begin
  Result := 0; { PORT: boundary OSWState field +108 }
end;

function StateActiveTexture(States: TObject): Byte;                          { +114 }
begin
  Result := 0; { PORT: boundary OSWState field +114 }
end;

{ XCollisionInertia: the collision object of a child }
procedure CollisionAddContact(Collision: TObject; Other: TOSWBaseSceneObject);
begin end; { PORT: boundary XCollisionInertia 0x82C86C }

function CollisionPending(Collision: TObject): Boolean;
begin
  Result := False; { PORT: boundary XCollisionInertia field +8D }
end;

procedure CollisionFlush(Collision: TObject);
begin end; { PORT: boundary XCollisionInertia 0x82CF18 }

{ XProject 0x716420: project a screen point through the projector }
function ProjectScreenPoint(Projector: TObject; X, Y: Integer): TAffineVector;
begin
  FillChar(Result, SizeOf(Result), 0); { PORT: boundary XProject 0x716420 }
end;

{ OSWScene: the scene's current buffer (scene +50) and its routines }
function SceneBuffer(Scene: TObject): TObject;
begin
  Result := nil; { PORT: boundary OSWScene (TOSWScene +50 current buffer) }
end;

procedure SceneBufferSetDepthLists(Scene: TObject; Objects: TPersistentObjectList; Distances: TSingleList);
begin end; { PORT: boundary OSWScene (TOSWSceneBuffer +1A4 / +1A8) }

function BufferScreenToWorld(Buffer: TObject; X, Y: Integer): TAffineVector;
begin
  FillChar(Result, SizeOf(Result), 0); { PORT: boundary OSWScene 0x4D1B94 }
end;

function SceneBufferProject(Buffer: TObject; const V: TVector): TAffineVector;
begin
  FillChar(Result, SizeOf(Result), 0); { PORT: boundary OSWScene (TOSWSceneBuffer.WorldToScreen) }
end;

function SceneBufferHeight(Buffer: TObject): Integer;
begin
  Result := 0; { PORT: boundary OSWScene (TOSWSceneBuffer.Height) }
end;

{ XWater: the water manager of the world (shadow map owner +58 / +B4 / +E0) }
function WaterManager(Partition: TXSpacePartition): TObject;
begin
  Result := nil; { PORT: boundary XWater (TXWaterManager of the world) }
end;

function WaterLevel(Water: TObject): Integer;
begin
  Result := 0; { PORT: boundary XWater TXWaterManager +4 }
end;

function WaterShaderOf(Water: TObject): TObject;
begin
  Result := nil; { PORT: boundary XWater TXWaterManager +10 (TXWaterShader) }
end;

function WaterStamp(Water: TObject): Integer;
begin
  Result := 0; { PORT: boundary XWater TXWaterManager +1C }
end;

procedure SetWaterStamp(Water: TObject; Value: Integer);
begin end; { PORT: boundary XWater TXWaterManager +1C }

procedure WaterBeginRender(Water: TObject; Sender: TObject; var rci: TRenderContextInfo);
begin end; { PORT: boundary XWater 0x8520A8 }

procedure WaterEndRender(Water: TObject; Sender: TObject; var rci: TRenderContextInfo);
begin end; { PORT: boundary XWater 0x85224C }

function WaterReflectionCount: Integer;
begin
  Result := 0; { PORT: boundary global 0x8FAB8C (pointer 0x8FCBE4) }
end;

{ OSWImposter / XLODActor / XMeshObjectsLibrary }
procedure ImposterRenderPool(Partition: TXSpacePartition; var rci: TRenderContextInfo; Item: TObject);
begin end; { PORT: boundary OSWImposter (pool callback 0x825E34) }

procedure LODActorBatchRender(Item: TObject; var rci: TRenderContextInfo);
begin end; { PORT: boundary XLODActor / XMeshObjectsLibrary (pool callbacks 0x826EB8, 0x8275DC) }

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

{ ---------------------------------------------------------------------------------------------------------------
  TXSpaceChild }

constructor TXSpaceChild.Create(APartition: TXSpacePartition; ASceneObject: TOSWBaseSceneObject); { 81F3EC }
begin
  inherited Create;
  FPartition := APartition;
  FSceneObject := ASceneObject;
  FSceneObject.OnStructureChanged := SceneObjectChanged;          { scene object +88 }
  FSceneObject.OnTransformationChanged := SceneObjectChanged;     { scene object +80 }
  FSectors := TPersistentObjectList.Create;
  FSectors.OwnsItems := False;
  FRenderStamp := 0;
  FField0976 := 0;
  FField0162 := False;
  FContacts := TPersistentObjectList.Create;
  FContacts.OwnsItems := False;
  FSceneObject.SpaceChild := Self;                                { scene object +98 }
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
  FSceneObject.SpaceChild := nil;
  Invalidate(True);
  FSectors.Free;
  FSceneObject.OnTransformationChanged := nil;
  FSceneObject.OnStructureChanged := nil;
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
      FSceneObject.Scale.Sub_00890D28(Scale);                     { TOSWCoordinates: affine copy }
      for I := 0 to 2 do
        if Scale[I] <> 0 then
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
    FSceneObject.Sub_004CA7B8(Result);            { local bounding box (8 corners) }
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
  Result := (A[0] = B[0]) and (A[1] = B[1]) and (A[2] = B[2]);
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
  if Value <> FRadius then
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
  X0 := FloorInt((B.Min[G.FColumnAxis] + HX) / G.FSectorWidth);
  Y0 := FloorInt((B.Min[G.FRowAxis] + HY) / G.FSectorHeight);
  X1 := FloorInt((B.Max[G.FColumnAxis] + HX) / G.FSectorWidth);
  Y1 := FloorInt((B.Max[G.FRowAxis] + HY) / G.FSectorHeight);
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
  if TXShadowMap(World).TerrainBorderEnabled and TXShadowMap(World).TerrainBorderExtend then
  begin
    if FBorderRect.Left <> cBigSentinel then
      Result := FBorderRect
    else
    begin
      CX := CenterX;
      CY := CenterY;
      Margin := TXShadowMap(World).TerrainBorderMargin;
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
        if (not GameObjectsOnly) or (Player = nil) or (Pointer(TXGameObject(C.FSceneObject).Player) = Player) then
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
        if (Player = nil) or ((Player <> nil) and (TObject(G.Player) = Player)) then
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

