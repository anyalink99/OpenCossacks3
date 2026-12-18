unit XLODActor;

interface

uses Classes, SysUtils, XBaseActor, XMeshObjectsLibrary, XShaderLOD, XLightShader, OSWScene, OSWImposter, OSWMisc, OSWState, OSWTexture, OSWVectorFileObjects, OSWGeometry, OSWPersistentClasses, OSWSerializer, OSWOctree, OSWVectorLists;

type
  TXLODActor = class;
  TXLODActorCollection = class;
  TXLODActorItem = class(TObject) // @size $88
  public
    Owner: TXLODActorCollection; // @offset $04
    Index: Integer; // @offset $08
    FFileName: AnsiString; // @offset $0C
    Dimensions: TVector; // @offset $10
    DimensionsValid: Boolean; // @offset $20
    Minimum: TAffineVector; // @offset $24
    Maximum: TAffineVector; // @offset $30
    BoundsValid: Boolean; // @offset $3C
    Center: TAffineVector; // @offset $40
    CenterValid: Boolean; // @offset $4C
    FDistanceMin: Single; // @offset $50
    DistanceMin2: Single; // @offset $54
    FDistanceMax: Single; // @offset $58
    DistanceMax2: Single; // @offset $5C
    MeshData: TXMeshObjectsData; // @offset $60
    OwnsHandles: Boolean; // @offset $64
    FScaleFrames: Integer; // @offset $68
    FTangentSpace: Boolean; // @offset $6C
    FTangentSpaceFake: Boolean; // @offset $6D
    FBinormalsTexCoordIndex: Integer; // @offset $70
    FTangentsTexCoordIndex: Integer; // @offset $74
    FWeightsTexCoordIndex: Integer; // @offset $78
    FMatIndicesTexCoordIndex: Integer; // @offset $7C
    FTangentSpaceFileName: AnsiString; // @offset $80
    TangentSpaceReady: Boolean; // @offset $84
    FrameInterpolation: TActorFrameInterpolation; // @offset $85
    constructor Create(AOwner: TXLODActorCollection); // @addr $560AF4
    destructor Destroy; override;// @addr $560BA4
    procedure SetDistanceMin(Value: Single); // @addr $560BD8
    procedure SetDistanceMax(Value: Single); // @addr $560C00
    procedure DestroyHandleList; // @addr $560C28
    function AxisAlignedDimensionsUnscaled: TVector; // @addr $560C3C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure CalculateExtents; // @addr $560CD4
    procedure GetExtents(var Lo, Hi: TAffineVector); // @addr $560F50
    procedure GetExtentsFrame(Frame: Integer; var Lo, Hi: TAffineVector); // @addr $560F80
    function GetMaxExtent: TAffineVector; // @addr $5610D0 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetBarycenter: TAffineVector; // @addr $5610F8 @ida "void __usercall $name(void *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure LoadFromFile(const Path: AnsiString); // @addr $56119C
    procedure LoadFromStream(const Path: AnsiString; Stream: TStream); // @addr $561200
    function GetFirstMorphableMeshObject: TMorphableMeshObject; // @addr $561528
    procedure StructureChanged; // @addr $56157C
    function OwnerBaseMesh: TOSWBaseMesh; // @addr $56174C
    function RayCastIntersect(const Start, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $561594
    procedure DeleteMorphTarget(Frame: Integer); // @unbound
    procedure SaveToStream(const Path: AnsiString; Stream: TStream); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure AddFromStream(const Path: AnsiString; Stream: TStream); // @unbound
    procedure AddFromFile(const Path: AnsiString); // @unbound
    function GetMinExtent: TAffineVector; // @unbound
    procedure ClearHandleList; // @unbound
    procedure Assign(Source: TXLODActorItem); // @unbound
  published
    property ItemIndex: Integer read Index;
    property FileName: AnsiString read FFileName write FFileName;
    property DistanceMin: Single read FDistanceMin write SetDistanceMin;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property ScaleFrames: Integer read FScaleFrames write FScaleFrames;
    property MeshObjectsData: TXMeshObjectsData read MeshData;
    property TangentSpace: Boolean read FTangentSpace write FTangentSpace;
    property TangentSpaceFake: Boolean read FTangentSpaceFake write FTangentSpaceFake;
    property BinormalsTexCoordIndex: Integer read FBinormalsTexCoordIndex write FBinormalsTexCoordIndex;
    property TangentsTexCoordIndex: Integer read FTangentsTexCoordIndex write FTangentsTexCoordIndex;
    property WeightsTexCoordIndex: Integer read FWeightsTexCoordIndex write FWeightsTexCoordIndex;
    property MatIndicesTexCoordIndex: Integer read FMatIndicesTexCoordIndex write FMatIndicesTexCoordIndex;
    property TangentSpaceFileName: AnsiString read FTangentSpaceFileName write FTangentSpaceFileName;
  end;

  TXLODActorCollection = class(TObject) // @size $2C
  public
    Owner: TXLODActor; // @offset $04
    Name: AnsiString; // @offset $08
    Items: TPersistentObjectList; // @offset $0C
    Index: Integer; // @offset $10
    Octree: TOctree; // @offset $14
    Prepared: Boolean; // @offset $18
    FImposterBuilder: TOSWStaticImposterBuilder; // @offset $1C
    FImpostored: Boolean; // @offset $20
    FImposterFrame: Integer; // @offset $24
    OctreeLOD: Integer; // @offset $28
    constructor Create(AOwner: TXLODActor); // @addr $561754
    destructor Destroy; override;// @addr $5617B0
    procedure ClearLODList; // @addr $562260
    function AddLOD: TXLODActorItem; overload; // @addr $5622B0
    function GetLowerLOD(StartIndex, Steps: Integer): TXLODActorItem; // @addr $5622DC
    function GetLOD(ItemIndex: Integer): TXLODActorItem; // @addr $56233C
    function GetLODIndexByDistance(Distance2: Single): Integer; // @addr $562358
    function GetLODIndexMeshPoolByDistance(Distance2: Single): Integer; // @addr $562394
    function GetLODEqualDistance(MinDist, MaxDist: Single): TXLODActorItem; // @addr $5623E0
    function GetCountLOD: Integer; // @addr $562434
    procedure DestroyLODHandleList; // @addr $56243C
    function AxisAlignedDimensionsUnscaled: TVector; // @addr $562470 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure GetExtents(var Minimum, Maximum: TAffineVector); // @addr $5624AC
    procedure GetExtentsFrame(Frame: Integer; var Minimum, Maximum: TAffineVector); // @addr $5624F4
    function RayCastIntersect(const Start, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $562544
    procedure BuildOctree(Depth: Integer); // @addr $562570
    function OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector; Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean; // @addr $56262C
    function OctreeRayCastIntersect(const Origin, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $56276C
    function OctreeSphereSweepIntersect(const Origin, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector): Boolean; // @addr $562878
    procedure DestroyOctree; // @addr $562618
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $5617EC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $561B80
    procedure SetImpostored(Value: Boolean); // @addr $562988
    function OctreeAABBIntersect(const Box: TAABB; ObjMatrix, InvObjMatrix: TMatrix; Triangles: TAffineVectorList): Boolean; // @unbound
    function OctreeTriangleIntersect(const A, B, C: TAffineVector): Boolean; // @unbound
    function OctreePointInMesh(const Point: TVector): Boolean; // @unbound
    procedure SetLODListToStrings(Strings: TStrings); // @unbound
    function GetBarycenter: TAffineVector; // @unbound
    procedure DeleteMorphTarget(Frame: Integer); // @unbound
    procedure ClearLODHandleList; // @unbound
    procedure RebuildLODListIndex; // @unbound
    function GetLowerLODIndex(StartIndex, Steps: Integer): Integer; // @unbound
    function GetLODByDistance(Distance2: Single): TXLODActorItem; // @unbound
    procedure RemoveLOD(Index: Integer); overload; // @unbound
    procedure RemoveLOD(Item: TXLODActorItem); overload; // @unbound @identity RemoveLODItem
    procedure AddLOD(Item: TXLODActorItem); overload; // @unbound @identity AddLODItem
    procedure AssignLODList(Source: TPersistentObjectList); // @unbound
    procedure Assign(Source: TXLODActorCollection); // @unbound
    function AddFromStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property ActorName: AnsiString read Name write Name;
    property CollectionIndex: Integer read Index;
    property ImposterBuilder: TOSWStaticImposterBuilder read FImposterBuilder;
    property Impostored: Boolean read FImpostored write FImpostored;
    property ImposterFrame: Integer read FImposterFrame write FImposterFrame;
  end;

  TXLODActor = class(TXBaseActor) // @size $1E0 @methodorder source
  public
    Actors: TPersistentObjectList; // @offset $158
    FActorIndex: Integer; // @offset $15C
    FLODIndex: Integer; // @offset $160
    FSqrDistanceToCamera: Single; // @offset $164
    FDistanceMax: Single; // @offset $168
    FDistanceMax2: Single; // @offset $16C
    FCurrentItem: TXLODActorItem; // @offset $170
    FLibActorName: AnsiString; // @offset $174
    FFileNameTransformationFrameList: AnsiString; // @offset $178
    FMeshObjectsLibrary: TXMeshObjectsLibrary; // @offset $17C
    FHorizonRadiusFactor: Single; // @offset $180
    FSortID: Integer; // @offset $184
    FMeshPooled: Boolean; // @offset $188
    FMeshChildPooled: TXPoolOption; // @offset $189
    FMeshPoolMinDist: Single; // @offset $18C
    FMeshPoolMinDist2: Single; // @offset $190
    FMeshPoolMaxDist: Single; // @offset $194
    FMeshPoolMaxDist2: Single; // @offset $198
    FMeshPoolMinDistIM2: Single; // @offset $19C
    FMeshPoolMaxDistIM2: Single; // @offset $1A0
    FMeshChildPoolMaxDist: Single; // @offset $1A4
    FMeshChildPoolMaxDist2: Single; // @offset $1A8
    FShaderLODList: TXShaderLODList; // @offset $1AC
    ShaderLODPrepared: Boolean; // @offset $1B0
    FDynamicUniforms: TXDynamicUniforms; // @offset $1B4
    FAAGroup: Integer; // @offset $1B8
    FAAGroups: TPersistentObjectList; // @offset $1BC
    FLibItemOwner: TObject; // @offset $1C0
    UseCustomBounds: Boolean; // @offset $1C4
    Minimum: TAffineVector; // @offset $1C8
    Maximum: TAffineVector; // @offset $1D4
    function GetLODCount: Integer; // @addr $565538
    function GetActorCount: Integer; // @addr $56554C
    procedure SetActorIndex(Value: Integer); // @addr $565560
    function GetActorName: AnsiString; // @addr $565570
    procedure SetActorName(const Value: AnsiString); // @addr $5655A0
    procedure SetLODIndex(Value: Integer); // @addr $5655E8
    function GetCurrentLODActorCollection: TXLODActorCollection; // @addr $5656C0
    function GetCurrentLODActorItem: TXLODActorItem; // @addr $565734
    function GetActor(Index: Integer): TXLODActorCollection; overload; // @addr $5658F4
    function GetLOD(Actor, LOD: Integer): TXLODActorItem; // @addr $565958
    function GetMeshObjectsByIndex(Actor, LOD: Integer): TMeshObjectList; // @addr $5657B0
    function GetMeshObjectsData: TXMeshObjectsData; // @addr $565814
    procedure SetDistanceMax(Distmax: Single); // @addr $565834
    procedure SetMeshPoolMinDist(Value: Single); // @addr $565864
    procedure SetMeshPoolMaxDist(Value: Single); // @addr $565894
    procedure SetMeshChildPoolMaxDist(Value: Single); // @addr $5658C4
    procedure DestroyHandle; override; // @addr $565500 @slot $40
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $56507C @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $56596C @slot $98
    function GetMeshObjects: TMeshObjectList; override; // @addr $5657EC @slot $BC
    procedure PerformAutoCentering; override; // @addr $5650AC @slot $C4
    procedure PerformAutoScaling; override; // @addr $565208 @slot $C8
    function GetHandleList: TPersistentObjectList; override; // @addr $565788 @slot $E4
    constructor Create(AOwner: TComponent); override; // @addr $562AC8 @slot $2C
    destructor Destroy; override;// @addr $562CB8
    procedure Assign(Source: TPersistent); override; // @addr $562D18 @slot $08
    procedure ResetCurrentLODActorItem; // @addr $5674DC
    procedure LoadTransformationFrameListFromFile(const FileName: AnsiString); // @addr $5644B0
    procedure PrepareColorMaterial; // @addr $5652FC
    procedure DoRenderPrepare(var RCI: TRenderContextInfo); // @addr $565A0C
    procedure DoFullRenderPrepare(var RCI: TRenderContextInfo); // @addr $565BB0
    function RequestImposterFor(Index: Integer; Material: TOSWLibMaterial): TImposter; // @addr $565DBC
    procedure UnRequestImposter(Imposter: TImposter); // @addr $565E18
    function ImposterBoundingSphereRadius(Imposter: TObject): Single; // @addr $565E2C
    procedure ImposterRender(var RCI: TRenderContextInfo; Imposter: TObject); // @addr $565E68
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $562EC0 @slot $CC
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $564518 @slot $D4
    procedure DoLODRender(var RCI: TRenderContextInfo); // @addr $565974
    function RayCastIntersect(Actor: Integer; const Origin, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $565C90
    function OctreeRayCastIntersectTriInfo(Actor: Integer; const Origin, Direction: TVector; Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean; // @addr $565CC0
    function OctreeRayCastIntersect(Actor: Integer; const Origin, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $565D14
    function OctreeSphereSweepIntersect(Actor: Integer; const Origin, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector): Boolean; // @addr $565D64
    procedure LoadFromStream(const Path: AnsiString; Stream: TStream); override; // @addr $562F24 @slot $D0
    procedure PrepareBuildActorData; // @addr $562BA8
    procedure DestroyActorList; // @addr $562C8C
    function AddActor: TXLODActorCollection; // @addr $5655F8
    procedure ClearActorList; // @addr $565624
    function GetActorExists(Index: Integer): Boolean; // @addr $56566C
    function GetLODExists(Actor, LOD: Integer): Boolean; // @addr $565688
    procedure LowerCurrentLODActor(Steps: Integer); // @addr $5656E8
    function GetActor(const Name: AnsiString): TXLODActorCollection; overload; // @addr $565904 @identity GetActorByName
    procedure GetMeshPoolDistIM; // @addr $567064
    procedure DestroyImposterHandles; // @addr $5673D0
    procedure PrepareDistanceMax; // @addr $567430
    procedure SaveToStream(const Path: AnsiString; Stream: TStream); override; // @addr $56457C @slot $D8
    function ToString: AnsiString; override; // @addr $567350 @slot $44
    procedure DoPoolRenderDrawArrays(var RCI: TRenderContextInfo; const Matrix: TMatrix); // @addr $5661A0
    procedure EndPoolRenderDrawArrays(var RCI: TRenderContextInfo); // @addr $566E78
    procedure BeginPoolRenderDrawArrays(var RCI: TRenderContextInfo; Instances: Integer); // @addr $566078
    procedure DoShaderLODTestGPU(Shader: TOSWShader); // @addr $567298
    procedure AddFromStream(const Path: AnsiString; Stream: TStream); // @unbound
    procedure UnRequestImposterFor(Index: Integer; Material: TOSWLibMaterial); // @unbound
    procedure DeleteMorphTarget(Frame: Integer); // @unbound
    procedure SaveTransformationFrameListToFile(const FileName: AnsiString); // @unbound
    procedure AddTransformationFrameListFromFile(const FileName: AnsiString); // @unbound
    procedure DoPoolRender(var RCI: TRenderContextInfo; const Matrix: TMatrix); // @unbound
    procedure EndPoolRender(var RCI: TRenderContextInfo); // @unbound
    procedure BeginPoolRender(var RCI: TRenderContextInfo); // @unbound
    procedure GetExtents(var Minimum, Maximum: TAffineVector); // @unbound
    function GetLowerCurrentLODActorIndex(Steps: Integer): Integer; // @unbound
    function GetLowerCurrentLODActorItem(Steps: Integer): TXLODActorItem; // @unbound
    procedure RebuildLODListIndex(Actor: Integer); // @unbound
    procedure ClearLODList(Actor: Integer); // @unbound
    procedure RemoveLOD(Actor: Integer; Item: TXLODActorItem); overload; // @unbound @identity RemoveLODItem
    procedure RemoveLOD(Actor, LOD: Integer); overload; // @unbound
    function AddLOD(Actor: Integer): TXLODActorItem; // @unbound
    procedure RebuildActorListIndex; // @unbound
    procedure RemoveActor(Actor: TXLODActorCollection); overload; // @unbound @identity RemoveActorItem
    procedure RemoveActor(Actor: Integer); overload; // @unbound
    procedure CreateActorList; // @unbound
    procedure SetActorListToStrings(Strings: TStrings); // @unbound
    procedure AddFromFile(const Path: AnsiString); // @unbound
    {$IFDEF FPC}{$IFNDEF LINUX}
    function TrySubmitInstancedMesh(var RCI: TRenderContextInfo; const ModelMat: TMatrix;
      const TeamColor: TVector; TexId: Cardinal; AlphaTest: Single; TwoSided: Boolean): Boolean;
    function TrySubmitInstancedSkinnedMesh(var RCI: TRenderContextInfo;
      CurItem: TXLODActorItem; const ModelMat: TMatrix; Dist2: Single;
      AnimStart, AnimEnd, RawFrame, RawNextFrame: Integer; FrameDelta: Single;
      HasCustColor: Boolean; const CustColor: TVector; ProjScale: Single): Boolean;
    function SubmitPreparedSkinnedInstanced(Skinned: TSkinnedMeshObject;
      BoneCount, LodLevel, Frame, Following, QuantStep: Integer;
      const ModelMat: TMatrix; HasCustColor: Boolean; const CustColor: TVector): Boolean;
    {$ENDIF}{$ENDIF}
  published
    property LODCount: Integer read GetLODCount;
    property LODIndex: Integer read FLODIndex write SetLODIndex;
    property DirectLODIndex: Integer read FLODIndex write FLODIndex;
    property ActorCount: Integer read GetActorCount;
    property ActorIndex: Integer read FActorIndex write SetActorIndex;
    property DirectActorIndex: Integer read FActorIndex write FActorIndex;
    property ActorName: AnsiString read GetActorName write SetActorName;
    property SqrDistanceToCamera: Single read FSqrDistanceToCamera write FSqrDistanceToCamera;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property DistanceMax2: Single read FDistanceMax2;
    property CurrentLODActorItem: TXLODActorItem read GetCurrentLODActorItem;
    property CurrentLODActorCollection: TXLODActorCollection read GetCurrentLODActorCollection;
    property LibActorName: AnsiString read FLibActorName write FLibActorName;
    property FileNameTransformationFrameList: AnsiString read FFileNameTransformationFrameList write FFileNameTransformationFrameList;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary write FMeshObjectsLibrary;
    property HorizonRadiusFactor: Single read FHorizonRadiusFactor write FHorizonRadiusFactor;
    property SortID: Integer read FSortID write FSortID;
    property MeshPooled: Boolean read FMeshPooled write FMeshPooled;
    property MeshChildPooled: TXPoolOption read FMeshChildPooled write FMeshChildPooled;
    property MeshPoolMinDist: Single read FMeshPoolMinDist write SetMeshPoolMinDist;
    property MeshPoolMinDist2: Single read FMeshPoolMinDist2;
    property MeshPoolMaxDist: Single read FMeshPoolMaxDist write SetMeshPoolMaxDist;
    property MeshPoolMaxDist2: Single read FMeshPoolMaxDist2;
    property MeshPoolMinDistIM2: Single read FMeshPoolMinDistIM2;
    property MeshPoolMaxDistIM2: Single read FMeshPoolMaxDistIM2;
    property MeshChildPoolMaxDist: Single read FMeshChildPoolMaxDist write SetMeshChildPoolMaxDist;
    property MeshChildPoolMaxDist2: Single read FMeshChildPoolMaxDist2;
    property ShaderLODList: TXShaderLODList read FShaderLODList;
    property DynamicUniforms: TXDynamicUniforms read FDynamicUniforms;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AAGroups: TPersistentObjectList read FAAGroups;
    property LibItemOwner: TObject read FLibItemOwner write FLibItemOwner;
  end;

const
  cTImposterOptions: array[TImposterOption] of AnsiString = ('impoBlended', 'impoAlphaTest', 'impoPerspectiveCorrection', 'impoRotated'); // @addr $8F6318

function GetCurrentDrawMeshObjectsData: TXMeshObjectsData; // @addr $560AEC
{$IFDEF FPC}{$IFNDEF LINUX}
procedure ComputeSkinnedInstLodAndPoseKey(Skinned: TSkinnedMeshObject;
  CurItem: TXLODActorItem; const ModelMat: TMatrix;
  Dist2, BoundsDiag, ProjScale: Single;
  AnimStart, AnimEnd, RawFrame, RawNextFrame: Integer; FrameDelta: Single;
  IgnoreMaterials, IsPrinting: Boolean;
  out LodLevel, Frame, Following, QuantStep: Integer; out Valid: Boolean);
procedure EnsureSkinnedBoneMatricesReady(Skinned: TSkinnedMeshObject);
function ComputeSkinnedPoseMatricesThreadSafe(
  Skinned: TSkinnedMeshObject;
  Frame, Following, QuantStep: Integer;
  OutBoneMats3x4: PSingle;
  MaxBones: Integer): Boolean;
{$ENDIF}{$ENDIF}
implementation

uses XMisc, OSWXOpenGL, OSWOpenGL, XTypes, debug, OSWApplicationFileIO, OSWContext, OSWFileOSM
  {$IFDEF FPC}{$IFNDEF LINUX}, XGPUInstancer, XPortSettings{$ENDIF}{$ENDIF}
  {$IFDEF EDITOR}, XConst{$ENDIF};

var
  PooledMeshData: TXMeshObjectsData = nil; // @addr $8F6328
{$IFDEF FPC}
const
  cPoolBatchFlushVertices = 262144;
  cPoolSkinCacheSize = 1024;
  cPoolSkinCacheMask = cPoolSkinCacheSize - 1;
  cPoolLerpSkinCacheSize = 2048;
  cPoolLerpSkinCacheMask = cPoolLerpSkinCacheSize - 1;
  cGpuBonePoseCacheSize = 2048;
  cGpuBonePoseCacheMask = cGpuBonePoseCacheSize - 1;

type
  PPoolSkinCacheEntry = ^TPoolSkinCacheEntry;
  TPoolSkinCacheEntry = record
    Mesh: TSkinnedMeshObject;
    VertData: Pointer;
    Frame: Integer;
    VertCount: Integer;
    BoneCount: Integer;
    HasNormals: Boolean;
    Positions: array of TAffineVector;
    Normals: array of TAffineVector;
  end;

  PPoolLerpSkinCacheEntry = ^TPoolLerpSkinCacheEntry;
  TPoolLerpSkinCacheEntry = record
    Mesh: TSkinnedMeshObject;
    VertData: Pointer;
    Frame: Integer;
    Following: Integer;
    QuantStep: Integer;
    VertCount: Integer;
    BoneCount: Integer;
    HasNormals: Boolean;
    Positions: array of TAffineVector;
    Normals: array of TAffineVector;
  end;

  PGpuBonePoseCacheEntry = ^TGpuBonePoseCacheEntry;
  TGpuBonePoseCacheEntry = record
    Mesh: TSkinnedMeshObject;
    Frame: Integer;
    Following: Integer;
    QuantStep: Integer;
    BoneCount: Integer;
    Matrices: array of TMatrix;
  end;

var
  gPoolSkinCache: array[0..cPoolSkinCacheSize - 1] of TPoolSkinCacheEntry;
  gPoolLerpSkinCache: array[0..cPoolLerpSkinCacheSize - 1] of TPoolLerpSkinCacheEntry;
  gGpuBonePoseCache: array[0..cGpuBonePoseCacheSize - 1] of TGpuBonePoseCacheEntry;
  gPoolScratchPos: array of TAffineVector;
  gPoolScratchNorm: array of TAffineVector;
  gPoolBoneMatPtrs: array of PMatrix;
  gPoolLerpBoneMats: array of TMatrix;
  {$IFNDEF LINUX}
  gSkinnedInstPoseBuf: array of TMatrix;
  {$ENDIF}

procedure InvalidatePoolSkinCache;
var
  I: Integer;
begin
  for I := 0 to cPoolSkinCacheSize - 1 do
    gPoolSkinCache[I].Mesh := nil;
  for I := 0 to cPoolLerpSkinCacheSize - 1 do
    gPoolLerpSkinCache[I].Mesh := nil;
  for I := 0 to cGpuBonePoseCacheSize - 1 do
    gGpuBonePoseCache[I].Mesh := nil;
end;

{$IFNDEF LINUX}
procedure InvalidateActorItemGpuCache(Item: TXLODActorItem);
var
  I: Integer;
  Meshes: TMeshObjectList;
begin
  if (Item = nil) or (Item.MeshData = nil) then Exit;
  Meshes := Item.MeshData.MeshObjects;
  if Meshes <> nil then
    for I := 0 to Meshes.Count - 1 do
      if Meshes.List^[I] <> nil then
        GpuInstancerInvalidateMesh(Meshes.List^[I]);
  GpuInstancerInvalidateMesh(Item.MeshData);
  GpuInstancerInvalidateMesh(Item);
end;
{$ENDIF}

function FastPoolSkinnedFrameToDrawArrays(Mesh: TSkinnedMeshObject; Frame: Integer;
  const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray;
  var VertexIndex: Integer; IgnoreMaterials: Boolean): Boolean;
var
  Group: TFGVertexNormalTexIndexList;
  VertCount, BoneCount, IdxCount, MaxBones, I, J, B, BoneID, OutIdx, VIdx: Integer;
  Slot: Cardinal;
  Entry: PPoolSkinCacheEntry;
  BoneMatrices: PMatrixArray;
  SrcVerts, SrcNorms, LocalPos, LocalNorm, ScratchPos, ScratchNorm, TexData: PAffineVectorArray;
  Weights: PVerticesBoneWeights;
  BW: PVertexBoneWeightArray;
  BM: PMatrix;
  VertexMap, NormalMap, TexMap: PListIntegers;
  W, vx, vy, vz, nx, ny, nz, px, py, pz, rnx, rny, rnz: Single;
  m00, m01, m02, m10, m11, m12, m20, m21, m22, m30, m31, m32: Single;
  CacheHit: Boolean;
begin
  Result := False;
  if (Mesh = nil) or (Mesh.FaceGroups.Count = 0) then Exit;
  if not (TObject(Mesh.FaceGroups.List^[0]) is TFGVertexNormalTexIndexList) then Exit;
  Group := TFGVertexNormalTexIndexList(Mesh.FaceGroups.List^[0]);
  VertCount := Mesh.Vertices.Count;
  BoneCount := Mesh.BoneFrames.Count;
  if (VertCount <= 0) or (BoneCount <= 0) or (Mesh.VerticesBonesWeights = nil) or (Mesh.BonesPerVertex <= 0) then Exit;
  if (Mesh.FrameCount > 0) and ((Frame < 0) or (Frame >= Mesh.FrameCount)) then Exit;
  if (not IgnoreMaterials) and (Mesh.Normals.Count < VertCount) then Exit;
  IdxCount := Group.VertexIndices.Count;
  if IdxCount <= 0 then
  begin
    Inc(vSkinnedMeshesCount);
    vBonesCount := vBonesCount + BoneCount;
    Result := True;
    Exit;
  end;
  VertexMap := Group.VertexIndices.Data;
  if VertexMap = nil then Exit;
  NormalMap := nil;
  TexMap := nil;
  TexData := nil;
  if not IgnoreMaterials then
  begin
    TexData := Mesh.TexCoords.Data;
    if TexData = nil then Exit;
    if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
    else NormalMap := VertexMap;
    if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
    else TexMap := VertexMap;
    if (NormalMap = nil) or (TexMap = nil) then Exit;
  end;

  Slot := Cardinal(((PtrUInt(Mesh) shr 4) xor (PtrUInt(Cardinal(Frame)) * 2654435761)) and cPoolSkinCacheMask);
  Entry := @gPoolSkinCache[Slot];
  CacheHit := (Entry^.Mesh = Mesh) and
              (Entry^.Frame = Frame) and
              (Entry^.VertCount = VertCount) and
              (Entry^.VertData = Mesh.Vertices.Data) and
              (Entry^.BoneCount = BoneCount) and
              (IgnoreMaterials or Entry^.HasNormals);

  if not CacheHit then
  begin
    if Length(gPoolBoneMatPtrs) < BoneCount then
      SetLength(gPoolBoneMatPtrs, BoneCount);
    for B := 0 to BoneCount - 1 do
    begin
      BoneMatrices := Mesh.BoneFrames[B].LocalMatrixList;
      if BoneMatrices = nil then Exit;
      gPoolBoneMatPtrs[B] := @BoneMatrices^[Frame];
    end;
    if Length(Entry^.Positions) < VertCount then
      SetLength(Entry^.Positions, VertCount);
    if (not IgnoreMaterials) and (Length(Entry^.Normals) < VertCount) then
      SetLength(Entry^.Normals, VertCount);
    SrcVerts := Mesh.Vertices.Data;
    Weights := Mesh.VerticesBonesWeights;
    MaxBones := Mesh.BonesPerVertex;
    LocalPos := @Entry^.Positions[0];
    if not IgnoreMaterials then
    begin
      SrcNorms := Mesh.Normals.Data;
      LocalNorm := @Entry^.Normals[0];
      for I := 0 to VertCount - 1 do
      begin
        vx := SrcVerts^[I][0]; vy := SrcVerts^[I][1]; vz := SrcVerts^[I][2];
        nx := SrcNorms^[I][0]; ny := SrcNorms^[I][1]; nz := SrcNorms^[I][2];
        px := 0; py := 0; pz := 0;
        rnx := 0; rny := 0; rnz := 0;
        BW := Weights^[I];
        for J := 0 to MaxBones - 1 do
        begin
          W := BW^[J].Weight;
          if PInteger(@W)^ = 0 then Break;
          BoneID := BW^[J].BoneID;
          if (BoneID >= 0) and (BoneID < BoneCount) then
          begin
            BM := gPoolBoneMatPtrs[BoneID];
            px := px + (vx * BM^[0, 0] + vy * BM^[1, 0] + vz * BM^[2, 0] + BM^[3, 0]) * W;
            py := py + (vx * BM^[0, 1] + vy * BM^[1, 1] + vz * BM^[2, 1] + BM^[3, 1]) * W;
            pz := pz + (vx * BM^[0, 2] + vy * BM^[1, 2] + vz * BM^[2, 2] + BM^[3, 2]) * W;
            rnx := rnx + (nx * BM^[0, 0] + ny * BM^[1, 0] + nz * BM^[2, 0]) * W;
            rny := rny + (nx * BM^[0, 1] + ny * BM^[1, 1] + nz * BM^[2, 1]) * W;
            rnz := rnz + (nx * BM^[0, 2] + ny * BM^[1, 2] + nz * BM^[2, 2]) * W;
          end;
        end;
        LocalPos^[I][0] := px; LocalPos^[I][1] := py; LocalPos^[I][2] := pz;
        LocalNorm^[I][0] := rnx; LocalNorm^[I][1] := rny; LocalNorm^[I][2] := rnz;
      end;
      Entry^.HasNormals := True;
    end
    else
    begin
      for I := 0 to VertCount - 1 do
      begin
        vx := SrcVerts^[I][0]; vy := SrcVerts^[I][1]; vz := SrcVerts^[I][2];
        px := 0; py := 0; pz := 0;
        BW := Weights^[I];
        for J := 0 to MaxBones - 1 do
        begin
          W := BW^[J].Weight;
          if PInteger(@W)^ = 0 then Break;
          BoneID := BW^[J].BoneID;
          if (BoneID >= 0) and (BoneID < BoneCount) then
          begin
            BM := gPoolBoneMatPtrs[BoneID];
            px := px + (vx * BM^[0, 0] + vy * BM^[1, 0] + vz * BM^[2, 0] + BM^[3, 0]) * W;
            py := py + (vx * BM^[0, 1] + vy * BM^[1, 1] + vz * BM^[2, 1] + BM^[3, 1]) * W;
            pz := pz + (vx * BM^[0, 2] + vy * BM^[1, 2] + vz * BM^[2, 2] + BM^[3, 2]) * W;
          end;
        end;
        LocalPos^[I][0] := px; LocalPos^[I][1] := py; LocalPos^[I][2] := pz;
      end;
      Entry^.HasNormals := False;
    end;
    Entry^.Mesh := Mesh;
    Entry^.VertData := Mesh.Vertices.Data;
    Entry^.Frame := Frame;
    Entry^.VertCount := VertCount;
    Entry^.BoneCount := BoneCount;
  end;

  LocalPos := @Entry^.Positions[0];
  m00 := Matrix[0, 0]; m01 := Matrix[0, 1]; m02 := Matrix[0, 2];
  m10 := Matrix[1, 0]; m11 := Matrix[1, 1]; m12 := Matrix[1, 2];
  m20 := Matrix[2, 0]; m21 := Matrix[2, 1]; m22 := Matrix[2, 2];
  m30 := Matrix[3, 0]; m31 := Matrix[3, 1]; m32 := Matrix[3, 2];
  OutIdx := VertexIndex;

  if not IgnoreMaterials then
  begin
    LocalNorm := @Entry^.Normals[0];
    if VertCount * 3 < IdxCount * 2 then
    begin
      if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
      if Length(gPoolScratchNorm) < VertCount then SetLength(gPoolScratchNorm, VertCount);
      ScratchPos := @gPoolScratchPos[0];
      ScratchNorm := @gPoolScratchNorm[0];
      for I := 0 to VertCount - 1 do
      begin
        vx := LocalPos^[I][0]; vy := LocalPos^[I][1]; vz := LocalPos^[I][2];
        ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
        ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
        ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
        nx := LocalNorm^[I][0]; ny := LocalNorm^[I][1]; nz := LocalNorm^[I][2];
        ScratchNorm^[I][0] := nx * m00 + ny * m10 + nz * m20;
        ScratchNorm^[I][1] := nx * m01 + ny * m11 + nz * m21;
        ScratchNorm^[I][2] := nx * m02 + ny * m12 + nz * m22;
      end;
      if (NormalMap = VertexMap) and (TexMap = VertexMap) then
      begin
        for I := 0 to IdxCount - 1 do
        begin
          VIdx := VertexMap^[I];
          OutVertices^[OutIdx] := ScratchPos^[VIdx];
          OutNormals^[OutIdx] := ScratchNorm^[VIdx];
          OutTexCoords^[OutIdx] := TexData^[VIdx];
          Inc(OutIdx);
        end;
      end
      else
      begin
        for I := 0 to IdxCount - 1 do
        begin
          OutVertices^[OutIdx] := ScratchPos^[VertexMap^[I]];
          OutNormals^[OutIdx] := ScratchNorm^[NormalMap^[I]];
          OutTexCoords^[OutIdx] := TexData^[TexMap^[I]];
          Inc(OutIdx);
        end;
      end;
    end
    else
    begin
      for I := 0 to IdxCount - 1 do
      begin
        VIdx := VertexMap^[I];
        vx := LocalPos^[VIdx][0]; vy := LocalPos^[VIdx][1]; vz := LocalPos^[VIdx][2];
        OutVertices^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
        OutVertices^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
        OutVertices^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
        VIdx := NormalMap^[I];
        nx := LocalNorm^[VIdx][0]; ny := LocalNorm^[VIdx][1]; nz := LocalNorm^[VIdx][2];
        OutNormals^[OutIdx][0] := nx * m00 + ny * m10 + nz * m20;
        OutNormals^[OutIdx][1] := nx * m01 + ny * m11 + nz * m21;
        OutNormals^[OutIdx][2] := nx * m02 + ny * m12 + nz * m22;
        OutTexCoords^[OutIdx] := TexData^[TexMap^[I]];
        Inc(OutIdx);
      end;
    end;
  end
  else
  begin
    if VertCount * 3 < IdxCount * 2 then
    begin
      if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
      ScratchPos := @gPoolScratchPos[0];
      for I := 0 to VertCount - 1 do
      begin
        vx := LocalPos^[I][0]; vy := LocalPos^[I][1]; vz := LocalPos^[I][2];
        ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
        ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
        ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
      end;
      for I := 0 to IdxCount - 1 do
      begin
        OutVertices^[OutIdx] := ScratchPos^[VertexMap^[I]];
        Inc(OutIdx);
      end;
    end
    else
    begin
      for I := 0 to IdxCount - 1 do
      begin
        VIdx := VertexMap^[I];
        vx := LocalPos^[VIdx][0]; vy := LocalPos^[VIdx][1]; vz := LocalPos^[VIdx][2];
        OutVertices^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
        OutVertices^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
        OutVertices^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
        Inc(OutIdx);
      end;
    end;
  end;

  VertexIndex := OutIdx;
  Inc(vSkinnedMeshesCount);
  vBonesCount := vBonesCount + BoneCount;
  Result := True;
end;

function FastPoolSkinnedLerpFrameToDrawArrays(Mesh: TSkinnedMeshObject; Frame, Following: Integer;
  Delta: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray;
  var VertexIndex: Integer; IgnoreMaterials: Boolean; IsBlend: Boolean = False): Boolean;
var
  Group: TFGVertexNormalTexIndexList;
  VertCount, BoneCount, IdxCount, MaxBones, I, J, B, BoneID, OutIdx, VIdx, QuantStep: Integer;
  Slot: Cardinal;
  Entry: PPoolLerpSkinCacheEntry;
  BoneMatrices: PMatrixArray;
  SrcVerts, SrcNorms, LocalPos, LocalNorm, ScratchPos, ScratchNorm, TexData: PAffineVectorArray;
  Weights: PVerticesBoneWeights;
  BW: PVertexBoneWeightArray;
  BM, BM0, BM1, BMDst: PMatrix;
  VertexMap, NormalMap, TexMap: PListIntegers;
  QDelta, InvDelta, W, vx, vy, vz, nx, ny, nz, px, py, pz, rnx, rny, rnz: Single;
  m00, m01, m02, m10, m11, m12, m20, m21, m22, m30, m31, m32: Single;
  CacheHit: Boolean;
begin
  if Delta <= 0.0 then
    QuantStep := 0
  else if Delta >= 1.0 then
    QuantStep := 32
  else
    QuantStep := Trunc(Delta * 32.0 + 0.5);

  if (Frame = Following) or (QuantStep <= 0) then
  begin
    Result := FastPoolSkinnedFrameToDrawArrays(Mesh, Frame, Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, IgnoreMaterials);
    if Result and IsBlend then
    begin
      Dec(vSkinnedMeshesCount);
      Inc(vSkinnedMeshesBlendCount);
    end;
    Exit;
  end;
  if QuantStep >= 32 then
  begin
    Result := FastPoolSkinnedFrameToDrawArrays(Mesh, Following, Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, IgnoreMaterials);
    if Result and IsBlend then
    begin
      Dec(vSkinnedMeshesCount);
      Inc(vSkinnedMeshesBlendCount);
    end;
    Exit;
  end;
  if IgnoreMaterials then
  begin
    if QuantStep >= 16 then
      Result := FastPoolSkinnedFrameToDrawArrays(Mesh, Following, Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, True)
    else
      Result := FastPoolSkinnedFrameToDrawArrays(Mesh, Frame, Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, True);
    if Result and IsBlend then
    begin
      Dec(vSkinnedMeshesCount);
      Inc(vSkinnedMeshesBlendCount);
    end;
    Exit;
  end;

  Result := False;
  if (Mesh = nil) or (Mesh.FaceGroups.Count = 0) then Exit;
  if not (TObject(Mesh.FaceGroups.List^[0]) is TFGVertexNormalTexIndexList) then Exit;
  Group := TFGVertexNormalTexIndexList(Mesh.FaceGroups.List^[0]);
  VertCount := Mesh.Vertices.Count;
  BoneCount := Mesh.BoneFrames.Count;
  if (VertCount <= 0) or (BoneCount <= 0) or (Mesh.VerticesBonesWeights = nil) or (Mesh.BonesPerVertex <= 0) then Exit;
  if (Mesh.FrameCount > 0) and ((Frame < 0) or (Frame >= Mesh.FrameCount) or (Following < 0) or (Following >= Mesh.FrameCount)) then Exit;
  if Mesh.Normals.Count < VertCount then Exit;
  IdxCount := Group.VertexIndices.Count;
  if IdxCount <= 0 then
  begin
    if IsBlend then Inc(vSkinnedMeshesBlendCount) else Inc(vSkinnedMeshesLerpCount);
    vBonesCount := vBonesCount + BoneCount;
    Result := True;
    Exit;
  end;
  VertexMap := Group.VertexIndices.Data;
  TexData := Mesh.TexCoords.Data;
  if (VertexMap = nil) or (TexData = nil) then Exit;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if (NormalMap = nil) or (TexMap = nil) then Exit;

  Slot := Cardinal(((PtrUInt(Mesh) shr 4) xor
    (PtrUInt(Cardinal(Frame)) * 2654435761) xor
    (PtrUInt(Cardinal(Following)) * 2246822519) xor
    (PtrUInt(Cardinal(QuantStep)) * 3266489917)) and cPoolLerpSkinCacheMask);
  Entry := @gPoolLerpSkinCache[Slot];
  CacheHit := (Entry^.Mesh = Mesh) and
              (Entry^.Frame = Frame) and
              (Entry^.Following = Following) and
              (Entry^.QuantStep = QuantStep) and
              (Entry^.VertCount = VertCount) and
              (Entry^.VertData = Mesh.Vertices.Data) and
              (Entry^.BoneCount = BoneCount) and
              Entry^.HasNormals;

  if not CacheHit then
  begin
    if Length(gPoolLerpBoneMats) < BoneCount then
      SetLength(gPoolLerpBoneMats, BoneCount);
    QDelta := QuantStep * 0.03125;
    InvDelta := 1.0 - QDelta;
    for B := 0 to BoneCount - 1 do
    begin
      BoneMatrices := Mesh.BoneFrames[B].LocalMatrixList;
      if BoneMatrices = nil then Exit;
      BM0 := @BoneMatrices^[Frame];
      BM1 := @BoneMatrices^[Following];
      BMDst := @gPoolLerpBoneMats[B];
      BMDst^[0, 0] := BM0^[0, 0] * InvDelta + BM1^[0, 0] * QDelta;
      BMDst^[0, 1] := BM0^[0, 1] * InvDelta + BM1^[0, 1] * QDelta;
      BMDst^[0, 2] := BM0^[0, 2] * InvDelta + BM1^[0, 2] * QDelta;
      BMDst^[1, 0] := BM0^[1, 0] * InvDelta + BM1^[1, 0] * QDelta;
      BMDst^[1, 1] := BM0^[1, 1] * InvDelta + BM1^[1, 1] * QDelta;
      BMDst^[1, 2] := BM0^[1, 2] * InvDelta + BM1^[1, 2] * QDelta;
      BMDst^[2, 0] := BM0^[2, 0] * InvDelta + BM1^[2, 0] * QDelta;
      BMDst^[2, 1] := BM0^[2, 1] * InvDelta + BM1^[2, 1] * QDelta;
      BMDst^[2, 2] := BM0^[2, 2] * InvDelta + BM1^[2, 2] * QDelta;
      BMDst^[3, 0] := BM0^[3, 0] * InvDelta + BM1^[3, 0] * QDelta;
      BMDst^[3, 1] := BM0^[3, 1] * InvDelta + BM1^[3, 1] * QDelta;
      BMDst^[3, 2] := BM0^[3, 2] * InvDelta + BM1^[3, 2] * QDelta;
    end;
    if Length(Entry^.Positions) < VertCount then
      SetLength(Entry^.Positions, VertCount);
    if Length(Entry^.Normals) < VertCount then
      SetLength(Entry^.Normals, VertCount);
    SrcVerts := Mesh.Vertices.Data;
    SrcNorms := Mesh.Normals.Data;
    Weights := Mesh.VerticesBonesWeights;
    MaxBones := Mesh.BonesPerVertex;
    LocalPos := @Entry^.Positions[0];
    LocalNorm := @Entry^.Normals[0];
    for I := 0 to VertCount - 1 do
    begin
      vx := SrcVerts^[I][0]; vy := SrcVerts^[I][1]; vz := SrcVerts^[I][2];
      nx := SrcNorms^[I][0]; ny := SrcNorms^[I][1]; nz := SrcNorms^[I][2];
      px := 0; py := 0; pz := 0;
      rnx := 0; rny := 0; rnz := 0;
      BW := Weights^[I];
      for J := 0 to MaxBones - 1 do
      begin
        W := BW^[J].Weight;
        if PInteger(@W)^ = 0 then Break;
        BoneID := BW^[J].BoneID;
        if (BoneID >= 0) and (BoneID < BoneCount) then
        begin
          BM := @gPoolLerpBoneMats[BoneID];
          px := px + (vx * BM^[0, 0] + vy * BM^[1, 0] + vz * BM^[2, 0] + BM^[3, 0]) * W;
          py := py + (vx * BM^[0, 1] + vy * BM^[1, 1] + vz * BM^[2, 1] + BM^[3, 1]) * W;
          pz := pz + (vx * BM^[0, 2] + vy * BM^[1, 2] + vz * BM^[2, 2] + BM^[3, 2]) * W;
          rnx := rnx + (nx * BM^[0, 0] + ny * BM^[1, 0] + nz * BM^[2, 0]) * W;
          rny := rny + (nx * BM^[0, 1] + ny * BM^[1, 1] + nz * BM^[2, 1]) * W;
          rnz := rnz + (nx * BM^[0, 2] + ny * BM^[1, 2] + nz * BM^[2, 2]) * W;
        end;
      end;
      LocalPos^[I][0] := px; LocalPos^[I][1] := py; LocalPos^[I][2] := pz;
      LocalNorm^[I][0] := rnx; LocalNorm^[I][1] := rny; LocalNorm^[I][2] := rnz;
    end;
    Entry^.Mesh := Mesh;
    Entry^.VertData := Mesh.Vertices.Data;
    Entry^.Frame := Frame;
    Entry^.Following := Following;
    Entry^.QuantStep := QuantStep;
    Entry^.VertCount := VertCount;
    Entry^.BoneCount := BoneCount;
    Entry^.HasNormals := True;
  end;

  LocalPos := @Entry^.Positions[0];
  LocalNorm := @Entry^.Normals[0];
  m00 := Matrix[0, 0]; m01 := Matrix[0, 1]; m02 := Matrix[0, 2];
  m10 := Matrix[1, 0]; m11 := Matrix[1, 1]; m12 := Matrix[1, 2];
  m20 := Matrix[2, 0]; m21 := Matrix[2, 1]; m22 := Matrix[2, 2];
  m30 := Matrix[3, 0]; m31 := Matrix[3, 1]; m32 := Matrix[3, 2];
  OutIdx := VertexIndex;

  if VertCount * 3 < IdxCount * 2 then
  begin
    if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
    if Length(gPoolScratchNorm) < VertCount then SetLength(gPoolScratchNorm, VertCount);
    ScratchPos := @gPoolScratchPos[0];
    ScratchNorm := @gPoolScratchNorm[0];
    for I := 0 to VertCount - 1 do
    begin
      vx := LocalPos^[I][0]; vy := LocalPos^[I][1]; vz := LocalPos^[I][2];
      ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
      ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
      ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
      nx := LocalNorm^[I][0]; ny := LocalNorm^[I][1]; nz := LocalNorm^[I][2];
      ScratchNorm^[I][0] := nx * m00 + ny * m10 + nz * m20;
      ScratchNorm^[I][1] := nx * m01 + ny * m11 + nz * m21;
      ScratchNorm^[I][2] := nx * m02 + ny * m12 + nz * m22;
    end;
    if (NormalMap = VertexMap) and (TexMap = VertexMap) then
    begin
      for I := 0 to IdxCount - 1 do
      begin
        VIdx := VertexMap^[I];
        OutVertices^[OutIdx] := ScratchPos^[VIdx];
        OutNormals^[OutIdx] := ScratchNorm^[VIdx];
        OutTexCoords^[OutIdx] := TexData^[VIdx];
        Inc(OutIdx);
      end;
    end
    else
    begin
      for I := 0 to IdxCount - 1 do
      begin
        OutVertices^[OutIdx] := ScratchPos^[VertexMap^[I]];
        OutNormals^[OutIdx] := ScratchNorm^[NormalMap^[I]];
        OutTexCoords^[OutIdx] := TexData^[TexMap^[I]];
        Inc(OutIdx);
      end;
    end;
  end
  else
  begin
    for I := 0 to IdxCount - 1 do
    begin
      VIdx := VertexMap^[I];
      vx := LocalPos^[VIdx][0]; vy := LocalPos^[VIdx][1]; vz := LocalPos^[VIdx][2];
      OutVertices^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
      OutVertices^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
      OutVertices^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
      VIdx := NormalMap^[I];
      nx := LocalNorm^[VIdx][0]; ny := LocalNorm^[VIdx][1]; nz := LocalNorm^[VIdx][2];
      OutNormals^[OutIdx][0] := nx * m00 + ny * m10 + nz * m20;
      OutNormals^[OutIdx][1] := nx * m01 + ny * m11 + nz * m21;
      OutNormals^[OutIdx][2] := nx * m02 + ny * m12 + nz * m22;
      OutTexCoords^[OutIdx] := TexData^[TexMap^[I]];
      Inc(OutIdx);
    end;
  end;

  VertexIndex := OutIdx;
  if IsBlend then Inc(vSkinnedMeshesBlendCount) else Inc(vSkinnedMeshesLerpCount);
  vBonesCount := vBonesCount + BoneCount;
  Result := True;
end;

function TryFastGpuSkinnedLODRender(Actor: TXLODActor; Item: TXLODActorItem;
  var RCI: TRenderContextInfo): Boolean;
var
  Meshes: TMeshObjectList;
  Skinned: TSkinnedMeshObject;
  ListHandle: Cardinal;
  MatLoc, BoneCount, ScaleF, First, Last, Frame, Following, QuantStep, B: Integer;
  Slot: Cardinal;
  Entry: PGpuBonePoseCacheEntry;
  BoneMatrices: PMatrixArray;
  QDelta: Single;
  IsLerp: Boolean;
begin
  Result := False;
  if RCI.IgnoreMaterials or (not Assigned(RCI.CurrentLibMaterial)) or Actor.GotColors then Exit;
  if not (stagHardwareSkinned in RCI.States.ShaderOptions) then Exit;
  if (RCI.States.AppliedShader = nil) or (not TOSWShader(RCI.States.AppliedShader).Enabled) then Exit;
  if (Actor.CurrentFrameBlend > -1) or (Item = nil) or (Item.MeshData = nil) then Exit;
  if not (Item.FrameInterpolation in [afpSkin, afpLSkin]) then Exit;
  Meshes := Item.MeshData.MeshObjects;
  if (Meshes = nil) or (Meshes.MeshMode <> 2) or (Meshes.Count <> 1) then Exit;
  if not (TObject(Meshes.List^[0]) is TSkinnedMeshObject) then Exit;
  Skinned := TSkinnedMeshObject(Meshes.List^[0]);
  if (not Skinned.FUseDisplayLists) or (Skinned.BoneFrames = nil) then Exit;
  BoneCount := Skinned.BoneFrames.Count;
  if BoneCount <= 0 then Exit;

  if stagTangentSpace in RCI.States.ShaderOptions then
  begin
    if not Assigned(Skinned.ShaderTangentList) then Exit;
    ListHandle := Skinned.ShaderTangentList.Handle;
  end
  else
  begin
    if not Assigned(Skinned.ShaderDrawList) then Exit;
    ListHandle := Skinned.ShaderDrawList.Handle;
  end;
  if ListHandle = 0 then Exit;

  if RCI.States.BoneMatricesLocation >= 0 then
    MatLoc := RCI.States.BoneMatricesLocation
  else
    MatLoc := Skinned.ShaderMatricesLocation;
  if MatLoc < 0 then Exit;

  ScaleF := Actor.ScaleFrames;
  if ScaleF <= 1 then
  begin
    Frame := Actor.FCurrentFrame;
    if Item.FrameInterpolation = afpLSkin then
      Following := Actor.NextFrameIndex
    else
      Following := Frame;
  end
  else
  begin
    First := (Actor.FStartFrame + (ScaleF - 1)) div ScaleF;
    Last := (Actor.FEndFrame - (ScaleF - 1)) div ScaleF;
    Frame := Actor.FCurrentFrame div ScaleF;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
    if Item.FrameInterpolation = afpLSkin then
    begin
      Following := Actor.NextFrameIndex div ScaleF;
      if Following > Last then Following := Last
      else if Following < First then Following := First;
    end
    else
      Following := Frame;
  end;

  if (Skinned.FrameCount > 0) and
     ((Frame < 0) or (Frame >= Skinned.FrameCount) or
      (Following < 0) or (Following >= Skinned.FrameCount)) then
    Exit;

  if (Item.FrameInterpolation = afpLSkin) and (Frame <> Following) then
  begin
    if Actor.CurrentFrameDelta <= 0.0 then
      QuantStep := 0
    else if Actor.CurrentFrameDelta >= 1.0 then
      QuantStep := 32
    else
      QuantStep := Trunc(Actor.CurrentFrameDelta * 32.0 + 0.5);
    if QuantStep <= 0 then
    begin
      Following := Frame;
      QuantStep := 0;
    end
    else if QuantStep >= 32 then
    begin
      Frame := Following;
      QuantStep := 0;
    end;
  end
  else
  begin
    Following := Frame;
    QuantStep := 0;
  end;

  IsLerp := QuantStep > 0;
  Slot := Cardinal(((PtrUInt(Skinned) shr 4) xor
    (PtrUInt(Cardinal(Frame)) * 2654435761) xor
    (PtrUInt(Cardinal(Following)) * 2246822519) xor
    (PtrUInt(Cardinal(QuantStep)) * 3266489917)) and cGpuBonePoseCacheMask);
  Entry := @gGpuBonePoseCache[Slot];

  if (Entry^.Mesh <> Skinned) or (Entry^.Frame <> Frame) or
     (Entry^.Following <> Following) or (Entry^.QuantStep <> QuantStep) or
     (Entry^.BoneCount <> BoneCount) or (Length(Entry^.Matrices) < BoneCount) then
  begin
    if Length(Entry^.Matrices) < BoneCount then
      SetLength(Entry^.Matrices, BoneCount);
    if not IsLerp then
    begin
      for B := 0 to BoneCount - 1 do
      begin
        BoneMatrices := Skinned.BoneFrames[B].LocalMatrixList;
        if BoneMatrices = nil then Exit;
        Entry^.Matrices[B] := BoneMatrices^[Frame];
      end;
    end
    else
    begin
      QDelta := QuantStep * 0.03125;
      for B := 0 to BoneCount - 1 do
      begin
        BoneMatrices := Skinned.BoneFrames[B].LocalMatrixList;
        if BoneMatrices = nil then Exit;
        MatrixLerp(BoneMatrices^[Frame], BoneMatrices^[Following], QDelta, Entry^.Matrices[B]);
      end;
    end;
    Entry^.Mesh := Skinned;
    Entry^.Frame := Frame;
    Entry^.Following := Following;
    Entry^.QuantStep := QuantStep;
    Entry^.BoneCount := BoneCount;
  end;

  glUniformMatrix4fvARB(MatLoc, BoneCount, False, @Entry^.Matrices[0][0][0]);
  glCallList(ListHandle);
  if IsLerp then
  begin
    Skinned.FLastFrame := -1;
    Inc(vGPUSkinnedMeshesLerpCount);
  end
  else
  begin
    Skinned.FLastFrame := Frame;
    Inc(vGPUSkinnedMeshesCount);
  end;
  Skinned.FLastBatchFrame := -1;
  Skinned.FLastIgnoreMaterials := False;
  vGPUBonesCount := vGPUBonesCount + BoneCount;
  vMeshesTriangleCount := vMeshesTriangleCount + Meshes.TriangleCount;
  Inc(vMeshesRenderCount);
  Result := True;
end;
{$ENDIF}

{ @routine $560AEC GetCurrentDrawMeshObjectsData }
function GetCurrentDrawMeshObjectsData: TXMeshObjectsData;
begin
  Result := PooledMeshData;
end;
{ @end $560AEC }

{ @routine $560AF4 TXLODActorItem_Create }
constructor TXLODActorItem.Create(AOwner: TXLODActorCollection);
begin
  Owner := AOwner;
  FDistanceMin := 0;
  DistanceMin2 := DistanceMin * DistanceMin;
  FDistanceMax := 1000;
  DistanceMax2 := DistanceMax * DistanceMax;
  FrameInterpolation := afpNone;
  Index := 0;
  DimensionsValid := False;
  BoundsValid := False;
  CenterValid := False;
  MeshData := NullMeshObjectsData;
  OwnsHandles := False;
  ScaleFrames := 1;
  TangentSpace := False;
  TangentSpaceFake := False;
  BinormalsTexCoordIndex := 1;
  TangentsTexCoordIndex := 2;
  WeightsTexCoordIndex := 4;
  MatIndicesTexCoordIndex := 5;
  TangentSpaceFileName := '';
  TangentSpaceReady := False;
end;
{ @end $560AF4 }

{ @routine $560BA4 TXLODActorItem_Destroy }
destructor TXLODActorItem.Destroy;
begin
  {$IFDEF FPC}
  InvalidatePoolSkinCache;
  {$IFNDEF LINUX}
  InvalidateActorItemGpuCache(Self);
  {$ENDIF}
  if (Owner <> nil) and (Owner.Owner <> nil) and (Owner.Owner.FCurrentItem = Self) then
    Owner.Owner.FCurrentItem := nil;
  {$ENDIF}
  MeshData.Release;
  MeshData := nil;
  inherited Destroy;
end;
{ @end $560BA4 }

{ @routine $560BD8 TXLODActorItem_SetDistanceMin }
procedure TXLODActorItem.SetDistanceMin(Value: Single);
begin
  if DistanceMin <> Value then
  begin
    FDistanceMin := Value;
    DistanceMin2 := Sqr(Value);
  end;
end;
{ @end $560BD8 }

{ @routine $560C00 TXLODActorItem_SetDistanceMax }
procedure TXLODActorItem.SetDistanceMax(Value: Single);
begin
  if DistanceMax <> Value then
  begin
    FDistanceMax := Value;
    DistanceMax2 := Sqr(Value);
  end;
end;
{ @end $560C00 }

procedure TXLODActorItem.Assign(Source: TXLODActorItem);
begin
  if Assigned(Source) then
  begin
    Owner := Source.Owner;
    ClearHandleList;
    OwnsHandles := False;
    Source.MeshData.AddRef;
    MeshData.Release;
    MeshData := Source.MeshData;
    FrameInterpolation := Source.FrameInterpolation;
    Index := Source.Index;
    Dimensions := Source.Dimensions;
    DimensionsValid := Source.DimensionsValid;
    Minimum := Source.Minimum;
    Maximum := Source.Maximum;
    BoundsValid := Source.BoundsValid;
    Center := Source.Center;
    CenterValid := Source.CenterValid;
    FDistanceMin := Source.FDistanceMin;
    DistanceMin2 := Source.DistanceMin2;
    FDistanceMax := Source.FDistanceMax;
    DistanceMax2 := Source.DistanceMax2;
    FScaleFrames := Source.FScaleFrames;
    FTangentSpace := Source.FTangentSpace;
    FTangentSpaceFake := Source.FTangentSpaceFake;
    FBinormalsTexCoordIndex := Source.FBinormalsTexCoordIndex;
    FTangentsTexCoordIndex := Source.FTangentsTexCoordIndex;
    FWeightsTexCoordIndex := Source.FWeightsTexCoordIndex;
    FMatIndicesTexCoordIndex := Source.FMatIndicesTexCoordIndex;
    FTangentSpaceFileName := Source.FTangentSpaceFileName;
    TangentSpaceReady := Source.TangentSpaceReady;
  end;
end;

procedure TXLODActorItem.ClearHandleList;
var I: Integer;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  InvalidateActorItemGpuCache(Self);
  {$ENDIF}{$ENDIF}
  if OwnsHandles then
    for I := MeshData.Handles.Count - 1 downto 0 do
      if Assigned(MeshData.Handles[I]) then TOSWContextHandle(MeshData.Handles[I]).DestroyHandle;
end;

{ @routine $560C28 TXLODActorItem_DestroyHandleList }
procedure TXLODActorItem.DestroyHandleList;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  InvalidateActorItemGpuCache(Self);
  {$ENDIF}{$ENDIF}
  if OwnsHandles then MeshData.Handles.Clean;
end;
{ @end $560C28 }

{ @routine $560C3C TXLODActorItem_AxisAlignedDimensionsUnscaled }
function TXLODActorItem.AxisAlignedDimensionsUnscaled: TVector;
var Lo, Hi: TAffineVector;
begin
  if not DimensionsValid then
  begin
    GetExtents(Lo, Hi);
    Dimensions[0] := OSWGeometry.MaxFloat(Abs(Lo[0]), Abs(Hi[0]));
    Dimensions[1] := OSWGeometry.MaxFloat(Abs(Lo[1]), Abs(Hi[1]));
    Dimensions[2] := OSWGeometry.MaxFloat(Abs(Lo[2]), Abs(Hi[2]));
    DimensionsValid := True;
  end;
  SetVector(Result, Dimensions);
end;
{ @end $560C3C }

{ @routine $560CD4 TXLODActorItem_CalculateExtents }
procedure TXLODActorItem.CalculateExtents;
var
  MorphTargets: TMeshMorphTargetList;
  Actor: TXLODActor;
begin
  if TXLODActor(OwnerBaseMesh).UseCustomBounds then
  begin
    Minimum := TXLODActor(OwnerBaseMesh).Minimum;
    Maximum := TXLODActor(OwnerBaseMesh).Maximum;
  end
  else if MeshData.MeshObjects.Count = 0 then
  begin
    SetVector(Minimum, -0.5, -0.5, -0.5);
    SetVector(Maximum, 0.5, 0.5, 0.5);
  end
  else if (MeshData.MeshObjects[0] is TSkinnedMeshObject) and
    (TSkinnedMeshObject(MeshData.MeshObjects[0]).FrameCount > 0) then
    with TSkinnedMeshObject(MeshData.MeshObjects[0]) do
      GetExtentsFrame(FrameCount - 1, Minimum, Maximum)
  else if (TXLODActor(OwnerBaseMesh).FActorType = aarMorph) and
    (MeshData.MeshObjects[0] is TMorphableMeshObject) and
    (TMorphableMeshObject(MeshData.MeshObjects[0]).MorphTargets.Count > 0) then
  begin
    MorphTargets := TMorphableMeshObject(MeshData.MeshObjects[0]).MorphTargets;
    MorphTargets.GetMeshMorphTarget(MorphTargets.Count - 1).CalculateExtents;
    SetVector(Minimum, MorphTargets.GetMeshMorphTarget(MorphTargets.Count - 1).ExtentMin);
    SetVector(Maximum, MorphTargets.GetMeshMorphTarget(MorphTargets.Count - 1).ExtentMax);
  end
  else
    MeshData.MeshObjects[0].GetExtents(Minimum, Maximum);

  Actor := TXLODActor(OwnerBaseMesh);
  if (Actor.FActorType = aarTransform) and (Actor.FRootFrame.SkeletonCount > 0) then
  begin
    if Actor.GetIdentityTLFFrame = -1 then
    begin
      VectorTransform(Minimum, Actor.GetTransformationFrameListMatrix(Actor.FRootFrame.SkeletonCount - 1));
      VectorTransform(Maximum, Actor.GetTransformationFrameListMatrix(Actor.FRootFrame.SkeletonCount - 1));
    end
    else
    begin
      VectorTransform(Minimum, Actor.GetTransformationFrameListMatrix(Actor.FRootFrame.SkeletonCount - 2));
      VectorTransform(Maximum, Actor.GetTransformationFrameListMatrix(Actor.FRootFrame.SkeletonCount - 2));
    end;
  end;
  BoundsValid := True;
end;
{ @end $560CD4 }

{ @routine $560F50 TXLODActorItem_GetExtents }
procedure TXLODActorItem.GetExtents(var Lo, Hi: TAffineVector);
begin
  if not BoundsValid then CalculateExtents;
  SetVector(Lo, Minimum);
  SetVector(Hi, Maximum);
end;
{ @end $560F50 }

{ @routine $560F80 TXLODActorItem_GetExtentsFrame }
procedure TXLODActorItem.GetExtentsFrame(Frame: Integer; var Lo, Hi: TAffineVector);
var
  FrameIndex: Integer;
  Mesh: TMeshObject;
begin
  SetVector(Lo, 3.4E38, 3.4E38, 3.4E38);
  SetVector(Hi, 1E-45, 1E-45, 1E-45);
  if MeshData.MeshObjects.Count = 0 then
  begin
    SetVector(Lo, -0.5, -0.5, -0.5);
    SetVector(Hi, 0.5, 0.5, 0.5);
  end
  else
  begin
    FrameIndex := Frame div ScaleFrames;
    if MeshData.MeshObjects[0] is TSkinnedMeshObject then
      with TSkinnedMeshObject(MeshData.MeshObjects[0]) do
        GetExtentsFrame(FrameIndex, Lo, Hi)
    else if MeshData.MeshObjects[0] is TMorphableMeshObject then
    begin
      Mesh := MeshData.MeshObjects[0];
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(FrameIndex).CalculateExtents;
      SetVector(Lo, TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(FrameIndex).ExtentMin);
      SetVector(Hi, TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(FrameIndex).ExtentMax);
    end
    else
    begin
      Mesh := MeshData.MeshObjects[0];
      Mesh.CalculateExtents;
      SetVector(Lo, Mesh.ExtentMin);
      SetVector(Hi, Mesh.ExtentMax);
    end;
  end;
end;
{ @end $560F80 }

function TXLODActorItem.GetMinExtent: TAffineVector;
begin
  if not BoundsValid then CalculateExtents;
  Result := Minimum;
end;

{ @routine $5610D0 TXLODActorItem_GetMaxExtent }
function TXLODActorItem.GetMaxExtent: TAffineVector;
begin
  if not BoundsValid then CalculateExtents;
  Result := Maximum;
end;
{ @end $5610D0 }

{ @routine $5610F8 TXLODActorItem_GetBarycenter }
function TXLODActorItem.GetBarycenter: TAffineVector;
var
  I, VertexCount: Integer;
begin
  if not CenterValid then
  begin
    Result := NullVector;
    VertexCount := 0;
    for I := 0 to MeshData.MeshObjects.Count - 1 do
      MeshData.MeshObjects.GetMeshObject(I).ContributeToBarycenter(Result, VertexCount);
    if VertexCount > 0 then ScaleVector(Result, 1 / VertexCount);
    SetVector(Center, Result);
    CenterValid := True;
  end;
  SetVector(Result, Center);
end;
{ @end $5610F8 }

{ @routine $56119C TXLODActorItem_LoadFromFile }
procedure TXLODActorItem.LoadFromFile(const Path: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Path, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $56119C }

{ @routine $561200 TXLODActorItem_LoadFromStream }
procedure TXLODActorItem.LoadFromStream(const Path: AnsiString; Stream: TStream);
var
  Loader: TVectorFile;
  LoaderClass: TVectorFileClass;
  UnreferencedLoadLocals: array[0..7] of Byte;
begin
  if Path <> '' then
  begin
    TXLODActor(OwnerBaseMesh).SetActorIndex(Owner.Index);
    TXLODActor(OwnerBaseMesh).SetLODIndex(Index);
    StructureChanged;
    MeshData.Release;
    MeshData := TXLODActor(OwnerBaseMesh).MeshObjectsLibrary.Get(Path);
    OwnsHandles := False;
    if MeshData = nil then
    begin
      MeshData := TXLODActor(OwnerBaseMesh).MeshObjectsLibrary.Add(OwnerBaseMesh, Path);
      OwnsHandles := True;
      if TXLODActor(OwnerBaseMesh).MeshPooled and (DistanceMin >= TXLODActor(OwnerBaseMesh).MeshPoolMinDist) then
        MeshData.MeshObjects.MeshMode := 1
      else
        MeshData.MeshObjects.MeshMode := 0;
      if (FrameInterpolation = afpSkin) or (FrameInterpolation = afpLSkin) then
        MeshData.MeshObjects.MeshMode := 2;
      if TXLODActor(OwnerBaseMesh).UseMeshMaterials then
        OwnerBaseMesh.SetMaterialLibrary(OwnerBaseMesh.Material.MaterialLibrary);

      LoaderClass := GetVectorFileFormats.FindFromFileName(Path);
      Loader := LoaderClass.Create(OwnerBaseMesh);
      try
        Loader.FResourceName := Path;
        Loader.NormalsOrientation := OwnerBaseMesh.NormalsOrientation;
        Loader.ScaleFrames := ScaleFrames;
        if OwnerBaseMesh.Scene <> nil then OwnerBaseMesh.Scene.BeginUpdate;
        try
          Loader.LoadFromStream(Stream);
        finally
          if OwnerBaseMesh.Scene <> nil then OwnerBaseMesh.Scene.EndUpdate;
        end;
      finally
        Loader.Free;
      end;

      if TangentSpace and GL_ARB_multitexture then
      begin
        MeshData.MeshObjects.SetBinormalsTexCoordIndex(BinormalsTexCoordIndex);
        MeshData.MeshObjects.SetTangentsTexCoordIndex(TangentsTexCoordIndex);
        if TangentSpaceFake or (MeshData.MeshObjects.MeshMode = 0) or
          (Length(TangentSpaceFileName) > 0) then
          MeshData.MeshObjects.PrepareTangentSpaceFake
        else
          MeshData.MeshObjects.PrepareTangentSpace;
      end;
      if (MeshData.MeshObjects.MeshMode = 2) and GL_ARB_multitexture then
      begin
        MeshData.MeshObjects.SetWeightsTexCoordIndex(WeightsTexCoordIndex);
        MeshData.MeshObjects.SetMatIndicesTexCoordIndex(MatIndicesTexCoordIndex);
      end;
    end;
    if MeshData = nil then MeshData := NullMeshObjectsData;
    MeshData.AddRef;
    FileName := Path;
  end;
end;
{ @end $561200 }

procedure TXLODActorItem.AddFromFile(const Path: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      AddFromStream(Path, Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLODActorItem.AddFromStream(const Path: AnsiString; Stream: TStream);
var
  Loader: TVectorFile;
  LoaderClass: TVectorFileClass;
  UnreferencedLoadLocals: array[0..7] of Byte;
begin
  if Path <> '' then
  begin
    TXLODActor(OwnerBaseMesh).SetActorIndex(Owner.Index);
    TXLODActor(OwnerBaseMesh).SetLODIndex(Index);
    StructureChanged;
    LoaderClass := GetVectorFileFormats.FindFromFileName(Path);
    Loader := LoaderClass.Create(OwnerBaseMesh);
    try
      Loader.FResourceName := Path;
      Loader.NormalsOrientation := OwnerBaseMesh.NormalsOrientation;
      Loader.ScaleFrames := ScaleFrames;
      if OwnerBaseMesh.Scene <> nil then OwnerBaseMesh.Scene.BeginUpdate;
      try
        Loader.AddFromStream(Stream);
      finally
        if OwnerBaseMesh.Scene <> nil then OwnerBaseMesh.Scene.EndUpdate;
      end;
    finally
      Loader.Free;
    end;
  end;
end;

procedure TXLODActorItem.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(Path) then
  begin
    Stream := CreateFileStream(Path, fmCreate, False);
    try
      SaveToStream(Path, Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLODActorItem.SaveToStream(const Path: AnsiString; Stream: TStream);
var Writer: TOSWOSMVectorFile;
begin
  if Path <> '' then
  begin
    TXLODActor(OwnerBaseMesh).SetActorIndex(Owner.Index);
    TXLODActor(OwnerBaseMesh).SetLODIndex(Index);
    Writer := TOSWOSMVectorFile.Create(OwnerBaseMesh);
    Writer.FResourceName := Path;
    Writer.NormalsOrientation := OwnerBaseMesh.NormalsOrientation;
    Writer.ScaleFrames := ScaleFrames;
    Writer.SaveToStream(Stream);
    Writer.Free;
    FFileName := Path;
  end;
end;

procedure TXLODActorItem.DeleteMorphTarget(Frame: Integer);
var I: Integer; Mesh: TMeshObject;
begin
  for I := 0 to MeshData.MeshObjects.Count - 1 do
  begin
    Mesh := MeshData.MeshObjects.GetMeshObject(I);
    if Mesh is TMorphableMeshObject then
      with TMorphableMeshObject(Mesh) do
        if (Frame div ScaleFrames >= 0) and (Frame div ScaleFrames < MorphTargets.Count) then
          MorphTargets.DeleteAndFree(Frame div ScaleFrames);
  end;
  if (Frame div ScaleFrames >= 0) and (Frame div ScaleFrames < MeshData.Handles.Count) then
    MeshData.Handles.DeleteAndFree(Frame div ScaleFrames);
end;

{ @routine $561528 TXLODActorItem_GetFirstMorphableMeshObject }
function TXLODActorItem.GetFirstMorphableMeshObject: TMorphableMeshObject;
var I: Integer;
begin
  Result := nil;
  for I := 0 to MeshData.MeshObjects.Count - 1 do
    if MeshData.MeshObjects.GetMeshObject(I) is TMorphableMeshObject then
    begin
      Result := TMorphableMeshObject(MeshData.MeshObjects.GetMeshObject(I));
      Exit;
    end;
end;
{ @end $561528 }

{ @routine $56157C TXLODActorItem_StructureChanged }
procedure TXLODActorItem.StructureChanged;
begin
  {$IFDEF FPC}
  InvalidatePoolSkinCache;
  {$IFNDEF LINUX}
  InvalidateActorItemGpuCache(Self);
  {$ENDIF}
  {$ENDIF}
  DestroyHandleList;
  DimensionsValid := False;
  BoundsValid := False;
  CenterValid := False;
end;
{ @end $56157C }

{ @routine $561594 TXLODActorItem_RayCastIntersect }
function TXLODActorItem.RayCastIntersect(const Start, Direction: TVector; Point, Normal: PVector): Boolean;
var
  I: Integer;
  Triangles: TAffineVectorList;
  LocalStart, LocalDirection, HitPoint, HitNormal: TVector;
  Distance, BestDistance: Single;
begin
  Triangles := MeshData.MeshObjects.ExtractTriangles(nil, nil);
  try
    SetVector(LocalStart, OwnerBaseMesh.AbsoluteToLocal(Start));
    SetVector(LocalDirection, OwnerBaseMesh.AbsoluteToLocal(Direction));
    BestDistance := -1;
    I := 0;
    while I < Triangles.Count do
    begin
      if RayCastTriangleIntersect(LocalStart, LocalDirection, Triangles.Data^[I],
        Triangles.Data^[I + 1], Triangles.Data^[I + 2], @HitPoint, @HitNormal) then
      begin
        Distance := VectorDistance2(LocalStart, HitPoint);
        if (Distance < BestDistance) or (BestDistance < 0) then
        begin
          BestDistance := Distance;
          if Point <> nil then Point^ := HitPoint;
          if Normal <> nil then Normal^ := HitNormal;
        end;
      end;
      Inc(I, 3);
    end;
  finally
    Triangles.Free;
  end;
  Result := BestDistance >= 0;
  if Result then
  begin
    if Point <> nil then SetVector(Point^, OwnerBaseMesh.LocalToAbsolute(Point^));
    if Normal <> nil then
    begin
      SetVector(Normal^, OwnerBaseMesh.LocalToAbsolute(Normal^));
      if OwnerBaseMesh.NormalsOrientation = mnoInvert then NegateVector(Normal^);
    end;
  end;
end;
{ @end $561594 }

{ @routine $56174C TXLODActorItem_OwnerBaseMesh }
function TXLODActorItem.OwnerBaseMesh: TOSWBaseMesh;
begin
  Result := Owner.Owner;
end;
{ @end $56174C }

{ @routine $561754 TXLODActorCollection_Create }
constructor TXLODActorCollection.Create(AOwner: TXLODActor);
begin
  Owner := AOwner;
  Items := TPersistentObjectList.Create;
  Index := 0;
  Octree := nil;
  Prepared := False;
  FImposterBuilder := nil;
  Impostored := False;
  ImposterFrame := 0;
end;
{ @end $561754 }

{ @routine $5617B0 TXLODActorCollection_Destroy }
destructor TXLODActorCollection.Destroy;
begin
  ClearLODList;
  Items.Free;
  ImposterBuilder.Free;
  inherited Destroy;
end;
{ @end $5617B0 }

function TXLODActorCollection.AddFromStruct(Node: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
  Path: AnsiString;
  MinDist, MaxDist: Single;
  I: Integer;
  Item: TXLODActorItem;
begin
  Result := False;
  if Assigned(Node) then
  begin
    for I := 0 to Node.GetCount - 1 do
    begin
      Child := Node.GetChildByIndex(I);
      MinDist := 0;
      MaxDist := 0;
      if not (Child.DoAsSingle(MinDist, 'DistanceMin') and Child.DoAsSingle(MaxDist, 'DistanceMax')) then Continue;
      Item := GetLODEqualDistance(MinDist, MaxDist);
      if Assigned(Item) then
      begin
        Path := '';
        Child.DoAsString(Path, 'MeshObjects.LoadFromFile');
        if FileStreamExists(Path) then Item.AddFromFile(Path);
      end;
    end;
    Prepared := False;
    Result := True;
  end;
end;

{ @routine $5617EC TXLODActorCollection_LoadFromStruct }
function TXLODActorCollection.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
  Text: AnsiString;
  MinDist, MaxDist: Single;
  I: Integer;
  Item: TXLODActorItem;
  Scaled, Weight, TangentIndex, Binormal, MaterialIndex: Integer;
  Tangent, Fake: Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    for I := 0 to Node.GetCount - 1 do
    begin
      Child := Node.GetChildByIndex(I);
      MinDist := 0;
      MaxDist := 0;
      if not (Child.DoAsSingle(MinDist, 'DistanceMin') and Child.DoAsSingle(MaxDist, 'DistanceMax')) then Continue;
{$IFDEF EDITOR}
      MinDist := MinDist * vConstLODFactor;
      MaxDist := MaxDist * vConstLODFactor;
{$ENDIF}
      Item := GetLODEqualDistance(MinDist, MaxDist);
      if Item = nil then
      begin
        Item := AddLOD;
        Item.SetDistanceMin(MinDist);
        Item.SetDistanceMax(MaxDist);
      end;
      Scaled := 1;
      Child.DoAsInteger(Scaled, 'ScaleFrames');
      Item.ScaleFrames := Scaled;
      Text := '';
      Child.DoAsString(Text, 'FrameInterpolation');
      Item.FrameInterpolation := TActorFrameInterpolation(GetEnumByName(cTActorFrameInterpolation, Text, Ord(Item.FrameInterpolation)));
      Tangent := False;
      Child.DoAsBoolean(Tangent, 'TangentSpace');
      Item.TangentSpace := Tangent;
      Fake := False;
      Child.DoAsBoolean(Fake, 'TangentSpaceFake');
      Item.TangentSpaceFake := Fake;
      Binormal := 1;
      Child.DoAsInteger(Binormal, 'BinormalsTexCoordIndex');
      Item.BinormalsTexCoordIndex := Binormal;
      TangentIndex := 2;
      Child.DoAsInteger(TangentIndex, 'TangentsTexCoordIndex');
      Item.TangentsTexCoordIndex := TangentIndex;
      Weight := 4;
      Child.DoAsInteger(Weight, 'WeightsTexCoordIndex');
      Item.WeightsTexCoordIndex := Weight;
      MaterialIndex := 5;
      Child.DoAsInteger(MaterialIndex, 'MatIndicesTexCoordIndex');
      Item.MatIndicesTexCoordIndex := MaterialIndex;
      Text := '';
      Child.DoAsString(Text, 'TangentSpaceFileName');
      Item.TangentSpaceFileName := Text;
      Text := '';
      Child.DoAsString(Text, 'MeshObjects.LoadFromFile');
      if FileStreamExists(Text) then Item.LoadFromFile(Text);
    end;
    Prepared := False;
    Result := True;
  end;
end;
{ @end $5617EC }

{ @routine $561B80 TXLODActorCollection_SaveToStruct }
function TXLODActorCollection.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  UnreferencedSaveLocals: array[0..7] of Byte;
  I: Integer;
  Root, Child, ImposterNode, Coronas, Corona: TOSWParserStruct;
  Item: TXLODActorItem;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Root := Node;
    Root.WriteAsString('Name', Name);
    Node := Node.AddChild('LODList.Items');
    for I := 0 to GetCountLOD - 1 do
    begin
      Child := Node.AddChild(IntToStr(I));
      Item := GetLOD(I);
      Child.WriteAsInteger('ScaleFrames', Item.ScaleFrames);
      Child.WriteAsSingle('DistanceMin', Item.DistanceMin);
      Child.WriteAsSingle('DistanceMax', Item.DistanceMax);
      Child.WriteAsString('FrameInterpolation', cTActorFrameInterpolation[Item.FrameInterpolation]);
      Child.WriteAsBoolean('TangentSpace', Item.TangentSpace);
      Child.WriteAsBoolean('TangentSpaceFake', Item.TangentSpaceFake);
      Child.WriteAsInteger('BinormalsTexCoordIndex', Item.BinormalsTexCoordIndex);
      Child.WriteAsInteger('TangentsTexCoordIndex', Item.TangentsTexCoordIndex);
      Child.WriteAsInteger('WeightsTexCoordIndex', Item.WeightsTexCoordIndex);
      Child.WriteAsInteger('MatIndicesTexCoordIndex', Item.MatIndicesTexCoordIndex);
      Child.WriteAsString('TangentSpaceFileName', Item.TangentSpaceFileName);
      Child.WriteAsString('MeshObjects.LoadFromFile', Item.FileName);
    end;
    ImposterNode := Root.AddChild('ImposterBuilder');
    ImposterNode.WriteAsBoolean('Impostored', Impostored);
    ImposterNode.WriteAsInteger('ImposterFrame', ImposterFrame);
    if Assigned(ImposterBuilder) then
    begin
      ImposterNode.WriteAsInteger('SampleSize', ImposterBuilder.SampleSize);
      ImposterNode.WriteAsSingle('SamplingRatioBias', ImposterBuilder.SamplingRatioBias);
      if ImposterBuilder.Coronas.Count > 0 then
        ImposterNode.WriteAsInteger('Samples', ImposterBuilder.Coronas.GetItems(0).Samples);
      Coronas := ImposterNode.AddChild('Coronas');
      for I := 0 to ImposterBuilder.Coronas.Count - 1 do
      begin
        Corona := Coronas.AddChild('*');
        Corona.WriteAsSingle('Elevation', ImposterBuilder.Coronas.GetItems(I).Elevation);
        Corona.WriteAsInteger('Samples', ImposterBuilder.Coronas.GetItems(I).Samples);
      end;
      ImposterNode.WriteAsInteger('Lighting', Ord(ImposterBuilder.Lighting));
      ImposterNode.WriteAsSingle('SamplesAlphaScale', ImposterBuilder.SamplesAlphaScale);
      ImposterNode.WriteAsColor('BackColor', ImposterBuilder.BackColor.Channels, 4);
      ImposterNode.WriteAsAffineVector('BuildOffset', ImposterBuilder.BuildOffset.GetDirectAffine, 3);
      ImposterNode.WriteAsEnumerate('ImposterOptions', cTImposterOptions, ImposterBuilder.ImposterOptions, 1);
      ImposterNode.WriteAsInteger('ImposterReference', Ord(ImposterBuilder.ImposterReference));
      ImposterNode.WriteAsSingle('AlphaTreshold', ImposterBuilder.AlphaTreshold);
      Text := cTOSWTextureCompression[Ord(ImposterBuilder.Compression)];
      ImposterNode.WriteAsString('Compression', Text);
      Text := cTGLMagFilter[ImposterBuilder.MagFilter];
      ImposterNode.WriteAsString('MagFilter', Text);
      Text := cTGLMinFilter[ImposterBuilder.MinFilter];
      ImposterNode.WriteAsString('MinFilter', Text);
      ImposterNode.WriteAsSingle('MinDistance', ImposterBuilder.MinDistance);
    end;
    Result := True;
  end;
end;
{ @end $561B80 }

procedure TXLODActorCollection.Assign(Source: TXLODActorCollection);
begin
  if Assigned(Source) then
  begin
    Owner := Source.Owner;
    AssignLODList(Source.Items);
    Index := Source.Index;
  end;
end;

{ @routine $562260 TXLODActorCollection_ClearLODList }
procedure TXLODActorCollection.ClearLODList;
var I: Integer;
begin
  {$IFDEF FPC}
  if Owner <> nil then Owner.FCurrentItem := nil;
  {$ENDIF}
  DestroyOctree;
  if Assigned(ImposterBuilder) then ImposterBuilder.CleanImposterRegister;
  for I := GetCountLOD - 1 downto 0 do
  begin
    TXLODActorItem(Items.Get(I)).Destroy;
    Items.Delete(I);
  end;
  Prepared := False;
end;
{ @end $562260 }

procedure TXLODActorCollection.AssignLODList(Source: TPersistentObjectList);
var I: Integer;
begin
  if Assigned(Source) then
  begin
    ClearLODList;
    Items.SetCount(Source.Count);
    for I := 0 to Source.Count - 1 do
      TXLODActorItem(Items[I]).Assign(TXLODActorItem(Source[I]));
  end;
end;

{ @routine $5622B0 TXLODActorCollection_AddLOD }
function TXLODActorCollection.AddLOD: TXLODActorItem;
begin
  Result := TXLODActorItem.Create(Self);
  Result.Index := Items.Add(Result);
  Prepared := False;
end;
{ @end $5622B0 }

procedure TXLODActorCollection.AddLOD(Item: TXLODActorItem); // @identity AddLODItem
begin
  Item.Index := Items.Add(Item);
  Prepared := False;
end;

procedure TXLODActorCollection.RemoveLOD(Item: TXLODActorItem); // @identity RemoveLODItem
begin
  RemoveLOD(Items.IndexOf(Item));
end;

procedure TXLODActorCollection.RemoveLOD(Index: Integer);
begin
  if (Index >= 0) and (Index < Items.Count) then
  begin
    if Index = 0 then DestroyOctree;
    Items[Index].Destroy;
    Items.Delete(Index);
    RebuildLODListIndex;
    Prepared := False;
  end;
end;

{ @routine $5622DC TXLODActorCollection_GetLowerLOD }
function TXLODActorCollection.GetLowerLOD(StartIndex, Steps: Integer): TXLODActorItem;
var
  I, Last: Integer;
  Far: Single;
  {$IFDEF FPC}
  List: PPointerObjectList;
  Cand: TXLODActorItem;
  {$ENDIF}
begin
  {$IFDEF FPC}
  List := Items.List;
  Result := TXLODActorItem(List^[StartIndex]);
  Far := Result.DistanceMax2;
  Last := StartIndex + Steps;
  if Last >= Items.Count then Last := Items.Count - 1;
  for I := StartIndex + 1 to Last do
  begin
    Cand := TXLODActorItem(List^[I]);
    if Far <= Cand.DistanceMin2 then
    begin
      Result := Cand;
      Far := Cand.DistanceMax2;
    end;
  end;
  {$ELSE}
  Result := TXLODActorItem(Items.List^[StartIndex]);
  Far := Result.DistanceMax2;
  Last := StartIndex + Steps;
  if Last >= Items.Count then Last := Items.Count - 1;
  for I := StartIndex + 1 to Last do
    if Far <= TXLODActorItem(Items.List^[I]).DistanceMin2 then
    begin
      Result := TXLODActorItem(Items.List^[I]);
      Far := Result.DistanceMax2;
    end;
  {$ENDIF}
end;
{ @end $5622DC }

function TXLODActorCollection.GetLowerLODIndex(StartIndex, Steps: Integer): Integer;
var I, Last: Integer; Far: Single;
begin
  Result := StartIndex;
  Far := TXLODActorItem(Items.List^[StartIndex]).DistanceMax2;
  Last := StartIndex + Steps;
  if Last >= Items.Count then Last := Items.Count - 1;
  for I := StartIndex + 1 to Last do
    if Far <= TXLODActorItem(Items.List^[I]).DistanceMin2 then
    begin
      Result := I;
      Far := TXLODActorItem(Items.List^[I]).DistanceMax2;
    end;
end;

{ @routine $56233C TXLODActorCollection_GetLOD }
function TXLODActorCollection.GetLOD(ItemIndex: Integer): TXLODActorItem;
begin
  if (ItemIndex >= 0) and (ItemIndex < Items.Count) then Result := TXLODActorItem(Items.List^[ItemIndex]) else Result := nil;
end;
{ @end $56233C }

function TXLODActorCollection.GetLODByDistance(Distance2: Single): TXLODActorItem;
begin
  Result := GetLOD(GetLODIndexByDistance(Distance2));
end;

{ @routine $562358 TXLODActorCollection_GetLODIndexByDistance }
function TXLODActorCollection.GetLODIndexByDistance(Distance2: Single): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  List: PPointerObjectList;
  {$ENDIF}
begin
  Result := Items.Count - 1;
  {$IFDEF FPC}
  List := Items.List;
  for I := Result downto 0 do
    if Distance2 >= TXLODActorItem(List^[I]).DistanceMin2 then
    begin
      Result := I;
      Break;
    end;
  {$ELSE}
  for I := Items.Count - 1 downto 0 do
    if (Distance2 >= TXLODActorItem(Items.List^[I]).DistanceMin2) then
    begin
      Result := I;
      Break;
    end;
  {$ENDIF}
end;
{ @end $562358 }

{ @routine $562394 TXLODActorCollection_GetLODIndexMeshPoolByDistance }
function TXLODActorCollection.GetLODIndexMeshPoolByDistance(Distance2: Single): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  List: PPointerObjectList;
  {$ENDIF}
begin
  Result := Items.Count - 1;
  {$IFDEF FPC}
  if Distance2 < Owner.FMeshPoolMinDist2 then Exit;
  List := Items.List;
  for I := Result downto 0 do
    if Distance2 >= TXLODActorItem(List^[I]).DistanceMin2 then
    begin
      Result := I;
      Break;
    end;
  {$ELSE}
  for I := Items.Count - 1 downto 0 do
    if (Distance2 >= Owner.MeshPoolMinDist2) and (Distance2 >= TXLODActorItem(Items.List^[I]).DistanceMin2) then
    begin
      Result := I;
      Break;
    end;
  {$ENDIF}
end;
{ @end $562394 }

{ @routine $5623E0 TXLODActorCollection_GetLODEqualDistance }
function TXLODActorCollection.GetLODEqualDistance(MinDist, MaxDist: Single): TXLODActorItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to GetCountLOD - 1 do
    if (MinDist = TXLODActorItem(Items.List^[I]).DistanceMin) and (MaxDist = TXLODActorItem(Items.List^[I]).DistanceMax) then
    begin
      Result := GetLOD(I);
      Break;
    end;
end;
{ @end $5623E0 }

{ @routine $562434 TXLODActorCollection_GetCountLOD }
function TXLODActorCollection.GetCountLOD: Integer;
begin
  Result := Items.Count;
end;
{ @end $562434 }

procedure TXLODActorCollection.RebuildLODListIndex;
var I: Integer;
begin
  for I := 0 to GetCountLOD - 1 do TXLODActorItem(Items.List^[I]).Index := I;
end;

procedure TXLODActorCollection.ClearLODHandleList;
var I: Integer;
begin
  for I := 0 to GetCountLOD - 1 do TXLODActorItem(Items[I]).ClearHandleList;
  Prepared := False;
end;

{ @routine $56243C TXLODActorCollection_DestroyLODHandleList }
procedure TXLODActorCollection.DestroyLODHandleList;
var I: Integer;
begin
  for I := 0 to GetCountLOD - 1 do TXLODActorItem(Items.Get(I)).DestroyHandleList;
  Prepared := False;
end;
{ @end $56243C }

{ @routine $562470 TXLODActorCollection_AxisAlignedDimensionsUnscaled }
function TXLODActorCollection.AxisAlignedDimensionsUnscaled: TVector;
begin
  if Items.Count > 0 then Result := TXLODActorItem(Items.List^[0]).AxisAlignedDimensionsUnscaled
  else SetVector(Result, 0.5, 0.5, 0.5, 0);
end;
{ @end $562470 }

{ @routine $5624AC TXLODActorCollection_GetExtents }
procedure TXLODActorCollection.GetExtents(var Minimum, Maximum: TAffineVector);
begin
  if Items.Count > 0 then TXLODActorItem(Items.List^[0]).GetExtents(Minimum, Maximum)
  else
  begin
    SetVector(Minimum, -0.5, -0.5, -0.5);
    SetVector(Maximum, 0.5, 0.5, 0.5);
  end;
end;
{ @end $5624AC }

{ @routine $5624F4 TXLODActorCollection_GetExtentsFrame }
procedure TXLODActorCollection.GetExtentsFrame(Frame: Integer; var Minimum, Maximum: TAffineVector);
begin
  if Items.Count > 0 then TXLODActorItem(Items.List^[0]).GetExtentsFrame(Frame, Minimum, Maximum)
  else
  begin
    SetVector(Minimum, -0.5, -0.5, -0.5);
    SetVector(Maximum, 0.5, 0.5, 0.5);
  end;
end;
{ @end $5624F4 }

function TXLODActorCollection.GetBarycenter: TAffineVector;
begin
  if Items.Count > 0 then Result := TXLODActorItem(Items.List^[0]).GetBarycenter
  else SetVector(Result, 0, 0, 0);
end;

{ @routine $562544 TXLODActorCollection_RayCastIntersect }
function TXLODActorCollection.RayCastIntersect(const Start, Direction: TVector; Point, Normal: PVector): Boolean;
begin
  if Items.Count > 0 then Result := TXLODActorItem(Items.List^[0]).RayCastIntersect(Start, Direction, Point, Normal) else Result := False;
end;
{ @end $562544 }

procedure TXLODActorCollection.SetLODListToStrings(Strings: TStrings);
var I: Integer;
begin
  Strings.BeginUpdate;
  Strings.Clear;
  for I := 0 to GetCountLOD - 1 do
    Strings.Add(FloatToStr(TXLODActorItem(Items[I]).DistanceMin) + ' - ' +
      FloatToStr(TXLODActorItem(Items[I]).DistanceMax));
  Strings.EndUpdate;
end;

{ @routine $562570 TXLODActorCollection_BuildOctree }
procedure TXLODActorCollection.BuildOctree(Depth: Integer);
var
  Minimum, Maximum: TAffineVector;
  Triangles: TAffineVectorList;
begin
  if GetCountLOD > 0 then
  begin
    if Octree = nil then Octree := TOctree.Create;
    GetExtents(Minimum, Maximum);
    Triangles := TXLODActorItem(Items.Get(OctreeLOD)).MeshData.MeshObjects.ExtractTriangles(nil, nil);
    try
      with Octree do
      begin
        DisposeTree;
        InitializeTree(Minimum, Maximum, Triangles, Depth);
      end;
    finally
      Triangles.Free;
    end;
  end;
end;
{ @end $562570 }

{ @routine $562618 TXLODActorCollection_DestroyOctree }
procedure TXLODActorCollection.DestroyOctree;
begin
  Octree.Free;
  Octree := nil;
end;
{ @end $562618 }

procedure TXLODActorCollection.DeleteMorphTarget(Frame: Integer);
var I: Integer;
begin
  for I := GetCountLOD - 1 downto 0 do TXLODActorItem(Items[I]).DeleteMorphTarget(Frame);
end;

{ @routine $56262C TXLODActorCollection_OctreeRayCastIntersectTriInfo }
function TXLODActorCollection.OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector;
  Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean;
var
  LocalOrigin, LocalDirection: TVector;
  I: Integer;
begin
  {$IFNDEF UTILITY}debug.Assert(Octree <> nil, 'Octree must have been prepared and setup before use.'){$ENDIF};
  SetVector(LocalOrigin, Owner.AbsoluteToLocal(Origin));
  SetVector(LocalDirection, Owner.AbsoluteToLocal(Direction));
  Result := Octree.RayCastIntersect(LocalOrigin, LocalDirection, Point, Normal, Triangle);
  if Result then
  begin
    if Point <> nil then SetVector(Point^, Owner.LocalToAbsolute(Point^));
    if Normal <> nil then
    begin
      SetVector(Normal^, Owner.LocalToAbsolute(Normal^));
      if Owner.NormalsOrientation = mnoInvert then NegateVector(Normal^);
    end;
    if Triangle <> nil then
      for I := Low(Triangle^.Vertex) to High(Triangle^.Vertex) do
        SetVector(Triangle^.Vertex[I], Owner.LocalToAbsolute(Triangle^.Vertex[I]));
  end;
end;
{ @end $56262C }

{ @routine $56276C TXLODActorCollection_OctreeRayCastIntersect }
function TXLODActorCollection.OctreeRayCastIntersect(const Origin, Direction: TVector;
  Point, Normal: PVector): Boolean;
var
  LocalOrigin, LocalDirection: TVector;
begin
  {$IFNDEF UTILITY}debug.Assert(Octree <> nil, 'Octree must have been prepared and setup before use.'){$ENDIF};
  SetVector(LocalOrigin, Owner.AbsoluteToLocal(Origin));
  SetVector(LocalDirection, Owner.AbsoluteToLocal(Direction));
  Result := Octree.RayCastIntersect(LocalOrigin, LocalDirection, Point, Normal);
  if Result then
  begin
    if Point <> nil then SetVector(Point^, Owner.LocalToAbsolute(Point^));
    if Normal <> nil then
    begin
      SetVector(Normal^, Owner.LocalToAbsolute(Normal^));
      if Owner.NormalsOrientation = mnoInvert then NegateVector(Normal^);
    end;
  end;
end;
{ @end $56276C }

function TXLODActorCollection.OctreePointInMesh(const Point: TVector): Boolean;
const PointRadiusStep = 10000;
var
  RayStart, RayDirection, HitPoint, HitNormal: TVector;
  Radius, HitDot: Double;
  HitCount: Integer;
begin
  {$IFNDEF UTILITY}debug.Assert(Assigned(Octree), 'Octree must have been prepared and setup before use.'){$ENDIF};
  Result := False;
  if not Owner.PointInObject(Point) then Exit;
  Radius := Owner.BoundingSphereRadius;
  RayDirection := VectorMake(2 * Random - 1, 2 * Random - 1, 2 * Random - 1, 0);
  RayStart := VectorAdd(VectorScale(RayDirection, -Radius), Point);
  HitCount := 0;
  while OctreeRayCastIntersect(RayStart, RayDirection, @HitPoint, @HitNormal) do
  begin
    if VectorDotProduct(RayDirection, VectorSubtract(Point, HitPoint)) < 0 then
    begin
      Result := HitCount > 0;
      Exit;
    end;
    HitDot := VectorDotProduct(HitNormal, RayDirection);
    if HitDot < 0 then Inc(HitCount) else if HitDot > 0 then Dec(HitCount);
    RayStart := VectorAdd(HitPoint, VectorScale(RayDirection, Radius / PointRadiusStep));
  end;
end;

{ @routine $562878 TXLODActorCollection_OctreeSphereSweepIntersect }
function TXLODActorCollection.OctreeSphereSweepIntersect(const Origin, Direction: TVector; Distance, Radius: Single;
  Point, Normal: PVector): Boolean;
var
  LocalOrigin, LocalDirection: TVector;
begin
  {$IFNDEF UTILITY}debug.Assert(Octree <> nil, 'Octree must have been prepared and setup before use.'){$ENDIF};
  SetVector(LocalOrigin, Owner.AbsoluteToLocal(Origin));
  SetVector(LocalDirection, Owner.AbsoluteToLocal(Direction));
  Result := Octree.SphereSweepIntersect(LocalOrigin, LocalDirection, Distance, Radius, Point, Normal);
  if Result then
  begin
    if Point <> nil then SetVector(Point^, Owner.LocalToAbsolute(Point^));
    if Normal <> nil then
    begin
      SetVector(Normal^, Owner.LocalToAbsolute(Normal^));
      if Owner.NormalsOrientation = mnoInvert then NegateVector(Normal^);
    end;
  end;
end;
{ @end $562878 }

function TXLODActorCollection.OctreeTriangleIntersect(const A, B, C: TAffineVector): Boolean;
var ALocal, BLocal, CLocal: TAffineVector;
begin
  {$IFNDEF UTILITY}debug.Assert(Assigned(Octree), 'Octree must have been prepared and setup before use.'){$ENDIF};
  SetVector(ALocal, Owner.AbsoluteToLocal(A));
  SetVector(BLocal, Owner.AbsoluteToLocal(B));
  SetVector(CLocal, Owner.AbsoluteToLocal(C));
  Result := Octree.TriangleIntersect(ALocal, BLocal, CLocal);
end;

function TXLODActorCollection.OctreeAABBIntersect(const Box: TAABB; ObjMatrix, InvObjMatrix: TMatrix; Triangles: TAffineVectorList): Boolean;
var M1To2, M2To1: TMatrix;
begin
  {$IFNDEF UTILITY}debug.Assert(Assigned(Octree), 'Octree must have been prepared and setup before use.'){$ENDIF};
  MatrixMultiply(ObjMatrix, Owner.InvAbsoluteMatrix, M1To2);
  MatrixMultiply(Owner.AbsoluteMatrix, InvObjMatrix, M2To1);
  Result := Octree.AABBIntersect(Box, M1To2, M2To1, Triangles);
end;

{ @routine $562988 TXLODActorCollection_SetImpostored }
procedure TXLODActorCollection.SetImpostored(Value: Boolean);
begin
  if Value <> Impostored then
    if Value then
    begin
      Impostored := True;
      ImposterFrame := 0;
      if ImposterBuilder <> nil then
      begin
        ImposterBuilder.CleanImposterRegister;
        ImposterBuilder.Free;
        FImposterBuilder := nil;
      end;
      FImposterBuilder := TOSWStaticImposterBuilder.Create(Owner);
      ImposterBuilder.PixelBuffer := Owner.MeshObjectsLibrary.Viewer;
      ImposterBuilder.SetSampleSize(64);
      ImposterBuilder.SetSamplingRatioBias(1.5);
      if ImposterBuilder.Coronas.Count > 0 then
      begin
        ImposterBuilder.Coronas.GetItems(0).SetElevation(0);
        ImposterBuilder.Coronas.GetItems(0).SetSamples(8);
      end;
      ImposterBuilder.Lighting := siblLocalLighting;
      ImposterBuilder.SetSamplesAlphaScale(1);
      ImposterBuilder.BackColor.Channels := clrTransparent;
      ImposterBuilder.BuildOffset.SetDirectAffine(NullVector);
      ImposterBuilder.ImposterOptions := [impoAlphaTest, impoRotated];
      ImposterBuilder.ImposterReference := irCenter;
      ImposterBuilder.AlphaTreshold := 0.3;
      ImposterBuilder.Compression := tcNone;
      ImposterBuilder.MagFilter := maLinear;
      ImposterBuilder.MinFilter := miLinear;
      ImposterBuilder.MinDistance := 0;
{$IFDEF EDITOR}
      ImposterBuilder.MinDistance := ImposterBuilder.MinDistance * vConstLODFactor;
{$ENDIF}
    end
    else
    begin
      Impostored := False;
      if ImposterBuilder <> nil then
      begin
        ImposterBuilder.CleanImposterRegister;
        ImposterBuilder.Free;
        FImposterBuilder := nil;
      end;
    end;
end;
{ @end $562988 }

{ @routine $562AC8 TXLODActor_Create }
constructor TXLODActor.Create(AOwner: TComponent);
begin
  AAGroup := -1;
  UseCustomBounds := False;
  SetVector(Minimum, -0.5, -0.5, -0.5);
  SetVector(Maximum, 0.5, 0.5, 0.5);
  Actors := TPersistentObjectList.Create;
  FAAGroups := TPersistentObjectList.Create;
  inherited Create(AOwner);
  PrepareMesh;
  PrepareBuildActorData;
  SetAnimations(TXAnimations.Create);
  Material.RegUserEnabled := False;
  Material.NotifyTexEnabled := False;
end;
{ @end $562AC8 }

{ @routine $562BA8 TXLODActor_PrepareBuildActorData }
procedure TXLODActor.PrepareBuildActorData;
begin
  FActorIndex := 0;
  FLODIndex := 0;
  FCurrentItem := nil;
  SqrDistanceToCamera := 0;
  SetDistanceMax(50);
  HorizonRadiusFactor := 1;
  SortID := 0;
  MeshPooled := False;
  MeshChildPooled := poNone;
  FMeshPoolMinDist := 0;
  FMeshPoolMinDist2 := 0;
  FMeshPoolMaxDist := 0;
  FMeshPoolMaxDist2 := 0;
  FMeshPoolMinDistIM2 := 0;
  FMeshPoolMaxDistIM2 := 0;
  FMeshChildPoolMaxDist := 0;
  FMeshChildPoolMaxDist2 := 0;
  if not Assigned(ShaderLODList) then FShaderLODList := TXShaderLODList.Create;
  ShaderLODList.Clear;
  if not Assigned(DynamicUniforms) then FDynamicUniforms := TXDynamicUniforms.Create;
  DynamicUniforms.Clear;
  ShaderLODPrepared := False;
end;
{ @end $562BA8 }

procedure TXLODActor.CreateActorList;
begin
  DestroyActorList;
  Actors := TPersistentObjectList.Create;
  PrepareMesh;
end;

{ @routine $562C8C TXLODActor_DestroyActorList }
procedure TXLODActor.DestroyActorList;
begin
  if Assigned(Actors) then
  begin
    ClearActorList;
    Actors.Destroy;
    Actors := nil;
  end;
end;
{ @end $562C8C }

{ @routine $562CB8 TXLODActor_Destroy }
destructor TXLODActor.Destroy;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  GpuInstancerInvalidateMesh(Self);
  {$ENDIF}{$ENDIF}
  Animations.Destroy;
  DestroyActorList;
  ShaderLODList.Destroy;
  DynamicUniforms.Destroy;
  AAGroups.Free;
  inherited Destroy;
end;
{ @end $562CB8 }

{ @routine $562D18 TXLODActor_Assign }
procedure TXLODActor.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXLODActor then
  begin
    Actors.Assign(TXLODActor(Source).Actors);
    FActorIndex := TXLODActor(Source).ActorIndex;
    FLODIndex := TXLODActor(Source).LODIndex;
    FCurrentItem := TXLODActor(Source).FCurrentItem;
    SqrDistanceToCamera := TXLODActor(Source).SqrDistanceToCamera;
    Animations.Assign(TXLODActor(Source).Animations);
    SetDistanceMax(TXLODActor(Source).DistanceMax);
    HorizonRadiusFactor := TXLODActor(Source).HorizonRadiusFactor;
    SortID := TXLODActor(Source).SortID;
    MeshPooled := TXLODActor(Source).MeshPooled;
    MeshChildPooled := TXLODActor(Source).MeshChildPooled;
    FMeshPoolMinDist := TXLODActor(Source).MeshPoolMinDist;
    FMeshPoolMinDist2 := TXLODActor(Source).MeshPoolMinDist2;
    FMeshPoolMaxDist := TXLODActor(Source).MeshPoolMaxDist;
    FMeshPoolMaxDist2 := TXLODActor(Source).MeshPoolMaxDist2;
    FMeshPoolMinDistIM2 := TXLODActor(Source).MeshPoolMinDistIM2;
    FMeshPoolMaxDistIM2 := TXLODActor(Source).MeshPoolMaxDistIM2;
    FMeshChildPoolMaxDist := TXLODActor(Source).MeshChildPoolMaxDist;
    FMeshChildPoolMaxDist2 := TXLODActor(Source).MeshChildPoolMaxDist2;
    ShaderLODList.Assign(TXLODActor(Source).ShaderLODList);
    DynamicUniforms.Assign(TXLODActor(Source).DynamicUniforms);
    ShaderLODPrepared := TXLODActor(Source).ShaderLODPrepared;
    AAGroup := TXLODActor(Source).AAGroup;
    UseCustomBounds := TXLODActor(Source).UseCustomBounds;
    Minimum := TXLODActor(Source).Minimum;
    Maximum := TXLODActor(Source).Maximum;
  end;
end;
{ @end $562D18 }

procedure TXLODActor.AddFromFile(const Path: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      AddFromStream(Path, Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLODActor.AddFromStream(const Path: AnsiString; Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, ActorList: TOSWParserStruct;
  Actor: TXLODActorCollection;
  ActorName, AnimationFile, TransformationFile: AnsiString;
  I, FrameOffset: Integer;
  Source: TXAnimations;
  Animation: TXAnimation;
begin
  if FileStreamExists(Path) then
  begin
    FrameOffset := GetMeshObjects.MorphTargetCount;
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromStream(Stream);
      Root := Parser.GetSection(0);
      if Assigned(Root) then
      begin
        AnimationFile := '';
        Root.DoAsString(AnimationFile, 'Animations.LoadFromFile');
        TransformationFile := '';
        Root.DoAsString(TransformationFile, 'TransformationFrameList.LoadFromFile');
        ActorList := Root.GetChild('ActorList.Items');
        Actor := nil;
        if Assigned(ActorList) then
          for I := 0 to ActorList.GetCount - 1 do
          begin
            if ActorList.GetChildByIndex(I).DoAsString(ActorName, 'name') then Actor := GetActor(ActorName);
            if (Actor = nil) and (I < GetActorCount) then Actor := GetActor(I);
            if Assigned(Actor) then
            begin
              Actor.AddFromStruct(ActorList.GetChildByIndex(I).GetChild('LODList.items'));
              Actor.OctreeLOD := ActorList.GetChildByIndex(I).ReadAsInteger('collisionmeshindex', 0);
            end;
          end;
      end;
    finally
      Parser.Free;
    end;
    if FileStreamExists(AnimationFile) then
    begin
      Source := TXAnimations.Create;
      Source.LoadFromFile(AnimationFile);
      for I := 0 to Source.Count - 1 do
      begin
        Animation := Animations.Add;
        Animation.SetStartFrame(Source.GetItems(I).StartFrame + FrameOffset);
        Animation.SetEndFrame(Source.GetItems(I).EndFrame + FrameOffset);
        Animation.Name := Source.GetItems(I).Name;
      end;
      Source.Destroy;
    end;
    if FileStreamExists(TransformationFile) then AddTransformationFrameListFromFile(TransformationFile);
    PrepareColorMaterial;
  end;
end;

{ @routine $562EC0 TXLODActor_LoadFromFile }
procedure TXLODActor.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(FileName, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $562EC0 }

{ @routine $562F24 TXLODActor_LoadFromStream }
procedure TXLODActor.LoadFromStream(const Path: AnsiString; Stream: TStream);
var
  Parser: TOSWParserEx;
  Sub: TOSWParserStruct;
  {$IFDEF EDITOR}UnusedBeforeCoronas: Integer;{$ENDIF}
  Coronas: TOSWParserStruct;
  {$IFDEF EDITOR}UnusedAfterCoronas: Integer;{$ENDIF}
  SavedLOD, SavedActor, SavedFrame: Integer;
  SavedFrameDelta: Single;
  SavedStart, SavedEnd: Integer;
  AnimationFile, TransformationFile: AnsiString;
  Centering: TMeshAutoCenterings;
  ActorOptions: TXActorOptions;
  RenderOptions: TXBaseActorRenderOptimizeOptions;
  Style: TOSWObjectStyles;
  FloatValue: Single;
  Text: AnsiString;
  Enabled: Boolean;
  Vector: TVector;
  I, J: Integer;
  Bounds: TAffineVector;
  ImposterOptionsValue: TImposterOptions;
  Root, ImposterNode: TOSWParserStruct;
  Actor: TXLODActorCollection;
begin
  if Path <> '' then
  begin
    ClearActorList;
    PrepareMesh;
    PrepareBuildActorData;
    AnimationFile := '';
    TransformationFile := '';
    FileNameTransformationFrameList := '';
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Root := Parser.GetSection(0);
    if Root <> nil then
    begin
      FloatValue := 1;
      Root.DoAsSingle(FloatValue, 'HorizonRadiusFactor');
      HorizonRadiusFactor := FloatValue;
      I := 0;
      Root.DoAsInteger(I, 'SortID');
      SortID := I;
      Enabled := False;
      Root.DoAsBoolean(Enabled, 'CustomExtents');
      UseCustomBounds := Enabled;
      if UseCustomBounds then
      begin
        SetVector(Bounds, -0.5, -0.5, -0.5);
        Root.DoAsAffineVector(Bounds, 'CustomExtentsMin', 3);
        Minimum := Bounds;
        SetVector(Bounds, 0.5, 0.5, 0.5);
        Root.DoAsAffineVector(Bounds, 'CustomExtentsMax', 3);
        Maximum := Bounds;
      end;
      Enabled := False;
      Root.DoAsBoolean(Enabled, 'MeshPooled');
      MeshPooled := Enabled;
      Text := '';
      Root.DoAsString(Text, 'MeshChildPooled');
      MeshChildPooled := TXPoolOption(GetEnumByName(cTXPoolOption, Text, Ord(MeshChildPooled)));
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'MeshPoolMinDist');
      SetMeshPoolMinDist(FloatValue);
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'MeshPoolMaxDist');
      SetMeshPoolMaxDist(FloatValue);
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'MeshChildPoolMaxDist');
      SetMeshChildPoolMaxDist(FloatValue);
      {$IFDEF EDITOR}
      MeshPoolMinDist := MeshPoolMinDist * vConstLODFactor;
      MeshPoolMaxDist := MeshPoolMaxDist * vConstLODFactor;
      MeshChildPoolMaxDist := MeshChildPoolMaxDist * vConstLODFactor;
      {$ENDIF}
      ShaderLODPrepared := False;
      ShaderLODList.Clear;
      if Root.GetChild('MatPooled') = nil then ShaderLODList.LoadFromStruct(Root.GetChild('ShaderLODList'))
      else
      begin
        Enabled := False;
        Root.DoAsBoolean(Enabled, 'MatPooled');
        ShaderLODList.Enabled := Enabled;
        Text := '';
        Root.DoAsString(Text, 'MatChildPooled');
        ShaderLODList.ChildPooled := TXPoolOption(GetEnumByName(cTXPoolOption, Text, Ord(ShaderLODList.ChildPooled)));
        if ShaderLODList.Enabled then
        begin
          ShaderLODList.Add;
          FloatValue := 0;
          Root.DoAsSingle(FloatValue, 'MatPoolMinDist');
          ShaderLODList.Get(0).SetMinDist(FloatValue);
          ShaderLODList.Get(0).SetMinDistIM(FloatValue);
          FloatValue := 0;
          Root.DoAsSingle(FloatValue, 'MatPoolMaxDist');
          ShaderLODList.Get(0).SetMaxDist(FloatValue);
          ShaderLODList.Get(0).SetMaxDistIM(FloatValue);
          {$IFDEF EDITOR}
          ShaderLODList.Get(0).SetMinDist(ShaderLODList.Get(0).MinDist * vConstLODFactor);
          ShaderLODList.Get(0).SetMinDistIM(ShaderLODList.Get(0).MinDistIM * vConstLODFactor);
          ShaderLODList.Get(0).SetMaxDist(ShaderLODList.Get(0).MaxDist * vConstLODFactor);
          ShaderLODList.Get(0).SetMaxDistIM(ShaderLODList.Get(0).MaxDistIM * vConstLODFactor);
          {$ENDIF}
          ShaderLODList.Get(0).ShaderID := -1;
          ShaderLODList.Get(0).ShaderIDIM := -2;
        end;
        FloatValue := 0;
        Root.DoAsSingle(FloatValue, 'MatChildPoolMaxDist');
        ShaderLODList.SetChildPoolMax(FloatValue);
        {$IFDEF EDITOR}
        ShaderLODList.SetChildPoolMax(ShaderLODList.ChildPoolMax * vConstLODFactor);
        {$ENDIF}
        ShaderLODList.CalcMinMax;
      end;
      DynamicUniforms.LoadFromStruct(Root.GetChild('DynamicUniforms'));
      FloatValue := 100;
      Root.DoAsSingle(FloatValue, 'DistanceMax');
      SetDistanceMax(FloatValue);
      {$IFDEF EDITOR}DistanceMax := DistanceMax * vConstLODFactor;{$ENDIF}
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'RollAngle');
      SetRollAngle(FloatValue);
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'PitchAngle');
      SetPitchAngle(FloatValue);
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'TurnAngle');
      SetTurnAngle(FloatValue);
      Enabled := False;
      Root.DoAsBoolean(Enabled, 'ShowAxes');
      SetShowAxes(Enabled);
      I := 0;
      Root.DoAsInteger(I, 'Tag');
      Tag := I;
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'TagFloat');
      FTagFloat := FloatValue;
      {$IFDEF EDITOR}FTagFloat := FTagFloat * vConstLODFactor;{$ENDIF}
      Text := '';
      Root.DoAsString(Text, 'VisibilityCulling');
      SetVisibilityCulling(TOSWVisibilityCulling(GetEnumByName(cTOSWVisibilityCulling, Text, Ord(FVisibilityCulling))));
      Enabled := False;
      Root.DoAsBoolean(Enabled, 'Visible');
      SetVisible(Enabled);
      Text := '';
      Root.DoAsString(Text, 'NormalsOrientation');
      SetNormalsOrientation(TMeshNormalsOrientation(GetEnumByName(cTMeshNormalsOrientation, Text, Ord(NormalsOrientation))));
      Text := '';
      Root.DoAsString(Text, 'ObjectsSorting');
      SetObjectsSorting(TOSWObjectsSorting(GetEnumByName(cTOSWObjectsSorting, Text, Ord(FObjectsSorting))));
      Text := '';
      Root.DoAsString(Text, 'AnimationMode');
      AnimationMode := TActorAnimationMode(GetEnumByName(cActorAnimationMode, Text, Ord(AnimationMode)));
      I := 0;
      Root.DoAsInteger(I, 'CurrentFrame');
      SavedFrame := I;
      FloatValue := 0;
      Root.DoAsSingle(FloatValue, 'CurrentFrameDelta');
      SavedFrameDelta := FloatValue;
      I := 0;
      Root.DoAsInteger(I, 'StartFrame');
      SavedStart := I;
      I := 0;
      Root.DoAsInteger(I, 'EndFrame');
      SavedEnd := I;
      Text := '';
      Root.DoAsString(Text, 'FrameInterpolation');
      FrameInterpolation := TActorFrameInterpolation(GetEnumByName(cTActorFrameInterpolation, Text, Ord(FrameInterpolation)));
      I := 100;
      Root.DoAsInteger(I, 'Interval');
      FInterval := I;
      FOrignInterval := I;
      Text := '';
      Root.DoAsString(Text, 'Reference');
      FActorType := TActorAnimationReference(GetEnumByName(cTActorAnimationReference, Text, Ord(FActorType)));
      Enabled := False;
      Root.DoAsBoolean(Enabled, 'UseMeshMaterials');
      SetUseMeshMaterials(Enabled);
      Enabled := True;
      Root.DoAsBoolean(Enabled, 'IgnoreMissingTextures');
      IgnoreMissingTextures := Enabled;
      I := 0;
      Root.DoAsInteger(I, 'LODIndex');
      SavedLOD := I;
      I := 0;
      Root.DoAsInteger(I, 'ActorIndex');
      SavedActor := I;
      Centering := [];
      Sub := Root.GetChild('AutoCentering');
      if Sub <> nil then
        for I := 0 to Sub.GetCount - 1 do
          if IsInSetFromStruct(cTMeshAutoCentering, Sub.GetChildByIndex(I), J) then
            Centering := Centering + [TMeshAutoCentering(J)];
      AutoCentering := Centering;
      Vector := YHmgVector;
      Root.DoAsVector(Vector, 'Direction', 3);
      FDirection.SetAsVector(Vector);
      Vector := NullHmgVector;
      Vector[2] := -1;
      Root.DoAsVector(Vector, 'Up', 3);
      FUp.SetAsVector(Vector);
      Vector := NullHmgVector;
      Root.DoAsVector(Vector, 'Position', 3);
      FPosition.SetAsVector(Vector);
      Vector := XYZWHmgVector;
      Root.DoAsVector(Vector, 'Scale', 3);
      FScale.SetAsVector(Vector);
      ActorOptions := [];
      Sub := Root.GetChild('Options');
      if Sub <> nil then
        for I := 0 to Sub.GetCount - 1 do
          if IsInSetFromStruct(cTXActorOption, Sub.GetChildByIndex(I), J) then
            ActorOptions := ActorOptions + [TXActorOption(J)];
      SetOptions(ActorOptions);
      RenderOptions := [];
      Sub := Root.GetChild('RenderOptimizeOptions');
      if Sub <> nil then
        for I := 0 to Sub.GetCount - 1 do
          if IsInSetFromStruct(cTXBaseActorRenderOptimizeOption, Sub.GetChildByIndex(I), J) then
            RenderOptions := RenderOptions + [TXBaseActorRenderOptimizeOption(J)];
      SetRenderOptimizeOptions(RenderOptions);
      Style := [];
      Sub := Root.GetChild('ObjectStyle');
      if Sub <> nil then
        for I := 0 to Sub.GetCount - 1 do
          if IsInSetFromStruct(cTOSWObjectStyle, Sub.GetChildByIndex(I), J) then
            Style := Style + [TOSWObjectStyle(J)];
      ObjectStyle := Style;
      AnimationFile := '';
      Root.DoAsString(AnimationFile, 'Animations.LoadFromFile');
      if FileStreamExists(AnimationFile) then Animations.LoadFromFile(AnimationFile);
      TransformationFile := '';
      Root.DoAsString(TransformationFile, 'TransformationFrameList.LoadFromFile');
      Sub := Root.GetChild('ActorList.Items');
      Actor := nil;
      ImposterNode := nil;
      for I := 0 to Sub.GetCount - 1 do
      begin
        if Sub.GetChildByIndex(I).DoAsString(Text, 'name') then Actor := GetActor(Text);
        if Actor = nil then
        begin
          Actor := AddActor;
          Actor.Name := Text;
        end;
        Actor.OctreeLOD := Sub.GetChildByIndex(I).ReadAsInteger('collisionmeshindex', 0);
        Actor.LoadFromStruct(Sub.GetChildByIndex(I).GetChild('LODList.items'));
        ImposterNode := Sub.GetChildByIndex(I).GetChild('ImposterBuilder');
        if (ImposterNode <> nil) and (Actor.ImposterBuilder = nil) and ImposterNode.ReadAsBoolean('Impostored', False) then
        begin
          Actor.Impostored := True;
          Actor.ImposterFrame := ImposterNode.ReadAsInteger('ImposterFrame', 0);
          Actor.FImposterBuilder := TOSWStaticImposterBuilder.Create(Self);
          Actor.ImposterBuilder.PixelBuffer := MeshObjectsLibrary.Viewer;
          Actor.ImposterBuilder.SetSampleSize(ImposterNode.ReadAsInteger('SampleSize', 64));
          Actor.ImposterBuilder.SetSamplingRatioBias(ImposterNode.ReadAsSingle('SamplingRatioBias', 1.5));
          Actor.ImposterBuilder.Coronas.GetItems(0).SetSamples(ImposterNode.ReadAsInteger('Samples', 8));
          Coronas := ImposterNode.GetChild('Coronas');
          if Coronas <> nil then
          begin
            if Coronas.GetCount > 0 then
            begin
              Actor.ImposterBuilder.Coronas.GetItems(0).SetElevation(Coronas.GetChildByIndex(0).ReadAsSingle('Elevation', 0));
              Actor.ImposterBuilder.Coronas.GetItems(0).SetSamples(Coronas.GetChildByIndex(0).ReadAsInteger('Samples', 8));
            end;
            for J := 1 to Coronas.GetCount - 1 do
              Actor.ImposterBuilder.Coronas.Add(Coronas.GetChildByIndex(J).ReadAsSingle('Elevation', 0),
                Coronas.GetChildByIndex(J).ReadAsInteger('Samples', 0));
          end;
          Actor.ImposterBuilder.Lighting := TSIBLigthing(ImposterNode.ReadAsInteger('Lighting', 2));
          if Actor.ImposterBuilder.Lighting <> siblLocalLighting then Actor.ImposterBuilder.Lighting := siblLocalLighting;
          Actor.ImposterBuilder.SetSamplesAlphaScale(ImposterNode.ReadAsSingle('SamplesAlphaScale', 1));
          Actor.ImposterBuilder.BackColor.Channels := ImposterNode.ReadAsColor('BackColor', clrTransparent, 4);
          Actor.ImposterBuilder.BuildOffset.SetDirectAffine(ImposterNode.ReadAsAffineVector('BuildOffset', NullVector, 3));
          ImposterOptionsValue := [];
          ImposterNode.ReadAsEnumerate('ImposterOptions', cTImposterOptions, ImposterOptionsValue, SizeOf(ImposterOptionsValue));
          if not (impoRotated in ImposterOptionsValue) then
            ImposterOptionsValue := ImposterOptionsValue + [impoRotated];
          Actor.ImposterBuilder.ImposterOptions := ImposterOptionsValue;
          Actor.ImposterBuilder.ImposterReference := TImposterReference(ImposterNode.ReadAsInteger('ImposterReference', 0));
          Actor.ImposterBuilder.AlphaTreshold := ImposterNode.ReadAsSingle('AlphaTreshold', 0.3);
          Text := ImposterNode.ReadAsString('Compression', cTOSWTextureCompression[1]);
          Actor.ImposterBuilder.Compression := TOSWTextureCompression(GetEnumByName(cTOSWTextureCompression, Text, Ord(Actor.ImposterBuilder.Compression)));
          Text := ImposterNode.ReadAsString('MagFilter', cTGLMagFilter[maLinear]);
          Actor.ImposterBuilder.MagFilter := TGLMagFilter(GetEnumByName(cTGLMagFilter, Text, Ord(Actor.ImposterBuilder.MagFilter)));
          Text := ImposterNode.ReadAsString('MinFilter', cTGLMinFilter[miLinear]);
          Actor.ImposterBuilder.MinFilter := TGLMinFilter(GetEnumByName(cTGLMinFilter, Text, Ord(Actor.ImposterBuilder.MinFilter)));
          Actor.ImposterBuilder.MinDistance := ImposterNode.ReadAsSingle('MinDistance', Actor.ImposterBuilder.MinDistance);
          {$IFDEF EDITOR}
          Actor.ImposterBuilder.MinDistance := Actor.ImposterBuilder.MinDistance * vConstLODFactor;
          {$ENDIF}
        end;
      end;
    end;
    if FileStreamExists(TransformationFile) then LoadTransformationFrameListFromFile(TransformationFile);
    TransformationChanged;
    RebuildMatrix;
    PerformAutoScaling;
    PerformAutoCentering;
    PrepareColorMaterial;
    SetActorIndex(SavedActor);
    SetLODIndex(SavedLOD);
    SetStartFrame(SavedStart);
    SetEndFrame(SavedEnd);
    SetCurrentFrame(SavedFrame);
    CurrentFrameBlend := -1;
    CurrentFrameDelta := SavedFrameDelta;
    Parser.Free;
    GetMeshPoolDistIM;
    PrepareDistanceMax;
  end;
end;
{ @end $562F24 }

procedure TXLODActor.AddTransformationFrameListFromFile(const FileName: AnsiString);
var
  Lines: TStringList;
  Stream: TStream;
begin
  FIdentityTLFFrame := -1;
  Lines := TStringList.Create;
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
  try
    Lines.LoadFromStream(Stream);
    FRootFrame.AddStrings(Lines);
  finally
    Stream.Free;
    Lines.Destroy;
  end;
end;

{ @routine $5644B0 TXLODActor_LoadTransformationFrameListFromFile }
procedure TXLODActor.LoadTransformationFrameListFromFile(const FileName: AnsiString);
var
  Lines: TStringList;
  Stream: TStream;
begin
  FIdentityTLFFrame := -1;
  Lines := TStringList.Create;
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
  Lines.LoadFromStream(Stream);
  Stream.Free;
  FileNameTransformationFrameList := FileName;
  FRootFrame.SetAsStrings(Lines);
  Lines.Destroy;
end;
{ @end $5644B0 }

procedure TXLODActor.SaveTransformationFrameListToFile(const FileName: AnsiString);
var Lines: TStrings;
begin
  Lines := FRootFrame.GetAsStrings;
  Lines.SaveToFile(FileName);
  FileNameTransformationFrameList := FileName;
  Lines.Destroy;
end;

{ @routine $564518 TXLODActor_SaveToFile }
procedure TXLODActor.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(FileName, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $564518 }

{ @routine $56457C TXLODActor_SaveToStream }
procedure TXLODActor.SaveToStream(const Path: AnsiString; Stream: TStream);
var
  F: Single;
  Text: AnsiString;
  B: Boolean;
  V: TVector;
  I: Integer;
  Opt: TXActorOption;
  Style: TOSWObjectStyle;
  Parser: TOSWParserEx;
  CenterOpt: TMeshAutoCentering;
  RenderOpt: TXBaseActorRenderOptimizeOption;
  AV: TAffineVector;
  Root, Sub: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '');
  Sub := Root.AddChild('AutoCentering');
  for CenterOpt := Low(TMeshAutoCentering) to High(TMeshAutoCentering) do
  begin
    B := CenterOpt in AutoCentering;
    Sub.DoAsBoolean(B, cTMeshAutoCentering[CenterOpt]);
  end;
  V := FDirection.FCoords;
  Root.DoAsVector(V, 'Direction', 3);
  V := FUp.FCoords;
  Root.DoAsVector(V, 'Up', 3);
  V := FPosition.FCoords;
  Root.DoAsVector(V, 'Position', 3);
  V := FScale.FCoords;
  Root.DoAsVector(V, 'Scale', 3);
  F := HorizonRadiusFactor;
  Root.DoAsSingle(F, 'HorizonRadiusFactor');
  I := SortID;
  Root.DoAsInteger(I, 'SortID');
  B := UseCustomBounds;
  Root.DoAsBoolean(B, 'CustomExtents');
  if UseCustomBounds then
  begin
    AV := Minimum;
    Root.DoAsAffineVector(AV, 'CustomExtentsMin', 3);
    AV := Maximum;
    Root.DoAsAffineVector(AV, 'CustomExtentsMax', 3);
  end;
  B := MeshPooled;
  Root.DoAsBoolean(B, 'MeshPooled');
  Text := cTXPoolOption[MeshChildPooled];
  Root.DoAsString(Text, 'MeshChildPooled');
  F := MeshPoolMinDist;
  Root.DoAsSingle(F, 'MeshPoolMinDist');
  F := MeshPoolMaxDist;
  Root.DoAsSingle(F, 'MeshPoolMaxDist');
  F := MeshChildPoolMaxDist;
  Root.DoAsSingle(F, 'MeshChildPoolMaxDist');
  ShaderLODList.SaveToStruct(Root.AddChild('ShaderLODList'));
  DynamicUniforms.SaveToStruct(Root.AddChild('DynamicUniforms'));
  F := DistanceMax;
  Root.DoAsSingle(F, 'DistanceMax');
  F := GetRollAngle;
  Root.DoAsSingle(F, 'RollAngle');
  F := GetPitchAngle;
  Root.DoAsSingle(F, 'PitchAngle');
  F := GetTurnAngle;
  Root.DoAsSingle(F, 'TurnAngle');
  B := FShowAxes;
  Root.DoAsBoolean(B, 'ShowAxes');
  I := Tag;
  Root.DoAsInteger(I, 'Tag');
  F := FTagFloat;
  Root.DoAsSingle(F, 'TagFloat');
  Text := cTOSWVisibilityCulling[FVisibilityCulling];
  Root.DoAsString(Text, 'VisibilityCulling');
  B := FVisible;
  Root.DoAsBoolean(B, 'Visible');
  Text := cTMeshNormalsOrientation[NormalsOrientation];
  Root.DoAsString(Text, 'NormalsOrientation');
  Text := cTOSWObjectsSorting[FObjectsSorting];
  Root.DoAsString(Text, 'ObjectsSorting');
  Sub := Root.AddChild('Options');
  for Opt := aoNone to aoRenderOptimize do
  begin
    B := Opt in Options;
    Sub.DoAsBoolean(B, cTXActorOption[Opt]);
  end;
  Sub := Root.AddChild('RenderOptimizeOptions');
  for RenderOpt := baroCompileFrameOnRequest to baroCompileFrameOnRequest do
  begin
    B := RenderOpt in RenderOptimizeOptions;
    Sub.DoAsBoolean(B, cTXBaseActorRenderOptimizeOption[RenderOpt]);
  end;
  Sub := Root.AddChild('ObjectStyle');
  for Style := Low(TOSWObjectStyle) to High(TOSWObjectStyle) do
  begin
    B := Style in ObjectStyle;
    Sub.DoAsBoolean(B, cTOSWObjectStyle[Style]);
  end;
  Text := cActorAnimationMode[AnimationMode];
  Root.DoAsString(Text, 'AnimationMode');
  I := CurrentFrame;
  Root.DoAsInteger(I, 'CurrentFrame');
  F := CurrentFrameDelta;
  Root.DoAsSingle(F, 'CurrentFrameDelta');
  I := StartFrame;
  Root.DoAsInteger(I, 'StartFrame');
  I := EndFrame;
  Root.DoAsInteger(I, 'EndFrame');
  Text := cTActorFrameInterpolation[FrameInterpolation];
  Root.DoAsString(Text, 'FrameInterpolation');
  I := FOrignInterval;
  Root.DoAsInteger(I, 'Interval');
  Text := cTActorAnimationReference[FActorType];
  Root.DoAsString(Text, 'Reference');
  if Assigned(Animations) then
  begin
    Text := Animations.FileName;
    Root.DoAsString(Text, 'Animations.LoadFromFile');
  end;
  if Assigned(FRootFrame) then
  begin
    Text := FileNameTransformationFrameList;
    Root.DoAsString(Text, 'TransformationFrameList.LoadFromFile');
  end;
  B := UseMeshMaterials;
  Root.DoAsBoolean(B, 'UseMeshMaterials');
  B := IgnoreMissingTextures;
  Root.DoAsBoolean(B, 'IgnoreMissingTextures');
  I := LODIndex;
  Root.DoAsInteger(I, 'LODIndex');
  I := ActorIndex;
  Root.DoAsInteger(I, 'ActorIndex');
  for I := 0 to GetActorCount - 1 do
    if GetActorExists(I) then GetActor(I).SaveToStruct(Root.AddChild('ActorList.Items.' + IntToStr(I)));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;
{ @end $56457C }

{ @routine $56507C TXLODActor_AxisAlignedDimensionsUnscaled }
function TXLODActor.AxisAlignedDimensionsUnscaled: TVector;
begin
  if GetCurrentLODActorCollection <> nil then Result := GetCurrentLODActorCollection.AxisAlignedDimensionsUnscaled
  else Result := inherited AxisAlignedDimensionsUnscaled;
end;
{ @end $56507C }

procedure TXLODActor.GetExtents(var Minimum, Maximum: TAffineVector);
begin
  if GetCurrentLODActorCollection <> nil then GetCurrentLODActorCollection.GetExtents(Minimum, Maximum)
  else inherited GetExtents(Minimum, Maximum);
end;

{ @routine $5650AC TXLODActor_PerformAutoCentering }
procedure TXLODActor.PerformAutoCentering;
var
  Delta, Minimum, Maximum: TAffineVector;
  ActorIndex, LOD: Integer;
begin
  if AutoCentering <> [] then
    for ActorIndex := 0 to GetActorCount - 1 do
      for LOD := 0 to TXLODActorCollection(Actors.Get(ActorIndex)).GetCountLOD - 1 do
      begin
        if macUseBarycenter in AutoCentering then
          Delta := VectorNegate(TXLODActorCollection(Actors.Get(ActorIndex)).GetLOD(LOD).GetBarycenter)
        else
        begin
          TXLODActorCollection(Actors.Get(ActorIndex)).GetLOD(LOD).GetExtents(Minimum, Maximum);
          if macCenterX in AutoCentering then Delta[0] := (Minimum[0] + Maximum[0]) * -0.5
          else Delta[0] := 0;
          if macCenterY in AutoCentering then Delta[1] := (Minimum[1] + Maximum[1]) * -0.5
          else Delta[1] := 0;
          if macCenterZ in AutoCentering then Delta[2] := (Minimum[2] + Maximum[2]) * -0.5
          else Delta[2] := 0;
        end;
        TXLODActorCollection(Actors.Get(ActorIndex)).GetLOD(LOD).MeshData.MeshObjects.Translate(Delta);
      end;
end;
{ @end $5650AC }

{ @routine $565208 TXLODActor_PerformAutoScaling }
procedure TXLODActor.PerformAutoScaling;
var
  ActorIndex, LOD, I: Integer;
  Factors: TAffineVector;
  Meshes: TMeshObjectList;
begin
  if (AutoScaling.FCoords[0] <> 1) or (AutoScaling.FCoords[1] <> 1) or (AutoScaling.FCoords[2] <> 1) then
  begin
    MakeVector(Factors, AutoScaling.FCoords[0], AutoScaling.FCoords[1], AutoScaling.FCoords[2]);
    for ActorIndex := 0 to GetActorCount - 1 do
      for LOD := 0 to TXLODActorCollection(Actors.Get(ActorIndex)).GetCountLOD - 1 do
      begin
        Meshes := GetMeshObjectsByIndex(ActorIndex, LOD);
        if Meshes <> nil then
          for I := 0 to Meshes.Count - 1 do
            Meshes.GetMeshObject(I).Vertices.Scale(Factors);
      end;
  end;
end;
{ @end $565208 }

{ @routine $5652FC TXLODActor_PrepareColorMaterial }
procedure TXLODActor.PrepareColorMaterial;
var
  Actor, LOD, Mesh, Vertex: Integer;
  MeshObjects: TMeshObjectList;
begin
  GotColors := False;
  for Actor := 0 to GetActorCount - 1 do
  begin
    for LOD := 0 to TXLODActorCollection(Actors.Get(Actor)).GetCountLOD - 1 do
    begin
      MeshObjects := GetMeshObjectsByIndex(Actor, LOD);
      for Mesh := 0 to MeshObjects.Count - 1 do
        if MeshObjects.GetMeshObject(Mesh).Vertices.Count =
           MeshObjects.GetMeshObject(Mesh).Colors.Count then
        begin
          GotColors := True;
          Break;
        end;
      if GotColors then Break;
    end;
    if GotColors then Break;
  end;

  if GotColors then
    for Actor := 0 to GetActorCount - 1 do
      for LOD := 0 to TXLODActorCollection(Actors.Get(Actor)).GetCountLOD - 1 do
      begin
        MeshObjects := GetMeshObjectsByIndex(Actor, LOD);
        for Mesh := 0 to MeshObjects.Count - 1 do
          if MeshObjects.GetMeshObject(Mesh).Vertices.Count <>
             MeshObjects.GetMeshObject(Mesh).Colors.Count then
          begin
            MeshObjects.GetMeshObject(Mesh).Colors.SetCount(
              MeshObjects.GetMeshObject(Mesh).Vertices.Count);
            for Vertex := 0 to MeshObjects.GetMeshObject(Mesh).Colors.Count - 1 do
              MeshObjects.GetMeshObject(Mesh).Colors.Put(Vertex, XYZWHmgVector);
          end;
      end;
end;
{ @end $5652FC }

{ @routine $565500 TXLODActor_DestroyHandle }
procedure TXLODActor.DestroyHandle;
var
  I: Integer;
begin
  {$IFDEF FPC}
  InvalidatePoolSkinCache;
  {$IFNDEF LINUX}
  GpuInstancerInvalidateMesh(Self);
  {$ENDIF}
  {$ENDIF}
  for I := 0 to GetActorCount - 1 do
    TXLODActorCollection(Actors.Get(I)).DestroyLODHandleList;
  inherited DestroyHandle;
end;
{ @end $565500 }

{ @routine $565538 TXLODActor_GetLODCount }
function TXLODActor.GetLODCount: Integer;
begin
  Result := GetCurrentLODActorCollection.GetCountLOD;
end;
{ @end $565538 }

{ @routine $56554C TXLODActor_GetActorCount }
function TXLODActor.GetActorCount: Integer;
begin
  if Assigned(Actors) then Result := Actors.Count else Result := 0;
end;
{ @end $56554C }

{ @routine $565560 TXLODActor_SetActorIndex }
procedure TXLODActor.SetActorIndex(Value: Integer);
begin
  FActorIndex := Value;
  FCurrentItem := nil;
end;
{ @end $565560 }

{ @routine $565570 TXLODActor_GetActorName }
function TXLODActor.GetActorName: AnsiString;
begin
  if (GetCurrentLODActorCollection <> nil) then Result := GetCurrentLODActorCollection.Name else Result := '';
end;
{ @end $565570 }

{ @routine $5655A0 TXLODActor_SetActorName }
procedure TXLODActor.SetActorName(const Value: AnsiString);
var I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
    if SameText(TXLODActorCollection(Actors.List^[I]).Name, Value) then
    begin
      SetActorIndex(I);
      Break;
    end;
end;
{ @end $5655A0 }

{ @routine $5655E8 TXLODActor_SetLODIndex }
procedure TXLODActor.SetLODIndex(Value: Integer);
begin
  FLODIndex := Value;
  FCurrentItem := nil;
end;
{ @end $5655E8 }

{ @routine $5655F8 TXLODActor_AddActor }
function TXLODActor.AddActor: TXLODActorCollection;
begin
  Result := TXLODActorCollection.Create(Self);
  Result.Index := Actors.Add(Result);
end;
{ @end $5655F8 }

procedure TXLODActor.RemoveActor(Actor: Integer);
begin
  if GetActorExists(Actor) then
  begin
    Actors[Actor].Destroy;
    Actors.Delete(Actor);
    RebuildActorListIndex;
  end;
end;

procedure TXLODActor.RemoveActor(Actor: TXLODActorCollection); // @identity RemoveActorItem
begin
  RemoveActor(Actors.IndexOf(Actor));
end;

{ @routine $565624 TXLODActor_ClearActorList }
procedure TXLODActor.ClearActorList;
var I: Integer;
begin
  for I := GetActorCount - 1 downto 0 do
  begin
    TXLODActorCollection(Actors.Get(I)).Destroy;
    Actors.Delete(I);
  end;
  FCurrentItem := nil;
end;
{ @end $565624 }

procedure TXLODActor.RebuildActorListIndex;
var I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
  begin
    TXLODActorCollection(Actors[I]).Index := I;
    TXLODActorCollection(Actors[I]).RebuildLODListIndex;
  end;
  FCurrentItem := nil;
end;

function TXLODActor.AddLOD(Actor: Integer): TXLODActorItem;
begin
  if GetActorExists(Actor) then Result := TXLODActorCollection(Actors[Actor]).AddLOD
  else Result := nil;
end;

procedure TXLODActor.RemoveLOD(Actor, LOD: Integer);
begin
  if GetActorExists(Actor) then TXLODActorCollection(Actors[Actor]).RemoveLOD(LOD);
  FCurrentItem := nil;
end;

procedure TXLODActor.RemoveLOD(Actor: Integer; Item: TXLODActorItem); // @identity RemoveLODItem
begin
  if GetActorExists(Actor) then TXLODActorCollection(Actors[Actor]).RemoveLOD(Item);
  FCurrentItem := nil;
end;

procedure TXLODActor.ClearLODList(Actor: Integer);
begin
  if GetActorExists(Actor) then TXLODActorCollection(Actors[Actor]).ClearLODList;
  FCurrentItem := nil;
end;

procedure TXLODActor.RebuildLODListIndex(Actor: Integer);
begin
  if GetActorExists(Actor) then TXLODActorCollection(Actors[Actor]).RebuildLODListIndex;
  FCurrentItem := nil;
end;

{ @routine $56566C TXLODActor_GetActorExists }
function TXLODActor.GetActorExists(Index: Integer): Boolean;
begin
  Result := Assigned(Actors) and (Index >= 0) and (Index < Actors.Count);
end;
{ @end $56566C }

{ @routine $565688 TXLODActor_GetLODExists }
function TXLODActor.GetLODExists(Actor, LOD: Integer): Boolean;
begin
  Result := GetActorExists(Actor) and (LOD >= 0) and (LOD < TXLODActorCollection(Actors.List^[Actor]).Items.Count);
end;
{ @end $565688 }

{ @routine $5656C0 TXLODActor_GetCurrentLODActorCollection }
function TXLODActor.GetCurrentLODActorCollection: TXLODActorCollection;
begin
  if GetActorExists(ActorIndex) then Result := GetActor(ActorIndex) else Result := nil;
end;
{ @end $5656C0 }

function TXLODActor.GetLowerCurrentLODActorItem(Steps: Integer): TXLODActorItem;
begin
  Result := TXLODActorCollection(Actors.List^[ActorIndex]).GetLowerLOD(LODIndex, Steps);
end;

function TXLODActor.GetLowerCurrentLODActorIndex(Steps: Integer): Integer;
begin
  Result := TXLODActorCollection(Actors.List^[ActorIndex]).GetLowerLODIndex(LODIndex, Steps);
end;

{ @routine $5656E8 TXLODActor_LowerCurrentLODActor }
procedure TXLODActor.LowerCurrentLODActor(Steps: Integer);
begin
  FCurrentItem := TXLODActorCollection(Actors.List^[ActorIndex]).GetLowerLOD(LODIndex, Steps);
  FLODIndex := FCurrentItem.Index;
  ScaleFrames := FCurrentItem.ScaleFrames;
end;
{ @end $5656E8 }

{ @routine $565734 TXLODActor_GetCurrentLODActorItem }
function TXLODActor.GetCurrentLODActorItem: TXLODActorItem;
{$IFDEF FPC}
var
  Col: TXLODActorCollection;
begin
  Result := FCurrentItem;
  if Result <> nil then Exit;
  if Assigned(Actors) and (FActorIndex >= 0) and (FActorIndex < Actors.Count) then
  begin
    Col := TXLODActorCollection(Actors.List^[FActorIndex]);
    if (FLODIndex >= 0) and (FLODIndex < Col.Items.Count) then
    begin
      Result := TXLODActorItem(Col.Items.List^[FLODIndex]);
      FCurrentItem := Result;
      ScaleFrames := Result.ScaleFrames;
    end;
  end;
end;
{$ELSE}
begin
  if (FCurrentItem = nil) and GetLODExists(ActorIndex, LODIndex) then
  begin
    FCurrentItem := GetLOD(ActorIndex, LODIndex);
    ScaleFrames := FCurrentItem.ScaleFrames;
  end;
  Result := FCurrentItem;
end;
{$ENDIF}
{ @end $565734 }

{ @routine $565788 TXLODActor_GetHandleList }
function TXLODActor.GetHandleList: TPersistentObjectList;
{$IFDEF FPC}
var
  Item: TXLODActorItem;
begin
  Item := FCurrentItem;
  if Item = nil then Item := GetCurrentLODActorItem;
  if Item <> nil then Result := Item.MeshData.Handles else Result := inherited GetHandleList;
end;
{$ELSE}
begin
  if (GetCurrentLODActorItem <> nil) then Result := GetCurrentLODActorItem.MeshData.Handles else Result := inherited GetHandleList;
end;
{$ENDIF}
{ @end $565788 }

{ @routine $5657B0 TXLODActor_GetMeshObjectsByIndex }
function TXLODActor.GetMeshObjectsByIndex(Actor, LOD: Integer): TMeshObjectList;
begin
  if GetLODExists(Actor, LOD) then Result := GetLOD(Actor, LOD).MeshData.MeshObjects else Result := GetMeshObjects;
end;
{ @end $5657B0 }

{ @routine $5657EC TXLODActor_GetMeshObjects }
function TXLODActor.GetMeshObjects: TMeshObjectList;
{$IFDEF FPC}
var
  Item: TXLODActorItem;
begin
  Item := FCurrentItem;
  if Item = nil then Item := GetCurrentLODActorItem;
  if Item <> nil then Result := Item.MeshData.MeshObjects else Result := inherited GetMeshObjects;
end;
{$ELSE}
begin
  if (GetCurrentLODActorItem <> nil) then Result := GetCurrentLODActorItem.MeshData.MeshObjects else Result := inherited GetMeshObjects;
end;
{$ENDIF}
{ @end $5657EC }

{ @routine $565814 TXLODActor_GetMeshObjectsData }
function TXLODActor.GetMeshObjectsData: TXMeshObjectsData;
{$IFDEF FPC}
var
  Item: TXLODActorItem;
begin
  Item := FCurrentItem;
  if Item = nil then Item := GetCurrentLODActorItem;
  if Item <> nil then Result := Item.MeshData else Result := nil;
end;
{$ELSE}
begin
  if (GetCurrentLODActorItem <> nil) then Result := GetCurrentLODActorItem.MeshData else Result := nil;
end;
{$ENDIF}
{ @end $565814 }

{ @routine $565834 TXLODActor_SetDistanceMax }
procedure TXLODActor.SetDistanceMax(Distmax: Single);
begin
  if DistanceMax <> Distmax then
  begin
    FDistanceMax := Distmax;
    FDistanceMax2 := Sqr(Distmax);
  end;
end;
{ @end $565834 }

{ @routine $565864 TXLODActor_SetMeshPoolMinDist }
procedure TXLODActor.SetMeshPoolMinDist(Value: Single);
begin
  if MeshPoolMinDist <> Value then
  begin
    FMeshPoolMinDist := Value;
    FMeshPoolMinDist2 := Sqr(Value);
  end;
end;
{ @end $565864 }

{ @routine $565894 TXLODActor_SetMeshPoolMaxDist }
procedure TXLODActor.SetMeshPoolMaxDist(Value: Single);
begin
  if MeshPoolMaxDist <> Value then
  begin
    FMeshPoolMaxDist := Value;
    FMeshPoolMaxDist2 := Sqr(Value);
  end;
end;
{ @end $565894 }

{ @routine $5658C4 TXLODActor_SetMeshChildPoolMaxDist }
procedure TXLODActor.SetMeshChildPoolMaxDist(Value: Single);
begin
  if MeshChildPoolMaxDist <> Value then
  begin
    FMeshChildPoolMaxDist := Value;
    FMeshChildPoolMaxDist2 := Sqr(Value);
  end;
end;
{ @end $5658C4 }

{ @routine $5658F4 TXLODActor_GetActor }
function TXLODActor.GetActor(Index: Integer): TXLODActorCollection;
begin
  Result := TXLODActorCollection(Actors.List^[Index]);
end;
{ @end $5658F4 }

{ @routine $565904 TXLODActor_GetActorByName }
function TXLODActor.GetActor(const Name: AnsiString): TXLODActorCollection; // @identity GetActorByName
var I: Integer;
begin
  Result := nil;
  for I := 0 to GetActorCount - 1 do
    if SameText(GetActor(I).Name, Name) then
    begin
      Result := GetActor(I);
      Exit;
    end;
end;
{ @end $565904 }

{ @routine $565958 TXLODActor_GetLOD }
function TXLODActor.GetLOD(Actor, LOD: Integer): TXLODActorItem;
begin
  Result := TXLODActorCollection(Actors.List^[Actor]).GetLOD(LOD);
end;
{ @end $565958 }

{ @routine $56596C TXLODActor_DoRender }
procedure TXLODActor.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
end;
{ @end $56596C }

{ @routine $565974 TXLODActor_DoLODRender }
procedure TXLODActor.DoLODRender(var RCI: TRenderContextInfo);
{$IFDEF FPC}
var
  Item: TXLODActorItem;
begin
  if not TXLODActorCollection(Actors.List^[FActorIndex]).Prepared then DoRenderPrepare(RCI);
  if RCI.IgnoreMaterials and (Tag = 300) and (FSqrDistanceToCamera > FTagFloat) then Exit;
  if (FSqrDistanceToCamera < FDistanceMax2) or (RCI.DrawState = dsPrinting) then
  begin
    if RCI.IgnoreMaterials then LowerCurrentLODActor(1);
    Item := FCurrentItem;
    if Item = nil then Item := GetCurrentLODActorItem;
    if Item <> nil then
    begin
      FrameInterpolation := Item.FrameInterpolation;
      if TryFastGpuSkinnedLODRender(Self, Item, RCI) then Exit;
    end;
    DoBaseRender(RCI);
  end;
end;
{$ELSE}
begin
  if not TXLODActorCollection(Actors.List^[ActorIndex]).Prepared then DoRenderPrepare(RCI);
  if RCI.IgnoreMaterials and (Tag = 300) and (SqrDistanceToCamera > FTagFloat) then Exit;
  if (SqrDistanceToCamera < DistanceMax2) or (RCI.DrawState = dsPrinting) then
  begin
    if RCI.IgnoreMaterials then LowerCurrentLODActor(1);
    if GetCurrentLODActorItem <> nil then
      FrameInterpolation := GetCurrentLODActorItem.FrameInterpolation;
    DoBaseRender(RCI);
  end;
end;
{$ENDIF}
{ @end $565974 }

{ @routine $565A0C TXLODActor_DoRenderPrepare }
procedure TXLODActor.DoRenderPrepare(var RCI: TRenderContextInfo);
var
  SavedLOD, Index: Integer;
begin
  if not GetActor(ActorIndex).Prepared and
    (baroCompileFrameOnRequest in RenderOptimizeOptions) and
    (((FActorType = aarMorph) and Assigned(Animations) and (Animations.Count > 0)) or (FActorType <> aarMorph)) then
  begin
    SavedLOD := LODIndex;
    for Index := 0 to GetActor(ActorIndex).GetCountLOD - 1 do
      if GetLOD(ActorIndex, Index).MeshData.MeshObjects.MeshMode = 2 then
        TSkinnedMeshObject(GetLOD(ActorIndex, Index).MeshData.MeshObjects.GetMeshObject(0)).PrepareRender(
          RCI, GetLOD(ActorIndex, Index).TangentSpace, GetLOD(ActorIndex, Index).TangentSpaceReady)
      else if (GetLOD(ActorIndex, Index).MeshData.MeshObjects.MeshMode = 0) and
        ((GetLOD(ActorIndex, Index).FrameInterpolation = afpNone) or (FActorType = aarTransform)) and
        (GetLOD(ActorIndex, Index).DistanceMax <= DistanceMax) then
      begin
        SetLODIndex(Index);
        FrameInterpolation := afpNone;
        ScaleFrames := GetLOD(ActorIndex, Index).ScaleFrames;
        GetHandle(RCI);
      end;
    SetLODIndex(SavedLOD);
  end;
  GetActor(ActorIndex).Prepared := True;
end;
{ @end $565A0C }

{ @routine $565BB0 TXLODActor_DoFullRenderPrepare }
procedure TXLODActor.DoFullRenderPrepare(var RCI: TRenderContextInfo);
var
  Actor, SavedActor, Index: Integer;
  Collection: TXLODActorCollection;
  Imposter: TImposter;
begin
  SavedActor := ActorIndex;
  for Actor := GetActorCount - 1 downto 0 do
  begin
    SetActorIndex(Actor);
    DoRenderPrepare(RCI);
    Collection := GetActor(Actor);
    if Collection.Impostored and Assigned(Collection.ImposterBuilder) then
      for Index := Collection.ImposterBuilder.ImposterRegister.Count - 1 downto 0 do
      begin
        Imposter := TImposter(Collection.ImposterBuilder.ImposterRegister.Get(Index));
        if not Imposter.EqualRenderedLight(RCI, 0.2, 4000) or not Imposter.IsTextureAllocated then
          Imposter.Builder.DoPrepareImposter(RCI, Imposter.ImpostoredObject,
            Imposter.Material, Imposter);
      end;
  end;
  SetActorIndex(SavedActor);
end;
{ @end $565BB0 }

procedure TXLODActor.SetActorListToStrings(Strings: TStrings);
var I: Integer;
begin
  Strings.BeginUpdate;
  Strings.Clear;
  for I := 0 to GetActorCount - 1 do Strings.Add(GetActor(I).Name);
  Strings.EndUpdate;
end;

{ @routine $565C90 TXLODActor_RayCastIntersect }
function TXLODActor.RayCastIntersect(Actor: Integer; const Origin, Direction: TVector; Point, Normal: PVector): Boolean;
begin
  Result := GetActor(Actor).RayCastIntersect(Origin, Direction, Point, Normal);
end;
{ @end $565C90 }

{ @routine $565CC0 TXLODActor_OctreeRayCastIntersectTriInfo }
function TXLODActor.OctreeRayCastIntersectTriInfo(Actor: Integer; const Origin, Direction: TVector;
  Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean;
begin
  if GetActor(Actor).Octree = nil then GetActor(Actor).BuildOctree(3);
  Result := GetActor(Actor).OctreeRayCastIntersectTriInfo(Origin, Direction, Point, Normal, Triangle);
end;
{ @end $565CC0 }

{ @routine $565D14 TXLODActor_OctreeRayCastIntersect }
function TXLODActor.OctreeRayCastIntersect(Actor: Integer; const Origin, Direction: TVector; Point, Normal: PVector): Boolean;
begin
  if GetActor(Actor).Octree = nil then GetActor(Actor).BuildOctree(3);
  Result := GetActor(Actor).OctreeRayCastIntersect(Origin, Direction, Point, Normal);
end;
{ @end $565D14 }

{ @routine $565D64 TXLODActor_OctreeSphereSweepIntersect }
function TXLODActor.OctreeSphereSweepIntersect(Actor: Integer; const Origin, Direction: TVector; Distance, Radius: Single; Point, Normal: PVector): Boolean;
begin
  if GetActor(Actor).Octree = nil then GetActor(Actor).BuildOctree(3);
  Result := GetActor(Actor).OctreeSphereSweepIntersect(Origin, Direction, Distance, Radius, Point, Normal);
end;
{ @end $565D64 }

procedure TXLODActor.DeleteMorphTarget(Frame: Integer);
var I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
    TXLODActorCollection(Actors[I]).DeleteMorphTarget(Frame);
  Animations.DeleteFrame(Frame);
  FRootFrame.Quaternions.Delete(Frame);
  FRootFrame.Rotations.Delete(Frame);
  FRootFrame.Positions.Delete(Frame);
  FRootFrame.FlushLocalMatrixList;
end;

{ @routine $565DBC TXLODActor_RequestImposterFor }
function TXLODActor.RequestImposterFor(Index: Integer; Material: TOSWLibMaterial): TImposter;
var
  Collection: TXLODActorCollection;
begin
  Result := nil;
  if (Index >= 0) and (Index < Actors.Count) then
  begin
    Collection := TXLODActorCollection(Actors.List^[Index]);
    if Collection.Impostored and Assigned(Collection.ImposterBuilder) then
    begin
      Result := Collection.ImposterBuilder.RequestImposterFor(Collection, Material);
      Result.OnRender := ImposterRender;
      Result.OnRadius := ImposterBoundingSphereRadius;
    end;
  end;
end;
{ @end $565DBC }

procedure TXLODActor.UnRequestImposterFor(Index: Integer; Material: TOSWLibMaterial);
var Collection: TXLODActorCollection;
begin
  if (Index >= 0) and (Index < Actors.Count) then
  begin
    Collection := TXLODActorCollection(Actors.List^[Index]);
    if Collection.Impostored and Assigned(Collection.ImposterBuilder) then
      Collection.ImposterBuilder.UnRequestImposterFor(Collection, Material);
  end;
end;

{ @routine $565E18 TXLODActor_UnRequestImposter }
procedure TXLODActor.UnRequestImposter(Imposter: TImposter);
begin
  Imposter.RequestCount := Imposter.RequestCount - 1;
  if Imposter.RequestCount <= 0 then Imposter.Free;
end;
{ @end $565E18 }

{ @routine $565E2C TXLODActor_ImposterBoundingSphereRadius }
function TXLODActor.ImposterBoundingSphereRadius(Imposter: TObject): Single;
var
  Dimensions: TVector;
begin
  Dimensions := TXLODActorCollection(TImposter(Imposter).ImpostoredObject).AxisAlignedDimensionsUnscaled;
  ScaleVector(Dimensions, FScale.FCoords);
  Result := VectorLength(Dimensions);
end;
{ @end $565E2C }

{ @routine $565E68 TXLODActor_ImposterRender }
procedure TXLODActor.ImposterRender(var RCI: TRenderContextInfo; Imposter: TObject);
var
  Collection: TXLODActorCollection;
  Frame: Integer;
  SavedInterpolation: TActorFrameInterpolation;
  SavedScale, SavedActor, SavedLOD, SavedFrame, SavedBlend, SavedBlendStart,
    SavedBlendEnd, SavedStart, SavedEnd: Integer;
  SavedDelta: Single;
  SavedMode: TActorAnimationMode;
  SavedIgnoreMaterials: Boolean;
begin
  Collection := TXLODActorCollection(TImposter(Imposter).ImpostoredObject);
  if TXLODActorItem(Collection.Items.List^[0]).GetFirstMorphableMeshObject.MorphTargets.Count > 1 then
    Frame := Collection.ImposterFrame
  else Frame := 0;

  SavedActor := ActorIndex;
  SavedLOD := LODIndex;
  SavedInterpolation := FrameInterpolation;
  SavedScale := ScaleFrames;
  SavedFrame := CurrentFrame;
  SavedBlend := CurrentFrameBlend;
  SavedBlendStart := StartFrameBlend;
  SavedBlendEnd := EndFrameBlend;
  SavedStart := StartFrame;
  SavedEnd := EndFrame;
  SavedDelta := CurrentFrameDelta;
  SavedMode := AnimationMode;

  SetActorIndex(Collection.Index);
  SetLODIndex(0);
  FrameInterpolation := TXLODActorItem(Collection.Items.Get(0)).FrameInterpolation;
  ScaleFrames := TXLODActorItem(Collection.Items.Get(0)).ScaleFrames;
  FCurrentFrame := Frame;
  CurrentFrameBlend := -1;
  StartFrameBlend := -1;
  EndFrameBlend := -1;
  FStartFrame := Frame;
  FEndFrame := Frame;
  CurrentFrameDelta := 0;
  AnimationMode := aamNone;

  SavedIgnoreMaterials := RCI.IgnoreMaterials;
  RCI.IgnoreMaterials := False;
  glPushMatrix;
  glMultMatrixf(FMatrix);
  if Assigned(TImposter(Imposter).Material) then
  begin
    TImposter(Imposter).Material.Apply(RCI);
    repeat
      DoRenderMesh(RCI);
    until not TImposter(Imposter).Material.UnApply(RCI);
  end
  else DoRenderMesh(RCI);
  glPopMatrix;
  RCI.IgnoreMaterials := SavedIgnoreMaterials;

  SetActorIndex(SavedActor);
  SetLODIndex(SavedLOD);
  FrameInterpolation := SavedInterpolation;
  ScaleFrames := SavedScale;
  FCurrentFrame := SavedFrame;
  CurrentFrameBlend := SavedBlend;
  StartFrameBlend := SavedBlendStart;
  EndFrameBlend := SavedBlendEnd;
  FStartFrame := SavedStart;
  FEndFrame := SavedEnd;
  CurrentFrameDelta := SavedDelta;
  AnimationMode := SavedMode;
end;
{ @end $565E68 }

procedure TXLODActor.BeginPoolRender(var RCI: TRenderContextInfo);
begin
  case NormalsOrientation of
    mnoDefault: ;
    mnoInvert: RCI.States.InvertGLFrontFace;
  else
    debug.Assert(False, '');
  end;
  glBegin(4);
end;

procedure TXLODActor.DoPoolRender(var RCI: TRenderContextInfo; const Matrix: TMatrix);
var
  Meshes: TMeshObjectList;
  Mesh: TMeshObject;
  Group: TFaceGroup;
  I, Vertex: Integer;
  Frame, Following, NextBlend, BlendFirst, BlendLast, BlendFrame: Integer;
  Weight: Single;
  Positions, Normals, UV: PAffineVectorArray;
  Indices: PListIntegers;
  Colors: PVectorArray;
  HasNormals: Boolean;
  First, Last: Integer;
  FirstMatrix, SecondMatrix: PMatrix;
  TransformedNormal, TransformedPosition: TAffineVector;
  NormalMatrix, PositionMatrix, FrameMatrix, A, B: TMatrix;
begin
  Meshes := GetMeshObjects;
  Frame := CurrentFrame div ScaleFrames;
  if FActorType <> aarNone then
  begin
    First := (StartFrame + (ScaleFrames - 1)) div ScaleFrames;
    Last := (EndFrame - (ScaleFrames - 1)) div ScaleFrames;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
  end;
  if Meshes.MeshMode = 2 then
  begin
    case GetCurrentLODActorItem.FrameInterpolation of
      afpSkin:
        if CurrentFrameBlend > -1 then
        begin
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListBlendExt(BlendFrame, Frame, Weight, Matrix, RCI);
        end
        else
          TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListFrame(Frame, Matrix, RCI);
      afpLSkin:
        begin
          Following := NextFrameIndex div ScaleFrames;
          if Following > Last then Following := Last
          else if Following < First then Following := First;
          if CurrentFrameBlend > -1 then
          begin
            BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
            BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
            BlendFrame := CurrentFrameBlend div ScaleFrames;
            if BlendFrame > BlendLast then BlendFrame := BlendLast
            else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
            NextBlend := NextFrameBlendIndex div ScaleFrames;
            if NextBlend > BlendLast then NextBlend := BlendLast
            else if NextBlend < BlendFirst then NextBlend := BlendFirst;
            if BlendLast <> BlendFirst then
              Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
            else
              Weight := 0;
            if Frame = Following then
              TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListBlendExt(BlendFrame, Frame, Weight, Matrix, RCI)
            else
              TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListLerpBlendExt(BlendFrame, NextBlend, Frame, Following, CurrentFrameDelta, Weight, Matrix, RCI);
          end
          else if Frame = Following then
            TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListFrame(Frame, Matrix, RCI)
          else
            TSkinnedMeshObject(Meshes.List^[0]).PoolBuildListLerpFrame(Frame, Following, CurrentFrameDelta, Matrix, RCI);
        end;
    end;
    vMeshesTriangleCount := vMeshesTriangleCount + TFaceGroup(TMeshObject(Meshes.List^[0]).FaceGroups.List^[0]).TriangleCount;
  end
  else
  begin
    NormalMatrix := Matrix;
    NormalMatrix[3] := WHmgVector;
    if FActorType = aarTransform then
    begin
      if (GetCurrentLODActorItem.FrameInterpolation = afpNone) or (AnimationMode = aamNone) then
      begin
        if CurrentFrameBlend > -1 then
        begin
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          FirstMatrix := @FRootFrame.LocalMatrixList^[Frame];
          SecondMatrix := @FRootFrame.LocalMatrixList^[BlendFrame];
          MatrixLerp(FirstMatrix^, SecondMatrix^, Weight, FrameMatrix);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          vTransformMeshesBlendCount := vTransformMeshesBlendCount + 1;
        end
        else
        begin
          NormalMatrix := MatrixMultiply(FRootFrame.LocalMatrixList^[Frame], NormalMatrix);
          PositionMatrix := MatrixMultiply(FRootFrame.LocalMatrixList^[Frame], Matrix);
        end;
      end
      else
      begin
        Following := NextFrameIndex div ScaleFrames;
        if Following > Last then Following := Last
        else if Following < First then Following := First;
        if CurrentFrameBlend > -1 then
        begin
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          NextBlend := NextFrameBlendIndex div ScaleFrames;
          if NextBlend > BlendLast then NextBlend := BlendLast
          else if NextBlend < BlendFirst then NextBlend := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          A := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          B := GetTransformationFrameListMatrix(BlendFrame, NextBlend, CurrentFrameDelta);
          MatrixLerp(A, B, Weight, FrameMatrix);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          vTransformMeshesLerpBlendCount := vTransformMeshesLerpBlendCount + 1;
        end
        else
        begin
          FrameMatrix := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
        end;
      end;
    end
    else PositionMatrix := Matrix;
    Mesh := TMeshObject(Meshes.List^[0]);
    Colors := Mesh.Colors.Data;
    if ((Frame = 0) and (TMorphableMeshObject(Mesh).MorphTargets.Count <= 1)) or
      (TMorphableMeshObject(Mesh).MorphTargets.Count <= Frame) then
    begin
      Positions := Mesh.Vertices.Data;
      Normals := Mesh.Normals.Data;
      HasNormals := Mesh.Vertices.Count = Mesh.Normals.Count;
    end
    else
    begin
      Positions := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Vertices.Data;
      Normals := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Normals.Data;
      HasNormals := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Vertices.Count = TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Normals.Count;
    end;
    Group := Mesh.FaceGroups.GetFaceGroup(0);
    UV := TFGIndexTexCoordList(Group).TexCoords.Data;
    Indices := TFGVertexIndexList(Group).VertexIndices.Data;
    if not RCI.IgnoreMaterials then
    begin
      if HasNormals then
      begin
        for I := 0 to TFGVertexIndexList(Group).VertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@UV^[I]);
          Vertex := Indices^[I];
          NormTransform(TransformedNormal, Normals^[Vertex], NormalMatrix);
          VectorTransform(TransformedPosition, Positions^[Vertex], PositionMatrix);
          if GotColors then glColor4fv(@Colors^[Vertex]);
          glNormal3fv(@TransformedNormal);
          glVertex3fv(@TransformedPosition);
        end;
      end
      else
        for I := 0 to TFGVertexIndexList(Group).VertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@UV^[I]);
          if GotColors then glColor4fv(@Colors^[Indices^[I]]);
          VectorTransform(TransformedPosition, Positions^[Indices^[I]], PositionMatrix);
          glVertex3fv(@TransformedPosition);
        end;
    end
    else
      for I := 0 to TFGVertexIndexList(Group).VertexIndices.Count - 1 do
      begin
        VectorTransform(TransformedPosition, Positions^[Indices^[I]], PositionMatrix);
        xglTexCoord2fv(@UV^[I]);
        glVertex3fv(@TransformedPosition);
      end;
    vMeshesTriangleCount := vMeshesTriangleCount + Group.TriangleCount;
  end;
end;

procedure TXLODActor.EndPoolRender(var RCI: TRenderContextInfo);
begin
  glEnd;
  if NormalsOrientation <> mnoDefault then RCI.States.InvertGLFrontFace;
end;

{ @routine $566078 TXLODActor_BeginPoolRenderDrawArrays }
procedure TXLODActor.BeginPoolRenderDrawArrays(var RCI: TRenderContextInfo; Instances: Integer);
var
  Count: Integer;
  {$IFDEF FPC}
  TriVerts: Integer;
  EstCount, MaxBatchVerts: Int64;
  {$ENDIF}
begin
  SqrDistanceToCamera := MeshPoolMinDist2;
  SetLODIndex(GetActor(ActorIndex).GetLODIndexMeshPoolByDistance(MeshPoolMinDist2));
  PooledMeshData := GetMeshObjectsData;
  PooledMeshData.PooledVertexCount := 0;
  if not Assigned(PooledMeshData.PooledPositions) then
    PooledMeshData.PooledPositions := TAffineVectorList.Create;
  if not Assigned(PooledMeshData.PooledNormals) then
    PooledMeshData.PooledNormals := TAffineVectorList.Create;
  if not Assigned(PooledMeshData.PooledTexCoords) then
    PooledMeshData.PooledTexCoords := TAffineVectorList.Create;
  if GotColors and not Assigned(PooledMeshData.PooledColors) then
    PooledMeshData.PooledColors := TVectorList.Create;

  {$IFDEF FPC}
  TriVerts := PooledMeshData.MeshObjects.TriangleCount * 3;
  EstCount := Int64(Instances) * Int64(TriVerts);
  MaxBatchVerts := Int64(cPoolBatchFlushVertices) + Int64(TriVerts);
  if EstCount > MaxBatchVerts then
    Count := Integer(MaxBatchVerts)
  else if EstCount < 0 then
    Count := 0
  else
    Count := Integer(EstCount);
  {$ELSE}
  Count := Instances * (PooledMeshData.MeshObjects.TriangleCount * 3);
  {$ENDIF}
  if Count > PooledMeshData.PooledPositions.Count then PooledMeshData.PooledPositions.SetCount(Count);
  if Count > PooledMeshData.PooledNormals.Count then PooledMeshData.PooledNormals.SetCount(Count);
  if Count > PooledMeshData.PooledTexCoords.Count then PooledMeshData.PooledTexCoords.SetCount(Count);
  if GotColors then
  begin
    if PooledMeshData.PooledColors.Count <> PooledMeshData.PooledPositions.Count then
      PooledMeshData.PooledColors.SetCount(PooledMeshData.PooledPositions.Count);
  end
  else if Assigned(PooledMeshData.PooledColors) and (PooledMeshData.PooledColors.Count <> 0) then
    PooledMeshData.PooledColors.SetCount(0);
end;
{ @end $566078 }

{ @routine $5661A0 TXLODActor_DoPoolRenderDrawArrays }
procedure TXLODActor.DoPoolRenderDrawArrays(var RCI: TRenderContextInfo; const Matrix: TMatrix);
var
  Meshes: TMeshObjectList;
  Mesh: TMeshObject;
  Group: TFaceGroup;
  { This path always selects mesh and face group zero. The two unused ordinal
    slots before Vertex are consistent with those traversal indices. }
  MeshIndex, GroupIndex, I, Vertex, IdxCount, Required, NewCapacity, OutIdx: Integer;
  Frame, Following, NextBlend, BlendFirst, BlendLast, BlendFrame: Integer;
  Weight: Single;
  Positions, Normals, UV, DstPos, DstNorm, DstUV: PAffineVectorArray;
  Indices: PListIntegers;
  Colors, DstCol: PVectorArray;
  HasNormals: Boolean;
  First, Last: Integer;
  FirstMatrix, SecondMatrix: PMatrix;
  { The immediate-mode version transforms normals and positions into these locals. }
  TransformedNormal, TransformedPosition: TAffineVector;
  NormalMatrix, PositionMatrix, FrameMatrix, A, B: TMatrix;
  {$IFDEF FPC}
  CurItem: TXLODActorItem;
  MorphTarget: TMeshMorphTarget;
  PPosMat, PNormMat: PMatrix;
  ScratchPos, ScratchNorm: PAffineVectorArray;
  VertCount, ScaleF: Integer;
  vx, vy, vz, nx, ny, nz: Single;
  m00, m01, m02, m10, m11, m12, m20, m21, m22, m30, m31, m32: Single;
  n00, n01, n02, n10, n11, n12, n20, n21, n22: Single;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if PooledMeshData.PooledVertexCount >= cPoolBatchFlushVertices then
  {$ELSE}
  if PooledMeshData.PooledVertexCount >= 65000 then
  {$ENDIF}
  begin
    EndPoolRenderDrawArrays(RCI);
    PooledMeshData.PooledVertexCount := 0;
  end;
  {$IFDEF FPC}
  CurItem := FCurrentItem;
  if CurItem = nil then CurItem := GetCurrentLODActorItem;
  if CurItem <> nil then Meshes := CurItem.MeshData.MeshObjects else Meshes := inherited GetMeshObjects;
  ScaleF := ScaleFrames;
  if ScaleF = 1 then
  begin
    Frame := CurrentFrame;
    if FActorType <> aarNone then
    begin
      First := StartFrame;
      Last := EndFrame;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end
  else
  begin
    Frame := CurrentFrame div ScaleF;
    if FActorType <> aarNone then
    begin
      First := (StartFrame + (ScaleF - 1)) div ScaleF;
      Last := (EndFrame - (ScaleF - 1)) div ScaleF;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end;
  {$ELSE}
  Meshes := GetMeshObjects;
  Frame := CurrentFrame div ScaleFrames;
  if FActorType <> aarNone then
  begin
    First := (StartFrame + (ScaleFrames - 1)) div ScaleFrames;
    Last := (EndFrame - (ScaleFrames - 1)) div ScaleFrames;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
  end;
  {$ENDIF}
  if Meshes.MeshMode = 2 then
  begin
    Mesh := TMeshObject(Meshes.List^[0]);
    {$IFDEF FPC}
    Group := TFaceGroup(Mesh.FaceGroups.List^[0]);
    {$ELSE}
    Group := Mesh.FaceGroups.GetFaceGroup(0);
    {$ENDIF}
    IdxCount := TFGVertexIndexList(Group).VertexIndices.Count;
    Required := IdxCount + PooledMeshData.PooledVertexCount;
    if Required > PooledMeshData.PooledPositions.Count then
    begin
      NewCapacity := Required + IdxCount * 100;
      PooledMeshData.PooledPositions.SetCount(NewCapacity);
      PooledMeshData.PooledNormals.SetCount(NewCapacity);
      PooledMeshData.PooledTexCoords.SetCount(NewCapacity);
    end;
    if GotColors then
    begin
      if not Assigned(PooledMeshData.PooledColors) then
        PooledMeshData.PooledColors := TVectorList.Create;
      if PooledMeshData.PooledColors.Count < PooledMeshData.PooledPositions.Count then
        PooledMeshData.PooledColors.SetCount(PooledMeshData.PooledPositions.Count);
    end;
    {$IFDEF FPC}
    case CurItem.FrameInterpolation of
    {$ELSE}
    case GetCurrentLODActorItem.FrameInterpolation of
    {$ENDIF}
      afpSkin:
        if CurrentFrameBlend > -1 then
        begin
          {$IFDEF FPC}
          if ScaleF = 1 then
          begin
            BlendFirst := StartFrameBlend;
            BlendLast := EndFrameBlend;
            BlendFrame := CurrentFrameBlend;
          end
          else
          begin
            BlendFirst := (StartFrameBlend + (ScaleF - 1)) div ScaleF;
            BlendLast := (EndFrameBlend - (ScaleF - 1)) div ScaleF;
            BlendFrame := CurrentFrameBlend div ScaleF;
          end;
          {$ELSE}
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          {$ENDIF}
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          {$IFDEF FPC}
          if not FastPoolSkinnedLerpFrameToDrawArrays(TSkinnedMeshObject(Mesh), Frame, BlendFrame, Weight, Matrix,
            PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
            PooledMeshData.PooledVertexCount, RCI.IgnoreMaterials, True) then
          {$ENDIF}
          TSkinnedMeshObject(Mesh).PoolBuildListBlendToDAExt(BlendFrame, Frame, Weight, Matrix,
            PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
            PooledMeshData.PooledVertexCount, RCI);
        end
        else
        begin
          {$IFDEF FPC}
          if not FastPoolSkinnedFrameToDrawArrays(TSkinnedMeshObject(Mesh), Frame, Matrix,
            PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
            PooledMeshData.PooledVertexCount, RCI.IgnoreMaterials) then
          {$ENDIF}
          TSkinnedMeshObject(Mesh).PoolBuildListFrameToDrawArrays(Frame, Matrix,
            PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
            PooledMeshData.PooledVertexCount, RCI);
        end;
      afpLSkin:
        begin
          {$IFDEF FPC}
          if ScaleF = 1 then Following := NextFrameIndex else Following := NextFrameIndex div ScaleF;
          {$ELSE}
          Following := NextFrameIndex div ScaleFrames;
          {$ENDIF}
          if Following > Last then Following := Last
          else if Following < First then Following := First;
          if CurrentFrameBlend > -1 then
          begin
            {$IFDEF FPC}
            if ScaleF = 1 then
            begin
              BlendFirst := StartFrameBlend;
              BlendLast := EndFrameBlend;
              BlendFrame := CurrentFrameBlend;
              NextBlend := NextFrameBlendIndex;
            end
            else
            begin
              BlendFirst := (StartFrameBlend + (ScaleF - 1)) div ScaleF;
              BlendLast := (EndFrameBlend - (ScaleF - 1)) div ScaleF;
              BlendFrame := CurrentFrameBlend div ScaleF;
              NextBlend := NextFrameBlendIndex div ScaleF;
            end;
            {$ELSE}
            BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
            BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
            BlendFrame := CurrentFrameBlend div ScaleFrames;
            NextBlend := NextFrameBlendIndex div ScaleFrames;
            {$ENDIF}
            if BlendFrame > BlendLast then BlendFrame := BlendLast
            else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
            if NextBlend > BlendLast then NextBlend := BlendLast
            else if NextBlend < BlendFirst then NextBlend := BlendFirst;
            if BlendLast <> BlendFirst then
              Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
            else
              Weight := 0;
            if Frame = Following then
            begin
              {$IFDEF FPC}
              if not FastPoolSkinnedLerpFrameToDrawArrays(TSkinnedMeshObject(Mesh), Frame, BlendFrame, Weight, Matrix,
                PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
                PooledMeshData.PooledVertexCount, RCI.IgnoreMaterials, True) then
              {$ENDIF}
              TSkinnedMeshObject(Mesh).PoolBuildListBlendToDAExt(BlendFrame, Frame, Weight, Matrix,
                PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
                PooledMeshData.PooledVertexCount, RCI);
            end
            else
              TSkinnedMeshObject(Mesh).PoolBuildListLerpBlendToDAExt(BlendFrame, NextBlend, Frame, Following, CurrentFrameDelta, Weight, Matrix,
                PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
                PooledMeshData.PooledVertexCount, RCI);
          end
          else if Frame = Following then
          begin
            {$IFDEF FPC}
            if not FastPoolSkinnedFrameToDrawArrays(TSkinnedMeshObject(Mesh), Frame, Matrix,
              PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
              PooledMeshData.PooledVertexCount, RCI.IgnoreMaterials) then
            {$ENDIF}
            TSkinnedMeshObject(Mesh).PoolBuildListFrameToDrawArrays(Frame, Matrix,
              PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
              PooledMeshData.PooledVertexCount, RCI);
          end
          else
          begin
            {$IFDEF FPC}
            if not FastPoolSkinnedLerpFrameToDrawArrays(TSkinnedMeshObject(Mesh), Frame, Following, CurrentFrameDelta, Matrix,
              PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
              PooledMeshData.PooledVertexCount, RCI.IgnoreMaterials) then
            {$ENDIF}
            TSkinnedMeshObject(Mesh).PoolBuildListLerpFrameToDrawArrays(Frame, Following, CurrentFrameDelta, Matrix,
              PooledMeshData.PooledPositions.Data, PooledMeshData.PooledNormals.Data, PooledMeshData.PooledTexCoords.Data,
              PooledMeshData.PooledVertexCount, RCI);
          end;
        end;
    end;
    vMeshesTriangleCount := vMeshesTriangleCount + Group.TriangleCount;
  end
  else
  begin
    {$IFDEF FPC}
    if FActorType = aarTransform then
    begin
      if (CurItem.FrameInterpolation = afpNone) or (AnimationMode = aamNone) then
      begin
        if CurrentFrameBlend > -1 then
        begin
          if ScaleF = 1 then
          begin
            BlendFirst := StartFrameBlend;
            BlendLast := EndFrameBlend;
            BlendFrame := CurrentFrameBlend;
          end
          else
          begin
            BlendFirst := (StartFrameBlend + (ScaleF - 1)) div ScaleF;
            BlendLast := (EndFrameBlend - (ScaleF - 1)) div ScaleF;
            BlendFrame := CurrentFrameBlend div ScaleF;
          end;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          FirstMatrix := @FRootFrame.LocalMatrixList^[Frame];
          SecondMatrix := @FRootFrame.LocalMatrixList^[BlendFrame];
          MatrixLerp(FirstMatrix^, SecondMatrix^, Weight, FrameMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          if (not RCI.IgnoreMaterials) and ((FrameMatrix[0, 3] <> 0) or (FrameMatrix[1, 3] <> 0) or (FrameMatrix[2, 3] <> 0)) then
          begin
            NormalMatrix := Matrix;
            NormalMatrix[3] := WHmgVector;
            NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
            PNormMat := @NormalMatrix;
          end
          else
            PNormMat := @PositionMatrix;
          PPosMat := @PositionMatrix;
          vTransformMeshesBlendCount := vTransformMeshesBlendCount + 1;
        end
        else
        begin
          FirstMatrix := @FRootFrame.LocalMatrixList^[Frame];
          PositionMatrix := MatrixMultiply(FirstMatrix^, Matrix);
          if (not RCI.IgnoreMaterials) and ((FirstMatrix^[0, 3] <> 0) or (FirstMatrix^[1, 3] <> 0) or (FirstMatrix^[2, 3] <> 0)) then
          begin
            NormalMatrix := Matrix;
            NormalMatrix[3] := WHmgVector;
            NormalMatrix := MatrixMultiply(FirstMatrix^, NormalMatrix);
            PNormMat := @NormalMatrix;
          end
          else
            PNormMat := @PositionMatrix;
          PPosMat := @PositionMatrix;
        end;
      end
      else
      begin
        if ScaleF = 1 then Following := NextFrameIndex else Following := NextFrameIndex div ScaleF;
        if Following > Last then Following := Last
        else if Following < First then Following := First;
        if CurrentFrameBlend > -1 then
        begin
          if ScaleF = 1 then
          begin
            BlendFirst := StartFrameBlend;
            BlendLast := EndFrameBlend;
            BlendFrame := CurrentFrameBlend;
            NextBlend := NextFrameBlendIndex;
          end
          else
          begin
            BlendFirst := (StartFrameBlend + (ScaleF - 1)) div ScaleF;
            BlendLast := (EndFrameBlend - (ScaleF - 1)) div ScaleF;
            BlendFrame := CurrentFrameBlend div ScaleF;
            NextBlend := NextFrameBlendIndex div ScaleF;
          end;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if NextBlend > BlendLast then NextBlend := BlendLast
          else if NextBlend < BlendFirst then NextBlend := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          A := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          B := GetTransformationFrameListMatrix(BlendFrame, NextBlend, CurrentFrameDelta);
          MatrixLerp(A, B, Weight, FrameMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          if (not RCI.IgnoreMaterials) and ((FrameMatrix[0, 3] <> 0) or (FrameMatrix[1, 3] <> 0) or (FrameMatrix[2, 3] <> 0)) then
          begin
            NormalMatrix := Matrix;
            NormalMatrix[3] := WHmgVector;
            NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
            PNormMat := @NormalMatrix;
          end
          else
            PNormMat := @PositionMatrix;
          PPosMat := @PositionMatrix;
          vTransformMeshesLerpBlendCount := vTransformMeshesLerpBlendCount + 1;
        end
        else
        begin
          FrameMatrix := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          if (not RCI.IgnoreMaterials) and ((FrameMatrix[0, 3] <> 0) or (FrameMatrix[1, 3] <> 0) or (FrameMatrix[2, 3] <> 0)) then
          begin
            NormalMatrix := Matrix;
            NormalMatrix[3] := WHmgVector;
            NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
            PNormMat := @NormalMatrix;
          end
          else
            PNormMat := @PositionMatrix;
          PPosMat := @PositionMatrix;
        end;
      end;
    end
    else
    begin
      PPosMat := @Matrix;
      PNormMat := @Matrix;
    end;
    Mesh := TMeshObject(Meshes.List^[0]);
    Colors := Mesh.Colors.Data;
    if ((Frame = 0) and (TMorphableMeshObject(Mesh).MorphTargets.Count <= 1)) or
      (TMorphableMeshObject(Mesh).MorphTargets.Count <= Frame) then
    begin
      Positions := Mesh.Vertices.Data;
      Normals := Mesh.Normals.Data;
      VertCount := Mesh.Vertices.Count;
      HasNormals := VertCount = Mesh.Normals.Count;
    end
    else
    begin
      MorphTarget := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame);
      Positions := MorphTarget.Vertices.Data;
      Normals := MorphTarget.Normals.Data;
      VertCount := MorphTarget.Vertices.Count;
      HasNormals := VertCount = MorphTarget.Normals.Count;
    end;
    Group := TFaceGroup(Mesh.FaceGroups.List^[0]);
    UV := TFGIndexTexCoordList(Group).TexCoords.Data;
    Indices := TFGVertexIndexList(Group).VertexIndices.Data;
    IdxCount := TFGVertexIndexList(Group).VertexIndices.Count;
    Required := IdxCount + PooledMeshData.PooledVertexCount;
    if Required > PooledMeshData.PooledPositions.Count then
    begin
      NewCapacity := Required + IdxCount * 100;
      PooledMeshData.PooledPositions.SetCount(NewCapacity);
      PooledMeshData.PooledNormals.SetCount(NewCapacity);
      PooledMeshData.PooledTexCoords.SetCount(NewCapacity);
    end;
    if GotColors then
    begin
      if not Assigned(PooledMeshData.PooledColors) then
        PooledMeshData.PooledColors := TVectorList.Create;
      if PooledMeshData.PooledColors.Count < PooledMeshData.PooledPositions.Count then
        PooledMeshData.PooledColors.SetCount(PooledMeshData.PooledPositions.Count);
    end;
    DstPos := PooledMeshData.PooledPositions.Data;
    DstNorm := PooledMeshData.PooledNormals.Data;
    DstUV := PooledMeshData.PooledTexCoords.Data;
    if GotColors and Assigned(PooledMeshData.PooledColors) and (Colors <> nil) then
      DstCol := PooledMeshData.PooledColors.Data
    else
      DstCol := nil;
    OutIdx := PooledMeshData.PooledVertexCount;
    if IdxCount > 0 then
    begin
      if UV <> nil then
        System.Move(UV^[0], DstUV^[OutIdx], IdxCount * SizeOf(TAffineVector));
      m00 := PPosMat^[0, 0]; m01 := PPosMat^[0, 1]; m02 := PPosMat^[0, 2];
      m10 := PPosMat^[1, 0]; m11 := PPosMat^[1, 1]; m12 := PPosMat^[1, 2];
      m20 := PPosMat^[2, 0]; m21 := PPosMat^[2, 1]; m22 := PPosMat^[2, 2];
      m30 := PPosMat^[3, 0]; m31 := PPosMat^[3, 1]; m32 := PPosMat^[3, 2];
      if not RCI.IgnoreMaterials then
      begin
        if HasNormals then
        begin
          n00 := PNormMat^[0, 0]; n01 := PNormMat^[0, 1]; n02 := PNormMat^[0, 2];
          n10 := PNormMat^[1, 0]; n11 := PNormMat^[1, 1]; n12 := PNormMat^[1, 2];
          n20 := PNormMat^[2, 0]; n21 := PNormMat^[2, 1]; n22 := PNormMat^[2, 2];
          if (VertCount > 0) and (VertCount * 3 < IdxCount * 2) then
          begin
            if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
            if Length(gPoolScratchNorm) < VertCount then SetLength(gPoolScratchNorm, VertCount);
            ScratchPos := @gPoolScratchPos[0];
            ScratchNorm := @gPoolScratchNorm[0];
            for I := 0 to VertCount - 1 do
            begin
              vx := Positions^[I][0]; vy := Positions^[I][1]; vz := Positions^[I][2];
              ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
              ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
              ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
              nx := Normals^[I][0]; ny := Normals^[I][1]; nz := Normals^[I][2];
              ScratchNorm^[I][0] := nx * n00 + ny * n10 + nz * n20;
              ScratchNorm^[I][1] := nx * n01 + ny * n11 + nz * n21;
              ScratchNorm^[I][2] := nx * n02 + ny * n12 + nz * n22;
            end;
            if DstCol <> nil then
              for I := 0 to IdxCount - 1 do
              begin
                Vertex := Indices^[I];
                DstPos^[OutIdx] := ScratchPos^[Vertex];
                DstNorm^[OutIdx] := ScratchNorm^[Vertex];
                DstCol^[OutIdx] := Colors^[Vertex];
                Inc(OutIdx);
              end
            else
              for I := 0 to IdxCount - 1 do
              begin
                Vertex := Indices^[I];
                DstPos^[OutIdx] := ScratchPos^[Vertex];
                DstNorm^[OutIdx] := ScratchNorm^[Vertex];
                Inc(OutIdx);
              end;
          end
          else
          begin
            if DstCol <> nil then
              for I := 0 to IdxCount - 1 do
              begin
                Vertex := Indices^[I];
                vx := Positions^[Vertex][0]; vy := Positions^[Vertex][1]; vz := Positions^[Vertex][2];
                DstPos^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
                DstPos^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
                DstPos^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
                nx := Normals^[Vertex][0]; ny := Normals^[Vertex][1]; nz := Normals^[Vertex][2];
                DstNorm^[OutIdx][0] := nx * n00 + ny * n10 + nz * n20;
                DstNorm^[OutIdx][1] := nx * n01 + ny * n11 + nz * n21;
                DstNorm^[OutIdx][2] := nx * n02 + ny * n12 + nz * n22;
                DstCol^[OutIdx] := Colors^[Vertex];
                Inc(OutIdx);
              end
            else
              for I := 0 to IdxCount - 1 do
              begin
                Vertex := Indices^[I];
                vx := Positions^[Vertex][0]; vy := Positions^[Vertex][1]; vz := Positions^[Vertex][2];
                DstPos^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
                DstPos^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
                DstPos^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
                nx := Normals^[Vertex][0]; ny := Normals^[Vertex][1]; nz := Normals^[Vertex][2];
                DstNorm^[OutIdx][0] := nx * n00 + ny * n10 + nz * n20;
                DstNorm^[OutIdx][1] := nx * n01 + ny * n11 + nz * n21;
                DstNorm^[OutIdx][2] := nx * n02 + ny * n12 + nz * n22;
                Inc(OutIdx);
              end;
          end;
        end
        else
        begin
          if (VertCount > 0) and (VertCount * 3 < IdxCount * 2) then
          begin
            if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
            ScratchPos := @gPoolScratchPos[0];
            for I := 0 to VertCount - 1 do
            begin
              vx := Positions^[I][0]; vy := Positions^[I][1]; vz := Positions^[I][2];
              ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
              ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
              ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
            end;
            if DstCol <> nil then
              for I := 0 to IdxCount - 1 do
              begin
                Vertex := Indices^[I];
                DstPos^[OutIdx] := ScratchPos^[Vertex];
                DstCol^[OutIdx] := Colors^[Vertex];
                Inc(OutIdx);
              end
            else
              for I := 0 to IdxCount - 1 do
              begin
                DstPos^[OutIdx] := ScratchPos^[Indices^[I]];
                Inc(OutIdx);
              end;
          end
          else if DstCol <> nil then
            for I := 0 to IdxCount - 1 do
            begin
              Vertex := Indices^[I];
              vx := Positions^[Vertex][0]; vy := Positions^[Vertex][1]; vz := Positions^[Vertex][2];
              DstPos^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
              DstPos^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
              DstPos^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
              DstCol^[OutIdx] := Colors^[Vertex];
              Inc(OutIdx);
            end
          else
            for I := 0 to IdxCount - 1 do
            begin
              Vertex := Indices^[I];
              vx := Positions^[Vertex][0]; vy := Positions^[Vertex][1]; vz := Positions^[Vertex][2];
              DstPos^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
              DstPos^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
              DstPos^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
              Inc(OutIdx);
            end;
        end;
      end
      else
      begin
        if (VertCount > 0) and (VertCount * 3 < IdxCount * 2) then
        begin
          if Length(gPoolScratchPos) < VertCount then SetLength(gPoolScratchPos, VertCount);
          ScratchPos := @gPoolScratchPos[0];
          for I := 0 to VertCount - 1 do
          begin
            vx := Positions^[I][0]; vy := Positions^[I][1]; vz := Positions^[I][2];
            ScratchPos^[I][0] := vx * m00 + vy * m10 + vz * m20 + m30;
            ScratchPos^[I][1] := vx * m01 + vy * m11 + vz * m21 + m31;
            ScratchPos^[I][2] := vx * m02 + vy * m12 + vz * m22 + m32;
          end;
          for I := 0 to IdxCount - 1 do
          begin
            DstPos^[OutIdx] := ScratchPos^[Indices^[I]];
            Inc(OutIdx);
          end;
        end
        else
          for I := 0 to IdxCount - 1 do
          begin
            Vertex := Indices^[I];
            vx := Positions^[Vertex][0]; vy := Positions^[Vertex][1]; vz := Positions^[Vertex][2];
            DstPos^[OutIdx][0] := vx * m00 + vy * m10 + vz * m20 + m30;
            DstPos^[OutIdx][1] := vx * m01 + vy * m11 + vz * m21 + m31;
            DstPos^[OutIdx][2] := vx * m02 + vy * m12 + vz * m22 + m32;
            Inc(OutIdx);
          end;
      end;
    end;
    {$ELSE}
    NormalMatrix := Matrix;
    NormalMatrix[3] := WHmgVector;
    if FActorType = aarTransform then
    begin
      if (GetCurrentLODActorItem.FrameInterpolation = afpNone) or (AnimationMode = aamNone) then
      begin
        if CurrentFrameBlend > -1 then
        begin
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          FirstMatrix := @FRootFrame.LocalMatrixList^[Frame];
          SecondMatrix := @FRootFrame.LocalMatrixList^[BlendFrame];
          MatrixLerp(FirstMatrix^, SecondMatrix^, Weight, FrameMatrix);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          vTransformMeshesBlendCount := vTransformMeshesBlendCount + 1;
        end
        else
        begin
          NormalMatrix := MatrixMultiply(FRootFrame.LocalMatrixList^[Frame], NormalMatrix);
          PositionMatrix := MatrixMultiply(FRootFrame.LocalMatrixList^[Frame], Matrix);
        end;
      end
      else
      begin
        Following := NextFrameIndex div ScaleFrames;
        if Following > Last then Following := Last
        else if Following < First then Following := First;
        if CurrentFrameBlend > -1 then
        begin
          BlendFirst := (StartFrameBlend + (ScaleFrames - 1)) div ScaleFrames;
          BlendLast := (EndFrameBlend - (ScaleFrames - 1)) div ScaleFrames;
          BlendFrame := CurrentFrameBlend div ScaleFrames;
          if BlendFrame > BlendLast then BlendFrame := BlendLast
          else if BlendFrame < BlendFirst then BlendFrame := BlendFirst;
          NextBlend := NextFrameBlendIndex div ScaleFrames;
          if NextBlend > BlendLast then NextBlend := BlendLast
          else if NextBlend < BlendFirst then NextBlend := BlendFirst;
          if BlendLast <> BlendFirst then
            Weight := ClampValue((BlendLast - (BlendFrame + CurrentFrameDelta)) / (BlendLast - BlendFirst), 0, 1)
          else
            Weight := 0;
          A := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          B := GetTransformationFrameListMatrix(BlendFrame, NextBlend, CurrentFrameDelta);
          MatrixLerp(A, B, Weight, FrameMatrix);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
          vTransformMeshesLerpBlendCount := vTransformMeshesLerpBlendCount + 1;
        end
        else
        begin
          FrameMatrix := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
          NormalMatrix := MatrixMultiply(FrameMatrix, NormalMatrix);
          PositionMatrix := MatrixMultiply(FrameMatrix, Matrix);
        end;
      end;
    end
    else PositionMatrix := Matrix;
    Mesh := TMeshObject(Meshes.List^[0]);
    Colors := Mesh.Colors.Data;
    if ((Frame = 0) and (TMorphableMeshObject(Mesh).MorphTargets.Count <= 1)) or
      (TMorphableMeshObject(Mesh).MorphTargets.Count <= Frame) then
    begin
      Positions := Mesh.Vertices.Data;
      Normals := Mesh.Normals.Data;
      HasNormals := Mesh.Vertices.Count = Mesh.Normals.Count;
    end
    else
    begin
      Positions := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Vertices.Data;
      Normals := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Normals.Data;
      HasNormals := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Vertices.Count = TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(Frame).Normals.Count;
    end;
    Group := Mesh.FaceGroups.GetFaceGroup(0);
    UV := TFGIndexTexCoordList(Group).TexCoords.Data;
    Indices := TFGVertexIndexList(Group).VertexIndices.Data;
    IdxCount := TFGVertexIndexList(Group).VertexIndices.Count;
    Required := IdxCount + PooledMeshData.PooledVertexCount;
    if Required > PooledMeshData.PooledPositions.Count then
    begin
      NewCapacity := Required + IdxCount * 100;
      PooledMeshData.PooledPositions.SetCount(NewCapacity);
      PooledMeshData.PooledNormals.SetCount(NewCapacity);
      PooledMeshData.PooledTexCoords.SetCount(NewCapacity);
    end;
    if GotColors then
    begin
      if not Assigned(PooledMeshData.PooledColors) then
        PooledMeshData.PooledColors := TVectorList.Create;
      if PooledMeshData.PooledColors.Count < PooledMeshData.PooledPositions.Count then
        PooledMeshData.PooledColors.SetCount(PooledMeshData.PooledPositions.Count);
    end;
    DstPos := PooledMeshData.PooledPositions.Data;
    DstNorm := PooledMeshData.PooledNormals.Data;
    DstUV := PooledMeshData.PooledTexCoords.Data;
    if GotColors and Assigned(PooledMeshData.PooledColors) and (Colors <> nil) then
      DstCol := PooledMeshData.PooledColors.Data
    else
      DstCol := nil;
    OutIdx := PooledMeshData.PooledVertexCount;
    if not RCI.IgnoreMaterials then
    begin
      if HasNormals then
      begin
        if DstCol <> nil then
          for I := 0 to IdxCount - 1 do
          begin
            Vertex := Indices^[I];
            VectorTransform(DstPos^[OutIdx], Positions^[Vertex], PositionMatrix);
            NormTransform(DstNorm^[OutIdx], Normals^[Vertex], NormalMatrix);
            DstUV^[OutIdx] := UV^[I];
            DstCol^[OutIdx] := Colors^[Vertex];
            Inc(OutIdx);
          end
        else
          for I := 0 to IdxCount - 1 do
          begin
            Vertex := Indices^[I];
            VectorTransform(DstPos^[OutIdx], Positions^[Vertex], PositionMatrix);
            NormTransform(DstNorm^[OutIdx], Normals^[Vertex], NormalMatrix);
            DstUV^[OutIdx] := UV^[I];
            Inc(OutIdx);
          end;
      end
      else
      begin
        if DstCol <> nil then
          for I := 0 to IdxCount - 1 do
          begin
            Vertex := Indices^[I];
            VectorTransform(DstPos^[OutIdx], Positions^[Vertex], PositionMatrix);
            DstUV^[OutIdx] := UV^[I];
            DstCol^[OutIdx] := Colors^[Vertex];
            Inc(OutIdx);
          end
        else
          for I := 0 to IdxCount - 1 do
          begin
            Vertex := Indices^[I];
            VectorTransform(DstPos^[OutIdx], Positions^[Vertex], PositionMatrix);
            DstUV^[OutIdx] := UV^[I];
            Inc(OutIdx);
          end;
      end;
    end
    else
    begin
      for I := 0 to IdxCount - 1 do
      begin
        VectorTransform(DstPos^[OutIdx], Positions^[Indices^[I]], PositionMatrix);
        DstUV^[OutIdx] := UV^[I];
        Inc(OutIdx);
      end;
    end;
    {$ENDIF}
    PooledMeshData.PooledVertexCount := OutIdx;
    vMeshesTriangleCount := vMeshesTriangleCount + Group.TriangleCount;
  end;
end;
{ @end $5661A0 }

{ @routine $566E78 TXLODActor_EndPoolRenderDrawArrays }
procedure TXLODActor.EndPoolRenderDrawArrays(var RCI: TRenderContextInfo);
var
  UseColors, UseCVA: Boolean;
  {$IFDEF FPC}{$IFNDEF LINUX}
  NormPtr, UVPtr: PAffineVector;
  ColPtr: PVector;
  {$ENDIF}{$ENDIF}
begin
  if (PooledMeshData = nil) or (PooledMeshData.PooledVertexCount <= 0) then Exit;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if Assigned(PooledMeshData.PooledPositions) and (PooledMeshData.PooledPositions.Data <> nil) then
  begin
    UseColors := (not RCI.IgnoreMaterials) and
      Assigned(PooledMeshData.PooledColors) and (PooledMeshData.PooledColors.Data <> nil) and
      (GotColors or (PooledMeshData.PooledColors.Count = PooledMeshData.PooledPositions.Count));
    if (not RCI.IgnoreMaterials) and Assigned(PooledMeshData.PooledNormals) then
      NormPtr := PAffineVector(PooledMeshData.PooledNormals.Data)
    else
      NormPtr := nil;
    if Assigned(PooledMeshData.PooledTexCoords) then
      UVPtr := PAffineVector(PooledMeshData.PooledTexCoords.Data)
    else
      UVPtr := nil;
    if UseColors then
      ColPtr := PVector(PooledMeshData.PooledColors.Data)
    else
      ColPtr := nil;
    if GpuStreamDrawPooledArrays(
         PooledMeshData.PooledVertexCount,
         PAffineVector(PooledMeshData.PooledPositions.Data),
         NormPtr,
         UVPtr,
         ColPtr,
         RCI.IgnoreMaterials,
         UseColors) then
      Exit;
  end;
  {$ENDIF}
  { Single-pass glDrawArrays gains nothing from legacy EXT_compiled_vertex_array
    and avoiding glLockArraysEXT eliminates synchronous driver copy overhead
    and the 65535-vertex lock ceiling. }
  UseCVA := False;
  {$ELSE}
  UseCVA := GL_EXT_compiled_vertex_array and Assigned(glLockArraysEXT) and Assigned(glUnlockArraysEXT);
  {$ENDIF}
  if not RCI.IgnoreMaterials then
  begin
    UseColors := Assigned(PooledMeshData.PooledColors) and (PooledMeshData.PooledColors.Data <> nil) and
      (GotColors or (PooledMeshData.PooledColors.Count = PooledMeshData.PooledPositions.Count));
    glEnableClientState($8074);
    glVertexPointer(3, $1406, 0, PooledMeshData.PooledPositions.Data);
    glEnableClientState($8075);
    glNormalPointer($1406, 0, PooledMeshData.PooledNormals.Data);
    if UseColors then
    begin
      glEnableClientState($8076);
      glColorPointer(4, $1406, 0, PooledMeshData.PooledColors.Data);
    end;
    xglEnableClientState($8078);
    xglTexCoordPointer(2, $1406, SizeOf(TAffineVector), PooledMeshData.PooledTexCoords.Data);
    if UseCVA then glLockArraysEXT(0, PooledMeshData.PooledVertexCount);
    glDrawArrays(4, 0, PooledMeshData.PooledVertexCount);
    if UseCVA then glUnlockArraysEXT;
    xglDisableClientState($8078);
    if UseColors then
      glDisableClientState($8076);
    glDisableClientState($8075);
    glDisableClientState($8074);
  end
  else
  begin
    glEnableClientState($8074);
    glVertexPointer(3, $1406, 0, PooledMeshData.PooledPositions.Data);
    xglEnableClientState($8078);
    xglTexCoordPointer(2, $1406, SizeOf(TAffineVector), PooledMeshData.PooledTexCoords.Data);
    if UseCVA then glLockArraysEXT(0, PooledMeshData.PooledVertexCount);
    glDrawArrays(4, 0, PooledMeshData.PooledVertexCount);
    if UseCVA then glUnlockArraysEXT;
    xglDisableClientState($8078);
    glDisableClientState($8074);
  end;
end;
{ @end $566E78 }

{ @routine $567064 TXLODActor_GetMeshPoolDistIM }
procedure TXLODActor.GetMeshPoolDistIM;
var I: Integer;
begin
  if MeshPooled then
  begin
    FMeshPoolMinDistIM2 := MeshPoolMinDist2;
    FMeshPoolMaxDistIM2 := MeshPoolMaxDist2;
    if (Tag = 300) and (MeshPoolMaxDistIM2 > FTagFloat) then FMeshPoolMaxDistIM2 := FTagFloat;
    if MeshPoolMinDistIM2 > MeshPoolMaxDistIM2 then FMeshPoolMinDistIM2 := MeshPoolMaxDistIM2;
    for I := TXLODActorCollection(Actors[ActorIndex]).GetCountLOD - 1 downto 0 do
      if TXLODActorCollection(Actors[ActorIndex]).GetLOD(I).DistanceMax = MeshPoolMinDist then
      begin
        FMeshPoolMinDistIM2 := TXLODActorCollection(Actors[ActorIndex]).GetLOD(I).DistanceMin2;
        FMeshPoolMaxDistIM2 := TXLODActorCollection(Actors[ActorIndex]).GetLOD(I).DistanceMax2;
        if (Tag = 300) and (MeshPoolMaxDistIM2 > FTagFloat) then FMeshPoolMaxDistIM2 := FTagFloat;
        if MeshPoolMinDistIM2 > MeshPoolMaxDistIM2 then FMeshPoolMinDistIM2 := MeshPoolMaxDistIM2;
        Break;
      end;
  end;
end;
{ @end $567064 }

{ @routine $567298 TXLODActor_DoShaderLODTestGPU }
procedure TXLODActor.DoShaderLODTestGPU(Shader: TOSWShader);
var
  I: Integer;
  Custom: TXCustomShader;
  LOD: TXShaderLOD;
  Item: TXLODActorItem;

  // @nested $5671B0 DoTestGPU
  procedure DoTestGPU; // @addr $5671B0 @ida "void __cdecl $name(void *Frame);"
  var LODIndex, ActorIndex: Integer;
  begin
    for ActorIndex := GetActorCount - 1 downto 0 do
      for LODIndex := GetActor(ActorIndex).GetCountLOD - 1 downto 0 do
      begin
        Item := GetActor(ActorIndex).GetLOD(LODIndex);
        if Item.MeshData.MeshObjects.MeshMode = 2 then
          if (Item.DistanceMin2 >= LOD.MinDist2) and (Item.DistanceMin2 < LOD.MaxDist2) then
            if Custom.MaxBones < Item.MeshData.MeshObjects.GetBoneCount then
            begin
              LOD.ShaderID := LOD.ShaderIDNoBones;
              LOD.ShaderIDIM := -2;
            end
            else Item.TangentSpaceReady := True;
      end;
  end;

begin
  if not ShaderLODPrepared and TXLightShader(Shader).GetGLSLSupport then
    for I := ShaderLODList.Count - 1 downto 0 do
    begin
      LOD := ShaderLODList.Get(I);
      Custom := TXLightShader(Shader).GetShaderByID(LOD.ShaderID, stSM20);
      if Assigned(Custom) and Custom.SupportsSkinning then DoTestGPU;
      Custom := TXLightShader(Shader).GetShaderByID(LOD.ShaderID, stSM30);
      if Assigned(Custom) and Custom.SupportsSkinning then DoTestGPU;
    end;
  ShaderLODPrepared := True;
end;
{ @end $567298 }

{ @routine $567350 TXLODActor_ToString }
function TXLODActor.ToString: AnsiString;
begin
  Result := LibActorName + '(' + IntToStr(LODIndex) + ')';
end;
{ @end $567350 }

{ @routine $5673D0 TXLODActor_DestroyImposterHandles }
procedure TXLODActor.DestroyImposterHandles;
var I, J: Integer;
  Collection: TXLODActorCollection;
  Imposter: TImposter;
begin
  for I := GetActorCount - 1 downto 0 do
  begin
    Collection := GetActor(I);
    if Collection.Impostored and Assigned(Collection.ImposterBuilder) then
      for J := Collection.ImposterBuilder.ImposterRegister.Count - 1 downto 0 do
      begin
        Imposter := TImposter(Collection.ImposterBuilder.ImposterRegister[J]);
        Imposter.TextureDestroyHandle;
      end;
  end;
end;
{ @end $5673D0 }

{ @routine $567430 TXLODActor_PrepareDistanceMax }
procedure TXLODActor.PrepareDistanceMax;
var I: Integer;
begin
  for I := 0 to Actors.Count - 1 do
    if TXLODActorCollection(Actors.List^[I]).Impostored and
       Assigned(TXLODActorCollection(Actors.List^[I]).ImposterBuilder) then
      if DistanceMax < TXLODActorCollection(Actors.List^[I]).ImposterBuilder.MinDistance then
      SetDistanceMax(TXLODActorCollection(Actors.List^[I]).ImposterBuilder.MinDistance);
  if MeshPooled and (DistanceMax < MeshPoolMaxDist) then SetDistanceMax(MeshPoolMaxDist);
  if DistanceMax < ShaderLODList.MaxDist then SetDistanceMax(ShaderLODList.MaxDist);
end;
{ @end $567430 }

{ @routine $5674DC TXLODActor_ResetCurrentLODActorItem }
procedure TXLODActor.ResetCurrentLODActorItem;
begin
  {$IFDEF FPC}
  if (FCurrentItem <> nil) and (FCurrentItem.Index = FLODIndex) and
     (FCurrentItem.Owner <> nil) and (FCurrentItem.Owner.Owner = Self) and
     (FCurrentItem.Owner.Index = FActorIndex) then
    ScaleFrames := FCurrentItem.ScaleFrames
  else
    FCurrentItem := nil;
  {$ELSE}
  FCurrentItem := nil;
  {$ENDIF}
end;
{ @end $5674DC }

{$IFDEF FPC}{$IFNDEF LINUX}
function TXLODActor.TrySubmitInstancedMesh(var RCI: TRenderContextInfo; const ModelMat: TMatrix;
  const TeamColor: TVector; TexId: Cardinal; AlphaTest: Single; TwoSided: Boolean): Boolean;
var
  CurItem: TXLODActorItem;
  Meshes: TMeshObjectList;
  Mesh: TMeshObject;
  Group: TFaceGroup;
  IdxGroup: TFGVertexIndexList;
  VntGroup: TFGVertexNormalTexIndexList;
  MorphTarget: TMeshMorphTarget;
  ScaleF, Frame, First, Last, Following, MeshFrame: Integer;
  FinalMat, FrameMat: TMatrix;
  Positions, Normals, TexCoords: PAffineVectorArray;
  PosCount, NormCount, TexCount, IdxCount: Integer;
  VertIdxs, NormIdxs, TexIdxs: PIntegerVector;
  PerIndexUV: Boolean;
  BuiltVerts: TGpuVertexDynArray;
  BuiltIdxs: TCardinalDynArray;
begin
  Result := False;
  if not GpuInstancerIsAvailable then Exit;
  if (NormalsOrientation <> mnoDefault) or GotColors then Exit;

  CurItem := FCurrentItem;
  if CurItem = nil then CurItem := GetCurrentLODActorItem;
  if (CurItem = nil) or (CurItem.MeshData = nil) then Exit;

  Meshes := CurItem.MeshData.MeshObjects;
  if (Meshes = nil) or (Meshes.Count <> 1) or (Meshes.MeshMode = 2) then Exit;

  Mesh := TMeshObject(Meshes.List^[0]);
  if (Mesh = nil) or (Mesh.FaceGroups = nil) or (Mesh.FaceGroups.Count <> 1) then Exit;

  Group := TFaceGroup(Mesh.FaceGroups.List^[0]);
  if not (Group is TFGVertexIndexList) then Exit;
  IdxGroup := TFGVertexIndexList(Group);
  if IdxGroup.Mode <> fgmmTriangles then Exit;
  IdxCount := IdxGroup.VertexIndices.Count;
  if (IdxCount < 3) or ((IdxCount mod 3) <> 0) then Exit;

  First := 0;
  Last := 0;
  ScaleF := ScaleFrames;
  if ScaleF <= 1 then
  begin
    Frame := CurrentFrame;
    if FActorType <> aarNone then
    begin
      First := StartFrame;
      Last := EndFrame;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end
  else
  begin
    Frame := CurrentFrame div ScaleF;
    if FActorType <> aarNone then
    begin
      First := (StartFrame + (ScaleF - 1)) div ScaleF;
      Last := (EndFrame - (ScaleF - 1)) div ScaleF;
      if Frame > Last then Frame := Last
      else if Frame < First then Frame := First;
    end;
  end;

  if FActorType = aarTransform then
  begin
    if (CurrentFrameBlend > -1) or (FRootFrame = nil) or (FRootFrame.LocalMatrixList = nil) or
       (Frame < 0) or (Frame >= FRootFrame.SkeletonCount) then
      Exit;
    if (CurItem.FrameInterpolation = afpNone) or (AnimationMode = aamNone) then
      FinalMat := MatrixMultiply(FRootFrame.LocalMatrixList^[Frame], ModelMat)
    else
    begin
      if ScaleF <= 1 then Following := NextFrameIndex else Following := NextFrameIndex div ScaleF;
      if Following > Last then Following := Last
      else if Following < First then Following := First;
      FrameMat := GetTransformationFrameListMatrix(Frame, Following, CurrentFrameDelta);
      FinalMat := MatrixMultiply(FrameMat, ModelMat);
    end;
    MeshFrame := 0;
  end
  else
  begin
    if (FActorType = aarMorph) and (AnimationMode <> aamNone) and
       (CurItem.FrameInterpolation = afpLinear) and
       (CurrentFrameDelta > 0.001) and (CurrentFrameDelta < 0.999) then
      Exit;
    FinalMat := ModelMat;
    if (Mesh is TMorphableMeshObject) and
       (TMorphableMeshObject(Mesh).MorphTargets.Count > 1) and
       (Frame > 0) and (Frame < TMorphableMeshObject(Mesh).MorphTargets.Count) then
      MeshFrame := Frame
    else
      MeshFrame := 0;
  end;

  { Hot path: static mesh VBO/IBO is already cached in VRAM -> zero vertex touching }
  if GpuInstancerHasCachedMesh(Mesh, 0, MeshFrame) then
  begin
    Result := GpuInstancerSubmitStaticMesh(
      Mesh, 0, MeshFrame, RCI.CurrentLibMaterial,
      TexId, AlphaTest, TwoSided, FinalMat, TeamColor);
    if Result then
      vMeshesTriangleCount := vMeshesTriangleCount + Group.TriangleCount;
    Exit;
  end;

  { Cold path (once per unique static mesh/LOD/frame): pack interleaved VBO + IBO and upload }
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

  if not GpuInstancerBuildInterleavedVertices(
       Positions, PosCount, Normals, NormCount, TexCoords, TexCount,
       VertIdxs, NormIdxs, TexIdxs, IdxCount, PerIndexUV,
       BuiltVerts, BuiltIdxs) then
    Exit;
  if (Length(BuiltVerts) <= 0) or (Length(BuiltIdxs) <= 0) then Exit;

  Result := GpuInstancerSubmitStaticMesh(
    Mesh, 0, MeshFrame, RCI.CurrentLibMaterial,
    TexId, AlphaTest, TwoSided, FinalMat, TeamColor,
    @BuiltVerts[0], Length(BuiltVerts), @BuiltIdxs[0], Length(BuiltIdxs));
  if Result then
    vMeshesTriangleCount := vMeshesTriangleCount + Group.TriangleCount;
end;

procedure ComputeSkinnedInstLodAndPoseKey(Skinned: TSkinnedMeshObject;
  CurItem: TXLODActorItem; const ModelMat: TMatrix;
  Dist2, BoundsDiag, ProjScale: Single;
  AnimStart, AnimEnd, RawFrame, RawNextFrame: Integer; FrameDelta: Single;
  IgnoreMaterials, IsPrinting: Boolean;
  out LodLevel, Frame, Following, QuantStep: Integer; out Valid: Boolean);
var
  ScaleF, First, Last: Integer;
  Scale2, SafeDist2, ProjPx2: Single;
begin
  Valid := False;
  LodLevel := 0;
  Frame := 0;
  Following := 0;
  QuantStep := 0;
  if (Skinned = nil) or (CurItem = nil) then Exit;

  { Compute 1080p-normalized projected pixel diagonal (squared, zero Sqrt) }
  if IsPrinting or (not gPortSettings.AutoSkinnedLod) then
    LodLevel := 0
  else
  begin
    Scale2 := ModelMat[0, 0] * ModelMat[0, 0] +
              ModelMat[0, 1] * ModelMat[0, 1] +
              ModelMat[0, 2] * ModelMat[0, 2];
    if Scale2 < 1e-6 then Scale2 := 1.0;
    if Dist2 < 1.0 then SafeDist2 := 1.0 else SafeDist2 := Dist2;
    ProjPx2 := (BoundsDiag * BoundsDiag * Scale2 * ProjScale * ProjScale) / SafeDist2;
    if ProjPx2 >= 7225.0 then      { >= 85 px diagonal: full detail LOD0 }
      LodLevel := 0
    else if ProjPx2 >= 2500.0 then { 50..85 px: medium-far LOD1 }
      LodLevel := 1
    else if ProjPx2 >= 900.0 then  { 30..50 px: far LOD2 }
      LodLevel := 2
    else                           { < 30 px: strategic army zoom LOD3 }
      LodLevel := 3;
    if IgnoreMaterials and (LodLevel < 3) then
      Inc(LodLevel);
  end;

  { Compute scaled & clamped animation frame pair + quantized interpolation step }
  ScaleF := CurItem.FScaleFrames;
  if ScaleF <= 1 then
  begin
    First := AnimStart;
    Last := AnimEnd;
    if Last < First then Last := First;
    Frame := RawFrame;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
    if CurItem.FrameInterpolation = afpLSkin then
    begin
      Following := RawNextFrame;
      if Following > Last then Following := Last
      else if Following < First then Following := First;
    end
    else
      Following := Frame;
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
    Frame := RawFrame div ScaleF;
    if Frame > Last then Frame := Last
    else if Frame < First then Frame := First;
    if CurItem.FrameInterpolation = afpLSkin then
    begin
      Following := RawNextFrame div ScaleF;
      if Following > Last then Following := Last
      else if Following < First then Following := First;
    end
    else
      Following := Frame;
  end;

  if (Skinned.FrameCount > 0) and
     ((Frame < 0) or (Frame >= Skinned.FrameCount) or
      (Following < 0) or (Following >= Skinned.FrameCount)) then
    Exit;

  if (CurItem.FrameInterpolation = afpLSkin) and (Frame <> Following) then
  begin
    if IgnoreMaterials then
    begin
      { Shadow pass: snap to nearest integer frame (zero MatrixLerp) }
      if FrameDelta >= 0.5 then Frame := Following;
      Following := Frame;
      QuantStep := 0;
    end
    else
    begin
      { Keep sub-frame interpolation at every zoom level: snapping far LODs to
        integer frames made unit animation visibly choppy. Far LODs use 8 steps
        instead of 32 to keep bone atlas reuse high. }
      if FrameDelta <= 0.0 then
        QuantStep := 0
      else if FrameDelta >= 1.0 then
        QuantStep := 32
      else
        QuantStep := Trunc(FrameDelta * 32.0 + 0.5);
      if LodLevel >= 2 then
        QuantStep := (QuantStep + 2) and (not 3);

      if QuantStep <= 0 then
      begin
        Following := Frame;
        QuantStep := 0;
      end
      else if QuantStep >= 32 then
      begin
        Frame := Following;
        QuantStep := 0;
      end;
    end;
  end
  else
  begin
    Following := Frame;
    QuantStep := 0;
  end;

  if IgnoreMaterials and (LodLevel >= 3) and (Frame > First) then
  begin
    { Shadow pass at strategic army zoom (LOD3): also snap frame to stride-2 to maximize bone atlas L1/L2 reuse }
    Frame := First + ((Frame - First) and (not 1));
    if Frame < First then Frame := First
    else if Frame > Last then Frame := Last;
    if Skinned.FrameCount > 0 then
    begin
      if Frame < 0 then Frame := 0
      else if Frame >= Skinned.FrameCount then Frame := Skinned.FrameCount - 1;
    end;
    Following := Frame;
    QuantStep := 0;
  end;

  Valid := True;
end;

procedure EnsureSkinnedBoneMatricesReady(Skinned: TSkinnedMeshObject);
var
  B, BoneCnt: Integer;
  BoneList: PPointerObjectList;
  BF: TSkeletonFrame;
begin
  if (Skinned = nil) or (Skinned.BoneFrames = nil) then Exit;
  BoneCnt := Skinned.BoneFrames.Count;
  if BoneCnt <= 0 then Exit;
  BoneList := Skinned.BoneFrames.List;
  if BoneList = nil then Exit;
  for B := 0 to BoneCnt - 1 do
  begin
    BF := TSkeletonFrame(BoneList^[B]);
    if (BF <> nil) and (BF.FLocalMatrixList = nil) then
      BF.LocalMatrixList;
  end;
end;

function ComputeSkinnedPoseMatricesThreadSafe(
  Skinned: TSkinnedMeshObject;
  Frame, Following, QuantStep: Integer;
  OutBoneMats3x4: PSingle;
  MaxBones: Integer): Boolean;
var
  B, BoneCount, FrameLimit: Integer;
  BoneList: PPointerObjectList;
  BF: TSkeletonFrame;
  BoneMatrices: PMatrixArray;
  MA, MB: PMatrix;
  DstV: PVector;
  QDelta: Single;
begin
  Result := False;
  if (Skinned = nil) or (Skinned.BoneFrames = nil) or (OutBoneMats3x4 = nil) or (Frame < 0) then
    Exit;
  BoneCount := Skinned.BoneFrames.Count;
  if (BoneCount <= 0) or (BoneCount > MaxBones) then
    Exit;
  if (QuantStep > 0) and (Following < 0) then
    Exit;

  BoneList := Skinned.BoneFrames.List;
  if BoneList = nil then
    Exit;

  DstV := PVector(OutBoneMats3x4);
  if QuantStep <= 0 then
  begin
    for B := 0 to BoneCount - 1 do
    begin
      BF := TSkeletonFrame(BoneList^[B]);
      if (BF = nil) or (BF.FLocalMatrixList = nil) then
        Exit;
      FrameLimit := BF.SkeletonCount;
      if Frame >= FrameLimit then
        Exit;
      BoneMatrices := BF.FLocalMatrixList;
      MA := @BoneMatrices^[Frame];
      { Pack column-major affine 4x4 as 3 RGBA32F row texels (12 Singles = 3x4) }
      DstV^[0] := MA^[0, 0]; DstV^[1] := MA^[1, 0]; DstV^[2] := MA^[2, 0]; DstV^[3] := MA^[3, 0];
      Inc(DstV);
      DstV^[0] := MA^[0, 1]; DstV^[1] := MA^[1, 1]; DstV^[2] := MA^[2, 1]; DstV^[3] := MA^[3, 1];
      Inc(DstV);
      DstV^[0] := MA^[0, 2]; DstV^[1] := MA^[1, 2]; DstV^[2] := MA^[2, 2]; DstV^[3] := MA^[3, 2];
      Inc(DstV);
    end;
  end
  else
  begin
    QDelta := QuantStep * 0.03125;
    for B := 0 to BoneCount - 1 do
    begin
      BF := TSkeletonFrame(BoneList^[B]);
      if (BF = nil) or (BF.FLocalMatrixList = nil) then
        Exit;
      FrameLimit := BF.SkeletonCount;
      if (Frame >= FrameLimit) or (Following >= FrameLimit) then
        Exit;
      BoneMatrices := BF.FLocalMatrixList;
      MA := @BoneMatrices^[Frame];
      MB := @BoneMatrices^[Following];
      { Bit-for-bit identical to MatrixLerp(MA^, MB^, QDelta) + TGpuBonePoseAtlas 3x4 packing }
      DstV^[0] := MA^[0, 0] + (MB^[0, 0] - MA^[0, 0]) * QDelta;
      DstV^[1] := MA^[1, 0] + (MB^[1, 0] - MA^[1, 0]) * QDelta;
      DstV^[2] := MA^[2, 0] + (MB^[2, 0] - MA^[2, 0]) * QDelta;
      DstV^[3] := MA^[3, 0] + (MB^[3, 0] - MA^[3, 0]) * QDelta;
      Inc(DstV);
      DstV^[0] := MA^[0, 1] + (MB^[0, 1] - MA^[0, 1]) * QDelta;
      DstV^[1] := MA^[1, 1] + (MB^[1, 1] - MA^[1, 1]) * QDelta;
      DstV^[2] := MA^[2, 1] + (MB^[2, 1] - MA^[2, 1]) * QDelta;
      DstV^[3] := MA^[3, 1] + (MB^[3, 1] - MA^[3, 1]) * QDelta;
      Inc(DstV);
      DstV^[0] := MA^[0, 2] + (MB^[0, 2] - MA^[0, 2]) * QDelta;
      DstV^[1] := MA^[1, 2] + (MB^[1, 2] - MA^[1, 2]) * QDelta;
      DstV^[2] := MA^[2, 2] + (MB^[2, 2] - MA^[2, 2]) * QDelta;
      DstV^[3] := MA^[3, 2] + (MB^[3, 2] - MA^[3, 2]) * QDelta;
      Inc(DstV);
    end;
  end;
  Result := True;
end;

function TXLODActor.SubmitPreparedSkinnedInstanced(Skinned: TSkinnedMeshObject;
  BoneCount, LodLevel, Frame, Following, QuantStep: Integer;
  const ModelMat: TMatrix; HasCustColor: Boolean; const CustColor: TVector): Boolean;
var
  B, PoseRow, TriCount: Integer;
  QDelta: Single;
  BoneMatrices: PMatrixArray;
begin
  Result := False;
  if (Skinned = nil) or (BoneCount <= 0) then Exit;

  { Fast-path pose atlas lookup: 99% of soldiers hit an existing row with zero bone math }
  PoseRow := GpuInstancerLookupBonePose(Skinned, Frame, Following, QuantStep);
  if PoseRow < 0 then
  begin
    if Length(gSkinnedInstPoseBuf) < BoneCount then
      SetLength(gSkinnedInstPoseBuf, BoneCount);
    if QuantStep <= 0 then
    begin
      for B := 0 to BoneCount - 1 do
      begin
        BoneMatrices := Skinned.BoneFrames[B].LocalMatrixList;
        if BoneMatrices = nil then Exit;
        gSkinnedInstPoseBuf[B] := BoneMatrices^[Frame];
      end;
    end
    else
    begin
      QDelta := QuantStep * 0.03125;
      for B := 0 to BoneCount - 1 do
      begin
        BoneMatrices := Skinned.BoneFrames[B].LocalMatrixList;
        if BoneMatrices = nil then Exit;
        MatrixLerp(BoneMatrices^[Frame], BoneMatrices^[Following], QDelta, gSkinnedInstPoseBuf[B]);
      end;
    end;
    PoseRow := GpuInstancerAddBonePose(Skinned, Frame, Following, QuantStep,
      BoneCount, @gSkinnedInstPoseBuf[0]);
    if PoseRow < 0 then Exit;
  end;

  Result := GpuInstancerSubmitSkinnedMesh(
    Skinned, 0, LodLevel, PoseRow, HasCustColor, ModelMat, CustColor, TriCount);
  if Result then
  begin
    vMeshesTriangleCount := vMeshesTriangleCount + TriCount;
    if QuantStep > 0 then
      Inc(vGPUSkinnedMeshesLerpCount)
    else
      Inc(vGPUSkinnedMeshesCount);
    vGPUBonesCount := vGPUBonesCount + BoneCount;
  end;
end;

function TXLODActor.TrySubmitInstancedSkinnedMesh(var RCI: TRenderContextInfo;
  CurItem: TXLODActorItem; const ModelMat: TMatrix; Dist2: Single;
  AnimStart, AnimEnd, RawFrame, RawNextFrame: Integer; FrameDelta: Single;
  HasCustColor: Boolean; const CustColor: TVector; ProjScale: Single): Boolean;
var
  Meshes: TMeshObjectList;
  Skinned: TSkinnedMeshObject;
  Group: TFGVertexNormalTexIndexList;
  VertCount, BoneCount, IdxCount, InfluenceLimit, I, J: Integer;
  Frame, Following, QuantStep, LodLevel: Integer;
  BoundsDiag: Single;
  NormIdxs, TexIdxs: PIntegerVector;
  WeightsArr, BoneIDsArr: array of TVector;
  BuiltVerts: TGpuSkinnedVertexDynArray;
  BuiltIdxs: TCardinalDynArray;
  W, IDVal: TVector;
  PoseValid: Boolean;
begin
  Result := False;
  if not GpuInstancerHasSkinnedInstancing then Exit;
  if (CurItem = nil) or (CurItem.MeshData = nil) then Exit;
  if not (CurItem.FrameInterpolation in [afpSkin, afpLSkin]) then Exit;
  if (ModelMat[0, 3] <> 0.0) or (ModelMat[1, 3] <> 0.0) or
     (ModelMat[2, 3] <> 0.0) or (ModelMat[3, 3] <> 1.0) then
    Exit;

  Meshes := CurItem.MeshData.MeshObjects;
  if (Meshes = nil) or (Meshes.MeshMode <> 2) or (Meshes.Count <> 1) then Exit;
  if not (TObject(Meshes.List^[0]) is TSkinnedMeshObject) then Exit;

  Skinned := TSkinnedMeshObject(Meshes.List^[0]);
  if (Skinned.BoneFrames = nil) or (Skinned.FaceGroups = nil) or
     (Skinned.FaceGroups.Count <> 1) or (Skinned.VerticesBonesWeights = nil) or
     (Skinned.BonesPerVertex <= 0) then
    Exit;
  BoneCount := Skinned.BoneFrames.Count;
  if (BoneCount <= 0) or (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then Exit;
  if not (TObject(Skinned.FaceGroups.List^[0]) is TFGVertexNormalTexIndexList) then Exit;

  { Hot path: static skinned VBO + 4-tier LOD IBOs already cached in VRAM }
  if not GpuInstancerFindSkinnedMesh(Skinned, 0, BoundsDiag) then
  begin
    { Cold path (once per unique unit mesh): pack 64-byte skinned vertices and upload VBO + LOD IBOs }
    Group := TFGVertexNormalTexIndexList(Skinned.FaceGroups.List^[0]);
    VertCount := Skinned.Vertices.Count;
    IdxCount := Group.VertexIndices.Count;
    if (VertCount < 3) or (IdxCount < 3) or ((IdxCount mod 3) <> 0) then Exit;

    InfluenceLimit := Skinned.BonesPerVertex;
    if InfluenceLimit > 4 then InfluenceLimit := 4;

    SetLength(WeightsArr, VertCount);
    SetLength(BoneIDsArr, VertCount);
    for I := 0 to VertCount - 1 do
    begin
      W := NullHmgVector;
      IDVal := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
      begin
        if Skinned.VerticesBonesWeights^[I]^[J].Weight = 0.0 then Break;
        W[J] := Skinned.VerticesBonesWeights^[I]^[J].Weight;
        IDVal[J] := Skinned.VerticesBonesWeights^[I]^[J].BoneID;
      end;
      WeightsArr[I] := W;
      BoneIDsArr[I] := IDVal;
    end;

    NormIdxs := nil;
    TexIdxs := nil;
    if Group.NormalIndices.Count > 0 then NormIdxs := Group.NormalIndices.Data;
    if Group.TexCoordIndices.Count > 0 then TexIdxs := Group.TexCoordIndices.Data;

    if not GpuInstancerBuildSkinnedVertices(
         Skinned.Vertices.Data, VertCount,
         Skinned.Normals.Data, Skinned.Normals.Count,
         Skinned.TexCoords.Data, Skinned.TexCoords.Count,
         @WeightsArr[0], @BoneIDsArr[0], VertCount,
         Group.VertexIndices.Data, NormIdxs, TexIdxs, IdxCount,
         BuiltVerts, BuiltIdxs, BoundsDiag) then
      Exit;
    if (Length(BuiltVerts) <= 0) or (Length(BuiltIdxs) <= 0) then Exit;

    if not GpuInstancerUploadSkinnedMesh(
         Skinned, 0,
         Skinned.WeightsTexCoordIndex, Skinned.BoneIDsTexCoordIndex,
         BoundsDiag, @BuiltVerts[0], Length(BuiltVerts),
         @BuiltIdxs[0], Length(BuiltIdxs)) then
      Exit;
  end;

  ComputeSkinnedInstLodAndPoseKey(
    Skinned, CurItem, ModelMat, Dist2, BoundsDiag, ProjScale,
    AnimStart, AnimEnd, RawFrame, RawNextFrame, FrameDelta,
    RCI.IgnoreMaterials, RCI.DrawState = dsPrinting,
    LodLevel, Frame, Following, QuantStep, PoseValid);
  if not PoseValid then Exit;

  Result := SubmitPreparedSkinnedInstanced(
    Skinned, BoneCount, LodLevel, Frame, Following, QuantStep,
    ModelMat, HasCustColor, CustColor);
end;
{$ENDIF}{$ENDIF}

// @unit-initialization $567530
// @unit-finalization $5674E8
initialization
{$IFDEF FPC}
finalization
  {$IFNDEF LINUX}
  GpuInstancerInvalidateAll;
  {$ENDIF}
  InvalidatePoolSkinCache;
  gPoolScratchPos := nil;
  gPoolScratchNorm := nil;
  gPoolBoneMatPtrs := nil;
  gPoolLerpBoneMats := nil;
  {$IFNDEF LINUX}
  gSkinnedInstPoseBuf := nil;
  {$ENDIF}
{$ENDIF}
end.
