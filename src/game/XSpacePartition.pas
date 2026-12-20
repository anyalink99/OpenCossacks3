unit XSpacePartition;

// Spatial grid layout and world-to-cell conversions observed in the native unit.
interface

uses OSWTexture, OSWVectorTypes, OSWScene, OSWGeometry, OSWGeometryBB, OSWPersistentClasses, XMath, Classes, XRenderPool, XShaderLOD, OSWVectorLists, OSWState, OSWMisc, XTypes;

type
  TXSpacePartitionAxis = (spaX, spaY, spaZ); // @size $01
  TXSpacePartitionRenderMode = (sprmNoVisibilityCulling, sprmVisibilityCulling,
    sprmObjectBasedVisibilityCulling); // @size $01
  TXSpacePartitionProgressMode = (sppmNone, sppmFullList, sppmVisibledList); // @size $01
  TXSpacePartitionIntersectMode = (spimAABB, spimPoint); // @size $01
  TXSpacePartition = class;
  TXSpaceSector = class;
  TXSpaceChild = class;
  TPartitionEvent = procedure of object;
  TXCollidedEvent = procedure(obj1, obj2: TOSWBaseSceneObject) of object;
  TXUncollidedEvent = procedure(obj1, obj2: TOSWBaseSceneObject) of object;
  TXSpaceChange = procedure(child: TXSpaceChild; oldMinX, oldMinY, oldMaxX, oldMaxY: Integer) of object;

  TXSpaceChild = class(TObject) // @size $80
  public
    function GetSpaceSector(Index: Integer): TXSpaceSector; // @unbound
    function IndexOfSpaceSector(Sector: TXSpaceSector): Integer; // @unbound
    procedure SetSpaceSector(Index: Integer; Sector: TXSpaceSector; NotifySector: Boolean); // @unbound
    procedure IncludeToSpaceSector(Sector: TXSpaceSector; NotifySector: Boolean); // @unbound
    function CountOfSpaceSectors: Integer; // @unbound
    procedure IncludeToCollidedObjects(Other: TXSpaceChild); // @unbound
    function Blended: Boolean; // @unbound
    function Visible: Boolean; // @unbound
    function PositionX: Single; // @unbound
    function PositionY: Single; // @unbound
    procedure Assign(Source: TXSpaceChild); // @unbound
    function BoundingBoxTransformed: TBoundingBox; // @addr $81F95C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCustAABBforSP: Boolean; // @addr $81FFC4
  public
    FPartition: TXSpacePartition; // @offset $04
    FSectors: TPersistentObjectList; // @offset $08
    FSceneObject: TOSWBaseSceneObject; // @offset $0C
    FRenderStamp: Integer; // @offset $10
    FUpdateStamp: Integer; // @offset $14
    FCellMinX: Integer; // @offset $18
    FCellMinY: Integer; // @offset $1C
    FCellMaxX: Integer; // @offset $20
    FCellMaxY: Integer; // @offset $24
    FCollisionEnabled: Boolean; // @offset $28
    FContacts: TPersistentObjectList; // @offset $2C
    FBoundingMode: TXCollisionBoundingMode; // @offset $30
    FBoundingData: TXCollisionBoundingData; // @offset $31
    FBoundingSpace: TXCollisionBoundingSpace; // @offset $32
    FBounds: TAABB; // @offset $34
    FRadius: Single; // @offset $4C
    FCollisionMargin: Single; // @offset $50
    FNearRenderGroup: TXRenderPoolItem; // @offset $54
    FFarRenderGroup: TXRenderPoolItem; // @offset $58
    FRenderCallbacks: TXRenderShaderLODList; // @offset $5C
    FViewDistance: Single; // @offset $60
    FOnDestroy: TNotifyEvent; // @offset $68
    FCollisionObject: Pointer; // @offset $70
    FCollisionStamp: Integer; // @offset $74
    FPriority: Integer; // @offset $78
    FFlags: TXSpaceChildOptions; // @offset $7C
    {$IFDEF FPC}
    FIsGameObject: Boolean;
    FIsDecal: Boolean;
    FCachedInsideFrustum: Boolean;
    {$ENDIF}
    function CountOfCollidedObjects: Integer; // @addr $81FBC4
    function GetCollidedObject(Index: Integer): TXSpaceChild; // @addr $81FBCC
    function CollisionAxisAlignedBoundingBox: TAABB; // @addr $81F82C
    function CollisionAxisAlignedBoundingBoxOffsetted: TAABB; // @addr $81F858
    function CollisionBoundingSphere: TBSphere; // @addr $81F87C
    function CollisionBoundingSphereRadius: Single; // @addr $81F8A4
    function CollisionChildRect: TXFloatRect; // @addr $81F8C4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function AxisAlignedBoundingBox: TAABB; // @addr $81F930
    function AbsolutePositionX: Single; // @addr $81FA30
    function AbsolutePositionY: Single; // @addr $81FA54
    procedure UpdateCollidedObjects; // @addr $820058
    procedure ExcludeFromSpaceSector(Sector: TXSpaceSector; NotifySector: Boolean); // @addr $81FA78
    procedure Update; // @addr $8202A0
    function GetNoSPCull: Boolean; // @addr $820028
    procedure SetCustTransformed(val: Boolean); // @addr $820030
    function GetCustTransformed: Boolean; // @addr $820050
    procedure SetCustAABBforSP(Value: Boolean); // @addr $81FF94
    function GetCameraCollider: Boolean; // @addr $81FFE0
    procedure SetCameraCollider(Value: Boolean); // @addr $81FFCC
    procedure SetNoSPCull(Value: Boolean); // @addr $81FFE8
    procedure SetCollisionDetection(Value: Boolean); // @addr $81FDCC
    procedure SetCollisionDetectionNoCollide(Value: Boolean); // @addr $81FE20
    procedure SaveToBinStream(Stream: TStream); // @addr $81FCD8
    procedure LoadFromBinStream(Stream: TStream); // @addr $81FBD8
    procedure ClearFromSpaceSectors(NotifySectors: Boolean); // @addr $81FAA0
    procedure ExcludeFromCollidedObjects(Other: TXSpaceChild); // @addr $81FB4C
    procedure ClearCollidedObjects; // @addr $81FB94
    procedure SetCollisionBoundingMode(Value: TXCollisionBoundingMode); // @addr $81FE6C
    procedure SetCollisionBoundingData(Value: TXCollisionBoundingData); // @addr $81FE94
    procedure SetCollisionBoundingSpace(Value: TXCollisionBoundingSpace); // @addr $81FEBC
    procedure SetCollisionCustomBoundingAABB(const Value: TAABB); // @addr $81FEE4
    procedure SetCollisionCustomBoundingSphere(Value: Single); // @addr $81FF38
    procedure SetCustAABBforSPDirect(Value: Boolean); // @addr $81FF74
    procedure StructureChanged(Sender: TObject); // @addr $81F3DC
    procedure TransformationChanged(Sender: TObject); // @addr $81F3E4
    constructor Create(Partition: TXSpacePartition; SceneObject: TOSWBaseSceneObject); // @addr $81F3EC
    destructor Destroy; override; // @addr $81F54C
    function BarycenterSqrDistanceTo(const Point: TVector): Single; // @addr $81F818
    procedure Render(var RCI: TRenderContextInfo); // @addr $81F5EC
    procedure RenderIM(var RCI: TRenderContextInfo); // @addr $81F680
    procedure RenderHighLOD(var RCI: TRenderContextInfo); // @addr $81F6F8
    procedure RenderLowLOD(var RCI: TRenderContextInfo); // @addr $81F774
    procedure Progress(const Times: TProgressTimes); // @addr $81F7F0
  end;

  TXSpaceSector = class(TPersistentObjectList) // @size $60
  public
    procedure Assign(Source: TXSpaceSector); // @unbound
    function GetCollisionDetection: Boolean; // @unbound
    function IndexOfSpaceChild(Child: TXSpaceChild): Integer; // @unbound
    procedure IncludeSpaceChild(Child: TXSpaceChild; NotifyChild: Boolean); // @unbound
    procedure SetSpaceChild(Index: Integer; Child: TXSpaceChild; NotifyChild: Boolean); // @unbound
    procedure AddSpaceGroupToList(Objects: TPersistentObjectList); overload; // @unbound
  public
    FPartition: TXSpacePartition; // @offset $1C
    FCellX: Integer; // @offset $20
    FCellY: Integer; // @offset $24
    FInsideFrustum: Boolean; // @offset $28
    FProgressEnabled: Boolean; // @offset $29
    FCollisionCount: Integer; // @offset $2C
    FInterestCount: Integer; // @offset $30
    FRenderStamp: Integer; // @offset $34
    FCachedX: Single; // @offset $38
    FCachedY: Single; // @offset $3C
    FRect: TXFloatRect; // @offset $40
    FExtendedRect: TXFloatRect; // @offset $50
    {$IFDEF FPC}
    FColliders: TPersistentObjectList;
    {$ENDIF}
    function GetPositionX: Single; // @addr $8206C0
    function GetPositionY: Single; // @addr $82075C
    function GetRectExtents: TXFloatRect; // @addr $8207F8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetRectBorderExtents: TXFloatRect; // @addr $8208A4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure AddSpaceChildrenToList(List: TPersistentObjectList); overload; // @addr $820C10
    function GetMinX: Single; // @addr $820B0C
    function GetMaxX: Single; // @addr $820B2C
    function GetMinY: Single; // @addr $820B4C
    function GetMaxY: Single; // @addr $820B6C
    procedure ExcludeSpaceChild(Child: TXSpaceChild; NotifyChild: Boolean); // @addr $820B94
    procedure ClearSpaceChildren(NotifyChildren: Boolean); // @addr $820BD4
    procedure SetNotifyCount(Value: Integer); // @addr $820B8C
    constructor Create(Partition: TXSpacePartition); // @addr $820600
    destructor Destroy; override; // @addr $820690
    procedure DoProgress(const Times: TProgressTimes); // @addr $8214B0
    function PrepareSpaceChildren(Material: TOSWLibMaterial): TOSWLibMaterial; // @unbound
    function GetSpaceChild(Index: Integer): TXSpaceChild; // @addr $820BCC
    procedure AddSpaceChildrenToList(Objects: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); overload; // @addr $820C18 @identity AddFilteredSpaceChildrenToList
    procedure AddSpaceGroupToList(Objects: TPersistentObjectList; Owner: TObject); overload; // @addr $820CA0 @identity AddSpaceGroupToListByOwner
    procedure RenderChildrenLowLOD(var RCI: TRenderContextInfo); // @addr $821410
    procedure RenderWCDHighLOD(var RCI: TRenderContextInfo); // @addr $821460
    procedure RenderChildrenIM(var RCI: TRenderContextInfo); // @addr $82121C
    procedure RenderChildren(var RCI: TRenderContextInfo); // @addr $821060
    procedure RenderChildrenHighLOD(var RCI: TRenderContextInfo); // @addr $821254
    procedure HBRenderChildren(var RCI: TRenderContextInfo); // @addr $820D38
    procedure HRenderChildren(var RCI: TRenderContextInfo); // @addr $820E9C
    procedure HRenderWCD(var RCI: TRenderContextInfo); // @addr $820F74
  end;

  TXSpacePartition = class(TOSWBaseSceneObject) // @size $1E0
  public
    procedure SetWidth(Value: Single); // @unbound
    procedure SetHeight(Value: Single); // @unbound
    procedure SetStepX(Value: Single); // @unbound
    procedure SetStepY(Value: Single); // @unbound
    procedure SetDirAxis(Value: TXSpacePartitionAxis); // @unbound
    procedure SetUpAxis(Value: TXSpacePartitionAxis); // @unbound
    procedure SetProgressMode(Value: TXSpacePartitionProgressMode); // @unbound
    procedure SetSpaceSectorByIndex(Column, Row: Integer; Value: TXSpaceSector); // @unbound
    procedure SetSpaceSectorByPosition(X, Y: Single; Value: TXSpaceSector); // @unbound
    procedure CreateSpaceChildren; // @unbound
    procedure DestroySpaceChildren; // @unbound
    function GetSpaceChild(Index: Integer): TXSpaceChild; overload; // @unbound
    function GetSpaceChild(Obj: TOSWBaseSceneObject): TXSpaceChild; overload; // @unbound @identity GetSpaceChildByObject
    procedure GetGroupInCircle(X, Y, Radius: Single; Objects: TPersistentObjectList; Owner: TObject); overload; // @unbound @identity GetGroupInCircleByOwner
    procedure GetGroupInCircle(X, Y, Radius: Single; Objects: TPersistentObjectList); overload; // @unbound
    procedure GetGroupInPoint(X, Y: Single; Objects: TPersistentObjectList; Owner: TObject); // @unbound
    procedure RenderDirectChildrenLowLOD(var RCI: TRenderContextInfo); // @unbound
    procedure AddToSortObjList(Obj: TOSWBaseSceneObject; Distance: Single); // @unbound
    procedure DeletePlayerChildren; // @unbound
    function IndexDestroyList(Obj: TObject): Integer; // @unbound
    function Blended: Boolean; override; // @addr $8283AC @slot $48
    procedure RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo); override; // @addr $82825C @slot $9C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $82839C @slot $90
    procedure BuildListVisibleDebug(var RCI: TRenderContextInfo); // @addr $822480
    procedure DoHorizonRender(var RCI: TRenderContextInfo); // @addr $825714
    procedure ResetSpacePartition; // @addr $822BF8
    function FindUniqueIDByGameObject(Obj: TOSWBaseSceneObject): Integer; // @addr $8284F4
    function GetGameObjectByUniqueID(ID: Integer): TOSWBaseSceneObject; // @addr $828528
  public
    FProject: TObject; // @offset $A0
    FColumns: Integer; // @offset $A4
    FRows: Integer; // @offset $A8
    FWidth: Single; // @offset $AC
    FHeight: Single; // @offset $B0
    FCellWidth: Single; // @offset $B4
    FCellHeight: Single; // @offset $B8
    FSectors: array of array of TXSpaceSector; // @offset $BC
    FSpatialChildren: TPersistentObjectList; // @offset $C0
    FPending: TPersistentObjectList; // @offset $C4
    FMinColumn: Integer; // @offset $C8
    FMinRow: Integer; // @offset $CC
    FMaxColumn: Integer; // @offset $D0
    FMaxRow: Integer; // @offset $D4
    FFarMinColumn: Integer; // @offset $D8
    FFarMinRow: Integer; // @offset $DC
    FFarMaxColumn: Integer; // @offset $E0
    FFarMaxRow: Integer; // @offset $E4
    FVisibleQuad: TQuad; // @offset $E8
    FFarQuad: TQuad; // @offset $118
    FProgressMode: TXSpacePartitionProgressMode; // @offset $148
    FVisibilityCulling: TXSpacePartitionRenderMode; // @offset $149
    FShowGrid: Boolean; // @offset $14A
    FHorizontalAxis: TXSpacePartitionAxis; // @offset $14B
    FVerticalAxis: TXSpacePartitionAxis; // @offset $14C
    FAxisX: Byte; // @offset $14D
    FAxisY: Byte; // @offset $14E
    FRenderStamp: Integer; // @offset $150
    FUpdateStamp: Integer; // @offset $154
    FSortedChildren: TPersistentObjectList; // @offset $158
    FSortDistances: TSingleList; // @offset $15C
    FSorting: Boolean; // @offset $160
    FEvent168: TPartitionEvent; // @offset $168
    FEvent170: TPartitionEvent; // @offset $170
    FRenderEvent: TDirectRenderEvent; // @offset $178
    FEvent180: TPartitionEvent; // @offset $180
    FOnSectorsChanged: TXSpaceChange; // @offset $188
    FUniqueObjects: TPersistentObjectList; // @offset $190
    FUniqIdCounter: Integer; // @offset $194
    FUniqNullIndex: Integer; // @offset $198
    FUseUniqNullIndex: Boolean; // @offset $19C
    FNearPools: TXRenderPoolCollection; // @offset $1A0
    FFarPools: TXRenderPoolCollection; // @offset $1A4
    FShaderPools: TXRenderShaderLODPoolCollection; // @offset $1A8
    FExtraPools: TXRenderPoolCollection; // @offset $1AC
    FExtraShaderPools: TXRenderShaderLODPoolCollection; // @offset $1B0
    FVisibleChildren: TPersistentObjectList; // @offset $1B4
    FVisibleIndices: TIntegerList; // @offset $1B8
    FCollisionStamp: Integer; // @offset $1BC
    FRenderChildren: TPersistentObjectList; // @offset $1C0
    FOverlayPool: TXRenderPoolItem; // @offset $1C4
    FReflectionPool: TXRenderPoolItem; // @offset $1C8
    FDeferredShaderPool: TXRenderPoolItem; // @offset $1CC
    FDeferredShader: TXShaderPoolItem; // @offset $1D0
    FVisibilityHeightMargin: Single; // @offset $1D4
    FQueryChildren: TPersistentObjectList; // @offset $1D8
    FDestructionQueue: TPersistentObjectList; // @offset $1DC
    {$IFDEF FPC}
    FHalfWidth: Single;
    FHalfHeight: Single;
    {$ENDIF}
    procedure GetChildrenInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList); overload; // @addr $822F50
    procedure GetChildrenInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); overload; // @unbound
    procedure GetChildrenInCircle(X, Y, Radius: Single; List: TPersistentObjectList); overload; // @addr $8231C0
    procedure GetChildrenInPoint(X, Y: Single; List: TPersistentObjectList); overload; // @addr $8233F4
    procedure GetChildrenInPoint(X, Y: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); overload; // @unbound
    function PositionXToIndexSectorArray(X: Single): Integer; // @addr $822048
    function PositionYToIndexSectorArray(Y: Single): Integer; // @addr $8220C4
    function IndexToPositionX(Column: Integer): Single; // @addr $822140
    function IndexToPositionY(Row: Integer): Single; // @addr $8221B0
    procedure GetMinMaxPosition(var X1, Y1, X2, Y2: Single); // @addr $822220
    function IsValidIndexXSectorArray(Column: Integer): Boolean; // @addr $822274
    function IsValidIndexYSectorArray(Row: Integer): Boolean; // @addr $822288
    function GetSpaceSectorByPosition(X, Y: Single): TXSpaceSector; // @addr $82229C
    function GetSpaceSectorByIndex(Column, Row: Integer): TXSpaceSector; // @addr $8222C8
    procedure SetUseUniqNullIndex(const val: Boolean); // @addr $82202C
    procedure PrepareSpaceChildren; // @addr $828254
    procedure LogSpaceChildren(const FileName: AnsiString); // @unbound
    procedure AddToDestroyList(Obj: TObject); // @addr $828728
    procedure ClearUniqList; // @addr $828630
    procedure DoUnCollided(First, Second: TOSWBaseSceneObject); // @addr $8284EC
    procedure ChangeUniqIDIndex(Obj: TOSWBaseSceneObject; ID: Integer); // @addr $828694
    procedure ResetUniqCounter; // @addr $828450
    procedure ClearDestroyList; // @addr $828750
    function AddSpaceChild(Child: TOSWBaseSceneObject): TXSpaceChild; // @addr $822398
    function InsertSpaceChild(Index: Integer; Child: TOSWBaseSceneObject): TXSpaceChild; // @addr $822408
    procedure RemoveSpaceChild(Child: TOSWBaseSceneObject; KeepChildren: Boolean); // @addr $82243C
    procedure DeleteSpaceChildren; // @addr $8223C4
    procedure DoCollided(First, Second: TOSWBaseSceneObject); // @addr $8284E4
    function AddGameObjectToUniqList(Obj: TOSWBaseSceneObject): Integer; // @addr $828554
    function AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @addr $8283B0 @slot $6C
    function AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @addr $8283B8 @slot $70
    procedure AddChild(Child: TOSWBaseSceneObject); override; // @addr $8283C0 @slot $74
    procedure DeleteChildren; override; // @addr $828400 @slot $78
    procedure Insert(Index: Integer; Child: TOSWBaseSceneObject); override; // @addr $828464 @slot $7C
    procedure Remove(Child: TOSWBaseSceneObject; KeepChildren: Boolean); override; // @addr $828488 @slot $80
    procedure RecreateSpaceChildren; // @addr $822300
    procedure UpdateSpaceChildren; // @addr $822338
    procedure DestroySectorArray; // @addr $8215C8
    procedure CreateSectorArray; // @addr $8214D8
    procedure SetSpacePartitionProperties(Width, Height, CellWidth, CellHeight: Single); // @addr $82167C
    function GetWidth: Single; // @addr $821FE4
    function GetHeight: Single; // @addr $821FF4
    function GetStepX: Single; // @addr $822004
    function GetStepY: Single; // @addr $822014
    procedure SetRenderMode(Value: TXSpacePartitionRenderMode); // @addr $822024
    constructor Create(AOwner: TComponent); override; // @addr $822910
    destructor Destroy; override; // @addr $822CA4
    procedure Assign(Source: TPersistent); override; // @addr $822E08
    procedure GetChildrenInCircle(X, Y, Radius: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); overload; // @addr $823A60 @identity GetFilteredChildrenInCircle
    procedure GetGroupInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList; Owner: TObject); // @addr $823CA4
    procedure GetGameObjectsInRadius(X, Y, Radius: Single; List: TPersistentObjectList; CollisionOnly, VisibleOnly: Boolean;
      Owner: TObject; RaceTag: Integer; SourcePlayer: TObject; Enemy, Ally, Neutral, NotEnemy, NotAlly, NotNeutral: Boolean); // @addr $823584
    procedure GetSpaceChildrenInPoint(X, Y: Single; List: TPersistentObjectList; Margin: Single); // @addr $8238CC
    procedure GetChildrenInFrustum(X1, Y1, X2, Y2: Integer; List: TPersistentObjectList; Owner: TObject); // @addr $8242A8
    procedure GetChildrenInQuadrangle(Quad: TQuad; List: TPersistentObjectList; Owner: TObject); // @addr $824778 @ida "void __userpurge $name(void *Self@<eax>, float *Quad@<edx>, void *List@<ecx>, void *Owner@<^0>);"
    procedure GetGroupsInQuadrangle(Quad: TQuad; List: TPersistentObjectList; Owner: TObject); // @addr $824A18 @ida "void __userpurge $name(void *Self@<eax>, float *Quad@<edx>, void *List@<ecx>, void *Owner@<^0>);"
    function BBRectIntersect(X1, Y1, X2, Y2: Integer; const Box: TBoundingBox; CheckEdges: Boolean): Boolean; // @addr $823FA0 @ida "bool __userpurge $name@<al>(void *Self@<eax>, int X1@<edx>, int Y1@<ecx>, int X2@<^12>, int Y2@<^8>, float *Box@<^4>, bool CheckEdges@<^0>);"
    procedure GetPickedObjectsInRayChilds(List: TPersistentObjectList; Start, Finish: TAffineVector); // @addr $821BB8 @ida "void __userpurge $name(void *Self@<eax>, void *List@<edx>, float *Start@<ecx>, float *Finish@<^0>);"
    procedure SortPickedObjectsByDistance(Objects: TPersistentObjectList; Origin: TAffineVector); // @addr $8216CC @ida "void __usercall $name(void *Self@<eax>, void *Objects@<edx>, float *Origin@<ecx>);"
    function IsChildInCircle(X, Y, Radius: Single; Owner: TObject; const Name: AnsiString): Boolean; // @addr $824DA0
    function IsDecalInCircle(X, Y, Radius: Single; const Name: AnsiString): Boolean; // @addr $824FF0
    procedure RenderDirectChildren(var RCI: TRenderContextInfo); // @addr $825228
    procedure RenderDirectChildrenHighLOD(var RCI: TRenderContextInfo); // @addr $825524
    procedure RenderDirectChildrenIM(var RCI: TRenderContextInfo); // @addr $8254E8
    procedure RenderDirectChildrenH(var RCI: TRenderContextInfo); // @addr $825418
    procedure GetPickedObjectsInRay(Objects: TPersistentObjectList; Start, Finish: TAffineVector); // @addr $82176C @ida "void __userpurge $name(void *Self@<eax>, void *Objects@<edx>, const TAffineVector *Start@<ecx>, const TAffineVector *Finish@<^0>);"

    procedure CalcMaxSpaceChildHeight; // @addr $82817C
    procedure DoRenderCliffPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $826740
    procedure RenderMeshPool(var RCI: TRenderContextInfo; Pool: TXRenderPoolItem); // @addr $826F88
    procedure DoRenderDecalPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $826DF0
    procedure DoRenderSortObjList(var RCI: TRenderContextInfo; SuspendShader: Boolean); // @addr $827814
    procedure RenderMeshPoolChildren(var RCI: TRenderContextInfo); // @addr $827688
    procedure RenderImpPoolCollection(var RCI: TRenderContextInfo); // @addr $825FE0
    procedure RenderShaderLODPool(var RCI: TRenderContextInfo; ShaderPool: TXShaderPoolItem; Pool: TXRenderPoolItem; Mode: Boolean); // @addr $826288
    procedure DoRenderMatPoolChild(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $82720C
    procedure DoRenderMatPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $82618C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $827908 @slot $98
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $828264 @slot $30
    procedure DoRenderMeshPoolChild(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $8275DC
    procedure DoRenderWaterMirrorTexture(var RCI: TRenderContextInfo); // @addr $826AD8
    procedure RenderMeshPoolCollection(var RCI: TRenderContextInfo); // @addr $826FA0
    procedure RenderShaderLODPoolCollection(var RCI: TRenderContextInfo; Mode: Boolean); // @addr $8263A0
    procedure RenderShaderLODPoolChildren(var RCI: TRenderContextInfo; Mode: Boolean); // @addr $8272E0
    procedure DoRenderImposterPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $825E34
    procedure DoRenderMeshPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $826EB8
    procedure DoRenderWaterReflectionObjects(var RCI: TRenderContextInfo); // @addr $826770
    procedure DoRenderWaterPool(var RCI: TRenderContextInfo; const Pool: TObject); // @addr $826B30
  end;

function CheckAABBvsAABBProj(A, B: TXSpaceChild): Boolean; // @addr $81EF34
function CheckAABBvsSphereProj(A, B: TXSpaceChild): Boolean; // @addr $81EF64
function CheckSpherevsSphereProj(A, B: TXSpaceChild): Boolean; // @addr $81EFB4
function CheckSpherevsAABBProj(A, B: TXSpaceChild): Boolean; // @addr $81F038
function CheckAABBvsAABBAbs(A, B: TXSpaceChild): Boolean; // @addr $81F088
function CheckAABBvsSphereAbs(A, B: TXSpaceChild): Boolean; // @addr $81F0B8
function CheckSpherevsSphereAbs(A, B: TXSpaceChild): Boolean; // @addr $81F0EC
function CheckSpherevsAABBAbs(A, B: TXSpaceChild): Boolean; // @addr $81F138
function DeltaCheckAABBvsAABBProj(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F16C
function DeltaCheckAABBvsSphereProj(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F1A4
function DeltaCheckSpherevsSphereProj(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F1F8
function DeltaCheckSpherevsAABBProj(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F284
function DeltaCheckAABBvsAABBAbs(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F2D8
function DeltaCheckAABBvsSphereAbs(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F310
function DeltaCheckSpherevsSphereAbs(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F34C
function DeltaCheckSpherevsAABBAbs(A, B: TXSpaceChild; Margin: Single): Boolean; // @addr $81F3A0
type
  TXCollisionChecker = function(obj1, obj2: TXSpaceChild): Boolean; // @size $04
  PXCollisionChecker = ^TXCollisionChecker;
  TXCollisionDeltaChecker = function(obj1, obj2: TXSpaceChild; fdelta: Single): Boolean; // @size $04
  PXCollisionDeltaChecker = ^TXCollisionDeltaChecker;

const
  cMinHeight: Byte = 0;
  cMaxHeight: Byte = 0;
  cCollisionCheckerProj: array[TXCollisionBoundingMode, TXCollisionBoundingMode] of TXCollisionChecker = ((CheckAABBvsAABBProj, CheckAABBvsSphereProj), (CheckSpherevsAABBProj, CheckSpherevsSphereProj)); // @addr $8FA6B4
  cCollisionCheckerAbs: array[TXCollisionBoundingMode, TXCollisionBoundingMode] of TXCollisionChecker = ((CheckAABBvsAABBAbs, CheckAABBvsSphereAbs), (CheckSpherevsAABBAbs, CheckSpherevsSphereAbs)); // @addr $8FA6C4
  cCollisionDeltaCheckerProj: array[TXCollisionBoundingMode, TXCollisionBoundingMode] of TXCollisionDeltaChecker = ((DeltaCheckAABBvsAABBProj, DeltaCheckAABBvsSphereProj), (DeltaCheckSpherevsAABBProj, DeltaCheckSpherevsSphereProj)); // @addr $8FA6D4
  cCollisionDeltaCheckerAbs: array[TXCollisionBoundingMode, TXCollisionBoundingMode] of TXCollisionDeltaChecker = ((DeltaCheckAABBvsAABBAbs, DeltaCheckAABBvsSphereAbs), (DeltaCheckSpherevsAABBAbs, DeltaCheckSpherevsSphereAbs)); // @addr $8FA6E4

var
  vImposterRenderCount: Integer = 0; // @addr $8FA6F4 @indirect $8FBD9C
  vImposterUniqCount: Integer = 0; // @addr $8FA6F8 @indirect $8FC93C
  vMeshPoolCount: Integer = 0; // @addr $8FA6FC @indirect $8FC4DC
  vMeshPoolTotalCount: Integer = 0; // @addr $8FA700 @indirect $8FBDB4
  vMeshPoolRenderCount: Integer = 0; // @addr $8FA704 @indirect $8FBC4C
  vMatPoolCount: Integer = 0; // @addr $8FA708 @indirect $8FBCC8
  vMatPoolTotalCount: Integer = 0; // @addr $8FA70C @indirect $8FC9CC
  vMatPoolRenderCount: Integer = 0; // @addr $8FA710 @indirect $8FC84C
  {$IFDEF FPC}
  { Set by the shadow map around its depth pass. Casters there are picked by
    the sun-stretched view quad alone: testing each one against the camera
    frustum dropped the shadow of a tree or building as soon as its base left
    the screen, while the shadow itself still lay well inside it. }
  gShadowCasterPass: Boolean = False;
  {$ENDIF}

implementation

uses XGameObject, XPlayer, XRace, XViewFrustum, XProject, Math, XDecal, SysUtils, OSWXOpenGL, XShadowMap, XLightShader, XLODActor, XMeshObjectsLibrary, XRenderer, XWater, OSWImposter, XBaseActor, XHorizonRender, XTerrainBorders, XCollisionInertia, OSWOpenGL, OSWApplicationFileIO, XFOWRender{$IFDEF FPC}{$IFNDEF LINUX}, Windows, OSWVectorFileObjects, XLODProxyActor, XObjectEffect, XGPUInstancer, XBatchRenderer, XDateTimeManager, XTrackPoint, XPortSettings, XScriptPerfTelemetry, OSWCadencer, XProperty{$ENDIF}{$ENDIF};

{$IFDEF FPC}
type
  TPersistentObjectListAccess = class(TPersistentObjectList);
  TSpaceSectorArray = array[0..$0FFFFFFF] of TXSpaceSector;
  PSpaceSectorArray = ^TSpaceSectorArray;

  TFastQuad2D = record
    Valid: Boolean;
    MinX, MaxX, MinZ, MaxZ: Single;
    HX, HZ: Single;
    NX, NZ, D, Ext, MaxD: array[0..3] of Single;
  end;

procedure FastListAdd(List: TPersistentObjectList; Item: TObject); inline;
var
  Acc: TPersistentObjectListAccess;
  Cnt: Integer;
begin
  Acc := TPersistentObjectListAccess(List);
  Cnt := Acc.FCount;
  if Cnt < Acc.FCapacity then
  begin
    Acc.FList^[Cnt] := Item;
    Acc.FCount := Cnt + 1;
  end
  else
    Acc.Add(Item);
end;

procedure FastAddShaderLODNormal(Callbacks: TXRenderShaderLODList; Dist2: Single; Child: TXSpaceChild); inline;
var
  LODs: TXShaderLODList;
  LODCount, K: Integer;
  Levels: PPointerObjectList;
  PoolItem: TXRenderPoolItem;
begin
  LODs := Callbacks.ShaderLODs;
  if (Dist2 >= LODs.MinDist2) and (Dist2 < LODs.MaxDist2) then
  begin
    LODCount := TPersistentObjectListAccess(Callbacks.Items).FCount;
    if LODCount = 1 then
    begin
      PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[0]).NormalPool);
      FastListAdd(PoolItem.Objects, Child);
    end
    else if LODCount > 1 then
    begin
      Levels := TPersistentObjectListAccess(LODs.Items).FList;
      K := TPersistentObjectListAccess(LODs.Items).FCount - 1;
      while K >= 0 do
      begin
        if Dist2 >= TXShaderLOD(Levels^[K]).MinDist2 then
        begin
          PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[K]).NormalPool);
          FastListAdd(PoolItem.Objects, Child);
          Break;
        end;
        Dec(K);
      end;
    end;
  end;
end;

procedure FastAddShaderLODIM(Callbacks: TXRenderShaderLODList; Dist2: Single; Child: TXSpaceChild); inline;
var
  LODs: TXShaderLODList;
  LODCount, K: Integer;
  Levels: PPointerObjectList;
  PoolItem: TXRenderPoolItem;
begin
  LODs := Callbacks.ShaderLODs;
  if (Dist2 >= LODs.MinDistIM2) and (Dist2 < LODs.MaxDistIM2) then
  begin
    LODCount := TPersistentObjectListAccess(Callbacks.Items).FCount;
    if LODCount = 1 then
    begin
      if not TXShaderLOD(TPersistentObjectListAccess(LODs.Items).FList^[0]).NoRenderInIMMode then
      begin
        PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[0]).IMPool);
        FastListAdd(PoolItem.Objects, Child);
      end;
    end
    else if LODCount > 1 then
    begin
      Levels := TPersistentObjectListAccess(LODs.Items).FList;
      K := TPersistentObjectListAccess(LODs.Items).FCount - 1;
      while K >= 0 do
      begin
        if Dist2 >= TXShaderLOD(Levels^[K]).MinDistIM2 then
        begin
          if not TXShaderLOD(Levels^[K]).NoRenderInIMMode then
          begin
            PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[K]).IMPool);
            FastListAdd(PoolItem.Objects, Child);
          end;
          Break;
        end;
        Dec(K);
      end;
    end;
  end;
end;

function HasAnyPoolObjects(Pools: TXRenderPoolCollection): Boolean; inline;
var
  I: Integer;
  ItemsPtr: PPointerObjectList;
begin
  ItemsPtr := TPersistentObjectListAccess(Pools.Items).FList;
  for I := TPersistentObjectListAccess(Pools.Items).FCount - 1 downto 0 do
    if TPersistentObjectListAccess(TXRenderPoolItem(ItemsPtr^[I]).Objects).FCount > 0 then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;

function HasAnyShaderLODObjects(Group: TXShaderPoolCollection): Boolean; inline;
var
  J, I: Integer;
  GroupItems, PoolItems: PPointerObjectList;
  Pools: TXRenderPoolCollection;
begin
  GroupItems := TPersistentObjectListAccess(Group.Items).FList;
  for J := TPersistentObjectListAccess(Group.Items).FCount - 1 downto 0 do
  begin
    Pools := TXShaderPoolItem(GroupItems^[J]).Pools;
    PoolItems := TPersistentObjectListAccess(Pools.Items).FList;
    for I := TPersistentObjectListAccess(Pools.Items).FCount - 1 downto 0 do
      if TPersistentObjectListAccess(TXRenderPoolItem(PoolItems^[I]).Objects).FCount > 0 then
      begin
        Result := True;
        Exit;
      end;
  end;
  Result := False;
end;

procedure InitFastQuad2D(const Quad: TQuad; HalfCellW, HalfCellH: Single; out FQ: TFastQuad2D);
var
  EX, EZ: array[0..3] of Single;
  K, NextK, J: Integer;
  Cross, SignDir, Len2, InvLen, NX, NZ, DVal, Proj, MaxProj: Single;
  QX, QZ: Single;
begin
  FQ.Valid := False;
  FQ.HX := HalfCellW;
  FQ.HZ := HalfCellH;
  FQ.MinX := Quad[0][0];
  FQ.MaxX := Quad[0][0];
  FQ.MinZ := Quad[0][2];
  FQ.MaxZ := Quad[0][2];
  for K := 1 to 3 do
  begin
    QX := Quad[K][0];
    QZ := Quad[K][2];
    if QX < FQ.MinX then FQ.MinX := QX else if QX > FQ.MaxX then FQ.MaxX := QX;
    if QZ < FQ.MinZ then FQ.MinZ := QZ else if QZ > FQ.MaxZ then FQ.MaxZ := QZ;
  end;

  for K := 0 to 3 do
  begin
    NextK := (K + 1) and 3;
    EX[K] := Quad[NextK][0] - Quad[K][0];
    EZ[K] := Quad[NextK][2] - Quad[K][2];
  end;

  SignDir := 0.0;
  for K := 0 to 3 do
  begin
    NextK := (K + 1) and 3;
    Cross := EX[K] * EZ[NextK] - EZ[K] * EX[NextK];
    if Abs(Cross) < 1e-4 then
      Exit;
    if SignDir = 0.0 then
    begin
      if Cross > 0.0 then SignDir := 1.0 else SignDir := -1.0;
    end
    else if Cross * SignDir < 0.0 then
      Exit;
  end;

  for K := 0 to 3 do
  begin
    Len2 := EX[K] * EX[K] + EZ[K] * EZ[K];
    if Len2 < 1e-8 then
      Exit;
    InvLen := 1.0 / Sqrt(Len2);
    if SignDir > 0.0 then
    begin
      NX := -EZ[K] * InvLen;
      NZ := EX[K] * InvLen;
    end
    else
    begin
      NX := EZ[K] * InvLen;
      NZ := -EX[K] * InvLen;
    end;
    DVal := -(NX * Quad[K][0] + NZ * Quad[K][2]);
    FQ.NX[K] := NX;
    FQ.NZ[K] := NZ;
    FQ.D[K] := DVal;
    FQ.Ext[K] := Abs(NX) * HalfCellW + Abs(NZ) * HalfCellH;
    MaxProj := 0.0;
    for J := 0 to 3 do
    begin
      Proj := NX * Quad[J][0] + NZ * Quad[J][2] + DVal;
      if Proj > MaxProj then MaxProj := Proj;
    end;
    FQ.MaxD[K] := MaxProj;
  end;
  FQ.Valid := True;
end;

function FastQuadTestSector(const FQ: TFastQuad2D; CX, CZ: Single; out FullyInside: Boolean): Boolean; inline;
var
  Dist, Ext: Single;
begin
  Result := False;
  FullyInside := False;
  if (CX + FQ.HX < FQ.MinX - 1e-4) or (CX - FQ.HX > FQ.MaxX + 1e-4) or
     (CZ + FQ.HZ < FQ.MinZ - 1e-4) or (CZ - FQ.HZ > FQ.MaxZ + 1e-4) then
    Exit;

  FullyInside := True;

  Dist := FQ.NX[0] * CX + FQ.NZ[0] * CZ + FQ.D[0];
  Ext := FQ.Ext[0];
  if Dist + Ext < -1e-4 then Exit;
  if Dist - Ext > FQ.MaxD[0] + 1e-4 then Exit;
  if Dist - Ext < 1e-3 then FullyInside := False;

  Dist := FQ.NX[1] * CX + FQ.NZ[1] * CZ + FQ.D[1];
  Ext := FQ.Ext[1];
  if Dist + Ext < -1e-4 then Exit;
  if Dist - Ext > FQ.MaxD[1] + 1e-4 then Exit;
  if Dist - Ext < 1e-3 then FullyInside := False;

  Dist := FQ.NX[2] * CX + FQ.NZ[2] * CZ + FQ.D[2];
  Ext := FQ.Ext[2];
  if Dist + Ext < -1e-4 then Exit;
  if Dist - Ext > FQ.MaxD[2] + 1e-4 then Exit;
  if Dist - Ext < 1e-3 then FullyInside := False;

  Dist := FQ.NX[3] * CX + FQ.NZ[3] * CZ + FQ.D[3];
  Ext := FQ.Ext[3];
  if Dist + Ext < -1e-4 then Exit;
  if Dist - Ext > FQ.MaxD[3] + 1e-4 then Exit;
  if Dist - Ext < 1e-3 then FullyInside := False;

  Result := True;
end;

{$IFNDEF LINUX}
type
  PSectorIntArray = ^TSectorIntArray;
  TSectorIntArray = array[0..$0FFFFFFF] of Integer;
  PSpaceChildPtr = ^TXSpaceChild;

  PParallelSectorCullCtx = ^TParallelSectorCullCtx;
  TParallelSectorCullCtx = record
    Partition: TXSpacePartition;
    FOW: TOSWFOWRender;
    FastQuad: TFastQuad2D;
    MinCol: Integer;
    MinRow: Integer;
    RowCount: Integer;
    Stamp: Integer;
    CellW: Single;
    CellH: Single;
    HalfCellW: Single;
    HalfCellH: Single;
    StartCX: Single;
    StartCZ: Single;
    FowPad: Single;
    VisCull: TXSpacePartitionRenderMode;
    UseFastQuad: Boolean;
    Flags: PByteArray;
    ColFirstVis: PSectorIntArray;
    ColLastVis: PSectorIntArray;
  end;

var
  gSectorCullFlags: array of Byte;
  gSectorColFirstVis: array of Integer;
  gSectorColLastVis: array of Integer;

function IsPartitionIdentityMatrix(Part: TXSpacePartition): Boolean; inline;
var
  M: PMatrix;
begin
  M := Part.AbsoluteMatrixAsAddress;
  Result :=
    (M <> nil) and
    (M^[0, 0] = 1.0) and (M^[0, 1] = 0.0) and (M^[0, 2] = 0.0) and (M^[0, 3] = 0.0) and
    (M^[1, 0] = 0.0) and (M^[1, 1] = 1.0) and (M^[1, 2] = 0.0) and (M^[1, 3] = 0.0) and
    (M^[2, 0] = 0.0) and (M^[2, 1] = 0.0) and (M^[2, 2] = 1.0) and (M^[2, 3] = 0.0) and
    (M^[3, 0] = 0.0) and (M^[3, 1] = 0.0) and (M^[3, 2] = 0.0) and (M^[3, 3] = 1.0);
end;

procedure FastAddShaderLODNormalCached(
  Callbacks: TXRenderShaderLODList; Dist2: Single; Child: TXSpaceChild;
  var LastCB: TXRenderShaderLODList; var LastMin2, LastMax2: Single;
  var LastPoolObjs: TPersistentObjectList);
var
  LODs: TXShaderLODList;
  LODCount, K: Integer;
  Levels: PPointerObjectList;
  PoolItem: TXRenderPoolItem;
  MinB, MaxB, LevelMin: Single;
begin
  LODs := Callbacks.ShaderLODs;
  if (Dist2 >= LODs.MinDist2) and (Dist2 < LODs.MaxDist2) then
  begin
    LODCount := TPersistentObjectListAccess(Callbacks.Items).FCount;
    if LODCount = 1 then
    begin
      PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[0]).NormalPool);
      LastCB := Callbacks;
      LastMin2 := LODs.MinDist2;
      LastMax2 := LODs.MaxDist2;
      LastPoolObjs := PoolItem.Objects;
      FastListAdd(LastPoolObjs, Child);
    end
    else if LODCount > 1 then
    begin
      Levels := TPersistentObjectListAccess(LODs.Items).FList;
      K := TPersistentObjectListAccess(LODs.Items).FCount - 1;
      MaxB := LODs.MaxDist2;
      while K >= 0 do
      begin
        LevelMin := TXShaderLOD(Levels^[K]).MinDist2;
        if Dist2 >= LevelMin then
        begin
          PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[K]).NormalPool);
          if LevelMin > LODs.MinDist2 then MinB := LevelMin else MinB := LODs.MinDist2;
          LastCB := Callbacks;
          LastMin2 := MinB;
          LastMax2 := MaxB;
          LastPoolObjs := PoolItem.Objects;
          FastListAdd(LastPoolObjs, Child);
          Break;
        end;
        if LevelMin < MaxB then MaxB := LevelMin;
        Dec(K);
      end;
    end;
  end;
end;

procedure FastAddShaderLODIMCached(
  Callbacks: TXRenderShaderLODList; Dist2: Single; Child: TXSpaceChild;
  var LastCB: TXRenderShaderLODList; var LastMin2, LastMax2: Single;
  var LastPoolObjs: TPersistentObjectList);
var
  LODs: TXShaderLODList;
  LODCount, K: Integer;
  Levels: PPointerObjectList;
  LODItem: TXShaderLOD;
  PoolItem: TXRenderPoolItem;
  MinB, MaxB, LevelMin: Single;
begin
  LODs := Callbacks.ShaderLODs;
  if (Dist2 >= LODs.MinDistIM2) and (Dist2 < LODs.MaxDistIM2) then
  begin
    LODCount := TPersistentObjectListAccess(Callbacks.Items).FCount;
    if LODCount = 1 then
    begin
      LastCB := Callbacks;
      LastMin2 := LODs.MinDistIM2;
      LastMax2 := LODs.MaxDistIM2;
      if not TXShaderLOD(TPersistentObjectListAccess(LODs.Items).FList^[0]).NoRenderInIMMode then
      begin
        PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[0]).IMPool);
        LastPoolObjs := PoolItem.Objects;
        FastListAdd(LastPoolObjs, Child);
      end
      else
        LastPoolObjs := nil;
    end
    else if LODCount > 1 then
    begin
      Levels := TPersistentObjectListAccess(LODs.Items).FList;
      K := TPersistentObjectListAccess(LODs.Items).FCount - 1;
      MaxB := LODs.MaxDistIM2;
      while K >= 0 do
      begin
        LODItem := TXShaderLOD(Levels^[K]);
        LevelMin := LODItem.MinDistIM2;
        if Dist2 >= LevelMin then
        begin
          if LevelMin > LODs.MinDistIM2 then MinB := LevelMin else MinB := LODs.MinDistIM2;
          LastCB := Callbacks;
          LastMin2 := MinB;
          LastMax2 := MaxB;
          if not LODItem.NoRenderInIMMode then
          begin
            PoolItem := TXRenderPoolItem(TXRenderShaderLOD(TPersistentObjectListAccess(Callbacks.Items).FList^[K]).IMPool);
            LastPoolObjs := PoolItem.Objects;
            FastListAdd(LastPoolObjs, Child);
          end
          else
            LastPoolObjs := nil;
          Break;
        end;
        if LevelMin < MaxB then MaxB := LevelMin;
        Dec(K);
      end;
    end;
  end;
end;

procedure CollectSectorChildrenNormal(
  Cell: TXSpaceSector; Stamp: Integer; SectorInside: Boolean;
  CamX, CamY, CamZ: Single; PartSelf: TXSpacePartition; PartIsIdentity: Boolean;
  var LastCB: TXRenderShaderLODList; var LastMin2, LastMax2: Single;
  var LastPoolObjs: TPersistentObjectList);
var
  CellAcc: TPersistentObjectListAccess;
  Remaining: Integer;
  CurPtr: PSpaceChildPtr;
  Child: TXSpaceChild;
  SceneObj: TOSWBaseSceneObject;
  Pos: PVector4f;
  DX, DY, DZ, Dist2: Single;
  FarGroup, NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
begin
  CellAcc := TPersistentObjectListAccess(Cell);
  Remaining := CellAcc.FCount;
  if Remaining <= 0 then Exit;
  CurPtr := PSpaceChildPtr(@CellAcc.FList^[Remaining - 1]);
  if SectorInside then
  begin
    repeat
      Child := CurPtr^;
      Dec(CurPtr);
      if Child.FRenderStamp <> Stamp then
      begin
        Child.FRenderStamp := Stamp;
        SceneObj := Child.FSceneObject;
        if SceneObj.FVisible then
        begin
          if PartIsIdentity and (SceneObj.FParent = PartSelf) and
             (not (osIdentityMatrix in SceneObj.ObjectStyle)) then
          begin
            if ocTransformation in SceneObj.FChanges then
              Pos := PVector4f(@SceneObj.FPosition.FCoords)
            else if SceneObj.FMatrix <> nil then
              Pos := PVector4f(@SceneObj.FMatrix^[3])
            else
              Pos := SceneObj.AbsolutePositionAsAddress;
          end
          else if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
            Pos := PVector4f(@SceneObj.FAbsoluteMatrix^[3])
          else
            Pos := SceneObj.AbsolutePositionAsAddress;
          DX := CamX - Pos^[0];
          DY := CamY - Pos^[1];
          DZ := CamZ - Pos^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          Child.FViewDistance := Dist2;
          Child.FCachedInsideFrustum :=
            ((Child.FCellMinX xor Child.FCellMaxX) or (Child.FCellMinY xor Child.FCellMaxY)) = 0;
          FarGroup := Child.FFarRenderGroup;
          if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
            FastListAdd(FarGroup.Objects, Child)
          else
          begin
            NearGroup := Child.FNearRenderGroup;
            if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
            begin
              if Dist2 < NearGroup.MaxDist2 then
                FastListAdd(NearGroup.Objects, Child);
            end
            else
            begin
              Callbacks := Child.FRenderCallbacks;
              if Callbacks <> nil then
              begin
                if (Callbacks = LastCB) and (Dist2 >= LastMin2) and (Dist2 < LastMax2) then
                begin
                  if LastPoolObjs <> nil then
                    FastListAdd(LastPoolObjs, Child);
                end
                else
                  FastAddShaderLODNormalCached(Callbacks, Dist2, Child, LastCB, LastMin2, LastMax2, LastPoolObjs);
              end;
            end;
          end;
        end;
      end;
      Dec(Remaining);
    until Remaining = 0;
  end
  else
  begin
    repeat
      Child := CurPtr^;
      Dec(CurPtr);
      if Child.FRenderStamp <> Stamp then
      begin
        Child.FRenderStamp := Stamp;
        SceneObj := Child.FSceneObject;
        if SceneObj.FVisible then
        begin
          if PartIsIdentity and (SceneObj.FParent = PartSelf) and
             (not (osIdentityMatrix in SceneObj.ObjectStyle)) then
          begin
            if ocTransformation in SceneObj.FChanges then
              Pos := PVector4f(@SceneObj.FPosition.FCoords)
            else if SceneObj.FMatrix <> nil then
              Pos := PVector4f(@SceneObj.FMatrix^[3])
            else
              Pos := SceneObj.AbsolutePositionAsAddress;
          end
          else if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
            Pos := PVector4f(@SceneObj.FAbsoluteMatrix^[3])
          else
            Pos := SceneObj.AbsolutePositionAsAddress;
          DX := CamX - Pos^[0];
          DY := CamY - Pos^[1];
          DZ := CamZ - Pos^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          Child.FViewDistance := Dist2;
          Child.FCachedInsideFrustum := False;
          FarGroup := Child.FFarRenderGroup;
          if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
            FastListAdd(FarGroup.Objects, Child)
          else
          begin
            NearGroup := Child.FNearRenderGroup;
            if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
            begin
              if Dist2 < NearGroup.MaxDist2 then
                FastListAdd(NearGroup.Objects, Child);
            end
            else
            begin
              Callbacks := Child.FRenderCallbacks;
              if Callbacks <> nil then
              begin
                if (Callbacks = LastCB) and (Dist2 >= LastMin2) and (Dist2 < LastMax2) then
                begin
                  if LastPoolObjs <> nil then
                    FastListAdd(LastPoolObjs, Child);
                end
                else
                  FastAddShaderLODNormalCached(Callbacks, Dist2, Child, LastCB, LastMin2, LastMax2, LastPoolObjs);
              end;
            end;
          end;
        end;
      end;
      Dec(Remaining);
    until Remaining = 0;
  end;
end;

procedure CollectSectorChildrenIM(
  Cell: TXSpaceSector; Stamp: Integer; SectorInside: Boolean;
  CamX, CamY, CamZ: Single; PartSelf: TXSpacePartition; PartIsIdentity: Boolean;
  var LastCB: TXRenderShaderLODList; var LastMin2, LastMax2: Single;
  var LastPoolObjs: TPersistentObjectList);
var
  CellAcc: TPersistentObjectListAccess;
  Remaining: Integer;
  CurPtr: PSpaceChildPtr;
  Child: TXSpaceChild;
  SceneObj: TOSWBaseSceneObject;
  Pos: PVector4f;
  DX, DY, DZ, Dist2: Single;
  NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
begin
  CellAcc := TPersistentObjectListAccess(Cell);
  Remaining := CellAcc.FCount;
  if Remaining <= 0 then Exit;
  CurPtr := PSpaceChildPtr(@CellAcc.FList^[Remaining - 1]);
  if SectorInside then
  begin
    repeat
      Child := CurPtr^;
      Dec(CurPtr);
      if Child.FRenderStamp <> Stamp then
      begin
        Child.FRenderStamp := Stamp;
        SceneObj := Child.FSceneObject;
        if SceneObj.FVisible then
        begin
          if PartIsIdentity and (SceneObj.FParent = PartSelf) and
             (not (osIdentityMatrix in SceneObj.ObjectStyle)) then
          begin
            if ocTransformation in SceneObj.FChanges then
              Pos := PVector4f(@SceneObj.FPosition.FCoords)
            else if SceneObj.FMatrix <> nil then
              Pos := PVector4f(@SceneObj.FMatrix^[3])
            else
              Pos := SceneObj.AbsolutePositionAsAddress;
          end
          else if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
            Pos := PVector4f(@SceneObj.FAbsoluteMatrix^[3])
          else
            Pos := SceneObj.AbsolutePositionAsAddress;
          DX := CamX - Pos^[0];
          DY := CamY - Pos^[1];
          DZ := CamZ - Pos^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          Child.FViewDistance := Dist2;
          Child.FCachedInsideFrustum :=
            ((Child.FCellMinX xor Child.FCellMaxX) or (Child.FCellMinY xor Child.FCellMaxY)) = 0;
          if gShadowCasterPass then Child.FCachedInsideFrustum := True;
          NearGroup := Child.FNearRenderGroup;
          if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDistIM2) then
          begin
            if Dist2 < NearGroup.MaxDistIM2 then
              FastListAdd(NearGroup.Objects, Child);
          end
          else
          begin
            Callbacks := Child.FRenderCallbacks;
            if Callbacks <> nil then
            begin
              if (Callbacks = LastCB) and (Dist2 >= LastMin2) and (Dist2 < LastMax2) then
              begin
                if LastPoolObjs <> nil then
                  FastListAdd(LastPoolObjs, Child);
              end
              else
                FastAddShaderLODIMCached(Callbacks, Dist2, Child, LastCB, LastMin2, LastMax2, LastPoolObjs);
            end;
          end;
        end;
      end;
      Dec(Remaining);
    until Remaining = 0;
  end
  else
  begin
    repeat
      Child := CurPtr^;
      Dec(CurPtr);
      if Child.FRenderStamp <> Stamp then
      begin
        Child.FRenderStamp := Stamp;
        SceneObj := Child.FSceneObject;
        if SceneObj.FVisible then
        begin
          if PartIsIdentity and (SceneObj.FParent = PartSelf) and
             (not (osIdentityMatrix in SceneObj.ObjectStyle)) then
          begin
            if ocTransformation in SceneObj.FChanges then
              Pos := PVector4f(@SceneObj.FPosition.FCoords)
            else if SceneObj.FMatrix <> nil then
              Pos := PVector4f(@SceneObj.FMatrix^[3])
            else
              Pos := SceneObj.AbsolutePositionAsAddress;
          end
          else if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
            Pos := PVector4f(@SceneObj.FAbsoluteMatrix^[3])
          else
            Pos := SceneObj.AbsolutePositionAsAddress;
          DX := CamX - Pos^[0];
          DY := CamY - Pos^[1];
          DZ := CamZ - Pos^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          Child.FViewDistance := Dist2;
          Child.FCachedInsideFrustum := False;
          if gShadowCasterPass then Child.FCachedInsideFrustum := True;
          NearGroup := Child.FNearRenderGroup;
          if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDistIM2) then
          begin
            if Dist2 < NearGroup.MaxDistIM2 then
              FastListAdd(NearGroup.Objects, Child);
          end
          else
          begin
            Callbacks := Child.FRenderCallbacks;
            if Callbacks <> nil then
            begin
              if (Callbacks = LastCB) and (Dist2 >= LastMin2) and (Dist2 < LastMax2) then
              begin
                if LastPoolObjs <> nil then
                  FastListAdd(LastPoolObjs, Child);
              end
              else
                FastAddShaderLODIMCached(Callbacks, Dist2, Child, LastCB, LastMin2, LastMax2, LastPoolObjs);
            end;
          end;
        end;
      end;
      Dec(Remaining);
    until Remaining = 0;
  end;
end;

procedure ParallelSectorCullWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PParallelSectorCullCtx;
  Part: TXSpacePartition;
  FOW: TOSWFOWRender;
  ColOff, RowOff, Col, BaseIdx, RowCount, MinCol, MinRow, Stamp, FirstVis, LastVis: Integer;
  ColPtr: PSpaceSectorArray;
  Cell: TXSpaceSector;
  CX, CZ, PadW, PadH, CellW, CellH, StartCX, StartCZ: Single;
  Bounds: TXFloatRect;
  VisCull: TXSpacePartitionRenderMode;
  UseFastQuad, Intersects, FullyInside: Boolean;
  FlagsPtr: PByteArray;
  ColFirstPtr, ColLastPtr: PSectorIntArray;
begin
  Ctx := PParallelSectorCullCtx(Context);
  Part := Ctx^.Partition;
  FOW := Ctx^.FOW;
  FlagsPtr := Ctx^.Flags;
  ColFirstPtr := Ctx^.ColFirstVis;
  ColLastPtr := Ctx^.ColLastVis;
  MinCol := Ctx^.MinCol;
  MinRow := Ctx^.MinRow;
  RowCount := Ctx^.RowCount;
  Stamp := Ctx^.Stamp;
  CellW := Ctx^.CellW;
  CellH := Ctx^.CellH;
  StartCX := Ctx^.StartCX;
  StartCZ := Ctx^.StartCZ;
  PadW := Ctx^.HalfCellW + Ctx^.FowPad;
  PadH := Ctx^.HalfCellH + Ctx^.FowPad;
  VisCull := Ctx^.VisCull;
  UseFastQuad := Ctx^.UseFastQuad;
  for ColOff := StartIdx to EndIdx - 1 do
  begin
    Col := MinCol + ColOff;
    if (Col < 0) or (Col >= Part.FColumns) then
    begin
      ColFirstPtr^[ColOff] := 1;
      ColLastPtr^[ColOff] := 0;
      Continue;
    end;
    ColPtr := PSpaceSectorArray(@Part.FSectors[Col][0]);
    CX := StartCX + ColOff * CellW;
    CZ := StartCZ;
    BaseIdx := ColOff * RowCount;
    FirstVis := RowCount;
    LastVis := -1;
    for RowOff := 0 to RowCount - 1 do
    begin
      Cell := ColPtr^[MinRow + RowOff];
      if (TPersistentObjectListAccess(Cell).FCount > 0) and (Cell.FRenderStamp <> Stamp) then
      begin
        Cell.FRenderStamp := Stamp;
        if VisCull = sprmVisibilityCulling then
        begin
          if UseFastQuad then
            Intersects := FastQuadTestSector(Ctx^.FastQuad, CX, CZ, FullyInside)
          else
          begin
            Bounds := Cell.GetRectExtents;
            Intersects := QuadrangleRectIntersect(Part.FVisibleQuad,
              Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside);
          end;
          if Intersects then
          begin
            if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - PadW, CZ - PadH, CX + PadW, CZ + PadH) then
            begin
              Cell.FProgressEnabled := False;
              Cell.FInsideFrustum := False;
              FlagsPtr^[BaseIdx + RowOff] := 0;
            end
            else
            begin
              Cell.FProgressEnabled := True;
              Cell.FInsideFrustum := FullyInside;
              if FullyInside then
                FlagsPtr^[BaseIdx + RowOff] := 2
              else
                FlagsPtr^[BaseIdx + RowOff] := 1;
              if RowOff < FirstVis then FirstVis := RowOff;
              LastVis := RowOff;
            end;
          end
          else
          begin
            Cell.FProgressEnabled := False;
            Cell.FInsideFrustum := False;
            FlagsPtr^[BaseIdx + RowOff] := 0;
          end;
        end
        else
        begin
          if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - PadW, CZ - PadH, CX + PadW, CZ + PadH) then
          begin
            Cell.FProgressEnabled := False;
            Cell.FInsideFrustum := False;
            FlagsPtr^[BaseIdx + RowOff] := 0;
          end
          else
          begin
            Cell.FProgressEnabled := True;
            if VisCull = sprmNoVisibilityCulling then
            begin
              Cell.FInsideFrustum := True;
              FlagsPtr^[BaseIdx + RowOff] := 2;
            end
            else
            begin
              Cell.FInsideFrustum := False;
              FlagsPtr^[BaseIdx + RowOff] := 1;
            end;
            if RowOff < FirstVis then FirstVis := RowOff;
            LastVis := RowOff;
          end;
        end;
      end
      else
        FlagsPtr^[BaseIdx + RowOff] := 0;
      CZ := CZ + CellH;
    end;
    ColFirstPtr^[ColOff] := FirstVis;
    ColLastPtr^[ColOff] := LastVis;
  end;
end;
{$ENDIF}
{$ENDIF}


{ @routine $81EF34 CheckAABBvsAABBProj }
function CheckAABBvsAABBProj(A, B: TXSpaceChild): Boolean;
begin
  Result := IntersectRects(A.CollisionChildRect, B.CollisionChildRect);
end;
{ @end $81EF34 }

{ @routine $81EF64 CheckAABBvsSphereProj }
function CheckAABBvsSphereProj(A, B: TXSpaceChild): Boolean;
begin
  Result := CircleIntersectRect(B.AbsolutePositionX, B.AbsolutePositionY, B.CollisionBoundingSphereRadius, A.CollisionChildRect);
end;
{ @end $81EF64 }

{ @routine $81EFB4 CheckSpherevsSphereProj }
function CheckSpherevsSphereProj(A, B: TXSpaceChild): Boolean;
var
  AMatrix, BMatrix: PMatrix;
  X, Y: Byte;
begin
  AMatrix := A.FSceneObject.AbsoluteMatrixAsAddress;
  BMatrix := B.FSceneObject.AbsoluteMatrixAsAddress;
  X := A.FPartition.FAxisX;
  Y := A.FPartition.FAxisY;
  Result := CircleIntersectCircle(AMatrix^[3, X], AMatrix^[3, Y], A.CollisionBoundingSphereRadius, BMatrix^[3, X], BMatrix^[3, Y], B.CollisionBoundingSphereRadius);
end;
{ @end $81EFB4 }

{ @routine $81F038 CheckSpherevsAABBProj }
function CheckSpherevsAABBProj(A, B: TXSpaceChild): Boolean;
begin
  Result := CircleIntersectRect(A.AbsolutePositionX, A.AbsolutePositionY, A.CollisionBoundingSphereRadius, B.CollisionChildRect);
end;
{ @end $81F038 }

{ @routine $81F088 CheckAABBvsAABBAbs }
function CheckAABBvsAABBAbs(A, B: TXSpaceChild): Boolean;
begin
  Result := IntersectAABBsAbsolute(A.CollisionAxisAlignedBoundingBoxOffsetted, B.CollisionAxisAlignedBoundingBoxOffsetted);
end;
{ @end $81F088 }

{ @routine $81F0B8 CheckAABBvsSphereAbs }
function CheckAABBvsSphereAbs(A, B: TXSpaceChild): Boolean;
begin
  Result := AABBContainsBSphere(A.CollisionAxisAlignedBoundingBoxOffsetted, B.CollisionBoundingSphere) <> scNoOverlap;
end;
{ @end $81F0B8 }

{ @routine $81F0EC CheckSpherevsSphereAbs }
function CheckSpherevsSphereAbs(A, B: TXSpaceChild): Boolean;
begin
  Result := A.FSceneObject.SqrDistanceTo(B.FSceneObject.GetAbsolutePosition) <= Sqr(A.CollisionBoundingSphereRadius + B.CollisionBoundingSphereRadius);
end;
{ @end $81F0EC }

{ @routine $81F138 CheckSpherevsAABBAbs }
function CheckSpherevsAABBAbs(A, B: TXSpaceChild): Boolean;
begin
  Result := BSphereContainsAABB(A.CollisionBoundingSphere, B.CollisionAxisAlignedBoundingBoxOffsetted) <> scNoOverlap;
end;
{ @end $81F138 }

{ @routine $81F16C DeltaCheckAABBvsAABBProj }
function DeltaCheckAABBvsAABBProj(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := IntersectRects(A.CollisionChildRect, B.CollisionChildRect);
end;
{ @end $81F16C }

{ @routine $81F1A4 DeltaCheckAABBvsSphereProj }
function DeltaCheckAABBvsSphereProj(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := CircleIntersectRect(B.AbsolutePositionX, B.AbsolutePositionY, B.CollisionBoundingSphereRadius + Margin, A.CollisionChildRect);
end;
{ @end $81F1A4 }

{ @routine $81F1F8 DeltaCheckSpherevsSphereProj }
function DeltaCheckSpherevsSphereProj(A, B: TXSpaceChild; Margin: Single): Boolean;
var
  AMatrix, BMatrix: PMatrix;
  X, Y: Byte;
begin
  AMatrix := A.FSceneObject.AbsoluteMatrixAsAddress;
  BMatrix := B.FSceneObject.AbsoluteMatrixAsAddress;
  X := A.FPartition.FAxisX;
  Y := A.FPartition.FAxisY;
  Result := CircleIntersectCircle(AMatrix^[3, X], AMatrix^[3, Y], A.CollisionBoundingSphereRadius + Margin, BMatrix^[3, X], BMatrix^[3, Y], B.CollisionBoundingSphereRadius);
end;
{ @end $81F1F8 }

{ @routine $81F284 DeltaCheckSpherevsAABBProj }
function DeltaCheckSpherevsAABBProj(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := CircleIntersectRect(A.AbsolutePositionX, A.AbsolutePositionY, A.CollisionBoundingSphereRadius + Margin, B.CollisionChildRect);
end;
{ @end $81F284 }

{ @routine $81F2D8 DeltaCheckAABBvsAABBAbs }
function DeltaCheckAABBvsAABBAbs(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := IntersectAABBsAbsolute(A.CollisionAxisAlignedBoundingBoxOffsetted, B.CollisionAxisAlignedBoundingBoxOffsetted);
end;
{ @end $81F2D8 }

{ @routine $81F310 DeltaCheckAABBvsSphereAbs }
function DeltaCheckAABBvsSphereAbs(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := AABBContainsBSphere(A.CollisionAxisAlignedBoundingBoxOffsetted, B.CollisionBoundingSphere) <> scNoOverlap;
end;
{ @end $81F310 }

{ @routine $81F34C DeltaCheckSpherevsSphereAbs }
function DeltaCheckSpherevsSphereAbs(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := A.FSceneObject.SqrDistanceTo(B.FSceneObject.GetAbsolutePosition) <= Sqr(A.CollisionBoundingSphereRadius + B.CollisionBoundingSphereRadius + Margin);
end;
{ @end $81F34C }

{ @routine $81F3A0 DeltaCheckSpherevsAABBAbs }
function DeltaCheckSpherevsAABBAbs(A, B: TXSpaceChild; Margin: Single): Boolean;
begin
  Result := BSphereContainsAABB(A.CollisionBoundingSphere, B.CollisionAxisAlignedBoundingBoxOffsetted) <> scNoOverlap;
end;
{ @end $81F3A0 }

function TXSpaceChild.GetSpaceSector(Index: Integer): TXSpaceSector;
begin
  Result := TXSpaceSector(FSectors.List^[Index]);
end;

procedure TXSpaceChild.SetSpaceSector(Index: Integer; Sector: TXSpaceSector; NotifySector: Boolean);
var
  OldSector: TXSpaceSector;
begin
  if (Index >= 0) and (Index < FSectors.Count) then
  begin
    OldSector := TXSpaceSector(FSectors.List^[Index]);
    FSectors.List^[Index] := Sector;
    if NotifySector then
    begin
      Sector.IncludeSpaceChild(Self, False);
      OldSector.ExcludeSpaceChild(Self, False);
    end;
  end;
end;

function TXSpaceChild.IndexOfSpaceSector(Sector: TXSpaceSector): Integer;
begin
  Result := FSectors.IndexOf(Sector);
end;

{ @routine $81F3DC TXSpaceChild_StructureChanged }
procedure TXSpaceChild.StructureChanged(Sender: TObject);
begin
  Update;
end;
{ @end $81F3DC }

{ @routine $81F3E4 TXSpaceChild_TransformationChanged }
procedure TXSpaceChild.TransformationChanged(Sender: TObject);
begin
  Update;
end;
{ @end $81F3E4 }

{ @routine $81F3EC TXSpaceChild_Create }
constructor TXSpaceChild.Create(Partition: TXSpacePartition; SceneObject: TOSWBaseSceneObject);
begin
  inherited Create;
  FPartition := Partition;
  FSceneObject := SceneObject;
  {$IFDEF FPC}
  FIsGameObject := (SceneObject <> nil) and (SceneObject is TXGameObject);
  FIsDecal := (SceneObject <> nil) and (SceneObject is TXDecal);
  FCachedInsideFrustum := False;
  {$ENDIF}
  FSceneObject.FOnStructureChanged := StructureChanged;
  FSceneObject.FOnTransformationChanged := TransformationChanged;
  FSectors := TPersistentObjectList.Create;
  FSectors.ReleaseStorageOnClear := False;
  FRenderStamp := 0;
  FUpdateStamp := 0;
  FCollisionEnabled := False;
  FContacts := TPersistentObjectList.Create;
  FContacts.ReleaseStorageOnClear := False;
  FSceneObject.FSpatialData := Self;
  FBoundingMode := cbmAABB;
  FBoundingData := cbdGeometry;
  FBoundingSpace := cbsProj;
  FBounds.Min := AffineVectorMake(-0.5, -0.5, -0.5);
  FBounds.Max := AffineVectorMake(0.5, 0.5, 0.5);
  FRadius := 1;
  FCollisionMargin := 0;
  FFlags := [];
  FCellMinX := 0;
  FCellMinY := 0;
  FCellMaxX := 0;
  FCellMaxY := 0;
  FNearRenderGroup := nil;
  FFarRenderGroup := nil;
  FRenderCallbacks := nil;
  FViewDistance := 0;
  FCollisionObject := nil;
  FCollisionStamp := 0;
  Update;
end;
{ @end $81F3EC }

{ @routine $81F54C TXSpaceChild_Destroy }
destructor TXSpaceChild.Destroy;
begin
  if Assigned(FOnDestroy) then FOnDestroy(Self);
  FSceneObject.FSpatialData := nil;
  ClearFromSpaceSectors(True);
  FSectors.Destroy;
  FSceneObject.FOnTransformationChanged := nil;
  FSceneObject.FOnStructureChanged := nil;
  ClearCollidedObjects;
  FContacts.Destroy;
  if GetNoSPCull then FPartition.FPending.Remove(Self);
  inherited;
end;
{ @end $81F54C }

procedure TXSpaceChild.Assign(Source: TXSpaceChild);
begin
  if Assigned(Source) then
  begin
    ClearFromSpaceSectors(True);
    FPartition := Source.FPartition;
    FSceneObject.FOnTransformationChanged := nil;
    FSceneObject.FOnStructureChanged := nil;
    FSceneObject := Source.FSceneObject;
    {$IFDEF FPC}
    FIsGameObject := Source.FIsGameObject;
    FIsDecal := Source.FIsDecal;
    FCachedInsideFrustum := False;
    {$ENDIF}
    FSceneObject.FOnStructureChanged := StructureChanged;
    FSceneObject.FOnTransformationChanged := TransformationChanged;
    FRenderStamp := Source.FRenderStamp;
    FUpdateStamp := Source.FUpdateStamp;
    FCollisionEnabled := Source.FCollisionEnabled;
    FBoundingMode := Source.FBoundingMode;
    FBoundingData := Source.FBoundingData;
    FBoundingSpace := Source.FBoundingSpace;
    FBounds := Source.FBounds;
    FRadius := Source.FRadius;
    FCollisionMargin := Source.FCollisionMargin;
    SetCustAABBforSP(Source.GetCustAABBforSP);
    SetCameraCollider(Source.GetCameraCollider);
    SetNoSPCull(Source.GetNoSPCull);
    SetCustTransformed(Source.GetCustTransformed);
    FNearRenderGroup := Source.FNearRenderGroup;
    FRenderCallbacks := Source.FRenderCallbacks;
    FFarRenderGroup := Source.FFarRenderGroup;
    FCollisionObject := Source.FCollisionObject;
    FCollisionStamp := Source.FCollisionStamp;
    FPriority := Source.FPriority;
    ClearCollidedObjects;
    Update;
  end;
end;

{ @routine $81F5EC TXSpaceChild_Render }
procedure TXSpaceChild.Render(var RCI: TRenderContextInfo);
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FViewDistance := VectorDistance2(RCI.CameraPosition, FSceneObject.AbsolutePositionAsAddress^);
    FRenderStamp := FPartition.FRenderStamp;
    {$IFDEF FPC}
    FCachedInsideFrustum := (FSectors.Count > 0) and TXSpaceSector(FSectors.List^[0]).FInsideFrustum;
    {$ENDIF}
    if (FFarRenderGroup <> nil) and (FViewDistance >= FFarRenderGroup.MinDist2) then
      FFarRenderGroup.Objects.Add(Self)
    else if (FNearRenderGroup <> nil) and (FViewDistance >= FNearRenderGroup.MinDist2) then
    begin
      if FViewDistance < FNearRenderGroup.MaxDist2 then FNearRenderGroup.Objects.Add(Self);
    end
    else if FRenderCallbacks <> nil then FRenderCallbacks.AddNormal(FViewDistance, Self);
  end;
end;
{ @end $81F5EC }

{ @routine $81F680 TXSpaceChild_RenderIM }
procedure TXSpaceChild.RenderIM(var RCI: TRenderContextInfo);
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FViewDistance := VectorDistance2(RCI.CameraPosition, FSceneObject.AbsolutePositionAsAddress^);
    FRenderStamp := FPartition.FRenderStamp;
    {$IFDEF FPC}
    FCachedInsideFrustum := (FSectors.Count > 0) and TXSpaceSector(FSectors.List^[0]).FInsideFrustum;
    {$ENDIF}
    if (FNearRenderGroup <> nil) and (FViewDistance >= FNearRenderGroup.MinDistIM2) then
    begin
      if FViewDistance < FNearRenderGroup.MaxDistIM2 then FNearRenderGroup.Objects.Add(Self);
    end
    else if FRenderCallbacks <> nil then FRenderCallbacks.AddIM(FViewDistance, Self);
  end;
end;
{ @end $81F680 }

{ @routine $81F6F8 TXSpaceChild_RenderHighLOD }
procedure TXSpaceChild.RenderHighLOD(var RCI: TRenderContextInfo);
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FViewDistance := 0;
    FRenderStamp := FPartition.FRenderStamp;
    {$IFDEF FPC}
    FCachedInsideFrustum := (FSectors.Count > 0) and TXSpaceSector(FSectors.List^[0]).FInsideFrustum;
    {$ENDIF}
    if (FFarRenderGroup <> nil) and (FViewDistance >= FFarRenderGroup.MinDist2) then
      FFarRenderGroup.Objects.Add(Self)
    else if (FNearRenderGroup <> nil) and (FViewDistance >= FNearRenderGroup.MinDist2) then
    begin
      if FViewDistance < FNearRenderGroup.MaxDist2 then FNearRenderGroup.Objects.Add(Self);
    end
    else if FRenderCallbacks <> nil then FRenderCallbacks.AddNormal(FViewDistance, Self);
  end;
end;
{ @end $81F6F8 }

{ @routine $81F774 TXSpaceChild_RenderLowLOD }
procedure TXSpaceChild.RenderLowLOD(var RCI: TRenderContextInfo);
begin
  if FPartition.FRenderStamp <> FRenderStamp then
  begin
    FViewDistance := 65536;
    FRenderStamp := FPartition.FRenderStamp;
    {$IFDEF FPC}
    FCachedInsideFrustum := (FSectors.Count > 0) and TXSpaceSector(FSectors.List^[0]).FInsideFrustum;
    {$ENDIF}
    if FFarRenderGroup <> nil then
    begin
      FViewDistance := FFarRenderGroup.MinDist2;
      FFarRenderGroup.Objects.Add(Self);
    end
    else if FNearRenderGroup <> nil then
    begin
      FViewDistance := FNearRenderGroup.MinDist2;
      FNearRenderGroup.Objects.Add(Self);
    end
    else if FRenderCallbacks <> nil then
    begin
      FViewDistance := FRenderCallbacks.GetMinDist2LowLOD;
      FRenderCallbacks.ToPoolLowLOD(Self);
    end;
  end;
end;
{ @end $81F774 }

{ @routine $81F7F0 TXSpaceChild_Progress }
procedure TXSpaceChild.Progress(const Times: TProgressTimes);
begin
  if FPartition.FUpdateStamp <> FUpdateStamp then
  begin
    FSceneObject.DoProgress(Times);
    FUpdateStamp := FPartition.FUpdateStamp;
  end;
end;
{ @end $81F7F0 }

function TXSpaceChild.Blended: Boolean;
begin
  Result := FSceneObject.Blended;
end;

function TXSpaceChild.Visible: Boolean;
begin
  Result := FSceneObject.Visible;
end;

{ @routine $81F818 TXSpaceChild_BarycenterSqrDistanceTo }
function TXSpaceChild.BarycenterSqrDistanceTo(const Point: TVector): Single;
begin
  Result := FSceneObject.BarycenterSqrDistanceTo(Point);
end;
{ @end $81F818 }

{ @routine $81F82C TXSpaceChild_CollisionAxisAlignedBoundingBox }
function TXSpaceChild.CollisionAxisAlignedBoundingBox: TAABB;
begin
  if FBoundingData = cbdGeometry then Result := FSceneObject.AxisAlignedBoundingBox
  else Result := FBounds;
end;
{ @end $81F82C }

{ @routine $81F858 TXSpaceChild_CollisionAxisAlignedBoundingBoxOffsetted }
function TXSpaceChild.CollisionAxisAlignedBoundingBoxOffsetted: TAABB;
begin
  Result := CollisionAxisAlignedBoundingBox;
  OffsetAABB(Result, FSceneObject.AbsolutePositionAsAddress^);
end;
{ @end $81F858 }

{ @routine $81F87C TXSpaceChild_CollisionBoundingSphere }
function TXSpaceChild.CollisionBoundingSphere: TBSphere;
begin
  SetVector(Result.Center, FSceneObject.AbsolutePositionAsAddress^);
  Result.Radius := CollisionBoundingSphereRadius;
end;
{ @end $81F87C }

{ @routine $81F8A4 TXSpaceChild_CollisionBoundingSphereRadius }
function TXSpaceChild.CollisionBoundingSphereRadius: Single;
begin
  if FBoundingData = cbdGeometry then Result := FSceneObject.BoundingSphereRadius
  else Result := FRadius;
end;
{ @end $81F8A4 }

{ @routine $81F8C4 TXSpaceChild_CollisionChildRect }
function TXSpaceChild.CollisionChildRect: TXFloatRect;
var Box: TAABB;
begin
  Box := CollisionAxisAlignedBoundingBox;
  OffsetAABB(Box, FSceneObject.AbsolutePositionAsAddress^);
  Result.Left := Box.Min[FPartition.FAxisX];
  Result.Top := Box.Min[FPartition.FAxisY];
  Result.Right := Box.Max[FPartition.FAxisX];
  Result.Bottom := Box.Max[FPartition.FAxisY];
end;
{ @end $81F8C4 }

{ @routine $81F930 TXSpaceChild_AxisAlignedBoundingBox }
function TXSpaceChild.AxisAlignedBoundingBox: TAABB;
begin
  if scoCustAABBforSP in FFlags then Result := FBounds
  else Result := FSceneObject.AxisAlignedBoundingBox;
end;
{ @end $81F930 }

{ @routine $81F95C TXSpaceChild_BoundingBoxTransformed }
function TXSpaceChild.BoundingBoxTransformed: TBoundingBox;
var
  Box: TAABB;
  Scale: TAffineVector;
  I: Integer;
begin
  if GetCustAABBforSP then
  begin
    Box := AxisAlignedBoundingBox;
    if GetCustTransformed then
    begin
      Scale := FSceneObject.FScale.AsAffineVector;
      for I := 0 to 2 do
        if Scale[I] <> 0 then
        begin
          Box.Min[I] := Box.Min[I] / Scale[I];
          Box.Max[I] := Box.Max[I] / Scale[I];
        end;
      AABBFlipYZAxis(Box);
      Result := AABBToBB(Box);
      BBTransform(Result, FSceneObject.AbsoluteMatrixAsAddress^);
    end
    else
    begin
      OffsetAABB(Box, FSceneObject.AbsolutePositionAsAddress^);
      Result := AABBToBB(Box);
    end;
  end
  else
  begin
    Result := FSceneObject.BoundingBoxUnscaled;
    BBTransform(Result, FSceneObject.AbsoluteMatrixAsAddress^);
  end;
end;
{ @end $81F95C }

{ @routine $81FA30 TXSpaceChild_AbsolutePositionX }
function TXSpaceChild.AbsolutePositionX: Single;
begin
  Result := FSceneObject.AbsolutePositionAsAddress^[FPartition.FAxisX];
end;
{ @end $81FA30 }

{ @routine $81FA54 TXSpaceChild_AbsolutePositionY }
function TXSpaceChild.AbsolutePositionY: Single;
begin
  Result := FSceneObject.AbsolutePositionAsAddress^[FPartition.FAxisY];
end;
{ @end $81FA54 }

function TXSpaceChild.PositionX: Single;
begin
  Result := FSceneObject.FPosition.GetAsAffineVector[FPartition.FAxisX];
end;

function TXSpaceChild.PositionY: Single;
begin
  Result := FSceneObject.FPosition.GetAsAffineVector[FPartition.FAxisY];
end;

procedure TXSpaceChild.IncludeToSpaceSector(Sector: TXSpaceSector; NotifySector: Boolean);
begin
  if FSectors.IndexOf(Sector) = -1 then
    FSectors.Add(Sector);
  if NotifySector then Sector.IncludeSpaceChild(Self, False);
end;

{ @routine $81FA78 TXSpaceChild_ExcludeFromSpaceSector }
procedure TXSpaceChild.ExcludeFromSpaceSector(Sector: TXSpaceSector; NotifySector: Boolean);
begin
  FSectors.Remove(Sector);
  if NotifySector then Sector.ExcludeSpaceChild(Self, False);
end;
{ @end $81FA78 }

{ @routine $81FAA0 TXSpaceChild_ClearFromSpaceSectors }
procedure TXSpaceChild.ClearFromSpaceSectors(NotifySectors: Boolean);
var
  OldMinX, OldMinY, OldMaxX, OldMaxY, I, Interest: Integer;
  Sector: TXSpaceSector;
begin
  OldMinX := FCellMinX;
  OldMinY := FCellMinY;
  OldMaxX := FCellMaxX;
  OldMaxY := FCellMaxY;
  FCellMinX := 1;
  FCellMinY := 1;
  FCellMaxX := -1;
  FCellMaxY := -1;
  Interest := 0;
  for I := FSectors.Count - 1 downto 0 do
  begin
    Sector := TXSpaceSector(FSectors.List^[I]);
    Interest := Interest + Sector.FInterestCount;
    ExcludeFromSpaceSector(Sector, NotifySectors);
  end;
  if (Interest > 0) and Assigned(FPartition.FOnSectorsChanged) then
    FPartition.FOnSectorsChanged(Self, OldMinX, OldMinY, OldMaxX, OldMaxY);
end;
{ @end $81FAA0 }

function TXSpaceChild.CountOfSpaceSectors: Integer;
begin
  Result := FSectors.Count;
end;

procedure TXSpaceChild.IncludeToCollidedObjects(Other: TXSpaceChild);
begin
  if FContacts.IndexOf(Other) = -1 then
  begin
    FContacts.Add(Other);
    if Other.FContacts.IndexOf(Self) = -1 then Other.FContacts.Add(Self);
    if Other.FPriority > FPriority then
      FPartition.DoCollided(Other.FSceneObject, FSceneObject)
    else
      FPartition.DoCollided(FSceneObject, Other.FSceneObject);
  end;
end;

{ @routine $81FB4C TXSpaceChild_ExcludeFromCollidedObjects }
procedure TXSpaceChild.ExcludeFromCollidedObjects(Other: TXSpaceChild);
begin
  if FContacts.Remove(Other) >= 0 then
  begin
    Other.FContacts.Remove(Self);
    if Other.FPriority > FPriority then
      FPartition.DoUnCollided(Other.FSceneObject, FSceneObject)
    else
      FPartition.DoUnCollided(FSceneObject, Other.FSceneObject);
  end;
end;
{ @end $81FB4C }

{ @routine $81FB94 TXSpaceChild_ClearCollidedObjects }
procedure TXSpaceChild.ClearCollidedObjects;
var
  I: Integer;
begin
  for I := CountOfCollidedObjects - 1 downto 0 do ExcludeFromCollidedObjects(GetCollidedObject(I));
end;
{ @end $81FB94 }

{ @routine $81FBC4 TXSpaceChild_CountOfCollidedObjects }
function TXSpaceChild.CountOfCollidedObjects: Integer;
begin
  Result := FContacts.Count;
end;
{ @end $81FBC4 }

{ @routine $81FBCC TXSpaceChild_GetCollidedObject }
function TXSpaceChild.GetCollidedObject(Index: Integer): TXSpaceChild;
begin
  Result := TXSpaceChild(FContacts.List^[Index]);
end;
{ @end $81FBCC }

{ @routine $81FBD8 TXSpaceChild_LoadFromBinStream }
procedure TXSpaceChild.LoadFromBinStream(Stream: TStream);
var
  Flag, Enabled: Boolean;
begin
  Stream.Read(Enabled, SizeOf(Enabled));
  Stream.Read(FBoundingMode, SizeOf(FBoundingMode));
  Stream.Read(FBoundingData, SizeOf(FBoundingData));
  Stream.Read(FBoundingSpace, SizeOf(FBoundingSpace));
  Stream.Read(FBounds, SizeOf(FBounds));
  Stream.Read(FRadius, SizeOf(FRadius));
  Stream.Read(Flag, SizeOf(Flag));
  SetCustAABBforSP(Flag);
  Stream.Read(Flag, SizeOf(Flag));
  SetCameraCollider(Flag);
  Stream.Read(FCollisionMargin, SizeOf(FCollisionMargin));
  Stream.Read(FPriority, SizeOf(FPriority));
  Stream.Read(Flag, SizeOf(Flag));
  SetNoSPCull(Flag);
  Stream.Read(Flag, SizeOf(Flag));
  SetCustTransformed(Flag);
  Stream.Seek(Int64(2), soCurrent);
  SetCollisionDetection(Enabled);
end;
{ @end $81FBD8 }

{ @routine $81FCD8 TXSpaceChild_SaveToBinStream }
procedure TXSpaceChild.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
begin
  Stream.Write(FCollisionEnabled, SizeOf(FCollisionEnabled));
  Stream.Write(FBoundingMode, SizeOf(FBoundingMode));
  Stream.Write(FBoundingData, SizeOf(FBoundingData));
  Stream.Write(FBoundingSpace, SizeOf(FBoundingSpace));
  Stream.Write(FBounds, SizeOf(FBounds));
  Stream.Write(FRadius, SizeOf(FRadius));
  Flag := GetCustAABBforSP;
  Stream.Write(Flag, SizeOf(Flag));
  Flag := GetCameraCollider;
  Stream.Write(Flag, SizeOf(Flag));
  Stream.Write(FCollisionMargin, SizeOf(FCollisionMargin));
  Stream.Write(FPriority, SizeOf(FPriority));
  Flag := GetNoSPCull;
  Stream.Write(Flag, SizeOf(Flag));
  Flag := GetCustTransformed;
  Stream.Write(Flag, SizeOf(Flag));
  FillStreamZeroBytes(Stream, 2);
end;
{ @end $81FCD8 }

{ @routine $81FDCC TXSpaceChild_SetCollisionDetection }
procedure TXSpaceChild.SetCollisionDetection(Value: Boolean);
var
  I: Integer;
  Sector: TXSpaceSector;
begin
  if Value <> FCollisionEnabled then
  begin
    ClearCollidedObjects;
    for I := FSectors.Count - 1 downto 0 do
    begin
      Sector := TXSpaceSector(FSectors.List^[I]);
      if Value then
      begin
        Inc(Sector.FCollisionCount);
        {$IFDEF FPC}
        if Sector.FColliders <> nil then Sector.FColliders.Add(Self);
        {$ENDIF}
      end
      else
      begin
        if Sector.FCollisionCount > 0 then Dec(Sector.FCollisionCount);
        {$IFDEF FPC}
        if Sector.FColliders <> nil then Sector.FColliders.Remove(Self);
        {$ENDIF}
      end;
    end;
    FCollisionEnabled := Value;
    if FCollisionEnabled then UpdateCollidedObjects;
  end;
end;
{ @end $81FDCC }

{ @routine $81FE20 TXSpaceChild_SetCollisionDetectionNoCollide }
procedure TXSpaceChild.SetCollisionDetectionNoCollide(Value: Boolean);
var
  I: Integer;
  Sector: TXSpaceSector;
begin
  if Value <> FCollisionEnabled then
  begin
    if not Value then ClearCollidedObjects;
    for I := FSectors.Count - 1 downto 0 do
    begin
      Sector := TXSpaceSector(FSectors.List^[I]);
      if Value then
      begin
        Inc(Sector.FCollisionCount);
        {$IFDEF FPC}
        if Sector.FColliders <> nil then Sector.FColliders.Add(Self);
        {$ENDIF}
      end
      else
      begin
        if Sector.FCollisionCount > 0 then Dec(Sector.FCollisionCount);
        {$IFDEF FPC}
        if Sector.FColliders <> nil then Sector.FColliders.Remove(Self);
        {$ENDIF}
      end;
    end;
    FCollisionEnabled := Value;
  end;
end;
{ @end $81FE20 }

{ @routine $81FE6C TXSpaceChild_SetCollisionBoundingMode }
procedure TXSpaceChild.SetCollisionBoundingMode(Value: TXCollisionBoundingMode);
begin
  if Value <> FBoundingMode then
  begin
    ClearCollidedObjects;
    FBoundingMode := Value;
    if FCollisionEnabled then UpdateCollidedObjects;
  end;
end;
{ @end $81FE6C }

{ @routine $81FE94 TXSpaceChild_SetCollisionBoundingData }
procedure TXSpaceChild.SetCollisionBoundingData(Value: TXCollisionBoundingData);
begin
  if Value <> FBoundingData then
  begin
    ClearCollidedObjects;
    FBoundingData := Value;
    if FCollisionEnabled then UpdateCollidedObjects;
  end;
end;
{ @end $81FE94 }

{ @routine $81FEBC TXSpaceChild_SetCollisionBoundingSpace }
procedure TXSpaceChild.SetCollisionBoundingSpace(Value: TXCollisionBoundingSpace);
begin
  if Value <> FBoundingSpace then
  begin
    ClearCollidedObjects;
    FBoundingSpace := Value;
    if FCollisionEnabled then UpdateCollidedObjects;
  end;
end;
{ @end $81FEBC }

{ @routine $81FEE4 TXSpaceChild_SetCollisionCustomBoundingAABB }
procedure TXSpaceChild.SetCollisionCustomBoundingAABB(const Value: TAABB);
begin
  if not VectorEquals(Value.Min, FBounds.Min) or not VectorEquals(Value.Max, FBounds.Max) then
  begin
    ClearCollidedObjects;
    FBounds := Value;
    if FCollisionEnabled and (FBoundingData = cbdCustom) and (FBoundingMode = cbmAABB) then UpdateCollidedObjects;
  end;
end;
{ @end $81FEE4 }

{ @routine $81FF38 TXSpaceChild_SetCollisionCustomBoundingSphere }
procedure TXSpaceChild.SetCollisionCustomBoundingSphere(Value: Single);
begin
  if Value <> FRadius then
  begin
    ClearCollidedObjects;
    FRadius := Value;
    if FCollisionEnabled and (FBoundingData = cbdCustom) and (FBoundingMode = cbmSphere) then UpdateCollidedObjects;
  end;
end;
{ @end $81FF38 }

{ @routine $81FF74 TXSpaceChild_SetCustAABBforSPDirect }
procedure TXSpaceChild.SetCustAABBforSPDirect(Value: Boolean);
begin
  if Value <> (scoCustAABBforSP in FFlags) then
    if Value then Include(FFlags, scoCustAABBforSP) else Exclude(FFlags, scoCustAABBforSP);
end;
{ @end $81FF74 }

{ @routine $81FF94 TXSpaceChild_SetCustAABBforSP }
procedure TXSpaceChild.SetCustAABBforSP(Value: Boolean);
begin
  if Value <> (scoCustAABBforSP in FFlags) then
  begin
    if Value then Include(FFlags, scoCustAABBforSP) else Exclude(FFlags, scoCustAABBforSP);
    ClearFromSpaceSectors(True);
    Update;
  end;
end;
{ @end $81FF94 }

{ @routine $81FFC4 TXSpaceChild_GetCustAABBforSP }
function TXSpaceChild.GetCustAABBforSP: Boolean;
begin
  Result := scoCustAABBforSP in FFlags;
end;
{ @end $81FFC4 }

{ @routine $81FFCC TXSpaceChild_SetCameraCollider }
procedure TXSpaceChild.SetCameraCollider(Value: Boolean);
begin
  if Value then Include(FFlags, scoCameraCollider) else Exclude(FFlags, scoCameraCollider);
end;
{ @end $81FFCC }

{ @routine $81FFE0 TXSpaceChild_GetCameraCollider }
function TXSpaceChild.GetCameraCollider: Boolean;
begin
  Result := scoCameraCollider in FFlags;
end;
{ @end $81FFE0 }

{ @routine $81FFE8 TXSpaceChild_SetNoSPCull }
procedure TXSpaceChild.SetNoSPCull(Value: Boolean);
begin
  if Value <> (scoNoSPCull in FFlags) then
  begin
    if Value then
    begin
      Include(FFlags, scoNoSPCull);
      FPartition.FPending.Add(Self);
    end
    else
    begin
      Exclude(FFlags, scoNoSPCull);
      FPartition.FPending.Remove(Self);
    end;
  end;
end;
{ @end $81FFE8 }

{ @routine $820028 TXSpaceChild_GetNoSPCull }
function TXSpaceChild.GetNoSPCull: Boolean;
begin
  Result := scoNoSPCull in FFlags;
end;
{ @end $820028 }

{ @routine $820030 TXSpaceChild_SetCustTransformed }
procedure TXSpaceChild.SetCustTransformed(val: Boolean);
begin
  if val <> (scoCustTransformed in FFlags) then
    if val then Include(FFlags, scoCustTransformed) else Exclude(FFlags, scoCustTransformed);
end;
{ @end $820030 }

{ @routine $820050 TXSpaceChild_GetCustTransformed }
function TXSpaceChild.GetCustTransformed: Boolean;
begin
  Result := scoCustTransformed in FFlags;
end;
{ @end $820050 }

{ @routine $820058 TXSpaceChild_UpdateCollidedObjects }
procedure TXSpaceChild.UpdateCollidedObjects;
var
  I, J: Integer;
  Other: TXSpaceChild;
  Sector: TXSpaceSector;
  Intersects: Boolean;
  Collision: TXCollisionInertia;
  {$IFDEF FPC}
  Stamp: Integer;
  AxisX, AxisY: Byte;
  IsSphereProj: Boolean;
  SelfMat, OtherMat: PMatrix;
  SelfX, SelfY, SelfR, OtherR, DX, DY, RSum: Single;
  OtherObj: TOSWBaseSceneObject;
  Colliders: TPersistentObjectList;
  ColliderList: PPointerObjectList;
  {$ENDIF}
begin
  Inc(FPartition.FCollisionStamp);
  {$IFDEF FPC}
  Stamp := FPartition.FCollisionStamp;
  AxisX := FPartition.FAxisX;
  AxisY := FPartition.FAxisY;
  IsSphereProj := (FBoundingMode = cbmSphere) and (FBoundingSpace = cbsProj);
  if IsSphereProj then
  begin
    if (not (ocAbsoluteMatrix in FSceneObject.FChanges)) and (FSceneObject.FAbsoluteMatrix <> nil) then
      SelfMat := FSceneObject.FAbsoluteMatrix
    else
      SelfMat := FSceneObject.AbsoluteMatrixAsAddress;
    SelfX := SelfMat^[3, AxisX];
    SelfY := SelfMat^[3, AxisY];
    if FBoundingData <> cbdGeometry then
      SelfR := FRadius
    else
      SelfR := FSceneObject.BoundingSphereRadius;
  end
  else
  begin
    SelfX := 0;
    SelfY := 0;
    SelfR := 0;
  end;
  for I := FContacts.Count - 1 downto 0 do
  begin
    Other := TXSpaceChild(FContacts.List^[I]);
    Other.FCollisionStamp := Stamp;
    if IsSphereProj and (Other.FBoundingMode = cbmSphere) and (Other.FBoundingSpace = cbsProj) then
    begin
      OtherObj := Other.FSceneObject;
      if (not (ocAbsoluteMatrix in OtherObj.FChanges)) and (OtherObj.FAbsoluteMatrix <> nil) then
        OtherMat := OtherObj.FAbsoluteMatrix
      else
        OtherMat := OtherObj.AbsoluteMatrixAsAddress;
      if Other.FBoundingData <> cbdGeometry then
        OtherR := Other.FRadius
      else
        OtherR := OtherObj.BoundingSphereRadius;
      DX := OtherMat^[3, AxisX] - SelfX;
      DY := OtherMat^[3, AxisY] - SelfY;
      RSum := SelfR + (FCollisionMargin + Other.FCollisionMargin) + OtherR;
      Intersects := (DX * DX + DY * DY) <= (RSum * RSum);
    end
    else if (FBoundingSpace = cbsAbs) or (Other.FBoundingSpace = cbsAbs) then
      Intersects := cCollisionDeltaCheckerAbs[FBoundingMode, Other.FBoundingMode](Self, Other,
        FCollisionMargin + Other.FCollisionMargin)
    else
      Intersects := cCollisionDeltaCheckerProj[FBoundingMode, Other.FBoundingMode](Self, Other,
        FCollisionMargin + Other.FCollisionMargin);
    if not Intersects then
    begin
      FContacts.Delete(I);
      Other.FContacts.Remove(Self);
      if Other.FPriority > FPriority then
        FPartition.DoUnCollided(Other.FSceneObject, FSceneObject)
      else
        FPartition.DoUnCollided(FSceneObject, Other.FSceneObject);
    end
    else
    begin
      Collision := TXCollisionInertia(FCollisionObject);
      if (Collision <> nil) and (Other.FCollisionObject <> nil) then
        Collision.DoProcessObject(Other.FSceneObject);
    end;
  end;
  for I := FSectors.Count - 1 downto 0 do
  begin
    Sector := TXSpaceSector(FSectors.List^[I]);
    if Sector.FCollisionCount > 1 then
    begin
      Colliders := Sector.FColliders;
      if (Colliders <> nil) and (Colliders.Count > 0) then
      begin
        ColliderList := Colliders.List;
        for J := Colliders.Count - 1 downto 0 do
        begin
          Other := TXSpaceChild(ColliderList^[J]);
          if (Other <> Self) and (Other.FCollisionStamp <> Stamp) and Other.FCollisionEnabled then
          begin
            Other.FCollisionStamp := Stamp;
            if IsSphereProj and (Other.FBoundingMode = cbmSphere) and (Other.FBoundingSpace = cbsProj) then
            begin
              OtherObj := Other.FSceneObject;
              if (not (ocAbsoluteMatrix in OtherObj.FChanges)) and (OtherObj.FAbsoluteMatrix <> nil) then
                OtherMat := OtherObj.FAbsoluteMatrix
              else
                OtherMat := OtherObj.AbsoluteMatrixAsAddress;
              if Other.FBoundingData <> cbdGeometry then
                OtherR := Other.FRadius
              else
                OtherR := OtherObj.BoundingSphereRadius;
              DX := OtherMat^[3, AxisX] - SelfX;
              DY := OtherMat^[3, AxisY] - SelfY;
              RSum := SelfR + OtherR;
              Intersects := (DX * DX + DY * DY) <= (RSum * RSum);
            end
            else if (FBoundingSpace = cbsAbs) or (Other.FBoundingSpace = cbsAbs) then
              Intersects := cCollisionCheckerAbs[FBoundingMode, Other.FBoundingMode](Self, Other)
            else
              Intersects := cCollisionCheckerProj[FBoundingMode, Other.FBoundingMode](Self, Other);
            if Intersects then
            begin
              FContacts.Add(Other);
              Other.FContacts.Add(Self);
              if Other.FPriority > FPriority then
                FPartition.DoCollided(Other.FSceneObject, FSceneObject)
              else
                FPartition.DoCollided(FSceneObject, Other.FSceneObject);
              Collision := TXCollisionInertia(FCollisionObject);
              if (Collision <> nil) and (Other.FCollisionObject <> nil) then
                Collision.DoProcessObject(Other.FSceneObject);
            end;
          end;
        end;
      end;
    end;
  end;
  {$ELSE}
  for I := FContacts.Count - 1 downto 0 do
  begin
    Other := TXSpaceChild(FContacts.List^[I]);
    Other.FCollisionStamp := FPartition.FCollisionStamp;
    if (FBoundingSpace = cbsAbs) or (Other.FBoundingSpace = cbsAbs) then
      Intersects := cCollisionDeltaCheckerAbs[FBoundingMode, Other.FBoundingMode](Self, Other,
        FCollisionMargin + Other.FCollisionMargin)
    else
      Intersects := cCollisionDeltaCheckerProj[FBoundingMode, Other.FBoundingMode](Self, Other,
        FCollisionMargin + Other.FCollisionMargin);
    if not Intersects then
    begin
      FContacts.Delete(I);
      Other.FContacts.Remove(Self);
      if Other.FPriority > FPriority then
        FPartition.DoUnCollided(Other.FSceneObject, FSceneObject)
      else
        FPartition.DoUnCollided(FSceneObject, Other.FSceneObject);
    end
    else
    begin
      Collision := TXCollisionInertia(FCollisionObject);
      if (Collision <> nil) and (Other.FCollisionObject <> nil) then
        Collision.DoProcessObject(Other.FSceneObject);
    end;
  end;
  for I := FSectors.Count - 1 downto 0 do
  begin
    Sector := TXSpaceSector(FSectors.List^[I]);
    if Sector.FCollisionCount > 1 then
      for J := Sector.Count - 1 downto 0 do
        if TXSpaceChild(Sector.List^[J]).FCollisionEnabled and
          (TObject(Sector.List^[J]) <> Self) and
          (TXSpaceChild(Sector.List^[J]).FCollisionStamp <> Sector.FPartition.FCollisionStamp) then
        begin
          Other := TXSpaceChild(Sector.List^[J]);
          Other.FCollisionStamp := Sector.FPartition.FCollisionStamp;
          if (FBoundingSpace = cbsAbs) or (Other.FBoundingSpace = cbsAbs) then
            Intersects := cCollisionCheckerAbs[FBoundingMode, Other.FBoundingMode](Self, Other)
          else
            Intersects := cCollisionCheckerProj[FBoundingMode, Other.FBoundingMode](Self, Other);
          if Intersects then
          begin
            FContacts.Add(Other);
            Other.FContacts.Add(Self);
            if Other.FPriority > FPriority then
              Sector.FPartition.DoCollided(Other.FSceneObject, FSceneObject)
            else
              Sector.FPartition.DoCollided(FSceneObject, Other.FSceneObject);
            Collision := TXCollisionInertia(FCollisionObject);
            if (Collision <> nil) and (Other.FCollisionObject <> nil) then
              Collision.DoProcessObject(Other.FSceneObject);
          end;
        end;
  end;
  {$ENDIF}
  Collision := TXCollisionInertia(FCollisionObject);
  if (Collision <> nil) and Collision.FProcessing then Collision.DoAfterProcess;
end;
{ @end $820058 }

{ @routine $8202A0 TXSpaceChild_Update }
procedure TXSpaceChild.Update;
var
  MinX, MinY, MaxX, MaxY: Integer;
  OldMinX, OldMinY, OldMaxX, OldMaxY: Integer;
  InterestCount: Integer;
  Box: TAABB;
  HalfWidth, HalfHeight: Single;
  Sector: TXSpaceSector;
  I, X, Y: Integer;
begin
  Box := AxisAlignedBoundingBox;
  OffsetAABB(Box, FSceneObject.AbsolutePositionAsAddress^);
  with FPartition do
  begin
    if FSectors = nil then Exit;
    {$IFDEF FPC}
    HalfWidth := FHalfWidth;
    HalfHeight := FHalfHeight;
    {$ELSE}
    HalfWidth := (FColumns div 2) * FCellWidth +
      (FColumns mod 2) * 0.5 * FCellWidth;
    HalfHeight := (FRows div 2) * FCellHeight +
      (FRows mod 2) * 0.5 * FCellHeight;
    {$ENDIF}
    MinX := OSWGeometry.Trunc((Box.Min[FAxisX] + HalfWidth) / FCellWidth);
    MinY := OSWGeometry.Trunc((Box.Min[FAxisY] + HalfHeight) / FCellHeight);
    MaxX := OSWGeometry.Trunc((Box.Max[FAxisX] + HalfWidth) / FCellWidth);
    MaxY := OSWGeometry.Trunc((Box.Max[FAxisY] + HalfHeight) / FCellHeight);
    if MinX < 0 then MinX := 0
    else if MinX >= FColumns then MinX := FColumns - 1;
    if MinY < 0 then MinY := 0
    else if MinY >= FRows then MinY := FRows - 1;
    if MaxX < 0 then MaxX := 0
    else if MaxX >= FColumns then MaxX := FColumns - 1;
    if MaxY < 0 then MaxY := 0
    else if MaxY >= FRows then MaxY := FRows - 1;
    if (MinX <> FCellMinX) or (MinY <> FCellMinY) or
       (MaxX <> FCellMaxX) or (MaxY <> FCellMaxY) or (Self.FSectors.Count = 0) then
    begin
      InterestCount := 0;
      for I := Self.FSectors.Count - 1 downto 0 do
      begin
        Sector := TXSpaceSector(Self.FSectors.List^[I]);
        if (Sector.FCellX < MinX) or (Sector.FCellX > MaxX) or
           (Sector.FCellY < MinY) or (Sector.FCellY > MaxY) then
        begin
          InterestCount := Sector.FInterestCount + InterestCount;
          Self.FSectors.Delete(I);
          Sector.ExcludeSpaceChild(Self, False);
        end;
      end;
      OldMinX := FCellMinX;
      OldMinY := FCellMinY;
      OldMaxX := FCellMaxX;
      OldMaxY := FCellMaxY;
      FCellMinX := MinX;
      FCellMinY := MinY;
      FCellMaxX := MaxX;
      FCellMaxY := MaxY;
      for Y := MinY to MaxY do
        for X := MinX to MaxX do
          if (OldMinX > X) or (OldMaxX < X) or (OldMinY > Y) or (OldMaxY < Y) then
          begin
            Sector := FPartition.FSectors[X][Y];
            InterestCount := Sector.FInterestCount + InterestCount;
            Self.FSectors.Add(Sector);
            Sector.Add(Self);
            if FCollisionEnabled then
            begin
              Sector.FCollisionCount := Sector.FCollisionCount + 1;
              {$IFDEF FPC}
              if Sector.FColliders <> nil then Sector.FColliders.Add(Self);
              {$ENDIF}
            end;
          end;
      if (InterestCount > 0) and Assigned(FPartition.FOnSectorsChanged) then
          FPartition.FOnSectorsChanged(Self, OldMinX, OldMinY, OldMaxX, OldMaxY);
    end;
    if FCollisionEnabled then UpdateCollidedObjects;
  end;
end;
{ @end $8202A0 }

{ @routine $820600 TXSpaceSector_Create }
constructor TXSpaceSector.Create(Partition: TXSpacePartition);
begin
  inherited Create;
  FPartition := Partition;
  FCollisionCount := 0;
  FRenderStamp := 0;
  ReleaseStorageOnClear := False;
  {$IFDEF FPC}
  FColliders := TPersistentObjectList.Create;
  FColliders.ReleaseStorageOnClear := False;
  {$ENDIF}
  FCachedX := 1048576;
  FCachedY := 1048576;
  FRect.Left := 1048576;
  FRect.Top := 1048576;
  FRect.Right := 1048576;
  FRect.Bottom := 1048576;
  FExtendedRect.Left := 1048576;
  FExtendedRect.Top := 1048576;
  FExtendedRect.Right := 1048576;
  FExtendedRect.Bottom := 1048576;
end;
{ @end $820600 }

{ @routine $820690 TXSpaceSector_Destroy }
destructor TXSpaceSector.Destroy;
begin
  ClearSpaceChildren(True);
  {$IFDEF FPC}
  FColliders.Free;
  FColliders := nil;
  {$ENDIF}
  inherited;
end;
{ @end $820690 }

procedure TXSpaceSector.Assign(Source: TXSpaceSector);
begin
  if not Assigned(Source) then Exit;
  FPartition := Source.FPartition;
  FCellX := Source.FCellX;
  FCellY := Source.FCellY;
  FCollisionCount := Source.FCollisionCount;
  FCachedX := 1048576;
  FCachedY := 1048576;
  FRect.Left := 1048576;
  FRect.Top := 1048576;
  FRect.Right := 1048576;
  FRect.Bottom := 1048576;
  FExtendedRect.Left := 1048576;
  FExtendedRect.Top := 1048576;
  FExtendedRect.Right := 1048576;
  FExtendedRect.Bottom := 1048576;
  ClearSpaceChildren(True);
end;

function TXSpaceSector.GetCollisionDetection: Boolean;
begin
  Result := FCollisionCount > 0;
end;

{ @routine $8206C0 TXSpaceSector_GetPositionX }
function TXSpaceSector.GetPositionX: Single;
begin
  if FCachedX <> 1048576 then Result := FCachedX
  else
  begin
    FCachedX := FCellX * FPartition.FCellWidth + FPartition.FCellWidth * 0.5 -
      ((FPartition.FColumns div 2) * FPartition.FCellWidth +
       (FPartition.FColumns mod 2) * 0.5 * FPartition.FCellWidth);
    Result := FCachedX;
  end;
end;
{ @end $8206C0 }

{ @routine $82075C TXSpaceSector_GetPositionY }
function TXSpaceSector.GetPositionY: Single;
begin
  if FCachedY <> 1048576 then Result := FCachedY
  else
  begin
    FCachedY := FCellY * FPartition.FCellHeight + FPartition.FCellHeight * 0.5 -
      ((FPartition.FRows div 2) * FPartition.FCellHeight +
       (FPartition.FRows mod 2) * 0.5 * FPartition.FCellHeight);
    Result := FCachedY;
  end;
end;
{ @end $82075C }

{ @routine $8207F8 TXSpaceSector_GetRectExtents }
function TXSpaceSector.GetRectExtents: TXFloatRect;
var
  X, Y: Single;
begin
  if FRect.Left <> 1048576 then Result := FRect
  else
  begin
    X := GetPositionX;
    Y := GetPositionY;
    FRect.Left := X - FPartition.FCellWidth * 0.5;
    FRect.Top := Y - FPartition.FCellHeight * 0.5;
    FRect.Right := X + FPartition.FCellWidth * 0.5;
    FRect.Bottom := Y + FPartition.FCellHeight * 0.5;
    Result := FRect;
  end;
end;
{ @end $8207F8 }

{ @routine $8208A4 TXSpaceSector_GetRectBorderExtents }
function TXSpaceSector.GetRectBorderExtents: TXFloatRect;
var
  Horizon: TXHorizonRender;
  X, Y, BorderSize: Single;
begin
  Horizon := TXRenderTree(FPartition.FParent.FParent).FHorizon;
  if Horizon.FEnabled and Horizon.TerrainBorders.Enabled then
  begin
    if FExtendedRect.Left <> 1048576 then Result := FExtendedRect
    else
    begin
      X := GetPositionX;
      Y := GetPositionY;
      BorderSize := Horizon.TerrainBorders.BorderSize;
      if FCellX = 0 then
      begin
        FExtendedRect.Left := X - FPartition.FCellWidth * 0.5 - BorderSize;
        FExtendedRect.Right := FPartition.FCellWidth * 0.5 + X;
      end
      else if FCellX = FPartition.FColumns - 1 then
      begin
        FExtendedRect.Left := X - FPartition.FCellWidth * 0.5;
        FExtendedRect.Right := FPartition.FCellWidth * 0.5 + X + BorderSize;
      end
      else
      begin
        FExtendedRect.Left := X - FPartition.FCellWidth * 0.5;
        FExtendedRect.Right := FPartition.FCellWidth * 0.5 + X;
      end;
      if FCellY = 0 then
      begin
        FExtendedRect.Top := Y - FPartition.FCellHeight * 0.5 - BorderSize;
        FExtendedRect.Bottom := FPartition.FCellHeight * 0.5 + Y;
      end
      else if FCellY = FPartition.FRows - 1 then
      begin
        FExtendedRect.Top := Y - FPartition.FCellHeight * 0.5;
        FExtendedRect.Bottom := FPartition.FCellHeight * 0.5 + Y + BorderSize;
      end
      else
      begin
        FExtendedRect.Top := Y - FPartition.FCellHeight * 0.5;
        FExtendedRect.Bottom := FPartition.FCellHeight * 0.5 + Y;
      end;
      Result := FExtendedRect;
    end;
  end
  else if FRect.Left <> 1048576 then Result := FRect
  else
  begin
    X := GetPositionX;
    Y := GetPositionY;
    FRect.Left := X - FPartition.FCellWidth * 0.5;
    FRect.Top := Y - FPartition.FCellHeight * 0.5;
    FRect.Right := FPartition.FCellWidth * 0.5 + X;
    FRect.Bottom := FPartition.FCellHeight * 0.5 + Y;
    Result := FRect;
  end;
end;
{ @end $8208A4 }

{ @routine $820B0C TXSpaceSector_GetMinX }
function TXSpaceSector.GetMinX: Single;
var Rect: TXFloatRect;
begin
  Rect := GetRectExtents;
  Result := Rect.Left;
end;
{ @end $820B0C }

{ @routine $820B2C TXSpaceSector_GetMaxX }
function TXSpaceSector.GetMaxX: Single;
var Rect: TXFloatRect;
begin
  Rect := GetRectExtents;
  Result := Rect.Right;
end;
{ @end $820B2C }

{ @routine $820B4C TXSpaceSector_GetMinY }
function TXSpaceSector.GetMinY: Single;
var Rect: TXFloatRect;
begin
  Rect := GetRectExtents;
  Result := Rect.Top;
end;
{ @end $820B4C }

{ @routine $820B6C TXSpaceSector_GetMaxY }
function TXSpaceSector.GetMaxY: Single;
var Rect: TXFloatRect;
begin
  Rect := GetRectExtents;
  Result := Rect.Bottom;
end;
{ @end $820B6C }

{ @routine $820B8C TXSpaceSector_SetNotifyCount }
procedure TXSpaceSector.SetNotifyCount(Value: Integer);
begin
  if Value >= 0 then
    FInterestCount := Value;
end;
{ @end $820B8C }

procedure TXSpaceSector.IncludeSpaceChild(Child: TXSpaceChild; NotifyChild: Boolean);
begin
  if IndexOfSpaceChild(Child) = -1 then
  begin
    Add(Child);
    if Child.FCollisionEnabled then
    begin
      Inc(FCollisionCount);
      {$IFDEF FPC}
      if FColliders <> nil then FColliders.Add(Child);
      {$ENDIF}
    end;
    if NotifyChild then Child.IncludeToSpaceSector(Self, False);
  end;
end;

{ @routine $820B94 TXSpaceSector_ExcludeSpaceChild }
procedure TXSpaceSector.ExcludeSpaceChild(Child: TXSpaceChild; NotifyChild: Boolean);
begin
  if (Remove(Child) >= 0) and Child.FCollisionEnabled then
  begin
    if FCollisionCount > 0 then Dec(FCollisionCount);
    {$IFDEF FPC}
    if FColliders <> nil then FColliders.Remove(Child);
    {$ENDIF}
  end;
  if NotifyChild then Child.ExcludeFromSpaceSector(Self, False);
end;
{ @end $820B94 }

function TXSpaceSector.IndexOfSpaceChild(Child: TXSpaceChild): Integer;
begin
  Result := IndexOf(Child);
end;

{ @routine $820BCC TXSpaceSector_GetSpaceChild }
function TXSpaceSector.GetSpaceChild(Index: Integer): TXSpaceChild;
begin
  Result := TXSpaceChild(List^[Index]);
end;
{ @end $820BCC }

procedure TXSpaceSector.SetSpaceChild(Index: Integer; Child: TXSpaceChild; NotifyChild: Boolean);
var
  OldChild: TXSpaceChild;
begin
  if (Index >= 0) and (Index < Count) and (TXSpaceChild(List^[Index]) <> Child) then
  begin
    OldChild := TXSpaceChild(List^[Index]);
    List^[Index] := Child;
    if NotifyChild then
    begin
      Child.IncludeToSpaceSector(Self, False);
      OldChild.ExcludeFromSpaceSector(Self, False);
    end;
  end;
end;

{ @routine $820BD4 TXSpaceSector_ClearSpaceChildren }
procedure TXSpaceSector.ClearSpaceChildren(NotifyChildren: Boolean);
var
  I: Integer;
  Child: TXSpaceChild;
begin
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(FList^[I]);
    Delete(I);
    if NotifyChildren then Child.ExcludeFromSpaceSector(Self, False);
  end;
  {$IFDEF FPC}
  if FColliders <> nil then FColliders.Clear;
  FCollisionCount := 0;
  {$ENDIF}
end;
{ @end $820BD4 }

{ @routine $820C10 TXSpaceSector_AddSpaceChildrenToList }
procedure TXSpaceSector.AddSpaceChildrenToList(List: TPersistentObjectList);
begin
  List.AddObjects(Self);
end;
{ @end $820C10 }

{ @routine $820C18 TXSpaceSector_AddFilteredSpaceChildrenToList }
procedure TXSpaceSector.AddSpaceChildrenToList(Objects: TPersistentObjectList;
  CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); // @identity AddFilteredSpaceChildrenToList
var
  I: Integer;
  {$IFDEF FPC}
  Child: TXSpaceChild;
  ItemsPtr: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount <= 0 then Exit;
  ItemsPtr := FList;
  for I := 0 to FCount - 1 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if (not CollisionOnly or Child.FCollisionEnabled) and
       (not GameObjectsOnly or (Child.FIsGameObject and
         ((Owner = nil) or (TXGameObject(Child.FSceneObject).FOwnerPlayer = Owner)))) then
      Objects.Add(Child);
  end;
  {$ELSE}
  for I := 0 to FCount - 1 do
    if not CollisionOnly or TXSpaceChild(FList^[I]).FCollisionEnabled then
      if not GameObjectsOnly or (TXSpaceChild(FList^[I]).FSceneObject is TXGameObject) then
        if not GameObjectsOnly or (Owner = nil) or
          (TXGameObject(TXSpaceChild(FList^[I]).FSceneObject).FOwnerPlayer = Owner) then
          Objects.Add(FList^[I]);
  {$ENDIF}
end;
{ @end $820C18 }

{ @routine $820CA0 TXSpaceSector_AddSpaceGroupToListByOwner }
procedure TXSpaceSector.AddSpaceGroupToList(Objects: TPersistentObjectList; Owner: TObject); // @identity AddSpaceGroupToListByOwner
var
  I: Integer;
  Child: TXSpaceChild;
  Obj: TXGameObject;
begin
  for I := 0 to Count - 1 do
  begin
    Child := TXSpaceChild(List^[I]);
    if Child.FSceneObject.FVisible and {$IFDEF FPC}Child.FIsGameObject{$ELSE}(Child.FSceneObject is TXGameObject){$ENDIF} then
    begin
      Obj := TXGameObject(Child.FSceneObject);
      if (Obj.FGroup <> nil) and ((Owner = nil) or ((Owner <> nil) and (Obj.FOwnerPlayer = Owner))) then
        if Objects.IndexOf(Obj.FGroup) = -1 then Objects.Add(Obj.FGroup);
    end;
  end;
end;
{ @end $820CA0 }

procedure TXSpaceSector.AddSpaceGroupToList(Objects: TPersistentObjectList);
var
  I: Integer;
  Child: TXSpaceChild;
  Obj: TXGameObject;
begin
  for I := 0 to Count - 1 do
  begin
    Child := TXSpaceChild(List^[I]);
    if Child.FSceneObject.Visible and {$IFDEF FPC}Child.FIsGameObject{$ELSE}(Child.FSceneObject is TXGameObject){$ENDIF} then
    begin
      Obj := TXGameObject(Child.FSceneObject);
      if (Obj.FGroup <> nil) and (Objects.IndexOf(Obj.FGroup) = -1) then
        Objects.Add(Obj.FGroup);
    end;
  end;
end;

{ @routine $820D38 TXSpaceSector_HBRenderChildren }
procedure TXSpaceSector.HBRenderChildren(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
  X, Z: Single;
  {$IFDEF FPC}
  Stamp: Integer;
  HalfW, HalfH, CamX, CamY, CamZ, DX, DY, DZ, Dist2: Single;
  Pos: PVector4f;
  ItemsPtr: PPointerObjectList;
  SceneObj: TOSWBaseSceneObject;
  FarGroup, NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount = 0 then Exit;
  Stamp := FPartition.FRenderStamp;
  HalfW := FPartition.FWidth * 0.5;
  HalfH := FPartition.FHeight * 0.5;
  CamX := RCI.CameraPosition[0];
  CamY := RCI.CameraPosition[1];
  CamZ := RCI.CameraPosition[2];
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if Stamp > Child.FRenderStamp then
    begin
      SceneObj := Child.FSceneObject;
      if SceneObj.FVisible then
      begin
        Pos := SceneObj.AbsolutePositionAsAddress;
        X := Pos^[0];
        Z := Pos^[2];
        DX := CamX - X;
        DY := CamY - Pos^[1];
        DZ := CamZ - Z;
        Dist2 := DX * DX + DY * DY + DZ * DZ;
        Child.FViewDistance := Dist2;
        if (X < -HalfW) or (X > HalfW) or (Z < -HalfH) or (Z > HalfH) then
          Child.FRenderStamp := Stamp + 1
        else
          Child.FRenderStamp := Stamp;
        Child.FCachedInsideFrustum := FInsideFrustum and (Child.FCellMinX = Child.FCellMaxX) and (Child.FCellMinY = Child.FCellMaxY);
        FarGroup := Child.FFarRenderGroup;
        if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
          FastListAdd(FarGroup.Objects, Child)
        else
        begin
          NearGroup := Child.FNearRenderGroup;
          if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
          begin
            if Dist2 < NearGroup.MaxDist2 then FastListAdd(NearGroup.Objects, Child);
          end
          else
          begin
            Callbacks := Child.FRenderCallbacks;
            if Callbacks <> nil then FastAddShaderLODNormal(Callbacks, Dist2, Child);
          end;
        end;
      end;
    end;
  end;
  {$ELSE}
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      Child := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp > Child.FRenderStamp) and Child.FSceneObject.FVisible then
      begin
        Child.FViewDistance := VectorDistance2(RCI.CameraPosition, Child.FSceneObject.AbsolutePositionAsAddress^);
        X := Child.FSceneObject.AbsolutePositionAsAddress^[0];
        Z := Child.FSceneObject.AbsolutePositionAsAddress^[2];
        if (X < -Child.FPartition.FWidth * 0.5) or (X > Child.FPartition.FWidth * 0.5) or
           (Z < -Child.FPartition.FHeight * 0.5) or (Z > Child.FPartition.FHeight * 0.5) then
          Child.FRenderStamp := Child.FPartition.FRenderStamp + 1
        else Child.FRenderStamp := Child.FPartition.FRenderStamp;
        if (Child.FFarRenderGroup <> nil) and (Child.FViewDistance >= Child.FFarRenderGroup.MinDist2) then
          Child.FFarRenderGroup.Objects.Add(Child)
        else if (Child.FNearRenderGroup <> nil) and (Child.FViewDistance >= Child.FNearRenderGroup.MinDist2) then
        begin
          if Child.FViewDistance < Child.FNearRenderGroup.MaxDist2 then Child.FNearRenderGroup.Objects.Add(Child);
        end
        else if Child.FRenderCallbacks <> nil then Child.FRenderCallbacks.AddNormal(Child.FViewDistance, Child);
      end;
    end;
  {$ENDIF}
end;
{ @end $820D38 }

{ @routine $820E9C TXSpaceSector_HRenderChildren }
procedure TXSpaceSector.HRenderChildren(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  CamX, CamY, CamZ, DX, DY, DZ, Dist2: Single;
  Pos: PVector4f;
  SceneObj: TOSWBaseSceneObject;
  FarGroup, NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
  SectorInside: Boolean;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount = 0 then Exit;
  Stamp := FPartition.FRenderStamp;
  SectorInside := FInsideFrustum;
  CamX := RCI.CameraPosition[0];
  CamY := RCI.CameraPosition[1];
  CamZ := RCI.CameraPosition[2];
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if Stamp <> Child.FRenderStamp then
    begin
      Child.FRenderStamp := Stamp;
      SceneObj := Child.FSceneObject;
      if SceneObj.FVisible then
      begin
        if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
          Pos := @SceneObj.FAbsoluteMatrix^[3]
        else
          Pos := SceneObj.AbsolutePositionAsAddress;
        DX := CamX - Pos^[0];
        DY := CamY - Pos^[1];
        DZ := CamZ - Pos^[2];
        Dist2 := DX * DX + DY * DY + DZ * DZ;
        Child.FViewDistance := Dist2;
        Child.FCachedInsideFrustum := SectorInside and (Child.FCellMinX = Child.FCellMaxX) and (Child.FCellMinY = Child.FCellMaxY);
        FarGroup := Child.FFarRenderGroup;
        if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
          FastListAdd(FarGroup.Objects, Child)
        else
        begin
          NearGroup := Child.FNearRenderGroup;
          if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
          begin
            if Dist2 < NearGroup.MaxDist2 then FastListAdd(NearGroup.Objects, Child);
          end
          else
          begin
            Callbacks := Child.FRenderCallbacks;
            if Callbacks <> nil then FastAddShaderLODNormal(Callbacks, Dist2, Child);
          end;
        end;
      end;
    end;
  end;
  {$ELSE}
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      Child := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp <> Child.FRenderStamp) and Child.FSceneObject.FVisible then
      begin
        Child.FViewDistance := VectorDistance2(RCI.CameraPosition, Child.FSceneObject.AbsolutePositionAsAddress^);
        Child.FRenderStamp := Child.FPartition.FRenderStamp;
        if (Child.FFarRenderGroup <> nil) and (Child.FViewDistance >= Child.FFarRenderGroup.MinDist2) then
          Child.FFarRenderGroup.Objects.Add(Child)
        else if (Child.FNearRenderGroup <> nil) and (Child.FViewDistance >= Child.FNearRenderGroup.MinDist2) then
        begin
          if Child.FViewDistance < Child.FNearRenderGroup.MaxDist2 then Child.FNearRenderGroup.Objects.Add(Child);
        end
        else if Child.FRenderCallbacks <> nil then Child.FRenderCallbacks.AddNormal(Child.FViewDistance, Child);
      end;
    end;
  {$ENDIF}
end;
{ @end $820E9C }

{ @routine $820F74 TXSpaceSector_HRenderWCD }
procedure TXSpaceSector.HRenderWCD(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  CamX, CamY, CamZ, DX, DY, DZ, Dist2: Single;
  Pos: PVector4f;
  SceneObj: TOSWBaseSceneObject;
  FarGroup, NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
  SectorInside: Boolean;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount = 0 then Exit;
  Stamp := FPartition.FRenderStamp;
  SectorInside := FInsideFrustum;
  CamX := RCI.CameraPosition[0];
  CamY := RCI.CameraPosition[1];
  CamZ := RCI.CameraPosition[2];
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if Stamp <> Child.FRenderStamp then
    begin
      Child.FRenderStamp := Stamp;
      if not Child.FIsGameObject then
      begin
        SceneObj := Child.FSceneObject;
        if SceneObj.FVisible then
        begin
          Pos := SceneObj.AbsolutePositionAsAddress;
          DX := CamX - Pos^[0];
          DY := CamY - Pos^[1];
          DZ := CamZ - Pos^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          Child.FViewDistance := Dist2;
          Child.FCachedInsideFrustum := SectorInside and (Child.FCellMinX = Child.FCellMaxX) and (Child.FCellMinY = Child.FCellMaxY);
          FarGroup := Child.FFarRenderGroup;
          if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
            FastListAdd(FarGroup.Objects, Child)
          else
          begin
            NearGroup := Child.FNearRenderGroup;
            if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
            begin
              if Dist2 < NearGroup.MaxDist2 then FastListAdd(NearGroup.Objects, Child);
            end
            else
            begin
              Callbacks := Child.FRenderCallbacks;
              if Callbacks <> nil then FastAddShaderLODNormal(Callbacks, Dist2, Child);
            end;
          end;
        end;
      end;
    end;
  end;
  {$ELSE}
  if Count <> 0 then
    for I := Count - 1 downto 0 do
    begin
      Child := TXSpaceChild(List^[I]);
      if (FPartition.FRenderStamp <> Child.FRenderStamp) and Child.FSceneObject.FVisible and not (Child.FSceneObject is TXGameObject) then
      begin
        Child.FViewDistance := VectorDistance2(RCI.CameraPosition, Child.FSceneObject.AbsolutePositionAsAddress^);
        Child.FRenderStamp := Child.FPartition.FRenderStamp;
        if (Child.FFarRenderGroup <> nil) and (Child.FViewDistance >= Child.FFarRenderGroup.MinDist2) then
          Child.FFarRenderGroup.Objects.Add(Child)
        else if (Child.FNearRenderGroup <> nil) and (Child.FViewDistance >= Child.FNearRenderGroup.MinDist2) then
        begin
          if Child.FViewDistance < Child.FNearRenderGroup.MaxDist2 then Child.FNearRenderGroup.Objects.Add(Child);
        end
        else if Child.FRenderCallbacks <> nil then Child.FRenderCallbacks.AddNormal(Child.FViewDistance, Child);
      end;
    end;
  {$ENDIF}
end;
{ @end $820F74 }

{ @routine $821060 TXSpaceSector_RenderChildren }
procedure TXSpaceSector.RenderChildren(var RCI: TRenderContextInfo);
var
  Child: TXSpaceChild;
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  CamX, CamY, CamZ, DX, DY, DZ, Dist2: Single;
  Pos: PVector4f;
  SceneObj: TOSWBaseSceneObject;
  FarGroup, NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
  SectorInside: Boolean;
  {$ENDIF}
begin
  if FCount = 0 then Exit;
  case RCI.ObjectsSorting of
    osNone:
      {$IFDEF FPC}
      begin
        Stamp := FPartition.FRenderStamp;
        SectorInside := FInsideFrustum;
        CamX := RCI.CameraPosition[0];
        CamY := RCI.CameraPosition[1];
        CamZ := RCI.CameraPosition[2];
        ItemsPtr := FList;
        for I := FCount - 1 downto 0 do
        begin
          Child := TXSpaceChild(ItemsPtr^[I]);
          if Child.FRenderStamp <> Stamp then
          begin
            Child.FRenderStamp := Stamp;
            SceneObj := Child.FSceneObject;
            if SceneObj.FVisible then
            begin
              if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
                Pos := @SceneObj.FAbsoluteMatrix^[3]
              else
                Pos := SceneObj.AbsolutePositionAsAddress;
              DX := CamX - Pos^[0];
              DY := CamY - Pos^[1];
              DZ := CamZ - Pos^[2];
              Dist2 := DX * DX + DY * DY + DZ * DZ;
              Child.FViewDistance := Dist2;
              Child.FCachedInsideFrustum := SectorInside and (Child.FCellMinX = Child.FCellMaxX) and (Child.FCellMinY = Child.FCellMaxY);
              FarGroup := Child.FFarRenderGroup;
              if (FarGroup <> nil) and (Dist2 >= FarGroup.MinDist2) then
                FastListAdd(FarGroup.Objects, Child)
              else
              begin
                NearGroup := Child.FNearRenderGroup;
                if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDist2) then
                begin
                  if Dist2 < NearGroup.MaxDist2 then FastListAdd(NearGroup.Objects, Child);
                end
                else
                begin
                  Callbacks := Child.FRenderCallbacks;
                  if Callbacks <> nil then FastAddShaderLODNormal(Callbacks, Dist2, Child);
                end;
              end;
            end;
          end;
        end;
      end;
      {$ELSE}
      for I := FCount - 1 downto 0 do
        with TXSpaceChild(FList^[I]) do
          if FSceneObject.FVisible then Render(RCI);
      {$ENDIF}
    osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
      begin
        if FCount > FPartition.FSortDistances.FGrowthDelta then
        begin
          FPartition.FSortDistances.FGrowthDelta := FCount;
          FPartition.FSortedChildren.GrowthDelta := FPartition.FSortDistances.FGrowthDelta;
        end;
        case RCI.ObjectsSorting of
          osRenderBlendedLast:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
                if not Child.FSceneObject.Blended then Child.Render(RCI)
                else
                begin
                  FPartition.FSortedChildren.Add(Child.FSceneObject);
                  FPartition.FSortDistances.Add(Child.BarycenterSqrDistanceTo(RCI.CameraPosition) + 1);
                end;
            end;
          osRenderFarthestFirst:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FPartition.FSortedChildren.Add(Child.FSceneObject);
                FPartition.FSortDistances.Add(Child.BarycenterSqrDistanceTo(RCI.CameraPosition) + 1);
              end;
            end;
          osRenderNearestFirst:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FPartition.FSortedChildren.Add(Child.FSceneObject);
                FPartition.FSortDistances.Add(-1 - Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
        end;
      end;
  end;
end;
{ @end $821060 }

{ @routine $82121C TXSpaceSector_RenderChildrenIM }
procedure TXSpaceSector.RenderChildrenIM(var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  Child: TXSpaceChild;
  ItemsPtr: PPointerObjectList;
  CamX, CamY, CamZ, DX, DY, DZ, Dist2: Single;
  Pos: PVector4f;
  SceneObj: TOSWBaseSceneObject;
  NearGroup: TXRenderPoolItem;
  Callbacks: TXRenderShaderLODList;
  SectorInside: Boolean;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount = 0 then Exit;
  Stamp := FPartition.FRenderStamp;
  SectorInside := FInsideFrustum;
  CamX := RCI.CameraPosition[0];
  CamY := RCI.CameraPosition[1];
  CamZ := RCI.CameraPosition[2];
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if Child.FRenderStamp <> Stamp then
    begin
      Child.FRenderStamp := Stamp;
      SceneObj := Child.FSceneObject;
      if SceneObj.FVisible then
      begin
        if (not (ocAbsoluteMatrix in SceneObj.FChanges)) and (SceneObj.FAbsoluteMatrix <> nil) then
          Pos := @SceneObj.FAbsoluteMatrix^[3]
        else
          Pos := SceneObj.AbsolutePositionAsAddress;
        DX := CamX - Pos^[0];
        DY := CamY - Pos^[1];
        DZ := CamZ - Pos^[2];
        Dist2 := DX * DX + DY * DY + DZ * DZ;
        Child.FViewDistance := Dist2;
        Child.FCachedInsideFrustum := SectorInside and (Child.FCellMinX = Child.FCellMaxX) and (Child.FCellMinY = Child.FCellMaxY);
        NearGroup := Child.FNearRenderGroup;
        if (NearGroup <> nil) and (Dist2 >= NearGroup.MinDistIM2) then
        begin
          if Dist2 < NearGroup.MaxDistIM2 then FastListAdd(NearGroup.Objects, Child);
        end
        else
        begin
          Callbacks := Child.FRenderCallbacks;
          if Callbacks <> nil then FastAddShaderLODIM(Callbacks, Dist2, Child);
        end;
      end;
    end;
  end;
  {$ELSE}
  if Count = 0 then Exit;
  for I := Count - 1 downto 0 do
    with TXSpaceChild(List^[I]) do
      if FSceneObject.FVisible then RenderIM(RCI);
  {$ENDIF}
end;
{ @end $82121C }

{ @routine $821254 TXSpaceSector_RenderChildrenHighLOD }
procedure TXSpaceSector.RenderChildrenHighLOD(var RCI: TRenderContextInfo);
var
  Child: TXSpaceChild;
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  {$ENDIF}
begin
  if FCount = 0 then Exit;
  case RCI.ObjectsSorting of
    osNone:
      {$IFDEF FPC}
      begin
        Stamp := FPartition.FRenderStamp;
        ItemsPtr := FList;
        for I := FCount - 1 downto 0 do
        begin
          Child := TXSpaceChild(ItemsPtr^[I]);
          if (Child.FRenderStamp <> Stamp) and Child.FSceneObject.FVisible then Child.RenderHighLOD(RCI);
        end;
      end;
      {$ELSE}
      for I := FCount - 1 downto 0 do
        begin
          Child := TXSpaceChild(FList^[I]);
          if Child.FSceneObject.FVisible then Child.RenderHighLOD(RCI);
        end;
      {$ENDIF}
    osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
      begin
        if FCount > FPartition.FSortDistances.FGrowthDelta then
        begin
          FPartition.FSortDistances.FGrowthDelta := FCount;
          FPartition.FSortedChildren.GrowthDelta := FPartition.FSortDistances.FGrowthDelta;
        end;
        case RCI.ObjectsSorting of
          osRenderBlendedLast:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
                if not Child.FSceneObject.Blended then Child.RenderHighLOD(RCI)
                else
                begin
                  FPartition.FSortedChildren.Add(Child.FSceneObject);
                  FPartition.FSortDistances.Add(Child.BarycenterSqrDistanceTo(RCI.CameraPosition) + 1);
                end;
            end;
          osRenderFarthestFirst:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FPartition.FSortedChildren.Add(Child.FSceneObject);
                FPartition.FSortDistances.Add(Child.BarycenterSqrDistanceTo(RCI.CameraPosition) + 1);
              end;
            end;
          osRenderNearestFirst:
            for I := FCount - 1 downto 0 do
            begin
              Child := TXSpaceChild(FList^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FPartition.FSortedChildren.Add(Child.FSceneObject);
                FPartition.FSortDistances.Add(-1 - Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
        end;
      end;
  end;
end;
{ @end $821254 }

{ @routine $821410 TXSpaceSector_RenderChildrenLowLOD }
procedure TXSpaceSector.RenderChildrenLowLOD(var RCI: TRenderContextInfo);
var
  Child: TXSpaceChild;
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  {$ENDIF}
begin
  if FCount = 0 then Exit;
  {$IFDEF FPC}
  Stamp := FPartition.FRenderStamp;
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if (Child.FRenderStamp <> Stamp) and Child.FSceneObject.FVisible and Child.FIsGameObject then Child.RenderLowLOD(RCI);
  end;
  {$ELSE}
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(FList^[I]);
    if Child.FSceneObject.FVisible and (Child.FSceneObject is TXGameObject) then Child.RenderLowLOD(RCI);
  end;
  {$ENDIF}
end;
{ @end $821410 }

{ @routine $821460 TXSpaceSector_RenderWCDHighLOD }
procedure TXSpaceSector.RenderWCDHighLOD(var RCI: TRenderContextInfo);
var
  Child: TXSpaceChild;
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  ItemsPtr: PPointerObjectList;
  {$ENDIF}
begin
  if FCount = 0 then Exit;
  {$IFDEF FPC}
  Stamp := FPartition.FRenderStamp;
  ItemsPtr := FList;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ItemsPtr^[I]);
    if (Child.FRenderStamp <> Stamp) and Child.FSceneObject.FVisible and (not Child.FIsGameObject) then Child.RenderHighLOD(RCI);
  end;
  {$ELSE}
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(FList^[I]);
    if Child.FSceneObject.FVisible and not (Child.FSceneObject is TXGameObject) then Child.RenderHighLOD(RCI);
  end;
  {$ENDIF}
end;
{ @end $821460 }

{ @routine $8214B0 TXSpaceSector_DoProgress }
procedure TXSpaceSector.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
  {$IFDEF FPC}
  Stamp: Integer;
  Child: TXSpaceChild;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if FCount <= 0 then Exit;
  Stamp := FPartition.FUpdateStamp;
  for I := FCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(FList^[I]);
    if Child.FUpdateStamp <> Stamp then
    begin
      Child.FUpdateStamp := Stamp;
      Child.FSceneObject.DoProgress(Times);
    end;
  end;
  {$ELSE}
  for I := Count - 1 downto 0 do TXSpaceChild(List^[I]).Progress(Times);
  {$ENDIF}
end;
{ @end $8214B0 }

function TXSpaceSector.PrepareSpaceChildren(Material: TOSWLibMaterial): TOSWLibMaterial;
var
  I, Next: Integer;

  function GetNextGameObject(Last: Integer): Integer;
  var
    Index: Integer;
  begin
    Result := -1;
    for Index := Last downto 0 do
      if {$IFDEF FPC}TXSpaceChild(List^[Index]).FIsGameObject{$ELSE}TXSpaceChild(List^[Index]).FSceneObject is TXGameObject{$ENDIF} then
        if TXGameObject(TXSpaceChild(List^[Index]).FSceneObject).GetLibMaterial <> nil then
        begin
          Result := Index;
          Break;
        end;
  end;

  function GetNextGameObjectByMat(Last: Integer; Mat: TOSWLibMaterial): Integer;
  var
    Index: Integer;
  begin
    Result := -1;
    for Index := Last downto 0 do
      if {$IFDEF FPC}TXSpaceChild(List^[Index]).FIsGameObject{$ELSE}TXSpaceChild(List^[Index]).FSceneObject is TXGameObject{$ENDIF} then
        if TXGameObject(TXSpaceChild(List^[Index]).FSceneObject).GetLibMaterial = Mat then
        begin
          Result := Index;
          Break;
        end;
  end;
begin
  Result := Material;
  if Count <= 0 then Exit;
  if Result <> nil then Next := GetNextGameObjectByMat(Count - 1, Result);
  if (Result = nil) or (Next = -1) then
  begin
    Next := GetNextGameObject(Count - 1);
    if Next > -1 then Result := TXGameObject(TXSpaceChild(List^[Next]).FSceneObject).GetLibMaterial;
  end;
  if (Result = nil) or (Next <= -1) then Exit;
  for I := Count - 1 downto 0 do
  begin
    if Next > -1 then Exchange(I, Next)
    else
    begin
      Next := GetNextGameObject(I);
      if Next <= -1 then Break;
      Result := TXGameObject(TXSpaceChild(List^[Next]).FSceneObject).GetLibMaterial;
    end;
    Next := GetNextGameObjectByMat(Next - 1, Result);
  end;
end;

{ @routine $8214D8 TXSpacePartition_CreateSectorArray }
procedure TXSpacePartition.CreateSectorArray;
var
  X, Y: Integer;
begin
  DestroySectorArray;
  FColumns := OSWGeometry.Ceil(FWidth / FCellWidth);
  FRows := OSWGeometry.Ceil(FHeight / FCellHeight);
  {$IFDEF FPC}
  FHalfWidth := (FColumns div 2) * FCellWidth + (FColumns mod 2) * 0.5 * FCellWidth;
  FHalfHeight := (FRows div 2) * FCellHeight + (FRows mod 2) * 0.5 * FCellHeight;
  {$ENDIF}
  SetLength(FSectors, FColumns, FRows);
  for Y := 0 to FRows - 1 do
    for X := 0 to FColumns - 1 do
    begin
      FSectors[X, Y] := TXSpaceSector.Create(Self);
      FSectors[X, Y].FCellX := X;
      FSectors[X, Y].FCellY := Y;
      {$IFDEF FPC}
      FSectors[X, Y].FCachedX := X * FCellWidth + FCellWidth * 0.5 - FHalfWidth;
      FSectors[X, Y].FCachedY := Y * FCellHeight + FCellHeight * 0.5 - FHalfHeight;
      FSectors[X, Y].FRect.Left := FSectors[X, Y].FCachedX - FCellWidth * 0.5;
      FSectors[X, Y].FRect.Right := FSectors[X, Y].FCachedX + FCellWidth * 0.5;
      FSectors[X, Y].FRect.Top := FSectors[X, Y].FCachedY - FCellHeight * 0.5;
      FSectors[X, Y].FRect.Bottom := FSectors[X, Y].FCachedY + FCellHeight * 0.5;
      {$ENDIF}
    end;
  FRenderStamp := 0;
  FUpdateStamp := 0;
  FCollisionStamp := 0;
  FVisibilityHeightMargin := 0;
  UpdateSpaceChildren;
end;
{ @end $8214D8 }

{ @routine $8215C8 TXSpacePartition_DestroySectorArray }
procedure TXSpacePartition.DestroySectorArray;
var
  X, Y: Integer;
begin
  if FSectors <> nil then
  begin
    for Y := 0 to FRows - 1 do
      for X := 0 to FColumns - 1 do
      begin
        FSectors[X, Y].Destroy;
        FSectors[X, Y] := nil;
      end;
    FSectors := nil;
  end;
  FNearPools.Clear;
  FFarPools.Clear;
  FShaderPools.Clear;
  FExtraPools.Clear;
  FExtraShaderPools.Clear;
  FRenderChildren.Clear;
end;
{ @end $8215C8 }

{ @routine $82167C TXSpacePartition_SetSpacePartitionProperties }
procedure TXSpacePartition.SetSpacePartitionProperties(Width, Height, CellWidth, CellHeight: Single);
begin
  FWidth := Width;
  FHeight := Height;
  FCellWidth := CellWidth;
  FCellHeight := CellHeight;
  FMinColumn := 0;
  FMinRow := 0;
  FMaxColumn := 0;
  FMaxRow := 0;
  CreateSectorArray;
end;
{ @end $82167C }

{ @routine $8216CC TXSpacePartition_SortPickedObjectsByDistance }
procedure TXSpacePartition.SortPickedObjectsByDistance(Objects: TPersistentObjectList; Origin: TAffineVector);
var
  I, J: Integer;
begin
  for I := 0 to Objects.Count - 1 do
    for J := 0 to I - 1 do
    begin
      if VectorDistance(AffineVectorMake(TOSWBaseSceneObject(Objects[I]).AbsolutePositionAsAddress^), Origin) <
        VectorDistance(AffineVectorMake(TOSWBaseSceneObject(Objects[J]).AbsolutePositionAsAddress^), Origin) then
        Objects.Exchange(I, J);
    end;
end;
{ @end $8216CC }

{ @routine $82176C TXSpacePartition_GetPickedObjectsInRay }
procedure TXSpacePartition.GetPickedObjectsInRay(Objects: TPersistentObjectList; Start, Finish: TAffineVector);
var
  Cell: TXSpaceSector;
  NextPosition, Position, Direction, Nearest: TAffineVector;
  Step, Distance, Radius, DistanceAlongRay: Single;
  I, J, GroupCount: Integer;
  Group: Pointer;
  Bounds: TBoundingBox;
  Obj: TXGameObject;
  Intersects: Boolean;
begin
  Direction := VectorSubtract(Finish, Start);
  if VectorLength(Direction) > 0 then NormalizeVector(Direction)
  else Direction := XVector;
  Step := 0.1;
  Position := Start;
  while VectorDistance(Start, Position) < VectorDistance(Start, Finish) do
  begin
    Cell := GetSpaceSectorByPosition(Position[0], Position[2]);
    if Cell <> nil then
    begin
      for I := Cell.Count - 1 downto 0 do
        if {$IFDEF FPC}TXSpaceChild(Cell.List^[I]).FIsGameObject{$ELSE}TXSpaceChild(Cell.Get(I)).FSceneObject is TXGameObject{$ENDIF} then
        begin
          Obj := TXGameObject(TXSpaceChild(Cell.List^[I]).FSceneObject);
          if Obj.FVisible and Obj.GetPlayableObject then
          begin
            if Obj.FObjectData.FCollisionMesh.FBoundingMode = cbmSphere then
            begin
              Radius := Obj.BoundingSphereRadius;
              Nearest := PointSegmentClosestPoint(AffineVectorMake(Obj.AbsolutePositionAsAddress^), Start, Finish);
              Distance := VectorDistance(AffineVectorMake(Obj.AbsolutePositionAsAddress^), Nearest);
              Intersects := Radius * 1 > Distance;
            end
            else
            begin
              Bounds := TXSpaceChild(Cell.List^[I]).BoundingBoxTransformed;
              Intersects := SegmentAABBIntersect(Bounds, Start, Finish);
            end;
            if Intersects then
              if Objects.IndexOf(Obj) = -1 then
                Objects.Add(Obj);
          end;
        end;
      NextPosition := Position;
      while (PositionXToIndexSectorArray(Position[0]) = PositionXToIndexSectorArray(NextPosition[0])) and
            (PositionYToIndexSectorArray(Position[2]) = PositionYToIndexSectorArray(NextPosition[2])) do
      begin
        AddVector(NextPosition, VectorScale(Direction, Step));
        if (VectorDistance(Start, Position) > VectorDistance(Start, Finish)) or
          ((NextPosition[0] * Direction[0] > 0) and (Abs(NextPosition[0]) > GetWidth * 0.5)) or
          ((NextPosition[2] * Direction[2] > 0) and (Abs(NextPosition[2]) > GetHeight * 0.5)) then Break;
      end;
      Position := NextPosition;
    end
    else Break;
  end;
  for I := Objects.Count - 1 downto 0 do
  begin
    Obj := TXGameObject(Objects.Get(I));
    Radius := Obj.BoundingSphereRadius;
    Nearest := PointSegmentClosestPoint(AffineVectorMake(Obj.AbsolutePositionAsAddress^), Start, Finish);
    Distance := VectorDistance(AffineVectorMake(Obj.AbsolutePositionAsAddress^), Nearest);
    DistanceAlongRay := VectorDistance(Nearest, Start);
    if DistanceAlongRay < 10 then Radius := Radius * DistanceAlongRay / 10;
    if Distance > Radius then
    begin
      Group := Obj.FGroup;
      GroupCount := 0;
      if Group <> nil then
        for J := 0 to Objects.Count - 1 do
          if TXGameObject(Objects.Get(J)).FGroup = Group then
          begin
            Inc(GroupCount);
            if GroupCount >= 3 then Break;
          end;
      if GroupCount < 3 then Objects.Delete(I);
    end;
  end;
end;
{ @end $82176C }

{ @routine $821BB8 TXSpacePartition_GetPickedObjectsInRayChilds }
procedure TXSpacePartition.GetPickedObjectsInRayChilds(List: TPersistentObjectList; Start, Finish: TAffineVector);
var
  Next, Sample, Axis, Closest: TAffineVector;
  Step, Distance, Radius: Single;
  UnusedDistance: Single;
  Sector: TXSpaceSector;
  I: Integer;
begin
  Axis := VectorSubtract(Finish, Start);
  if VectorLength(Axis) > 0 then NormalizeVector(Axis)
  else Axis := XVector;
  Step := 0.1;
  Sample := Start;
  if SameValue(Start[0], Finish[0], 0.00001) and SameValue(Start[2], Finish[2], 0.00001) then
  begin
    Sector := GetSpaceSectorByPosition(Sample[0], Sample[2]);
    if Sector <> nil then
      for I := Sector.Count - 1 downto 0 do
        if TXSpaceChild(Sector.List^[I]).FSceneObject.FVisible and
          {$IFDEF FPC}TXSpaceChild(Sector.List^[I]).FIsGameObject{$ELSE}(TXSpaceChild(Sector.Get(I)).FSceneObject is TXGameObject){$ENDIF} then
        begin
          Radius := TXSpaceChild(Sector.List^[I]).FSceneObject.BoundingSphereRadiusChilds;
          Closest := PointSegmentClosestPoint(AffineVectorMake(TXSpaceChild(Sector.List^[I]).FSceneObject.AbsolutePositionAsAddress^), Start, Finish);
          Distance := VectorDistance(AffineVectorMake(TXSpaceChild(Sector.List^[I]).FSceneObject.AbsolutePositionAsAddress^), Closest);
          if Radius * 1 > Distance then
            if List.IndexOf(TXSpaceChild(Sector.List^[I]).FSceneObject) = -1 then List.Add(TXSpaceChild(Sector.List^[I]).FSceneObject);
        end;
  end
  else
    while VectorDistance(Start, Sample) < VectorDistance(Start, Finish) do
    begin
      Sector := GetSpaceSectorByPosition(Sample[0], Sample[2]);
      if Sector = nil then Break;
      for I := Sector.Count - 1 downto 0 do
        if TXSpaceChild(Sector.List^[I]).FSceneObject.FVisible and
          {$IFDEF FPC}TXSpaceChild(Sector.List^[I]).FIsGameObject{$ELSE}(TXSpaceChild(Sector.Get(I)).FSceneObject is TXGameObject){$ENDIF} then
        begin
          Radius := TXSpaceChild(Sector.List^[I]).FSceneObject.BoundingSphereRadiusChilds;
          Closest := PointSegmentClosestPoint(AffineVectorMake(TXSpaceChild(Sector.List^[I]).FSceneObject.AbsolutePositionAsAddress^), Start, Finish);
          Distance := VectorDistance(AffineVectorMake(TXSpaceChild(Sector.List^[I]).FSceneObject.AbsolutePositionAsAddress^), Closest);
          if Radius * 1 > Distance then
            if List.IndexOf(TXSpaceChild(Sector.List^[I]).FSceneObject) = -1 then List.Add(TXSpaceChild(Sector.List^[I]).FSceneObject);
        end;
      Next := Sample;
      while (PositionXToIndexSectorArray(Sample[0]) = PositionXToIndexSectorArray(Next[0])) and (PositionYToIndexSectorArray(Sample[2]) = PositionYToIndexSectorArray(Next[2])) do
      begin
        AddVector(Next, VectorScale(Axis, Step));
        if VectorDistance(Start, Sample) > VectorDistance(Start, Finish) then Break;
        if ((Next[0] * Axis[0] > 0) and (Abs(Next[0]) > GetWidth * 0.5)) or
           ((Next[2] * Axis[2] > 0) and (Abs(Next[2]) > GetHeight * 0.5)) then Break;
      end;
      Sample := Next;
    end;
end;
{ @end $821BB8 }

procedure TXSpacePartition.SetWidth(Value: Single);
begin
  if (FWidth <> Value) and (Value > 0) then
  begin
    FWidth := Value;
    CreateSectorArray;
  end;
end;

{ @routine $821FE4 TXSpacePartition_GetWidth }
function TXSpacePartition.GetWidth: Single;
begin
  Result := FWidth;
end;
{ @end $821FE4 }

{ @routine $821FF4 TXSpacePartition_GetHeight }
function TXSpacePartition.GetHeight: Single;
begin
  Result := FHeight;
end;
{ @end $821FF4 }

procedure TXSpacePartition.SetHeight(Value: Single);
begin
  if (FHeight <> Value) and (Value > 0) then
  begin
    FHeight := Value;
    CreateSectorArray;
  end;
end;

{ @routine $822004 TXSpacePartition_GetStepX }
function TXSpacePartition.GetStepX: Single;
begin
  Result := FCellWidth;
end;
{ @end $822004 }

procedure TXSpacePartition.SetStepX(Value: Single);
begin
  if (FCellWidth <> Value) and (Value > 0) then
  begin
    FCellWidth := Value;
    CreateSectorArray;
  end;
end;

{ @routine $822014 TXSpacePartition_GetStepY }
function TXSpacePartition.GetStepY: Single;
begin
  Result := FCellHeight;
end;
{ @end $822014 }

procedure TXSpacePartition.SetStepY(Value: Single);
begin
  if (FCellHeight <> Value) and (Value > 0) then
  begin
    FCellHeight := Value;
    CreateSectorArray;
  end;
end;

procedure TXSpacePartition.SetProgressMode(Value: TXSpacePartitionProgressMode);
begin
  FProgressMode := Value;
end;

{ @routine $822024 TXSpacePartition_SetRenderMode }
procedure TXSpacePartition.SetRenderMode(Value: TXSpacePartitionRenderMode);
begin
  FVisibilityCulling := Value;
end;
{ @end $822024 }

procedure TXSpacePartition.SetDirAxis(Value: TXSpacePartitionAxis);
begin
  if FHorizontalAxis <> Value then
  begin
    FHorizontalAxis := Value;
    FAxisX := Ord(FHorizontalAxis);
    UpdateSpaceChildren;
  end;
end;

procedure TXSpacePartition.SetUpAxis(Value: TXSpacePartitionAxis);
begin
  if FVerticalAxis <> Value then
  begin
    FVerticalAxis := Value;
    FAxisY := Ord(FVerticalAxis);
    UpdateSpaceChildren;
  end;
end;

{ @routine $82202C TXSpacePartition_SetUseUniqNullIndex }
procedure TXSpacePartition.SetUseUniqNullIndex(const val: Boolean);
begin
  if val <> FUseUniqNullIndex then
  begin
    if not val then
      FUniqNullIndex := 0;
    FUseUniqNullIndex := val;
  end;
end;
{ @end $82202C }

{ @routine $822048 TXSpacePartition_PositionXToIndexSectorArray }
function TXSpacePartition.PositionXToIndexSectorArray(X: Single): Integer;
begin
  {$IFDEF FPC}
  Result := OSWGeometry.Trunc((X + FHalfWidth) / FCellWidth);
  {$ELSE}
  Result := OSWGeometry.Trunc((X + (FColumns div 2) * FCellWidth +
    (FColumns mod 2) * 0.5 * FCellWidth) / FCellWidth);
  {$ENDIF}
  if Result >= FColumns then Result := FColumns - 1
  else if Result < 0 then Result := 0;
end;
{ @end $822048 }

{ @routine $8220C4 TXSpacePartition_PositionYToIndexSectorArray }
function TXSpacePartition.PositionYToIndexSectorArray(Y: Single): Integer;
begin
  {$IFDEF FPC}
  Result := OSWGeometry.Trunc((Y + FHalfHeight) / FCellHeight);
  {$ELSE}
  Result := OSWGeometry.Trunc((Y + (FRows div 2) * FCellHeight +
    (FRows mod 2) * 0.5 * FCellHeight) / FCellHeight);
  {$ENDIF}
  if Result >= FRows then Result := FRows - 1
  else if Result < 0 then Result := 0;
end;
{ @end $8220C4 }

{ @routine $822140 TXSpacePartition_IndexToPositionX }
function TXSpacePartition.IndexToPositionX(Column: Integer): Single;
begin
  {$IFDEF FPC}
  Result := Column * FCellWidth + FCellWidth * 0.5 - FHalfWidth;
  {$ELSE}
  Result := Column * FCellWidth + FCellWidth * 0.5 -
    ((FColumns div 2) * FCellWidth + (FColumns mod 2) * 0.5 * FCellWidth);
  {$ENDIF}
end;
{ @end $822140 }

{ @routine $8221B0 TXSpacePartition_IndexToPositionY }
function TXSpacePartition.IndexToPositionY(Row: Integer): Single;
begin
  {$IFDEF FPC}
  Result := Row * FCellHeight + FCellHeight * 0.5 - FHalfHeight;
  {$ELSE}
  Result := Row * FCellHeight + FCellHeight * 0.5 -
    ((FRows div 2) * FCellHeight + (FRows mod 2) * 0.5 * FCellHeight);
  {$ENDIF}
end;
{ @end $8221B0 }

{ @routine $822220 TXSpacePartition_GetMinMaxPosition }
procedure TXSpacePartition.GetMinMaxPosition(var X1, Y1, X2, Y2: Single);
begin
  X1 := IndexToPositionX(0);
  X2 := IndexToPositionX(FColumns);
  Y1 := IndexToPositionX(0);
  Y2 := IndexToPositionX(FRows);
end;
{ @end $822220 }

{ @routine $822274 TXSpacePartition_IsValidIndexXSectorArray }
function TXSpacePartition.IsValidIndexXSectorArray(Column: Integer): Boolean;
begin
  if (Column >= 0) and (Column < FColumns) then Result := True
  else Result := False;
end;
{ @end $822274 }

{ @routine $822288 TXSpacePartition_IsValidIndexYSectorArray }
function TXSpacePartition.IsValidIndexYSectorArray(Row: Integer): Boolean;
begin
  if (Row >= 0) and (Row < FRows) then Result := True
  else Result := False;
end;
{ @end $822288 }

{ @routine $82229C TXSpacePartition_GetSpaceSectorByPosition }
function TXSpacePartition.GetSpaceSectorByPosition(X, Y: Single): TXSpaceSector;
begin
  Result := GetSpaceSectorByIndex(PositionXToIndexSectorArray(X), PositionYToIndexSectorArray(Y));
end;
{ @end $82229C }

procedure TXSpacePartition.SetSpaceSectorByPosition(X, Y: Single; Value: TXSpaceSector);
begin
  SetSpaceSectorByIndex(PositionXToIndexSectorArray(X), PositionYToIndexSectorArray(Y), Value);
end;

{ @routine $8222C8 TXSpacePartition_GetSpaceSectorByIndex }
function TXSpacePartition.GetSpaceSectorByIndex(Column, Row: Integer): TXSpaceSector;
begin
  if IsValidIndexXSectorArray(Column) and IsValidIndexYSectorArray(Row) then Result := FSectors[Column][Row]
  else Result := nil;
end;
{ @end $8222C8 }

procedure TXSpacePartition.SetSpaceSectorByIndex(Column, Row: Integer; Value: TXSpaceSector);
var
  Current: TXSpaceSector;
begin
  Current := GetSpaceSectorByIndex(Column, Row);
  if Current <> nil then Current.Assign(Value);
  UpdateSpaceChildren;
end;

{ @routine $822300 TXSpacePartition_RecreateSpaceChildren }
procedure TXSpacePartition.RecreateSpaceChildren;
var
  I: Integer;
begin
  DeleteSpaceChildren;
  for I := 0 to GetCount - 1 do AddSpaceChild(Get(I));
end;
{ @end $822300 }

{ @routine $822338 TXSpacePartition_UpdateSpaceChildren }
procedure TXSpacePartition.UpdateSpaceChildren;
var
  I: Integer;
begin
  if FSpatialChildren.Count = GetCount then
    for I := 0 to FSpatialChildren.Count - 1 do
    begin
      TXSpaceChild(FSpatialChildren.Get(I)).ClearFromSpaceSectors(True);
      TXSpaceChild(FSpatialChildren.Get(I)).Update;
    end
  else RecreateSpaceChildren;
end;
{ @end $822338 }

procedure TXSpacePartition.CreateSpaceChildren;
begin
  if FSpatialChildren = nil then
  begin
    FSpatialChildren := TPersistentObjectList.Create;
    FSpatialChildren.ReleaseStorageOnClear := False;
    FPending := TPersistentObjectList.Create;
    FPending.ReleaseStorageOnClear := False;
  end;
end;

procedure TXSpacePartition.DestroySpaceChildren;
begin
  if FSpatialChildren <> nil then
  begin
    DeleteSpaceChildren;
    FSpatialChildren.Destroy;
    FPending.Destroy;
  end;
end;

function TXSpacePartition.GetSpaceChild(Obj: TOSWBaseSceneObject): TXSpaceChild; // @identity GetSpaceChildByObject
begin
  if Assigned(Obj) then Result := GetSpaceChild(Obj.GetIndex)
  else Result := nil;
end;

function TXSpacePartition.GetSpaceChild(Index: Integer): TXSpaceChild;
begin
  if (Index >= 0) and (Index < FSpatialChildren.Count) then
    Result := TXSpaceChild(FSpatialChildren.Get(Index))
  else
    Result := nil;
end;

{ @routine $822398 TXSpacePartition_AddSpaceChild }
function TXSpacePartition.AddSpaceChild(Child: TOSWBaseSceneObject): TXSpaceChild;
begin
  if Child <> nil then
  begin
    Result := TXSpaceChild.Create(Self, Child);
    FSpatialChildren.Add(Result);
  end;
end;
{ @end $822398 }

{ @routine $8223C4 TXSpacePartition_DeleteSpaceChildren }
procedure TXSpacePartition.DeleteSpaceChildren;
var
  I: Integer;
  Child: TXSpaceChild;
begin
  for I := FSpatialChildren.Count - 1 downto 0 do
  begin
    Child := TXSpaceChild(FSpatialChildren.Get(I));
    FSpatialChildren.Delete(I);
    Child.Destroy;
  end;
end;
{ @end $8223C4 }

{ @routine $822408 TXSpacePartition_InsertSpaceChild }
function TXSpacePartition.InsertSpaceChild(Index: Integer; Child: TOSWBaseSceneObject): TXSpaceChild;
begin
  if Child <> nil then
  begin
    Result := TXSpaceChild.Create(Self, Child);
    FSpatialChildren.Insert(Index, Result);
  end;
end;
{ @end $822408 }

{ @routine $82243C TXSpacePartition_RemoveSpaceChild }
procedure TXSpacePartition.RemoveSpaceChild(Child: TOSWBaseSceneObject; KeepChildren: Boolean);
var
  SpaceChild: TXSpaceChild;
begin
  if Child <> nil then
  begin
    SpaceChild := TXSpaceChild(FSpatialChildren.Get(Child.GetIndex));
    FSpatialChildren.Delete(Child.GetIndex);
    SpaceChild.Destroy;
  end;
end;
{ @end $82243C }

{ @routine $822480 TXSpacePartition_BuildListVisibleDebug }
procedure TXSpacePartition.BuildListVisibleDebug(var RCI: TRenderContextInfo);
var
  FirstColumn, FirstRow, LastColumn, LastRow: Integer;
  SavedFace, SavedMaterial: Cardinal;
  LightingEnabled, DepthTestEnabled, ColorMaterialEnabled: Boolean;
  First, Last, Minimum, Maximum: TAffineVector;
  SavedColor: TVector;
  I: Integer;
begin
  GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
  FirstColumn := PositionXToIndexSectorArray(Minimum[FAxisX]);
  FirstRow := PositionYToIndexSectorArray(Minimum[FAxisY]);
  LastColumn := PositionXToIndexSectorArray(Maximum[FAxisX]);
  LastRow := PositionYToIndexSectorArray(Maximum[FAxisY]);
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  DepthTestEnabled := stDepthTest in RCI.States.EnabledStates;
  SavedFace := RCI.States.ColorMaterialFace;
  SavedMaterial := RCI.States.ColorMaterialMode;
  ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
  glGetFloatv($0B00, @SavedColor);
  RCI.States.Disable(stLighting);
  RCI.States.Disable(stDepthTest);
  RCI.States.ResetGLMaterialColors;
  RCI.States.SetGLColorMaterial($0404, $1600);
  RCI.States.Enable(stColorMaterial);
  glColor4fv(@clrWhite);
  glBegin(1);
  for I := FirstColumn to LastColumn do
  begin
    SetVector(First, 0, 0, 0);
    First[FAxisX] := GetSpaceSectorByIndex(I, FirstRow).GetMinX;
    First[FAxisY] := GetSpaceSectorByIndex(I, FirstRow).GetMinY;
    SetVector(Last, 0, 0, 0);
    Last[FAxisX] := GetSpaceSectorByIndex(I, LastRow).GetMinX;
    Last[FAxisY] := GetSpaceSectorByIndex(I, LastRow).GetMaxY;
    glVertex3f(First[0], First[1], First[2]);
    glVertex3f(Last[0], Last[1], Last[2]);
  end;
  SetVector(First, 0, 0, 0);
  First[FAxisX] := GetSpaceSectorByIndex(I - 1, FirstRow).GetMaxX;
  First[FAxisY] := GetSpaceSectorByIndex(I - 1, FirstRow).GetMinY;
  SetVector(Last, 0, 0, 0);
  Last[FAxisX] := GetSpaceSectorByIndex(I - 1, LastRow).GetMaxX;
  Last[FAxisY] := GetSpaceSectorByIndex(I - 1, LastRow).GetMaxY;
  glVertex3f(First[0], First[1], First[2]);
  glVertex3f(Last[0], Last[1], Last[2]);
  for I := FirstRow to LastRow do
  begin
    SetVector(First, 0, 0, 0);
    First[FAxisX] := GetSpaceSectorByIndex(FirstColumn, I).GetMinX;
    First[FAxisY] := GetSpaceSectorByIndex(FirstColumn, I).GetMinY;
    SetVector(Last, 0, 0, 0);
    Last[FAxisX] := GetSpaceSectorByIndex(LastColumn, I).GetMaxX;
    Last[FAxisY] := GetSpaceSectorByIndex(LastColumn, I).GetMinY;
    glVertex3f(First[0], First[1], First[2]);
    glVertex3f(Last[0], Last[1], Last[2]);
  end;
  SetVector(First, 0, 0, 0);
  First[FAxisX] := GetSpaceSectorByIndex(FirstColumn, I - 1).GetMinX;
  First[FAxisY] := GetSpaceSectorByIndex(FirstColumn, I - 1).GetMaxY;
  SetVector(Last, 0, 0, 0);
  Last[FAxisX] := GetSpaceSectorByIndex(LastColumn, I - 1).GetMaxX;
  Last[FAxisY] := GetSpaceSectorByIndex(LastColumn, I - 1).GetMaxY;
  glVertex3f(First[0], First[1], First[2]);
  glVertex3f(Last[0], Last[1], Last[2]);
  glEnd;
  glColor4fv(@SavedColor);
  RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
  RCI.States.SetGLColorMaterial(SavedFace, SavedMaterial);
  RCI.States.SetGLState(stDepthTest, DepthTestEnabled);
  RCI.States.SetGLState(stLighting, LightingEnabled);
end;
{ @end $822480 }

{ @routine $822910 TXSpacePartition_Create }
constructor TXSpacePartition.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  GetOrCreateChildren;
  FChildren.ReleaseStorageOnClear := False;
  FChildren.Capacity := 16384;
  FChildren.GrowthDelta := 2048;
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FNearPools := TXRenderPoolCollection.Create;
  FFarPools := TXRenderPoolCollection.Create;
  FShaderPools := TXRenderShaderLODPoolCollection.Create;
  FExtraPools := TXRenderPoolCollection.Create;
  FExtraShaderPools := TXRenderShaderLODPoolCollection.Create;
  FProject := nil;
  FWidth := 1;
  FHeight := 1;
  FCellWidth := 1;
  FCellHeight := 1;
  FSectors := nil;
  FSpatialChildren := TPersistentObjectList.Create;
  FSpatialChildren.ReleaseStorageOnClear := False;
  FPending := TPersistentObjectList.Create;
  FPending.ReleaseStorageOnClear := False;
  FUniqueObjects := TPersistentObjectList.Create;
  FUniqueObjects.ReleaseStorageOnClear := False;
  FUniqueObjects.Capacity := 32768;
  FUniqueObjects.GrowthDelta := 4096;
  FUniqueObjects.Push(nil);
  FUniqIdCounter := 0;
  FUniqNullIndex := 0;
  FUseUniqNullIndex := True;
  FProgressMode := sppmVisibledList;
  FVisibilityCulling := sprmVisibilityCulling;
  FShowGrid := False;
  FHorizontalAxis := spaX;
  FVerticalAxis := spaZ;
  FAxisX := Ord(FHorizontalAxis);
  FAxisY := Ord(FVerticalAxis);
  FMinColumn := 0;
  FMinRow := 0;
  FMaxColumn := 0;
  FMaxRow := 0;
  FRenderStamp := 0;
  FCollisionStamp := 0;
  FUpdateStamp := 0;
  FSorting := False;
  FSortDistances := TSingleList.Create;
  FSortDistances.ReleaseOnClear := False;
  FSortedChildren := TPersistentObjectList.Create;
  FSortedChildren.ReleaseStorageOnClear := False;
  FEvent168 := nil;
  FEvent170 := nil;
  FRenderEvent := nil;
  FEvent180 := nil;
  FVisibleIndices := TIntegerList.Create;
  FVisibleIndices.ReleaseOnClear := False;
  FVisibleChildren := TPersistentObjectList.Create;
  FVisibleChildren.ReleaseStorageOnClear := False;
  FRenderChildren := TPersistentObjectList.Create;
  FRenderChildren.ReleaseStorageOnClear := False;
  CreateSectorArray;
  FQueryChildren := TPersistentObjectList.Create;
  FQueryChildren.ReleaseStorageOnClear := False;
  FDestructionQueue := TPersistentObjectList.Create;
  FDestructionQueue.ReleaseStorageOnClear := False;
end;
{ @end $822910 }

{ @routine $822BF8 TXSpacePartition_ResetSpacePartition }
procedure TXSpacePartition.ResetSpacePartition;
begin
  DeleteChildren;
  SetSpacePartitionProperties(1, 1, 1, 1);
  FProgressMode := sppmVisibledList;
  FVisibilityCulling := sprmVisibilityCulling;
  FShowGrid := False;
  FHorizontalAxis := spaX;
  FVerticalAxis := spaZ;
  FAxisX := Ord(FHorizontalAxis);
  FAxisY := Ord(FVerticalAxis);
  FMinColumn := 0;
  FMinRow := 0;
  FMaxColumn := 0;
  FMaxRow := 0;
  FRenderStamp := 0;
  FCollisionStamp := 0;
  FUpdateStamp := 0;
  FSorting := False;
  FVisibilityHeightMargin := 0;
end;
{ @end $822BF8 }

{ @routine $822CA4 TXSpacePartition_Destroy }
destructor TXSpacePartition.Destroy;
begin
  try
    DeleteChildren;
  except
  end;
  DeleteSpaceChildren;
  DestroySectorArray;
  FSpatialChildren.Destroy;
  FSortDistances.Free;
  FSortedChildren.Free;
  FVisibleIndices.Free;
  FVisibleChildren.Free;
  FUniqueObjects.Free;
  FUniqueObjects := nil;
  FNearPools.Free;
  FFarPools.Free;
  FShaderPools.Free;
  FExtraPools.Free;
  FExtraShaderPools.Free;
  FRenderChildren.Free;
  FQueryChildren.Free;
  FDestructionQueue.Free;
  try
    inherited;
  except
  end;
end;
{ @end $822CA4 }

{ @routine $822E08 TXSpacePartition_Assign }
procedure TXSpacePartition.Assign(Source: TPersistent);
begin
  if Source is TXSpacePartition then
  begin
    FWidth := TXSpacePartition(Source).FWidth;
    FHeight := TXSpacePartition(Source).FHeight;
    FCellWidth := TXSpacePartition(Source).FCellWidth;
    FCellHeight := TXSpacePartition(Source).FCellHeight;
    FProgressMode := TXSpacePartition(Source).FProgressMode;
    FVisibilityCulling := TXSpacePartition(Source).FVisibilityCulling;
    FShowGrid := TXSpacePartition(Source).FShowGrid;
    FHorizontalAxis := TXSpacePartition(Source).FHorizontalAxis;
    FVerticalAxis := TXSpacePartition(Source).FVerticalAxis;
    FAxisX := Ord(FHorizontalAxis);
    FAxisY := Ord(FVerticalAxis);
    FRenderStamp := TXSpacePartition(Source).FRenderStamp;
    FCollisionStamp := TXSpacePartition(Source).FCollisionStamp;
    FUpdateStamp := TXSpacePartition(Source).FUpdateStamp;
    FSorting := TXSpacePartition(Source).FSorting;
    FEvent168 := TXSpacePartition(Source).FEvent168;
    FEvent170 := TXSpacePartition(Source).FEvent170;
    FRenderEvent := TXSpacePartition(Source).FRenderEvent;
    FEvent180 := TXSpacePartition(Source).FEvent180;
    CreateSectorArray;
  end
  else inherited Assign(Source);
end;
{ @end $822E08 }

{ @routine $822F50 TXSpacePartition_GetChildrenInArea }
procedure TXSpacePartition.GetChildrenInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList);
var
  Swap: Single;
  MinX, MinY, MaxX, MaxY: Integer;
  X, Y, I: Integer;
  Box: TAABB;
  Rect, SectorRect: TXFloatRect;
  Position: TVector3f;
  ObjectRect: TXFloatRect;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Rect.Left := OSWGeometry.MinFloat(X1, X2);
    Rect.Top := OSWGeometry.MinFloat(Y1, Y2);
    Rect.Right := OSWGeometry.MaxFloat(X2, X1);
    Rect.Bottom := OSWGeometry.MaxFloat(Y2, Y1);
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Y := MinY to MaxY do
      for X := MinX to MaxX do
      begin
        if (X = 0) or (X = FColumns - 1) or (Y = 0) or (Y = FRows - 1) then
          SectorRect := FSectors[X][Y].GetRectBorderExtents
        else SectorRect := FSectors[X][Y].GetRectExtents;
        if IntersectRects(Rect, SectorRect) then
          FSectors[X][Y].AddSpaceChildrenToList(FQueryChildren);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      if FSceneObject.FVisible then
      begin
        SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
        Box := AxisAlignedBoundingBox;
        Swap := Box.Min[1];
        Box.Min[1] := Box.Min[2];
        Box.Min[2] := Swap;
        Swap := Box.Max[1];
        Box.Max[1] := Box.Max[2];
        Box.Max[2] := Swap;
        OffsetAABB(Box, Position);
        ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
        ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
        ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
        ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
        if IntersectRects(Rect, ObjectRect) then
          if List.IndexOf(FSceneObject) = -1 then
            List.Add(FSceneObject);
      end;
  end;
end;
{ @end $822F50 }

{ @routine $8231C0 TXSpacePartition_GetChildrenInCircle }
procedure TXSpacePartition.GetChildrenInCircle(X, Y, Radius: Single; List: TPersistentObjectList);
var
  Swap: Single;
  Row: Integer;
  Box: TAABB;
  Rect, SectorRect: TXFloatRect;
  Position: TVector3f;
  Left, Right, Top, Bottom: Single;
  MinX, MinY, MaxX, MaxY: Integer;
  Column, I: Integer;
  ObjectRect: TXFloatRect;
begin
  Left := X - Radius;
  Right := X + Radius;
  Top := Y - Radius;
  Bottom := Y + Radius;
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Rect.Left := Left;
    Rect.Top := Top;
    Rect.Right := Right;
    Rect.Bottom := Bottom;
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Row := MinY to MaxY do
      for Column := MinX to MaxX do
      begin
        SectorRect := FSectors[Column][Row].GetRectExtents;
        FSectors[Column][Row].AddSpaceChildrenToList(FQueryChildren);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      if FSceneObject.FVisible then
      begin
        SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
        Box := AxisAlignedBoundingBox;
        Swap := Box.Min[1];
        Box.Min[1] := Box.Min[2];
        Box.Min[2] := Swap;
        Swap := Box.Max[1];
        Box.Max[1] := Box.Max[2];
        Box.Max[2] := Swap;
        OffsetAABB(Box, Position);
        ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
        ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
        ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
        ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
        if CircleIntersectRect(X, Y, Radius, ObjectRect) then
          if List.IndexOf(FSceneObject) = -1 then
            List.Add(FSceneObject);
      end;
  end;
end;
{ @end $8231C0 }

{ @routine $8233F4 TXSpacePartition_GetChildrenInPoint }
procedure TXSpacePartition.GetChildrenInPoint(X, Y: Single; List: TPersistentObjectList);
var
  Swap: Single;
  I, XAxis, YAxis: Integer;
  Box: TAABB;
  ObjectRect: TXFloatRect;
  Position: TVector3f;
  Cell: TXSpaceSector;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Cell := GetSpaceSectorByPosition(X, Y);
    if Cell <> nil then
    begin
      Cell.AddSpaceChildrenToList(FQueryChildren);
      for I := FQueryChildren.Count - 1 downto 0 do
        with TXSpaceChild(FQueryChildren.List^[I]) do
        if FSceneObject.FVisible then
        begin
          SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
          Box := AxisAlignedBoundingBox;
          Swap := Box.Min[1];
          Box.Min[1] := Box.Min[2];
          Box.Min[2] := Swap;
          Swap := Box.Max[1];
          Box.Max[1] := Box.Max[2];
          Box.Max[2] := Swap;
          OffsetAABB(Box, Position);
          XAxis := FAxisX;
          ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[XAxis], Box.Max[XAxis]);
          YAxis := FAxisY;
          ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[YAxis], Box.Max[YAxis]);
          XAxis := FAxisX;
          ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[XAxis], Box.Min[XAxis]);
          YAxis := FAxisY;
          ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[YAxis], Box.Min[YAxis]);
          if PointInRect(X, Y, ObjectRect) then
            if List.IndexOf(FSceneObject) = -1 then
              List.Add(FSceneObject);
        end;
    end;
  end;
end;
{ @end $8233F4 }

{ @routine $823584 TXSpacePartition_GetGameObjectsInRadius }
procedure TXSpacePartition.GetGameObjectsInRadius(X, Y, Radius: Single; List: TPersistentObjectList; CollisionOnly, VisibleOnly: Boolean;
      Owner: TObject; RaceTag: Integer; SourcePlayer: TObject; Enemy, Ally, Neutral, NotEnemy, NotAlly, NotNeutral: Boolean);
var
  Swap: Single;
  Row, I: Integer;
  Box: TAABB;
  Position: TVector3f;
  Left, Right, Top, Bottom: Single;
  MinX, MinY, MaxX, MaxY: Integer;
  Column: Integer;
  Rect, SectorRect: TXFloatRect;
  ObjectRect: TXFloatRect;
  Obj: TXGameObject;
begin
  Left := X - Radius;
  Right := X + Radius;
  Top := Y - Radius;
  Bottom := Y + Radius;
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Rect.Left := Left;
    Rect.Top := Top;
    Rect.Right := Right;
    Rect.Bottom := Bottom;
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Row := MinY to MaxY do
      for Column := MinX to MaxX do
      begin
        SectorRect := FSectors[Column][Row].GetRectExtents;
        FSectors[Column][Row].AddSpaceChildrenToList(FQueryChildren, CollisionOnly, True, Owner);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
    begin
      Obj := TXGameObject(TXSpaceChild(FQueryChildren.List^[I]).FSceneObject);
      if (not VisibleOnly or Obj.FVisible) and
         ((RaceTag = -1) or (TXRace(Obj.GetRace).FTag = RaceTag)) and
        (not ((SourcePlayer <> nil) and Enemy) or TXPlayer(SourcePlayer).IsEnemyPlayer(TXPlayer(Obj.FOwnerPlayer))) and
        (not ((SourcePlayer <> nil) and Ally) or TXPlayer(SourcePlayer).IsFriendPlayer(TXPlayer(Obj.FOwnerPlayer))) and
        (not ((SourcePlayer <> nil) and Neutral) or TXPlayer(SourcePlayer).IsNeutralPlayer(TXPlayer(Obj.FOwnerPlayer))) and
        (not ((SourcePlayer <> nil) and NotEnemy) or not TXPlayer(SourcePlayer).IsEnemyPlayer(TXPlayer(Obj.FOwnerPlayer))) and
        (not ((SourcePlayer <> nil) and NotAlly) or not TXPlayer(SourcePlayer).IsFriendPlayer(TXPlayer(Obj.FOwnerPlayer))) and
        (not ((SourcePlayer <> nil) and NotNeutral) or not TXPlayer(SourcePlayer).IsNeutralPlayer(TXPlayer(Obj.FOwnerPlayer))) then
      begin
        SetVector(Position, Obj.AbsolutePositionAsAddress^);
        Box := TXSpaceChild(FQueryChildren.List^[I]).AxisAlignedBoundingBox;
        Swap := Box.Min[1];
        Box.Min[1] := Box.Min[2];
        Box.Min[2] := Swap;
        Swap := Box.Max[1];
        Box.Max[1] := Box.Max[2];
        Box.Max[2] := Swap;
        OffsetAABB(Box, Position);
        ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
        ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
        ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
        ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
        if CircleIntersectRect(X, Y, Radius, ObjectRect) then
          if List.IndexOf(Obj) = -1 then
            List.Add(Obj);
      end;
    end;
  end;
end;
{ @end $823584 }

{ @routine $8238CC TXSpacePartition_GetSpaceChildrenInPoint }
procedure TXSpacePartition.GetSpaceChildrenInPoint(X, Y: Single; List: TPersistentObjectList; Margin: Single);
var
  Swap: Single;
  Box: TAABB;
  Position: TVector3f;
  ObjectRect: TXFloatRect;
  I: Integer;
  Cell: TXSpaceSector;
begin
  if List <> nil then
  begin
    Cell := GetSpaceSectorByPosition(X, Y);
    if Cell <> nil then
    begin
      Cell.AddSpaceChildrenToList(List);
      for I := List.Count - 1 downto 0 do
        with TXSpaceChild(List.List^[I]) do
        if FSceneObject.FVisible then
        begin
          SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
          Box := AxisAlignedBoundingBox;
          Swap := Box.Min[1];
          Box.Min[1] := Box.Min[2];
          Box.Min[2] := Swap;
          Swap := Box.Max[1];
          Box.Max[1] := Box.Max[2];
          Box.Max[2] := Swap;
          OffsetAABB(Box, Position);
          if Margin <> 0 then
          begin
            AddVector(Box.Min, -Margin);
            AddVector(Box.Max, Margin);
          end;
          ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
          ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
          ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
          ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
          if not PointInRect(X, Y, ObjectRect) then List.Delete(I);
        end;
    end;
  end;
end;
{ @end $8238CC }

procedure TXSpacePartition.GetChildrenInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject);
var
  Swap: Single;
  MinX, MinY, MaxX, MaxY: Integer;
  X, Y, I: Integer;
  Box: TAABB;
  Rect, SectorRect, ObjectRect: TXFloatRect;
  Position: TVector3f;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Rect.Left := OSWGeometry.MinFloat(X1, X2);
    Rect.Top := OSWGeometry.MinFloat(Y1, Y2);
    Rect.Right := OSWGeometry.MaxFloat(X2, X1);
    Rect.Bottom := OSWGeometry.MaxFloat(Y2, Y1);
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Y := MinY to MaxY do
      for X := MinX to MaxX do
      begin
        SectorRect := FSectors[X][Y].GetRectExtents;
        if IntersectRects(Rect, SectorRect) then
          FSectors[X][Y].AddSpaceChildrenToList(FQueryChildren, CollisionOnly, GameObjectsOnly, Owner);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      if FSceneObject.FVisible then
      begin
        SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
        Box := AxisAlignedBoundingBox;
        Swap := Box.Min[1];
        Box.Min[1] := Box.Min[2];
        Box.Min[2] := Swap;
        Swap := Box.Max[1];
        Box.Max[1] := Box.Max[2];
        Box.Max[2] := Swap;
        OffsetAABB(Box, Position);
        ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
        ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
        ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
        ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
        if IntersectRects(Rect, ObjectRect) then
          if List.IndexOf(FSceneObject) = -1 then
            List.Add(FSceneObject);
      end;
  end;
end;

{ @routine $823A60 TXSpacePartition_GetFilteredChildrenInCircle }
procedure TXSpacePartition.GetChildrenInCircle(X, Y, Radius: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject); // @identity GetFilteredChildrenInCircle
var
  Swap: Single;
  Row: Integer;
  Box: TAABB;
  Rect, SectorRect: TXFloatRect;
  Position: TVector3f;
  Left, Right, Top, Bottom: Single;
  MinX, MinY, MaxX, MaxY: Integer;
  Column, I: Integer;
  ObjectRect: TXFloatRect;
begin
  Left := X - Radius;
  Right := X + Radius;
  Top := Y - Radius;
  Bottom := Y + Radius;
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Rect.Left := Left;
    Rect.Top := Top;
    Rect.Right := Right;
    Rect.Bottom := Bottom;
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Row := MinY to MaxY do
      for Column := MinX to MaxX do
      begin
        SectorRect := FSectors[Column][Row].GetRectExtents;
        FSectors[Column][Row].AddSpaceChildrenToList(FQueryChildren, CollisionOnly, GameObjectsOnly, Owner);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      if FSceneObject.FVisible then
      begin
        SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
        Box := AxisAlignedBoundingBox;
        Swap := Box.Min[1];
        Box.Min[1] := Box.Min[2];
        Box.Min[2] := Swap;
        Swap := Box.Max[1];
        Box.Max[1] := Box.Max[2];
        Box.Max[2] := Swap;
        OffsetAABB(Box, Position);
        ObjectRect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
        ObjectRect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
        ObjectRect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
        ObjectRect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
        if CircleIntersectRect(X, Y, Radius, ObjectRect) then
          if List.IndexOf(FSceneObject) = -1 then
            List.Add(FSceneObject);
      end;
  end;
end;
{ @end $823A60 }

procedure TXSpacePartition.GetChildrenInPoint(X, Y: Single; List: TPersistentObjectList; CollisionOnly, GameObjectsOnly: Boolean; Owner: TObject);
var
  I: Integer;
  Box: TAABB;
  Position: TVector3f;
  ObjectRect: TXFloatRect;
  Cell: TXSpaceSector;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    Cell := GetSpaceSectorByPosition(X, Y);
    if Cell <> nil then
    begin
      Cell.AddSpaceChildrenToList(FQueryChildren, CollisionOnly, GameObjectsOnly, Owner);
      for I := FQueryChildren.Count - 1 downto 0 do
        with TXSpaceChild(FQueryChildren.List^[I]) do
        if FSceneObject.FVisible then
        begin
          SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
          Box := AxisAlignedBoundingBox;
          OffsetAABB(Box, Position);
          ObjectRect.Left := Box.Min[FAxisX];
          ObjectRect.Top := Box.Min[FAxisY];
          ObjectRect.Right := Box.Max[FAxisX];
          ObjectRect.Bottom := Box.Max[FAxisY];
          if PointInRect(X, Y, ObjectRect) then
            if List.IndexOf(FSceneObject) = -1 then
              List.Add(FSceneObject);
        end;
    end;
  end;
end;

{ @routine $823CA4 TXSpacePartition_GetGroupInArea }
procedure TXSpacePartition.GetGroupInArea(X1, Y1, X2, Y2: Single; List: TPersistentObjectList; Owner: TObject);
var
  X, Y: Integer;
  MinX, MinY, MaxX, MaxY: Integer;
  Rect, SectorRect: TXFloatRect;
begin
  if List <> nil then
  begin
    Rect.Left := OSWGeometry.MinFloat(X1, X2);
    Rect.Top := OSWGeometry.MinFloat(Y1, Y2);
    Rect.Right := OSWGeometry.MaxFloat(X2, X1);
    Rect.Bottom := OSWGeometry.MaxFloat(Y2, Y1);
    MinX := PositionXToIndexSectorArray(Rect.Left);
    MinY := PositionYToIndexSectorArray(Rect.Top);
    MaxX := PositionXToIndexSectorArray(Rect.Right);
    MaxY := PositionYToIndexSectorArray(Rect.Bottom);
    for Y := MinY to MaxY do
      for X := MinX to MaxX do
      begin
        SectorRect := FSectors[X][Y].GetRectExtents;
        if IntersectRects(Rect, SectorRect) then
          FSectors[X][Y].AddSpaceGroupToList(List, Owner);
      end;
  end;
end;
{ @end $823CA4 }

procedure TXSpacePartition.GetGroupInCircle(X, Y, Radius: Single; Objects: TPersistentObjectList; Owner: TObject); // @identity GetGroupInCircleByOwner
var
  Rect: TXFloatRect;
  SectorRect: TXFloatRect;
  Left, Right, Top, Bottom: Single;
  MinColumn, MinRow, MaxColumn, MaxRow, Column, Row: Integer;
begin
  Left := X - Radius;
  Right := X + Radius;
  Top := Y - Radius;
  Bottom := Y + Radius;
  if Assigned(Objects) then
  begin
    Rect.Left := Left;
    Rect.Top := Top;
    Rect.Right := Right;
    Rect.Bottom := Bottom;
    MinColumn := PositionXToIndexSectorArray(Rect.Left);
    MinRow := PositionYToIndexSectorArray(Rect.Top);
    MaxColumn := PositionXToIndexSectorArray(Rect.Right);
    MaxRow := PositionYToIndexSectorArray(Rect.Bottom);
    for Row := MinRow to MaxRow do
      for Column := MinColumn to MaxColumn do
      begin
        { GetRectExtents initializes the sector's cached bounds. }
        SectorRect := FSectors[Column][Row].GetRectExtents;
        FSectors[Column][Row].AddSpaceGroupToList(Objects, Owner);
      end;
  end;
end;

procedure TXSpacePartition.GetGroupInCircle(X, Y, Radius: Single; Objects: TPersistentObjectList);
var
  Rect: TXFloatRect;
  SectorRect: TXFloatRect;
  Left, Right, Top, Bottom: Single;
  MinColumn, MinRow, MaxColumn, MaxRow, Column, Row: Integer;
begin
  Left := X - Radius;
  Right := X + Radius;
  Top := Y - Radius;
  Bottom := Y + Radius;
  if Assigned(Objects) then
  begin
    Rect.Left := Left;
    Rect.Top := Top;
    Rect.Right := Right;
    Rect.Bottom := Bottom;
    MinColumn := PositionXToIndexSectorArray(Rect.Left);
    MinRow := PositionYToIndexSectorArray(Rect.Top);
    MaxColumn := PositionXToIndexSectorArray(Rect.Right);
    MaxRow := PositionYToIndexSectorArray(Rect.Bottom);
    for Row := MinRow to MaxRow do
      for Column := MinColumn to MaxColumn do
      begin
        { GetRectExtents initializes the sector's cached bounds. }
        SectorRect := FSectors[Column][Row].GetRectExtents;
        FSectors[Column][Row].AddSpaceGroupToList(Objects);
      end;
  end;
end;

procedure TXSpacePartition.GetGroupInPoint(X, Y: Single; Objects: TPersistentObjectList; Owner: TObject);
var
  Current: TXSpaceSector;
begin
  if Assigned(Objects) then
  begin
    Current := GetSpaceSectorByPosition(X, Y);
    if Assigned(Current) then Current.AddSpaceGroupToList(Objects, Owner);
  end;
end;

{ @routine $823FA0 TXSpacePartition_BBRectIntersect }
function TXSpacePartition.BBRectIntersect(X1, Y1, X2, Y2: Integer; const Box: TBoundingBox; CheckEdges: Boolean): Boolean;
var
  MinX, MaxX, MinY, MaxY: Single;
  LeftIndex, RightIndex, BottomIndex, TopIndex, I: Integer;
  Point: TAffineVector;
  Quad: TQuad;
  Projected: array[0..7] of TAffineVector;
  Inside: Boolean;
  // @nested $823D98 TestQuadIntersect
  function TestQuadIntersect(Index: Integer): Boolean; // @addr $823D98 @ida "bool __usercall $name@<al>(int Index@<eax>, void *Frame@<^0>);"
  var
    I, Other: Integer;
  begin
    Other := -1;
    for I := 0 to 7 do
      if (I <> Index) and (Box[I][0] = Box[Index][0]) and (Box[I][2] = Box[Index][2]) then
      begin
        Other := I;
        Break;
      end;
    if Other >= 0 then
    begin
      if Box[Index][1] = Box[BottomIndex][1] then
      begin
        Quad[0] := Projected[BottomIndex];
        Quad[1] := Projected[Index];
        Quad[2] := Projected[Other];
        Quad[3] := Projected[TopIndex];
      end
      else
      begin
        Quad[0] := Projected[BottomIndex];
        Quad[1] := Projected[Other];
        Quad[2] := Projected[Index];
        Quad[3] := Projected[TopIndex];
      end;
      Result := QuadrangleRectIntersect(Quad, X1, X2, Y1, Y2, Inside);
    end;
  end;

begin
  MinX := MaxInt;
  MaxX := -MaxInt;
  MinY := MaxInt;
  MaxY := -MaxInt;
  LeftIndex := -1;
  RightIndex := -1;
  BottomIndex := -1;
  TopIndex := -1;
  for I := 0 to 7 do
  begin
    Point := Scene.CurrentBuffer.FastWorldToScreen(AffineVectorMake(Box[I]));
    Point[2] := Scene.CurrentBuffer.Height - Point[1];
    Projected[I] := Point;
    if Point[0] < MinX then
    begin
      MinX := Point[0];
      LeftIndex := I;
    end;
    if Point[0] > MaxX then
    begin
      MaxX := Point[0];
      RightIndex := I;
    end;
    if Point[2] < MinY then
    begin
      MinY := Point[2];
      TopIndex := I;
    end;
    if Point[2] > MaxY then
    begin
      MaxY := Point[2];
      BottomIndex := I;
    end;
  end;
  if not CheckEdges then
  begin
    Result := not ((X1 > MaxX) or (Y1 > MaxY) or (X2 < MinX) or (Y2 < MinY));
  end
  else
  begin
    Result := not ((X1 > MaxX) or (Y1 > MaxY) or (X2 < MinX) or (Y2 < MinY));
    if Result then
    begin
      Inside := ((X1 >= MinX) and (X2 <= MaxX) and (Y1 >= MinY) and (Y2 <= MaxY))
        or ((X1 <= MinX) and (X2 >= MaxX) and (Y1 <= MinY) and (Y2 >= MaxY));
      if not Inside and (RightIndex <> TopIndex) and (RightIndex <> BottomIndex)
        and (LeftIndex <> TopIndex) and (LeftIndex <> BottomIndex) then
        Result := TestQuadIntersect(LeftIndex) or TestQuadIntersect(RightIndex);
    end;
  end;
end;
{ @end $823FA0 }

{ @routine $8242A8 TXSpacePartition_GetChildrenInFrustum }
procedure TXSpacePartition.GetChildrenInFrustum(X1, Y1, X2, Y2: Integer; List: TPersistentObjectList; Owner: TObject);
var
  MinX, MaxX, Left, Right, Top, Bottom, MinY, MaxY, Row, Col, I: Integer;
  NearQuad, GroundQuad, Quad: TQuad;
  SectorRect: TXFloatRect;
  Minimum, Maximum: TAffineVector;
  UnreferencedExtents: TVector2f;
  UnreferencedHeight: Single;
  Bounds: TAABB;
  BoundingBox: TBoundingBox;
  Position: TAffineVector;
  Distance, Swap, Radius: Single;
  Inside: Boolean;
  PlanePoint, PlaneNormal: TAffineVector;
  ObjectRect: TXFloatRect;
begin
  if List = nil then Exit;
  if Assigned(FSectors) then
  begin
    FQueryChildren.Count := 0;
    Left := MinInteger(X1, X2);
    Right := MaxInteger(X1, X2);
    Top := MinInteger(Y1, Y2);
    Bottom := MaxInteger(Y1, Y2);
    with Scene.CurrentBuffer do
    begin
      NearQuad[0] := ScreenToWorld(Left, Top);
      NearQuad[1] := ScreenToWorld(Right, Top);
      NearQuad[2] := ScreenToWorld(Right, Bottom);
      NearQuad[3] := ScreenToWorld(Left, Bottom);
    end;
    with TXProject(FProject) do
    begin
      GroundQuad[0] := PixelRayToWorld(Left, Top);
      GroundQuad[1] := PixelRayToWorld(Right, Top);
      GroundQuad[2] := PixelRayToWorld(Right, Bottom);
      GroundQuad[3] := PixelRayToWorld(Left, Bottom);
    end;
    for I := 0 to 3 do GroundQuad[I][2] := -GroundQuad[I][2];
    PlanePoint := GroundQuad[2];
    PlaneNormal := VectorCrossProduct(VectorSubtract(GroundQuad[3], GroundQuad[2]),
      VectorSubtract(NearQuad[2], GroundQuad[2]));
    NormalizeVector(PlaneNormal);
    Quad := QuadrangleHull(NearQuad, GroundQuad);
    GetQuadrangleExtents(Quad, Minimum, Maximum);
    MinX := PositionXToIndexSectorArray(Minimum[FAxisX]);
    MinY := PositionYToIndexSectorArray(Minimum[FAxisY]);
    MaxX := PositionXToIndexSectorArray(Maximum[FAxisX]);
    MaxY := PositionYToIndexSectorArray(Maximum[FAxisY]);
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        SectorRect := FSectors[Col][Row].GetRectExtents;
        if QuadrangleRectIntersect(Quad, SectorRect.Left, SectorRect.Right, SectorRect.Top, SectorRect.Bottom, Inside) then
          FSectors[Col][Row].AddSpaceChildrenToList(FQueryChildren, False, True, Owner);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      TXSpaceChild(FQueryChildren.List^[I]).FSceneObject.FTagFloat := 0;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      if FSceneObject.FTagFloat = 0 then
      begin
        FSceneObject.FTagFloat := 1;
        if FSceneObject.FVisible then
        begin
          SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
          Distance := PointPlaneDistance(Position, PlanePoint, PlaneNormal);
          Bounds := AxisAlignedBoundingBox;
          Radius := OSWGeometry.MaxFloat(VectorLength(Bounds.Min), VectorLength(Bounds.Max));
          if Distance < -Radius then Continue;
          BoundingBox := BoundingBoxTransformed;
          if BBRectIntersect(Left, Top, Right, Bottom, BoundingBox, True) then List.Add(FSceneObject);
        end;
      end;
  end;
end;
{ @end $8242A8 }

{ @routine $824778 TXSpacePartition_GetChildrenInQuadrangle }
procedure TXSpacePartition.GetChildrenInQuadrangle(Quad: TQuad; List: TPersistentObjectList; Owner: TObject);
var
  Swap: Single;
  Inside: Boolean;
  Col, Row, MinX, MinY, MaxX, MaxY, I: Integer;
  Box: TAABB;
  Rect: TXFloatRect;
  Minimum, Maximum, Position: TAffineVector;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    GetQuadrangleExtents(Quad, Minimum, Maximum);
    MinX := PositionXToIndexSectorArray(Minimum[FAxisX]);
    MinY := PositionYToIndexSectorArray(Minimum[FAxisY]);
    MaxX := PositionXToIndexSectorArray(Maximum[FAxisX]);
    MaxY := PositionYToIndexSectorArray(Maximum[FAxisY]);
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        Rect := FSectors[Col][Row].GetRectExtents;
        if QuadrangleRectIntersect(Quad, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom, Inside) then
          FSectors[Col][Row].AddSpaceChildrenToList(FQueryChildren, False, True, Owner);
      end;
    for I := FQueryChildren.Count - 1 downto 0 do
      TXSpaceChild(FQueryChildren.List^[I]).FSceneObject.FTagFloat := 0;
    for I := FQueryChildren.Count - 1 downto 0 do
      with TXSpaceChild(FQueryChildren.List^[I]) do
      begin
        if FSceneObject.FTagFloat = 0 then
        begin
          FSceneObject.FTagFloat := 1;
          if FSceneObject.FVisible then
          begin
            SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
            Box := AxisAlignedBoundingBox;
            Swap := Box.Min[1];
            Box.Min[1] := Box.Min[2];
            Box.Min[2] := Swap;
            Swap := Box.Max[1];
            Box.Max[1] := Box.Max[2];
            Box.Max[2] := Swap;
            OffsetAABB(Box, Position);
            Rect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
            Rect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
            Rect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
            Rect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
            if QuadrangleRectIntersect(Quad, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom, Inside) then
              List.Add(FSceneObject);
          end;
        end;
      end;
  end;
end;
{ @end $824778 }

{ @routine $824A18 TXSpacePartition_GetGroupsInQuadrangle }
procedure TXSpacePartition.GetGroupsInQuadrangle(Quad: TQuad; List: TPersistentObjectList; Owner: TObject);
var
  Swap: Single;
  Inside: Boolean;
  Col, Row, MinX, MinY, MaxX, MaxY, I: Integer;
  Box: TAABB;
  Rect: TXFloatRect;
  Minimum, Maximum, Position: TAffineVector;
begin
  if List <> nil then
  begin
    FQueryChildren.Count := 0;
    GetQuadrangleExtents(Quad, Minimum, Maximum);
    MinX := PositionXToIndexSectorArray(Minimum[FAxisX]);
    MinY := PositionYToIndexSectorArray(Minimum[FAxisY]);
    MaxX := PositionXToIndexSectorArray(Maximum[FAxisX]);
    MaxY := PositionYToIndexSectorArray(Maximum[FAxisY]);
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        Rect := FSectors[Col][Row].GetRectExtents;
        if QuadrangleRectIntersect(Quad, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom, Inside) then
          if Inside then FSectors[Col][Row].AddSpaceGroupToList(List, Owner)
          else
            for I := FSectors[Col][Row].Count - 1 downto 0 do
              with TXSpaceChild(FSectors[Col][Row].List^[I]) do
              if FSceneObject.FVisible and {$IFDEF FPC}FIsGameObject{$ELSE}(FSceneObject is TXGameObject){$ENDIF} and
                (TXGameObject(FSceneObject).FGroup <> nil) and
                ((Owner = nil) or ((Owner <> nil) and (TXGameObject(FSceneObject).FOwnerPlayer = Owner))) and
                (List.IndexOf(TXGameObject(FSceneObject).FGroup) = -1) then
              begin
                SetVector(Position, FSceneObject.AbsolutePositionAsAddress^);
                Box := AxisAlignedBoundingBox;
                Swap := Box.Min[1];
                Box.Min[1] := Box.Min[2];
                Box.Min[2] := Swap;
                Swap := Box.Max[1];
                Box.Max[1] := Box.Max[2];
                Box.Max[2] := Swap;
                OffsetAABB(Box, Position);
                Rect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
                Rect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
                Rect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
                Rect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
                if QuadrangleRectIntersect(Quad, Rect.Left, Rect.Right, Rect.Top, Rect.Bottom, Inside) then
                  List.Add(TXGameObject(FSceneObject).FGroup);
              end;
      end;
  end;
end;
{ @end $824A18 }

{ @routine $824DA0 TXSpacePartition_IsChildInCircle }
function TXSpacePartition.IsChildInCircle(X, Y, Radius: Single; Owner: TObject; const Name: AnsiString): Boolean;
var
  Swap: Single;
  Col, Row, I: Integer;
  Sector: TXSpaceSector;
  MinColumn, MaxColumn, MinRow, MaxRow: Integer;
  Child: TXSpaceChild;
  Box: TAABB;
  SearchRect: TXFloatRect;
  Rect: TXFloatRect;
  Position: TAffineVector;
begin
  Result := False;
  SearchRect.Left := X - Radius;
  SearchRect.Top := Y - Radius;
  SearchRect.Right := X + Radius;
  SearchRect.Bottom := Y + Radius;
  MinColumn := PositionXToIndexSectorArray(SearchRect.Left);
  MinRow := PositionYToIndexSectorArray(SearchRect.Top);
  MaxColumn := PositionXToIndexSectorArray(SearchRect.Right);
  MaxRow := PositionYToIndexSectorArray(SearchRect.Bottom);
  for Row := MinRow to MaxRow do
    for Col := MinColumn to MaxColumn do
    begin
      Sector := FSectors[Col][Row];
      for I := 0 to Sector.Count - 1 do
      begin
        Child := TXSpaceChild(Sector.List^[I]);
        if Child.FSceneObject.FVisible and {$IFDEF FPC}Child.FIsGameObject{$ELSE}(Child.FSceneObject is TXGameObject){$ENDIF} and
          ((Owner = nil) or (TXGameObject(Child.FSceneObject).FOwnerPlayer = Owner)) and
          ((Name = '') or SameText(TXGameObject(Child.FSceneObject).GetBaseName, Name)) then
        begin
          SetVector(Position, Child.FSceneObject.AbsolutePositionAsAddress^);
          Box := Child.AxisAlignedBoundingBox;
          Swap := Box.Min[1];
          Box.Min[1] := Box.Min[2];
          Box.Min[2] := Swap;
          Swap := Box.Max[1];
          Box.Max[1] := Box.Max[2];
          Box.Max[2] := Swap;
          OffsetAABB(Box, Position);
          Rect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
          Rect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
          Rect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
          Rect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
          if CircleIntersectRect(X, Y, Radius, Rect) then
          begin
            Result := True;
            Exit;
          end;
        end;
      end;
    end;
end;
{ @end $824DA0 }

{ @routine $824FF0 TXSpacePartition_IsDecalInCircle }
function TXSpacePartition.IsDecalInCircle(X, Y, Radius: Single; const Name: AnsiString): Boolean;
var
  Swap: Single;
  Col, Row, I: Integer;
  Sector: TXSpaceSector;
  MinColumn, MaxColumn, MinRow, MaxRow: Integer;
  Child: TXSpaceChild;
  Box: TAABB;
  SearchRect: TXFloatRect;
  Rect: TXFloatRect;
  Position: TAffineVector;
begin
  Result := False;
  SearchRect.Left := X - Radius;
  SearchRect.Top := Y - Radius;
  SearchRect.Right := X + Radius;
  SearchRect.Bottom := Y + Radius;
  MinColumn := PositionXToIndexSectorArray(SearchRect.Left);
  MinRow := PositionYToIndexSectorArray(SearchRect.Top);
  MaxColumn := PositionXToIndexSectorArray(SearchRect.Right);
  MaxRow := PositionYToIndexSectorArray(SearchRect.Bottom);
  for Row := MinRow to MaxRow do
    for Col := MinColumn to MaxColumn do
    begin
      Sector := FSectors[Col][Row];
      for I := 0 to Sector.Count - 1 do
      begin
        Child := TXSpaceChild(Sector.List^[I]);
        if Child.FSceneObject.FVisible and {$IFDEF FPC}Child.FIsDecal{$ELSE}(Child.FSceneObject is TXDecal){$ENDIF} and
          ((Name = '') or SameText(TXDecal(Child.FSceneObject).GetSeasonLibMaterialName, Name)) then
        begin
          SetVector(Position, Child.FSceneObject.AbsolutePositionAsAddress^);
          Box := Child.AxisAlignedBoundingBox;
          Swap := Box.Min[1];
          Box.Min[1] := Box.Min[2];
          Box.Min[2] := Swap;
          Swap := Box.Max[1];
          Box.Max[1] := Box.Max[2];
          Box.Max[2] := Swap;
          OffsetAABB(Box, Position);
          Rect.Left := OSWGeometry.MinFloat(Box.Min[FAxisX], Box.Max[FAxisX]);
          Rect.Top := OSWGeometry.MinFloat(Box.Min[FAxisY], Box.Max[FAxisY]);
          Rect.Right := OSWGeometry.MaxFloat(Box.Max[FAxisX], Box.Min[FAxisX]);
          Rect.Bottom := OSWGeometry.MaxFloat(Box.Max[FAxisY], Box.Min[FAxisY]);
          if CircleIntersectRect(X, Y, Radius, Rect) then
          begin
            Result := True;
            Exit;
          end;
        end;
      end;
    end;
end;
{ @end $824FF0 }

{ @routine $825228 TXSpacePartition_RenderDirectChildren }
procedure TXSpacePartition.RenderDirectChildren(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
begin
  case RCI.ObjectsSorting of
    osNone:
      for I := FPending.Count - 1 downto 0 do
        with TXSpaceChild(FPending.List^[I]) do
          if FSceneObject.FVisible then Render(RCI);
    osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
      begin
        if FPending.Count + GetCount > FSortDistances.FGrowthDelta then
        begin
          FSortDistances.FGrowthDelta := FPending.Count + GetCount;
          FSortedChildren.GrowthDelta := FSortDistances.FGrowthDelta;
        end;
        case RCI.ObjectsSorting of
          osRenderBlendedLast:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
                if not Child.FSceneObject.Blended then
                  Child.Render(RCI)
                else
                begin
                  FSortedChildren.Add(Child.FSceneObject);
                  FSortDistances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
                end;
            end;
          osRenderFarthestFirst:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FSortedChildren.Add(Child.FSceneObject);
                FSortDistances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
          osRenderNearestFirst:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FSortedChildren.Add(Child.FSceneObject);
                FSortDistances.Add(-1 - Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
        end;
      end;
  end;
end;
{ @end $825228 }

{ @routine $825418 TXSpacePartition_RenderDirectChildrenH }
procedure TXSpacePartition.RenderDirectChildrenH(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
begin
  for I := FPending.Count - 1 downto 0 do
  begin
    Child := TXSpaceChild(FPending.List^[I]);
    if (Child.FRenderStamp <> FRenderStamp) and Child.FSceneObject.FVisible then
    begin
      Child.FViewDistance := VectorDistance2(RCI.CameraPosition, Child.FSceneObject.AbsolutePositionAsAddress^);
      Child.FRenderStamp := FRenderStamp;
      {$IFDEF FPC}
      Child.FCachedInsideFrustum := (Child.FSectors.Count > 0) and TXSpaceSector(Child.FSectors.List^[0]).FInsideFrustum;
      {$ENDIF}
      if (Child.FFarRenderGroup <> nil) and (Child.FViewDistance >= Child.FFarRenderGroup.MinDist2) then
        Child.FFarRenderGroup.Objects.Add(Child)
      else if (Child.FNearRenderGroup <> nil) and (Child.FViewDistance >= Child.FNearRenderGroup.MinDist2) then
      begin
        if Child.FViewDistance < Child.FNearRenderGroup.MaxDist2 then Child.FNearRenderGroup.Objects.Add(Child);
      end
      else if Child.FRenderCallbacks <> nil then Child.FRenderCallbacks.AddNormal(Child.FViewDistance, Child);
    end;
  end;
end;
{ @end $825418 }

{ @routine $8254E8 TXSpacePartition_RenderDirectChildrenIM }
procedure TXSpacePartition.RenderDirectChildrenIM(var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  for I := FPending.Count - 1 downto 0 do
    with TXSpaceChild(FPending.List^[I]) do
      if FSceneObject.FVisible then RenderIM(RCI);
end;
{ @end $8254E8 }

{ @routine $825524 TXSpacePartition_RenderDirectChildrenHighLOD }
procedure TXSpacePartition.RenderDirectChildrenHighLOD(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
begin
  case RCI.ObjectsSorting of
    osNone:
      for I := FPending.Count - 1 downto 0 do
        begin
          Child := TXSpaceChild(FPending.List^[I]);
          if Child.FSceneObject.FVisible then Child.RenderHighLOD(RCI);
        end;
    osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
      begin
        if FPending.Count + GetCount > FSortDistances.FGrowthDelta then
        begin
          FSortDistances.FGrowthDelta := FPending.Count + GetCount;
          FSortedChildren.GrowthDelta := FSortDistances.FGrowthDelta;
        end;
        case RCI.ObjectsSorting of
          osRenderBlendedLast:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
                if not Child.FSceneObject.Blended then
                  Child.RenderHighLOD(RCI)
                else
                begin
                  FSortedChildren.Add(Child.FSceneObject);
                  FSortDistances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
                end;
            end;
          osRenderFarthestFirst:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FSortedChildren.Add(Child.FSceneObject);
                FSortDistances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
          osRenderNearestFirst:
            for I := FPending.Count - 1 downto 0 do
            begin
              Child := TXSpaceChild(FPending.List^[I]);
              if Child.FSceneObject.FVisible then
              begin
                FSortedChildren.Add(Child.FSceneObject);
                FSortDistances.Add(-1 - Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
              end;
            end;
        end;
      end;
  end;
end;
{ @end $825524 }

procedure TXSpacePartition.RenderDirectChildrenLowLOD(var RCI: TRenderContextInfo);
var
  I: Integer;
  Child: TXSpaceChild;
begin
  for I := FPending.Count - 1 downto 0 do
  begin
    Child := TXSpaceChild(FPending.List^[I]);
    if Child.FSceneObject.Visible then Child.RenderLowLOD(RCI);
  end;
end;

{ @routine $825714 TXSpacePartition_DoHorizonRender }
procedure TXSpacePartition.DoHorizonRender(var RCI: TRenderContextInfo);
var
  SavedRenderStamp: Integer;
  ObjectsSorting: TOSWObjectsSorting;
  VisibilityCulling: TOSWVisibilityCulling;
  DrawState: TDrawState;
  Minimum, Maximum: TAffineVector;
  Bounds: TXFloatRect;
  FarMinimum, FarMaximum, Corner, Center, NearNormal: TAffineVector;
  SectorRadius: Single;
  FullyInside, ShaderSuspended, TextureDisabled: Boolean;
  AtBorder: Boolean;
  ShaderID: Integer;
  ShaderType: TXShaderType;
  Target: TXShaderTarget;
  Row, Column: Integer;
  Cell: TXSpaceSector;
begin
  if (FSectors <> nil) and (not FSorting) and (not RCI.IgnoreMaterials) then
  begin
    FOverlayPool := nil;
    FReflectionPool := nil;
    FDeferredShaderPool := nil;
    FDeferredShader := nil;
    GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
    FMinColumn := PositionXToIndexSectorArray(Minimum[FAxisX]);
    FMinRow := PositionYToIndexSectorArray(Minimum[FAxisY]);
    FMaxColumn := PositionXToIndexSectorArray(Maximum[FAxisX]);
    FMaxRow := PositionYToIndexSectorArray(Maximum[FAxisY]);
    VisibilityCulling := RCI.VisibilityCulling;
    if FVisibilityCulling = sprmNoVisibilityCulling then RCI.VisibilityCulling := vcNone
    else RCI.VisibilityCulling := vcObjectBased;
    ObjectsSorting := RCI.ObjectsSorting;
    RCI.ObjectsSorting := osNone;
    FRenderStamp := FRenderStamp + 1;
    DrawState := RCI.DrawState;
    RCI.DrawState := dsPrinting;
    GetQuadrangleExtents(FFarQuad, FarMinimum, FarMaximum);
    FFarMinColumn := PositionXToIndexSectorArray(FarMinimum[FAxisX]);
    FFarMinRow := PositionYToIndexSectorArray(FarMinimum[FAxisY]);
    FFarMaxColumn := PositionXToIndexSectorArray(FarMaximum[FAxisX]);
    FFarMaxRow := PositionYToIndexSectorArray(FarMaximum[FAxisY]);
    SectorRadius := Sqrt(Sqr(OSWGeometry.MaxFloat(FCellWidth, FCellHeight)) * 0.5);
    NearNormal := VectorCrossProduct(VectorSubtract(FVisibleQuad[2], FVisibleQuad[1]),
      VectorSubtract(FVisibleQuad[3], FVisibleQuad[1]));
    if not FVisible then
    begin
      for Row := FFarMinRow to FFarMaxRow do
        for Column := FFarMinColumn to FFarMaxColumn do
        begin
          Cell := FSectors[Column][Row];
          if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
          begin
            Cell.FProgressEnabled := False;
            Cell.FRenderStamp := FRenderStamp;
            Center[0] := Cell.GetPositionX;
            Center[1] := 0;
            Center[2] := Cell.GetPositionY;
            Corner[0] := Cell.GetRectExtents.Left;
            Corner[1] := 0;
            Corner[2] := Cell.GetRectExtents.Top;
            if (Column < FMinColumn) or (Column > FMaxColumn) or (Row < FMinRow) or (Row > FMaxRow) or
                (PlaneEvaluatePoint1(RCI.Frustum.Planes.pFar, Center) <= SectorRadius) then
            begin
              if (NearNormal[1] * VectorCrossProduct(VectorSubtract(FVisibleQuad[2], Corner),
                  VectorSubtract(FVisibleQuad[3], Corner))[1] > 0) and
                IsPointInHull(FFarQuad[0], FFarQuad[1], FFarQuad[2], FFarQuad[3], Center[0], Center[2]) then
              begin
                Cell.FProgressEnabled := True;
                Cell.FInsideFrustum := True;
                Cell.HRenderWCD(RCI);
              end;
            end;
          end;
        end;
    end
    else
    begin
      for Row := FFarMinRow to FFarMaxRow do
        for Column := FFarMinColumn to FFarMaxColumn do
        begin
          Cell := FSectors[Column][Row];
          if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
          begin
            Cell.FProgressEnabled := False;
            Cell.FRenderStamp := FRenderStamp;
            AtBorder := (Column = 0) or (Column = FColumns - 1) or (Row = 0) or (Row = FRows - 1);
            if AtBorder then
            begin
              Bounds := Cell.GetRectBorderExtents;
              if QuadrangleRectIntersect(FFarQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside) then
              begin
                Cell.FProgressEnabled := True;
                Cell.FInsideFrustum := True;
                Cell.HBRenderChildren(RCI);
              end;
            end
            else
            begin
              Center[0] := Cell.GetPositionX;
              Center[1] := 0;
              Center[2] := Cell.GetPositionY;
              Corner[0] := Cell.GetRectExtents.Left;
              Corner[1] := 0;
              Corner[2] := Cell.GetRectExtents.Top;
              if (Column < FMinColumn) or (Column > FMaxColumn) or (Row < FMinRow) or (Row > FMaxRow) or
                  (PlaneEvaluatePoint1(RCI.Frustum.Planes.pFar, Center) <= SectorRadius) then
              begin
                if (NearNormal[1] * VectorCrossProduct(VectorSubtract(FVisibleQuad[2], Corner),
                    VectorSubtract(FVisibleQuad[3], Corner))[1] > 0) and
                  IsPointInHull(FFarQuad[0], FFarQuad[1], FFarQuad[2], FFarQuad[3], Center[0], Center[2]) then
                begin
                  Cell.FProgressEnabled := True;
                  Cell.FInsideFrustum := True;
                  Cell.HRenderChildren(RCI);
                end;
              end;
            end;
          end;
        end;
      RenderDirectChildrenH(RCI);
    end;
    RenderShaderLODPoolCollection(RCI, False);
    RenderMeshPoolCollection(RCI);
    RenderShaderLODPoolChildren(RCI, False);
    RenderMeshPoolChildren(RCI);
    RenderImpPoolCollection(RCI);
    if FOverlayPool <> nil then
    begin
      SavedRenderStamp := FRenderStamp;
      FOverlayPool.RenderCallback(RCI, FOverlayPool);
      FOverlayPool.Objects.SetCount(0);
    end;
    if FDeferredShaderPool <> nil then RenderShaderLODPool(RCI, FDeferredShader, FDeferredShaderPool, False);
    if FReflectionPool <> nil then RenderMeshPool(RCI, FReflectionPool);
    if vWaterQuadsRenderCount > 0 then
    begin
      TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
      DoRenderWaterMirrorTexture(RCI);
      TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
    end;
    if FOverlayPool <> nil then FRenderStamp := SavedRenderStamp;
    RCI.DrawState := DrawState;
    RCI.ObjectsSorting := ObjectsSorting;
    RCI.VisibilityCulling := VisibilityCulling;
  end;
end;
{ @end $825714 }

{ @routine $825E34 TXSpacePartition_DoRenderImposterPool }
procedure TXSpacePartition.DoRenderImposterPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  SavedShader: TXCustomShader;
  I: Integer;
  Imposter: TImposter;
  Obj: TOSWBaseSceneObject;
  SavedTarget: TXShaderTarget;
  SavedID: Integer;
  LocalCamera, Position: TVector;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  ObjList: PPointerObjectList;
  ObjCount: Integer;
  IsRotated: Boolean;
  {$ENDIF}
begin
  Inc(vImposterUniqCount);
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  Imposter := TImposter(PoolItem.Mesh);
  {$ELSE}
  Imposter := TImposter(TXRenderPoolItem(Pool).Mesh);
  {$ENDIF}
  if not Imposter.EqualRenderedLight(RCI, 0.2, 4000) or not Imposter.IsTextureAllocated then
  begin
    SavedShader := TXShadowMap(FParent).LightShader.GetAppliedShader;
    SavedID := TXShadowMap(FParent).LightShader.ShaderID;
    SavedTarget := TXShadowMap(FParent).LightShader.ShaderTarget;
    if SavedShader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
    Imposter.Builder.DoPrepareImposter(RCI, Imposter.ImpostoredObject, Imposter.Material, Imposter);
    if SavedShader <> nil then
    begin
      TXShadowMap(FParent).LightShader.ShaderID := SavedID;
      TXShadowMap(FParent).LightShader.SetShaderTarget(SavedTarget);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
  end;
  {$IFDEF FPC}
  ObjCount := PoolItem.Objects.Count;
  ObjList := PoolItem.Objects.List;
  IsRotated := impoRotated in Imposter.Builder.ImposterOptions;
  Imposter.BeginRenderDrawArrays(RCI, ObjCount);
  if IsRotated then
  begin
    for I := ObjCount - 1 downto 0 do
    begin
      Obj := TXSpaceChild(ObjList^[I]).FSceneObject;
      Imposter.RenderDrawArraysExt(RCI, Obj.AbsoluteMatrixAsAddress, I);
    end;
  end
  else
  begin
    for I := ObjCount - 1 downto 0 do
    begin
      Obj := TXSpaceChild(ObjList^[I]).FSceneObject;
      Position := Obj.AbsolutePositionAsAddress^;
      LocalCamera := VectorSubtract(RCI.CameraPosition, Position);
      Imposter.RenderDrawArrays(Position, LocalCamera, Obj.FScale.MaxXYZ, I);
    end;
  end;
  vImposterRenderCount := vImposterRenderCount + ObjCount;
  vMeshesTriangleCount := vMeshesTriangleCount + 2 * ObjCount;
  Imposter.EndRenderDrawArrays(RCI, ObjCount);
  {$ELSE}
  Imposter.BeginRenderDrawArrays(RCI, TXRenderPoolItem(Pool).Objects.Count);
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
  begin
    Obj := TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]).FSceneObject;
    Position := Obj.AbsolutePositionAsAddress^;
    LocalCamera := VectorSubtract(RCI.CameraPosition, Position);
    if impoRotated in Imposter.Builder.ImposterOptions then
      Imposter.RenderDrawArraysExt(RCI, Obj.AbsoluteMatrixAsAddress, I)
    else
      Imposter.RenderDrawArrays(Position, LocalCamera, Obj.FScale.MaxXYZ, I);
  end;
  vImposterRenderCount := vImposterRenderCount + TXRenderPoolItem(Pool).Objects.Count;
  vMeshesTriangleCount := vMeshesTriangleCount + 2 * TXRenderPoolItem(Pool).Objects.Count;
  Imposter.EndRenderDrawArrays(RCI, TXRenderPoolItem(Pool).Objects.Count);
  {$ENDIF}
end;
{ @end $825E34 }

{ @routine $825FE0 TXSpacePartition_RenderImpPoolCollection }
procedure TXSpacePartition.RenderImpPoolCollection(var RCI: TRenderContextInfo);
var
  I: Integer;
  Pool: TXRenderPoolItem;
  SavedShader, Shader: TXCustomShader;
  SavedTarget: TXShaderTarget;
  SavedID: Integer;
  AlphaTest: Boolean;
  Ref: Single;
  Func: TComparisonFunction;
  {$IFDEF FPC}
  LightShader: TXLightShader;
  {$ENDIF}
begin
  if RCI.IgnoreMaterials then Exit;
  {$IFDEF FPC}
  if not HasAnyPoolObjects(FFarPools) then Exit;
  LightShader := TXShadowMap(FParent).LightShader;
  {$ENDIF}
  AlphaTest := stAlphaTest in RCI.States.EnabledStates;
  Func := RCI.States.AlphaFunction;
  Ref := RCI.States.AlphaReference;
  SavedShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetAppliedShader;
  SavedID := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID;
  SavedTarget := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderTarget;
  if SavedShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.Enabled and {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetGLSLSupport then
    Shader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(-7)
  else Shader := nil;
  if Shader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(-7);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
  for I := FFarPools.Items.Count - 1 downto 0 do
    if TXRenderPoolItem(FFarPools.Items.List^[I]).Objects.Count > 0 then
    begin
      Pool := TXRenderPoolItem(FFarPools.Items.List^[I]);
      Pool.RenderCallback(RCI, Pool);
      Pool.Objects.Count := 0;
    end;
  if Shader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if SavedShader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID := SavedID;
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
  RCI.States.SetGLState(stAlphaTest, AlphaTest);
  RCI.States.SetGLAlphaFunction(Func, Ref);
end;
{ @end $825FE0 }

{$IFDEF FPC}{$IFNDEF LINUX}
type
  TInstSubmitResult = (isrFallback, isrSkipped, isrSubmitted);

function TrySubmitProxyForInstancing(
  var RCI: TRenderContextInfo;
  Proxy: TXLODProxyActor;
  const ModelMat: TMatrix;
  Dist2: Single;
  UseCustomShader: Boolean;
  TexId: Cardinal;
  AlphaTest: Single;
  TwoSided, HasCustColor: Boolean;
  const CustColor: TVector;
  UseMeshPoolLOD: Boolean = False): TInstSubmitResult;
var
  Master: TXLODActor;
  Col: TXLODActorCollection;
  LODList: PPointerObjectList;
  LODIdx, K, ScaleF, Frame, First, Last, MeshFrame, M, G: Integer;
  CurItem: TXLODActorItem;
  Meshes: TMeshObjectList;
  Mesh: TMeshObject;
  Group: TFaceGroup;
  IdxGroup: TFGVertexIndexList;
  VntGroup: TFGVertexNormalTexIndexList;
  MorphTarget: TMeshMorphTarget;
  FinalMat: TMatrix;
  Positions, Normals, TexCoords: PAffineVectorArray;
  ColorsPtr: PVectorArray;
  PosCount, NormCount, TexCount, ColorCount, IdxCount: Integer;
  VertIdxs, NormIdxs, TexIdxs: PIntegerVector;
  PerIndexUV, WantVertColors: Boolean;
  BuiltVerts: TGpuVertexDynArray;
  BuiltCols: TVectorDynArray;
  BuiltIdxs: TCardinalDynArray;
  ColDataPtr: PVector;
  TriSum: Integer;
begin
  Result := isrFallback;
  if (Proxy = nil) or (not Proxy.FVisible) then
  begin
    Result := isrSkipped;
    Exit;
  end;
  Master := Proxy.FMasterObject;
  if Master = nil then Exit;

  { Only static / single-frame poses without active blend transitions can bypass
    per-frame animation callbacks; animated units fall back cleanly. }
  if ((Proxy.FAnimationMode <> aamNone) and (Proxy.AnimationStartFrame <> Proxy.AnimationEndFrame)) or
     (Proxy.FTransitionFrame <> -1) or (Proxy.FLastFrame <> -1) then
    Exit;

  { Match TXLODProxyActor.DoRender timestamp bookkeeping }
  if Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime then
    Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;

  { Match TXBaseActor.DoBaseRender & TXLODActor.DoLODRender distance/shadow skips }
  if RCI.IgnoreMaterials then
  begin
    if Master.Tag = 100 then
    begin
      Result := isrSkipped;
      Exit;
    end;
    if (Master.Tag = 300) and (Dist2 > Master.FTagFloat) then
    begin
      Result := isrSkipped;
      Exit;
    end;
  end;
  if (not UseMeshPoolLOD) and (Dist2 >= Master.FDistanceMax2) and (RCI.DrawState <> dsPrinting) then
  begin
    Result := isrSkipped;
    Exit;
  end;

  if Master.NormalsOrientation <> mnoDefault then Exit;
  if (not UseCustomShader) and Master.GotColors then Exit;

  if (Master.Actors = nil) or (Proxy.FLOD < 0) or (Proxy.FLOD >= Master.Actors.Count) then Exit;
  Col := TXLODActorCollection(Master.Actors.List^[Proxy.FLOD]);
  if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then Exit;

  LODList := Col.Items.List;
  if UseMeshPoolLOD then
  begin
    if RCI.IgnoreMaterials then
      LODIdx := Col.GetLODIndexMeshPoolByDistance(Master.MeshPoolMinDist2)
    else
      LODIdx := Col.GetLODIndexMeshPoolByDistance(Dist2);
    if (LODIdx < 0) or (LODIdx >= Col.Items.Count) then Exit;
    Proxy.FPreviousLOD := LODIdx;
    CurItem := TXLODActorItem(LODList^[LODIdx]);
  end
  else
  begin
    LODIdx := Col.Items.Count - 1;
    if LODIdx > 0 then
    begin
      for K := LODIdx downto 0 do
        if Dist2 >= TXLODActorItem(LODList^[K]).DistanceMin2 then
        begin
          LODIdx := K;
          Break;
        end;
    end;
    Proxy.FPreviousLOD := LODIdx;
    CurItem := TXLODActorItem(LODList^[LODIdx]);
    if RCI.IgnoreMaterials then
      CurItem := Col.GetLowerLOD(LODIdx, 1);
  end;
  if (CurItem = nil) or (CurItem.MeshData = nil) then Exit;

  Meshes := CurItem.MeshData.MeshObjects;
  if (Meshes = nil) or (Meshes.Count <= 0) or (Meshes.MeshMode = 2) then Exit;

  { Pre-validate every mesh and face group atomically before submitting anything }
  for M := 0 to Meshes.Count - 1 do
  begin
    Mesh := TMeshObject(Meshes.List^[M]);
    if (Mesh = nil) or (not Mesh.Visible) or (Mesh.Mode <> momFaceGroups) or
       (Mesh.Vertices.Count <= 0) or
       (Mesh.FaceGroups = nil) or (Mesh.FaceGroups.Count <= 0) then
      Exit;
    if (Mesh.LightMapTexCoords.Count > 0) or (Mesh.FTexCoordsEx.Count > 0) then
      Exit;
    for G := 0 to Mesh.FaceGroups.Count - 1 do
    begin
      Group := TFaceGroup(Mesh.FaceGroups.List^[G]);
      if not (Group is TFGVertexIndexList) then Exit;
      IdxGroup := TFGVertexIndexList(Group);
      if IdxGroup.Mode <> fgmmTriangles then Exit;
      IdxCount := IdxGroup.VertexIndices.Count;
      if (IdxCount < 3) or ((IdxCount mod 3) <> 0) then Exit;
    end;
  end;

  { Compute clamped frame & transform matrix }
  Frame := Proxy.FCurrentFrame;
  if (Frame > Proxy.AnimationEndFrame) or (Frame < Proxy.AnimationStartFrame) then
    Frame := Proxy.AnimationStartFrame;
  ScaleF := CurItem.FScaleFrames;
  if ScaleF <= 1 then
  begin
    if Master.FActorType <> aarNone then
    begin
      First := Proxy.AnimationStartFrame;
      Last := Proxy.AnimationEndFrame;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end
  else
  begin
    Frame := Frame div ScaleF;
    if Master.FActorType <> aarNone then
    begin
      First := (Proxy.AnimationStartFrame + (ScaleF - 1)) div ScaleF;
      Last := (Proxy.AnimationEndFrame - (ScaleF - 1)) div ScaleF;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end;

  if Master.FActorType = aarTransform then
  begin
    if (Master.FRootFrame = nil) or (Master.FRootFrame.LocalMatrixList = nil) or
       (Frame < 0) or (Frame >= Master.FRootFrame.SkeletonCount) then
      Exit;
    FinalMat := MatrixMultiply(Master.FRootFrame.LocalMatrixList^[Frame], ModelMat);
  end
  else
    FinalMat := ModelMat;

  TriSum := 0;
  for M := 0 to Meshes.Count - 1 do
  begin
    Mesh := TMeshObject(Meshes.List^[M]);
    if (Master.FActorType <> aarTransform) and (Mesh is TMorphableMeshObject) and
       (TMorphableMeshObject(Mesh).MorphTargets.Count > 1) and
       (Frame > 0) and (Frame < TMorphableMeshObject(Mesh).MorphTargets.Count) then
      MeshFrame := Frame
    else
      MeshFrame := 0;

    WantVertColors := (not RCI.IgnoreMaterials) and Master.GotColors and
      (Mesh.Colors <> nil) and (Mesh.Colors.Count = Mesh.Vertices.Count) and
      (Mesh.Colors.Count > 0);

    for G := 0 to Mesh.FaceGroups.Count - 1 do
    begin
      Group := TFaceGroup(Mesh.FaceGroups.List^[G]);
      IdxGroup := TFGVertexIndexList(Group);

      { Hot path: static mesh VBO/IBO(+optional ColorVBO) already in VRAM }
      if GpuInstancerHasCachedMeshEx(Mesh, G, MeshFrame, WantVertColors) then
      begin
        if not GpuInstancerSubmitStaticMeshEx(
          Mesh, G, MeshFrame, RCI.CurrentLibMaterial,
          TexId, AlphaTest, TwoSided, WantVertColors, HasCustColor,
          FinalMat, CustColor) then
          Exit;
        Inc(TriSum, Group.TriangleCount);
        Continue;
      end;

      { Cold path (once per unique static mesh/group/frame): pack & upload to VRAM }
      if (MeshFrame > 0) and (Mesh is TMorphableMeshObject) and
         (MeshFrame < TMorphableMeshObject(Mesh).MorphTargets.Count) then
      begin
        MorphTarget := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(MeshFrame);
        Positions := MorphTarget.Vertices.Data;
        PosCount  := MorphTarget.Vertices.Count;
        Normals   := MorphTarget.Normals.Data;
        NormCount := MorphTarget.Normals.Count;
      end
      else
      begin
        Positions := Mesh.Vertices.Data;
        PosCount  := Mesh.Vertices.Count;
        Normals   := Mesh.Normals.Data;
        NormCount := Mesh.Normals.Count;
      end;

      if WantVertColors then
      begin
        ColorsPtr  := Mesh.Colors.Data;
        ColorCount := Mesh.Colors.Count;
      end
      else
      begin
        ColorsPtr  := nil;
        ColorCount := 0;
      end;

      IdxCount := IdxGroup.VertexIndices.Count;
      VertIdxs := IdxGroup.VertexIndices.Data;
      NormIdxs := nil;
      TexIdxs  := nil;
      PerIndexUV := False;
      if Group is TFGIndexTexCoordList then
      begin
        TexCoords  := TFGIndexTexCoordList(Group).TexCoords.Data;
        TexCount   := TFGIndexTexCoordList(Group).TexCoords.Count;
        PerIndexUV := True;
      end
      else if Group is TFGVertexNormalTexIndexList then
      begin
        VntGroup  := TFGVertexNormalTexIndexList(Group);
        TexCoords := Mesh.TexCoords.Data;
        TexCount  := Mesh.TexCoords.Count;
        if VntGroup.NormalIndices.Count > 0 then NormIdxs := VntGroup.NormalIndices.Data;
        if VntGroup.TexCoordIndices.Count > 0 then TexIdxs := VntGroup.TexCoordIndices.Data;
      end
      else
      begin
        TexCoords := Mesh.TexCoords.Data;
        TexCount  := Mesh.TexCoords.Count;
      end;

      if not GpuInstancerBuildInterleavedVerticesColored(
           Positions, PosCount, Normals, NormCount, TexCoords, TexCount,
           ColorsPtr, ColorCount, VertIdxs, NormIdxs, TexIdxs, IdxCount, PerIndexUV,
           BuiltVerts, BuiltCols, BuiltIdxs) then
        Exit;
      if (Length(BuiltVerts) <= 0) or (Length(BuiltIdxs) <= 0) then Exit;

      if WantVertColors and (Length(BuiltCols) = Length(BuiltVerts)) then
        ColDataPtr := @BuiltCols[0]
      else
        ColDataPtr := nil;

      if not GpuInstancerSubmitStaticMeshEx(
        Mesh, G, MeshFrame, RCI.CurrentLibMaterial,
        TexId, AlphaTest, TwoSided, ColDataPtr <> nil, HasCustColor,
        FinalMat, CustColor,
        @BuiltVerts[0], ColDataPtr, Length(BuiltVerts),
        @BuiltIdxs[0], Length(BuiltIdxs)) then
        Exit;
      Inc(TriSum, Group.TriangleCount);
    end;
  end;

  vMeshesTriangleCount := vMeshesTriangleCount + TriSum;
  Result := isrSubmitted;
end;

function ComputeProxyNextFrame(Proxy: TXLODProxyActor): Integer; inline;
begin
  case Proxy.FAnimationMode of
    aamLoop, aamBounceForward:
      begin
        Result := Proxy.FCurrentFrame + 1;
        if Result > Proxy.AnimationEndFrame then
        begin
          Result := Proxy.AnimationStartFrame + (Result - Proxy.AnimationEndFrame - 1);
          if Result > Proxy.AnimationEndFrame then
            Result := Proxy.AnimationEndFrame;
        end;
      end;
    aamNone, aamPlayOnce:
      begin
        Result := Proxy.FCurrentFrame + 1;
        if Result > Proxy.AnimationEndFrame then
          Result := Proxy.AnimationEndFrame;
      end;
    aamBounceBackward, aamLoopBackward:
      begin
        Result := Proxy.FCurrentFrame - 1;
        if Result < Proxy.AnimationStartFrame then
        begin
          Result := Proxy.AnimationEndFrame - (Proxy.AnimationStartFrame - Result - 1);
          if Result < Proxy.AnimationStartFrame then
            Result := Proxy.AnimationStartFrame;
        end;
      end;
  else
    Result := Proxy.FCurrentFrame;
  end;
end;

procedure ComputeScaledAnimRange(CurItem: TXLODActorItem; AnimStart, AnimEnd: Integer;
  out First, Last: Integer); inline;
var
  ScaleF: Integer;
begin
  ScaleF := CurItem.FScaleFrames;
  if ScaleF <= 1 then
  begin
    First := AnimStart;
    Last := AnimEnd;
    if Last < First then Last := First;
  end
  else
  begin
    First := (AnimStart + (ScaleF - 1)) div ScaleF;
    Last := (AnimEnd - (ScaleF - 1)) div ScaleF;
    if Last < First then
    begin
      First := AnimStart div ScaleF;
      Last := AnimEnd div ScaleF;
      if Last < First then Last := First;
    end;
  end;
end;

function IsGameObjectIdleStanding(Obj: TXGameObject; Proxy: TXLODProxyActor): Boolean; inline;
var
  MotionObj: TXGameObject;
begin
  if (Obj = nil) or (Proxy = nil) then
  begin
    Result := False;
    Exit;
  end;
  MotionObj := Obj;
  if (not Obj.FActive) and (Obj.FParent <> nil) and (Obj.FParent is TXGameObject) then
    MotionObj := TXGameObject(Obj.FParent);
  Result :=
    ((MotionObj.FMoveData = nil) or ((MotionObj.FMoveData.FMode = mmNone) and (not MotionObj.FMoveData.FMoveFlag))) and
    (MotionObj.FStateTargetObject = nil) and
    (Proxy.FAnimationMode = aamLoop);
end;

procedure ApplyVisualDecouplePosOffset(Obj: TXGameObject; var ModelMat: TMatrix;
  const RenderTime: Double); inline;
var
  MotionObj: TXGameObject;
  Elapsed: Single;
begin
  if Obj = nil then
    Exit;
  MotionObj := Obj;
  if (not Obj.FActive) and (Obj.FParent <> nil) and (Obj.FParent is TXGameObject) then
    MotionObj := TXGameObject(Obj.FParent);
  if MotionObj.FVisVelMaxDt > 0.0 then
  begin
    Elapsed := RenderTime - MotionObj.FVisVelTime;
    if Elapsed > 0.0 then
    begin
      if Elapsed > MotionObj.FVisVelMaxDt then
        Elapsed := MotionObj.FVisVelMaxDt;
      ModelMat[3, 0] := ModelMat[3, 0] + MotionObj.FVisVel[0] * Elapsed;
      ModelMat[3, 1] := ModelMat[3, 1] + MotionObj.FVisVel[1] * Elapsed;
      ModelMat[3, 2] := ModelMat[3, 2] + MotionObj.FVisVel[2] * Elapsed;
    end;
  end;
end;

procedure ComputeVisualDecoupleAnimFrame(Proxy: TXLODProxyActor; Master, IntervalOwnerMaster: TXLODActor;
  ExtraAnimSec, TimeFactorMs: Single; out CurFrame, NextFrame: Integer; out FrameDelta: Single); inline;
var
  StartF, EndF, BaseInterval, IntervalVal, ExtraSteps, Span: Integer;
  ExtraDelta: Single;
begin
  CurFrame := Proxy.FCurrentFrame;
  NextFrame := ComputeProxyNextFrame(Proxy);
  FrameDelta := Proxy.FFrameDelta;
  if (ExtraAnimSec > 0.0) and (Proxy.FAnimationMode = aamLoop) then
  begin
    StartF := Proxy.AnimationStartFrame;
    EndF := Proxy.AnimationEndFrame;
    if (StartF >= 0) and (StartF < EndF) then
    begin
      if IntervalOwnerMaster <> nil then
        BaseInterval := IntervalOwnerMaster.FOrignInterval
      else
        BaseInterval := Master.FOrignInterval;
      if Proxy.FIntervalFactor = 1.0 then
        IntervalVal := BaseInterval
      else if Proxy.FIntervalFactor > EPSILON then
        IntervalVal := OSWGeometry.Round(BaseInterval / Proxy.FIntervalFactor)
      else
        IntervalVal := 0;
      if IntervalVal > 0 then
      begin
        ExtraDelta := FrameDelta + ExtraAnimSec * TimeFactorMs / IntervalVal;
        if ExtraDelta > 1.0 then
        begin
          ExtraSteps := OSWGeometry.Trunc(ExtraDelta);
          Span := EndF - StartF + 1;
          CurFrame := StartF + ((CurFrame - StartF + ExtraSteps) mod Span);
          FrameDelta := OSWGeometry.Frac(ExtraDelta);
          NextFrame := CurFrame + 1;
          if NextFrame > EndF then
            NextFrame := StartF;
        end
        else
          FrameDelta := ExtraDelta;
      end;
    end;
  end;
end;

function TrySubmitSkinnedProxyForInstancing(
  var RCI: TRenderContextInfo;
  Proxy: TXLODProxyActor;
  const ModelMat: TMatrix;
  Dist2: Single;
  HasCustColor: Boolean;
  const CustColor: TVector;
  ProjScale: Single;
  TimeFactor: Single;
  TexId: Cardinal;
  AlphaTest: Single;
  IsIdleStanding: Boolean;
  TotalVisibleSkinned: Integer;
  IntervalOwnerMaster: TXLODActor = nil): TInstSubmitResult;
var
  Master: TXLODActor;
  Col: TXLODActorCollection;
  LODList: PPointerObjectList;
  LODIdx, K, IntervalVal, RenderCurFrame, RawNextFrame: Integer;
  FrameCnt, Steps, Span, ScaleF, BlendFirst, BlendLast, BlendFrame: Integer;
  NewDelta, Remainder, RenderFrameDelta, ExtraAnimSec, BoundsDiag, Scale2, BlendWeight: Single;
  UseFastAnim, PoseValid, UseBillboard, BillOk: Boolean;
  LodLevel, Frame, Following, QuantStep, First, Last, PoseRow: Integer;
  AnimItem, CurItem: TXLODActorItem;
  AnimMeshes, Meshes: TMeshObjectList;
  Skinned: TSkinnedMeshObject;
begin
  Result := isrFallback;
  if (Proxy = nil) or (not Proxy.FVisible) then
  begin
    Result := isrSkipped;
    Exit;
  end;
  Master := Proxy.FMasterObject;
  if Master = nil then Exit;

  if RCI.IgnoreMaterials then
  begin
    if Master.Tag = 100 then
    begin
      Result := isrSkipped;
      Exit;
    end;
    if (Master.Tag = 300) and (Dist2 > Master.FTagFloat) then
    begin
      Result := isrSkipped;
      Exit;
    end;
  end;
  if (Dist2 >= Master.FDistanceMax2) and (RCI.DrawState <> dsPrinting) then
  begin
    Result := isrSkipped;
    Exit;
  end;

  if (Master.NormalsOrientation <> mnoDefault) or Master.GotColors then Exit;
  if (Master.Actors = nil) or (Proxy.FLOD < 0) or (Proxy.FLOD >= Master.Actors.Count) then Exit;
  Col := TXLODActorCollection(Master.Actors.List^[Proxy.FLOD]);
  if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then Exit;

  LODList := Col.Items.List;
  LODIdx := Col.Items.Count - 1;
  if LODIdx > 0 then
  begin
    for K := LODIdx downto 0 do
      if Dist2 >= TXLODActorItem(LODList^[K]).DistanceMin2 then
      begin
        LODIdx := K;
        Break;
      end;
  end;
  AnimItem := TXLODActorItem(LODList^[LODIdx]);
  CurItem := AnimItem;
  if RCI.IgnoreMaterials then
    CurItem := Col.GetLowerLOD(LODIdx, 1);
  if (CurItem = nil) or (CurItem.MeshData = nil) then Exit;
  if not (CurItem.FrameInterpolation in [afpSkin, afpLSkin]) then Exit;

  Meshes := CurItem.MeshData.MeshObjects;
  if (Meshes = nil) or (Meshes.MeshMode <> 2) or (Meshes.Count <> 1) then Exit;

  Proxy.FPreviousLOD := LODIdx;
  if (Proxy.FCurrentFrame > Proxy.AnimationEndFrame) or
     (Proxy.FCurrentFrame < Proxy.AnimationStartFrame) then
    Proxy.FCurrentFrame := Proxy.AnimationStartFrame;

  { Advance proxy frame animation identically to TXLODProxyActor.DoRender }
  if Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime then
  begin
    Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;
    if (Proxy.FAnimationMode <> aamNone) and
       (Proxy.AnimationStartFrame <> Proxy.AnimationEndFrame) then
    begin
      if Proxy.FIntervalFactor = 1.0 then
        IntervalVal := Master.FOrignInterval
      else if Proxy.FIntervalFactor > EPSILON then
        IntervalVal := OSWGeometry.Round(Master.FOrignInterval / Proxy.FIntervalFactor)
      else
        IntervalVal := 0;
      if IntervalVal > 0 then
      begin
        UseFastAnim := False;
        if (Proxy.FAnimationMode = aamLoop) and
           (Proxy.FTransitionFrame = -1) and (Proxy.FLastFrame = -1) and
           (not Assigned(Proxy.FOnFrameChanged)) and
           (not Assigned(Proxy.FOnEndFrameReached)) and
           (not Assigned(Proxy.FOnStartFrameReached)) and
           (Proxy.AnimationStartFrame >= 0) and
           (Proxy.AnimationStartFrame < Proxy.AnimationEndFrame) and
           (AnimItem <> nil) and (AnimItem.MeshData <> nil) then
        begin
          { Fast inline animation step matching TXBaseActor.DoProgressFrameAnimation }
          case Master.FActorType of
            aarMorph:
              begin
                AnimMeshes := AnimItem.MeshData.MeshObjects;
                if AnimMeshes = nil then
                  FrameCnt := 0
                else if AnimMeshes.FCachedMorphTargetCount >= 0 then
                  FrameCnt := AnimMeshes.FCachedMorphTargetCount * AnimItem.FScaleFrames
                else
                  FrameCnt := AnimMeshes.MorphTargetCount * AnimItem.FScaleFrames;
              end;
            aarTransform:
              begin
                if Master.FRootFrame <> nil then
                  FrameCnt := Master.FRootFrame.SkeletonCount
                else
                  FrameCnt := 0;
              end;
          else
            FrameCnt := 0;
          end;
          if FrameCnt <= 1 then
            UseFastAnim := True
          else if Proxy.AnimationEndFrame < FrameCnt then
          begin
            UseFastAnim := True;
            NewDelta := Proxy.FFrameDelta + Proxy.FProgressTimes.DeltaTime * TimeFactor * 1000 / IntervalVal;
            if NewDelta > 1 then
            begin
              Remainder := OSWGeometry.Frac(NewDelta);
              Steps := OSWGeometry.Trunc(NewDelta);
              Span := Proxy.AnimationEndFrame - Proxy.AnimationStartFrame + 1;
              Proxy.FCurrentFrame := Proxy.AnimationStartFrame +
                ((Proxy.FCurrentFrame - Proxy.AnimationStartFrame + Steps) mod Span);
              Proxy.FFrameDelta := Remainder;
            end
            else
              Proxy.FFrameDelta := NewDelta;
          end;
        end;
        if not UseFastAnim then
        begin
          Master.FSpatialData := Proxy;
          Master.FActorIndex := Proxy.FLOD;
          Master.FLODIndex := LODIdx;
          Master.FCurrentItem := AnimItem;
          if AnimItem <> nil then
            Master.FScaleFrames := AnimItem.FScaleFrames;
          Master.FStartFrame := Proxy.AnimationStartFrame;
          Master.FEndFrame := Proxy.AnimationEndFrame;
          Master.FCurrentFrame := Proxy.FCurrentFrame;
          Master.FCurrentFrameDelta := Proxy.FFrameDelta;
          Master.FAnimationMode := Proxy.FAnimationMode;
          Master.FCurrentFrameBlend := Proxy.FTransitionFrame;
          Master.FStartFrameBlend := Proxy.FStartFrame;
          Master.FEndFrameBlend := Proxy.FEndFrame;
          Master.FInterval := IntervalVal;
          Master.FOnFrameChanged := Proxy.FOnFrameChanged;
          Master.FOnEndFrameReached := Proxy.FOnEndFrameReached;
          Master.FOnStartFrameReached := Proxy.FOnStartFrameReached;
          Master.DoProgressFrameAnimation(Proxy.FProgressTimes);
          Master.FSpatialData := nil;
          Master.FOnFrameChanged := nil;
          Master.FOnEndFrameReached := nil;
          Master.FOnStartFrameReached := nil;
          Master.FInterval := Master.FOrignInterval;
          if Proxy.FMasterObject <> Master then
            Exit;
          Proxy.FLOD := Master.FActorIndex;
          Proxy.FPreviousLOD := Master.FLODIndex;
          Proxy.FCurrentFrame := Master.FCurrentFrame;
          Proxy.FFrameDelta := Master.FCurrentFrameDelta;
          Proxy.FTransitionFrame := Master.FCurrentFrameBlend;
          if Master.FAnimationMode = aamNone then
          begin
            Proxy.FTransitionFrame := -1;
            if Proxy.FLastFrame <> -1 then
            begin
              Proxy.FCurrentFrame := Proxy.FPendingEndFrame;
              Proxy.AnimationStartFrame := Proxy.FPendingStartFrame;
              Proxy.AnimationEndFrame := Proxy.FPendingEndFrame;
              Proxy.FLastFrame := -1;
            end;
            Proxy.FAnimationMode := aamNone;
          end;
        end;
      end;
    end;
  end;

  if gSimDecoupleActive and (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) then
    ExtraAnimSec := gSimDecoupleExtraAnimSec
  else
    ExtraAnimSec := 0.0;
  ComputeVisualDecoupleAnimFrame(
    Proxy, Master, IntervalOwnerMaster, ExtraAnimSec, TimeFactor * 1000.0,
    RenderCurFrame, RawNextFrame, RenderFrameDelta);
  if (TObject(Meshes.List^[0]) is TSkinnedMeshObject) then
  begin
    Skinned := TSkinnedMeshObject(Meshes.List^[0]);
    if (Skinned.BoneFrames <> nil) and (Skinned.BoneFrames.Count > 0) and
       (Skinned.BoneFrames.Count <= GPU_BONE_ATLAS_MAX_BONES) and
       GpuInstancerFindSkinnedMesh(Skinned, 0, BoundsDiag) then
    begin
      ComputeSkinnedInstLodAndPoseKey(
        Skinned, CurItem, ModelMat, Dist2, BoundsDiag, ProjScale,
        Proxy.AnimationStartFrame, Proxy.AnimationEndFrame,
        RenderCurFrame, RawNextFrame, RenderFrameDelta,
        RCI.IgnoreMaterials, RCI.DrawState = dsPrinting,
        LodLevel, Frame, Following, QuantStep, PoseValid);
      if not PoseValid then Exit;

      ComputeScaledAnimRange(CurItem, Proxy.AnimationStartFrame, Proxy.AnimationEndFrame, First, Last);
      Scale2 := ModelMat[0, 0] * ModelMat[0, 0] +
                ModelMat[0, 1] * ModelMat[0, 1] +
                ModelMat[0, 2] * ModelMat[0, 2];
      GpuInstancerAdjustSkinnedLodAndPose(
        gPortSettings.AnimDetailMode, gPortSettings.UnitLodMode, gPortSettings.FastGraphicsMode,
        gPortSettings.AutoSkinnedLod, RCI.DrawState = dsPrinting, RCI.IgnoreMaterials,
        IsIdleStanding, Dist2, BoundsDiag, Scale2, ProjScale,
        First, Last, Skinned.FrameCount, TotalVisibleSkinned,
        LodLevel, Frame, Following, QuantStep, UseBillboard);

      { Handle cross-animation transition blends inside GPU Skinned Instancing
        instead of falling back to individual draw calls.
        Under large battles (>= 400 visible units), snap to the dominant pose
        endpoint (aligned to the current frame step) so transitions do not
        explode unique Bone Pose Atlas bakes per frame. }
      if (Proxy.FTransitionFrame > -1) and (Skinned.FrameCount > 0) then
      begin
        ScaleF := CurItem.FScaleFrames;
        if ScaleF < 1 then ScaleF := 1;
        BlendFirst := (Proxy.FStartFrame + (ScaleF - 1)) div ScaleF;
        BlendLast := (Proxy.FEndFrame - (ScaleF - 1)) div ScaleF;
        BlendFrame := Proxy.FTransitionFrame div ScaleF;
        if BlendFrame < 0 then BlendFrame := 0
        else if BlendFrame >= Skinned.FrameCount then BlendFrame := Skinned.FrameCount - 1;
        if BlendLast > BlendFirst then
          BlendWeight := ClampValue((BlendLast - (BlendFrame + Proxy.FFrameDelta)) / (BlendLast - BlendFirst), 0.0, 1.0)
        else
          BlendWeight := 0.0;
        if TotalVisibleSkinned >= 400 then
        begin
          if BlendWeight >= 0.5 then
          begin
            { Quantize BlendFrame to 4-frame bucket to keep atlas compact }
            BlendFrame := BlendFrame and (not 3);
            if BlendFrame >= Skinned.FrameCount then BlendFrame := Skinned.FrameCount - 1;
            Frame := BlendFrame;
          end;
          Following := Frame;
          QuantStep := 0;
        end
        else
        begin
          QuantStep := (Trunc(BlendWeight * 32.0 + 0.5) + 2) and (not 3);
          if (QuantStep <= 0) or (Frame = BlendFrame) then
          begin
            Following := Frame;
            QuantStep := 0;
          end
          else if QuantStep >= 32 then
          begin
            Frame := BlendFrame;
            Following := BlendFrame;
            QuantStep := 0;
          end
          else
            Following := BlendFrame;
        end;
      end;

      if UseBillboard then
      begin
        BillOk := GpuInstancerSubmitSkinnedBillboardCached(
          Skinned, 0, TexId, ModelMat, HasCustColor, CustColor);
        if not BillOk then
        begin
          PoseRow := GpuInstancerLookupBonePose(Skinned, Frame, Following, QuantStep);
          BillOk := GpuInstancerSubmitSkinnedBillboard(
            Skinned, 0, TexId, AlphaTest, PoseRow, ModelMat, HasCustColor, CustColor);
        end;
        if BillOk then
        begin
          Result := isrSubmitted;
          Exit;
        end;
      end;

      if Master.SubmitPreparedSkinnedInstanced(
           Skinned, Skinned.BoneFrames.Count, LodLevel, Frame, Following, QuantStep,
           ModelMat, HasCustColor, CustColor) then
        Result := isrSubmitted;
      Exit;
    end;
  end;

  if Master.TrySubmitInstancedSkinnedMesh(
       RCI, CurItem, ModelMat, Dist2,
       Proxy.AnimationStartFrame, Proxy.AnimationEndFrame,
       Proxy.FCurrentFrame, RawNextFrame, Proxy.FFrameDelta,
       HasCustColor, CustColor, ProjScale) then
    Result := isrSubmitted;
end;

function CanInstanceObjEffects(Obj: TXGameObject): Boolean; inline;
var
  Effs: TOSWObjectEffects;
  Eff: TOSWObjectEffect;
  I: Integer;
begin
  Effs := Obj.FEffects;
  if (Effs = nil) or (Effs.FCount = 0) then
  begin
    Result := True;
    Exit;
  end;
  for I := Effs.FCount - 1 downto 0 do
  begin
    Eff := Effs.GetEffect(I);
    if Eff.ClassType = TXHighlightEffect then
    begin
      if Eff.FRenderDeferred then
      begin
        Result := False;
        Exit;
      end;
      Continue;
    end;
    { Allow dying/sinking corpses (TXLifeColorEffect named 'death') to remain in GPU
      skinned instancing instead of falling back to thousands of per-corpse draw calls
      and glGetFloatv stalls; building placement ghosts use a different name. }
    if (Eff.ClassType = TXLifeColorEffect) and SameText(Eff.Name, 'death') then
      Continue;
    Result := False;
    Exit;
  end;
  Result := True;
end;

procedure DispatchInstancedHighlightEffects(Obj: TXGameObject); inline;
var
  Effs: TOSWObjectEffects;
  I: Integer;
  HE: TXHighlightEffect;
begin
  Effs := Obj.FEffects;
  if (Effs = nil) or (Effs.FCount = 0) then
    Exit;
  for I := Effs.FCount - 1 downto 0 do
  begin
    HE := TXHighlightEffect(Effs.GetEffect(I));
    if HE.FVisible and (HE.FHighlightRender <> nil) then
      HE.FHighlightRender.AddMaterialInd(Obj, HE.FMaterialIndex);
  end;
end;

const
  PREP_FLAG_EFFECTS  = 1;
  PREP_FLAG_CHILDREN = 2;
  PENDING_BAKE_HASH_SIZE = 8192;
  PENDING_BAKE_HASH_MASK = PENDING_BAKE_HASH_SIZE - 1;

type
  TPreparedSkinnedStatus = (psFallback, psSkipped, psReady);

  PPreparedSkinnedInst = ^TPreparedSkinnedInst;
  TPreparedSkinnedInst = record
    ModelMat: TMatrix;
    CustColor: TVector;
    Master: TXLODActor;
    Skinned: TSkinnedMeshObject;
    Obj: TXGameObject;
    BoneCount: Integer;
    LodLevel: Integer;
    Frame: Integer;
    Following: Integer;
    QuantStep: Integer;
    PoseRow: Integer;
    BakeIdx: Integer;
    Status: TPreparedSkinnedStatus;
    HasCustColor: Boolean;
    PostFlags: Byte;
    UseBillboard: Boolean;
  end;

  PPreparedSkinnedInstArray = ^TPreparedSkinnedInstArray;
  TPreparedSkinnedInstArray = array[0..$00FFFFFF] of TPreparedSkinnedInst;

  PPendingBoneBake = ^TPendingBoneBake;
  TPendingBoneBake = record
    Skinned: TSkinnedMeshObject;
    BoneCount: Integer;
    Frame: Integer;
    Following: Integer;
    QuantStep: Integer;
    MatOffset: Integer;
    PoseRow: Integer;
    Ok: Boolean;
  end;

  PPendingBoneBakeArray = ^TPendingBoneBakeArray;
  TPendingBoneBakeArray = array[0..$00FFFFFF] of TPendingBoneBake;

  TPendingBakeHashSlot = record
    Gen: Cardinal;
    BakeIdx: Integer;
  end;

  PSingleFlatArray = ^TSingleFlatArray;
  TSingleFlatArray = array[0..$0FFFFFFF] of Single;

  PParallelBoneBakeCtx = ^TParallelBoneBakeCtx;
  TParallelBoneBakeCtx = record
    Bakes: PPendingBoneBakeArray;
    BakeMats: PSingleFlatArray;
  end;

  PPreparedStaticInst = ^TPreparedStaticInst;
  TPreparedStaticInst = record
    FinalMat: TMatrix;
    CustColor: TVector;
    Mesh: TMeshObject;
    MeshFrame: Integer;
    TriCount: Integer;
    Status: TPreparedSkinnedStatus;
    WantVertColors: Boolean;
    HasCustColor: Boolean;
  end;

  PPreparedStaticInstArray = ^TPreparedStaticInstArray;
  TPreparedStaticInstArray = array[0..$00FFFFFF] of TPreparedStaticInst;

  PMeshPoolStaticPrepCtx = ^TMeshPoolStaticPrepCtx;
  TMeshPoolStaticPrepCtx = record
    Partition: TXSpacePartition;
    ObjList: PPointerObjectList;
    PrepBuf: PPreparedStaticInstArray;
    Planes: TFrustum;
    PartIsIdentity: Boolean;
    IgnoreMaterials: Boolean;
    UseCustomShader: Boolean;
  end;

  PMatPoolSkinnedPrepCtx = ^TMatPoolSkinnedPrepCtx;
  TMatPoolSkinnedPrepCtx = record
    Partition: TXSpacePartition;
    ObjList: PPointerObjectList;
    PrepBuf: PPreparedSkinnedInstArray;
    Frustum: TRenderContextClippingInfo;
    SavedCulling: TOSWVisibilityCulling;
    PartIsIdentity: Boolean;
    IgnoreMaterials: Boolean;
    IsPrinting: Boolean;
    HasDynUniforms: Boolean;
    InstCustColIdx: Integer;
    HasDefaultCustColor: Boolean;
    DispatchHighlights: Boolean;
    DefaultCustColor: TVector;
    ProjScale: Single;
    TimeFactor: Single;
    AnimDetailMode: Integer;
    UnitLodMode: Integer;
    FastGraphicsMode: Integer;
    TotalVisibleSkinned: Integer;
    AutoSkinnedLod: Boolean;
    DecoupleActive: Boolean;
    DecoupleRenderTime: Double;
    DecoupleExtraAnimSec: Single;
    ProgressTimes: TProgressTimes;
    CamPos: TVector;
    WorkerHasMiss: array[0..FRAME_POOL_MAX_WORKERS] of Byte;
  end;

var
  gMatPoolPrepBuf: array of TPreparedSkinnedInst;
  gPendingBoneBakes: array of TPendingBoneBake;
  gPendingBoneBakeMats: array of Single;
  gPendingBakeHash: array[0..PENDING_BAKE_HASH_MASK] of TPendingBakeHashSlot;
  gPendingBakeHashGen: Cardinal = 0;
  gPreparedStaticInsts: array of TPreparedStaticInst;

procedure ParallelBoneBakeWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PParallelBoneBakeCtx;
  Bakes: PPendingBoneBakeArray;
  BakeMats: PSingleFlatArray;
  Item: PPendingBoneBake;
  I: Integer;
begin
  Ctx := PParallelBoneBakeCtx(Context);
  Bakes := Ctx^.Bakes;
  BakeMats := Ctx^.BakeMats;
  for I := StartIdx to EndIdx - 1 do
  begin
    Item := @Bakes^[I];
    Item^.Ok := ComputeSkinnedPoseMatricesThreadSafe(
      Item^.Skinned, Item^.Frame, Item^.Following, Item^.QuantStep,
      @BakeMats^[Item^.MatOffset], Item^.BoneCount);
  end;
end;

procedure MeshPoolStaticPrepWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMeshPoolStaticPrepCtx;
  PartSelf: TXSpacePartition;
  ObjList: PPointerObjectList;
  PrepBuf: PPreparedStaticInstArray;
  Slot: PPreparedStaticInst;
  Planes: TFrustum;
  PartIsIdentity, IgnoreMaterials, UseCustomShader: Boolean;
  Child: TXSpaceChild;
  Obj: TXGameObject;
  Proxy: TXLODProxyActor;
  Master, CacheMaster: TXLODActor;
  Col: TXLODActorCollection;
  CurItem, CacheCurItem: TXLODActorItem;
  Meshes: TMeshObjectList;
  Mesh, CacheMesh, CacheGpuMesh: TMeshObject;
  Group: TFaceGroup;
  IdxGroup: TFGVertexIndexList;
  MatPtr: PMatrix;
  PosPtr: PVector4f;
  FinalMat: TMatrix;
  Dist2: Single;
  Idx, ProxyFLOD, LODIdx, CacheFLOD, CacheLODIdx, IdxCount: Integer;
  TriCount, CacheTriCount, MorphCnt, CacheMorphCnt: Integer;
  Frame, First, Last, ScaleF, MeshFrame, CacheGpuFrame: Integer;
  WantVertColors, CacheWantColors, CacheMeshValid, CacheGpuColors, CacheGpuHit: Boolean;
begin
  Ctx := PMeshPoolStaticPrepCtx(Context);
  PartSelf := Ctx^.Partition;
  ObjList := Ctx^.ObjList;
  PrepBuf := Ctx^.PrepBuf;
  Planes := Ctx^.Planes;
  PartIsIdentity := Ctx^.PartIsIdentity;
  IgnoreMaterials := Ctx^.IgnoreMaterials;
  UseCustomShader := Ctx^.UseCustomShader;

  CacheMaster := nil;
  CacheFLOD := -1;
  CacheLODIdx := -1;
  CacheCurItem := nil;
  CacheMesh := nil;
  CacheTriCount := 0;
  CacheMorphCnt := 0;
  CacheWantColors := False;
  CacheMeshValid := False;

  CacheGpuMesh := nil;
  CacheGpuFrame := -1;
  CacheGpuColors := False;
  CacheGpuHit := False;

  for Idx := StartIdx to EndIdx - 1 do
  begin
    Slot := @PrepBuf^[Idx];
    Slot^.Status := psFallback;

    Child := TXSpaceChild(ObjList^[Idx]);
    if (Child = nil) or (Child.FSceneObject = nil) then
      Continue;

    if (not (ocAbsoluteMatrix in Child.FSceneObject.FChanges)) and
       (Child.FSceneObject.FAbsoluteMatrix <> nil) then
    begin
      MatPtr := Child.FSceneObject.FAbsoluteMatrix;
      PosPtr := PVector4f(@MatPtr^[3]);
    end
    else if PartIsIdentity and (Child.FSceneObject.FParent = PartSelf) and
            (not (osIdentityMatrix in Child.FSceneObject.ObjectStyle)) and
            (Child.FSceneObject.FMatrix <> nil) then
    begin
      if ocTransformation in Child.FSceneObject.FChanges then
        Child.FSceneObject.RebuildMatrix;
      MatPtr := Child.FSceneObject.FMatrix;
      PosPtr := PVector4f(@MatPtr^[3]);
    end
    else
      Continue;

    if not (Child.FCachedInsideFrustum or IsPointClipped(PosPtr^, Planes)) then
    begin
      Slot^.Status := psSkipped;
      Continue;
    end;

    if not Child.FIsGameObject then
      Continue;

    Obj := TXGameObject(Child.FSceneObject);
    if (not Obj.FActive) or (not CanInstanceObjEffects(Obj)) then
      Continue;
    Proxy := Obj.FActor;
    if Proxy = nil then
      Continue;

    Dist2 := Child.FViewDistance;
    Master := Proxy.FMasterObject;
    if (Obj.GetCount > 1) and (Master <> nil) and
       (Dist2 < Master.MeshChildPoolMaxDist2) and
       (Master.MeshChildPooled <> poNone) then
      Continue;

    if not Proxy.FVisible then
    begin
      Slot^.Status := psSkipped;
      Continue;
    end;
    if Master = nil then
      Continue;

    if ((Proxy.FAnimationMode <> aamNone) and (Proxy.AnimationStartFrame <> Proxy.AnimationEndFrame)) or
       (Proxy.FTransitionFrame <> -1) or (Proxy.FLastFrame <> -1) then
      Continue;

    if IgnoreMaterials then
    begin
      if (Master.Tag = 100) or ((Master.Tag = 300) and (Dist2 > Master.FTagFloat)) then
      begin
        if Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime then
          Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;
        Slot^.Status := psSkipped;
        Continue;
      end;
    end;

    if Master.NormalsOrientation <> mnoDefault then
      Continue;
    if (not UseCustomShader) and Master.GotColors then
      Continue;

    ProxyFLOD := Proxy.FLOD;
    if (Master.Actors = nil) or (ProxyFLOD < 0) or (ProxyFLOD >= Master.Actors.Count) then
      Continue;
    Col := TXLODActorCollection(Master.Actors.List^[ProxyFLOD]);
    if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then
      Continue;

    if IgnoreMaterials then
      LODIdx := Col.GetLODIndexMeshPoolByDistance(Master.MeshPoolMinDist2)
    else
      LODIdx := Col.GetLODIndexMeshPoolByDistance(Dist2);
    if (LODIdx < 0) or (LODIdx >= Col.Items.Count) then
      Continue;

    if (Master = CacheMaster) and (ProxyFLOD = CacheFLOD) and (LODIdx = CacheLODIdx) then
    begin
      if not CacheMeshValid then
        Continue;
      CurItem := CacheCurItem;
      Mesh := CacheMesh;
      TriCount := CacheTriCount;
      MorphCnt := CacheMorphCnt;
      WantVertColors := CacheWantColors;
    end
    else
    begin
      CacheMaster := Master;
      CacheFLOD := ProxyFLOD;
      CacheLODIdx := LODIdx;
      CacheMeshValid := False;

      CurItem := TXLODActorItem(Col.Items.List^[LODIdx]);
      if (CurItem = nil) or (CurItem.MeshData = nil) then
        Continue;
      Meshes := CurItem.MeshData.MeshObjects;
      if (Meshes = nil) or (Meshes.Count <> 1) or (Meshes.MeshMode = 2) then
        Continue;
      Mesh := TMeshObject(Meshes.List^[0]);
      if (Mesh = nil) or (not Mesh.Visible) or (Mesh.Mode <> momFaceGroups) or
         (Mesh.Vertices.Count <= 0) or (Mesh.FaceGroups = nil) or
         (Mesh.FaceGroups.Count <> 1) then
        Continue;
      if (Mesh.LightMapTexCoords.Count > 0) or (Mesh.FTexCoordsEx.Count > 0) then
        Continue;
      Group := TFaceGroup(Mesh.FaceGroups.List^[0]);
      if not (Group is TFGVertexIndexList) then
        Continue;
      IdxGroup := TFGVertexIndexList(Group);
      if IdxGroup.Mode <> fgmmTriangles then
        Continue;
      IdxCount := IdxGroup.VertexIndices.Count;
      if (IdxCount < 3) or ((IdxCount mod 3) <> 0) then
        Continue;

      TriCount := Group.TriangleCount;
      WantVertColors := (not IgnoreMaterials) and Master.GotColors and
        (Mesh.Colors <> nil) and (Mesh.Colors.Count = Mesh.Vertices.Count) and
        (Mesh.Colors.Count > 0);
      if Mesh is TMorphableMeshObject then
        MorphCnt := TMorphableMeshObject(Mesh).MorphTargets.Count
      else
        MorphCnt := 0;

      CacheCurItem := CurItem;
      CacheMesh := Mesh;
      CacheTriCount := TriCount;
      CacheMorphCnt := MorphCnt;
      CacheWantColors := WantVertColors;
      CacheMeshValid := True;
    end;

    Frame := Proxy.FCurrentFrame;
    if (Frame > Proxy.AnimationEndFrame) or (Frame < Proxy.AnimationStartFrame) then
      Frame := Proxy.AnimationStartFrame;
    ScaleF := CurItem.FScaleFrames;
    if ScaleF <= 1 then
    begin
      if Master.FActorType <> aarNone then
      begin
        First := Proxy.AnimationStartFrame;
        Last := Proxy.AnimationEndFrame;
        if Frame > Last then Frame := Last
        else if Frame < First then Frame := First;
      end;
    end
    else
    begin
      Frame := Frame div ScaleF;
      if Master.FActorType <> aarNone then
      begin
        First := (Proxy.AnimationStartFrame + (ScaleF - 1)) div ScaleF;
        Last := (Proxy.AnimationEndFrame - (ScaleF - 1)) div ScaleF;
        if Frame > Last then Frame := Last
        else if Frame < First then Frame := First;
      end;
    end;

    if Master.FActorType = aarTransform then
    begin
      if (Master.FRootFrame = nil) or (Master.FRootFrame.FLocalMatrixList = nil) or
         (Frame < 0) or (Frame >= Master.FRootFrame.SkeletonCount) then
        Continue;
      FinalMat := MatrixMultiply(Master.FRootFrame.FLocalMatrixList^[Frame], MatPtr^);
      MeshFrame := 0;
    end
    else
    begin
      FinalMat := MatPtr^;
      if (MorphCnt > 1) and (Frame > 0) and (Frame < MorphCnt) then
        MeshFrame := Frame
      else
        MeshFrame := 0;
    end;

    if (Mesh = CacheGpuMesh) and (MeshFrame = CacheGpuFrame) and
       (WantVertColors = CacheGpuColors) then
    begin
      if not CacheGpuHit then
        Continue;
    end
    else
    begin
      CacheGpuMesh := Mesh;
      CacheGpuFrame := MeshFrame;
      CacheGpuColors := WantVertColors;
      CacheGpuHit := GpuInstancerHasCachedMeshExFast(Mesh, 0, MeshFrame, WantVertColors);
      if not CacheGpuHit then
        Continue;
    end;

    if Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime then
      Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;
    Proxy.FPreviousLOD := LODIdx;

    Slot^.FinalMat := FinalMat;
    Slot^.CustColor := XYZWHmgVector;
    Slot^.Mesh := Mesh;
    Slot^.MeshFrame := MeshFrame;
    Slot^.TriCount := TriCount;
    Slot^.WantVertColors := WantVertColors;
    Slot^.HasCustColor := False;
    Slot^.Status := psReady;
  end;
end;

procedure MatPoolSkinnedPrepWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMatPoolSkinnedPrepCtx;
  PartSelf: TXSpacePartition;
  ObjList: PPointerObjectList;
  PrepBuf: PPreparedSkinnedInstArray;
  Slot: PPreparedSkinnedInst;
  Child: TXSpaceChild;
  Obj: TXGameObject;
  Effs: TOSWObjectEffects;
  ObjDyn, CacheDyn: TXDynamicUniforms;
  Proxy: TXLODProxyActor;
  Master, CacheColMaster, CacheMeshMaster: TXLODActor;
  Col, CacheCol: TXLODActorCollection;
  LODList, CacheLODList: PPointerObjectList;
  Item0, AnimItem, CurItem, CacheCurItem: TXLODActorItem;
  AnimMeshes, Meshes: TMeshObjectList;
  Skinned, CacheSkinned, CachePoseSkinned: TSkinnedMeshObject;
  DynItems: TPersistentObjectListAccess;
  DynU: TXDynamicUniform;
  ParentObj: TOSWBaseSceneObject;
  MatPtr: PMatrix;
  WorldPosPtr: PVector4f;
  Idx, ProxyFLOD, CacheColFLOD, CacheLODMax, CacheMeshFLOD, CacheMeshLODIdx, LODIdx, K: Integer;
  BoneCount, CacheBoneCount, InstCustColIdx, IntervalVal, FrameCnt, CacheFrameCnt, Steps, Span: Integer;
  RawNextFrame, RenderCurFrame, LodLevel, Frame, Following, QuantStep, First, Last: Integer;
  CachePoseFrame, CachePoseFollowing, CachePoseQuant, CachePoseRow, PoseRow: Integer;
  AnimDetailMode, UnitLodMode, FastGraphicsMode, TotalVisibleSkinned: Integer;
  Dist2, BoundsDiag, CacheBoundsDiag, SX, SY, SZ, Scale2, Radius, NewDelta, Remainder, RenderFrameDelta, ProjScale, TimeFactorMs: Single;
  DecoupleExtraAnimSec: Single;
  DecoupleRenderTime: Double;
  D, CustColor, DefaultCustColor, CacheDynCust: TVector;
  SavedCulling: TOSWVisibilityCulling;
  PartIsIdentity, IgnoreMaterials, IsPrinting, HasDynUniforms, HasDefaultCustColor, DispatchHighlights, AutoSkinnedLod, DecoupleActive: Boolean;
  RenderSelf, HasCustColor, HasChildren, HasEffects, NeedAnim, DoFastStep, PoseValid, UseBillboard, IsIdle: Boolean;
  CacheColValid, CacheMeshValid, CacheDynValid, CacheDynHasCust, LocalHasMiss: Boolean;
  PostFlags: Byte;
begin
  Ctx := PMatPoolSkinnedPrepCtx(Context);
  PartSelf := Ctx^.Partition;
  ObjList := Ctx^.ObjList;
  PrepBuf := Ctx^.PrepBuf;
  SavedCulling := Ctx^.SavedCulling;
  PartIsIdentity := Ctx^.PartIsIdentity;
  IgnoreMaterials := Ctx^.IgnoreMaterials;
  IsPrinting := Ctx^.IsPrinting;
  HasDynUniforms := Ctx^.HasDynUniforms;
  InstCustColIdx := Ctx^.InstCustColIdx;
  HasDefaultCustColor := Ctx^.HasDefaultCustColor;
  DispatchHighlights := Ctx^.DispatchHighlights;
  DefaultCustColor := Ctx^.DefaultCustColor;
  ProjScale := Ctx^.ProjScale;
  TimeFactorMs := Ctx^.TimeFactor * 1000.0;
  AnimDetailMode := Ctx^.AnimDetailMode;
  UnitLodMode := Ctx^.UnitLodMode;
  FastGraphicsMode := Ctx^.FastGraphicsMode;
  TotalVisibleSkinned := Ctx^.TotalVisibleSkinned;
  AutoSkinnedLod := Ctx^.AutoSkinnedLod;
  DecoupleActive := Ctx^.DecoupleActive;
  DecoupleRenderTime := Ctx^.DecoupleRenderTime;
  DecoupleExtraAnimSec := Ctx^.DecoupleExtraAnimSec;

  CacheColMaster := nil;
  CacheColFLOD := -1;
  CacheColValid := False;
  CacheCol := nil;
  CacheLODList := nil;
  CacheLODMax := -1;

  CacheMeshMaster := nil;
  CacheMeshFLOD := -1;
  CacheMeshLODIdx := -1;
  CacheMeshValid := False;
  CacheCurItem := nil;
  CacheSkinned := nil;
  CacheBoneCount := 0;
  CacheBoundsDiag := 0.0;
  CacheFrameCnt := -1;

  CacheDyn := nil;
  CacheDynValid := False;
  CacheDynHasCust := False;
  CacheDynCust := XYZWHmgVector;

  CachePoseSkinned := nil;
  CachePoseFrame := -1;
  CachePoseFollowing := -1;
  CachePoseQuant := -1;
  CachePoseRow := -1;
  LocalHasMiss := False;

  for Idx := StartIdx to EndIdx - 1 do
  begin
    Slot := @PrepBuf^[Idx];
    Slot^.Status := psFallback;
    Slot^.PostFlags := 0;

    Child := TXSpaceChild(ObjList^[Idx]);
    if (Child = nil) or (Child.FSceneObject = nil) or (not Child.FIsGameObject) then
      Continue;

    Obj := TXGameObject(Child.FSceneObject);
    if (not Obj.FActive) or Obj.FShowAxes then
      Continue;
    if (Obj.ObjectStyle * [osIgnoreDepthBuffer, osDoesTemperWithColorsOrFaceWinding]) <> [] then
      Continue;

    Effs := Obj.FEffects;
    if (Effs = nil) or (Effs.FCount = 0) then
      HasEffects := False
    else
    begin
      if not CanInstanceObjEffects(Obj) then
        Continue;
      HasEffects := DispatchHighlights;
    end;

    Proxy := Obj.FActor;

    { Visibility culling (pure read-only; falls back if bounds/matrix need lazy init) }
    if (SavedCulling = vcNone) or Child.FCachedInsideFrustum then
      RenderSelf := True
    else if SavedCulling = vcObjectBased then
    begin
      if osNoVisibilityCulling in Obj.ObjectStyle then
        RenderSelf := True
      else
      begin
        if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
          WorldPosPtr := PVector4f(@Obj.FAbsoluteMatrix^[3])
        else if PartIsIdentity and (Obj.FParent = PartSelf) and
                (not (osIdentityMatrix in Obj.ObjectStyle)) then
        begin
          if ocTransformation in Obj.FChanges then
            WorldPosPtr := PVector4f(@Obj.FPosition.FCoords)
          else if Obj.FMatrix <> nil then
            WorldPosPtr := PVector4f(@Obj.FMatrix^[3])
          else
            Continue;
        end
        else
          Continue;
        if (Proxy = nil) or (Proxy.FMasterObject = nil) then
          Continue;
        Master := Proxy.FMasterObject;
        if (Master.Actors = nil) or (Proxy.FLOD < 0) or (Proxy.FLOD >= Master.Actors.Count) then
          Continue;
        Col := TXLODActorCollection(Master.Actors.List^[Proxy.FLOD]);
        if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then
          Continue;
        Item0 := TXLODActorItem(Col.Items.List^[0]);
        if (Item0 = nil) or (not Item0.DimensionsValid) then
          Continue;
        D := Item0.Dimensions;
        SX := Obj.FScale.FCoords[0];
        SY := Obj.FScale.FCoords[1];
        SZ := Obj.FScale.FCoords[2];
        ParentObj := Obj.FParent;
        while (ParentObj <> nil) and (ParentObj.ClassType <> TOSWSceneRootObject) do
        begin
          SX := SX * ParentObj.FScale.FCoords[0];
          SY := SY * ParentObj.FScale.FCoords[1];
          SZ := SZ * ParentObj.FScale.FCoords[2];
          ParentObj := ParentObj.FParent;
        end;
        D[0] := D[0] * SX;
        D[1] := D[1] * SY;
        D[2] := D[2] * SZ;
        Radius := System.Sqrt(D[0] * D[0] + D[1] * D[1] + D[2] * D[2]);
        RenderSelf := IsVolumeClipped1(WorldPosPtr^, Radius, Ctx^.Frustum);
      end;
    end
    else
      Continue;

    if not RenderSelf then
    begin
      if (Obj.FChildren = nil) or (Obj.FChildren.Count <= 1) then
        Slot^.Status := psSkipped;
      Continue;
    end;

    Dist2 := Child.FViewDistance;
    HasChildren :=
      (Obj.FChildren <> nil) and (Obj.FChildren.Count > 1) and
      not ((Child.FRenderCallbacks <> nil) and
           ((Dist2 >= Child.FRenderCallbacks.ShaderLODs.ChildPoolMax2) or
            (Child.FRenderCallbacks.ShaderLODs.ChildPooled = poNone)));

    if (Proxy = nil) or (not Proxy.FVisible) then
    begin
      Slot^.Obj := Obj;
      if HasChildren then Slot^.PostFlags := PREP_FLAG_CHILDREN;
      Slot^.Status := psSkipped;
      Continue;
    end;

    Master := Proxy.FMasterObject;
    if Master = nil then
      Continue;

    { Fall back cleanly during cross-animation blend transitions }
    if (Proxy.FTransitionFrame <> -1) or (Proxy.FLastFrame <> -1) then
      Continue;

    if IgnoreMaterials then
    begin
      if (Master.Tag = 100) or ((Master.Tag = 300) and (Dist2 > Master.FTagFloat)) then
      begin
        Slot^.Obj := Obj;
        if HasChildren then Slot^.PostFlags := PREP_FLAG_CHILDREN;
        Slot^.Status := psSkipped;
        Continue;
      end;
    end;
    if (Dist2 >= Master.FDistanceMax2) and (not IsPrinting) then
    begin
      Slot^.Obj := Obj;
      if HasChildren then Slot^.PostFlags := PREP_FLAG_CHILDREN;
      Slot^.Status := psSkipped;
      Continue;
    end;

    { 1-slot worker cache for (Master, FLOD) -> (Col, LODList, LODMax) }
    ProxyFLOD := Proxy.FLOD;
    if (Master = CacheColMaster) and (ProxyFLOD = CacheColFLOD) then
    begin
      if not CacheColValid then
        Continue;
      Col := CacheCol;
      LODList := CacheLODList;
      LODIdx := CacheLODMax;
    end
    else
    begin
      CacheColMaster := Master;
      CacheColFLOD := ProxyFLOD;
      CacheColValid := False;
      if (Master.NormalsOrientation <> mnoDefault) or Master.GotColors then
        Continue;
      if (Master.Actors = nil) or (ProxyFLOD < 0) or (ProxyFLOD >= Master.Actors.Count) then
        Continue;
      Col := TXLODActorCollection(Master.Actors.List^[ProxyFLOD]);
      if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then
        Continue;
      LODList := Col.Items.List;
      LODIdx := Col.Items.Count - 1;
      CacheCol := Col;
      CacheLODList := LODList;
      CacheLODMax := LODIdx;
      CacheColValid := True;
    end;

    if HasDynUniforms then
    begin
      ObjDyn := Obj.DynamicUniforms;
      if ObjDyn <> nil then
      begin
        if ObjDyn = CacheDyn then
        begin
          if not CacheDynValid then
            Continue;
          HasCustColor := CacheDynHasCust;
          CustColor := CacheDynCust;
        end
        else
        begin
          CacheDyn := ObjDyn;
          CacheDynValid := False;
          DynItems := TPersistentObjectListAccess(ObjDyn.FItems);
          if DynItems.FCount > 0 then
          begin
            if (DynItems.FCount <> 1) or (InstCustColIdx < 0) then
              Continue;
            DynU := TXDynamicUniform(DynItems.FList^[0]);
            if DynU.UniformIndex <> InstCustColIdx then
              Continue;
            HasCustColor := True;
            CustColor := DynU.Components[0];
          end
          else
          begin
            HasCustColor := HasDefaultCustColor;
            CustColor := DefaultCustColor;
          end;
          CacheDynHasCust := HasCustColor;
          CacheDynCust := CustColor;
          CacheDynValid := True;
        end;
      end
      else
      begin
        HasCustColor := HasDefaultCustColor;
        CustColor := DefaultCustColor;
      end;
    end
    else
    begin
      HasCustColor := False;
      CustColor := XYZWHmgVector;
    end;

    if LODIdx > 0 then
    begin
      for K := LODIdx downto 0 do
        if Dist2 >= TXLODActorItem(LODList^[K]).DistanceMin2 then
        begin
          LODIdx := K;
          Break;
        end;
    end;

    { 1-slot worker cache for (Master, FLOD, LODIdx) -> (CurItem, Skinned, BoneCount, BoundsDiag, FrameCnt) }
    if (Master = CacheMeshMaster) and (ProxyFLOD = CacheMeshFLOD) and (LODIdx = CacheMeshLODIdx) then
    begin
      if not CacheMeshValid then
        Continue;
      CurItem := CacheCurItem;
      Skinned := CacheSkinned;
      BoneCount := CacheBoneCount;
      BoundsDiag := CacheBoundsDiag;
      FrameCnt := CacheFrameCnt;
    end
    else
    begin
      CacheMeshMaster := Master;
      CacheMeshFLOD := ProxyFLOD;
      CacheMeshLODIdx := LODIdx;
      CacheMeshValid := False;

      AnimItem := TXLODActorItem(LODList^[LODIdx]);
      CurItem := AnimItem;
      if IgnoreMaterials then
        CurItem := Col.GetLowerLOD(LODIdx, 1);
      if (CurItem = nil) or (CurItem.MeshData = nil) then
        Continue;
      if not (CurItem.FrameInterpolation in [afpSkin, afpLSkin]) then
        Continue;

      Meshes := CurItem.MeshData.MeshObjects;
      if (Meshes = nil) or (Meshes.MeshMode <> 2) or (Meshes.Count <> 1) then
        Continue;
      if not (TObject(Meshes.List^[0]) is TSkinnedMeshObject) then
        Continue;

      Skinned := TSkinnedMeshObject(Meshes.List^[0]);
      if (Skinned.BoneFrames = nil) or (Skinned.FaceGroups = nil) or
         (Skinned.FaceGroups.Count <> 1) or (Skinned.VerticesBonesWeights = nil) or
         (Skinned.BonesPerVertex <= 0) then
        Continue;
      BoneCount := Skinned.BoneFrames.Count;
      if (BoneCount <= 0) or (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then
        Continue;
      if not (TObject(Skinned.FaceGroups.List^[0]) is TFGVertexNormalTexIndexList) then
        Continue;

      { Pure read-only GPU mesh cache lookup (cold meshes fall back to main thread on frame 1) }
      if not GpuInstancerFindSkinnedMeshFast(Skinned, 0, BoundsDiag) then
        Continue;

      if (AnimItem = nil) or (AnimItem.MeshData = nil) then
        FrameCnt := -1
      else
      begin
        case Master.FActorType of
          aarMorph:
            begin
              AnimMeshes := AnimItem.MeshData.MeshObjects;
              if (AnimMeshes = nil) or (AnimMeshes.FCachedMorphTargetCount < 0) then
                FrameCnt := -1
              else
                FrameCnt := AnimMeshes.FCachedMorphTargetCount * AnimItem.FScaleFrames;
            end;
          aarTransform:
            begin
              if Master.FRootFrame <> nil then
                FrameCnt := Master.FRootFrame.SkeletonCount
              else
                FrameCnt := 0;
            end;
        else
          FrameCnt := 0;
        end;
      end;

      CacheCurItem := CurItem;
      CacheSkinned := Skinned;
      CacheBoneCount := BoneCount;
      CacheBoundsDiag := BoundsDiag;
      CacheFrameCnt := FrameCnt;
      CacheMeshValid := True;
    end;

    MatPtr := Obj.FMatrix;
    if MatPtr = nil then
      Continue;
    if ocTransformation in Obj.FChanges then
    begin
      Obj.RebuildMatrix;
      MatPtr := Obj.FMatrix;
    end;
    if (MatPtr^[0, 3] <> 0.0) or (MatPtr^[1, 3] <> 0.0) or
       (MatPtr^[2, 3] <> 0.0) or (MatPtr^[3, 3] <> 1.0) then
      Continue;

    { Validate thread-safe fast animation step before mutating Proxy }
    NeedAnim := Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime;
    DoFastStep := False;
    IntervalVal := 0;
    if NeedAnim and (Proxy.FAnimationMode <> aamNone) and
       (Proxy.AnimationStartFrame <> Proxy.AnimationEndFrame) then
    begin
      if Proxy.FIntervalFactor = 1.0 then
        IntervalVal := Master.FOrignInterval
      else if Proxy.FIntervalFactor > EPSILON then
        IntervalVal := OSWGeometry.Round(Master.FOrignInterval / Proxy.FIntervalFactor)
      else
        IntervalVal := 0;
      if IntervalVal > 0 then
      begin
        if (Proxy.FAnimationMode <> aamLoop) or
           Assigned(Proxy.FOnFrameChanged) or
           Assigned(Proxy.FOnEndFrameReached) or
           Assigned(Proxy.FOnStartFrameReached) or
           (Proxy.AnimationStartFrame < 0) or
           (Proxy.AnimationStartFrame >= Proxy.AnimationEndFrame) or
           (FrameCnt < 0) then
          Continue;

        if FrameCnt > 1 then
        begin
          if Proxy.AnimationEndFrame >= FrameCnt then
            Continue;
          DoFastStep := True;
        end;
      end;
    end;

    { Apply per-unit animation state updates (strictly isolated to this Proxy) }
    Proxy.FPreviousLOD := LODIdx;
    if (Proxy.FCurrentFrame > Proxy.AnimationEndFrame) or
       (Proxy.FCurrentFrame < Proxy.AnimationStartFrame) then
      Proxy.FCurrentFrame := Proxy.AnimationStartFrame;
    if NeedAnim then
    begin
      Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;
      if DoFastStep then
      begin
        NewDelta := Proxy.FFrameDelta + Proxy.FProgressTimes.DeltaTime * TimeFactorMs / IntervalVal;
        if NewDelta > 1 then
        begin
          Remainder := OSWGeometry.Frac(NewDelta);
          Steps := OSWGeometry.Trunc(NewDelta);
          Span := Proxy.AnimationEndFrame - Proxy.AnimationStartFrame + 1;
          Proxy.FCurrentFrame := Proxy.AnimationStartFrame +
            ((Proxy.FCurrentFrame - Proxy.AnimationStartFrame + Steps) mod Span);
          Proxy.FFrameDelta := Remainder;
        end
        else
          Proxy.FFrameDelta := NewDelta;
      end;
    end;

    ComputeVisualDecoupleAnimFrame(
      Proxy, Master, nil, DecoupleExtraAnimSec, TimeFactorMs,
      RenderCurFrame, RawNextFrame, RenderFrameDelta);
    ComputeSkinnedInstLodAndPoseKey(
      Skinned, CurItem, MatPtr^, Dist2, BoundsDiag, ProjScale,
      Proxy.AnimationStartFrame, Proxy.AnimationEndFrame,
      RenderCurFrame, RawNextFrame, RenderFrameDelta,
      IgnoreMaterials, IsPrinting,
      LodLevel, Frame, Following, QuantStep, PoseValid);
    if not PoseValid then
      Continue;

    ComputeScaledAnimRange(CurItem, Proxy.AnimationStartFrame, Proxy.AnimationEndFrame, First, Last);
    Scale2 := MatPtr^[0, 0] * MatPtr^[0, 0] +
              MatPtr^[0, 1] * MatPtr^[0, 1] +
              MatPtr^[0, 2] * MatPtr^[0, 2];
    IsIdle := IsGameObjectIdleStanding(Obj, Proxy);
    GpuInstancerAdjustSkinnedLodAndPose(
      AnimDetailMode, UnitLodMode, FastGraphicsMode, AutoSkinnedLod,
      IsPrinting, IgnoreMaterials, IsIdle,
      Dist2, BoundsDiag, Scale2, ProjScale,
      First, Last, Skinned.FrameCount, TotalVisibleSkinned,
      LodLevel, Frame, Following, QuantStep, UseBillboard);

    Slot^.ModelMat := MatPtr^;
    if DecoupleActive then
      ApplyVisualDecouplePosOffset(Obj, Slot^.ModelMat, DecoupleRenderTime);
    Slot^.CustColor := CustColor;
    Slot^.Master := Master;
    Slot^.Skinned := Skinned;
    Slot^.Obj := Obj;
    Slot^.BoneCount := BoneCount;
    Slot^.LodLevel := LodLevel;
    Slot^.Frame := Frame;
    Slot^.Following := Following;
    Slot^.QuantStep := QuantStep;
    if not UseBillboard then
    begin
      if (Skinned = CachePoseSkinned) and (Frame = CachePoseFrame) and
         (Following = CachePoseFollowing) and (QuantStep = CachePoseQuant) then
        PoseRow := CachePoseRow
      else
      begin
        PoseRow := GpuInstancerLookupBonePoseFast(Skinned, Frame, Following, QuantStep);
        CachePoseSkinned := Skinned;
        CachePoseFrame := Frame;
        CachePoseFollowing := Following;
        CachePoseQuant := QuantStep;
        CachePoseRow := PoseRow;
      end;
      Slot^.PoseRow := PoseRow;
      if PoseRow < 0 then
        LocalHasMiss := True;
    end
    else
      Slot^.PoseRow := -1;
    Slot^.BakeIdx := -1;
    Slot^.HasCustColor := HasCustColor;
    PostFlags := 0;
    if HasEffects then PostFlags := PostFlags or PREP_FLAG_EFFECTS;
    if HasChildren then PostFlags := PostFlags or PREP_FLAG_CHILDREN;
    Slot^.PostFlags := PostFlags;
    Slot^.UseBillboard := UseBillboard;
    Slot^.Status := psReady;
  end;
  if LocalHasMiss then
    Ctx^.WorkerHasMiss[WorkerIdx] := 1;
end;

procedure MatPoolChildSkinnedPrepWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PMatPoolSkinnedPrepCtx;
  PartSelf: TXSpacePartition;
  ObjList: PPointerObjectList;
  PrepBuf: PPreparedSkinnedInstArray;
  Slot: PPreparedSkinnedInst;
  Obj, ParentGameObj: TXGameObject;
  Effs: TOSWObjectEffects;
  ObjDyn, CacheDyn: TXDynamicUniforms;
  Proxy, ParentProxy: TXLODProxyActor;
  Master, IntervalOwnerMaster, CacheColMaster, CacheMeshMaster: TXLODActor;
  Col, CacheCol: TXLODActorCollection;
  LODList, CacheLODList: PPointerObjectList;
  AnimItem, CurItem, CacheCurItem: TXLODActorItem;
  AnimMeshes, Meshes: TMeshObjectList;
  Skinned, CacheSkinned, CachePoseSkinned: TSkinnedMeshObject;
  AnimProp: TXFrameAnimationProperty;
  DynItems: TPersistentObjectListAccess;
  DynU: TXDynamicUniform;
  WorkMat: TMatrix;
  Idx, ProxyFLOD, CacheColFLOD, CacheLODMax, CacheMeshFLOD, CacheMeshLODIdx, LODIdx, K: Integer;
  BoneCount, CacheBoneCount, InstCustColIdx, IntervalVal, FrameCnt, CacheFrameCnt, Steps, Span: Integer;
  RawNextFrame, RenderCurFrame, LodLevel, Frame, Following, QuantStep, First, Last: Integer;
  CachePoseFrame, CachePoseFollowing, CachePoseQuant, CachePoseRow, PoseRow: Integer;
  AnimDetailMode, UnitLodMode, FastGraphicsMode, TotalVisibleSkinned: Integer;
  CamX, CamY, CamZ, DX, DY, DZ, Dist2, BoundsDiag, CacheBoundsDiag, Scale2: Single;
  NewDelta, Remainder, RenderFrameDelta, ProjScale, TimeFactorMs: Single;
  DecoupleExtraAnimSec: Single;
  DecoupleRenderTime: Double;
  CustColor, DefaultCustColor, CacheDynCust: TVector;
  ProgressTimes: TProgressTimes;
  PartIsIdentity, IgnoreMaterials, IsPrinting, HasDynUniforms, HasDefaultCustColor, DispatchHighlights, AutoSkinnedLod, DecoupleActive: Boolean;
  HasCustColor, HasEffects, NeedAnim, DoFastStep, PoseValid, UseBillboard, IsIdle: Boolean;
  CacheColValid, CacheMeshValid, CacheDynValid, CacheDynHasCust, LocalHasMiss: Boolean;
begin
  Ctx := PMatPoolSkinnedPrepCtx(Context);
  PartSelf := Ctx^.Partition;
  ObjList := Ctx^.ObjList;
  PrepBuf := Ctx^.PrepBuf;
  PartIsIdentity := Ctx^.PartIsIdentity;
  IgnoreMaterials := Ctx^.IgnoreMaterials;
  IsPrinting := Ctx^.IsPrinting;
  HasDynUniforms := Ctx^.HasDynUniforms;
  InstCustColIdx := Ctx^.InstCustColIdx;
  HasDefaultCustColor := Ctx^.HasDefaultCustColor;
  DispatchHighlights := Ctx^.DispatchHighlights;
  DefaultCustColor := Ctx^.DefaultCustColor;
  ProjScale := Ctx^.ProjScale;
  TimeFactorMs := Ctx^.TimeFactor * 1000.0;
  AnimDetailMode := Ctx^.AnimDetailMode;
  UnitLodMode := Ctx^.UnitLodMode;
  FastGraphicsMode := Ctx^.FastGraphicsMode;
  TotalVisibleSkinned := Ctx^.TotalVisibleSkinned;
  AutoSkinnedLod := Ctx^.AutoSkinnedLod;
  DecoupleActive := Ctx^.DecoupleActive;
  DecoupleRenderTime := Ctx^.DecoupleRenderTime;
  DecoupleExtraAnimSec := Ctx^.DecoupleExtraAnimSec;
  ProgressTimes := Ctx^.ProgressTimes;
  CamX := Ctx^.CamPos[0];
  CamY := Ctx^.CamPos[1];
  CamZ := Ctx^.CamPos[2];

  CacheColMaster := nil;
  CacheColFLOD := -1;
  CacheColValid := False;
  CacheCol := nil;
  CacheLODList := nil;
  CacheLODMax := -1;

  CacheMeshMaster := nil;
  CacheMeshFLOD := -1;
  CacheMeshLODIdx := -1;
  CacheMeshValid := False;
  CacheCurItem := nil;
  CacheSkinned := nil;
  CacheBoneCount := 0;
  CacheBoundsDiag := 0.0;
  CacheFrameCnt := -1;

  CacheDyn := nil;
  CacheDynValid := False;
  CacheDynHasCust := False;
  CacheDynCust := XYZWHmgVector;

  CachePoseSkinned := nil;
  CachePoseFrame := -1;
  CachePoseFollowing := -1;
  CachePoseQuant := -1;
  CachePoseRow := -1;
  LocalHasMiss := False;

  for Idx := StartIdx to EndIdx - 1 do
  begin
    Slot := @PrepBuf^[Idx];
    Slot^.Status := psFallback;
    Slot^.PostFlags := 0;

    Obj := TXGameObject(ObjList^[Idx]);
    if Obj = nil then
      Continue;
    Proxy := Obj.FActor;
    if Proxy = nil then
      Continue;

    Effs := Obj.FEffects;
    if (Effs = nil) or (Effs.FCount = 0) then
      HasEffects := False
    else
    begin
      if not CanInstanceObjEffects(Obj) then
        Continue;
      HasEffects := DispatchHighlights;
    end;

    { Inactive child meshes (riders, weapons, flags) sync animation from parent }
    IntervalOwnerMaster := nil;
    if not Obj.FActive then
    begin
      if not Obj.HasNoActiveBehavioursOrEffects then
        Continue;
      if Obj.FObjectData <> nil then
      begin
        AnimProp := Obj.FObjectData.FrameAnimationProperty;
        if Obj.FObjectData.GetPropertyEnabled(AnimProp) then
        begin
          if (AnimProp.FMode = fasoInherited) or (AnimProp.FMode = fasoFrame) then
          begin
            if (Obj.FParent <> nil) and (Obj.FParent is TXGameObject) then
            begin
              ParentGameObj := TXGameObject(Obj.FParent);
              ParentProxy := ParentGameObj.FActor;
              if ParentProxy = nil then
                Continue;
              Proxy.DoSynchronize(ParentProxy);
              IntervalOwnerMaster := ParentProxy.FMasterObject;
            end
            else
              Continue;
          end
          else
            Continue;
        end;
      end;
      if ProgressTimes.NewTime > Obj.FLastStateTime then
        Obj.FLastStateTime := ProgressTimes.NewTime;
    end;

    { Thread-safe world matrix without mutating parent cached AbsoluteMatrix }
    if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
      WorkMat := Obj.FAbsoluteMatrix^
    else if PartIsIdentity and (Obj.FParent <> nil) and (Obj.FParent.FParent = PartSelf) and
            (not (osIdentityMatrix in Obj.FParent.ObjectStyle)) and
            (not (ocTransformation in Obj.FParent.FChanges)) and
            (Obj.FParent.FMatrix <> nil) then
    begin
      if osIdentityMatrix in Obj.ObjectStyle then
        WorkMat := Obj.FParent.FMatrix^
      else if Obj.FMatrix <> nil then
      begin
        if ocTransformation in Obj.FChanges then
          Obj.RebuildMatrix;
        MatrixMultiply(Obj.FMatrix^, Obj.FParent.FMatrix^, WorkMat);
      end
      else
        Continue;
    end
    else
      Continue;

    if (WorkMat[0, 3] <> 0.0) or (WorkMat[1, 3] <> 0.0) or
       (WorkMat[2, 3] <> 0.0) or (WorkMat[3, 3] <> 1.0) then
      Continue;

    if not Proxy.FVisible then
    begin
      Slot^.Status := psSkipped;
      Continue;
    end;

    Master := Proxy.FMasterObject;
    if Master = nil then
      Continue;

    if (Proxy.FTransitionFrame <> -1) or (Proxy.FLastFrame <> -1) then
      Continue;

    DX := CamX - WorkMat[3, 0];
    DY := CamY - WorkMat[3, 1];
    DZ := CamZ - WorkMat[3, 2];
    Dist2 := DX * DX + DY * DY + DZ * DZ;

    if IgnoreMaterials then
    begin
      if (Master.Tag = 100) or ((Master.Tag = 300) and (Dist2 > Master.FTagFloat)) then
      begin
        Slot^.Status := psSkipped;
        Continue;
      end;
    end;
    if (Dist2 >= Master.FDistanceMax2) and (not IsPrinting) then
    begin
      Slot^.Status := psSkipped;
      Continue;
    end;

    ProxyFLOD := Proxy.FLOD;
    if (Master = CacheColMaster) and (ProxyFLOD = CacheColFLOD) then
    begin
      if not CacheColValid then
        Continue;
      Col := CacheCol;
      LODList := CacheLODList;
      LODIdx := CacheLODMax;
    end
    else
    begin
      CacheColMaster := Master;
      CacheColFLOD := ProxyFLOD;
      CacheColValid := False;
      if (Master.NormalsOrientation <> mnoDefault) or Master.GotColors then
        Continue;
      if (Master.Actors = nil) or (ProxyFLOD < 0) or (ProxyFLOD >= Master.Actors.Count) then
        Continue;
      Col := TXLODActorCollection(Master.Actors.List^[ProxyFLOD]);
      if (Col = nil) or (Col.Items = nil) or (Col.Items.Count <= 0) then
        Continue;
      LODList := Col.Items.List;
      LODIdx := Col.Items.Count - 1;
      CacheCol := Col;
      CacheLODList := LODList;
      CacheLODMax := LODIdx;
      CacheColValid := True;
    end;

    if HasDynUniforms then
    begin
      ObjDyn := Obj.DynamicUniforms;
      if ObjDyn <> nil then
      begin
        if ObjDyn = CacheDyn then
        begin
          if not CacheDynValid then
            Continue;
          HasCustColor := CacheDynHasCust;
          CustColor := CacheDynCust;
        end
        else
        begin
          CacheDyn := ObjDyn;
          CacheDynValid := False;
          DynItems := TPersistentObjectListAccess(ObjDyn.FItems);
          if DynItems.FCount > 0 then
          begin
            if (DynItems.FCount <> 1) or (InstCustColIdx < 0) then
              Continue;
            DynU := TXDynamicUniform(DynItems.FList^[0]);
            if DynU.UniformIndex <> InstCustColIdx then
              Continue;
            HasCustColor := True;
            CustColor := DynU.Components[0];
          end
          else
          begin
            HasCustColor := HasDefaultCustColor;
            CustColor := DefaultCustColor;
          end;
          CacheDynHasCust := HasCustColor;
          CacheDynCust := CustColor;
          CacheDynValid := True;
        end;
      end
      else
      begin
        HasCustColor := HasDefaultCustColor;
        CustColor := DefaultCustColor;
      end;
    end
    else
    begin
      HasCustColor := False;
      CustColor := XYZWHmgVector;
    end;

    if LODIdx > 0 then
    begin
      for K := LODIdx downto 0 do
        if Dist2 >= TXLODActorItem(LODList^[K]).DistanceMin2 then
        begin
          LODIdx := K;
          Break;
        end;
    end;

    if (Master = CacheMeshMaster) and (ProxyFLOD = CacheMeshFLOD) and (LODIdx = CacheMeshLODIdx) then
    begin
      if not CacheMeshValid then
        Continue;
      CurItem := CacheCurItem;
      Skinned := CacheSkinned;
      BoneCount := CacheBoneCount;
      BoundsDiag := CacheBoundsDiag;
      FrameCnt := CacheFrameCnt;
    end
    else
    begin
      CacheMeshMaster := Master;
      CacheMeshFLOD := ProxyFLOD;
      CacheMeshLODIdx := LODIdx;
      CacheMeshValid := False;

      AnimItem := TXLODActorItem(LODList^[LODIdx]);
      CurItem := AnimItem;
      if IgnoreMaterials then
        CurItem := Col.GetLowerLOD(LODIdx, 1);
      if (CurItem = nil) or (CurItem.MeshData = nil) then
        Continue;
      if not (CurItem.FrameInterpolation in [afpSkin, afpLSkin]) then
        Continue;

      Meshes := CurItem.MeshData.MeshObjects;
      if (Meshes = nil) or (Meshes.MeshMode <> 2) or (Meshes.Count <> 1) then
        Continue;
      if not (TObject(Meshes.List^[0]) is TSkinnedMeshObject) then
        Continue;

      Skinned := TSkinnedMeshObject(Meshes.List^[0]);
      if (Skinned.BoneFrames = nil) or (Skinned.FaceGroups = nil) or
         (Skinned.FaceGroups.Count <> 1) or (Skinned.VerticesBonesWeights = nil) or
         (Skinned.BonesPerVertex <= 0) then
        Continue;
      BoneCount := Skinned.BoneFrames.Count;
      if (BoneCount <= 0) or (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then
        Continue;
      if not (TObject(Skinned.FaceGroups.List^[0]) is TFGVertexNormalTexIndexList) then
        Continue;

      if not GpuInstancerFindSkinnedMeshFast(Skinned, 0, BoundsDiag) then
        Continue;

      if (AnimItem = nil) or (AnimItem.MeshData = nil) then
        FrameCnt := -1
      else
      begin
        case Master.FActorType of
          aarMorph:
            begin
              AnimMeshes := AnimItem.MeshData.MeshObjects;
              if (AnimMeshes = nil) or (AnimMeshes.FCachedMorphTargetCount < 0) then
                FrameCnt := -1
              else
                FrameCnt := AnimMeshes.FCachedMorphTargetCount * AnimItem.FScaleFrames;
            end;
          aarTransform:
            begin
              if Master.FRootFrame <> nil then
                FrameCnt := Master.FRootFrame.SkeletonCount
              else
                FrameCnt := 0;
            end;
        else
          FrameCnt := 0;
        end;
      end;

      CacheCurItem := CurItem;
      CacheSkinned := Skinned;
      CacheBoneCount := BoneCount;
      CacheBoundsDiag := BoundsDiag;
      CacheFrameCnt := FrameCnt;
      CacheMeshValid := True;
    end;

    NeedAnim := Proxy.FProgressTimes.NewTime > Proxy.FLastProgressTime;
    DoFastStep := False;
    IntervalVal := 0;
    if NeedAnim and (Proxy.FAnimationMode <> aamNone) and
       (Proxy.AnimationStartFrame <> Proxy.AnimationEndFrame) then
    begin
      if Proxy.FIntervalFactor = 1.0 then
        IntervalVal := Master.FOrignInterval
      else if Proxy.FIntervalFactor > EPSILON then
        IntervalVal := OSWGeometry.Round(Master.FOrignInterval / Proxy.FIntervalFactor)
      else
        IntervalVal := 0;
      if IntervalVal > 0 then
      begin
        if (Proxy.FAnimationMode <> aamLoop) or
           Assigned(Proxy.FOnFrameChanged) or
           Assigned(Proxy.FOnEndFrameReached) or
           Assigned(Proxy.FOnStartFrameReached) or
           (Proxy.AnimationStartFrame < 0) or
           (Proxy.AnimationStartFrame >= Proxy.AnimationEndFrame) or
           (FrameCnt < 0) then
          Continue;

        if FrameCnt > 1 then
        begin
          if Proxy.AnimationEndFrame >= FrameCnt then
            Continue;
          DoFastStep := True;
        end;
      end;
    end;

    Proxy.FPreviousLOD := LODIdx;
    if (Proxy.FCurrentFrame > Proxy.AnimationEndFrame) or
       (Proxy.FCurrentFrame < Proxy.AnimationStartFrame) then
      Proxy.FCurrentFrame := Proxy.AnimationStartFrame;
    if NeedAnim then
    begin
      Proxy.FLastProgressTime := Proxy.FProgressTimes.NewTime;
      if DoFastStep then
      begin
        NewDelta := Proxy.FFrameDelta + Proxy.FProgressTimes.DeltaTime * TimeFactorMs / IntervalVal;
        if NewDelta > 1 then
        begin
          Remainder := OSWGeometry.Frac(NewDelta);
          Steps := OSWGeometry.Trunc(NewDelta);
          Span := Proxy.AnimationEndFrame - Proxy.AnimationStartFrame + 1;
          Proxy.FCurrentFrame := Proxy.AnimationStartFrame +
            ((Proxy.FCurrentFrame - Proxy.AnimationStartFrame + Steps) mod Span);
          Proxy.FFrameDelta := Remainder;
        end
        else
          Proxy.FFrameDelta := NewDelta;
      end;
    end;

    ComputeVisualDecoupleAnimFrame(
      Proxy, Master, IntervalOwnerMaster, DecoupleExtraAnimSec, TimeFactorMs,
      RenderCurFrame, RawNextFrame, RenderFrameDelta);
    ComputeSkinnedInstLodAndPoseKey(
      Skinned, CurItem, WorkMat, Dist2, BoundsDiag, ProjScale,
      Proxy.AnimationStartFrame, Proxy.AnimationEndFrame,
      RenderCurFrame, RawNextFrame, RenderFrameDelta,
      IgnoreMaterials, IsPrinting,
      LodLevel, Frame, Following, QuantStep, PoseValid);
    if not PoseValid then
      Continue;

    ComputeScaledAnimRange(CurItem, Proxy.AnimationStartFrame, Proxy.AnimationEndFrame, First, Last);
    Scale2 := WorkMat[0, 0] * WorkMat[0, 0] +
              WorkMat[0, 1] * WorkMat[0, 1] +
              WorkMat[0, 2] * WorkMat[0, 2];
    IsIdle := IsGameObjectIdleStanding(Obj, Proxy);
    GpuInstancerAdjustSkinnedLodAndPose(
      AnimDetailMode, UnitLodMode, FastGraphicsMode, AutoSkinnedLod,
      IsPrinting, IgnoreMaterials, IsIdle,
      Dist2, BoundsDiag, Scale2, ProjScale,
      First, Last, Skinned.FrameCount, TotalVisibleSkinned,
      LodLevel, Frame, Following, QuantStep, UseBillboard);

    if DecoupleActive then
      ApplyVisualDecouplePosOffset(Obj, WorkMat, DecoupleRenderTime);

    Slot^.ModelMat := WorkMat;
    Slot^.CustColor := CustColor;
    Slot^.Master := Master;
    Slot^.Skinned := Skinned;
    Slot^.Obj := Obj;
    Slot^.BoneCount := BoneCount;
    Slot^.LodLevel := LodLevel;
    Slot^.Frame := Frame;
    Slot^.Following := Following;
    Slot^.QuantStep := QuantStep;
    if not UseBillboard then
    begin
      if (Skinned = CachePoseSkinned) and (Frame = CachePoseFrame) and
         (Following = CachePoseFollowing) and (QuantStep = CachePoseQuant) then
        PoseRow := CachePoseRow
      else
      begin
        PoseRow := GpuInstancerLookupBonePoseFast(Skinned, Frame, Following, QuantStep);
        CachePoseSkinned := Skinned;
        CachePoseFrame := Frame;
        CachePoseFollowing := Following;
        CachePoseQuant := QuantStep;
        CachePoseRow := PoseRow;
      end;
      Slot^.PoseRow := PoseRow;
      if PoseRow < 0 then
        LocalHasMiss := True;
    end
    else
      Slot^.PoseRow := -1;
    Slot^.BakeIdx := -1;
    Slot^.HasCustColor := HasCustColor;
    if HasEffects then Slot^.PostFlags := PREP_FLAG_EFFECTS
    else Slot^.PostFlags := 0;
    Slot^.UseBillboard := UseBillboard;
    Slot^.Status := psReady;
  end;
  if LocalHasMiss then
    Ctx^.WorkerHasMiss[WorkerIdx] := 1;
end;

function TrySubmitSpaceChildSkinnedInstanced(
  var RCI: TRenderContextInfo;
  Child: TXSpaceChild;
  SavedCulling: TOSWVisibilityCulling;
  HasDynUniforms: Boolean;
  InstCustColIdx: Integer;
  HasDefaultCustColor: Boolean;
  const DefaultCustColor: TVector;
  ProjScale: Single;
  TimeFactor: Single;
  DispatchHighlights: Boolean;
  TexId: Cardinal;
  AlphaTest: Single;
  TotalVisibleSkinned: Integer): TInstSubmitResult;
var
  Obj: TXGameObject;
  Proxy: TXLODProxyActor;
  DynItems: TPersistentObjectListAccess;
  DynU: TXDynamicUniform;
  HasCustColor, RenderSelf: Boolean;
  CustColor: TVector;
  WorkMat: TMatrix;
begin
  Result := isrFallback;
  if Child.FSceneObject = nil then Exit;

  if Child.FIsGameObject then
  begin
    Obj := TXGameObject(Child.FSceneObject);
    if (not Obj.FActive) or Obj.FShowAxes or (not CanInstanceObjEffects(Obj)) then Exit;
    if (Obj.ObjectStyle * [osIgnoreDepthBuffer, osDoesTemperWithColorsOrFaceWinding]) <> [] then Exit;

    if (SavedCulling = vcNone) or Child.FCachedInsideFrustum then
      RenderSelf := True
    else if SavedCulling = vcObjectBased then
      RenderSelf := (osNoVisibilityCulling in Obj.ObjectStyle) or
        IsVolumeClipped1(Obj.AbsolutePositionAsAddress^, Obj.BoundingSphereRadius, RCI.Frustum)
    else
      Exit;

    if not RenderSelf then
    begin
      if (Obj.FChildren = nil) or (Obj.FChildren.Count <= 1) then
      begin
        Result := isrSkipped;
        Exit;
      end;
      Exit;
    end;

    if HasDynUniforms then
    begin
      if Obj.DynamicUniforms <> nil then
      begin
        DynItems := TPersistentObjectListAccess(Obj.DynamicUniforms.FItems);
        if DynItems.FCount > 0 then
        begin
          if (DynItems.FCount <> 1) or (InstCustColIdx < 0) then Exit;
          DynU := TXDynamicUniform(DynItems.FList^[0]);
          if DynU.UniformIndex <> InstCustColIdx then Exit;
          HasCustColor := True;
          CustColor := DynU.Components[0];
        end
        else
        begin
          HasCustColor := HasDefaultCustColor;
          CustColor := DefaultCustColor;
        end;
      end
      else
      begin
        HasCustColor := HasDefaultCustColor;
        CustColor := DefaultCustColor;
      end;
    end
    else
    begin
      HasCustColor := False;
      CustColor := XYZWHmgVector;
    end;

    if ocTransformation in Obj.FChanges then
      Obj.RebuildMatrix;
    WorkMat := Obj.FMatrix^;
    if gSimDecoupleActive and (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) then
      ApplyVisualDecouplePosOffset(Obj, WorkMat, gSimDecoupleRenderTime);
    Result := TrySubmitSkinnedProxyForInstancing(
      RCI, Obj.FActor, WorkMat, Child.FViewDistance,
      HasCustColor, CustColor, ProjScale, TimeFactor,
      TexId, AlphaTest, IsGameObjectIdleStanding(Obj, Obj.FActor), TotalVisibleSkinned);

    if (Result = isrSubmitted) and DispatchHighlights then
      DispatchInstancedHighlightEffects(Obj);

    if (Result <> isrFallback) and (Obj.FChildren <> nil) and (Obj.FChildren.Count > 1) and
       not ((Child.FRenderCallbacks <> nil) and
            ((Child.FViewDistance >= Child.FRenderCallbacks.ShaderLODs.ChildPoolMax2) or
             (Child.FRenderCallbacks.ShaderLODs.ChildPooled = poNone))) then
    begin
      if SavedCulling <> vcNone then
      begin
        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
        else RCI.VisibilityCulling := SavedCulling;
      end;
      Obj.RequestRenderChildren(RCI);
    end;
  end
  else if Child.FSceneObject.ClassType = TXLODProxyActor then
  begin
    if HasDynUniforms then Exit;
    Proxy := TXLODProxyActor(Child.FSceneObject);
    if (Proxy.FChildren <> nil) and (Proxy.FChildren.Count > 0) then Exit;
    if (SavedCulling <> vcNone) and (not Child.FCachedInsideFrustum) then Exit;
    if ocTransformation in Proxy.FChanges then
      Proxy.RebuildMatrix;
    Result := TrySubmitSkinnedProxyForInstancing(
      RCI, Proxy, Proxy.FMatrix^, Child.FViewDistance,
      False, XYZWHmgVector, ProjScale, TimeFactor,
      TexId, AlphaTest, False, TotalVisibleSkinned);
  end;
end;

procedure RecordSubmittedChildAnimAudit(Child: TXSpaceChild);
var
  Obj: TXGameObject;
  Proxy: TXLODProxyActor;
  MoveMode, PoseRow, LodLevel: Integer;
  KeyFrame, KeyFollowing, KeyQuant, BoneCnt: Integer;
  Bone0Hash: Cardinal;
  Tx, Ty, Tz: Single;
  PosX, PosZ: Single;
begin
  if (Child = nil) or (Child.FSceneObject = nil) then Exit;
  PoseRow := GpuInstancerGetLastSubmittedPoseRow;
  LodLevel := GpuInstancerGetLastSubmittedSkinnedLod;
  KeyFrame := 0;
  KeyFollowing := 0;
  KeyQuant := 0;
  GpuInstancerInspectBonePoseRow(PoseRow, KeyFrame, KeyFollowing, KeyQuant,
    BoneCnt, Bone0Hash, Tx, Ty, Tz);
  if Child.FIsGameObject then
  begin
    Obj := TXGameObject(Child.FSceneObject);
    Proxy := Obj.FActor;
    if Proxy = nil then Exit;
    if Obj.FMoveData <> nil then
      MoveMode := Ord(Obj.FMoveData.FMode)
    else
      MoveMode := 0;
    if Obj.FMatrix <> nil then
    begin
      PosX := Obj.FMatrix^[3, 0];
      PosZ := Obj.FMatrix^[3, 2];
    end
    else
    begin
      PosX := 0.0;
      PosZ := 0.0;
    end;
    ScriptPerfRecordSkinnedAnimSample(
      Obj.FUniqueID,
      Proxy.AnimationStartFrame,
      Proxy.AnimationEndFrame,
      Proxy.FCurrentFrame,
      Ord(Proxy.FAnimationMode),
      Obj.FStatesTagDirect,
      MoveMode,
      LodLevel,
      KeyFrame,
      KeyFollowing,
      KeyQuant,
      PoseRow,
      PoseRow * 1.0,
      PosX,
      PosZ);
  end
  else if Child.FSceneObject.ClassType = TXLODProxyActor then
  begin
    Proxy := TXLODProxyActor(Child.FSceneObject);
    if Proxy.FMatrix <> nil then
    begin
      PosX := Proxy.FMatrix^[3, 0];
      PosZ := Proxy.FMatrix^[3, 2];
    end
    else
    begin
      PosX := 0.0;
      PosZ := 0.0;
    end;
    ScriptPerfRecordSkinnedAnimSample(
      -1,
      Proxy.AnimationStartFrame,
      Proxy.AnimationEndFrame,
      Proxy.FCurrentFrame,
      Ord(Proxy.FAnimationMode),
      0,
      0,
      LodLevel,
      KeyFrame,
      KeyFollowing,
      KeyQuant,
      PoseRow,
      PoseRow * 1.0,
      PosX,
      PosZ);
  end;
end;

function TrySubmitSpaceChildInstanced(
  var RCI: TRenderContextInfo;
  Child: TXSpaceChild;
  SavedCulling: TOSWVisibilityCulling;
  UseCustomShader: Boolean;
  HasDynUniforms: Boolean;
  ActiveCustomShader: TXCustomShader;
  InstCustColIdx: Integer;
  HasDefaultCustColor: Boolean;
  const DefaultCustColor: TVector;
  TexId: Cardinal;
  AlphaTest: Single;
  TwoSided: Boolean;
  DispatchHighlights: Boolean): TInstSubmitResult;
var
  Obj: TXGameObject;
  Proxy: TXLODProxyActor;
  DynItems: TPersistentObjectListAccess;
  DynU: TXDynamicUniform;
  HasCustColor, RenderSelf: Boolean;
  CustColor: TVector;
  WorkMat: TMatrix;
begin
  Result := isrFallback;
  if Child.FSceneObject = nil then Exit;

  if Child.FIsGameObject then
  begin
    Obj := TXGameObject(Child.FSceneObject);
    if (not Obj.FActive) or Obj.FShowAxes or (not CanInstanceObjEffects(Obj)) then Exit;
    if (Obj.ObjectStyle * [osIgnoreDepthBuffer, osDoesTemperWithColorsOrFaceWinding]) <> [] then Exit;

    { Match TOSWBaseSceneObject.Render visibility culling }
    if (SavedCulling = vcNone) or Child.FCachedInsideFrustum then
      RenderSelf := True
    else if SavedCulling = vcObjectBased then
      RenderSelf := (osNoVisibilityCulling in Obj.ObjectStyle) or
        IsVolumeClipped1(Obj.AbsolutePositionAsAddress^, Obj.BoundingSphereRadius, RCI.Frustum)
    else
      Exit; { vcHierarchical: fall back to standard Render }

    if not RenderSelf then
    begin
      if (Obj.FChildren = nil) or (Obj.FChildren.Count <= 1) then
      begin
        Result := isrSkipped;
        Exit;
      end;
      Exit; { has child sub-objects -> let Render(RCI) evaluate RenderChildren }
    end;

    { Handle dynamic uniforms (e.g. nation team color custColor on buildings) }
    if HasDynUniforms then
    begin
      if (not UseCustomShader) or (ActiveCustomShader = nil) then Exit;
      if Obj.DynamicUniforms <> nil then
      begin
        DynItems := TPersistentObjectListAccess(Obj.DynamicUniforms.FItems);
        if DynItems.FCount > 0 then
        begin
          if (DynItems.FCount <> 1) or (InstCustColIdx < 0) then Exit;
          DynU := TXDynamicUniform(DynItems.FList^[0]);
          if DynU.UniformIndex <> InstCustColIdx then Exit;
          HasCustColor := True;
          CustColor := DynU.Components[0];
        end
        else
        begin
          HasCustColor := HasDefaultCustColor;
          CustColor := DefaultCustColor;
        end;
      end
      else
      begin
        HasCustColor := HasDefaultCustColor;
        CustColor := DefaultCustColor;
      end;
    end
    else
    begin
      HasCustColor := False;
      CustColor := XYZWHmgVector;
    end;

    if ocTransformation in Obj.FChanges then
      Obj.RebuildMatrix;
    WorkMat := Obj.FMatrix^;
    if gSimDecoupleActive and (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) then
      ApplyVisualDecouplePosOffset(Obj, WorkMat, gSimDecoupleRenderTime);
    Result := TrySubmitProxyForInstancing(
      RCI, Obj.FActor, WorkMat, Child.FViewDistance,
      UseCustomShader, TexId, AlphaTest, TwoSided, HasCustColor, CustColor);

    if (Result = isrSubmitted) and DispatchHighlights then
      DispatchInstancedHighlightEffects(Obj);

    { Queue child sub-objects (flags, smoke, turrets) identically to TXGameObject.DoRender }
    if (Result <> isrFallback) and (Obj.FChildren <> nil) and (Obj.FChildren.Count > 1) and
       not ((Child.FRenderCallbacks <> nil) and
            ((Child.FViewDistance >= Child.FRenderCallbacks.ShaderLODs.ChildPoolMax2) or
             (Child.FRenderCallbacks.ShaderLODs.ChildPooled = poNone))) then
    begin
      if SavedCulling <> vcNone then
      begin
        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
        else RCI.VisibilityCulling := SavedCulling;
      end;
      Obj.RequestRenderChildren(RCI);
    end;
  end
  else if Child.FSceneObject.ClassType = TXLODProxyActor then
  begin
    if HasDynUniforms then Exit;
    Proxy := TXLODProxyActor(Child.FSceneObject);
    if (Proxy.FChildren <> nil) and (Proxy.FChildren.Count > 0) then Exit;
    if (SavedCulling <> vcNone) and (not Child.FCachedInsideFrustum) then Exit;
    if ocTransformation in Proxy.FChanges then
      Proxy.RebuildMatrix;
    Result := TrySubmitProxyForInstancing(
      RCI, Proxy, Proxy.FMatrix^, Child.FViewDistance,
      UseCustomShader, TexId, AlphaTest, TwoSided, False, XYZWHmgVector);
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $82618C TXSpacePartition_DoRenderMatPool }
procedure TXSpacePartition.DoRenderMatPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  Child: TXSpaceChild;
  SavedCulling: TOSWVisibilityCulling;
  MaterialApplied: Boolean;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  Mat: TOSWLibMaterial;
  ObjList: PPointerObjectList;
  ObjCount: Integer;
  {$IFNDEF LINUX}
  CanInstance, UseCustomShader, UseSkinnedInstancing, AnyInstanced, AnySkinnedInstanced, AnyFallback, TwoSided, BindUV, DoAnimAudit: Boolean;
  HasDynUniforms, HasDefaultCustColor, DispatchHighlights: Boolean;
  TexId, InstProgram, InstSkinnedProgram: Cardinal;
  AlphaTest, CamProjScale, TimeFactor: Single;
  InstViewLoc, InstProjLoc, InstVertColLoc, InstCustColLoc, InstCustColIdx: Integer;
  InstBoneTexLoc, InstBoneTexInvSizeLoc, FlushedBatches, AuditPoseRow, AuditMoveMode: Integer;
  ActiveLightShader: TXLightShader;
  ActiveCustomShader: TXCustomShader;
  DefaultShaderU: TXShaderUniform;
  DefaultCustColor: TVector;
  SubmitRes: TInstSubmitResult;
  PrepCtx: TMatPoolSkinnedPrepCtx;
  BakeCtx: TParallelBoneBakeCtx;
  PrepSlot: PPreparedSkinnedInst;
  AuditObj: TXGameObject;
  BakeGen, BakeHash: Cardinal;
  SlotSkinned, LastEnsuredSkinned: TSkinnedMeshObject;
  SlotFrame, SlotFollowing, SlotQuant, PoseRow, TriCount, TotalVisSkinned: Integer;
  TriSum, BoneSum, LerpCnt, NonLerpCnt: Integer;
  W, PendingBakeCount, TotalBakeFloats, BakeIdx, CandIdx, K: Integer;
  AnyPoseMiss, Submitted, BillOk: Boolean;
  {$ENDIF}
  {$ENDIF}
begin
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  Mat := PoolItem.Material;
  RCI.CurrentLibMaterial := Mat;
  if not RCI.IgnoreMaterials then
  begin
    MaterialApplied := True;
    Mat.Apply(RCI);
    if stagMultiTextured in RCI.States.ShaderOptions then Mat.FShaderTextures.Apply(RCI);
  end
  else if (Mat.Material.BlendingMode = bmAlphaTest50) or (Mat.Material.BlendingMode = bmAlphaTest100) then
  begin
    MaterialApplied := True;
    Mat.Apply(RCI);
  end
  else
  begin
    MaterialApplied := False;
    RCI.States.UnSetGLState(stAlphaTest);
  end;
  SavedCulling := RCI.VisibilityCulling;
  ObjCount := PoolItem.Objects.Count;
  ObjList := PoolItem.Objects.List;
  {$IFNDEF LINUX}
  CanInstance := False;
  UseCustomShader := False;
  UseSkinnedInstancing := False;
  AnyInstanced := False;
  AnySkinnedInstanced := False;
  AnyFallback := False;
  DoAnimAudit := False;
  TexId := 0;
  AlphaTest := 0.0;
  TwoSided := False;
  BindUV := not RCI.IgnoreMaterials;
  CamProjScale := 2800.0;
  InstProgram := 0;
  InstSkinnedProgram := 0;
  InstViewLoc := -1;
  InstProjLoc := -1;
  InstVertColLoc := -1;
  InstCustColLoc := -1;
  InstCustColIdx := -1;
  InstBoneTexLoc := -1;
  InstBoneTexInvSizeLoc := -1;
  ActiveLightShader := nil;
  ActiveCustomShader := nil;
  if ObjCount >= 2 then
  begin
    if (RCI.States.AppliedShader <> nil) and (RCI.States.AppliedShader is TXLightShader) then
    begin
      ActiveLightShader := TXLightShader(RCI.States.AppliedShader);
      ActiveCustomShader := ActiveLightShader.ActiveShader;
      if ActiveCustomShader <> nil then
      begin
        if ActiveCustomShader.SupportsSkinning then
        begin
          if gPortSettings.GpuSkinnedInstancing then
          begin
            InstSkinnedProgram := ActiveCustomShader.GetOrCreateInstancedSkinnedProgram(
              InstViewLoc, InstProjLoc, InstBoneTexLoc, InstBoneTexInvSizeLoc);
            if InstSkinnedProgram <> 0 then
            begin
              UseSkinnedInstancing := True;
              InstCustColIdx := ActiveCustomShader.FInstSkinnedCustColorUniformIdx;
              InstCustColLoc := ActiveCustomShader.FInstSkinnedCustColorLoc;
              if not RCI.IgnoreMaterials then
                CamProjScale := GpuInstancerGetCameraProjScale(RCI.ViewPortSize.cy)
              else
                CamProjScale := GpuInstancerGetCachedCameraProjScale;
              if (Mat <> nil) and (Mat.Material <> nil) and
                 ((Mat.Material.BlendingMode = bmAlphaTest50) or (Mat.Material.BlendingMode = bmAlphaTest100)) then
                BindUV := True;
            end;
          end;
        end
        else
        begin
          InstProgram := ActiveCustomShader.GetOrCreateInstancedProgram(InstViewLoc, InstProjLoc);
          if InstProgram <> 0 then
          begin
            UseCustomShader := True;
            CanInstance := True;
            InstVertColLoc := ActiveCustomShader.FInstEnvLocs[srVertexColor];
            InstCustColIdx := ActiveCustomShader.FInstCustColorUniformIdx;
            InstCustColLoc := ActiveCustomShader.FInstCustColorLoc;
          end
          else if RCI.IgnoreMaterials then
            CanInstance := GpuInstancerIsAvailable;
        end;
      end
      else if RCI.IgnoreMaterials then
        CanInstance := GpuInstancerIsAvailable;
    end
    else if RCI.IgnoreMaterials or (RCI.States.AppliedShader = nil) then
      CanInstance := GpuInstancerIsAvailable;
  end;
  { Shadow pass: a pool that holds an object which cannot be instanced (the
    transparent building-placement ghost carries a TXLifeColorEffect) is
    rendered the original way as a whole. Mixing it with instanced submits
    lost the shadow of the placed building of the same type. }
  if CanInstance and RCI.IgnoreMaterials then
    for I := 0 to ObjCount - 1 do
    begin
      Child := TXSpaceChild(ObjList^[I]);
      if Child.FIsGameObject and (Child.FSceneObject <> nil) and
         not CanInstanceObjEffects(TXGameObject(Child.FSceneObject)) then
      begin
        CanInstance := False;
        UseCustomShader := False;
        Break;
      end;
    end;
  if (CanInstance or UseSkinnedInstancing) and (Mat <> nil) and (Mat.Material <> nil) then
  begin
    if (not Mat.Material.Texture.Disabled) and (Mat.Material.Texture.TextureHandle <> nil) then
      TexId := Mat.Material.Texture.TextureHandle.Handle;
    if Mat.Material.BlendingMode = bmAlphaTest50 then
      AlphaTest := 0.5
    else if Mat.Material.BlendingMode = bmAlphaTest100 then
      AlphaTest := 0.995;
    TwoSided := (Mat.Material.FaceCulling = fcNoCull);
  end;
  { Hoist per-pool shader flags, default custom color, and animation time factor }
  HasDynUniforms := stagDynamicUniforms in RCI.States.ShaderOptions;
  HasDefaultCustColor := False;
  DefaultCustColor := XYZWHmgVector;
  if HasDynUniforms and (ActiveCustomShader <> nil) and (InstCustColIdx >= 0) then
  begin
    DefaultShaderU := ActiveCustomShader.GetUniformByIndex(InstCustColIdx);
    if DefaultShaderU <> nil then
    begin
      HasDefaultCustColor := True;
      DefaultCustColor := DefaultShaderU.Value[0];
    end;
  end;
  DispatchHighlights := (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0);
  if UseSkinnedInstancing then
  begin
    TotalVisSkinned := GpuInstancerGetVisibleSkinnedUnitCount;
    if ObjCount > TotalVisSkinned then
      TotalVisSkinned := ObjCount;
    DoAnimAudit := (not RCI.IgnoreMaterials) and ScriptPerfWantsAnimAudit;
    if DoAnimAudit then
      ScriptPerfBeginAnimAuditFrame;
    if ActiveManager <> nil then
      TimeFactor := ActiveManager.GetCurrentIntervalFactor
    else
      TimeFactor := 1.0;
    if gPortSettings.MtInstancePrep and (ObjCount >= 128) and (FramePoolWorkerCount > 0) then
    begin
      GpuInstancerEnsureFrameReady;
      if Length(gMatPoolPrepBuf) < ObjCount then
        SetLength(gMatPoolPrepBuf, ObjCount + (ObjCount shr 2));
      PrepCtx.Partition := Self;
      PrepCtx.ObjList := ObjList;
      PrepCtx.PrepBuf := PPreparedSkinnedInstArray(@gMatPoolPrepBuf[0]);
      PrepCtx.Frustum := RCI.Frustum;
      PrepCtx.SavedCulling := SavedCulling;
      PrepCtx.PartIsIdentity := IsPartitionIdentityMatrix(Self);
      PrepCtx.IgnoreMaterials := RCI.IgnoreMaterials;
      PrepCtx.IsPrinting := (RCI.DrawState = dsPrinting);
      PrepCtx.HasDynUniforms := HasDynUniforms;
      PrepCtx.InstCustColIdx := InstCustColIdx;
      PrepCtx.HasDefaultCustColor := HasDefaultCustColor;
      PrepCtx.DispatchHighlights := DispatchHighlights;
      PrepCtx.DefaultCustColor := DefaultCustColor;
      PrepCtx.ProjScale := CamProjScale;
      PrepCtx.TimeFactor := TimeFactor;
      PrepCtx.AnimDetailMode := gPortSettings.AnimDetailMode;
      PrepCtx.UnitLodMode := gPortSettings.UnitLodMode;
      PrepCtx.FastGraphicsMode := gPortSettings.FastGraphicsMode;
      PrepCtx.TotalVisibleSkinned := TotalVisSkinned;
      PrepCtx.AutoSkinnedLod := gPortSettings.AutoSkinnedLod;
      PrepCtx.DecoupleActive := gSimDecoupleActive and (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting);
      PrepCtx.DecoupleRenderTime := gSimDecoupleRenderTime;
      if PrepCtx.DecoupleActive then
        PrepCtx.DecoupleExtraAnimSec := gSimDecoupleExtraAnimSec
      else
        PrepCtx.DecoupleExtraAnimSec := 0.0;
      FillChar(PrepCtx.WorkerHasMiss, SizeOf(PrepCtx.WorkerHasMiss), 0);
      FramePoolParallelFor(ObjCount, 32, @MatPoolSkinnedPrepWorker, @PrepCtx);

      { Parallel Bone Pose Baker: collect unique missing poses and compute all 3x4
        bone matrices across worker threads before registering them into TGpuBonePoseAtlas }
      AnyPoseMiss := False;
      for W := 0 to FRAME_POOL_MAX_WORKERS do
        if PrepCtx.WorkerHasMiss[W] <> 0 then
        begin
          AnyPoseMiss := True;
          Break;
        end;

      if AnyPoseMiss then
      begin
        Inc(gPendingBakeHashGen);
        if gPendingBakeHashGen = 0 then
        begin
          FillChar(gPendingBakeHash, SizeOf(gPendingBakeHash), 0);
          gPendingBakeHashGen := 1;
        end;
        BakeGen := gPendingBakeHashGen;
        PendingBakeCount := 0;
        TotalBakeFloats := 0;
        LastEnsuredSkinned := nil;

        PrepSlot := @gMatPoolPrepBuf[0];
        for I := 0 to ObjCount - 1 do
        begin
          if (PrepSlot^.Status = psReady) and (PrepSlot^.PoseRow < 0) and (not PrepSlot^.UseBillboard) then
          begin
            SlotSkinned := PrepSlot^.Skinned;
            SlotFrame := PrepSlot^.Frame;
            SlotFollowing := PrepSlot^.Following;
            SlotQuant := PrepSlot^.QuantStep;
            BakeHash := Cardinal((PtrUInt(SlotSkinned) shr 6) and $FFFF) xor
              (Cardinal(SlotFrame) * $9E3779B9) xor
              (Cardinal(SlotFollowing) * $85EBCA6B) xor
              (Cardinal(SlotQuant) * $C2B2AE35);
            BakeHash := (BakeHash xor (BakeHash shr 16)) and PENDING_BAKE_HASH_MASK;
            BakeIdx := -1;
            while gPendingBakeHash[BakeHash].Gen = BakeGen do
            begin
              CandIdx := gPendingBakeHash[BakeHash].BakeIdx;
              if (gPendingBoneBakes[CandIdx].Skinned = SlotSkinned) and
                 (gPendingBoneBakes[CandIdx].Frame = SlotFrame) and
                 (gPendingBoneBakes[CandIdx].Following = SlotFollowing) and
                 (gPendingBoneBakes[CandIdx].QuantStep = SlotQuant) then
              begin
                BakeIdx := CandIdx;
                Break;
              end;
              BakeHash := (BakeHash + 1) and PENDING_BAKE_HASH_MASK;
            end;
            if (BakeIdx < 0) and (PendingBakeCount < GPU_BONE_ATLAS_MAX_ROWS) then
            begin
              BakeIdx := PendingBakeCount;
              Inc(PendingBakeCount);
              if PendingBakeCount > Length(gPendingBoneBakes) then
                SetLength(gPendingBoneBakes, PendingBakeCount + 256);
              if SlotSkinned <> LastEnsuredSkinned then
              begin
                LastEnsuredSkinned := SlotSkinned;
                EnsureSkinnedBoneMatricesReady(SlotSkinned);
              end;
              gPendingBoneBakes[BakeIdx].Skinned := SlotSkinned;
              gPendingBoneBakes[BakeIdx].BoneCount := PrepSlot^.BoneCount;
              gPendingBoneBakes[BakeIdx].Frame := SlotFrame;
              gPendingBoneBakes[BakeIdx].Following := SlotFollowing;
              gPendingBoneBakes[BakeIdx].QuantStep := SlotQuant;
              gPendingBoneBakes[BakeIdx].MatOffset := TotalBakeFloats;
              gPendingBoneBakes[BakeIdx].PoseRow := -1;
              gPendingBoneBakes[BakeIdx].Ok := False;
              TotalBakeFloats := TotalBakeFloats + PrepSlot^.BoneCount * 12;
              gPendingBakeHash[BakeHash].Gen := BakeGen;
              gPendingBakeHash[BakeHash].BakeIdx := BakeIdx;
            end;
            PrepSlot^.BakeIdx := BakeIdx;
          end;
          Inc(PrepSlot);
        end;

        if PendingBakeCount > 0 then
        begin
          if TotalBakeFloats > Length(gPendingBoneBakeMats) then
            SetLength(gPendingBoneBakeMats, TotalBakeFloats + (TotalBakeFloats shr 2) + 4096);
          BakeCtx.Bakes := PPendingBoneBakeArray(@gPendingBoneBakes[0]);
          BakeCtx.BakeMats := PSingleFlatArray(@gPendingBoneBakeMats[0]);
          if gPortSettings.MtInstancePrep and (PendingBakeCount >= 8) then
            FramePoolParallelFor(PendingBakeCount, 4, @ParallelBoneBakeWorker, @BakeCtx)
          else
            ParallelBoneBakeWorker(0, PendingBakeCount, 0, @BakeCtx);

          for K := 0 to PendingBakeCount - 1 do
            if gPendingBoneBakes[K].Ok then
              gPendingBoneBakes[K].PoseRow := GpuInstancerUploadPrecomputedBonePose3x4(
                gPendingBoneBakes[K].Skinned,
                gPendingBoneBakes[K].Frame,
                gPendingBoneBakes[K].Following,
                gPendingBoneBakes[K].QuantStep,
                gPendingBoneBakes[K].BoneCount,
                @gPendingBoneBakeMats[gPendingBoneBakes[K].MatOffset])
            else
              gPendingBoneBakes[K].PoseRow := -1;
        end;
      end;

      if not DoAnimAudit then
      begin
        TriSum := 0;
        BoneSum := 0;
        LerpCnt := 0;
        NonLerpCnt := 0;
        PrepSlot := @gMatPoolPrepBuf[ObjCount - 1];
        for I := ObjCount - 1 downto 0 do
        begin
          case PrepSlot^.Status of
            psReady:
              begin
                SlotSkinned := PrepSlot^.Skinned;
                SlotFrame := PrepSlot^.Frame;
                SlotFollowing := PrepSlot^.Following;
                SlotQuant := PrepSlot^.QuantStep;
                BillOk := False;
                if PrepSlot^.UseBillboard then
                begin
                  BillOk := GpuInstancerSubmitSkinnedBillboardCached(
                    SlotSkinned, 0, TexId, PrepSlot^.ModelMat,
                    PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                  if not BillOk then
                  begin
                    PoseRow := GpuInstancerLookupBonePose(SlotSkinned, SlotFrame, SlotFollowing, SlotQuant);
                    BillOk := GpuInstancerSubmitSkinnedBillboard(
                      SlotSkinned, 0, TexId, AlphaTest, PoseRow,
                      PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                  end;
                end;
                if BillOk then
                  Submitted := True
                else
                begin
                  PoseRow := PrepSlot^.PoseRow;
                  if (PoseRow < 0) and (PrepSlot^.BakeIdx >= 0) then
                    PoseRow := gPendingBoneBakes[PrepSlot^.BakeIdx].PoseRow;
                  if PoseRow >= 0 then
                  begin
                    Submitted := GpuInstancerSubmitSkinnedMesh(
                      SlotSkinned, 0, PrepSlot^.LodLevel, PoseRow,
                      PrepSlot^.HasCustColor, PrepSlot^.ModelMat, PrepSlot^.CustColor, TriCount);
                    if Submitted then
                    begin
                      TriSum := TriSum + TriCount;
                      BoneSum := BoneSum + PrepSlot^.BoneCount;
                      if SlotQuant > 0 then
                        Inc(LerpCnt)
                      else
                        Inc(NonLerpCnt);
                    end;
                  end
                  else
                  begin
                    Submitted := PrepSlot^.Master.SubmitPreparedSkinnedInstanced(
                      SlotSkinned, PrepSlot^.BoneCount, PrepSlot^.LodLevel,
                      SlotFrame, SlotFollowing, SlotQuant,
                      PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                    if Submitted then
                      AnySkinnedInstanced := True;
                  end;
                end;
                if Submitted then
                begin
                  if PrepSlot^.PostFlags <> 0 then
                  begin
                    if (PrepSlot^.PostFlags and PREP_FLAG_EFFECTS) <> 0 then
                      DispatchInstancedHighlightEffects(PrepSlot^.Obj);
                    if (PrepSlot^.PostFlags and PREP_FLAG_CHILDREN) <> 0 then
                    begin
                      Child := TXSpaceChild(ObjList^[I]);
                      if SavedCulling <> vcNone then
                      begin
                        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                        else RCI.VisibilityCulling := SavedCulling;
                      end;
                      PrepSlot^.Obj.RequestRenderChildren(RCI);
                    end;
                  end;
                end
                else
                begin
                  Child := TXSpaceChild(ObjList^[I]);
                  AnyFallback := True;
                  GpuInstancerRecordFallback;
                  if SavedCulling <> vcNone then
                  begin
                    if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                    else RCI.VisibilityCulling := SavedCulling;
                  end;
                  Child.FSceneObject.Render(RCI);
                end;
              end;
            psSkipped:
              begin
                if (PrepSlot^.PostFlags and PREP_FLAG_CHILDREN) <> 0 then
                begin
                  Child := TXSpaceChild(ObjList^[I]);
                  if SavedCulling <> vcNone then
                  begin
                    if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                    else RCI.VisibilityCulling := SavedCulling;
                  end;
                  PrepSlot^.Obj.RequestRenderChildren(RCI);
                end;
              end;
          else
            begin
              Child := TXSpaceChild(ObjList^[I]);
              SubmitRes := TrySubmitSpaceChildSkinnedInstanced(
                RCI, Child, SavedCulling, HasDynUniforms, InstCustColIdx,
                HasDefaultCustColor, DefaultCustColor, CamProjScale, TimeFactor,
                DispatchHighlights, TexId, AlphaTest, TotalVisSkinned);
              if SubmitRes = isrSubmitted then
                AnySkinnedInstanced := True
              else if SubmitRes <> isrSkipped then
              begin
                AnyFallback := True;
                GpuInstancerRecordFallback;
                if SavedCulling <> vcNone then
                begin
                  if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                  else RCI.VisibilityCulling := SavedCulling;
                end;
                Child.FSceneObject.Render(RCI);
              end;
            end;
          end;
          Dec(PrepSlot);
        end;
        if (NonLerpCnt + LerpCnt) > 0 then
        begin
          AnySkinnedInstanced := True;
          vMeshesTriangleCount := vMeshesTriangleCount + TriSum;
          vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + LerpCnt;
          vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + NonLerpCnt;
          vGPUBonesCount := vGPUBonesCount + BoneSum;
        end;
      end
      else
      begin
        for I := ObjCount - 1 downto 0 do
        begin
          PrepSlot := @gMatPoolPrepBuf[I];
          case PrepSlot^.Status of
            psReady:
              begin
                BillOk := False;
                if PrepSlot^.UseBillboard then
                begin
                  BillOk := GpuInstancerSubmitSkinnedBillboardCached(
                    PrepSlot^.Skinned, 0, TexId, PrepSlot^.ModelMat,
                    PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                  if not BillOk then
                  begin
                    PoseRow := GpuInstancerLookupBonePose(
                      PrepSlot^.Skinned, PrepSlot^.Frame, PrepSlot^.Following, PrepSlot^.QuantStep);
                    BillOk := GpuInstancerSubmitSkinnedBillboard(
                      PrepSlot^.Skinned, 0, TexId, AlphaTest, PoseRow,
                      PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                  end;
                end;
                if BillOk then
                begin
                  if PrepSlot^.PostFlags <> 0 then
                  begin
                    if (PrepSlot^.PostFlags and PREP_FLAG_EFFECTS) <> 0 then
                      DispatchInstancedHighlightEffects(PrepSlot^.Obj);
                    if (PrepSlot^.PostFlags and PREP_FLAG_CHILDREN) <> 0 then
                    begin
                      Child := TXSpaceChild(ObjList^[I]);
                      if SavedCulling <> vcNone then
                      begin
                        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                        else RCI.VisibilityCulling := SavedCulling;
                      end;
                      PrepSlot^.Obj.RequestRenderChildren(RCI);
                    end;
                  end;
                  Continue;
                end;
                if PrepSlot^.Master.SubmitPreparedSkinnedInstanced(
                     PrepSlot^.Skinned, PrepSlot^.BoneCount, PrepSlot^.LodLevel,
                     PrepSlot^.Frame, PrepSlot^.Following, PrepSlot^.QuantStep,
                     PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor) then
                begin
                  AnySkinnedInstanced := True;
                  AuditPoseRow := GpuInstancerGetLastSubmittedPoseRow;
                  AuditObj := PrepSlot^.Obj;
                  if (AuditObj <> nil) and (AuditObj.FActor <> nil) then
                  begin
                    if AuditObj.FMoveData <> nil then
                      AuditMoveMode := Ord(AuditObj.FMoveData.FMode)
                    else
                      AuditMoveMode := 0;
                    ScriptPerfRecordSkinnedAnimSample(
                      AuditObj.FUniqueID,
                      AuditObj.FActor.AnimationStartFrame,
                      AuditObj.FActor.AnimationEndFrame,
                      AuditObj.FActor.FCurrentFrame,
                      Ord(AuditObj.FActor.FAnimationMode),
                      AuditObj.FStatesTagDirect,
                      AuditMoveMode,
                      PrepSlot^.LodLevel,
                      PrepSlot^.Frame,
                      PrepSlot^.Following,
                      PrepSlot^.QuantStep,
                      AuditPoseRow,
                      AuditPoseRow * 1.0,
                      PrepSlot^.ModelMat[3, 0],
                      PrepSlot^.ModelMat[3, 2]);
                  end;
                  if PrepSlot^.PostFlags <> 0 then
                  begin
                    if (PrepSlot^.PostFlags and PREP_FLAG_EFFECTS) <> 0 then
                      DispatchInstancedHighlightEffects(PrepSlot^.Obj);
                    if (PrepSlot^.PostFlags and PREP_FLAG_CHILDREN) <> 0 then
                    begin
                      Child := TXSpaceChild(ObjList^[I]);
                      if SavedCulling <> vcNone then
                      begin
                        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                        else RCI.VisibilityCulling := SavedCulling;
                      end;
                      PrepSlot^.Obj.RequestRenderChildren(RCI);
                    end;
                  end;
                  Continue;
                end;
                Child := TXSpaceChild(ObjList^[I]);
                AnyFallback := True;
                GpuInstancerRecordFallback;
                if SavedCulling <> vcNone then
                begin
                  if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                  else RCI.VisibilityCulling := SavedCulling;
                end;
                Child.FSceneObject.Render(RCI);
              end;
            psSkipped:
              begin
                if (PrepSlot^.PostFlags and PREP_FLAG_CHILDREN) <> 0 then
                begin
                  Child := TXSpaceChild(ObjList^[I]);
                  if SavedCulling <> vcNone then
                  begin
                    if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                    else RCI.VisibilityCulling := SavedCulling;
                  end;
                  PrepSlot^.Obj.RequestRenderChildren(RCI);
                end;
              end;
          else
            begin
              Child := TXSpaceChild(ObjList^[I]);
              SubmitRes := TrySubmitSpaceChildSkinnedInstanced(
                RCI, Child, SavedCulling, HasDynUniforms, InstCustColIdx,
                HasDefaultCustColor, DefaultCustColor, CamProjScale, TimeFactor,
                DispatchHighlights, TexId, AlphaTest, TotalVisSkinned);
              if SubmitRes = isrSubmitted then
              begin
                AnySkinnedInstanced := True;
                RecordSubmittedChildAnimAudit(Child);
                Continue;
              end
              else if SubmitRes = isrSkipped then
                Continue;
              AnyFallback := True;
              GpuInstancerRecordFallback;
              if SavedCulling <> vcNone then
              begin
                if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
                else RCI.VisibilityCulling := SavedCulling;
              end;
              Child.FSceneObject.Render(RCI);
            end;
          end;
        end;
      end;
    end
    else if not DoAnimAudit then
    begin
      for I := ObjCount - 1 downto 0 do
      begin
        Child := TXSpaceChild(ObjList^[I]);
        SubmitRes := TrySubmitSpaceChildSkinnedInstanced(
          RCI, Child, SavedCulling, HasDynUniforms, InstCustColIdx,
          HasDefaultCustColor, DefaultCustColor, CamProjScale, TimeFactor,
          DispatchHighlights, TexId, AlphaTest, TotalVisSkinned);
        if SubmitRes = isrSubmitted then
        begin
          AnySkinnedInstanced := True;
          Continue;
        end
        else if SubmitRes = isrSkipped then
          Continue;
        AnyFallback := True;
        GpuInstancerRecordFallback;
        if SavedCulling <> vcNone then
        begin
          if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
          else RCI.VisibilityCulling := SavedCulling;
        end;
        Child.FSceneObject.Render(RCI);
      end;
    end
    else
    begin
      for I := ObjCount - 1 downto 0 do
      begin
        Child := TXSpaceChild(ObjList^[I]);
        SubmitRes := TrySubmitSpaceChildSkinnedInstanced(
          RCI, Child, SavedCulling, HasDynUniforms, InstCustColIdx,
          HasDefaultCustColor, DefaultCustColor, CamProjScale, TimeFactor,
          DispatchHighlights, TexId, AlphaTest, TotalVisSkinned);
        if SubmitRes = isrSubmitted then
        begin
          AnySkinnedInstanced := True;
          RecordSubmittedChildAnimAudit(Child);
          Continue;
        end
        else if SubmitRes = isrSkipped then
          Continue;
        AnyFallback := True;
        GpuInstancerRecordFallback;
        if SavedCulling <> vcNone then
        begin
          if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
          else RCI.VisibilityCulling := SavedCulling;
        end;
        Child.FSceneObject.Render(RCI);
      end;
    end;
  end
  else if CanInstance then
  begin
    for I := ObjCount - 1 downto 0 do
    begin
      Child := TXSpaceChild(ObjList^[I]);
      SubmitRes := TrySubmitSpaceChildInstanced(
        RCI, Child, SavedCulling, UseCustomShader, HasDynUniforms, ActiveCustomShader,
        InstCustColIdx, HasDefaultCustColor, DefaultCustColor,
        TexId, AlphaTest, TwoSided, DispatchHighlights);
      if SubmitRes = isrSubmitted then
      begin
        AnyInstanced := True;
        Continue;
      end
      else if SubmitRes = isrSkipped then
        Continue;
      AnyFallback := True;
      GpuInstancerRecordFallback;
      if SavedCulling <> vcNone then
      begin
        if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
        else RCI.VisibilityCulling := SavedCulling;
      end;
      Child.FSceneObject.Render(RCI);
    end;
  end
  else
  {$ENDIF}
  if SavedCulling = vcNone then
  begin
    for I := ObjCount - 1 downto 0 do
      TXSpaceChild(ObjList^[I]).FSceneObject.Render(RCI);
  end
  else
  begin
    for I := ObjCount - 1 downto 0 do
    begin
      Child := TXSpaceChild(ObjList^[I]);
      if Child.FCachedInsideFrustum then RCI.VisibilityCulling := vcNone
      else RCI.VisibilityCulling := SavedCulling;
      Child.FSceneObject.Render(RCI);
    end;
  end;
  {$IFNDEF LINUX}
  if AnySkinnedInstanced then
  begin
    if AnyFallback and (not RCI.IgnoreMaterials) and (Mat <> nil) and (Mat.Material <> nil) then
      Mat.Material.ApplyFaceProperties(RCI);
    ActiveCustomShader.UploadInstancedSkinnedUniforms(RCI, ActiveLightShader.Environment);
    if GpuInstancerFlushSkinnedWithCustomProgram(
         InstSkinnedProgram, InstViewLoc, InstProjLoc,
         InstBoneTexLoc, InstBoneTexInvSizeLoc,
         RCI.IgnoreMaterials, BindUV, InstCustColLoc, FlushedBatches) then
      vMeshesRenderCount := vMeshesRenderCount + FlushedBatches;
    if DoAnimAudit then
      ScriptPerfEndAnimAuditFrame;
  end
  else if AnyInstanced then
  begin
    if AnyFallback and (not RCI.IgnoreMaterials) and (Mat <> nil) and (Mat.Material <> nil) then
      Mat.Material.ApplyFaceProperties(RCI);
    if UseCustomShader then
    begin
      ActiveCustomShader.UploadInstancedUniforms(RCI, ActiveLightShader.Environment);
      GpuInstancerFlushWithCustomProgram(
        InstProgram, InstViewLoc, InstProjLoc,
        RCI.IgnoreMaterials, InstVertColLoc, InstCustColLoc);
    end
    else
      GpuInstancerFlushBatches(RCI.IgnoreMaterials);
    vMeshesRenderCount := vMeshesRenderCount + GpuInstancerGetLastStaticFlushBatches;
  end;
  if DoAnimAudit and (not AnySkinnedInstanced) then
    ScriptPerfEndAnimAuditFrame;
  {$ENDIF}
  vMatPoolRenderCount := vMatPoolRenderCount + ObjCount;
  RCI.VisibilityCulling := SavedCulling;
  if MaterialApplied then
  begin
    if stagMultiTextured in RCI.States.ShaderOptions then Mat.FShaderTextures.UnApply(RCI);
    Mat.UnApply(RCI);
  end;
  RCI.CurrentLibMaterial := nil;
  {$ELSE}
  RCI.CurrentLibMaterial := TXRenderPoolItem(Pool).Material;
  if not RCI.IgnoreMaterials then
  begin
    MaterialApplied := True;
    TXRenderPoolItem(Pool).Material.Apply(RCI);
    if stagMultiTextured in RCI.States.ShaderOptions then TXRenderPoolItem(Pool).Material.FShaderTextures.Apply(RCI);
  end
  else if (TXRenderPoolItem(Pool).Material.Material.BlendingMode = bmAlphaTest50) or (TXRenderPoolItem(Pool).Material.Material.BlendingMode = bmAlphaTest100) then
  begin
    MaterialApplied := True;
    TXRenderPoolItem(Pool).Material.Apply(RCI);
  end
  else
  begin
    MaterialApplied := False;
    RCI.States.UnSetGLState(stAlphaTest);
  end;
  SavedCulling := RCI.VisibilityCulling;
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
  begin
    Child := TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]);
    if TXSpaceSector(Child.FSectors.List^[0]).FInsideFrustum then RCI.VisibilityCulling := vcNone
    else RCI.VisibilityCulling := SavedCulling;
    Child.FSceneObject.Render(RCI);
  end;
  vMatPoolRenderCount := vMatPoolRenderCount + TXRenderPoolItem(Pool).Objects.Count;
  RCI.VisibilityCulling := SavedCulling;
  if MaterialApplied then
  begin
    if stagMultiTextured in RCI.States.ShaderOptions then TXRenderPoolItem(Pool).Material.FShaderTextures.UnApply(RCI);
    TXRenderPoolItem(Pool).Material.UnApply(RCI);
  end;
  RCI.CurrentLibMaterial := nil;
  {$ENDIF}
end;
{ @end $82618C }

{ @routine $826288 TXSpacePartition_RenderShaderLODPool }
procedure TXSpacePartition.RenderShaderLODPool(var RCI: TRenderContextInfo; ShaderPool: TXShaderPoolItem; Pool: TXRenderPoolItem; Mode: Boolean);
var
  Shader: TXCustomShader;
  SavedSort: TOSWObjectsSorting;
  SavedShader: TXCustomShader;
  SavedID: Integer;
  SavedTarget: TXShaderTarget;
begin
  SavedSort := RCI.ObjectsSorting;
  RCI.ObjectsSorting := osNone;
  SavedShader := TXShadowMap(FParent).LightShader.GetAppliedShader;
  SavedID := TXShadowMap(FParent).LightShader.ShaderID;
  SavedTarget := TXShadowMap(FParent).LightShader.ShaderTarget;
  if SavedShader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
  Shader := nil;
  if Mode = True then
  begin
    Shader := TXShadowMap(FParent).LightShader.GetShaderByID(ShaderPool.ShaderID);
    if Shader <> nil then
    begin
      TXShadowMap(FParent).LightShader.PrepareShaderByID(ShaderPool.ShaderID);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
  end;
  Pool.RenderCallback(RCI, Pool);
  Pool.Objects.Count := 0;
  if Shader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
  if SavedShader <> nil then
  begin
    TXShadowMap(FParent).LightShader.ShaderID := SavedID;
    TXShadowMap(FParent).LightShader.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
  end;
  RCI.ObjectsSorting := SavedSort;
end;
{ @end $826288 }

{ @routine $8263A0 TXSpacePartition_RenderShaderLODPoolCollection }
procedure TXSpacePartition.RenderShaderLODPoolCollection(var RCI: TRenderContextInfo; Mode: Boolean);
var
  I, J: Integer;
  Pool: TXRenderPoolItem;
  Group: TXShaderPoolCollection;
  Item: TXShaderPoolItem;
  Pools: TXRenderPoolCollection;
  Started: Boolean;
  ItemShader: TXCustomShader;
  SavedSort: TOSWObjectsSorting;
  SavedShader, Shader: TXCustomShader;
  SavedID: Integer;
  SavedTarget: TXShaderTarget;
  {$IFDEF FPC}
  LightShader: TXLightShader;
  PoolList: PPointerObjectList;
  PoolCount: Integer;
  {$ENDIF}
begin
  if RCI.IgnoreMaterials then Group := FShaderPools.IMPools else Group := FShaderPools.NormalPools;
  {$IFDEF FPC}
  if not HasAnyShaderLODObjects(Group) then
  begin
    for J := 0 to Group.Items.Count - 1 do
      vMatPoolTotalCount := vMatPoolTotalCount + TXShaderPoolItem(Group.Items.List^[J]).Pools.Items.Count;
    Exit;
  end;
  LightShader := TXShadowMap(FParent).LightShader;
  {$ENDIF}
  SavedSort := RCI.ObjectsSorting;
  RCI.ObjectsSorting := osNone;
  if Mode then
  begin
    SavedShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetAppliedShader;
    SavedID := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID;
    SavedTarget := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderTarget;
    if SavedShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
    if RCI.IgnoreMaterials then
      Shader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(-7)
    else Shader := nil;
    if Shader <> nil then
    begin
      {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(-7);
      RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
    end;
  end
  else
  begin
    SavedShader := nil;
    Shader := nil;
  end;
  for J := 0 to Group.Items.Count - 1 do
  begin
    Item := TXShaderPoolItem(Group.Items.List^[J]);
    Started := False;
    ItemShader := nil;
    Pools := Item.Pools;
    {$IFDEF FPC}
    PoolCount := TPersistentObjectListAccess(Pools.Items).FCount;
    vMatPoolTotalCount := vMatPoolTotalCount + PoolCount;
    PoolList := TPersistentObjectListAccess(Pools.Items).FList;
    FVisibleIndices.SetCount(0);
    FVisibleChildren.Count := 0;
    if PoolCount > FVisibleIndices.FGrowthDelta then
    begin
      FVisibleIndices.FGrowthDelta := PoolCount;
      FVisibleChildren.GrowthDelta := FVisibleIndices.FGrowthDelta;
    end;
    for I := PoolCount - 1 downto 0 do
    begin
      Pool := TXRenderPoolItem(PoolList^[I]);
      if TPersistentObjectListAccess(Pool.Objects).FCount > 0 then
      begin
        if not Started then
        begin
          ItemShader := nil;
          Started := True;
          if Mode then
          begin
            ItemShader := LightShader.GetShaderByID(Item.ShaderID);
            if ItemShader <> nil then
            begin
              LightShader.PrepareShaderByID(Item.ShaderID);
              RCI.States.ApplyShader(LightShader, @RCI, Self);
            end;
          end;
        end;
        Inc(vMatPoolCount);
        if Pool.RenderData = 0 then
        begin
          Pool.RenderCallback(RCI, Pool);
          TPersistentObjectListAccess(Pool.Objects).FCount := 0;
        end
        else
        begin
          FastListAdd(FVisibleChildren, Pool);
          FVisibleIndices.Add(Pool.RenderData);
        end;
      end;
    end;
    {$ELSE}
    FVisibleIndices.SetCount(0);
    FVisibleChildren.Count := 0;
    if Pools.Items.Count > FVisibleIndices.FGrowthDelta then
    begin
      FVisibleIndices.FGrowthDelta := Pools.Items.Count;
      FVisibleChildren.GrowthDelta := FVisibleIndices.FGrowthDelta;
    end;
    vMatPoolTotalCount := vMatPoolTotalCount + Pools.Items.Count;
    for I := Pools.Items.Count - 1 downto 0 do
      if TXRenderPoolItem(Pools.Items.List^[I]).Objects.Count > 0 then
      begin
        if not Started then
        begin
          ItemShader := nil;
          Started := True;
          if Mode = True then
          begin
            ItemShader := TXShadowMap(FParent).LightShader.GetShaderByID(Item.ShaderID);
            if ItemShader <> nil then
            begin
              TXShadowMap(FParent).LightShader.PrepareShaderByID(Item.ShaderID);
              RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
            end;
          end;
        end;
        vMatPoolCount := vMatPoolCount + 1;
        Pool := TXRenderPoolItem(Pools.Items.List^[I]);
        if Pool.RenderData = 0 then
        begin
          Pool.RenderCallback(RCI, Pool);
          Pool.Objects.Count := 0;
        end
        else
        begin
          FVisibleChildren.Add(Pool);
          FVisibleIndices.Add(Pool.RenderData);
        end;
      end;
    {$ENDIF}
    if FVisibleIndices.Count > 0 then
    begin
      if FVisibleIndices.Count > 1 then
        FastQuickSortLists(0, FVisibleIndices.Count - 1, FVisibleIndices, FVisibleChildren);
      for I := FVisibleChildren.Count - 1 downto 0 do
      begin
        Pool := TXRenderPoolItem(FVisibleChildren.List^[I]);
        if Pool.RenderData < 100 then
        begin
          Pool.RenderCallback(RCI, Pool);
          Pool.Objects.Count := 0;
        end
        else if Pool.RenderData = 300 then
        begin
          FDeferredShaderPool := Pool;
          FDeferredShader := Item;
        end;
      end;
    end;
    if ItemShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  end;
  if Shader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if SavedShader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID := SavedID;
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
  RCI.ObjectsSorting := SavedSort;
end;
{ @end $8263A0 }

{ @routine $826740 TXSpacePartition_DoRenderCliffPool }
procedure TXSpacePartition.DoRenderCliffPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  {$IFDEF FPC}
  ObjList: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  ObjList := TXRenderPoolItem(Pool).Objects.List;
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
    TXSpaceChild(ObjList^[I]).FSceneObject.Render(RCI);
  {$ELSE}
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
    TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]).FSceneObject.Render(RCI);
  {$ENDIF}
end;
{ @end $826740 }

{ @routine $826770 TXSpacePartition_DoRenderWaterReflectionObjects }
procedure TXSpacePartition.DoRenderWaterReflectionObjects(var RCI: TRenderContextInfo);
var
  I: Integer;
  Water: TXWaterManager;
  Sector: TXSpaceSector;
  Shader: TXCustomShader;
  SavedSort: TOSWObjectsSorting;
  SavedCulling: TOSWVisibilityCulling;
  ShaderSuspended, TextureDisabled: Boolean;
  ShaderID: Integer;
  ShaderType: TXShaderType;
  Target: TXShaderTarget;
begin
  Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (GetPortSettings^.FastGraphicsMode >= 1) and (RCI.DrawState <> dsPrinting) then
  begin
    if (Water <> nil) and (Water.Shader <> nil) then
      Water.Shader.ReflectionActive := False;
    Exit;
  end;
  {$ENDIF}{$ENDIF}
  if (RCI.States.DrawState <> 1) or RCI.IgnoreMaterials or (Water = nil) or
    (Water.Quality < wrmHigh) or (RCI.DrawState = dsPrinting) or
    {$IFDEF CPUX86_64}{$IFDEF FPC}(vWaterQuadsRenderCount <= 0) or (FRenderChildren.Count <= 0) or{$ENDIF}{$ENDIF}
    not Water.Shader.GetGLSLEnable or not Water.Shader.GetGLFBOSupport then Exit;
  SavedCulling := RCI.VisibilityCulling;
  RCI.VisibilityCulling := vcObjectBased;
  SavedSort := RCI.ObjectsSorting;
  RCI.ObjectsSorting := osNone;
  FRenderStamp := FRenderStamp + 1;
  for I := FRenderChildren.Count - 1 downto 0 do
  begin
    Sector := TXSpaceSector(FRenderChildren.List^[I]);
    if (Sector.Count > 1) and (Sector.FRenderStamp <> FRenderStamp) then
    begin
      Sector.FRenderStamp := FRenderStamp;
      Sector.RenderChildrenLowLOD(RCI);
    end;
  end;
  if TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport then Shader := TXShadowMap(FParent).LightShader.GetShaderByID(-7) else Shader := nil;
  TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
  if Water.Quality = wrmUltra then
  begin
    if Shader <> nil then
    begin
      TXShadowMap(FParent).LightShader.PrepareShaderByID(-7);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
    RenderShaderLODPoolCollection(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
    if Shader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
    RenderMeshPoolCollection(RCI);
    if Shader <> nil then
    begin
      TXShadowMap(FParent).LightShader.PrepareShaderByID(-7);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
    RenderShaderLODPoolChildren(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
    if Shader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
    FExtraPools.ClearObjects;
    RenderImpPoolCollection(RCI);
  end
  else
  begin
    if Shader <> nil then
    begin
      TXShadowMap(FParent).LightShader.PrepareShaderByID(-7);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
    RenderShaderLODPoolCollection(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
    FNearPools.ClearObjects;
    RenderShaderLODPoolChildren(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
    if Shader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
    FExtraPools.ClearObjects;
    RenderImpPoolCollection(RCI);
  end;
  if FDeferredShaderPool <> nil then FDeferredShaderPool.Objects.Count := 0;
  if FReflectionPool <> nil then FReflectionPool.Objects.Count := 0;
  TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
  DoRenderSortObjList(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
  RCI.ObjectsSorting := SavedSort;
  RCI.VisibilityCulling := SavedCulling;
end;
{ @end $826770 }

{ @routine $826AD8 TXSpacePartition_DoRenderWaterMirrorTexture }
procedure TXSpacePartition.DoRenderWaterMirrorTexture(var RCI: TRenderContextInfo);
var
  Water: TXWaterManager;
  {$IFDEF FPC}{$IFDEF CPUX86_64}
  T0, T1: Int64;
  TrackPerf: Boolean;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if (GetPortSettings^.FastGraphicsMode >= 1) and (RCI.DrawState <> dsPrinting) then
  begin
    Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
    if (Water <> nil) and (Water.Shader <> nil) then
      Water.Shader.ReflectionActive := False;
    Exit;
  end;
  {$ENDIF}
  {$IFDEF CPUX86_64}
  if vWaterQuadsRenderCount <= 0 then Exit;
  Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
  if Water = nil then Exit;
  TrackPerf := (RCI.States.DrawState = 0) and (RCI.DrawState <> dsPrinting);
  if TrackPerf then QueryPerformanceCounter(T0);
  Water.RenderMirrorIfVisible(RCI);
  if TrackPerf then
  begin
    QueryPerformanceCounter(T1);
    gPerfWaterTicks := gPerfWaterTicks + (T1 - T0);
  end;
  {$ELSE}
  Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
  if Water.Shader.GetGLSLEnable and Water.Shader.GetGLFBOSupport then
  begin
    if TOSWSceneBuffer(RCI.Buffer).FFrameCount <> Water.LastFrame then
    begin
      Water.LastFrame := TOSWSceneBuffer(RCI.Buffer).FFrameCount;
      Water.Shader.DoRenderMirrorTexture(RCI);
    end
    else Water.Shader.ReflectionActive := False;
  end;
  {$ENDIF}
  {$ELSE}
  Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
  if Water.Shader.GetGLSLEnable and Water.Shader.GetGLFBOSupport then
  begin
    if TOSWSceneBuffer(RCI.Buffer).FFrameCount <> Water.LastFrame then
    begin
      Water.LastFrame := TOSWSceneBuffer(RCI.Buffer).FFrameCount;
      Water.Shader.DoRenderMirrorTexture(RCI);
    end
    else Water.Shader.ReflectionActive := False;
  end;
  {$ENDIF}
end;
{ @end $826AD8 }

{ @routine $826B30 TXSpacePartition_DoRenderWaterPool }
procedure TXSpacePartition.DoRenderWaterPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  Water: TXWaterManager;
  Child: TXSpaceChild;
  I, Y, X, J: Integer;
  Sector: TXSpaceSector;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  T0, T1: Int64;
  TrackPerf: Boolean;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if (Pool = nil) or (TXRenderPoolItem(Pool).Objects.Count <= 0) then Exit;
  TrackPerf := (RCI.States.DrawState = 0) and (RCI.DrawState <> dsPrinting);
  if TrackPerf then QueryPerformanceCounter(T0);
  {$ENDIF}{$ENDIF}
  Water := TXRenderTree(FParent.FParent).FTerrain.WaterManager;
  if not RCI.IgnoreMaterials and (Water <> nil) and (FVisible or (Water.Quality = wrmLow)) then
  begin
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@TOSWScene(RCI.Scene).CurrentBuffer.ModelViewMatrix);
    Water.DoWaterShaderApply(Self, RCI);
    if not Water.Shader.GetGLSLEnable or not Water.Shader.GetGLFBOSupport then glColor4f(1, 1, 1, 1);
    glBegin(4);
    if (Water.Quality > wrmMedium) and (RCI.DrawState <> dsPrinting) and Water.Shader.GetGLSLEnable and
       Water.Shader.GetGLFBOSupport then
    begin
      FRenderChildren.Count := 0;
      FRenderStamp := FRenderStamp + 1;
      for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
      begin
        Child := TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]);
        if Child.FSectors.Count > 0 then
        begin
          if Child.FSectors.Count < (FMaxColumn - FMinColumn) * (FMaxRow - FMinRow) then
          begin
            for J := 0 to Child.FSectors.Count - 1 do
            begin
              Sector := TXSpaceSector(Child.FSectors.List^[J]);
              if (Sector.Count > 1) and (Sector.FRenderStamp <> FRenderStamp) then
              begin
                FRenderChildren.Add(Sector);
                Sector.FRenderStamp := FRenderStamp;
              end;
            end;
          end
          else
            for Y := FMinRow to FMaxRow do
              for X := FMinColumn to FMaxColumn do
              begin
                Sector := FSectors[X, Y];
                if (Sector.Count > 0) and (Sector.FRenderStamp <> FRenderStamp) then
                begin
                  FRenderChildren.Add(Sector);
                  Sector.FRenderStamp := FRenderStamp;
                end;
              end;
        end;
        Child.FSceneObject.DoRender(RCI, True, True);
      end;
    end
    else
      for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
        TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]).FSceneObject.DoRender(RCI, True, True);
    glEnd;
    Water.DoWaterShaderUnApply(Self, RCI);
    glMatrixMode($1700);
    glPopMatrix;
  end;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if TrackPerf then
  begin
    QueryPerformanceCounter(T1);
    gPerfWaterTicks := gPerfWaterTicks + (T1 - T0);
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $826B30 }

{ @routine $826DF0 TXSpacePartition_DoRenderDecalPool }
procedure TXSpacePartition.DoRenderDecalPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  SavedDepthWrite: Boolean;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  ObjList: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (GetPortSettings^.FastGraphicsMode >= 2) and (RCI.DrawState <> dsPrinting) then
    Exit;
  {$ENDIF}{$ENDIF}
  SavedDepthWrite := RCI.States.DepthWriteMask;
  RCI.States.SetDepthWriteMask(False);
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  PoolItem.Material.Apply(RCI);
  if stagMultiTextured in RCI.States.ShaderOptions then PoolItem.Material.FShaderTextures.Apply(RCI);
  glTexParameterf($0DE1, $2802, $2900);
  glTexParameterf($0DE1, $2803, $2900);
  ObjList := PoolItem.Objects.List;
  for I := PoolItem.Objects.Count - 1 downto 0 do
    TXSpaceChild(ObjList^[I]).FSceneObject.Render(RCI);
  if stagMultiTextured in RCI.States.ShaderOptions then PoolItem.Material.FShaderTextures.UnApply(RCI);
  PoolItem.Material.UnApply(RCI);
  {$ELSE}
  with TXRenderPoolItem(Pool) do
  begin
    TOSWLibMaterial(Material).Apply(RCI);
    if stagMultiTextured in RCI.States.ShaderOptions then TOSWLibMaterial(Material).FShaderTextures.Apply(RCI);
    glTexParameterf($0DE1, $2802, $2900);
    glTexParameterf($0DE1, $2803, $2900);
  end;
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
    TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]).FSceneObject.Render(RCI);
  if stagMultiTextured in RCI.States.ShaderOptions then TXRenderPoolItem(Pool).Material.FShaderTextures.UnApply(RCI);
  TXRenderPoolItem(Pool).Material.UnApply(RCI);
  {$ENDIF}
  RCI.States.SetDepthWriteMask(SavedDepthWrite);
end;
{ @end $826DF0 }

{ @routine $826EB8 TXSpacePartition_DoRenderMeshPool }
procedure TXSpacePartition.DoRenderMeshPool(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  Planes: TFrustum;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  Actor: TXLODActor;
  ObjList: PPointerObjectList;
  Child: TXSpaceChild;
  ObjCount: Integer;
  {$IFNDEF LINUX}
  Mat: TOSWLibMaterial;
  SavedLibMat: Pointer;
  Obj: TXGameObject;
  PosPtr: PVector4f;
  MatPtr: PMatrix;
  CanInstance, UseCustomShader, AnyInstanced, AnyFallback, PoolBegun, TwoSided: Boolean;
  TexId, InstProgram: Cardinal;
  AlphaTest: Single;
  InstViewLoc, InstProjLoc, InstVertColLoc, InstCustColLoc: Integer;
  ActiveLightShader: TXLightShader;
  ActiveCustomShader: TXCustomShader;
  SubmitRes: TInstSubmitResult;
  StaticPrepCtx: TMeshPoolStaticPrepCtx;
  StaticSlot: PPreparedStaticInst;
  TriSum: Integer;
  {$ENDIF}
  {$ENDIF}
begin
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  ObjCount := PoolItem.Objects.Count;
  if ObjCount <= 0 then Exit;
  Actor := TXLODActor(PoolItem.Mesh);
  Mat := PoolItem.Material;
  Mat.Apply(RCI);
  Planes := RCI.Frustum.Planes;
  ObjList := PoolItem.Objects.List;
  {$IFNDEF LINUX}
  CanInstance := False;
  UseCustomShader := False;
  AnyInstanced := False;
  AnyFallback := False;
  PoolBegun := False;
  TexId := 0;
  AlphaTest := 0.0;
  TwoSided := False;
  InstProgram := 0;
  InstViewLoc := -1;
  InstProjLoc := -1;
  InstVertColLoc := -1;
  InstCustColLoc := -1;
  ActiveLightShader := nil;
  ActiveCustomShader := nil;
  if (Actor.NormalsOrientation = mnoDefault) and (not Actor.GotColors) then
  begin
    if (RCI.States.AppliedShader <> nil) and (RCI.States.AppliedShader is TXLightShader) then
    begin
      ActiveLightShader := TXLightShader(RCI.States.AppliedShader);
      ActiveCustomShader := ActiveLightShader.ActiveShader;
      if ActiveCustomShader <> nil then
      begin
        InstProgram := ActiveCustomShader.GetOrCreateInstancedProgram(InstViewLoc, InstProjLoc);
        if InstProgram <> 0 then
        begin
          UseCustomShader := True;
          CanInstance := True;
          InstVertColLoc := ActiveCustomShader.FInstEnvLocs[srVertexColor];
          InstCustColLoc := ActiveCustomShader.FInstCustColorLoc;
        end
        else if RCI.IgnoreMaterials and (not ActiveCustomShader.SupportsSkinning) then
          CanInstance := GpuInstancerIsAvailable;
      end
      else if RCI.IgnoreMaterials then
        CanInstance := GpuInstancerIsAvailable;
    end
    else if RCI.IgnoreMaterials or (RCI.States.AppliedShader = nil) then
      CanInstance := GpuInstancerIsAvailable;
  end;
  if CanInstance and (Mat <> nil) and (Mat.Material <> nil) then
  begin
    if (not Mat.Material.Texture.Disabled) and (Mat.Material.Texture.TextureHandle <> nil) then
      TexId := Mat.Material.Texture.TextureHandle.Handle;
    if Mat.Material.BlendingMode = bmAlphaTest50 then
      AlphaTest := 0.5
    else if Mat.Material.BlendingMode = bmAlphaTest100 then
      AlphaTest := 0.995;
    TwoSided := (Mat.Material.FaceCulling = fcNoCull);
  end;
  SavedLibMat := RCI.CurrentLibMaterial;
  if CanInstance then
    RCI.CurrentLibMaterial := Mat;
  if CanInstance and gPortSettings.MtInstancePrep and (ObjCount >= 128) and (FramePoolWorkerCount > 0) then
  begin
    GpuInstancerEnsureFrameReady;
    if Length(gPreparedStaticInsts) < ObjCount then
      SetLength(gPreparedStaticInsts, ObjCount + (ObjCount shr 2));
    StaticPrepCtx.Partition := Self;
    StaticPrepCtx.ObjList := ObjList;
    StaticPrepCtx.PrepBuf := PPreparedStaticInstArray(@gPreparedStaticInsts[0]);
    StaticPrepCtx.Planes := Planes;
    StaticPrepCtx.PartIsIdentity := IsPartitionIdentityMatrix(Self);
    StaticPrepCtx.IgnoreMaterials := RCI.IgnoreMaterials;
    StaticPrepCtx.UseCustomShader := UseCustomShader;
    FramePoolParallelFor(ObjCount, 32, @MeshPoolStaticPrepWorker, @StaticPrepCtx);

    TriSum := 0;
    StaticSlot := @gPreparedStaticInsts[ObjCount - 1];
    for I := ObjCount - 1 downto 0 do
    begin
      case StaticSlot^.Status of
        psReady:
          begin
            if GpuInstancerSubmitStaticMeshEx(
                 StaticSlot^.Mesh, 0, StaticSlot^.MeshFrame, RCI.CurrentLibMaterial,
                 TexId, AlphaTest, TwoSided, StaticSlot^.WantVertColors,
                 StaticSlot^.HasCustColor, StaticSlot^.FinalMat, StaticSlot^.CustColor) then
            begin
              AnyInstanced := True;
              Inc(vMeshPoolRenderCount);
              TriSum := TriSum + StaticSlot^.TriCount;
            end
            else
            begin
              Child := TXSpaceChild(ObjList^[I]);
              Obj := TXGameObject(Child.FSceneObject);
              if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
                MatPtr := Obj.FAbsoluteMatrix
              else
                MatPtr := Obj.AbsoluteMatrixAsAddress;
              SubmitRes := TrySubmitProxyForInstancing(
                RCI, Obj.FActor, MatPtr^, Child.FViewDistance,
                UseCustomShader, TexId, AlphaTest, TwoSided, False, XYZWHmgVector, True);
              if SubmitRes = isrSubmitted then
              begin
                AnyInstanced := True;
                Inc(vMeshPoolRenderCount);
              end
              else if SubmitRes <> isrSkipped then
              begin
                AnyFallback := True;
                if not PoolBegun then
                begin
                  PoolBegun := True;
                  Actor.MeshObjectsLibrary.ClearEffects;
                  Actor.BeginPoolRenderDrawArrays(RCI, ObjCount);
                end;
                Obj.DoRenderMeshPool(RCI, Child.FViewDistance);
              end;
            end;
          end;
        psSkipped: ;
      else
        begin
          Child := TXSpaceChild(ObjList^[I]);
          if (not (ocAbsoluteMatrix in Child.FSceneObject.FChanges)) and (Child.FSceneObject.FAbsoluteMatrix <> nil) then
            PosPtr := @Child.FSceneObject.FAbsoluteMatrix^[3]
          else
            PosPtr := Child.FSceneObject.AbsolutePositionAsAddress;
          if Child.FCachedInsideFrustum or IsPointClipped(PosPtr^, Planes) then
          begin
            if Child.FIsGameObject then
            begin
              Obj := TXGameObject(Child.FSceneObject);
              if Obj.FActive and CanInstanceObjEffects(Obj) and (Obj.FActor <> nil) and
                 ((Obj.GetCount <= 1) or (Obj.FActor.FMasterObject = nil) or
                  (Child.FViewDistance >= Obj.FActor.FMasterObject.MeshChildPoolMaxDist2) or
                  (Obj.FActor.FMasterObject.MeshChildPooled = poNone)) then
              begin
                if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
                  MatPtr := Obj.FAbsoluteMatrix
                else
                  MatPtr := Obj.AbsoluteMatrixAsAddress;
                SubmitRes := TrySubmitProxyForInstancing(
                  RCI, Obj.FActor, MatPtr^, Child.FViewDistance,
                  UseCustomShader, TexId, AlphaTest, TwoSided, False, XYZWHmgVector, True);
                if SubmitRes = isrSubmitted then
                begin
                  AnyInstanced := True;
                  Inc(vMeshPoolRenderCount);
                  Dec(StaticSlot);
                  Continue;
                end
                else if SubmitRes = isrSkipped then
                begin
                  Dec(StaticSlot);
                  Continue;
                end;
              end;
              AnyFallback := True;
            end;
            if not PoolBegun then
            begin
              PoolBegun := True;
              Actor.MeshObjectsLibrary.ClearEffects;
              Actor.BeginPoolRenderDrawArrays(RCI, ObjCount);
            end;
            TXGameObject(Child.FSceneObject).DoRenderMeshPool(RCI, Child.FViewDistance);
          end;
        end;
      end;
      Dec(StaticSlot);
    end;
    if TriSum > 0 then
      vMeshesTriangleCount := vMeshesTriangleCount + TriSum;
  end
  else
  for I := ObjCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ObjList^[I]);
    if (not (ocAbsoluteMatrix in Child.FSceneObject.FChanges)) and (Child.FSceneObject.FAbsoluteMatrix <> nil) then
      PosPtr := @Child.FSceneObject.FAbsoluteMatrix^[3]
    else
      PosPtr := Child.FSceneObject.AbsolutePositionAsAddress;
    if Child.FCachedInsideFrustum or IsPointClipped(PosPtr^, Planes) then
    begin
      if CanInstance and Child.FIsGameObject then
      begin
        Obj := TXGameObject(Child.FSceneObject);
        if Obj.FActive and CanInstanceObjEffects(Obj) and (Obj.FActor <> nil) and
           ((Obj.GetCount <= 1) or (Obj.FActor.FMasterObject = nil) or
            (Child.FViewDistance >= Obj.FActor.FMasterObject.MeshChildPoolMaxDist2) or
            (Obj.FActor.FMasterObject.MeshChildPooled = poNone)) then
        begin
          if (not (ocAbsoluteMatrix in Obj.FChanges)) and (Obj.FAbsoluteMatrix <> nil) then
            MatPtr := Obj.FAbsoluteMatrix
          else
            MatPtr := Obj.AbsoluteMatrixAsAddress;
          SubmitRes := TrySubmitProxyForInstancing(
            RCI, Obj.FActor, MatPtr^, Child.FViewDistance,
            UseCustomShader, TexId, AlphaTest, TwoSided, False, XYZWHmgVector, True);
          if SubmitRes = isrSubmitted then
          begin
            AnyInstanced := True;
            Inc(vMeshPoolRenderCount);
            Continue;
          end
          else if SubmitRes = isrSkipped then
            Continue;
        end;
        AnyFallback := True;
      end;
      if not PoolBegun then
      begin
        PoolBegun := True;
        Actor.MeshObjectsLibrary.ClearEffects;
        Actor.BeginPoolRenderDrawArrays(RCI, ObjCount);
      end;
      TXGameObject(Child.FSceneObject).DoRenderMeshPool(RCI, Child.FViewDistance);
    end;
  end;
  if CanInstance then
    RCI.CurrentLibMaterial := SavedLibMat;
  if PoolBegun then
  begin
    Actor.MeshObjectsLibrary.DoApplyEffects(RCI);
    Actor.EndPoolRenderDrawArrays(RCI);
    Actor.MeshObjectsLibrary.DoUnApplyEffects(RCI);
  end;
  if AnyInstanced then
  begin
    if AnyFallback and (not RCI.IgnoreMaterials) and (Mat <> nil) and (Mat.Material <> nil) then
      Mat.Material.ApplyFaceProperties(RCI);
    if UseCustomShader then
    begin
      ActiveCustomShader.UploadInstancedUniforms(RCI, ActiveLightShader.Environment);
      GpuInstancerFlushWithCustomProgram(
        InstProgram, InstViewLoc, InstProjLoc,
        RCI.IgnoreMaterials, InstVertColLoc, InstCustColLoc);
    end
    else
      GpuInstancerFlushBatches(RCI.IgnoreMaterials);
    vMeshesRenderCount := vMeshesRenderCount + GpuInstancerGetLastStaticFlushBatches;
  end;
  {$ELSE}
  Actor.MeshObjectsLibrary.ClearEffects;
  Actor.BeginPoolRenderDrawArrays(RCI, ObjCount);
  for I := ObjCount - 1 downto 0 do
  begin
    Child := TXSpaceChild(ObjList^[I]);
    if Child.FCachedInsideFrustum or
       IsPointClipped(Child.FSceneObject.AbsolutePositionAsAddress^, Planes) then
      TXGameObject(Child.FSceneObject).DoRenderMeshPool(RCI, Child.FViewDistance);
  end;
  Actor.MeshObjectsLibrary.DoApplyEffects(RCI);
  Actor.EndPoolRenderDrawArrays(RCI);
  Actor.MeshObjectsLibrary.DoUnApplyEffects(RCI);
  {$ENDIF}
  Mat.UnApply(RCI);
  {$ELSE}
  TXRenderPoolItem(Pool).Material.Apply(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.ClearEffects;
  TXLODActor(TXRenderPoolItem(Pool).Mesh).BeginPoolRenderDrawArrays(RCI, TXRenderPoolItem(Pool).Objects.Count);
  Planes := RCI.Frustum.Planes;
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
    with TXSpaceChild(TXRenderPoolItem(Pool).Objects.List^[I]) do
      if TXSpaceSector(FSectors.List^[0]).FInsideFrustum or
         (IsPointClipped(FSceneObject.AbsolutePositionAsAddress^, Planes) = True) then
        TXGameObject(FSceneObject).DoRenderMeshPool(RCI, FViewDistance);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.DoApplyEffects(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).EndPoolRenderDrawArrays(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.DoUnApplyEffects(RCI);
  TXRenderPoolItem(Pool).Material.UnApply(RCI);
  {$ENDIF}
end;
{ @end $826EB8 }

{ @routine $826F88 TXSpacePartition_RenderMeshPool }
procedure TXSpacePartition.RenderMeshPool(var RCI: TRenderContextInfo; Pool: TXRenderPoolItem);
begin
  Pool.RenderCallback(RCI, Pool);
  Pool.Objects.Count := 0;
end;
{ @end $826F88 }

{ @routine $826FA0 TXSpacePartition_RenderMeshPoolCollection }
procedure TXSpacePartition.RenderMeshPoolCollection(var RCI: TRenderContextInfo);
var
  I: Integer;
  Pool: TXRenderPoolItem;
  SavedShader, Shader: TXCustomShader;
  SavedTarget: TXShaderTarget;
  SavedID: Integer;
  {$IFDEF FPC}
  LightShader: TXLightShader;
  {$ENDIF}
begin
  vMeshPoolTotalCount := FNearPools.Items.Count;
  {$IFDEF FPC}
  if not HasAnyPoolObjects(FNearPools) then Exit;
  LightShader := TXShadowMap(FParent).LightShader;
  {$ENDIF}
  SavedShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetAppliedShader;
  SavedID := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID;
  SavedTarget := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderTarget;
  if SavedShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.Enabled and {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetGLSLSupport then
    Shader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(-7)
  else Shader := nil;
  if Shader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(-7);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
  FVisibleIndices.SetCount(0);
  FVisibleChildren.Count := 0;
  if FNearPools.Items.Count > FVisibleIndices.FGrowthDelta then
  begin
    FVisibleIndices.FGrowthDelta := FNearPools.Items.Count;
    FVisibleChildren.GrowthDelta := FVisibleIndices.FGrowthDelta;
  end;
  for I := FNearPools.Items.Count - 1 downto 0 do
    if TXRenderPoolItem(FNearPools.Items.List^[I]).Objects.Count > 0 then
    begin
      vMeshPoolCount := vMeshPoolCount + 1;
      Pool := TXRenderPoolItem(FNearPools.Items.List^[I]);
      if Pool.RenderData = 0 then
      begin
        Pool.RenderCallback(RCI, Pool);
        Pool.Objects.Count := 0;
      end
      else
      begin
        FVisibleChildren.Add(Pool);
        FVisibleIndices.Add(Pool.RenderData);
      end;
    end;
  if FVisibleIndices.Count > 0 then
  begin
    if FVisibleIndices.Count > 1 then
      FastQuickSortLists(0, FVisibleIndices.Count - 1, FVisibleIndices, FVisibleChildren);
    for I := FVisibleChildren.Count - 1 downto 0 do
    begin
      Pool := TXRenderPoolItem(FVisibleChildren.List^[I]);
      if Pool.RenderData < 100 then
      begin
        Pool.RenderCallback(RCI, Pool);
        Pool.Objects.Count := 0;
      end
      else if Pool.RenderData = 100 then FOverlayPool := Pool
      else if Pool.RenderData = 200 then FReflectionPool := Pool;
    end;
  end;
  if Shader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if SavedShader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID := SavedID;
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
end;
{ @end $826FA0 }

{ @routine $82720C TXSpacePartition_DoRenderMatPoolChild }
procedure TXSpacePartition.DoRenderMatPoolChild(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  MaterialApplied: Boolean;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  Mat: TOSWLibMaterial;
  ObjList: PPointerObjectList;
  ObjCount: Integer;
  {$IFNDEF LINUX}
  Obj: TXGameObject;
  MatPtr: PMatrix;
  PosPtr: PVector4f;
  CanInstance, UseCustomShader, UseSkinnedInstancing, AnyInstanced, AnySkinnedInstanced, AnyFallback, TwoSided, HasCustColor, BindUV: Boolean;
  HasDynUniforms, HasDefaultCustColor, DispatchHighlights, DecoupleActive: Boolean;
  TexId, InstProgram, InstSkinnedProgram: Cardinal;
  AlphaTest, CamProjScale, TimeFactor, Dist2, DX, DY, DZ: Single;
  DecoupleRenderTime: Double;
  InstViewLoc, InstProjLoc, InstVertColLoc, InstCustColLoc, InstCustColIdx: Integer;
  InstBoneTexLoc, InstBoneTexInvSizeLoc, FlushedBatches, TotalVisSkinned: Integer;
  ActiveLightShader: TXLightShader;
  ActiveCustomShader: TXCustomShader;
  IntervalOwnerMaster: TXLODActor;
  DynItems: TPersistentObjectListAccess;
  DynU: TXDynamicUniform;
  ShaderU: TXShaderUniform;
  CustColor, DefaultCustColor: TVector;
  SubmitRes: TInstSubmitResult;
  ProgressTimes: TProgressTimes;
  WorkMat: TMatrix;
  PrepCtx: TMatPoolSkinnedPrepCtx;
  BakeCtx: TParallelBoneBakeCtx;
  PrepSlot: PPreparedSkinnedInst;
  BakeGen, BakeHash: Cardinal;
  SlotSkinned, LastEnsuredSkinned: TSkinnedMeshObject;
  SlotFrame, SlotFollowing, SlotQuant, PoseRow, TriCount: Integer;
  TriSum, BoneSum, LerpCnt, NonLerpCnt: Integer;
  W, PendingBakeCount, TotalBakeFloats, BakeIdx, CandIdx, K: Integer;
  AnyPoseMiss, Submitted, BillOk: Boolean;

  procedure SubmitChildObjSerial(AObj: TXGameObject);
  begin
    if (UseSkinnedInstancing or CanInstance) and CanInstanceObjEffects(AObj) and (AObj.FActor <> nil) then
    begin
      if not AObj.FActive then
        AObj.SyncInactiveForMatPool(ProgressTimes);
      IntervalOwnerMaster := nil;
      if (not AObj.FActive) and (AObj.FParent <> nil) and (AObj.FParent is TXGameObject) and
         (TXGameObject(AObj.FParent).FActor <> nil) then
        IntervalOwnerMaster := TXGameObject(AObj.FParent).FActor.FMasterObject;
      HasCustColor := False;
      CustColor := XYZWHmgVector;
      SubmitRes := isrFallback;
      if not HasDynUniforms then
      begin
        if (not (ocAbsoluteMatrix in AObj.FChanges)) and (AObj.FAbsoluteMatrix <> nil) then
          MatPtr := AObj.FAbsoluteMatrix
        else
          MatPtr := AObj.AbsoluteMatrixAsAddress;
        WorkMat := MatPtr^;
        PosPtr := @WorkMat[3];
        DX := RCI.CameraPosition[0] - PosPtr^[0];
        DY := RCI.CameraPosition[1] - PosPtr^[1];
        DZ := RCI.CameraPosition[2] - PosPtr^[2];
        Dist2 := DX * DX + DY * DY + DZ * DZ;
        if DecoupleActive then
          ApplyVisualDecouplePosOffset(AObj, WorkMat, DecoupleRenderTime);
        if UseSkinnedInstancing then
          SubmitRes := TrySubmitSkinnedProxyForInstancing(
            RCI, AObj.FActor, WorkMat, Dist2, False, CustColor, CamProjScale, TimeFactor,
            TexId, AlphaTest, IsGameObjectIdleStanding(AObj, AObj.FActor), TotalVisSkinned, IntervalOwnerMaster)
        else
          SubmitRes := TrySubmitProxyForInstancing(
            RCI, AObj.FActor, WorkMat, Dist2,
            UseCustomShader, TexId, AlphaTest, TwoSided, False, CustColor);
      end
      else if (UseSkinnedInstancing or UseCustomShader) and (ActiveCustomShader <> nil) then
      begin
        if AObj.DynamicUniforms <> nil then
          DynItems := TPersistentObjectListAccess(AObj.DynamicUniforms.FItems)
        else
          DynItems := nil;
        if (DynItems <> nil) and (DynItems.FCount > 0) then
        begin
          if (DynItems.FCount = 1) and (InstCustColIdx >= 0) then
          begin
            DynU := TXDynamicUniform(DynItems.FList^[0]);
            if DynU.UniformIndex = InstCustColIdx then
            begin
              HasCustColor := True;
              CustColor := DynU.Components[0];
              if (not (ocAbsoluteMatrix in AObj.FChanges)) and (AObj.FAbsoluteMatrix <> nil) then
                MatPtr := AObj.FAbsoluteMatrix
              else
                MatPtr := AObj.AbsoluteMatrixAsAddress;
              WorkMat := MatPtr^;
              PosPtr := @WorkMat[3];
              DX := RCI.CameraPosition[0] - PosPtr^[0];
              DY := RCI.CameraPosition[1] - PosPtr^[1];
              DZ := RCI.CameraPosition[2] - PosPtr^[2];
              Dist2 := DX * DX + DY * DY + DZ * DZ;
              if DecoupleActive then
                ApplyVisualDecouplePosOffset(AObj, WorkMat, DecoupleRenderTime);
              if UseSkinnedInstancing then
                SubmitRes := TrySubmitSkinnedProxyForInstancing(
                  RCI, AObj.FActor, WorkMat, Dist2, HasCustColor, CustColor, CamProjScale, TimeFactor,
                  TexId, AlphaTest, IsGameObjectIdleStanding(AObj, AObj.FActor), TotalVisSkinned, IntervalOwnerMaster)
              else
                SubmitRes := TrySubmitProxyForInstancing(
                  RCI, AObj.FActor, WorkMat, Dist2,
                  UseCustomShader, TexId, AlphaTest, TwoSided, HasCustColor, CustColor);
            end;
          end;
        end
        else if InstCustColIdx >= 0 then
        begin
          HasCustColor := HasDefaultCustColor;
          CustColor := DefaultCustColor;
          if (not (ocAbsoluteMatrix in AObj.FChanges)) and (AObj.FAbsoluteMatrix <> nil) then
            MatPtr := AObj.FAbsoluteMatrix
          else
            MatPtr := AObj.AbsoluteMatrixAsAddress;
          WorkMat := MatPtr^;
          PosPtr := @WorkMat[3];
          DX := RCI.CameraPosition[0] - PosPtr^[0];
          DY := RCI.CameraPosition[1] - PosPtr^[1];
          DZ := RCI.CameraPosition[2] - PosPtr^[2];
          Dist2 := DX * DX + DY * DY + DZ * DZ;
          if DecoupleActive then
            ApplyVisualDecouplePosOffset(AObj, WorkMat, DecoupleRenderTime);
          if UseSkinnedInstancing then
            SubmitRes := TrySubmitSkinnedProxyForInstancing(
              RCI, AObj.FActor, WorkMat, Dist2, HasCustColor, CustColor, CamProjScale, TimeFactor,
              TexId, AlphaTest, IsGameObjectIdleStanding(AObj, AObj.FActor), TotalVisSkinned, IntervalOwnerMaster)
          else
            SubmitRes := TrySubmitProxyForInstancing(
              RCI, AObj.FActor, WorkMat, Dist2,
              UseCustomShader, TexId, AlphaTest, TwoSided, HasCustColor, CustColor);
        end;
      end;
      if SubmitRes = isrSubmitted then
      begin
        if DispatchHighlights then
          DispatchInstancedHighlightEffects(AObj);
        if UseSkinnedInstancing then AnySkinnedInstanced := True
        else AnyInstanced := True;
        Exit;
      end
      else if SubmitRes = isrSkipped then
        Exit;
      AnyFallback := True;
      GpuInstancerRecordFallback;
    end;
    AObj.DoRenderMatPool(RCI);
  end;
  {$ENDIF}
  {$ENDIF}
begin
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  Mat := PoolItem.Material;
  RCI.CurrentLibMaterial := Mat;
  if not RCI.IgnoreMaterials then
  begin
    MaterialApplied := True;
    Mat.Apply(RCI);
    if stagMultiTextured in RCI.States.ShaderOptions then Mat.FShaderTextures.Apply(RCI);
  end
  else if (Mat.Material.BlendingMode = bmAlphaTest50) or (Mat.Material.BlendingMode = bmAlphaTest100) then
  begin
    MaterialApplied := True;
    Mat.Apply(RCI);
  end
  else
  begin
    MaterialApplied := False;
    RCI.States.UnSetGLState(stAlphaTest);
  end;
  ObjCount := PoolItem.Objects.Count;
  ObjList := PoolItem.Objects.List;
  vMatPoolRenderCount := vMatPoolRenderCount + ObjCount;
  {$IFNDEF LINUX}
  CanInstance := False;
  UseCustomShader := False;
  UseSkinnedInstancing := False;
  AnyInstanced := False;
  AnySkinnedInstanced := False;
  AnyFallback := False;
  TexId := 0;
  AlphaTest := 0.0;
  TwoSided := False;
  BindUV := not RCI.IgnoreMaterials;
  CamProjScale := 2800.0;
  InstProgram := 0;
  InstSkinnedProgram := 0;
  InstViewLoc := -1;
  InstProjLoc := -1;
  InstVertColLoc := -1;
  InstCustColLoc := -1;
  InstCustColIdx := -1;
  InstBoneTexLoc := -1;
  InstBoneTexInvSizeLoc := -1;
  ActiveLightShader := nil;
  ActiveCustomShader := nil;
  if ObjCount >= 2 then
  begin
    if (RCI.States.AppliedShader <> nil) and (RCI.States.AppliedShader is TXLightShader) then
    begin
      ActiveLightShader := TXLightShader(RCI.States.AppliedShader);
      ActiveCustomShader := ActiveLightShader.ActiveShader;
      if ActiveCustomShader <> nil then
      begin
        if ActiveCustomShader.SupportsSkinning then
        begin
          if gPortSettings.GpuSkinnedInstancing then
          begin
            InstSkinnedProgram := ActiveCustomShader.GetOrCreateInstancedSkinnedProgram(
              InstViewLoc, InstProjLoc, InstBoneTexLoc, InstBoneTexInvSizeLoc);
            if InstSkinnedProgram <> 0 then
            begin
              UseSkinnedInstancing := True;
              InstCustColIdx := ActiveCustomShader.FInstSkinnedCustColorUniformIdx;
              InstCustColLoc := ActiveCustomShader.FInstSkinnedCustColorLoc;
              if not RCI.IgnoreMaterials then
                CamProjScale := GpuInstancerGetCameraProjScale(RCI.ViewPortSize.cy)
              else
                CamProjScale := GpuInstancerGetCachedCameraProjScale;
              if (Mat <> nil) and (Mat.Material <> nil) and
                 ((Mat.Material.BlendingMode = bmAlphaTest50) or (Mat.Material.BlendingMode = bmAlphaTest100)) then
                BindUV := True;
            end;
          end;
        end
        else
        begin
          InstProgram := ActiveCustomShader.GetOrCreateInstancedProgram(InstViewLoc, InstProjLoc);
          if InstProgram <> 0 then
          begin
            UseCustomShader := True;
            CanInstance := True;
            InstVertColLoc := ActiveCustomShader.FInstEnvLocs[srVertexColor];
            InstCustColIdx := ActiveCustomShader.FInstCustColorUniformIdx;
            InstCustColLoc := ActiveCustomShader.FInstCustColorLoc;
          end
          else if RCI.IgnoreMaterials then
            CanInstance := GpuInstancerIsAvailable;
        end;
      end
      else if RCI.IgnoreMaterials then
        CanInstance := GpuInstancerIsAvailable;
    end
    else if RCI.IgnoreMaterials or (RCI.States.AppliedShader = nil) then
      CanInstance := GpuInstancerIsAvailable;
  end;
  if (CanInstance or UseSkinnedInstancing) and (Mat <> nil) and (Mat.Material <> nil) then
  begin
    if (not Mat.Material.Texture.Disabled) and (Mat.Material.Texture.TextureHandle <> nil) then
      TexId := Mat.Material.Texture.TextureHandle.Handle;
    if Mat.Material.BlendingMode = bmAlphaTest50 then
      AlphaTest := 0.5
    else if Mat.Material.BlendingMode = bmAlphaTest100 then
      AlphaTest := 0.995;
    TwoSided := (Mat.Material.FaceCulling = fcNoCull);
  end;
  HasDynUniforms := stagDynamicUniforms in RCI.States.ShaderOptions;
  HasDefaultCustColor := False;
  DefaultCustColor := XYZWHmgVector;
  if HasDynUniforms and (ActiveCustomShader <> nil) and (InstCustColIdx >= 0) then
  begin
    ShaderU := ActiveCustomShader.GetUniformByIndex(InstCustColIdx);
    if ShaderU <> nil then
    begin
      HasDefaultCustColor := True;
      DefaultCustColor := ShaderU.Value[0];
    end;
  end;
  DispatchHighlights := (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0);
  TotalVisSkinned := 0;
  if UseSkinnedInstancing then
  begin
    TotalVisSkinned := GpuInstancerGetVisibleSkinnedUnitCount;
    if ObjCount > TotalVisSkinned then
      TotalVisSkinned := ObjCount;
  end;
  if UseSkinnedInstancing and (ActiveManager <> nil) then
    TimeFactor := ActiveManager.GetCurrentIntervalFactor
  else
    TimeFactor := 1.0;
  if (Scene <> nil) and (Scene.Cadencer <> nil) then
    ProgressTimes := TOSWCadencer(Scene.Cadencer).GetProgressTimes
  else
  begin
    ProgressTimes.DeltaTime := 0;
    ProgressTimes.NewTime := 0;
  end;
  DecoupleActive := gSimDecoupleActive and (not RCI.IgnoreMaterials) and (RCI.DrawState <> dsPrinting);
  DecoupleRenderTime := gSimDecoupleRenderTime;
  if UseSkinnedInstancing and gPortSettings.MtInstancePrep and (ObjCount >= 128) and (FramePoolWorkerCount > 0) then
  begin
    GpuInstancerEnsureFrameReady;
    if Length(gMatPoolPrepBuf) < ObjCount then
      SetLength(gMatPoolPrepBuf, ObjCount + (ObjCount shr 2));
    PrepCtx.Partition := Self;
    PrepCtx.ObjList := ObjList;
    PrepCtx.PrepBuf := PPreparedSkinnedInstArray(@gMatPoolPrepBuf[0]);
    PrepCtx.Frustum := RCI.Frustum;
    PrepCtx.SavedCulling := vcNone;
    PrepCtx.PartIsIdentity := IsPartitionIdentityMatrix(Self);
    PrepCtx.IgnoreMaterials := RCI.IgnoreMaterials;
    PrepCtx.IsPrinting := (RCI.DrawState = dsPrinting);
    PrepCtx.HasDynUniforms := HasDynUniforms;
    PrepCtx.InstCustColIdx := InstCustColIdx;
    PrepCtx.HasDefaultCustColor := HasDefaultCustColor;
    PrepCtx.DispatchHighlights := DispatchHighlights;
    PrepCtx.DefaultCustColor := DefaultCustColor;
    PrepCtx.ProjScale := CamProjScale;
    PrepCtx.TimeFactor := TimeFactor;
    PrepCtx.AnimDetailMode := gPortSettings.AnimDetailMode;
    PrepCtx.UnitLodMode := gPortSettings.UnitLodMode;
    PrepCtx.FastGraphicsMode := gPortSettings.FastGraphicsMode;
    PrepCtx.TotalVisibleSkinned := TotalVisSkinned;
    PrepCtx.AutoSkinnedLod := gPortSettings.AutoSkinnedLod;
    PrepCtx.DecoupleActive := DecoupleActive;
    PrepCtx.DecoupleRenderTime := DecoupleRenderTime;
    if DecoupleActive then
      PrepCtx.DecoupleExtraAnimSec := gSimDecoupleExtraAnimSec
    else
      PrepCtx.DecoupleExtraAnimSec := 0.0;
    PrepCtx.ProgressTimes := ProgressTimes;
    PrepCtx.CamPos := RCI.CameraPosition;
    FillChar(PrepCtx.WorkerHasMiss, SizeOf(PrepCtx.WorkerHasMiss), 0);
    FramePoolParallelFor(ObjCount, 32, @MatPoolChildSkinnedPrepWorker, @PrepCtx);

    AnyPoseMiss := False;
    for W := 0 to FRAME_POOL_MAX_WORKERS do
      if PrepCtx.WorkerHasMiss[W] <> 0 then
      begin
        AnyPoseMiss := True;
        Break;
      end;

    if AnyPoseMiss then
    begin
      Inc(gPendingBakeHashGen);
      if gPendingBakeHashGen = 0 then
      begin
        FillChar(gPendingBakeHash, SizeOf(gPendingBakeHash), 0);
        gPendingBakeHashGen := 1;
      end;
      BakeGen := gPendingBakeHashGen;
      PendingBakeCount := 0;
      TotalBakeFloats := 0;
      LastEnsuredSkinned := nil;

      PrepSlot := @gMatPoolPrepBuf[0];
      for I := 0 to ObjCount - 1 do
      begin
        if (PrepSlot^.Status = psReady) and (PrepSlot^.PoseRow < 0) and (not PrepSlot^.UseBillboard) then
        begin
          SlotSkinned := PrepSlot^.Skinned;
          SlotFrame := PrepSlot^.Frame;
          SlotFollowing := PrepSlot^.Following;
          SlotQuant := PrepSlot^.QuantStep;
          BakeHash := Cardinal((PtrUInt(SlotSkinned) shr 6) and $FFFF) xor
            (Cardinal(SlotFrame) * $9E3779B9) xor
            (Cardinal(SlotFollowing) * $85EBCA6B) xor
            (Cardinal(SlotQuant) * $C2B2AE35);
          BakeHash := (BakeHash xor (BakeHash shr 16)) and PENDING_BAKE_HASH_MASK;
          BakeIdx := -1;
          while gPendingBakeHash[BakeHash].Gen = BakeGen do
          begin
            CandIdx := gPendingBakeHash[BakeHash].BakeIdx;
            if (gPendingBoneBakes[CandIdx].Skinned = SlotSkinned) and
               (gPendingBoneBakes[CandIdx].Frame = SlotFrame) and
               (gPendingBoneBakes[CandIdx].Following = SlotFollowing) and
               (gPendingBoneBakes[CandIdx].QuantStep = SlotQuant) then
            begin
              BakeIdx := CandIdx;
              Break;
            end;
            BakeHash := (BakeHash + 1) and PENDING_BAKE_HASH_MASK;
          end;
          if (BakeIdx < 0) and (PendingBakeCount < GPU_BONE_ATLAS_MAX_ROWS) then
          begin
            BakeIdx := PendingBakeCount;
            Inc(PendingBakeCount);
            if PendingBakeCount > Length(gPendingBoneBakes) then
              SetLength(gPendingBoneBakes, PendingBakeCount + 256);
            if SlotSkinned <> LastEnsuredSkinned then
            begin
              LastEnsuredSkinned := SlotSkinned;
              EnsureSkinnedBoneMatricesReady(SlotSkinned);
            end;
            gPendingBoneBakes[BakeIdx].Skinned := SlotSkinned;
            gPendingBoneBakes[BakeIdx].BoneCount := PrepSlot^.BoneCount;
            gPendingBoneBakes[BakeIdx].Frame := SlotFrame;
            gPendingBoneBakes[BakeIdx].Following := SlotFollowing;
            gPendingBoneBakes[BakeIdx].QuantStep := SlotQuant;
            gPendingBoneBakes[BakeIdx].MatOffset := TotalBakeFloats;
            gPendingBoneBakes[BakeIdx].PoseRow := -1;
            gPendingBoneBakes[BakeIdx].Ok := False;
            TotalBakeFloats := TotalBakeFloats + PrepSlot^.BoneCount * 12;
            gPendingBakeHash[BakeHash].Gen := BakeGen;
            gPendingBakeHash[BakeHash].BakeIdx := BakeIdx;
          end;
          PrepSlot^.BakeIdx := BakeIdx;
        end;
        Inc(PrepSlot);
      end;

      if PendingBakeCount > 0 then
      begin
        if TotalBakeFloats > Length(gPendingBoneBakeMats) then
          SetLength(gPendingBoneBakeMats, TotalBakeFloats + (TotalBakeFloats shr 2) + 4096);
        BakeCtx.Bakes := PPendingBoneBakeArray(@gPendingBoneBakes[0]);
        BakeCtx.BakeMats := PSingleFlatArray(@gPendingBoneBakeMats[0]);
        if gPortSettings.MtInstancePrep and (PendingBakeCount >= 8) then
          FramePoolParallelFor(PendingBakeCount, 4, @ParallelBoneBakeWorker, @BakeCtx)
        else
          ParallelBoneBakeWorker(0, PendingBakeCount, 0, @BakeCtx);

        for K := 0 to PendingBakeCount - 1 do
          if gPendingBoneBakes[K].Ok then
            gPendingBoneBakes[K].PoseRow := GpuInstancerUploadPrecomputedBonePose3x4(
              gPendingBoneBakes[K].Skinned,
              gPendingBoneBakes[K].Frame,
              gPendingBoneBakes[K].Following,
              gPendingBoneBakes[K].QuantStep,
              gPendingBoneBakes[K].BoneCount,
              @gPendingBoneBakeMats[gPendingBoneBakes[K].MatOffset])
          else
            gPendingBoneBakes[K].PoseRow := -1;
      end;
    end;

    TriSum := 0;
    BoneSum := 0;
    LerpCnt := 0;
    NonLerpCnt := 0;
    PrepSlot := @gMatPoolPrepBuf[ObjCount - 1];
    for I := ObjCount - 1 downto 0 do
    begin
      case PrepSlot^.Status of
        psReady:
          begin
            SlotSkinned := PrepSlot^.Skinned;
            SlotFrame := PrepSlot^.Frame;
            SlotFollowing := PrepSlot^.Following;
            SlotQuant := PrepSlot^.QuantStep;
            BillOk := False;
            if PrepSlot^.UseBillboard then
            begin
              BillOk := GpuInstancerSubmitSkinnedBillboardCached(
                SlotSkinned, 0, TexId, PrepSlot^.ModelMat,
                PrepSlot^.HasCustColor, PrepSlot^.CustColor);
              if not BillOk then
              begin
                PoseRow := GpuInstancerLookupBonePose(SlotSkinned, SlotFrame, SlotFollowing, SlotQuant);
                BillOk := GpuInstancerSubmitSkinnedBillboard(
                  SlotSkinned, 0, TexId, AlphaTest, PoseRow,
                  PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor);
              end;
            end;
            if BillOk then
              Submitted := True
            else
            begin
              PoseRow := PrepSlot^.PoseRow;
              if (PoseRow < 0) and (PrepSlot^.BakeIdx >= 0) then
                PoseRow := gPendingBoneBakes[PrepSlot^.BakeIdx].PoseRow;
              if PoseRow >= 0 then
              begin
                Submitted := GpuInstancerSubmitSkinnedMesh(
                  SlotSkinned, 0, PrepSlot^.LodLevel, PoseRow,
                  PrepSlot^.HasCustColor, PrepSlot^.ModelMat, PrepSlot^.CustColor, TriCount);
                if Submitted then
                begin
                  TriSum := TriSum + TriCount;
                  BoneSum := BoneSum + PrepSlot^.BoneCount;
                  if SlotQuant > 0 then
                    Inc(LerpCnt)
                  else
                    Inc(NonLerpCnt);
                end;
              end
              else
              begin
                Submitted := PrepSlot^.Master.SubmitPreparedSkinnedInstanced(
                  SlotSkinned, PrepSlot^.BoneCount, PrepSlot^.LodLevel,
                  SlotFrame, SlotFollowing, SlotQuant,
                  PrepSlot^.ModelMat, PrepSlot^.HasCustColor, PrepSlot^.CustColor);
                if Submitted then
                  AnySkinnedInstanced := True;
              end;
            end;
            if Submitted then
            begin
              if (PrepSlot^.PostFlags and PREP_FLAG_EFFECTS) <> 0 then
                DispatchInstancedHighlightEffects(PrepSlot^.Obj);
            end
            else
            begin
              Obj := TXGameObject(ObjList^[I]);
              AnyFallback := True;
              GpuInstancerRecordFallback;
              Obj.DoRenderMatPool(RCI);
            end;
          end;
        psSkipped:
          ;
      else
        SubmitChildObjSerial(TXGameObject(ObjList^[I]));
      end;
      Dec(PrepSlot);
    end;
    if (NonLerpCnt + LerpCnt) > 0 then
    begin
      AnySkinnedInstanced := True;
      vMeshesTriangleCount := vMeshesTriangleCount + TriSum;
      vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + LerpCnt;
      vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + NonLerpCnt;
      vGPUBonesCount := vGPUBonesCount + BoneSum;
    end;
  end
  else
  for I := ObjCount - 1 downto 0 do
    SubmitChildObjSerial(TXGameObject(ObjList^[I]));
  if AnySkinnedInstanced then
  begin
    if AnyFallback and (not RCI.IgnoreMaterials) and (Mat <> nil) and (Mat.Material <> nil) then
      Mat.Material.ApplyFaceProperties(RCI);
    ActiveCustomShader.UploadInstancedSkinnedUniforms(RCI, ActiveLightShader.Environment);
    if GpuInstancerFlushSkinnedWithCustomProgram(
         InstSkinnedProgram, InstViewLoc, InstProjLoc,
         InstBoneTexLoc, InstBoneTexInvSizeLoc,
         RCI.IgnoreMaterials, BindUV, InstCustColLoc, FlushedBatches) then
      vMeshesRenderCount := vMeshesRenderCount + FlushedBatches;
  end
  else if AnyInstanced then
  begin
    if AnyFallback and (not RCI.IgnoreMaterials) and (Mat <> nil) and (Mat.Material <> nil) then
      Mat.Material.ApplyFaceProperties(RCI);
    if UseCustomShader then
    begin
      ActiveCustomShader.UploadInstancedUniforms(RCI, ActiveLightShader.Environment);
      GpuInstancerFlushWithCustomProgram(
        InstProgram, InstViewLoc, InstProjLoc,
        RCI.IgnoreMaterials, InstVertColLoc, InstCustColLoc);
    end
    else
      GpuInstancerFlushBatches(RCI.IgnoreMaterials);
    vMeshesRenderCount := vMeshesRenderCount + GpuInstancerGetLastStaticFlushBatches;
  end;
  {$ELSE}
  for I := ObjCount - 1 downto 0 do
    TXGameObject(ObjList^[I]).DoRenderMatPool(RCI);
  {$ENDIF}
  if MaterialApplied then
  begin
    if stagMultiTextured in RCI.States.ShaderOptions then Mat.FShaderTextures.UnApply(RCI);
    Mat.UnApply(RCI);
  end;
  RCI.CurrentLibMaterial := nil;
  {$ELSE}
  RCI.CurrentLibMaterial := TXRenderPoolItem(Pool).Material;
  if not RCI.IgnoreMaterials then
  begin
    MaterialApplied := True;
    TXRenderPoolItem(Pool).Material.Apply(RCI);
    if stagMultiTextured in RCI.States.ShaderOptions then TXRenderPoolItem(Pool).Material.FShaderTextures.Apply(RCI);
  end
  else if (TXRenderPoolItem(Pool).Material.Material.BlendingMode = bmAlphaTest50) or (TXRenderPoolItem(Pool).Material.Material.BlendingMode = bmAlphaTest100) then
  begin
    MaterialApplied := True;
    TXRenderPoolItem(Pool).Material.Apply(RCI);
  end
  else
  begin
    MaterialApplied := False;
    RCI.States.UnSetGLState(stAlphaTest);
  end;
  vMatPoolRenderCount := vMatPoolRenderCount + TXRenderPoolItem(Pool).Objects.Count;
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
    TXGameObject(TXRenderPoolItem(Pool).Objects.List^[I]).DoRenderMatPool(RCI);
  if MaterialApplied then
  begin
    if stagMultiTextured in RCI.States.ShaderOptions then TXRenderPoolItem(Pool).Material.FShaderTextures.UnApply(RCI);
    TXRenderPoolItem(Pool).Material.UnApply(RCI);
  end;
  RCI.CurrentLibMaterial := nil;
  {$ENDIF}
end;
{ @end $82720C }

{ @routine $8272E0 TXSpacePartition_RenderShaderLODPoolChildren }
procedure TXSpacePartition.RenderShaderLODPoolChildren(var RCI: TRenderContextInfo; Mode: Boolean);
var
  I, J: Integer;
  Pool: TXRenderPoolItem;
  Group: TXShaderPoolCollection;
  Item: TXShaderPoolItem;
  Pools: TXRenderPoolCollection;
  Started: Boolean;
  ItemShader: TXCustomShader;
  SavedShader, Shader: TXCustomShader;
  SavedID: Integer;
  SavedTarget: TXShaderTarget;
  {$IFDEF FPC}
  LightShader: TXLightShader;
  {$ENDIF}
begin
  if RCI.IgnoreMaterials then Group := FExtraShaderPools.IMPools else Group := FExtraShaderPools.NormalPools;
  {$IFDEF FPC}
  if not HasAnyShaderLODObjects(Group) then
  begin
    for J := 0 to Group.Items.Count - 1 do
      vMatPoolTotalCount := vMatPoolTotalCount + TXShaderPoolItem(Group.Items.List^[J]).Pools.Items.Count;
    Exit;
  end;
  LightShader := TXShadowMap(FParent).LightShader;
  {$ENDIF}
  if Mode then
  begin
    SavedShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetAppliedShader;
    SavedID := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID;
    SavedTarget := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderTarget;
    if SavedShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
    if RCI.IgnoreMaterials then
      Shader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(-7)
    else Shader := nil;
    if Shader <> nil then
    begin
      {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(-7);
      RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
    end;
  end
  else
  begin
    SavedShader := nil;
    Shader := nil;
  end;
  for J := 0 to Group.Items.Count - 1 do
  begin
    Item := TXShaderPoolItem(Group.Items.List^[J]);
    Started := False;
    ItemShader := nil;
    Pools := Item.Pools;
    vMatPoolTotalCount := vMatPoolTotalCount + Pools.Items.Count;
    for I := Pools.Items.Count - 1 downto 0 do
      if TXRenderPoolItem(Pools.Items.List^[I]).Objects.Count > 0 then
      begin
        if not Started then
        begin
          ItemShader := nil;
          Started := True;
          if Mode = True then
          begin
            ItemShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(Item.ShaderID);
            if ItemShader <> nil then
            begin
              {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(Item.ShaderID);
              RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
            end;
          end;
        end;
        vMatPoolCount := vMatPoolCount + 1;
        Pool := TXRenderPoolItem(Pools.Items.List^[I]);
        if Pool.RenderData = 0 then
        begin
          Pool.RenderCallback(RCI, Pool);
          Pool.Objects.Count := 0;
        end
        else
        begin
          FVisibleChildren.Add(Pool);
          FVisibleIndices.Add(Pool.RenderData);
        end;
      end;
    if ItemShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  end;
  if Shader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if SavedShader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID := SavedID;
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
end;
{ @end $8272E0 }

{ @routine $8275DC TXSpacePartition_DoRenderMeshPoolChild }
procedure TXSpacePartition.DoRenderMeshPoolChild(var RCI: TRenderContextInfo; const Pool: TObject);
var
  I: Integer;
  Obj: TXGameObject;
  {$IFDEF FPC}
  PoolItem: TXRenderPoolItem;
  Actor: TXLODActor;
  ObjList: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  PoolItem := TXRenderPoolItem(Pool);
  Actor := TXLODActor(PoolItem.Mesh);
  PoolItem.Material.Apply(RCI);
  Actor.MeshObjectsLibrary.ClearEffects;
  Actor.BeginPoolRenderDrawArrays(RCI, PoolItem.Objects.Count);
  ObjList := PoolItem.Objects.List;
  for I := PoolItem.Objects.Count - 1 downto 0 do
  begin
    Obj := TXGameObject(ObjList^[I]);
    Obj.DoRenderMeshPool(RCI, VectorDistance2(RCI.CameraPosition, Obj.AbsolutePositionAsAddress^));
  end;
  Actor.MeshObjectsLibrary.DoApplyEffects(RCI);
  Actor.EndPoolRenderDrawArrays(RCI);
  Actor.MeshObjectsLibrary.DoUnApplyEffects(RCI);
  PoolItem.Material.UnApply(RCI);
  {$ELSE}
  TXRenderPoolItem(Pool).Material.Apply(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.ClearEffects;
  TXLODActor(TXRenderPoolItem(Pool).Mesh).BeginPoolRenderDrawArrays(RCI, TXRenderPoolItem(Pool).Objects.Count);
  for I := TXRenderPoolItem(Pool).Objects.Count - 1 downto 0 do
  begin
    Obj := TXGameObject(TXRenderPoolItem(Pool).Objects.List^[I]);
    Obj.DoRenderMeshPool(RCI, VectorDistance2(RCI.CameraPosition, Obj.AbsolutePositionAsAddress^));
  end;
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.DoApplyEffects(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).EndPoolRenderDrawArrays(RCI);
  TXLODActor(TXRenderPoolItem(Pool).Mesh).MeshObjectsLibrary.DoUnApplyEffects(RCI);
  TXRenderPoolItem(Pool).Material.UnApply(RCI);
  {$ENDIF}
end;
{ @end $8275DC }

{ @routine $827688 TXSpacePartition_RenderMeshPoolChildren }
procedure TXSpacePartition.RenderMeshPoolChildren(var RCI: TRenderContextInfo);
var
  I: Integer;
  Pool: TXRenderPoolItem;
  SavedShader, Shader: TXCustomShader;
  SavedTarget: TXShaderTarget;
  SavedID: Integer;
  {$IFDEF FPC}
  LightShader: TXLightShader;
  {$ENDIF}
begin
  vMeshPoolTotalCount := vMeshPoolTotalCount + FExtraPools.Items.Count;
  {$IFDEF FPC}
  if not HasAnyPoolObjects(FExtraPools) then Exit;
  LightShader := TXShadowMap(FParent).LightShader;
  {$ENDIF}
  SavedShader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetAppliedShader;
  SavedID := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID;
  SavedTarget := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderTarget;
  if SavedShader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.Enabled and {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetGLSLSupport then
    Shader := {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.GetShaderByID(-7)
  else Shader := nil;
  if Shader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.PrepareShaderByID(-7);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
  for I := FExtraPools.Items.Count - 1 downto 0 do
    if TXRenderPoolItem(FExtraPools.Items.List^[I]).Objects.Count > 0 then
    begin
      vMeshPoolCount := vMeshPoolCount + 1;
      Pool := TXRenderPoolItem(FExtraPools.Items.List^[I]);
      Pool.RenderCallback(RCI, Pool);
      Pool.Objects.Count := 0;
    end;
  if Shader <> nil then RCI.States.UnApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI);
  if SavedShader <> nil then
  begin
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.ShaderID := SavedID;
    {$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}.SetShaderTarget(SavedTarget);
    RCI.States.ApplyShader({$IFDEF FPC}LightShader{$ELSE}TXShadowMap(FParent).LightShader{$ENDIF}, @RCI, Self);
  end;
end;
{ @end $827688 }

procedure TXSpacePartition.AddToSortObjList(Obj: TOSWBaseSceneObject; Distance: Single);
begin
  if FSortedChildren.IndexOf(Obj) = -1 then
  begin
    FSortedChildren.Add(Obj);
    FSortDistances.Add(Distance);
  end;
end;

{ @routine $827814 TXSpacePartition_DoRenderSortObjList }
procedure TXSpacePartition.DoRenderSortObjList(var RCI: TRenderContextInfo; SuspendShader: Boolean);
var
  I: Integer;
  SavedShader: TXCustomShader;
  SavedID: Integer;
  SavedTarget: TXShaderTarget;
begin
  if FSortDistances.Count > 0 then
  begin
    if SuspendShader then
    begin
      SavedShader := TXShadowMap(FParent).LightShader.GetAppliedShader;
      SavedID := TXShadowMap(FParent).LightShader.ShaderID;
      SavedTarget := TXShadowMap(FParent).LightShader.ShaderTarget;
      if SavedShader <> nil then RCI.States.UnApplyShader(TXShadowMap(FParent).LightShader, @RCI);
    end
    else SavedShader := nil;
    RCI.RenderingDeferredObjects := True;
    if FSortDistances.Count > 1 then
      FastQuickSortLists(0, FSortDistances.Count - 1, FSortDistances, FSortedChildren);
    for I := FSortedChildren.Count - 1 downto 0 do
      TOSWBaseSceneObject(FSortedChildren.List^[I]).RenderDeferred(RCI);
    RCI.RenderingDeferredObjects := False;
    if SavedShader <> nil then
    begin
      TXShadowMap(FParent).LightShader.ShaderID := SavedID;
      TXShadowMap(FParent).LightShader.SetShaderTarget(SavedTarget);
      RCI.States.ApplyShader(TXShadowMap(FParent).LightShader, @RCI, Self);
    end;
  end;
end;
{ @end $827814 }

{ @routine $827908 TXSpacePartition_DoRender }
procedure TXSpacePartition.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  FullyInside: Boolean;
  Column, Row, SavedRenderStamp: Integer;
  ObjectsSorting: TOSWObjectsSorting;
  VisibilityCulling: TOSWVisibilityCulling;
  Minimum, Maximum: TAffineVector;
  Bounds: TXFloatRect;
  ShaderSuspended, TextureDisabled: Boolean;
  ShaderID: Integer;
  ShaderType: TXShaderType;
  Target: TXShaderTarget;
  Cell: TXSpaceSector;
  FOW: TOSWFOWRender;
  {$IFDEF FPC}
  FastQuad: TFastQuad2D;
  ColPtr: PSpaceSectorArray;
  Stamp: Integer;
  HalfCellW, HalfCellH, CX, CZ, StartCZ: Single;
  UseFastQuad, Intersects, UseGLSL, LSSMApplied: Boolean;
  ShadowMap: TXShadowMap;
  {$IFNDEF LINUX}
  ColCount, RowCount, TotalSectors, ColOff, RowOff, BaseIdx, RowFirst, RowLast, FlushedBillboards: Integer;
  FlagVal: Byte;
  CullCtx: TParallelSectorCullCtx;
  TrackCullPerf, PartIsIdentity: Boolean;
  CamX, CamY, CamZ, LastCBMin2, LastCBMax2: Single;
  LastCB: TXRenderShaderLODList;
  LastCBPoolObjs: TPersistentObjectList;
  CullT0, CullT1: Int64;
  {$ENDIF}
  {$ENDIF}
begin
  if FSectors <> nil then
    if (RCI.States.DrawState = 1) and (not FSorting) then
      DoRenderWaterReflectionObjects(RCI)
    else if not FSorting then
    begin
      Scene.CurrentBuffer.FDeferredObjects := FSortedChildren;
      Scene.CurrentBuffer.FDeferredDistances := FSortDistances;
      FOverlayPool := nil;
      FDeferredShaderPool := nil;
      FDeferredShader := nil;
      FReflectionPool := nil;
      {$IFDEF FPC}{$IFNDEF LINUX}
      TrackCullPerf := (not RCI.IgnoreMaterials) and (RCI.States.DrawState = 0) and (RCI.DrawState <> dsPrinting);
      if TrackCullPerf then QueryPerformanceCounter(CullT0);
      GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
      FMinColumn := PositionXToIndexSectorArray(Minimum[FAxisX]);
      FMinRow := PositionYToIndexSectorArray(Minimum[FAxisY]);
      FMaxColumn := PositionXToIndexSectorArray(Maximum[FAxisX]);
      FMaxRow := PositionYToIndexSectorArray(Maximum[FAxisY]);
      {$ELSE}
      if not RCI.IgnoreMaterials then
      begin
        GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
        FMinColumn := PositionXToIndexSectorArray(Minimum[FAxisX]);
        FMinRow := PositionYToIndexSectorArray(Minimum[FAxisY]);
        FMaxColumn := PositionXToIndexSectorArray(Maximum[FAxisX]);
        FMaxRow := PositionYToIndexSectorArray(Maximum[FAxisY]);
      end;
      {$ENDIF}{$ELSE}
      if not RCI.IgnoreMaterials then
      begin
        GetQuadrangleExtents(FVisibleQuad, Minimum, Maximum);
        FMinColumn := PositionXToIndexSectorArray(Minimum[FAxisX]);
        FMinRow := PositionYToIndexSectorArray(Minimum[FAxisY]);
        FMaxColumn := PositionXToIndexSectorArray(Maximum[FAxisX]);
        FMaxRow := PositionYToIndexSectorArray(Maximum[FAxisY]);
      end;
      {$ENDIF}
      VisibilityCulling := RCI.VisibilityCulling;
      if FVisibilityCulling = sprmNoVisibilityCulling then RCI.VisibilityCulling := vcNone
      else RCI.VisibilityCulling := vcObjectBased;
      {$IFDEF FPC}{$IFNDEF LINUX}
      if RCI.IgnoreMaterials and gShadowCasterPass then RCI.VisibilityCulling := vcNone;
      {$ENDIF}{$ENDIF}
      ObjectsSorting := RCI.ObjectsSorting;
      RCI.ObjectsSorting := osNone;
      FRenderStamp := FRenderStamp + 1;

      FOW := nil;
      if FVisible and (RCI.DrawState <> dsPrinting) and (FAxisX = 0) and (FAxisY = 2) and
         (FParent <> nil) and (FParent.FParent <> nil) and (FParent.FParent is TXRenderTree) then
      begin
        FOW := TXRenderTree(FParent.FParent).FFogOfWar;
        if (FOW <> nil) and (not FOW.CanCullShrouded) then
          FOW := nil;
      end;

      {$IFDEF FPC}
      Stamp := FRenderStamp;
      HalfCellW := FCellWidth * 0.5;
      HalfCellH := FCellHeight * 0.5;
      UseFastQuad := False;
      FillChar(FastQuad, SizeOf(FastQuad), 0);
      if (FVisibilityCulling = sprmVisibilityCulling) and (FAxisX = 0) and (FAxisY = 2) then
      begin
        InitFastQuad2D(FVisibleQuad, HalfCellW, HalfCellH, FastQuad);
        UseFastQuad := FastQuad.Valid;
      end;
      StartCZ := FMinRow * FCellHeight + HalfCellH - FHalfHeight;
      {$IFNDEF LINUX}
      PartIsIdentity := IsPartitionIdentityMatrix(Self);
      CamX := RCI.CameraPosition[0];
      CamY := RCI.CameraPosition[1];
      CamZ := RCI.CameraPosition[2];
      LastCB := nil;
      LastCBMin2 := 0.0;
      LastCBMax2 := 0.0;
      LastCBPoolObjs := nil;
      {$ENDIF}
      {$ENDIF}

      if not FVisible then
      begin
        for Row := FMinRow to FMaxRow do
          for Column := FMinColumn to FMaxColumn do
          begin
            Cell := FSectors[Column][Row];
            if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
            begin
              Cell.FRenderStamp := FRenderStamp;
              if FVisibilityCulling = sprmVisibilityCulling then
              begin
                Bounds := Cell.GetRectExtents;
                if QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside) then
                begin
                  Cell.FProgressEnabled := True;
                  Cell.FInsideFrustum := FullyInside;
                  Cell.RenderWCDHighLOD(RCI);
                end
                else
                  Cell.FProgressEnabled := False;
              end
              else
              begin
                Cell.FProgressEnabled := True;
                Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                Cell.RenderWCDHighLOD(RCI);
              end;
            end;
          end;
      end
      else if RCI.DrawState = dsPrinting then
      begin
        for Row := FMinRow to FMaxRow do
          for Column := FMinColumn to FMaxColumn do
          begin
            Cell := FSectors[Column][Row];
            if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
            begin
              Cell.FRenderStamp := FRenderStamp;
              if FVisibilityCulling = sprmVisibilityCulling then
              begin
                Bounds := Cell.GetRectExtents;
                if QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside) then
                begin
                  Cell.FProgressEnabled := True;
                  Cell.FInsideFrustum := FullyInside;
                  Cell.RenderChildrenHighLOD(RCI);
                end
                else
                  Cell.FProgressEnabled := False;
              end
              else
              begin
                Cell.FProgressEnabled := True;
                Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                Cell.RenderChildrenHighLOD(RCI);
              end;
            end;
          end;
        RenderDirectChildrenHighLOD(RCI);
      end
      else if RCI.IgnoreMaterials then
      begin
        {$IFDEF FPC}
        if (FColumns > 0) and (FRows > 0) and (FMinColumn <= FMaxColumn) and (FMinRow <= FMaxRow) then
        begin
          {$IFNDEF LINUX}
          ColCount := FMaxColumn - FMinColumn + 1;
          RowCount := FMaxRow - FMinRow + 1;
          TotalSectors := ColCount * RowCount;
          if (TotalSectors >= 128) and (ColCount >= 4) then
          begin
            if Length(gSectorCullFlags) < TotalSectors then
              SetLength(gSectorCullFlags, TotalSectors);
            if Length(gSectorColFirstVis) < ColCount then
              SetLength(gSectorColFirstVis, ColCount);
            if Length(gSectorColLastVis) < ColCount then
              SetLength(gSectorColLastVis, ColCount);
            CullCtx.Partition := Self;
            CullCtx.FOW := FOW;
            CullCtx.FastQuad := FastQuad;
            CullCtx.MinCol := FMinColumn;
            CullCtx.MinRow := FMinRow;
            CullCtx.RowCount := RowCount;
            CullCtx.Stamp := Stamp;
            CullCtx.CellW := FCellWidth;
            CullCtx.CellH := FCellHeight;
            CullCtx.HalfCellW := HalfCellW;
            CullCtx.HalfCellH := HalfCellH;
            CullCtx.StartCX := FMinColumn * FCellWidth + HalfCellW - FHalfWidth;
            CullCtx.StartCZ := StartCZ;
            CullCtx.FowPad := 2.0;
            CullCtx.VisCull := FVisibilityCulling;
            CullCtx.UseFastQuad := UseFastQuad;
            CullCtx.Flags := PByteArray(@gSectorCullFlags[0]);
            CullCtx.ColFirstVis := PSectorIntArray(@gSectorColFirstVis[0]);
            CullCtx.ColLastVis := PSectorIntArray(@gSectorColLastVis[0]);
            FramePoolParallelFor(ColCount, 4, @ParallelSectorCullWorker, @CullCtx);
            for ColOff := 0 to ColCount - 1 do
            begin
              RowFirst := gSectorColFirstVis[ColOff];
              RowLast := gSectorColLastVis[ColOff];
              if RowFirst > RowLast then Continue;
              ColPtr := PSpaceSectorArray(@FSectors[FMinColumn + ColOff][0]);
              BaseIdx := ColOff * RowCount;
              for RowOff := RowFirst to RowLast do
              begin
                FlagVal := gSectorCullFlags[BaseIdx + RowOff];
                if FlagVal <> 0 then
                  CollectSectorChildrenIM(
                    ColPtr^[FMinRow + RowOff], Stamp, FlagVal = 2,
                    CamX, CamY, CamZ, Self, PartIsIdentity,
                    LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
              end;
            end;
          end
          else
          {$ENDIF}
          begin
            CX := FMinColumn * FCellWidth + HalfCellW - FHalfWidth;
            for Column := FMinColumn to FMaxColumn do
            begin
              ColPtr := PSpaceSectorArray(@FSectors[Column][0]);
              CZ := StartCZ;
              for Row := FMinRow to FMaxRow do
              begin
                Cell := ColPtr^[Row];
                if (Cell.Count > 0) and (Cell.FRenderStamp <> Stamp) then
                begin
                  Cell.FRenderStamp := Stamp;
                  if FVisibilityCulling = sprmVisibilityCulling then
                  begin
                    if UseFastQuad then
                      Intersects := FastQuadTestSector(FastQuad, CX, CZ, FullyInside)
                    else
                    begin
                      Bounds := Cell.GetRectExtents;
                      Intersects := QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside);
                    end;
                    if Intersects then
                    begin
                      if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - HalfCellW - 2.0, CZ - HalfCellH - 2.0, CX + HalfCellW + 2.0, CZ + HalfCellH + 2.0) then
                      begin
                        Cell.FProgressEnabled := False;
                        Cell.FInsideFrustum := False;
                      end
                      else
                      begin
                        Cell.FProgressEnabled := True;
                        Cell.FInsideFrustum := FullyInside;
                        {$IFNDEF LINUX}
                        CollectSectorChildrenIM(
                          Cell, Stamp, FullyInside,
                          CamX, CamY, CamZ, Self, PartIsIdentity,
                          LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
                        {$ELSE}
                        Cell.RenderChildrenIM(RCI);
                        {$ENDIF}
                      end;
                    end
                    else
                      Cell.FProgressEnabled := False;
                  end
                  else
                  begin
                    if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - HalfCellW - 2.0, CZ - HalfCellH - 2.0, CX + HalfCellW + 2.0, CZ + HalfCellH + 2.0) then
                    begin
                      Cell.FProgressEnabled := False;
                      Cell.FInsideFrustum := False;
                    end
                    else
                    begin
                      Cell.FProgressEnabled := True;
                      Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                      {$IFNDEF LINUX}
                      CollectSectorChildrenIM(
                        Cell, Stamp, Cell.FInsideFrustum,
                        CamX, CamY, CamZ, Self, PartIsIdentity,
                        LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
                      {$ELSE}
                      Cell.RenderChildrenIM(RCI);
                      {$ENDIF}
                    end;
                  end;
                end;
                CZ := CZ + FCellHeight;
              end;
              CX := CX + FCellWidth;
            end;
          end;
        end;
        {$ELSE}
        for Row := FMinRow to FMaxRow do
          for Column := FMinColumn to FMaxColumn do
          begin
            Cell := FSectors[Column][Row];
            if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
            begin
              Cell.FRenderStamp := FRenderStamp;
              if FVisibilityCulling = sprmVisibilityCulling then
              begin
                Bounds := Cell.GetRectExtents;
                if QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside) then
                begin
                  if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(Bounds.Left - 2.0, Bounds.Top - 2.0, Bounds.Right + 2.0, Bounds.Bottom + 2.0) then
                  begin
                    Cell.FProgressEnabled := False;
                    Cell.FInsideFrustum := False;
                  end
                  else
                  begin
                    Cell.FProgressEnabled := True;
                    Cell.FInsideFrustum := FullyInside;
                    Cell.RenderChildrenIM(RCI);
                  end;
                end
                else
                  Cell.FProgressEnabled := False;
              end
              else
              begin
                Bounds := Cell.GetRectExtents;
                if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(Bounds.Left - 2.0, Bounds.Top - 2.0, Bounds.Right + 2.0, Bounds.Bottom + 2.0) then
                begin
                  Cell.FProgressEnabled := False;
                  Cell.FInsideFrustum := False;
                end
                else
                begin
                  Cell.FProgressEnabled := True;
                  Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                  Cell.RenderChildrenIM(RCI);
                end;
              end;
            end;
          end;
        {$ENDIF}
        RenderDirectChildrenIM(RCI);
      end
      else
      begin
        {$IFDEF FPC}
        if (FColumns > 0) and (FRows > 0) and (FMinColumn <= FMaxColumn) and (FMinRow <= FMaxRow) then
        begin
          {$IFNDEF LINUX}
          ColCount := FMaxColumn - FMinColumn + 1;
          RowCount := FMaxRow - FMinRow + 1;
          TotalSectors := ColCount * RowCount;
          if (TotalSectors >= 128) and (ColCount >= 4) then
          begin
            if Length(gSectorCullFlags) < TotalSectors then
              SetLength(gSectorCullFlags, TotalSectors);
            if Length(gSectorColFirstVis) < ColCount then
              SetLength(gSectorColFirstVis, ColCount);
            if Length(gSectorColLastVis) < ColCount then
              SetLength(gSectorColLastVis, ColCount);
            CullCtx.Partition := Self;
            CullCtx.FOW := FOW;
            CullCtx.FastQuad := FastQuad;
            CullCtx.MinCol := FMinColumn;
            CullCtx.MinRow := FMinRow;
            CullCtx.RowCount := RowCount;
            CullCtx.Stamp := Stamp;
            CullCtx.CellW := FCellWidth;
            CullCtx.CellH := FCellHeight;
            CullCtx.HalfCellW := HalfCellW;
            CullCtx.HalfCellH := HalfCellH;
            CullCtx.StartCX := FMinColumn * FCellWidth + HalfCellW - FHalfWidth;
            CullCtx.StartCZ := StartCZ;
            CullCtx.FowPad := 0.0;
            CullCtx.VisCull := FVisibilityCulling;
            CullCtx.UseFastQuad := UseFastQuad;
            CullCtx.Flags := PByteArray(@gSectorCullFlags[0]);
            CullCtx.ColFirstVis := PSectorIntArray(@gSectorColFirstVis[0]);
            CullCtx.ColLastVis := PSectorIntArray(@gSectorColLastVis[0]);
            FramePoolParallelFor(ColCount, 4, @ParallelSectorCullWorker, @CullCtx);
            for ColOff := 0 to ColCount - 1 do
            begin
              RowFirst := gSectorColFirstVis[ColOff];
              RowLast := gSectorColLastVis[ColOff];
              if RowFirst > RowLast then Continue;
              ColPtr := PSpaceSectorArray(@FSectors[FMinColumn + ColOff][0]);
              BaseIdx := ColOff * RowCount;
              for RowOff := RowFirst to RowLast do
              begin
                FlagVal := gSectorCullFlags[BaseIdx + RowOff];
                if FlagVal <> 0 then
                  CollectSectorChildrenNormal(
                    ColPtr^[FMinRow + RowOff], Stamp, FlagVal = 2,
                    CamX, CamY, CamZ, Self, PartIsIdentity,
                    LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
              end;
            end;
          end
          else
          {$ENDIF}
          begin
            CX := FMinColumn * FCellWidth + HalfCellW - FHalfWidth;
            for Column := FMinColumn to FMaxColumn do
            begin
              ColPtr := PSpaceSectorArray(@FSectors[Column][0]);
              CZ := StartCZ;
              for Row := FMinRow to FMaxRow do
              begin
                Cell := ColPtr^[Row];
                if (Cell.Count > 0) and (Cell.FRenderStamp <> Stamp) then
                begin
                  Cell.FRenderStamp := Stamp;
                  if FVisibilityCulling = sprmVisibilityCulling then
                  begin
                    if UseFastQuad then
                      Intersects := FastQuadTestSector(FastQuad, CX, CZ, FullyInside)
                    else
                    begin
                      Bounds := Cell.GetRectExtents;
                      Intersects := QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside);
                    end;
                    if Intersects then
                    begin
                      if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - HalfCellW, CZ - HalfCellH, CX + HalfCellW, CZ + HalfCellH) then
                      begin
                        Cell.FProgressEnabled := False;
                        Cell.FInsideFrustum := False;
                      end
                      else
                      begin
                        Cell.FProgressEnabled := True;
                        Cell.FInsideFrustum := FullyInside;
                        {$IFNDEF LINUX}
                        CollectSectorChildrenNormal(
                          Cell, Stamp, FullyInside,
                          CamX, CamY, CamZ, Self, PartIsIdentity,
                          LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
                        {$ELSE}
                        Cell.RenderChildren(RCI);
                        {$ENDIF}
                      end;
                    end
                    else
                      Cell.FProgressEnabled := False;
                  end
                  else
                  begin
                    if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(CX - HalfCellW, CZ - HalfCellH, CX + HalfCellW, CZ + HalfCellH) then
                    begin
                      Cell.FProgressEnabled := False;
                      Cell.FInsideFrustum := False;
                    end
                    else
                    begin
                      Cell.FProgressEnabled := True;
                      Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                      {$IFNDEF LINUX}
                      CollectSectorChildrenNormal(
                        Cell, Stamp, Cell.FInsideFrustum,
                        CamX, CamY, CamZ, Self, PartIsIdentity,
                        LastCB, LastCBMin2, LastCBMax2, LastCBPoolObjs);
                      {$ELSE}
                      Cell.RenderChildren(RCI);
                      {$ENDIF}
                    end;
                  end;
                end;
                CZ := CZ + FCellHeight;
              end;
              CX := CX + FCellWidth;
            end;
          end;
        end;
        {$ELSE}
        for Row := FMinRow to FMaxRow do
          for Column := FMinColumn to FMaxColumn do
          begin
            Cell := FSectors[Column][Row];
            if (Cell.Count > 0) and (Cell.FRenderStamp <> FRenderStamp) then
            begin
              Cell.FRenderStamp := FRenderStamp;
              if FVisibilityCulling = sprmVisibilityCulling then
              begin
                Bounds := Cell.GetRectExtents;
                if QuadrangleRectIntersect(FVisibleQuad, Bounds.Left, Bounds.Right, Bounds.Top, Bounds.Bottom, FullyInside) then
                begin
                  if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(Bounds.Left, Bounds.Top, Bounds.Right, Bounds.Bottom) then
                  begin
                    Cell.FProgressEnabled := False;
                    Cell.FInsideFrustum := False;
                  end
                  else
                  begin
                    Cell.FProgressEnabled := True;
                    Cell.FInsideFrustum := FullyInside;
                    Cell.RenderChildren(RCI);
                  end;
                end
                else
                  Cell.FProgressEnabled := False;
              end
              else
              begin
                Bounds := Cell.GetRectExtents;
                if (FOW <> nil) and FOW.IsWorldRectFullyShrouded(Bounds.Left, Bounds.Top, Bounds.Right, Bounds.Bottom) then
                begin
                  Cell.FProgressEnabled := False;
                  Cell.FInsideFrustum := False;
                end
                else
                begin
                  Cell.FProgressEnabled := True;
                  Cell.FInsideFrustum := FVisibilityCulling = sprmNoVisibilityCulling;
                  Cell.RenderChildren(RCI);
                end;
              end;
            end;
          end;
        {$ENDIF}
        RenderDirectChildren(RCI);
      end;

      {$IFDEF FPC}
      {$IFDEF CPUX86_64}{$IFNDEF LINUX}
      if TrackCullPerf then
      begin
        QueryPerformanceCounter(CullT1);
        gPerfCullTicks := gPerfCullTicks + (CullT1 - CullT0);
      end;
      {$ENDIF}{$ENDIF}
      ShadowMap := TXShadowMap(FParent);
      UseGLSL := ShadowMap.LightShader.Enabled and ShadowMap.LightShader.GetGLSLSupport;
      if not RCI.IgnoreMaterials then
      begin
        {$IFNDEF LINUX}
        GpuInstancerBeginFrame;
        {$ENDIF}
        LSSMApplied := True;
        RenderShaderLODPoolCollection(RCI, UseGLSL);
        vMeshPoolTotalCount := FNearPools.Items.Count;
        if HasAnyPoolObjects(FNearPools) then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          RenderMeshPoolCollection(RCI);
        end;
        if HasAnyShaderLODObjects(FExtraShaderPools.NormalPools) then
        begin
          if not LSSMApplied then
          begin
            ShadowMap.ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := True;
          end;
          RenderShaderLODPoolChildren(RCI, UseGLSL);
        end;
        if HasAnyPoolObjects(FExtraPools) then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          RenderMeshPoolChildren(RCI);
        end
        else
          vMeshPoolTotalCount := vMeshPoolTotalCount + FExtraPools.Items.Count;
        if HasAnyPoolObjects(FFarPools) then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          RenderImpPoolCollection(RCI);
        end;
        if FOverlayPool <> nil then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          SavedRenderStamp := FRenderStamp;
          FOverlayPool.RenderCallback(RCI, FOverlayPool);
          FOverlayPool.Objects.SetCount(0);
        end;
        if FDeferredShaderPool <> nil then
        begin
          if not LSSMApplied then
          begin
            ShadowMap.ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := True;
          end;
          RenderShaderLODPool(RCI, FDeferredShader, FDeferredShaderPool, UseGLSL);
        end;
        if (FReflectionPool <> nil) and (FReflectionPool.Objects.Count > 0) then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          RenderMeshPool(RCI, FReflectionPool);
        end;
        if vWaterQuadsRenderCount > 0 then
        begin
          if LSSMApplied then
          begin
            ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
            LSSMApplied := False;
          end;
          DoRenderWaterMirrorTexture(RCI);
        end;
        if FOverlayPool <> nil then FRenderStamp := SavedRenderStamp;
        if not LSSMApplied then
          ShadowMap.ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        {$IFNDEF LINUX}
        if GpuInstancerFlushBillboards(FlushedBillboards) and (FlushedBillboards > 0) then
        begin
          Inc(vMeshesRenderCount);
          vMeshesTriangleCount := vMeshesTriangleCount + (FlushedBillboards * 2);
        end;
        {$ENDIF}
      end
      else
      begin
        if HasAnyShaderLODObjects(FShaderPools.IMPools) or HasAnyPoolObjects(FNearPools) or
           HasAnyShaderLODObjects(FExtraShaderPools.IMPools) or HasAnyPoolObjects(FExtraPools) then
        begin
          ShadowMap.UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
          RenderShaderLODPoolCollection(RCI, UseGLSL);
          RenderMeshPoolCollection(RCI);
          RenderShaderLODPoolChildren(RCI, UseGLSL);
          RenderMeshPoolChildren(RCI);
          FFarPools.ClearObjects;
          if FOverlayPool <> nil then FOverlayPool.Objects.SetCount(0);
          if FDeferredShaderPool <> nil then FDeferredShaderPool.Objects.SetCount(0);
          if FReflectionPool <> nil then FReflectionPool.Objects.SetCount(0);
          ShadowMap.ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        end
        else
        begin
          FFarPools.ClearObjects;
          if FOverlayPool <> nil then FOverlayPool.Objects.SetCount(0);
          if FDeferredShaderPool <> nil then FDeferredShaderPool.Objects.SetCount(0);
          if FReflectionPool <> nil then FReflectionPool.Objects.SetCount(0);
        end;
      end;
      DoRenderSortObjList(RCI, UseGLSL);
      {$IFNDEF LINUX}
      if not RCI.IgnoreMaterials then
        GpuInstancerEndFrame;
      {$ENDIF}
      {$ELSE}
      if not RCI.IgnoreMaterials then
      begin
        RenderShaderLODPoolCollection(RCI, TXShadowMap(FParent).LightShader.Enabled and
          TXShadowMap(FParent).LightShader.GetGLSLSupport);
        TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        RenderMeshPoolCollection(RCI);
        TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        RenderShaderLODPoolChildren(RCI, TXShadowMap(FParent).LightShader.Enabled and
          TXShadowMap(FParent).LightShader.GetGLSLSupport);
        TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        RenderMeshPoolChildren(RCI);
        RenderImpPoolCollection(RCI);
        if FOverlayPool <> nil then
        begin
          SavedRenderStamp := FRenderStamp;
          FOverlayPool.RenderCallback(RCI, FOverlayPool);
          FOverlayPool.Objects.SetCount(0);
        end;
        if FDeferredShaderPool <> nil then
        begin
          TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
          RenderShaderLODPool(RCI, FDeferredShader, FDeferredShaderPool,
            TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
          TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        end;
        if FReflectionPool <> nil then RenderMeshPool(RCI, FReflectionPool);
        if vWaterQuadsRenderCount > 0 then DoRenderWaterMirrorTexture(RCI);
        if FOverlayPool <> nil then FRenderStamp := SavedRenderStamp;
        TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
      end
      else
      begin
        TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
        RenderShaderLODPoolCollection(RCI, TXShadowMap(FParent).LightShader.Enabled and
          TXShadowMap(FParent).LightShader.GetGLSLSupport);
        RenderMeshPoolCollection(RCI);
        RenderShaderLODPoolChildren(RCI, TXShadowMap(FParent).LightShader.Enabled and
          TXShadowMap(FParent).LightShader.GetGLSLSupport);
        RenderMeshPoolChildren(RCI);
        FFarPools.ClearObjects;
        if FOverlayPool <> nil then FOverlayPool.Objects.SetCount(0);
        if FDeferredShaderPool <> nil then FDeferredShaderPool.Objects.SetCount(0);
        if FReflectionPool <> nil then FReflectionPool.Objects.SetCount(0);
        TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
      end;
      DoRenderSortObjList(RCI, TXShadowMap(FParent).LightShader.Enabled and TXShadowMap(FParent).LightShader.GetGLSLSupport);
      {$ENDIF}
      FSortedChildren.SetCount(0);
      FSortDistances.SetCount(0);
      Scene.CurrentBuffer.FDeferredObjects := nil;
      Scene.CurrentBuffer.FDeferredDistances := nil;
      if Assigned(FRenderEvent) then FRenderEvent(Self, RCI);
      RCI.ObjectsSorting := ObjectsSorting;
      RCI.VisibilityCulling := VisibilityCulling;
    end;
end;
{ @end $827908 }

{ @routine $82817C TXSpacePartition_CalcMaxSpaceChildHeight }
procedure TXSpacePartition.CalcMaxSpaceChildHeight;
var
  I: Integer;
  Dimensions: TVector;
  MinX, MinY, MaxX, MaxY: Single;
begin
  FVisibilityHeightMargin := 0;
  GetMinMaxPosition(MinX, MinY, MaxX, MaxY);
  for I := GetCount - 1 downto 0 do
    if (Get(I).FPosition.FCoords[0] >= MinX) and
       (Get(I).FPosition.FCoords[0] <= MaxX) and
       (Get(I).FPosition.FCoords[2] >= MinY) and
       (Get(I).FPosition.FCoords[2] <= MaxY) then
    begin
      Dimensions := Get(I).AxisAlignedDimensions;
      if Dimensions[1] > FVisibilityHeightMargin then FVisibilityHeightMargin := Dimensions[1];
    end;
end;
{ @end $82817C }

{ @routine $828254 TXSpacePartition_PrepareSpaceChildren }
procedure TXSpacePartition.PrepareSpaceChildren;
begin
  CalcMaxSpaceChildHeight;
end;
{ @end $828254 }

procedure TXSpacePartition.LogSpaceChildren(const FileName: AnsiString);
var
  Line: AnsiString;
  Lines: TStringList;
  X, Y, I: Integer;
begin
  Lines := TStringList.Create;
  for Y := 0 to FRows - 1 do
    for X := 0 to FColumns - 1 do
      for I := FSectors[X][Y].Count - 1 downto 0 do
        if TXSpaceChild(FSectors[X][Y][I]).FSceneObject is TXGameObject then
          if TXGameObject(TXSpaceChild(FSectors[X][Y][I]).FSceneObject).GetLibMaterial <> nil then
          begin
            Line := Format('[%d,%d]=%s', [Y, X,
              TXGameObject(TXSpaceChild(FSectors[X][Y][I]).FSceneObject).GetLibMaterial.Name]);
            Lines.Add(Line);
          end;
  Lines.SaveToFile(FileName);
  Lines.Destroy;
end;

{ @routine $82825C TXSpacePartition_RenderChildren }
procedure TXSpacePartition.RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo);
begin
end;
{ @end $82825C }

{$IFDEF FPC}{$IFNDEF LINUX}
var
  gSpaceProgObjs: array of Pointer;
{$ENDIF}{$ENDIF}

{ @routine $828264 TXSpacePartition_DoProgress }
procedure TXSpacePartition.DoProgress(const Times: TProgressTimes);
var
  X, Y: Integer;
  Sector: TXSpaceSector;
  {$IFDEF FPC}{$IFNDEF LINUX}
  I, ProgCount, Stamp, Cap: Integer;
  Child: TXSpaceChild;
  SceneObj: TOSWBaseSceneObject;
  {$ENDIF}{$ENDIF}
begin
  if FSectors <> nil then
  begin
    FSorting := True;
    if (FProgressMode = sppmFullList) or (FVisibilityCulling <> sprmVisibilityCulling) then
    begin
      FUpdateStamp := FUpdateStamp + 1;
      {$IFDEF FPC}{$IFNDEF LINUX}
      if (not gSimDecoupleBlocked) and gPortSettings.MtSimPool and Assigned(FChildren) and (FChildren.Count >= 128) and (FramePoolWorkerCount > 0) then
      begin
        ProgCount := 0;
        Cap := FChildren.Count;
        if Length(gSpaceProgObjs) < Cap then
          SetLength(gSpaceProgObjs, Cap + (Cap shr 2));
        for I := FChildren.Count - 1 downto 0 do
        begin
          gSpaceProgObjs[ProgCount] := TOSWBaseSceneObject(FChildren.List^[I]);
          Inc(ProgCount);
        end;
        if ProgCount > 0 then
          SpacePartitionProgressObjectsMT(Self, PPointerObjectList(@gSpaceProgObjs[0]), ProgCount, Times);
        if Assigned(FBehaviours) and (FBehaviours.FCount > 0) then FBehaviours.DoProgress(Times);
        if Assigned(FEffects) and (FEffects.FCount > 0) then FEffects.DoProgress(Times);
        if Assigned(FOnProgress) then FOnProgress(Self, Times.DeltaTime, Times.NewTime);
      end
      else
      {$ENDIF}{$ENDIF}
        inherited DoProgress(Times);
    end
    else if (FProgressMode = sppmVisibledList) and (FSectors <> nil) then
    begin
      FUpdateStamp := FUpdateStamp + 1;
      {$IFDEF FPC}{$IFNDEF LINUX}
      if (not gSimDecoupleBlocked) and gPortSettings.MtSimPool and (FramePoolWorkerCount > 0) then
      begin
        Stamp := FUpdateStamp;
        ProgCount := 0;
        Cap := Length(gSpaceProgObjs);
        for Y := FMinRow to FMaxRow do
          for X := FMinColumn to FMaxColumn do
          begin
            Sector := FSectors[X, Y];
            if Sector.FProgressEnabled and (Sector.FCount > 0) then
            begin
              for I := Sector.FCount - 1 downto 0 do
              begin
                Child := TXSpaceChild(Sector.FList^[I]);
                if Child.FUpdateStamp <> Stamp then
                begin
                  Child.FUpdateStamp := Stamp;
                  if ProgCount >= Cap then
                  begin
                    Cap := ProgCount + 1024 + (ProgCount shr 2);
                    SetLength(gSpaceProgObjs, Cap);
                  end;
                  gSpaceProgObjs[ProgCount] := Child.FSceneObject;
                  Inc(ProgCount);
                end;
              end;
            end;
          end;
        if ProgCount > 0 then
          SpacePartitionProgressObjectsMT(Self, PPointerObjectList(@gSpaceProgObjs[0]), ProgCount, Times);
      end
      else
      {$ENDIF}{$ENDIF}
      begin
        for Y := FMinRow to FMaxRow do
          for X := FMinColumn to FMaxColumn do
          begin
            Sector := FSectors[X, Y];
            if Sector.FProgressEnabled and (Sector.Count > 0) then Sector.DoProgress(Times);
          end;
      end;
      for X := FPending.Count - 1 downto 0 do TXSpaceChild(FPending.List^[X]).Progress(Times);
      if {$IFDEF FPC}Assigned(FBehaviours) and (FBehaviours.FCount > 0){$ELSE}Behaviours <> nil{$ENDIF} then FBehaviours.DoProgress(Times);
      if Assigned(FOnProgress) then FOnProgress(Self, Times.DeltaTime, Times.NewTime);
    end;
    FDestructionQueue.Clean;
    FSorting := False;
  end;
end;
{ @end $828264 }

{ @routine $82839C TXSpacePartition_BuildList }
procedure TXSpacePartition.BuildList(var RCI: TRenderContextInfo);
begin
  if FShowGrid then BuildListVisibleDebug(RCI);
end;
{ @end $82839C }

{ @routine $8283AC TXSpacePartition_Blended }
function TXSpacePartition.Blended: Boolean;
begin
  Result := True;
end;
{ @end $8283AC }

{ @routine $8283B0 TXSpacePartition_AddNewChild }
function TXSpacePartition.AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := inherited AddNewChild(ChildClass);
end;
{ @end $8283B0 }

{ @routine $8283B8 TXSpacePartition_AddNewChildFirst }
function TXSpacePartition.AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := inherited AddNewChildFirst(ChildClass);
end;
{ @end $8283B8 }

{ @routine $8283C0 TXSpacePartition_AddChild }
procedure TXSpacePartition.AddChild(Child: TOSWBaseSceneObject);
begin
  inherited AddChild(Child);
  Inc(FUniqIdCounter);
  AddSpaceChild(Child);
  if GetCount > FUniqIdCounter then FUniqIdCounter := GetCount;
end;
{ @end $8283C0 }

{ @routine $828400 TXSpacePartition_DeleteChildren }
procedure TXSpacePartition.DeleteChildren;
var
  Child: TOSWBaseSceneObject;
begin
  ClearUniqList;
  ResetUniqCounter;
  while GetCount > 0 do
  begin
    Child := Get(GetCount - 1);
    Remove(Child, False);
    Child.Destroy;
  end;
end;
{ @end $828400 }

{ @routine $828450 TXSpacePartition_ResetUniqCounter }
procedure TXSpacePartition.ResetUniqCounter;
begin
  FUniqIdCounter := 0;
  FUniqNullIndex := 0;
end;
{ @end $828450 }

procedure TXSpacePartition.DeletePlayerChildren;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  ClearUniqList;
  ResetUniqCounter;
  for I := GetCount - 1 downto 0 do
  begin
    Child := Get(I);
    if (Child is TXGameObject) and Assigned(TXGameObject(Child).FOwnerPlayer) then
    begin
      Remove(Child, False);
      Child.Destroy;
    end;
  end;
end;

{ @routine $828464 TXSpacePartition_Insert }
procedure TXSpacePartition.Insert(Index: Integer; Child: TOSWBaseSceneObject);
begin
  inherited Insert(Index, Child);
  InsertSpaceChild(Index, Child);
end;
{ @end $828464 }

{ @routine $828488 TXSpacePartition_Remove }
procedure TXSpacePartition.Remove(Child: TOSWBaseSceneObject; KeepChildren: Boolean);
begin
  if {$IFDEF FPC}(Child <> nil) and (Child.ClassType = TXGameObject){$ELSE}(Child is TXGameObject){$ENDIF} and (TXGameObject(Child).FUniqueID > 0) then
  begin
    FUniqueObjects.Put(TXGameObject(Child).FUniqueID, nil);
    TXGameObject(Child).FUniqueID := 0;
  end;
  RemoveSpaceChild(Child, KeepChildren);
  inherited Remove(Child, KeepChildren);
end;
{ @end $828488 }

{ @routine $8284E4 TXSpacePartition_DoCollided }
procedure TXSpacePartition.DoCollided(First, Second: TOSWBaseSceneObject);
begin
  TXGameObject(First).DoCollidedMesh(First, Second);
end;
{ @end $8284E4 }

{ @routine $8284EC TXSpacePartition_DoUnCollided }
procedure TXSpacePartition.DoUnCollided(First, Second: TOSWBaseSceneObject);
begin
  TXGameObject(First).DoUncollidedMesh(First, Second);
end;
{ @end $8284EC }

{ @routine $8284F4 TXSpacePartition_FindUniqueIDByGameObject }
function TXSpacePartition.FindUniqueIDByGameObject(Obj: TOSWBaseSceneObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := FUniqueObjects.Count - 1 downto 0 do
    if FUniqueObjects.List^[I] = Obj then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $8284F4 }

{ @routine $828528 TXSpacePartition_GetGameObjectByUniqueID }
function TXSpacePartition.GetGameObjectByUniqueID(ID: Integer): TOSWBaseSceneObject;
begin
  if (ID > 0) and (ID < FUniqueObjects.Count) then
    Result := TOSWBaseSceneObject({$IFDEF FPC}FUniqueObjects.List^[ID]{$ELSE}FUniqueObjects.Get(ID){$ENDIF})
  else
    Result := nil;
end;
{ @end $828528 }

{ @routine $828554 TXSpacePartition_AddGameObjectToUniqList }
function TXSpacePartition.AddGameObjectToUniqList(Obj: TOSWBaseSceneObject): Integer;
begin
  if {$IFDEF FPC}(Obj <> nil) and (Obj.ClassType = TXGameObject){$ELSE}(Obj is TXGameObject){$ENDIF} and TXGameObject(Obj).FActive then
  begin
    if (TXGameObject(Obj).FUniqueID > 0) and
       ((TXGameObject(Obj).FUniqueID >= FUniqueObjects.Count) or
        (Obj <> {$IFDEF FPC}FUniqueObjects.List^[TXGameObject(Obj).FUniqueID]{$ELSE}FUniqueObjects.Get(TXGameObject(Obj).FUniqueID){$ENDIF})) then TXGameObject(Obj).FUniqueID := 0;
    if TXGameObject(Obj).FUniqueID <= 0 then
    begin
      if (FUniqNullIndex > 0) and (FUniqNullIndex < FUniqueObjects.Count) and
         ({$IFDEF FPC}FUniqueObjects.List^[FUniqNullIndex]{$ELSE}FUniqueObjects.Get(FUniqNullIndex){$ENDIF} = nil) then
      begin
        TXGameObject(Obj).FUniqueID := FUniqNullIndex;
        FUniqueObjects.Put(FUniqNullIndex, Obj);
        FUniqNullIndex := 0;
      end
      else
      begin
        TXGameObject(Obj).FUniqueID := FUniqueObjects.Count;
        FUniqueObjects.Add(Obj);
      end;
    end;
    Result := TXGameObject(Obj).FUniqueID;
  end
  else Result := 0;
end;
{ @end $828554 }

{ @routine $828630 TXSpacePartition_ClearUniqList }
procedure TXSpacePartition.ClearUniqList;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    if {$IFDEF FPC}(Get(I) <> nil) and (Get(I).ClassType = TXGameObject){$ELSE}Get(I) is TXGameObject{$ENDIF} then TXGameObject(Get(I)).FUniqueID := 0;
  if FUniqueObjects <> nil then
  begin
    FUniqueObjects.Clear;
    FUniqueObjects.Push(nil);
  end;
end;
{ @end $828630 }

{ @routine $828694 TXSpacePartition_ChangeUniqIDIndex }
procedure TXSpacePartition.ChangeUniqIDIndex(Obj: TOSWBaseSceneObject; ID: Integer);
begin
  if (TXGameObject(Obj).FUniqueID > 0) and (TXGameObject(Obj).FUniqueID < FUniqueObjects.Count) and
     (Obj = FUniqueObjects.Get(TXGameObject(Obj).FUniqueID)) then
    FUniqueObjects.Put(TXGameObject(Obj).FUniqueID, nil);
  TXGameObject(Obj).FUniqueID := 0;
  if ID > 0 then
  begin
    if ID >= FUniqueObjects.Count then
    begin
      if ID >= FUniqueObjects.Capacity then FUniqueObjects.Capacity := ID + 4096;
      FUniqueObjects.Count := ID + 1;
    end;
    TXGameObject(Obj).FUniqueID := ID;
    FUniqueObjects.Put(ID, Obj);
  end;
end;
{ @end $828694 }

{ @routine $828728 TXSpacePartition_AddToDestroyList }
procedure TXSpacePartition.AddToDestroyList(Obj: TObject);
begin
  if FDestructionQueue.IndexOf(Obj) = -1 then FDestructionQueue.Add(Obj);
end;
{ @end $828728 }

function TXSpacePartition.IndexDestroyList(Obj: TObject): Integer;
begin
  Result := FDestructionQueue.IndexOf(Obj);
end;

{ @routine $828750 TXSpacePartition_ClearDestroyList }
procedure TXSpacePartition.ClearDestroyList;
begin
  FDestructionQueue.Clear;
end;
{ @end $828750 }

// @unit-initialization $82878C
// @unit-finalization $82875C
initialization
{$IFDEF FPC}{$IFNDEF LINUX}
finalization
  gSectorCullFlags := nil;
  gMatPoolPrepBuf := nil;
  gPendingBoneBakes := nil;
  gPendingBoneBakeMats := nil;
  gPreparedStaticInsts := nil;
{$ENDIF}{$ENDIF}
end.
