unit OSWVectorFileObjects;
interface
uses OSWOctree, OSWSilhouette, OSWContext, OSWApplicationFileIO, OSWState, OSWScene, OSWMisc, OSWPersistentClasses, OSWTexture, OSWGeometry, OSWVectorLists, Classes;
type
  TSkeletonFrameTransform = (sftRotation, sftQuaternion); // @size $01
  TSkeletonFrameList = class;
  TSkeleton = class;
  TSkeletonBone = class;
  TSkeletonColliderList = class;
  TFaceGroups = class;
  TMeshObjectList = class;
  TMeshMorphTargetList = class;
  TMorphableMeshObject = class;
  TOSWBaseMesh = class;

  TMeshAutoCentering = (macCenterX, macCenterY, macCenterZ, macUseBarycenter); // @size $01
  TMeshAutoCenterings = set of TMeshAutoCentering; // @size $01

  TSkeletonCollider = class(TPersistentObject) // @size $98
  public
    constructor Create; override; // @unbound
    constructor CreateOwned(AOwner: TSkeletonColliderList); // @unbound
    procedure WriteToFiler(writer: TVirtualWriter); override; // @unbound
    procedure ReadFromFiler(reader: TVirtualReader); override; // @unbound
    procedure AlignCollider; virtual; // @unbound
    procedure SetLocalMatrix(const val: TMatrix); // @unbound
  public
    Owner: TSkeletonColliderList; // @offset $08
    Bone: TSkeletonBone; // @offset $0C
    BoneID: Integer; // @offset $10
    FLocalMatrix: TMatrix; // @offset $14
    FGlobalMatrix: TMatrix; // @offset $54
    FAutoUpdate: Boolean; // @offset $94
    property AutoUpdate: Boolean read FAutoUpdate write FAutoUpdate;
    procedure SetBone(Value: TSkeletonBone); // @addr $4F89E0
  end;

  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups); // @size $01
  TFaceGroupMeshMode = (fgmmTriangles, fgmmTriangleStrip, fgmmFlatTriangles, fgmmTriangleFan, fgmmQuads); // @size $01
  TBaseMeshObject = class(TPersistentObject) // @size $30
  public
    procedure ResetExtents; // @unbound
  public
    Name: AnsiString; // @offset $08
    procedure BuildNormals(VertexIndices: TIntegerList; Mode: TMeshObjectMode; NormalIndices: TIntegerList); // @addr $4F75BC
  public
    Vertices: TAffineVectorList; // @offset $0C
    Normals: TAffineVectorList; // @offset $10
    Visible: Boolean; // @offset $14
    ExtentMin: TAffineVector; // @offset $18
    ExtentMax: TAffineVector; // @offset $24
    constructor Create; override; // @addr $4F7318 @slot $0C
    destructor Destroy; override; // @addr $4F739C
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F73D4 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F741C @slot $24
    procedure PrepareTangentSpace; virtual; abstract; // @slot $40
    procedure PrepareTangentSpaceFake; virtual; abstract; // @slot $44
    procedure Clear; virtual; // @addr $4F74BC @slot $48
    procedure GetExtents(var Minimum, Maximum: TAffineVector); virtual; // @addr $4F74D4 @slot $4C
    procedure CalculateExtents; virtual; // @addr $4F74E0 @slot $50
    procedure ContributeToBarycenter(var CurrentSum: TAffineVector; var NB: Integer); virtual; // @addr $4F7514 @slot $54
    procedure Translate(const Delta: TAffineVector); virtual; // @addr $4F7544 @slot $58
    function ExtractTriangles(TexCoords, Normals: TAffineVectorList): TAffineVectorList; virtual; // @addr $4F7A74 @slot $5C
    procedure ConvertToDrawArrays; virtual; abstract; // @slot $60
    procedure SetVertices(const Value: TAffineVectorList); // @addr $4F7ABC
    procedure SetNormals(const Value: TAffineVectorList); // @addr $4F7AC8
  end;

  TSkeletonFrame = class(TPersistentObject) // @size $24
  public
    procedure SetPosition(const val : TAffineVectorList); // @unbound
    procedure SetRotation(const val : TAffineVectorList); // @unbound
    procedure SetQuaternion(const val : TQuaternionList); // @unbound
    procedure ConvertQuaternionsToRotations(KeepQuaternions : Boolean = True); // @unbound
    procedure ConvertRotationsToQuaternions(KeepRotations : Boolean = True); // @unbound
  public
    function GetAsStrings: TStrings; // @unbound
    procedure AddStrings(Lines: TStrings); // @unbound
  public
    Owner: TSkeletonFrameList; // @offset $08
    Name: AnsiString; // @offset $0C
    Positions: TAffineVectorList; // @offset $10
    Rotations: TAffineVectorList; // @offset $14
    Quaternions: TQuaternionList; // @offset $18
    FLocalMatrixList: PMatrixArray; // @offset $1C
    function LocalMatrixList: PMatrixArray; // @addr $4F7CC8
    procedure FlushLocalMatrixList; // @addr $4F7FD4
  public
    TransformMode: TSkeletonFrameTransform; // @offset $20
    constructor Create; override; // @addr $4F7B1C @slot $0C
    function SkeletonCount: Integer; // @addr $4F8010
    constructor CreateOwned(AOwner: TSkeletonFrameList); // @addr $4F7AD4
    destructor Destroy; override; // @addr $4F7B84
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F7BC8 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F7C1C @slot $24
    procedure SkeletonClear; // @addr $4F7FEC
    procedure SetAsStrings(Lines: TStrings); // @addr $4F8024
  end;
  TSkeletonFrameList = class(TPersistentObjectList) // @size $20
  public
    procedure InterpolatedMatrixQ(var Dest: TMatrix; BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single); // @addr $4F83CC
  public
    Owner: TPersistent; // @offset $1C
    constructor CreateOwned(AOwner: TPersistent); // @addr $4F8308
    destructor Destroy; override; // @addr $4F8340
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F836C @slot $24
    procedure Clear; override; // @addr $4F8398 @slot $48
    function GetSkeletonFrame(Index: Integer): TSkeletonFrame; // @addr $4F8404
    property Items[Index: Integer]: TSkeletonFrame read GetSkeletonFrame; default;
    procedure ConvertQuaternionsToRotations(KeepQuaternions : Boolean = True; SetTransformMode : Boolean = True); // @unbound
    procedure ConvertRotationsToQuaternions(KeepRotations : Boolean = True; SetTransformMode : Boolean = True); // @unbound
    function GetInterpolatedMatrixQ(BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single): TMatrix; // @unbound
    function GetInterpolatedMatrixR(BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single): TMatrix; // @unbound
    procedure InterpolatedMatrixR(var Dest: TMatrix; BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single); // @unbound
  end;

  TSkeletonBoneList = class(TPersistentObjectList) // @size $60
  public
    function BoneCount : Integer; // @unbound
  public
    Skeleton: TSkeleton; // @offset $1C
    GlobalMatrix: TMatrix; // @offset $20
    constructor CreateOwned(AOwner: TSkeleton); // @addr $4F840C
    constructor Create; override; // @addr $4F8444 @slot $0C
    destructor Destroy; override; // @addr $4F8490
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F84BC @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F84D4 @slot $24
    procedure AfterObjectCreatedByReader(Sender: TObject); override; // @addr $4F8518 @slot $44
    function GetSkeletonBone(Index: Integer): TSkeletonBone; // @addr $4F8538
    property Items[Index: Integer]: TSkeletonBone read GetSkeletonBone; default;
    function BoneByID(ID: Integer): TSkeletonBone; virtual; // @addr $4F8540 @slot $50
    function BoneByName(const Name: AnsiString): TSkeletonBone; virtual; // @addr $4F8574 @slot $54
    procedure BuildList(var RCI: TRenderContextInfo); virtual; abstract; // @slot $58
    procedure PrepareGlobalMatrices; virtual; // @addr $4F85A8 @slot $5C
  end;

  TSkeletonRootBoneList = class(TSkeletonBoneList) // @size $60
  public
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F85D0 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F85E8 @slot $24
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4F862C @slot $58
  end;

  TSkeletonBone = class(TSkeletonBoneList) // @size $70
  public
    constructor CreateOwned(aOwner : TSkeletonBoneList); // @unbound
    procedure SetColor(const val : Cardinal); // @unbound
  public
    Owner: TSkeletonBoneList; // @offset $60
    BoneID: Integer; // @offset $64
    Name: AnsiString; // @offset $68
    Color: Cardinal; // @offset $6C
    constructor Create; override; // @addr $4F86C8 @slot $0C
    destructor Destroy; override; // @addr $4F8704
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F8738 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F8774 @slot $24
    function GetSkeletonBone(Index: Integer): TSkeletonBone; // @addr $4F8944
    property Items[Index: Integer]: TSkeletonBone read GetSkeletonBone; default;
    function BoneByID(ID: Integer): TSkeletonBone; override; // @addr $4F894C @slot $50
    function BoneByName(const Name: AnsiString): TSkeletonBone; override; // @addr $4F8958 @slot $54
    procedure Clean; override; // @addr $4F897C @slot $4C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4F88AC @slot $58
    procedure PrepareGlobalMatrices; override; // @addr $4F8998 @slot $5C
  end;

  TSkeletonColliderList = class(TPersistentObjectList) // @size $20
  public
    procedure AlignColliders; // @unbound
  public
    Owner: TPersistent; // @offset $1C
    constructor CreateOwned(AOwner: TPersistent); // @addr $4F89EC
    destructor Destroy; override; // @addr $4F8A28
    function GetSkeletonCollider(Index: Integer): TSkeletonCollider; // @addr $4F8A54
    property Items[Index: Integer]: TSkeletonCollider read GetSkeletonCollider; default;
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F8A68 @slot $24
    procedure Clear; override; // @addr $4F8AD8 @slot $48
  end;

  TBlendedLerpInfo = record // @size $1C
    FrameIndex1: Integer; // @offset $00
    FrameIndex2: Integer; // @offset $04
    LerpFactor: Single; // @offset $08
    Weight: Single; // @offset $0C
    ExternalPositions: TAffineVectorList; // @offset $10
    ExternalRotations: TAffineVectorList; // @offset $14
    ExternalQuaternions: TQuaternionList; // @offset $18
  end;

  TSkeleton = class(TPersistentObject) // @size $20
  public
    procedure SetRootBones(const val : TSkeletonRootBoneList); // @unbound
    procedure SetFrames(const val : TSkeletonFrameList); // @unbound
    procedure SetCurrentFrame(val : TSkeletonFrame); // @unbound
    procedure SetColliders(const val : TSkeletonColliderList); // @unbound
    function BoneByName(const aName : AnsiString) : TSkeletonBone; // @unbound
    function BoneCount : Integer; // @unbound
    procedure MorphTo(frameIndex : Integer); overload; // @unbound
    procedure MorphTo(frame: TSkeletonFrame); overload; // @unbound
    procedure Lerp(frameIndex1, frameIndex2 : Integer; lerpFactor : Single); // @unbound
    procedure BlendedLerps(const lerpInfos : array of TBlendedLerpInfo); // @unbound
    procedure MorphMesh(normalize : Boolean); // @unbound
    procedure Synchronize(reference : TSkeleton); // @unbound
  public
    Owner: TOSWBaseMesh; // @offset $08
    RootBones: TSkeletonRootBoneList; // @offset $0C
    Frames: TSkeletonFrameList; // @offset $10
    FCurrentFrame: TSkeletonFrame; // @offset $14
    FBoneCache: TList; // @offset $18
    Colliders: TSkeletonColliderList; // @offset $1C
    constructor CreateOwned(AOwner: TOSWBaseMesh); // @addr $4F8B14
    constructor Create; override; // @addr $4F8B4C @slot $0C
    destructor Destroy; override; // @addr $4F8BB4
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F8C00 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F8C5C @slot $24
    procedure MakeSkeletalTranslationStatic(StartFrame, EndFrame: Integer); // @unbound
    procedure MakeSkeletalRotationDelta(StartFrame, EndFrame: Integer); // @unbound
    function GetCurrentFrame: TSkeletonFrame; // @addr $4F8CB0
    property CurrentFrame: TSkeletonFrame read GetCurrentFrame write SetCurrentFrame;
    procedure FlushBoneByIDCache; // @addr $4F8CD0
    function BoneByID(ID: Integer): TSkeletonBone; // @addr $4F8D44
    procedure Clear; // @addr $4F8DA8
  end;

  TMeshObjectRenderingOption = (moroGroupByMaterial); // @size $01
  TMeshObjectRenderingOptions = set of TMeshObjectRenderingOption; // @size $01
  TMeshObject = class(TBaseMeshObject) // @size $60
  public
    procedure DeclareArraysToOpenGL(var RCI: TRenderContextInfo; EvenIfAlreadyDeclared: Boolean); // @addr $4FA3E4
    procedure DisableOpenGLArrays(var RCI: TRenderContextInfo); // @addr $4FA650
    procedure EnableLightMapArray(var RCI: TRenderContextInfo); // @addr $4FA768
    procedure DisableLightMapArray(var RCI: TRenderContextInfo); // @addr $4FA7B0
    procedure SetColors(const Value: TVectorList); // @addr $4F938C
    procedure BuildTangentSpace(BuildBinormals, BuildTangents: Boolean); // @addr $4FA014
    procedure TranslateTriangleData(Tri: Integer; List: TAffineVectorList; const V0, V1, V2: TAffineVector); // @addr $4F9B34
    procedure GetTriangleData(Tri: Integer; List: TAffineVectorList; var V0, V1, V2: TAffineVector); overload; // @addr $4F96C8
    procedure GetTriangleNormalData(Tri: Integer; var V0, V1, V2: TAffineVector); // @addr $4F9568
    procedure GetTriangleTexCoordData(Tri: Integer; var V0, V1, V2: TAffineVector); // @addr $4F9408
    function GetTangents: TAffineVectorList; // @addr $4F93F0
    function GetBinormals: TAffineVectorList; // @addr $4F93D8
    constructor CreateOwned(AOwner: TMeshObjectList); // @addr $4F8E8C
    constructor Create; override; // @addr $4F8EDC @slot $0C
    destructor Destroy; override; // @addr $4F8F74
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4F8FF4 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4F90A8 @slot $24
    procedure PrepareTangentSpace; override; // @addr $4F8DDC @slot $40
    procedure PrepareTangentSpaceFake; override; // @addr $4F8DEC @slot $44
    procedure Clear; override; // @addr $4F9180 @slot $48
    function ExtractTriangles(TexCoords, Normals: TAffineVectorList): TAffineVectorList; override; // @addr $4F91D0 @slot $5C
    procedure ConvertToDrawArrays; override; // @addr $4F9270 @slot $60
    procedure PrepareMaterialLibraryCache(MatLib: TOSWMaterialLibrary); // @addr $4F92E8
    procedure DropMaterialLibraryCache; // @addr $4F92F4
  public
    Owner: TMeshObjectList; // @offset $30
    TexCoords: TAffineVectorList; // @offset $34
    LightMapTexCoords: TTexPointList; // @offset $38
    Colors: TVectorList; // @offset $3C
    FaceGroups: TFaceGroups; // @offset $40
    Mode: TMeshObjectMode; // @offset $44
    FRenderingOptions: TMeshObjectRenderingOptions; // @offset $45
    FUseVertexArrays: Boolean; // @offset $46
    FLightMapArrayEnabled: Boolean; // @offset $47
    FLastLightMapIndex: Integer; // @offset $48
    FTexCoordsEx: TList; // @offset $4C
    FBinormalsTexCoordIndex: Integer; // @offset $50
    FTangentsTexCoordIndex: Integer; // @offset $54
    FLastXOpenGLTexMapping: Cardinal; // @offset $58
    FHasTangentSpace: Boolean; // @offset $5C
    function GetTexCoordsEx(Index: Integer): TAffineVectorList; // @addr $4F9398
    procedure SetBinormalsTexCoordIndex(const Value: Integer); // @addr $4F93E4
    procedure SetTangentsTexCoordIndex(const Value: Integer); // @addr $4F93FC
    property Binormals: TAffineVectorList read GetBinormals;
    property Tangents: TAffineVectorList read GetTangents;
    property TexCoordsEx[Index: Integer]: TAffineVectorList read GetTexCoordsEx;
    property BinormalsTexCoordIndex: Integer read FBinormalsTexCoordIndex write SetBinormalsTexCoordIndex;
    property TangentsTexCoordIndex: Integer read FTangentsTexCoordIndex write SetTangentsTexCoordIndex;
    function TriangleCount: Integer; virtual; // @addr $4F9280 @slot $64
    procedure PrepareBuildList(var RCI: TRenderContextInfo); virtual; // @addr $4FA7F0 @slot $68
    procedure BuildList(var RCI: TRenderContextInfo); virtual; // @addr $4FA860 @slot $6C
    procedure Prepare; virtual; // @addr $4F9300 @slot $70
    function PointInObject(const APoint: TAffineVector): Boolean; virtual; // @addr $4F9328 @slot $74
    procedure SetTexCoords(const val : TAffineVectorList); // @unbound
    procedure SetLightmapTexCoords(const val : TTexPointList); // @unbound
    procedure SetTexCoordsEx(index : Integer; const val : TAffineVectorList); // @unbound
    procedure SetBinormals(const val : TAffineVectorList); // @unbound
    procedure SetTangents(const val : TAffineVectorList); // @unbound
    procedure SetTriangleTexCoordData(Tri: Integer; const V0, V1, V2: TAffineVector); // @unbound
    procedure SetTriangleNormalData(Tri: Integer; const V0, V1, V2: TAffineVector); // @unbound
    procedure SetTriangleData(Tri: Integer; List: TAffineVectorList; const V0, V1, V2: TAffineVector); overload; // @unbound
    procedure GetTriangleData(Tri: Integer; List: TVectorList; var V0, V1, V2: TVector); overload; // @unbound
    procedure SetTriangleData(Tri: Integer; List: TVectorList; const V0, V1, V2: TVector); overload; // @unbound
    procedure GetTriangleIndices(Tri: Integer; var V0, V1, V2: Integer); // @unbound
    procedure SaveTangentSpace(Stream: TStream); // @unbound
    procedure LoadTangentSpace(Stream: TStream); // @unbound
  end;

  TVertexBoneWeight = packed record // @size $08
    BoneID: Integer; // @offset $00
    Weight: Single; // @offset $04
  end;
  TVertexBoneWeightArray = array[0..134217727] of TVertexBoneWeight;
  TVertexBoneWeightDynArray = array of TVertexBoneWeight;
  PVertexBoneWeightArray = ^TVertexBoneWeightArray;
  TVerticesBoneWeights = array[0..268435455] of PVertexBoneWeightArray;
  PVerticesBoneWeights = ^TVerticesBoneWeights;

  TMeshObjectList = class(TPersistentObjectList) // @size $2C
  public
    procedure Translate(const Delta: TAffineVector); // @addr $4FB3C4
    function TriangleCount: Integer; // @addr $4FB530
    constructor CreateOwned(AOwner: TOSWBaseMesh); // @addr $4FAC98
    destructor Destroy; override; // @addr $4FACE4
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4FAD10 @slot $24
  public
    Owner: TOSWBaseMesh; // @offset $1C
    MeshMode: Integer; // @offset $20
    FCachedMorphTargetCount: Integer; // @offset $24
    BlendMesh: TObject; // @offset $28
    procedure Clear; override; // @addr $4FB2A0 @slot $48
    procedure PrepareBuildList(var RCI: TRenderContextInfo); virtual; // @addr $4FADA8 @slot $50
    procedure BuildList(var RCI: TRenderContextInfo); virtual; // @addr $4FADDC @slot $54
    procedure Prepare; virtual; // @addr $4FB560 @slot $58
    procedure BuildListMorphTarget(var RCI: TRenderContextInfo; Frame: Integer); // @addr $4FAE10
    procedure MorphTo(Frame: Integer); // @addr $4FB024
    procedure Lerp(First, Last: Integer; Delta: Single); // @addr $4FB068
    procedure PrepareTangentSpace; // @addr $4FB128
    procedure PrepareTangentSpaceFake; // @addr $4FB150
    procedure SetBinormalsTexCoordIndex(Value: Integer); // @addr $4FB178
    procedure SetTangentsTexCoordIndex(Value: Integer); // @addr $4FB1A4
    procedure SetWeightsTexCoordIndex(Value: Integer); // @addr $4FB1D0
    procedure SetMatIndicesTexCoordIndex(Value: Integer); // @addr $4FB214
    function MorphTargetCount: Integer; // @addr $4FB0C0
    procedure GetExtents(var Minimum, Maximum: TAffineVector); // @addr $4FB2F8
    function ExtractTriangles(TexCoords, Normals: TAffineVectorList): TAffineVectorList; // @addr $4FB3F0
    procedure PrepareMaterialLibraryCache(MatLib: TOSWMaterialLibrary); // @addr $4FAD58
    procedure DropMaterialLibraryCache; // @addr $4FAD84
    function GetMeshObject(Index: Integer): TMeshObject; // @addr $4FB2F0
    property Items[Index: Integer]: TMeshObject read GetMeshObject; default;
    function GetBoneCount: Integer; // @addr $4FB258
    function FindMeshByName(MeshName : AnsiString) : TMeshObject; // @unbound
    procedure ConvertToDrawArrays; // @unbound
    procedure LoadTangentSpace(const Path: AnsiString); // @unbound
    procedure SaveTangentSpace(const Path: AnsiString); // @unbound
  end;

  TMeshMorphTarget = class(TBaseMeshObject) // @size $34
  public
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4FB60C @slot $20
    destructor Destroy; override; // @addr $4FB5D8
    constructor CreateOwned(AOwner: TMeshMorphTargetList); // @addr $4FB588
  public
    Owner: TMeshMorphTargetList; // @offset $30
    procedure ReadFromFiler(reader : TVirtualReader); override; // @addr $4FB624 @slot $24
  end;
  TMeshMorphTargetList = class(TPersistentObjectList) // @size $20
  public
    procedure Translate(const delta : TAffineVector); // @addr $4FB6DC
    destructor Destroy; override; // @addr $4FB684
    constructor CreateOwned(AOwner: TPersistent); // @addr $4FB64C
  public
    Owner: TPersistent; // @offset $1C
    function GetMeshMorphTarget(Index: Integer): TMeshMorphTarget; // @addr $4FB73C
    procedure ReadFromFiler(reader : TVirtualReader); override; // @addr $4FB6B0 @slot $24
    procedure Clear; override; // @addr $4FB708 @slot $48
  end;

  TMorphableMeshObject = class(TMeshObject) // @size $64
  public
    destructor Destroy; override; // @addr $4FB78C
    procedure Lerp(First, Last: Integer; Delta: Single); // @addr $4FB88C
    procedure MorphTo(Frame: Integer); // @addr $4FB848
  public
    MorphTargets: TMeshMorphTargetList; // @offset $60
    constructor Create; override; // @addr $4FB744 @slot $0C
    procedure WriteToFiler(writer : TVirtualWriter); override; // @addr $4FB7BC @slot $20
    procedure ReadFromFiler(reader : TVirtualReader); override; // @addr $4FB7E4 @slot $24
    procedure Clear; override; // @addr $4FB818 @slot $48
    procedure Translate(const delta : TAffineVector); override; // @addr $4FB82C @slot $58
  end;

  TSkeletonMeshObject = class(TMorphableMeshObject) // @size $80
  public
    constructor Create; override; // @unbound
    destructor Destroy; override; // @unbound
    procedure WriteToFiler(writer : TVirtualWriter); override; // @unbound
    procedure ReadFromFiler(reader : TVirtualReader); override; // @unbound
    procedure Clear; override; // @unbound
    procedure SetVerticeBoneWeightCount(const val : Integer); // @unbound
    procedure SetVerticeBoneWeightCapacity(const val : Integer); // @unbound
    procedure SetBonesPerVertex(const val : Integer); // @unbound
    procedure AddWeightedBone(aBoneID : Integer; aWeight : Single); // @unbound
    procedure AddWeightedBones(const boneIDs : TVertexBoneWeightDynArray); // @unbound
    function FindOrAdd(boneID : Integer; const vertex, normal : TAffineVector) : Integer; overload; // @unbound
    function FindOrAdd(const boneIDs : TVertexBoneWeightDynArray; const vertex, normal : TAffineVector) : Integer; overload; // @unbound
    procedure ApplyCurrentSkeletonFrame(normalize : Boolean); // @unbound
    procedure ResizeVerticesBonesWeights; // @unbound
  public
    VerticesBonesWeights: PVerticesBoneWeights; // @offset $64
    VertexBoneWeightCount: Integer; // @offset $68
    VertexBoneWeightCapacity: Integer; // @offset $6C
    BonesPerVertex: Integer; // @offset $70
    LastVertexBoneWeightCount: Integer; // @offset $74
    LastBonesPerVertex: Integer; // @offset $78
    BoneMatrixInvertedMeshes: TList; // @offset $7C
    procedure PrepareBoneMatrixInvertedMeshes; // @addr $505EE4
  end;

  TSkinnedMeshObject = class(TMeshObject) // @size $108
  public
    procedure CreateVBO; // @unbound
    procedure SetNameBoneMatricesParam(const Value: AnsiString); // @unbound
    procedure AddWeightedBone(aBoneID : Integer; aWeight : Single); // @unbound
    procedure AddWeightedBones(const boneIDs : TVertexBoneWeightDynArray); // @unbound
    procedure SetWeightedBones(Index: Integer; const Weights: TVertexBoneWeightDynArray); // @unbound
  public
    procedure PoolBuildListFrameBlend(const Matrix: TMatrix; var RCI: TRenderContextInfo); // @unbound
    procedure PoolBuildListBlendExt(BlendFrame, Frame: Integer; Weight: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo); // @unbound
    procedure PoolBuildListLerpBlendExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo); // @unbound
    procedure PoolBuildListFrame(Frame: Integer; const Matrix: TMatrix; var RCI: TRenderContextInfo); // @unbound
    procedure PoolBuildListLerpFrame(Frame, Following: Integer; Delta: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo); // @unbound
    procedure GetExtentsFrame(Frame: Integer; var Minimum, Maximum: TAffineVector); // @addr $505D98
    function GetBoneCount: Integer; // @addr $4FB930
    procedure PoolBuildListFrameToDrawArrays(Frame: Integer; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo); // @addr $505458
    procedure PoolBuildListLerpFrameToDrawArrays(Frame, Following: Integer; Delta: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo); // @addr $505828
    procedure PoolBuildListLerpBlendToDAExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo); // @addr $4FC468
    procedure PoolBuildListBlendToDAExt(BlendFrame, Frame: Integer; Weight: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo); // @addr $4FC3E0
    destructor Destroy; override; // @addr $4FBEDC
    procedure FlushWeightsPoolList; // @addr $505D18
    procedure FlushBonesMatrixList; // @addr $505CFC
    procedure SetWeightedBone(VertexIndex, Influence, ID: Integer; Value: Single); // @addr $505D7C
    procedure DeleteVBO; // @addr $4FBB94
    procedure SetMatIndicesTexCoordIndex(Value: Integer); // @addr $4FB9B8
    procedure SetWeightsTexCoordIndex(Value: Integer); // @addr $4FB938
    procedure SetBonesPerVertex(Value: Integer); // @addr $4FBA70
    procedure SetVerticeBoneWeightCapacity(Value: Integer); // @addr $4FBA60
    procedure SetVerticeBoneWeightCount(Value: Integer); // @addr $4FBA38
    procedure ResizeVerticesBonesWeights; // @addr $4FBA80
    procedure BuildListLerpBlendExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; var RCI: TRenderContextInfo); // @addr $4FC2E4
    procedure BuildListBlendExt(BlendFrame, Frame: Integer; Weight: Single; var RCI: TRenderContextInfo); // @addr $4FC21C
    procedure BuildListLerpExt(First, Last: Integer; Delta: Single; var RCI: TRenderContextInfo); // @addr $4FC1B4
    procedure BuildListExt(Frame: Integer; var RCI: TRenderContextInfo); // @addr $4FC164
    procedure BuildListLerpFrameGPUTangentSpace(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo); // @addr $504308
    procedure BuildListLerpFrameGPU(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo); // @addr $5034D8
    procedure BuildListFrameGPUTangentSpaceBlend(var RCI: TRenderContextInfo); // @addr $4FE168
    procedure BuildListFrameGPUBlend(var RCI: TRenderContextInfo); // @addr $4FD314
    procedure PoolBuildListFrameBlendToDrawArrays(const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo); // @addr $4FF2F0
    procedure BuildListLerpFrameTangentSpace(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo); // @addr $500B58
    procedure BuildListLerpFrame(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo); // @addr $50057C
    procedure BuildListFrameTangentSpaceBlend(var RCI: TRenderContextInfo); // @addr $4FCAB0
    procedure BuildListFrameBlend(var RCI: TRenderContextInfo); // @addr $4FC528
  public
    BoneFrames: TSkeletonFrameList; // @offset $60
    VerticesBonesWeights: PVerticesBoneWeights; // @offset $64
    VertexBoneWeightCount: Integer; // @offset $68
    VertexBoneWeightCapacity: Integer; // @offset $6C
    BonesPerVertex: Integer; // @offset $70
    FLastWeightCount: Integer; // @offset $74
    FLastBonesPerVertex: Integer; // @offset $78
    FrameCount: Integer; // @offset $7C
    SkinnedVertices: TAffineVectorList; // @offset $80
    SkinnedNormals: TAffineVectorList; // @offset $84
    SkinnedBinormals: TAffineVectorList; // @offset $88
    SkinnedTangents: TAffineVectorList; // @offset $8C
    RenderVertices: TAffineVectorList; // @offset $90
    RenderNormals: TAffineVectorList; // @offset $94
    RenderTexCoords: TAffineVectorList; // @offset $98
    RenderBinormals: TAffineVectorList; // @offset $9C
    RenderTangents: TAffineVectorList; // @offset $A0
    BoneMatrices: PMatrixArray; // @offset $A4
    FUseBoneBuffers: Boolean; // @offset $A8
    BoneBuffers: array[0..3] of Cardinal; // @offset $AC
    FUseDisplayLists: Boolean; // @offset $BC
    ShaderDrawList: TOSWListHandle; // @offset $C0
    ShaderTangentList: TOSWListHandle; // @offset $C4
    ShaderShadowList: TOSWListHandle; // @offset $C8
    WeightsTexCoordIndex: Integer; // @offset $CC
    BoneIDsTexCoordIndex: Integer; // @offset $D0
    ShaderMatricesLocation: Integer; // @offset $D4
    ShaderMatricesName: AnsiString; // @offset $D8
    DrawBoneWeights: PVectorArray; // @offset $DC
    VertexBoneWeights: PVectorArray; // @offset $E0
    DrawBoneIDs: PVectorArray; // @offset $E4
    VertexBoneIDs: PVectorArray; // @offset $E8
    FLastFrame: Integer; // @offset $EC
    FLastBatchFrame: Integer; // @offset $F0
    FLastIgnoreMaterials: Boolean; // @offset $F4
    CurrentFrame: Integer; // @offset $F8
    NextFrame: Integer; // @offset $FC
    FrameDelta: Single; // @offset $100
    InterpolateFrames: Boolean; // @offset $104
    procedure PrepareRender(var RCI: TRenderContextInfo; TangentSpace,
      TangentSpaceReady: Boolean); // @addr $4FBF94
    procedure BuildListFrame(Frame: Integer; var RCI: TRenderContextInfo); // @addr $4FF680
    procedure BuildListFrameTangentSpace(Frame: Integer; var RCI: TRenderContextInfo); // @addr $4FFC78
    procedure BuildListFrameGPU(Frame: Integer; var RCI: TRenderContextInfo;
      PrepareOnly: Boolean); // @addr $501420
    procedure BuildListFrameGPUTangentSpace(Frame: Integer; var RCI: TRenderContextInfo;
      PrepareOnly: Boolean); // @addr $5022EC
    constructor Create; override; // @addr $4FBD24 @slot $0C
    procedure PrepareTangentSpace; override; // @addr $4FBC34 @slot $40
    procedure PrepareTangentSpaceFake; override; // @addr $4FBCAC @slot $44
    procedure Clear; override; // @addr $505C0C @slot $48
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4FC078 @slot $6C
  end;

  TFaceGroup = class(TPersistentObject) // @size $1C
  public
    procedure AttachLightmap(Texture: TOSWTexture; var RCI: TRenderContextInfo); // @addr $506204
    procedure AttachOrDetachLightmap(var RCI: TRenderContextInfo); // @addr $506264
  public
    Owner: TFaceGroups; // @offset $08
    MaterialName: AnsiString; // @offset $0C
    MaterialCache: TOSWLibMaterial; // @offset $10
    LightMapIndex: Integer; // @offset $14
    FRenderGroupID: Integer; // @offset $18
    destructor Destroy; override; // @addr $5060F4
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $506128 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $506178 @slot $24
    constructor CreateOwned(AOwner: TFaceGroups); virtual; // @addr $5060A0 @slot $40
    procedure BuildList(var RCI: TRenderContextInfo); virtual; abstract; // @slot $44
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); virtual; // @addr $50630C @slot $48
    function TriangleCount: Integer; virtual; abstract; // @slot $4C
    procedure Reverse; virtual; // @addr $506314 @slot $50
    procedure Prepare; virtual; // @addr $506318 @slot $54
    procedure ConvertToDrawArrays; virtual; abstract; // @slot $58
    procedure PrepareMaterialLibraryCache(MatLib: TOSWMaterialLibrary); // @addr $5062D8
    procedure DropMaterialLibraryCache; // @addr $506304
    procedure GetTriangleVertexData(Triangle: Integer; var A, B, C: TAffineVector); virtual; abstract; // @slot $5C
    procedure GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector); virtual; abstract; // @slot $60
    procedure GetTriangleNormalData(Triangle: Integer; var A, B, C: TAffineVector); virtual; abstract; // @slot $64
    procedure SetTriangleVertexData(Triangle: Integer; const A, B, C: TAffineVector); virtual; abstract; // @slot $68
    procedure SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector); virtual; abstract; // @slot $6C
    procedure SetTriangleNormalData(Triangle: Integer; const A, B, C: TAffineVector); virtual; abstract; // @slot $70
  end;

  TFGVertexIndexList = class(TFaceGroup) // @size $24
  public
    procedure SetVertexIndices(const val : TIntegerList); // @unbound
    procedure GetExtents(var min, max : TAffineVector); // @unbound
    procedure ConvertToList; // @unbound
    function GetNormal: TAffineVector; // @unbound
  public
    VertexIndices: TIntegerList; // @offset $1C
    Mode: TFaceGroupMeshMode; // @offset $20
    constructor Create; override; // @addr $50631C @slot $0C
    destructor Destroy; override; // @addr $506364
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $506394 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $5063C8 @slot $24
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $506408 @slot $44
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); override; // @addr $5066E8 @slot $48
    function TriangleCount: Integer; override; // @addr $506734 @slot $4C
    procedure Reverse; override; // @addr $50678C @slot $50
    procedure ConvertToDrawArrays; override; // @addr $5067A4 @slot $58
    procedure GetTriangleVertexData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $5077A0 @slot $5C
    procedure GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $5077C8 @slot $60
    procedure GetTriangleNormalData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $5077F0 @slot $64
    procedure SetTriangleVertexData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $507818 @slot $68
    procedure SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $507840 @slot $6C
    procedure SetTriangleNormalData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $507868 @slot $70
    procedure AddToList(Source, Destination: TAffineVectorList; Indices: TIntegerList); // @addr $506454
    procedure SetTriangleData(Triangle: Integer; Data: PAffineVectorArray; Indices: TIntegerList; const A, B, C: TAffineVector); // @addr $507300
    procedure GetTriangleData(Triangle: Integer; Data: PAffineVectorArray; Indices: TIntegerList; var A, B, C: TAffineVector); // @addr $506E60
    procedure Add(Index: Integer); overload; // @addr $506798 @identity AddVertex
  end;

  TFGVertexNormalTexIndexList = class(TFGVertexIndexList) // @size $2C
  public
    procedure SetNormalIndices(const val : TIntegerList); // @unbound
    procedure SetTexCoordIndices(const val : TIntegerList); // @unbound
  public
    NormalIndices: TIntegerList; // @offset $24
    TexCoordIndices: TIntegerList; // @offset $28
    constructor Create; override; // @addr $507890 @slot $0C
    destructor Destroy; override; // @addr $5078E4
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $50791C @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $50794C @slot $24
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $50798C @slot $44
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); override; // @addr $507B94 @slot $48
    procedure ConvertToDrawArrays; override; // @addr $507C14 @slot $58
    procedure GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $508298 @slot $60
    procedure GetTriangleNormalData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $5082E8 @slot $64
    procedure SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $508338 @slot $6C
    procedure SetTriangleNormalData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $508388 @slot $70
    procedure Add(VertexIndex, NormalIndex, TexCoordIndex: Integer); // @addr $507BE8
  end;

  TFGIndexTexCoordList = class(TFGVertexIndexList) // @size $28
  public
    procedure SetTexCoords(const val : TAffineVectorList); // @unbound
    procedure Add(Index: Integer; const TexCoord: TAffineVector); overload; // @unbound
  public
    TexCoords: TAffineVectorList; // @offset $24
    constructor Create; override; // @addr $5083D8 @slot $0C
    destructor Destroy; override; // @addr $50841C
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $50844C @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $508474 @slot $24
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $5084A8 @slot $44
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); override; // @addr $508818 @slot $48
    procedure ConvertToDrawArrays; override; // @addr $50897C @slot $58
    procedure GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector); override; // @addr $508F6C @slot $60
    procedure SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector); override; // @addr $508F8C @slot $6C
    procedure Add(Index: Integer; S, T: Single); overload; // @addr $508954
  end;

  TFaceGroups = class(TPersistentObjectList) // @size $20
  public
    function MaterialLibrary : TOSWMaterialLibrary; // @unbound
  public
    OwnerMesh: TMeshObject; // @offset $1C
    constructor CreateOwned(AOwner: TMeshObject); // @addr $508FAC
    destructor Destroy; override; // @addr $508FE4
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $509010 @slot $24
    procedure Clear; override; // @addr $50903C @slot $48
    procedure PrepareMaterialLibraryCache(MatLib: TOSWMaterialLibrary); // @addr $50907C
    procedure DropMaterialLibraryCache; // @addr $5090A8
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); // @addr $5090CC
    procedure ConvertToDrawArrays; // @addr $50919C
    procedure SortByMaterial; // @addr $509174
    function GetFaceGroup(Index: Integer): TFaceGroup; // @addr $509074
    property Items[Index: Integer]: TFaceGroup read GetFaceGroup; default;
  end;

  TMeshNormalsOrientation = (mnoDefault, mnoInvert); // @size $01

  TVectorFile = class(TDataFile) // @size $14
  protected
    FNormalsOrientation: TMeshNormalsOrientation; // @offset $0C
    procedure SetNormalsOrientation(Value: TMeshNormalsOrientation); virtual; // @addr $509210 @slot $2C
  public
    ScaleFrames: Integer; // @offset $10
    constructor Create(AOwner: TPersistent); override; // @addr $5091C0 @slot $0C
    property NormalsOrientation: TMeshNormalsOrientation read FNormalsOrientation write SetNormalsOrientation;
    function Owner: TOSWBaseMesh; // @addr $5091FC
  end;

  TOSWMVectorFile = class(TVectorFile) // @size $14
  public
    class function Capabilities: TDataFileCapabilities; override; // @unbound
    procedure LoadFromStream(Stream: TStream); override; // @unbound
    procedure SaveToStream(Stream: TStream); override; // @unbound
  end;

  TOSWBaseMesh = class(TOSWSceneObject) // @size $DC
  public
    procedure SetOverlaySkeleton(const val : Boolean); // @unbound
    procedure SetAutoScaling(const Value: TOSWCoordinates); // @unbound
    procedure StructureChangedNoPrepare; // @unbound
    procedure BuildSilhouetteConnectivityData; // @unbound
  public
    FNormalsOrientation: TMeshNormalsOrientation; // @offset $A8
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $AC
    FLightmapLibrary: TOSWMaterialLibrary; // @offset $B0
    FDimensionsCache: TVector; // @offset $B4
    FUseMeshMaterials: Boolean; // @offset $C4
    FOverlaySkeleton: Boolean; // @offset $C5
    IgnoreMissingTextures: Boolean; // @offset $C6
    FAutoCentering: TMeshAutoCenterings; // @offset $C7
    FAutoScaling: TOSWCoordinates; // @offset $C8
    FMaterialCachePrepared: Boolean; // @offset $CC
    FConnectivity: TObject; // @offset $D0
    MeshObjects: TMeshObjectList; // @offset $D4
    Skeleton: TSkeleton; // @offset $D8
    destructor Destroy; override; // @addr $5092D0
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $5098C4
    procedure SetUseMeshMaterials(Value: Boolean); // @addr $509CAC
    procedure SetLightmapLibrary(Value: TOSWMaterialLibrary); // @addr $509920
    procedure SetNormalsOrientation(Value: TMeshNormalsOrientation); // @addr $509968
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $509980 @slot $10
    function GetBarycenter: TAffineVector; // @addr $509834 @ida "void __usercall $name(TOSWBaseMesh *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure PrepareMaterialLibraryCache; // @addr $509C14
    procedure DropMaterialLibraryCache; // @addr $509C48
    procedure GetExtents(var Minimum, Maximum: TAffineVector); // @addr $509758
    procedure Assign(Source: TPersistent); override; // @addr $509328 @slot $08
    constructor Create(AOwner: TComponent); override; // @addr $509214 @slot $2C
    procedure DestroyHandle; override; // @addr $509A80 @slot $40
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $5099C4 @slot $54 @ida "void __usercall $name(TOSWBaseMesh *Self@<eax>, TVector *Result@<edx>);"
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $509EA4 @slot $64
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @addr $50A048 @slot $68
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $509CE0 @slot $90
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $509CFC @slot $98
    procedure StructureChanged; override; // @addr $509E78 @slot $A0
    procedure PrepareVectorFile(VectorFile: TVectorFile); virtual; // @addr $509AAC @slot $B0
    procedure PrepareMesh; virtual; // @addr $509C08 @slot $B4
    procedure PrepareBuildList(var RCI: TRenderContextInfo); virtual; // @addr $509C6C @slot $B8
    function GetMeshObjects: TMeshObjectList; virtual; // @addr $509C98 @slot $BC
    procedure SetMeshObjects(const Value: TMeshObjectList); virtual; // @addr $509CA0 @slot $C0
    procedure PerformAutoCentering; virtual; // @addr $509ABC @slot $C4
    procedure PerformAutoScaling; virtual; // @addr $509B78 @slot $C8
    procedure LoadFromFile(const FileName: AnsiString); virtual; // @addr $509408 @slot $CC
    procedure LoadFromStream(const FileName: AnsiString; Stream: TStream); virtual; // @addr $509468 @slot $D0
    procedure SaveToFile(const Path: AnsiString); virtual; // @addr $50956C @slot $D4
    procedure SaveToStream(const Path: AnsiString; Stream: TStream); virtual; // @addr $5095CC @slot $D8
    procedure AddDataFromFile(const FileName: AnsiString); virtual; // @addr $509648 @slot $DC
    procedure AddDataFromStream(const FileName: AnsiString; Stream: TStream); virtual; // @addr $5096A8 @slot $E0
    property AutoScaling: TOSWCoordinates read FAutoScaling write FAutoScaling;
    property OverlaySkeleton: Boolean read FOverlaySkeleton write SetOverlaySkeleton default False;
    property AutoCentering: TMeshAutoCenterings read FAutoCentering write FAutoCentering default [];
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property LightmapLibrary: TOSWMaterialLibrary read FLightmapLibrary write SetLightmapLibrary;
    property UseMeshMaterials: Boolean read FUseMeshMaterials write SetUseMeshMaterials default True;
    property NormalsOrientation: TMeshNormalsOrientation read FNormalsOrientation write SetNormalsOrientation default mnoDefault;
  end;

  TVectorFileClass = class of TVectorFile;

  TOSWFreeForm = class(TOSWBaseMesh) // @size $E0
  private
    FOctree: TOctree; // @offset $DC
    function GetOctree: TOctree; // @unbound
  public
    function OctreeTriangleIntersect(const v1, v2, v3: TAffineVector): boolean; // @unbound
    function OctreeAABBIntersect(const AABB: TAABB; objMatrix, invObjMatrix: TMatrix; triangles:TAffineVectorList = nil): boolean; // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure BuildOctree(TreeDepth: Integer = 3); // @unbound
    function OctreeRayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil; IntersectNormal: PVector = nil): Boolean; // @unbound
    function OctreePointInMesh(const Point: TVector): Boolean; // @unbound
    function OctreeSphereSweepIntersect(const RayStart, RayVector: TVector; const Velocity, Radius: Single; IntersectPoint: PVector = nil; IntersectNormal: PVector = nil): Boolean; // @unbound
    property Octree: TOctree read GetOctree;
  published
    property AutoCentering;
    property AutoScaling;
    property MaterialLibrary;
    property LightmapLibrary;
    property UseMeshMaterials;
    property NormalsOrientation;
  end;

  TOSWActorOption = (aoSkeletonNormalizeNormals); // @size $01
  TOSWActorOptions = set of TOSWActorOption; // @size $01
  TOSWActor = class;

  TActorAnimationReference = (aarMorph, aarSkeleton, aarNone, aarTransform); // @size $01
  TActorFrameInterpolation = (afpNone, afpLinear, afpSkin, afpLSkin); // @size $01
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward, aamExternal); // @size $01
  TActorAnimation = class(TCollectionItem) // @size $1C
  public
    FName: AnsiString; // @offset $0C
    FStartFrame: Integer; // @offset $10
    FEndFrame: Integer; // @offset $14
    FReference: TActorAnimationReference; // @offset $18
    constructor Create(Collection: TCollection); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure Assign(Source: TPersistent); override; // @unbound
    function GetDisplayName: AnsiString; override; // @unbound
    function FrameCount: Integer; // @unbound
    procedure SetStartFrame(const Val: Integer); // @unbound
    procedure SetEndFrame(const Val: Integer); // @unbound
    procedure SetReference(Val: TActorAnimationReference); // @unbound
    procedure SetAsString(const Val: AnsiString); // @unbound
    function GetAsString: AnsiString; // @unbound
    function OwnerActor: TOSWActor; // @unbound
    procedure MakeSkeletalTranslationStatic; // @unbound
    procedure MakeSkeletalRotationDelta; // @unbound
    property AsString: AnsiString read GetAsString write SetAsString;
  published
    property Name: AnsiString read FName write FName;
    property StartFrame: Integer read FStartFrame write SetStartFrame;
    property EndFrame: Integer read FEndFrame write SetEndFrame;
    property Reference: TActorAnimationReference read FReference write SetReference default aarMorph;
  end;

  TActorAnimations = class(TCollection) // @size $1C
  public
    FOwner: TOSWActor; // @offset $18
    constructor Create(AOwner: TOSWActor); // @unbound
    function GetOwner: TPersistent; override; // @unbound
    procedure SetItems(Index: Integer; const Val: TActorAnimation); // @unbound
    function GetItems(Index: Integer): TActorAnimation; // @unbound
    function Last: TActorAnimation; // @unbound
    function Add: TActorAnimation; // @unbound
    function FindItemID(ID: Integer): TActorAnimation; // @unbound
    function FindName(const AName: AnsiString): TActorAnimation; // @unbound
    function FindFrame(AFrame: Integer; AReference: TActorAnimationReference): TActorAnimation; // @unbound
    procedure SetToStrings(AStrings: TStrings); // @unbound
    procedure SaveToStream(AStream: TStream); // @unbound
    procedure LoadFromStream(AStream: TStream); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    property Items[Index: Integer]: TActorAnimation read GetItems write SetItems; default;
  end;

  TOSWBaseAnimationControler = class(TComponent) // @size $38
  public
    FEnabled: Boolean; // @offset $30
    FActor: TOSWActor; // @offset $34
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @unbound
    procedure SetEnabled(const Val: Boolean); // @unbound
    procedure SetActor(const Val: TOSWActor); // @unbound
    procedure DoChange; virtual; // @unbound
    function Apply(var LerpInfo: TBlendedLerpInfo): Boolean; virtual; // @unbound
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property Actor: TOSWActor read FActor write SetActor;
  end;

  TOSWAnimationControler = class(TOSWBaseAnimationControler) // @size $40
  public
    FAnimationName: AnsiString; // @offset $38
    FRatio: Single; // @offset $3C
    procedure DoChange; override; // @unbound
    procedure SetAnimationName(const Val: AnsiString); // @unbound
    procedure SetRatio(const Val: Single); // @unbound
    function Apply(var LerpInfo: TBlendedLerpInfo): Boolean; override; // @unbound
  published
    property AnimationName: AnsiString read FAnimationName write SetAnimationName;
    property Ratio: Single read FRatio write SetRatio;
  end;

  TOSWActor = class(TOSWBaseMesh) // @size $128
  public
    procedure Assign(Source: TPersistent); override; // @unbound
    procedure SetCurrentFrame(val : Integer); // @unbound
    procedure SetStartFrame(val : Integer); // @unbound
    procedure SetEndFrame(val : Integer); // @unbound
    procedure SetReference(val : TActorAnimationReference); // @unbound
    procedure SetAnimations(const val : TActorAnimations); // @unbound
    function StoreAnimations : Boolean; // @unbound
    procedure SetOptions(const val : TOSWActorOptions); // @unbound
    function NextFrameIndex : Integer; // @unbound
    procedure NextFrame(nbSteps : Integer = 1); // @unbound
    procedure PrevFrame(nbSteps : Integer = 1); // @unbound
    procedure BuildList(var rci : TRenderContextInfo); override; // @unbound
    procedure PrepareMesh; override; // @unbound
    procedure PrepareBuildList(var mrci : TRenderContextInfo); override; // @unbound
    function FrameCount : Integer; // @unbound
    procedure DoProgress(const progressTime : TProgressTimes); override; // @unbound
    procedure LoadFromStream(const fileName : AnsiString; aStream : TStream); override; // @unbound
    procedure SwitchToAnimation(const animationName : AnsiString; smooth : Boolean = False); overload; // @unbound
    procedure SwitchToAnimation(animationIndex : Integer; smooth : Boolean = False); overload; // @unbound
    procedure SwitchToAnimation(anAnimation : TActorAnimation; smooth : Boolean = False); overload; // @unbound
    function CurrentAnimation : AnsiString; // @unbound
    procedure Synchronize(referenceActor : TOSWActor); // @unbound
  public
    FStartFrame: Integer; // @offset $DC
    FEndFrame: Integer; // @offset $E0
    FReference: TActorAnimationReference; // @offset $E4
    FCurrentFrame: Integer; // @offset $E8
    FCurrentFrameDelta: Single; // @offset $EC
    FFrameInterpolation: TActorFrameInterpolation; // @offset $F0
    FInterval: Integer; // @offset $F4
    FAnimationMode: TActorAnimationMode; // @offset $F8
    FOnFrameChanged: TNotifyEvent; // @offset $100
    FOnEndFrameReached: TNotifyEvent; // @offset $108
    FOnStartFrameReached: TNotifyEvent; // @offset $110
    FAnimations: TActorAnimations; // @offset $118
    FTargetSmoothAnimation: TActorAnimation; // @offset $11C
    FControlers: TList; // @offset $120
    FOptions: TOSWActorOptions; // @offset $124
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure RegisterControler(AControler: TOSWBaseAnimationControler); // @unbound
    procedure UnRegisterControler(AControler: TOSWBaseAnimationControler); // @unbound
  published
    property StartFrame: Integer read FStartFrame write SetStartFrame default 0;
    property EndFrame: Integer read FEndFrame write SetEndFrame default 0;
    property Reference: TActorAnimationReference read FReference write FReference default aarMorph;
    property CurrentFrame: Integer read FCurrentFrame write SetCurrentFrame default 0;
    property CurrentFrameDelta: Single read FCurrentFrameDelta write FCurrentFrameDelta;
    property FrameInterpolation: TActorFrameInterpolation read FFrameInterpolation write FFrameInterpolation default afpLinear;
    property AnimationMode: TActorAnimationMode read FAnimationMode write FAnimationMode default aamNone;
    property Interval: Integer read FInterval write FInterval;
    property Options: TOSWActorOptions read FOptions write SetOptions default [aoSkeletonNormalizeNormals];
    property OnFrameChanged: TNotifyEvent read FOnFrameChanged write FOnFrameChanged;
    property OnEndFrameReached: TNotifyEvent read FOnEndFrameReached write FOnEndFrameReached;
    property OnStartFrameReached: TNotifyEvent read FOnStartFrameReached write FOnStartFrameReached;
    property Animations: TActorAnimations read FAnimations write SetAnimations stored StoreAnimations;
    property AutoCentering;
    property MaterialLibrary;
    property LightmapLibrary;
    property UseMeshMaterials;
    property NormalsOrientation;
    property OverlaySkeleton;
  end;

  TVectorFileFormat = class(TObject) // @size $14
  public
    FileClass: TVectorFileClass; // @offset $04
    Extension: AnsiString; // @offset $08
    Description: AnsiString; // @offset $0C
    DescriptionID: Integer; // @offset $10
  end;

  TVectorFileFormatsList = class(TPersistentObjectList) // @size $1C
  public
    procedure Remove(AClass: TVectorFileClass); // @unbound
    procedure BuildFilterStrings( vectorFileClass : TVectorFileClass; var descriptions, filters : AnsiString; formatsThatCanBeOpened : Boolean = True; formatsThatCanBeSaved : Boolean = False); // @unbound
    function FindExtByIndex(index : Integer; formatsThatCanBeOpened : Boolean = True; formatsThatCanBeSaved : Boolean = False) : AnsiString; // @unbound
  public
    destructor Destroy; override; // @addr $4F70DC
    function FindExt(Ext: AnsiString): TVectorFileClass; // @addr $4F7194
    function FindFromFileName(const FileName: AnsiString): TVectorFileClass; // @addr $4F722C
    procedure Add(const Extension, Description: AnsiString; DescriptionID: Integer; FileClass: TVectorFileClass); overload; // @addr $4F7108 @identity AddFormat
  end;

function VectorFileFormatsFilter : AnsiString; // @unbound
function VectorFileFormatsSaveFilter : AnsiString; // @unbound
procedure UnregisterVectorFileClass(AClass: TVectorFileClass); // @unbound
function VectorFileFormatExtensionByIndex(index : Integer) : AnsiString; // @unbound
function GetTBNIntegerList: TIntegerList; // @unbound
function GetVectorFileFormats: TVectorFileFormatsList; // @addr $4F7094
procedure RegisterVectorFileFormat(const Extension, Description: AnsiString; FileClass: TVectorFileClass); // @addr $4F70B4

function CompareMaterials(Item1, Item2: TObject): Integer; // @addr $509130

var
  vOSWVectorFileObjectsAllocateMaterials: Boolean = True; // @addr $8F5C68 @indirect $8FBEE8

  vSkinnedMeshesCount: Integer = 0; // @addr $8F5C6C
  vSkinnedMeshesLerpCount: Integer = 0; // @addr $8F5C70
  vSkinnedMeshesBlendCount: Integer = 0; // @addr $8F5C74
  vSkinnedMeshesLerpBlendCount: Integer = 0; // @addr $8F5C78
  vBonesCount: Integer = 0; // @addr $8F5C7C
  vGPUSkinnedMeshesCount: Integer = 0; // @addr $8F5C80
  vGPUSkinnedMeshesLerpCount: Integer = 0; // @addr $8F5C84
  vGPUBonesCount: Integer = 0; // @addr $8F5C88

implementation
// @unit-initialization $50A148
// @unit-finalization $50A0EC

uses OSWCrossPlatform, OSWBaseMeshSilhouette, OSWXOpenGL, OSWOpenGL, OSWStrings, SysUtils, OSWMeshUtils,
  OSWUtils, StrUtils{$IFDEF FPC}, RTLConsts{$ENDIF};

var
  NextRenderGroupID: Integer = 1; // @addr $8F5C8C

type
  EInvalidVectorFile = class(Exception);

const
  MeshListExtentHigh: Single = 1E30; // @addr $8F5C90
  MeshListExtentLow: Single = -1E30; // @addr $8F5C94
  SkinnedMeshExtentHigh: Single = 1E50; // @addr $8F5C98
  SkinnedMeshExtentLow: Single = -1E50; // @addr $8F5C9C
  FaceGroupPrimitiveModes: array[0..4] of Cardinal = (4, 5, 4, 6, 7); // @addr $8F5CA0
  BaseMeshExtentHigh: Single = 1E50; // @addr $8F5CB4
  BaseMeshExtentLow: Single = -1E50; // @addr $8F5CB8

var
  VectorFileFormats: TVectorFileFormatsList; // @addr $902EE8
  TBNIndices: TIntegerList; // @addr $902EEC

{ @routine $4F7094 GetVectorFileFormats }
function GetVectorFileFormats: TVectorFileFormatsList;
begin
  if VectorFileFormats = nil then
    VectorFileFormats := TVectorFileFormatsList.Create;
  Result := VectorFileFormats;
end;
{ @end $4F7094 }

function GetTBNIntegerList: TIntegerList;
begin
  if TBNIndices = nil then
  begin
    TBNIndices := TIntegerList.Create;
    TBNIndices.ReleaseOnClear := False;
  end;
  Result := TBNIndices;
end;

function VectorFileFormatsFilter : AnsiString;
var
   f : AnsiString;
begin
   GetVectorFileFormats.BuildFilterStrings(TVectorFile, Result, f);
end;

function VectorFileFormatsSaveFilter : AnsiString;
var
   f : AnsiString;
begin
   GetVectorFileFormats.BuildFilterStrings(TVectorFile, Result, f, False, True);
end;

{ @routine $4F70B4 RegisterVectorFileFormat }
procedure RegisterVectorFileFormat(const Extension, Description: AnsiString; FileClass: TVectorFileClass);
begin
  RegisterClass(TPersistentClass(FileClass));
  GetVectorFileFormats.Add(Extension, Description, 0, FileClass);
end;
{ @end $4F70B4 }

procedure UnregisterVectorFileClass(AClass: TVectorFileClass);
begin
	if Assigned(VectorFileFormats) then
		VectorFileFormats.Remove(AClass);
end;

function VectorFileFormatExtensionByIndex(index : Integer) : AnsiString;
begin
   Result:=GetVectorFileFormats.FindExtByIndex(index);
end;

{ @routine $4F70DC TVectorFileFormatsList_Destroy }
destructor TVectorFileFormatsList.Destroy;
begin
  Clean;
  inherited;
end;
{ @end $4F70DC }

{ @routine $4F7108 TVectorFileFormatsList_AddFormat }
procedure TVectorFileFormatsList.Add(const Extension, Description: AnsiString;
  DescriptionID: Integer; FileClass: TVectorFileClass); // @identity AddFormat
var
  Entry: TVectorFileFormat;
begin
  Entry := TVectorFileFormat.Create;
  Entry.Extension := AnsiLowerCase(Extension);
  Entry.FileClass := FileClass;
  Entry.Description := Description;
  Entry.DescriptionID := DescriptionID;
  inherited Add(Entry);
end;
{ @end $4F7108 }

{ @routine $4F7194 TVectorFileFormatsList_FindExt }
function TVectorFileFormatsList.FindExt(Ext: AnsiString): TVectorFileClass;
var
  Index: Integer;
begin
  Ext := AnsiLowerCase(Ext);
  for Index := Count - 1 downto 0 do
    with TVectorFileFormat(Items[Index]) do
      if Extension = Ext then
      begin
        Result := FileClass;
        Exit;
      end;
  Result := nil;
end;
{ @end $4F7194 }

{ @routine $4F722C TVectorFileFormatsList_FindFromFileName }
function TVectorFileFormatsList.FindFromFileName(const FileName: AnsiString): TVectorFileClass;
var
  Extension: AnsiString;
begin
  Extension := ExtractFileExt(FileName);
  System.Delete(Extension, 1, 1);
  Result := FindExt(Extension);
  if not Assigned(Result) then
    raise EInvalidVectorFile.CreateFmt(oswsUnknownExtension,
      [Extension, 'OSWFile' + UpperCase(Extension)]);
end;
{ @end $4F722C }

procedure TVectorFileFormatsList.Remove(AClass: TVectorFileClass);
var
   i : Integer;
begin
   for i:=Count-1 downto 0 do begin
      if TVectorFileFormat(Items[i]).FileClass.InheritsFrom(AClass) then
         DeleteAndFree(i);
   end;
end;

procedure TVectorFileFormatsList.BuildFilterStrings(
                                       vectorFileClass : TVectorFileClass;
                                       var descriptions, filters : AnsiString;
                                       formatsThatCanBeOpened : Boolean;
                                       formatsThatCanBeSaved : Boolean);
var
   k, i : Integer;
   p : TVectorFileFormat;
begin
   descriptions:='';
   filters:='';
   k:=0;
   for i:=0 to Count-1 do begin
      p:=TVectorFileFormat(Items[i]);
      if     p.FileClass.InheritsFrom(vectorFileClass) and (p.Extension<>'')
         and (   (formatsThatCanBeOpened and (dfcRead in p.FileClass.Capabilities))
              or (formatsThatCanBeSaved and (dfcWrite in p.FileClass.Capabilities))) then begin
         with p do begin
            if k<>0 then begin
               descriptions:=descriptions+'|';
               filters:=filters+';';
            end;
            if (Description='') and (DescriptionID<>0) then
               Description:=LoadStr(DescriptionID);
            FmtStr(descriptions, '%s%s (*.%s)|*.%2:s',
                   [descriptions, Description, Extension]);
            filters:=filters+'*.'+Extension;
            Inc(k);
         end;
      end;
   end;
   if (k>1) and (not formatsThatCanBeSaved) then
      FmtStr(descriptions, '%s (%s)|%1:s|%s',
             [{$IFDEF FPC}sAllFilter{$ELSE}OSWAllFilter{$ENDIF}, filters, descriptions]);
end;

function TVectorFileFormatsList.FindExtByIndex(index : Integer;
                                       formatsThatCanBeOpened : Boolean;
                                       formatsThatCanBeSaved : Boolean) : AnsiString;
var
   i : Integer;
   p : TVectorFileFormat;
begin
   Result:='';
   if index>0 then begin
      for i:=0 to Count-1 do begin
         p:=TVectorFileFormat(Items[i]);
         if    (formatsThatCanBeOpened and (dfcRead in p.FileClass.Capabilities))
            or (formatsThatCanBeSaved and (dfcWrite in p.FileClass.Capabilities)) then begin
            if index=1 then begin
               Result:=p.Extension;
               Break;
            end else Dec(index);
         end;
      end;
   end;
end;

{ @routine $4F7318 TBaseMeshObject_Create }
constructor TBaseMeshObject.Create;
begin
   Vertices:=TAffineVectorList.Create;
   Normals:=TAffineVectorList.Create;
   Visible:=True;
   ExtentMin:=NullVector;
   ExtentMax:=NullVector;
   inherited Create;
end;
{ @end $4F7318 }

{ @routine $4F739C TBaseMeshObject_Destroy }
destructor TBaseMeshObject.Destroy;
begin
   Normals.Free;
   Vertices.Free;
   inherited;
end;
{ @end $4F739C }

{ @routine $4F73D4 TBaseMeshObject_WriteToFiler }
procedure TBaseMeshObject.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(1);
      WriteString(Name);
      Vertices.WriteToFiler(writer);
      Normals.WriteToFiler(writer);
      WriteBoolean(Visible);
   end;
end;
{ @end $4F73D4 }

{ @routine $4F741C TBaseMeshObject_ReadFromFiler }
procedure TBaseMeshObject.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion in [0..1] then with reader do begin
      Name:=ReadString;
      Vertices.ReadFromFiler(reader);
      Normals.ReadFromFiler(reader);
      if archiveVersion>=1 then
         Visible:=ReadBoolean
      else Visible:=True;
   end else RaiseFilerException(archiveVersion);
end;
{ @end $4F741C }

{ @routine $4F74BC TBaseMeshObject_Clear }
procedure TBaseMeshObject.Clear;
begin
   Normals.Clear;
   Vertices.Clear;
end;
{ @end $4F74BC }

{ @routine $4F74D4 TBaseMeshObject_GetExtents }
procedure TBaseMeshObject.GetExtents(var Minimum, Maximum: TAffineVector);
begin
  Vertices.GetExtents(Minimum, Maximum);
end;
{ @end $4F74D4 }

{ @routine $4F74E0 TBaseMeshObject_CalculateExtents }
procedure TBaseMeshObject.CalculateExtents;
begin
  if VectorEquals(ExtentMin, ExtentMax) and VectorEquals(ExtentMin, NullVector) then
    GetExtents(ExtentMin, ExtentMax);
end;
{ @end $4F74E0 }

procedure TBaseMeshObject.ResetExtents;
begin
  ExtentMin := NullVector;
  ExtentMax := NullVector;
end;

{ @routine $4F7514 TBaseMeshObject_ContributeToBarycenter }
procedure TBaseMeshObject.ContributeToBarycenter(var currentSum : TAffineVector;
                                                 var nb : Integer);
begin
   AddVector(currentSum, Vertices.Sum);
   nb:=nb+Vertices.Count;
end;
{ @end $4F7514 }

{ @routine $4F7544 TBaseMeshObject_Translate }
procedure TBaseMeshObject.Translate(const Delta: TAffineVector);
begin
  Vertices.Translate(Delta);
end;
{ @end $4F7544 }

{ @routine $4F75BC TBaseMeshObject_BuildNormals }
procedure TBaseMeshObject.BuildNormals(vertexIndices : TIntegerList; mode : TMeshObjectMode;
                                       normalIndices : TIntegerList);
var
   i, base : Integer;
   n : TAffineVector;
   newNormals : TIntegerList;

   // @nested $4F7554 TranslateNewNormal
   function TranslateNewNormal(vertexIndex : Integer; const delta :
       TAffineVector): Integer; // @addr $4F7554
   var
      pv : PAffineVector;
   begin
      result := newNormals[vertexIndex];
      if result < base then begin
         result := Normals.Add(NullVector);
         newNormals[vertexIndex]:=result;
      end;
      pv:=@Normals.Data[result];
      AddVector(pv^, delta);
   end;

begin
   if not Assigned(normalIndices) then begin

      Normals.Clear;
      Normals.SetCount(Vertices.Count);
      case mode of
         momTriangles : begin
            i:=0; while i<=vertexIndices.Count-3 do with Normals do begin
               with Vertices do begin
                  CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                  Items[vertexIndices[i+2]], n);
               end;
               with Normals do begin
                  TranslateItem(vertexIndices[i+0], n);
                  TranslateItem(vertexIndices[i+1], n);
                  TranslateItem(vertexIndices[i+2], n);
               end;
               Inc(i, 3);
            end;
         end;
         momTriangleStrip : begin
            i:=0; while i<=vertexIndices.Count-3 do with Normals do begin
               with Vertices do begin
                  if (i and 1)=0 then
                     CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                     Items[vertexIndices[i+2]], n)
                  else CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+2]],
                                       Items[vertexIndices[i+1]], n);
               end;
               with Normals do begin
                  TranslateItem(vertexIndices[i+0], n);
                  TranslateItem(vertexIndices[i+1], n);
                  TranslateItem(vertexIndices[i+2], n);
               end;
               Inc(i, 1);
            end;
         end;
      end;
      Normals.NormalizeNaN;
   end else begin

      base:=Normals.Count;
      newNormals:=TIntegerList.Create;
      newNormals.AddSerie(-1, 0, Vertices.Count);
      case mode of
         momTriangles : begin
            i:=0; while i<=vertexIndices.Count-3 do begin
               with Vertices do begin
                  CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                  Items[vertexIndices[i+2]], n);
               end;
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+0], n));
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+1], n));
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+2], n));
               Inc(i, 3);
            end;
         end;
         momTriangleStrip : begin
            i:=0; while i<=vertexIndices.Count-3 do begin
               with Vertices do begin
                  if (i and 1)=0 then
                     CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                     Items[vertexIndices[i+2]], n)
                  else CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+2]],
                                       Items[vertexIndices[i+1]], n);
               end;
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+0], n));
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+1], n));
               normalIndices.Add(TranslateNewNormal(vertexIndices[i+2], n));
               Inc(i, 1);
            end;
         end;
      end;
      for i:=base to Normals.Count-1 do
         NormalizeVector(Normals.Data^[i]);
      newNormals.Free;
   end;
end;
{ @end $4F75BC }

{ @routine $4F7A74 TBaseMeshObject_ExtractTriangles }
function TBaseMeshObject.ExtractTriangles(texCoords : TAffineVectorList;
                                          normals : TAffineVectorList) : TAffineVectorList;
begin
   Result:=TAffineVectorList.Create;
   if (Vertices.Count mod 3)=0 then begin
      Result.Assign(Vertices);
      if Assigned(normals) then
         normals.Assign(Self.Normals);
   end;
end;
{ @end $4F7A74 }

{ @routine $4F7ABC TBaseMeshObject_SetVertices }
procedure TBaseMeshObject.SetVertices(const Value : TAffineVectorList);
begin
   Vertices.Assign(Value);
end;
{ @end $4F7ABC }

{ @routine $4F7AC8 TBaseMeshObject_SetNormals }
procedure TBaseMeshObject.SetNormals(const Value : TAffineVectorList);
begin
   Normals.Assign(Value);
end;
{ @end $4F7AC8 }

{ @routine $4F7AD4 TSkeletonFrame_CreateOwned }
constructor TSkeletonFrame.CreateOwned(aOwner : TSkeletonFrameList);
begin
   Owner:=aOwner;
   if Assigned(aOwner) then
      aOwner.Add(Self);
   Create;
end;
{ @end $4F7AD4 }

{ @routine $4F7B1C TSkeletonFrame_Create }
constructor TSkeletonFrame.Create;
begin
	inherited Create;
   Positions:=TAffineVectorList.Create;
   Rotations:=TAffineVectorList.Create;
   Quaternions:=TQuaternionList.Create;
   TransformMode:=sftRotation;
end;
{ @end $4F7B1C }

{ @routine $4F7B84 TSkeletonFrame_Destroy }
destructor TSkeletonFrame.Destroy;
begin
   FlushLocalMatrixList;
   Rotations.Free;
   Positions.Free;
   Quaternions.Free;
	inherited Destroy;
end;
{ @end $4F7B84 }

{ @routine $4F7BC8 TSkeletonFrame_WriteToFiler }
procedure TSkeletonFrame.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(1);
      WriteString(Name);
      Positions.WriteToFiler(writer);
      Rotations.WriteToFiler(writer);
      Quaternions.WriteToFiler(writer);
      WriteInteger(Ord(TransformMode));
   end;
end;
{ @end $4F7BC8 }

{ @routine $4F7C1C TSkeletonFrame_ReadFromFiler }
procedure TSkeletonFrame.ReadFromFiler(reader : TVirtualReader);
var
	archiveVersion : integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
	if (archiveVersion=0) or (archiveVersion=1) then with reader do begin
      Name:=ReadString;
      Positions.ReadFromFiler(reader);
      Rotations.ReadFromFiler(reader);
      if (archiveVersion=1) then begin
        Quaternions.ReadFromFiler(reader);
        TransformMode:=TSkeletonFrameTransform(ReadInteger);
      end;
	end else RaiseFilerException(archiveVersion);
   FlushLocalMatrixList;
end;
{ @end $4F7C1C }

procedure TSkeletonFrame.SetPosition(const val : TAffineVectorList);
begin
   Positions.Assign(val);
end;

procedure TSkeletonFrame.SetRotation(const val : TAffineVectorList);
begin
   Rotations.Assign(val);
end;

procedure TSkeletonFrame.SetQuaternion(const val : TQuaternionList);
begin
   Quaternions.Assign(val);
end;

{ @routine $4F7CC8 TSkeletonFrame_LocalMatrixList }
function TSkeletonFrame.LocalMatrixList : PMatrixArray;
var
   i : Integer;
   s, c : Single;
   mat, rmat : TMatrix;
   quat : TQuaternion;
begin
   if not Assigned(FLocalMatrixList) then begin
      case TransformMode of
         sftRotation : begin
            FLocalMatrixList:=AllocMem(SizeOf(TMatrix)*Rotations.Count);
            for i:=0 to Rotations.Count-1 do begin
               if Rotations[i][0]<>0 then begin
                  OSWGeometry.SinCos(Rotations[i][0], s, c);
                  mat:=CreateRotationMatrixX(s, c);
               end else mat:=IdentityHmgMatrix;
               if Rotations[i][1]<>0 then begin
                  OSWGeometry.SinCos(Rotations[i][1], s, c);
                  rmat:=CreateRotationMatrixY(s, c);
                  mat:=MatrixMultiply(mat, rmat);
               end;
               if Rotations[i][2]<>0 then begin
                  OSWGeometry.SinCos(Rotations[i][2], s, c);
                  rmat:=CreateRotationMatrixZ(s, c);
                  mat:=MatrixMultiply(mat, rmat);
               end;
               mat[3][0]:=Positions[i][0];
               mat[3][1]:=Positions[i][1];
               mat[3][2]:=Positions[i][2];
               FLocalMatrixList^[i]:=mat;
            end;
         end;
         sftQuaternion : begin
            FLocalMatrixList:=AllocMem(SizeOf(TMatrix)*Quaternions.Count);
            for i:=0 to Quaternions.Count-1 do begin
               quat:=Quaternions[i];
               mat:=QuaternionToMatrix(quat);
               mat[3][0]:=Positions[i][0];
               mat[3][1]:=Positions[i][1];
               mat[3][2]:=Positions[i][2];
               mat[3][3]:=1;
               FLocalMatrixList^[i]:=mat;
            end;
         end;
      end;
   end;
   Result:=FLocalMatrixList;
end;
{ @end $4F7CC8 }

{ @routine $4F7FD4 TSkeletonFrame_FlushLocalMatrixList }
procedure TSkeletonFrame.FlushLocalMatrixList;
begin
   if Assigned(FLocalMatrixList) then begin
      FreeMem(FLocalMatrixList);
      FLocalMatrixList:=nil;
   end;
end;
{ @end $4F7FD4 }

procedure TSkeletonFrame.ConvertQuaternionsToRotations(KeepQuaternions : Boolean);
var
  i : integer;
  t : TTransformations;
  m : TMatrix;
begin
  Rotations.Clear;
  for i:=0 to Quaternions.Count-1 do begin
    m:=QuaternionToMatrix(Quaternions[i]);
    if MatrixDecompose(m,t) then
      Rotations.Add(t[ttRotateX],t[ttRotateY],t[ttRotateZ])
    else
      Rotations.Add(NullVector);
  end;
  if not KeepQuaternions then
    Quaternions.Clear;
end;

procedure TSkeletonFrame.ConvertRotationsToQuaternions(KeepRotations : Boolean);
var
  i : integer;
  mat,rmat : TMatrix;
  s,c : Single;
begin
  Quaternions.Clear;
  for i:= 0 to Rotations.Count-1 do begin
    mat:=IdentityHmgMatrix;
    SinCos(Rotations[i][0], s, c);
    rmat:=CreateRotationMatrixX(s, c);
    mat:=MatrixMultiply(mat, rmat);
    SinCos(Rotations[i][1], s, c);
    rmat:=CreateRotationMatrixY(s, c);
    mat:=MatrixMultiply(mat, rmat);
    SinCos(Rotations[i][2], s, c);
    rmat:=CreateRotationMatrixZ(s, c);
    mat:=MatrixMultiply(mat, rmat);
    Quaternions.Add(QuaternionFromMatrix(mat));
  end;
  if not KeepRotations then
    Rotations.Clear;
end;

{ @routine $4F7FEC TSkeletonFrame_SkeletonClear }
procedure TSkeletonFrame.SkeletonClear;
begin
  Quaternions.Clear;
  Rotations.Clear;
  Positions.Clear;
  FlushLocalMatrixList;
end;
{ @end $4F7FEC }

{ @routine $4F8010 TSkeletonFrame_SkeletonCount }
function TSkeletonFrame.SkeletonCount: Integer;
begin
  if TransformMode = sftRotation then
    Result := Rotations.Count
  else
    Result := Quaternions.Count;
end;
{ @end $4F8010 }

{ @routine $4F8024 TSkeletonFrame_SetAsStrings }
procedure TSkeletonFrame.SetAsStrings(Lines: TStrings);
var
  Last, First: Integer;
  Line: AnsiString;
  Frame: Integer;
  Position: TAffineVector;
  Rotation: TVector;
begin
  TransformMode := sftQuaternion;
  SkeletonClear;
  try
    for Frame := 0 to Lines.Count div 2 - 1 do
    begin
      Position := NullVector;
      Line := Lines[Frame * 2];
      First := 1;
      Last := PosEx(' ', Line, First);
      if Last > 0 then
      begin
        Position[0] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Position[1] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := Length(Line);
        Position[2] := OSWUtils.StrToFloatDef(Copy(Line, First, Last), 0);
      end;
      Positions.Add(Position);

      Rotation := NullHmgVector;
      Line := Lines[Frame * 2 + 1];
      First := 1;
      Last := PosEx(' ', Line, First);
      if Last > 0 then
      begin
        Rotation[0] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Rotation[1] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Rotation[2] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := Length(Line);
        Rotation[3] := OSWUtils.StrToFloatDef(Copy(Line, First, Last), 0);
      end;
      Quaternions.Add(-Rotation[0], -Rotation[1], -Rotation[2], Rotation[3]);
    end;
  finally
  end;
end;
{ @end $4F8024 }

function TSkeletonFrame.GetAsStrings: TStrings;
var
  I: Integer;
  Unused: Single;
  Position: TAffineVector;
  Rotation: TQuaternion;
begin
  Result := TStringList.Create;
  for I := 0 to SkeletonCount - 1 do
  begin
    Position := Positions.Get(I);
    Result.Add(Format('%g %g %g', [Position[0], Position[1], Position[2]]));
    Rotation := Quaternions.Get(I);
    Result.Add(Format('%g %g %g %g', [Rotation.ImagPart[0], Rotation.ImagPart[1], Rotation.ImagPart[2], Rotation.RealPart]));
  end;
end;

procedure TSkeletonFrame.AddStrings(Lines: TStrings);
var
  Last, First: Integer;
  Line: AnsiString;
  Frame: Integer;
  Position: TAffineVector;
  Rotation: TVector;
begin
  try
    for Frame := 0 to Lines.Count div 2 - 1 do
    begin
      Position := NullVector;
      Line := Lines[Frame * 2];
      First := 1;
      Last := PosEx(' ', Line, First);
      if Last > 0 then
      begin
        Position[0] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Position[1] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := Length(Line);
        Position[2] := OSWUtils.StrToFloatDef(Copy(Line, First, Last), 0);
      end;
      Positions.Add(Position);

      Rotation := NullHmgVector;
      Line := Lines[Frame * 2 + 1];
      First := 1;
      Last := PosEx(' ', Line, First);
      if Last > 0 then
      begin
        Rotation[0] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Rotation[1] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := PosEx(' ', Line, First);
        Rotation[2] := OSWUtils.StrToFloatDef(Copy(Line, First, Last - First), 0);
        First := Last + 1;
        Last := Length(Line);
        Rotation[3] := OSWUtils.StrToFloatDef(Copy(Line, First, Last), 0);
      end;
      Quaternions.Add(-Rotation[0], -Rotation[1], -Rotation[2], Rotation[3]);
    end;
  finally
  end;
end;

{ @routine $4F8308 TSkeletonFrameList_CreateOwned }
constructor TSkeletonFrameList.CreateOwned(AOwner : TPersistent);
begin
   Owner:=AOwner;
   Create;
end;
{ @end $4F8308 }

{ @routine $4F8340 TSkeletonFrameList_Destroy }
destructor TSkeletonFrameList.Destroy;
begin
   Clear;
   inherited;
end;
{ @end $4F8340 }

{ @routine $4F836C TSkeletonFrameList_ReadFromFiler }
procedure TSkeletonFrameList.ReadFromFiler(reader : TVirtualReader);
var
   i : Integer;
begin
   inherited;
   for i:=0 to Count-1 do Items[i].Owner:=Self;
end;
{ @end $4F836C }

{ @routine $4F8398 TSkeletonFrameList_Clear }
procedure TSkeletonFrameList.Clear;
var
   i : Integer;
begin
   for i:=0 to Count-1 do with Items[i] do begin
      Owner:=nil;
      Free;
   end;
   inherited Clear;
end;
{ @end $4F8398 }

function TSkeletonFrameList.GetInterpolatedMatrixQ(BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single): TMatrix;
var Matrices: PMatrixArray;
begin
  Matrices := GetSkeletonFrame(BoneIndex).LocalMatrixList;
  MatrixLerp(Matrices^[FirstFrame], Matrices^[LastFrame], Delta, Result);
end;

function TSkeletonFrameList.GetInterpolatedMatrixR(BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single): TMatrix;
var
  Position, Rotation: TAffineVector;
  S, C: Single;
  Rot: TMatrix;
begin
  with GetSkeletonFrame(BoneIndex) do
  begin
    Position := VectorLerp(Positions[FirstFrame], Positions[LastFrame], Delta);
    Rotation := VectorAngleLerp(Rotations[FirstFrame], Rotations[LastFrame], Delta);
  end;
  if Rotation[0] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[0], S, C);
    Result := CreateRotationMatrixX(S, C);
  end
  else Result := IdentityHmgMatrix;
  if Rotation[1] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[1], S, C);
    Rot := CreateRotationMatrixY(S, C);
    Result := MatrixMultiply(Result, Rot);
  end;
  if Rotation[2] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[2], S, C);
    Rot := CreateRotationMatrixZ(S, C);
    Result := MatrixMultiply(Result, Rot);
  end;
  Result[3][0] := Position[0];
  Result[3][1] := Position[1];
  Result[3][2] := Position[2];
end;

{ @routine $4F83CC TSkeletonFrameList_InterpolatedMatrixQ }
procedure TSkeletonFrameList.InterpolatedMatrixQ(var Dest: TMatrix; BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single);
var
  Matrices: PMatrixArray;
begin
  with GetSkeletonFrame(BoneIndex) do Matrices := LocalMatrixList;
  MatrixLerp(Matrices^[FirstFrame], Matrices^[LastFrame], Delta, Dest);
end;
{ @end $4F83CC }

procedure TSkeletonFrameList.InterpolatedMatrixR(var Dest: TMatrix; BoneIndex, FirstFrame, LastFrame: Integer; Delta: Single);
var
  Position, Rotation: TAffineVector;
  S, C: Single;
  Rot: TMatrix;
begin
  with GetSkeletonFrame(BoneIndex) do
  begin
    Position := VectorLerp(Positions[FirstFrame], Positions[LastFrame], Delta);
    Rotation := VectorAngleLerp(Rotations[FirstFrame], Rotations[LastFrame], Delta);
  end;
  if Rotation[0] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[0], S, C);
    Dest := CreateRotationMatrixX(S, C);
  end
  else Dest := IdentityHmgMatrix;
  if Rotation[1] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[1], S, C);
    Rot := CreateRotationMatrixY(S, C);
    Dest := MatrixMultiply(Dest, Rot);
  end;
  if Rotation[2] <> 0 then
  begin
    OSWGeometry.SinCos(Rotation[2], S, C);
    Rot := CreateRotationMatrixZ(S, C);
    Dest := MatrixMultiply(Dest, Rot);
  end;
  Dest[3][0] := Position[0];
  Dest[3][1] := Position[1];
  Dest[3][2] := Position[2];
end;

{ @routine $4F8404 TSkeletonFrameList_GetSkeletonFrame }
function TSkeletonFrameList.GetSkeletonFrame(Index: Integer): TSkeletonFrame;
begin
   Result:=TSkeletonFrame(List^[Index]);
end;
{ @end $4F8404 }

procedure TSkeletonFrameList.ConvertQuaternionsToRotations(KeepQuaternions : Boolean; SetTransformMode : Boolean);
var
  i : integer;
begin
  for i:=0 to Count-1 do begin
    Items[i].ConvertQuaternionsToRotations(KeepQuaternions);
    if SetTransformMode then
      Items[i].TransformMode:=sftRotation;
  end;
end;

procedure TSkeletonFrameList.ConvertRotationsToQuaternions(KeepRotations : Boolean; SetTransformMode : Boolean);
var
  i : integer;
begin
  for i:=0 to Count-1 do begin
    Items[i].ConvertRotationsToQuaternions(KeepRotations);
    if SetTransformMode then
      Items[i].TransformMode:=sftQuaternion;
  end;
end;

{ @routine $4F840C TSkeletonBoneList_CreateOwned }
constructor TSkeletonBoneList.CreateOwned(AOwner: TSkeleton);
begin
  Skeleton := AOwner;
  Create;
end;
{ @end $4F840C }

{ @routine $4F8444 TSkeletonBoneList_Create }
constructor TSkeletonBoneList.Create;
begin
  inherited Create;
  GlobalMatrix := IdentityHmgMatrix;
end;
{ @end $4F8444 }

{ @routine $4F8490 TSkeletonBoneList_Destroy }
destructor TSkeletonBoneList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $4F8490 }

{ @routine $4F84BC TSkeletonBoneList_WriteToFiler }
procedure TSkeletonBoneList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;
{ @end $4F84BC }

{ @routine $4F84D4 TSkeletonBoneList_ReadFromFiler }
procedure TSkeletonBoneList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, Index: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    RaiseFilerException(ArchiveVersion);
  for Index := 0 to Count - 1 do
    Items[Index].Owner := Self;
end;
{ @end $4F84D4 }

{ @routine $4F8518 TSkeletonBoneList_AfterObjectCreatedByReader }
procedure TSkeletonBoneList.AfterObjectCreatedByReader(Sender: TObject);
begin
  with Sender as TSkeletonBone do
  begin
    Owner := Self;
    Skeleton := Self.Skeleton;
  end;
end;
{ @end $4F8518 }

{ @routine $4F8538 TSkeletonBoneList_GetSkeletonBone }
function TSkeletonBoneList.GetSkeletonBone(Index: Integer): TSkeletonBone;
begin
  Result := TSkeletonBone(FList^[Index]);
end;
{ @end $4F8538 }

{ @routine $4F8540 TSkeletonBoneList_BoneByID }
function TSkeletonBoneList.BoneByID(ID: Integer): TSkeletonBone;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to Count - 1 do
  begin
    Result := Items[Index].BoneByID(ID);
    if Assigned(Result) then
      Break;
  end;
end;
{ @end $4F8540 }

{ @routine $4F8574 TSkeletonBoneList_BoneByName }
function TSkeletonBoneList.BoneByName(const Name: AnsiString): TSkeletonBone;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to Count - 1 do
  begin
    Result := Items[Index].BoneByName(Name);
    if Assigned(Result) then
      Break;
  end;
end;
{ @end $4F8574 }

function TSkeletonBoneList.BoneCount : Integer;
var
   i : Integer;
begin
   Result:=1;
   for i:=0 to Count-1 do
      Inc(Result, Items[i].BoneCount);
end;

{ @routine $4F85A8 TSkeletonBoneList_PrepareGlobalMatrices }
procedure TSkeletonBoneList.PrepareGlobalMatrices;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
    Items[Index].PrepareGlobalMatrices;
end;
{ @end $4F85A8 }

{ @routine $4F85D0 TSkeletonRootBoneList_WriteToFiler }
procedure TSkeletonRootBoneList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;
{ @end $4F85D0 }

{ @routine $4F85E8 TSkeletonRootBoneList_ReadFromFiler }
procedure TSkeletonRootBoneList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, Index: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    RaiseFilerException(ArchiveVersion);
  for Index := 0 to Count - 1 do
    Items[Index].Owner := Self;
end;
{ @end $4F85E8 }

{ @routine $4F862C TSkeletonRootBoneList_BuildList }
procedure TSkeletonRootBoneList.BuildList(var RCI: TRenderContextInfo);
var
  I: Integer;
  LightingEnabled, ColorMaterialEnabled: Boolean;
  Color: TVector;
begin
  ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  glGetFloatv($B00, @Color);
  glColor3f(1, 1, 1);
  for I := 0 to Count - 1 do Items[I].BuildList(RCI);
  glColor4fv(@Color);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
end;
{ @end $4F862C }

constructor TSkeletonBone.CreateOwned(aOwner : TSkeletonBoneList);
begin
   Owner:=aOwner;
   aOwner.Add(Self);
   Skeleton:=aOwner.Skeleton;
	Create;
end;

{ @routine $4F86C8 TSkeletonBone_Create }
constructor TSkeletonBone.Create;
begin
  Color := $FFFFFFFF;
  inherited Create;
end;
{ @end $4F86C8 }

{ @routine $4F8704 TSkeletonBone_Destroy }
destructor TSkeletonBone.Destroy;
begin
  if Assigned(Owner) then
    Owner.Remove(Self);
  inherited Destroy;
end;
{ @end $4F8704 }

{ @routine $4F8738 TSkeletonBone_WriteToFiler }
procedure TSkeletonBone.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(Name);
  Writer.WriteInteger(BoneID);
  Writer.WriteInteger(Integer(Color));
end;
{ @end $4F8738 }

{ @routine $4F8774 TSkeletonBone_ReadFromFiler }
procedure TSkeletonBone.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, Index: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    Name := Reader.ReadString;
    BoneID := Reader.ReadInteger;
    Color := Cardinal(Reader.ReadInteger);
  end
  else
    RaiseFilerException(ArchiveVersion);
  for Index := 0 to Count - 1 do
    Items[Index].Owner := Self;
end;
{ @end $4F8774 }

{ @routine $4F88AC TSkeletonBone_BuildList }
procedure TSkeletonBone.BuildList(var RCI: TRenderContextInfo);
  // @nested $4F8814 IssueColor
  procedure IssueColor(Color: Cardinal); // @addr $4F8814
  begin
    glColor4f(OSWCrossPlatform.GetRValue(Color) / 255, OSWCrossPlatform.GetGValue(Color) / 255,
      OSWCrossPlatform.GetBValue(Color) / 255, ((Color shr 24) and $FF) / 255);
  end;

var
  I: Integer;
begin
  RCI.States.SetPointSize(5);
  glBegin(0);
  IssueColor(Color);
  glVertex3fv(@GlobalMatrix[3]);
  glEnd;
  RCI.States.SetPointSize(1);
  if Owner is TSkeletonBone then
  begin
    glBegin(1);
    glVertex3fv(@Owner.GlobalMatrix[3]);
    glVertex3fv(@GlobalMatrix[3]);
    glEnd;
  end;
  for I := 0 to Count - 1 do Items[I].BuildList(RCI);
end;
{ @end $4F88AC }

{ @routine $4F8944 TSkeletonBone_GetSkeletonBone }
function TSkeletonBone.GetSkeletonBone(Index: Integer): TSkeletonBone;
begin
  Result := TSkeletonBone(FList^[Index]);
end;
{ @end $4F8944 }

procedure TSkeletonBone.SetColor(const val : Cardinal);
begin
   Color:=val;
end;

{ @routine $4F894C TSkeletonBone_BoneByID }
function TSkeletonBone.BoneByID(ID: Integer): TSkeletonBone;
begin
  if BoneID = ID then
    Result := Self
  else
    Result := inherited BoneByID(ID);
end;
{ @end $4F894C }

{ @routine $4F8958 TSkeletonBone_BoneByName }
function TSkeletonBone.BoneByName(const Name: AnsiString): TSkeletonBone;
begin
  if Self.Name = Name then
    Result := Self
  else
    Result := inherited BoneByName(Name);
end;
{ @end $4F8958 }

{ @routine $4F897C TSkeletonBone_Clean }
procedure TSkeletonBone.Clean;
begin
  BoneID := 0;
  Name := '';
  inherited Clean;
end;
{ @end $4F897C }

{ @routine $4F8998 TSkeletonBone_PrepareGlobalMatrices }
procedure TSkeletonBone.PrepareGlobalMatrices;
begin
  GlobalMatrix := MatrixMultiply(Skeleton.GetCurrentFrame.LocalMatrixList^[BoneID], Owner.GlobalMatrix);
  inherited PrepareGlobalMatrices;
end;
{ @end $4F8998 }

constructor TSkeletonCollider.Create;
begin
   inherited;
   FLocalMatrix:=IdentityHMGMatrix;
   FGlobalMatrix:=IdentityHMGMatrix;
   FAutoUpdate:=True;
end;

constructor TSkeletonCollider.CreateOwned(AOwner: TSkeletonColliderList);
begin
   Create;
   Owner:=AOwner;
   if Assigned(Owner) then
      Owner.Add(Self);
end;

procedure TSkeletonCollider.WriteToFiler(writer: TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0); // Archive Version 0
      if Assigned(Bone) then
         WriteInteger(Bone.BoneID)
      else
         WriteInteger(-1);
      Write(FLocalMatrix,SizeOf(TMatrix));
   end;
end;

procedure TSkeletonCollider.ReadFromFiler(reader: TVirtualReader);
var
   archiveVersion : integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      BoneID:=ReadInteger;
      Read(FLocalMatrix,SizeOf(TMatrix));
   end else RaiseFilerException(archiveVersion);
end;

procedure TSkeletonCollider.AlignCollider;
var
   mat : TMatrix;
begin
   if Assigned(Bone) then begin
      if Owner.Owner is TSkeleton then
         if TSkeleton(Owner.Owner).Owner is TOSWBaseSceneObject then
            mat:=MatrixMultiply(Bone.GlobalMatrix,TOSWBaseSceneObject(TSkeleton(Owner.Owner).Owner).AbsoluteMatrix)
         else
            mat:=Bone.GlobalMatrix;
         MatrixMultiply(FLocalMatrix,mat,FGlobalMatrix);
   end else
      FGlobalMatrix:=FLocalMatrix;
end;

{ @routine $4F89E0 TSkeletonCollider_SetBone }
procedure TSkeletonCollider.SetBone(Value: TSkeletonBone);
begin
  if Value <> Bone then
    Bone := Value;
end;
{ @end $4F89E0 }

procedure TSkeletonCollider.SetLocalMatrix(const val: TMatrix);
begin
   FLocalMatrix:=val;
end;

{ @routine $4F89EC TSkeletonColliderList_CreateOwned }
constructor TSkeletonColliderList.CreateOwned(AOwner: TPersistent);
begin
  Create;
  Owner := AOwner;
end;
{ @end $4F89EC }

{ @routine $4F8A28 TSkeletonColliderList_Destroy }
destructor TSkeletonColliderList.Destroy;
begin
  Clear;
  inherited Destroy;
end;
{ @end $4F8A28 }

{ @routine $4F8A54 TSkeletonColliderList_GetSkeletonCollider }
function TSkeletonColliderList.GetSkeletonCollider(Index: Integer): TSkeletonCollider;
begin
  Result := TSkeletonCollider(inherited Get(Index));
end;
{ @end $4F8A54 }

{ @routine $4F8A68 TSkeletonColliderList_ReadFromFiler }
procedure TSkeletonColliderList.ReadFromFiler(Reader: TVirtualReader);
var
  Index: Integer;
begin
  inherited ReadFromFiler(Reader);
  for Index := 0 to Count - 1 do
  begin
    Items[Index].Owner := Self;
    if (Owner is TSkeleton) and (Items[Index].BoneID <> -1) then
      Items[Index].SetBone(TSkeleton(Owner).BoneByID(Items[Index].BoneID));
  end;
end;
{ @end $4F8A68 }

{ @routine $4F8AD8 TSkeletonColliderList_Clear }
procedure TSkeletonColliderList.Clear;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
  begin
    Items[Index].Owner := nil;
    Items[Index].Free;
  end;
  inherited Clear;
end;
{ @end $4F8AD8 }

procedure TSkeletonColliderList.AlignColliders;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      if Items[i].AutoUpdate then
         Items[i].AlignCollider;
end;

{ @routine $4F8B14 TSkeleton_CreateOwned }
constructor TSkeleton.CreateOwned(AOwner: TOSWBaseMesh);
begin
  Owner := AOwner;
  Create;
end;
{ @end $4F8B14 }

{ @routine $4F8B4C TSkeleton_Create }
constructor TSkeleton.Create;
begin
  inherited Create;
  RootBones := TSkeletonRootBoneList.CreateOwned(Self);
  Frames := TSkeletonFrameList.CreateOwned(Self);
  Colliders := TSkeletonColliderList.CreateOwned(Self);
end;
{ @end $4F8B4C }

{ @routine $4F8BB4 TSkeleton_Destroy }
destructor TSkeleton.Destroy;
begin
  FlushBoneByIDCache;
  FCurrentFrame.Free;
  Frames.Free;
  RootBones.Free;
  Colliders.Free;
  inherited Destroy;
end;
{ @end $4F8BB4 }

{ @routine $4F8C00 TSkeleton_WriteToFiler }
procedure TSkeleton.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  if Colliders.Count > 0 then
    Writer.WriteInteger(1)
  else
    Writer.WriteInteger(0);
  RootBones.WriteToFiler(Writer);
  Frames.WriteToFiler(Writer);
  if Colliders.Count > 0 then
    Frames.WriteToFiler(Writer);
end;
{ @end $4F8C00 }

{ @routine $4F8C5C TSkeleton_ReadFromFiler }
procedure TSkeleton.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if (ArchiveVersion = 0) or (ArchiveVersion = 1) then
  begin
    RootBones.ReadFromFiler(Reader);
    Frames.ReadFromFiler(Reader);
    if ArchiveVersion = 1 then
      Colliders.ReadFromFiler(Reader);
  end
  else
    RaiseFilerException(ArchiveVersion);
end;
{ @end $4F8C5C }

procedure TSkeleton.SetRootBones(const val : TSkeletonRootBoneList);
begin
   RootBones.Assign(val);
end;

procedure TSkeleton.SetFrames(const val : TSkeletonFrameList);
begin
   Frames.Assign(val);
end;

{ @routine $4F8CB0 TSkeleton_GetCurrentFrame }
function TSkeleton.GetCurrentFrame: TSkeletonFrame;
begin
  if not Assigned(FCurrentFrame) then
    FCurrentFrame := TSkeletonFrame(Frames[0].CreateClone);
  Result := FCurrentFrame;
end;
{ @end $4F8CB0 }

procedure TSkeleton.SetCurrentFrame(val : TSkeletonFrame);
begin
   if Assigned(FCurrentFrame) then
      FCurrentFrame.Free;
   FCurrentFrame:=TSkeletonFrame(val.CreateClone);
end;

procedure TSkeleton.SetColliders(const val : TSkeletonColliderList);
begin
   Colliders.Assign(val);
end;

{ @routine $4F8CD0 TSkeleton_FlushBoneByIDCache }
procedure TSkeleton.FlushBoneByIDCache;
begin
  FBoneCache.Free;
  FBoneCache := nil;
end;
{ @end $4F8CD0 }

{ @routine $4F8D44 TSkeleton_BoneByID }
function TSkeleton.BoneByID(ID: Integer): TSkeletonBone;
// @nested $4F8CE4 CollectBones
  procedure CollectBones(Bone: TSkeletonBone); // @addr $4F8CE4
  var
    Index: Integer;
  begin
    if Bone.BoneID >= FBoneCache.Count then
      FBoneCache.Count := Bone.BoneID + 1;
    FBoneCache[Bone.BoneID] := Bone;
    for Index := 0 to Bone.Count - 1 do
      CollectBones(Bone[Index]);
  end;
var
  Index: Integer;
begin
  if not Assigned(FBoneCache) then
  begin
    FBoneCache := TList.Create;
    for Index := 0 to RootBones.Count - 1 do
      CollectBones(RootBones[Index]);
  end;
  Result := TSkeletonBone(FBoneCache[ID]);
end;
{ @end $4F8D44 }

function TSkeleton.BoneByName(const aName : AnsiString) : TSkeletonBone;
begin
   Result:=RootBones.BoneByName(aName);
end;

function TSkeleton.BoneCount : Integer;
begin
   Result:=RootBones.BoneCount;
end;

procedure TSkeleton.MorphTo(frameIndex : Integer);
begin
   CurrentFrame:=Frames[frameIndex];
end;

procedure TSkeleton.MorphTo(frame: TSkeletonFrame);
begin
   CurrentFrame:=frame;
end;

procedure TSkeleton.Lerp(frameIndex1, frameIndex2 : Integer; lerpFactor : Single);
begin
   if Assigned(FCurrentFrame) then
      FCurrentFrame.Free;
   FCurrentFrame:=TSkeletonFrame.Create;
   FCurrentFrame.TransformMode:=Frames[frameIndex1].TransformMode;
   with FCurrentFrame do begin
      Positions.Lerp(Frames[frameIndex1].Positions,
                    Frames[frameIndex2].Positions, lerpFactor);
      case TransformMode of
         sftRotation   : Rotations.AngleLerp(Frames[frameIndex1].Rotations,
                                          Frames[frameIndex2].Rotations, lerpFactor);
         sftQuaternion : Quaternions.Lerp(Frames[frameIndex1].Quaternions,
                                         Frames[frameIndex2].Quaternions, lerpFactor);
      end;
   end;
end;

procedure TSkeleton.BlendedLerps(const lerpInfos : array of TBlendedLerpInfo);
var
   i, n : Integer;
   blendPositions : TAffineVectorList;
   blendRotations : TAffineVectorList;
   blendQuaternions : TQuaternionList;
begin
   n:=High(lerpInfos)-Low(lerpInfos)+1;
   Assert(n>=1);
   i:=Low(lerpInfos);
   if n=1 then begin
      // use fast lerp (no blend)
      with lerpInfos[i] do
         Lerp(frameIndex1, frameIndex2, lerpFactor);
   end else begin
      if Assigned(FCurrentFrame) then
         FCurrentFrame.Free;
      FCurrentFrame:=TSkeletonFrame.Create;
      FCurrentFrame.TransformMode:=Frames[lerpInfos[i].frameIndex1].TransformMode;
      with FCurrentFrame do begin
         blendPositions:=TAffineVectorList.Create;
         // lerp first item separately
         Positions.Lerp(Frames[lerpInfos[i].frameIndex1].Positions,
                       Frames[lerpInfos[i].frameIndex2].Positions,
                       lerpInfos[i].lerpFactor);
         if lerpInfos[i].weight<>1 then
            Positions.Scale(lerpInfos[i].weight);

         Inc(i);
         // combine the other items
         while i<=High(lerpInfos) do begin
            if not Assigned(lerpInfos[i].externalPositions) then begin
               blendPositions.Lerp(Frames[lerpInfos[i].frameIndex1].Positions,
                                   Frames[lerpInfos[i].frameIndex2].Positions,
                                   lerpInfos[i].lerpFactor);
               Positions.AngleCombine(blendPositions, 1);
            end else
               Positions.Combine(lerpInfos[i].externalPositions, 1);
            Inc(i);
         end;
         blendPositions.Free;

         i:=Low(lerpInfos);
         case TransformMode of
            sftRotation : begin
               blendRotations:=TAffineVectorList.Create;
               // lerp first item separately
               Rotations.AngleLerp(Frames[lerpInfos[i].frameIndex1].Rotations,
                                  Frames[lerpInfos[i].frameIndex2].Rotations,
                                  lerpInfos[i].lerpFactor);
               Inc(i);
               // combine the other items
               while i<=High(lerpInfos) do begin
                  if not Assigned(lerpInfos[i].externalRotations) then begin
                     blendRotations.AngleLerp(Frames[lerpInfos[i].frameIndex1].Rotations,
                                              Frames[lerpInfos[i].frameIndex2].Rotations,
                                              lerpInfos[i].lerpFactor);
                     Rotations.AngleCombine(blendRotations, 1);
                  end else
                     Rotations.AngleCombine(lerpInfos[i].externalRotations, 1);
                  Inc(i);
               end;
               blendRotations.Free;
            end;

            sftQuaternion : begin
               blendQuaternions:=TQuaternionList.Create;
               // Initial frame lerp
               Quaternions.Lerp(Frames[lerpInfos[i].frameIndex1].Quaternions,
                               Frames[lerpInfos[i].frameIndex2].Quaternions,
                               lerpInfos[i].lerpFactor);
               Inc(i);
               // Combine the lerped frames together
               while i<=High(lerpInfos) do begin
                  if not Assigned(lerpInfos[i].externalQuaternions) then begin
                     blendQuaternions.Lerp(Frames[lerpInfos[i].frameIndex1].Quaternions,
                                           Frames[lerpInfos[i].frameIndex2].Quaternions,
                                           lerpInfos[i].lerpFactor);
                     Quaternions.Combine(blendQuaternions, 1);
                  end else
                     Quaternions.Combine(lerpInfos[i].externalQuaternions, 1);
                  Inc(i);
               end;
               blendQuaternions.Free;
            end;
         end;
      end;
   end;
end;

procedure TSkeleton.MakeSkeletalTranslationStatic(startFrame, endFrame : Integer);
var
  f: Single;
  i: Integer;
  delta: TAffineVector;
begin
   if endFrame<=startFrame then Exit;
   delta:=VectorSubtract(Frames[endFrame].Positions[0], Frames[startFrame].Positions[0]);
   f:=-1/(endFrame-startFrame);
   for i:=startFrame to endFrame do
      Frames[i].Positions[0]:=VectorCombine(Frames[i].Positions[0], delta,
                                           1, (i-startFrame)*f);
end;

procedure TSkeleton.MakeSkeletalRotationDelta(startFrame, endFrame : Integer);
var
   i, j : Integer;
   v : TAffineVector;
begin
   if endFrame<=startFrame then Exit;
   for i:=startFrame to endFrame do begin
      for j:=0 to Frames[i].Positions.Count-1 do begin
         Frames[i].Positions[j]:=NullVector;
         v:=VectorSubtract(Frames[i].Rotations[j],
                           Frames[0].Rotations[j]);
         if VectorNorm(v)<1e-6 then
            Frames[i].Rotations[j]:=NullVector
         else Frames[i].Rotations[j]:=v;
      end;
   end;
end;

procedure TSkeleton.MorphMesh(normalize : Boolean);
var
   i : Integer;
   mesh : TBaseMeshObject;
begin
   if Owner.GetMeshObjects.Count>0 then begin
      RootBones.PrepareGlobalMatrices;
      if Colliders.Count>0 then
         Colliders.AlignColliders;
      for i:=0 to Owner.GetMeshObjects.Count-1 do begin
         mesh:=Owner.GetMeshObjects.Items[i];
         if mesh is TSkeletonMeshObject then
            TSkeletonMeshObject(mesh).ApplyCurrentSkeletonFrame(normalize);
      end;
   end;
end;

procedure TSkeleton.Synchronize(reference : TSkeleton);
begin
   CurrentFrame.Assign(reference.CurrentFrame);
   MorphMesh(True);
end;

{ @routine $4F8DA8 TSkeleton_Clear }
procedure TSkeleton.Clear;
begin
  FlushBoneByIDCache;
  RootBones.Clean;
  Frames.Clear;
  FCurrentFrame.Free;
  FCurrentFrame := nil;
  Colliders.Clear;
end;
{ @end $4F8DA8 }

{ @routine $4F8DDC TMeshObject_PrepareTangentSpace }
procedure TMeshObject.PrepareTangentSpace;
begin
  FHasTangentSpace := True;
  BuildTangentSpace(True, True);
end;
{ @end $4F8DDC }

{ @routine $4F8DEC TMeshObject_PrepareTangentSpaceFake }
procedure TMeshObject.PrepareTangentSpaceFake;
var
  I, Count: Integer;
begin
  FHasTangentSpace := True;
  Count := Vertices.Count;
  Tangents.SetCount(Count);
  Binormals.SetCount(Count);
  for I := Count - 1 downto 0 do begin
    Tangents.Data^[I][0] := 1;
    Tangents.Data^[I][1] := 0;
    Tangents.Data^[I][2] := 0;
    Binormals.Data^[I][0] := 0;
    Binormals.Data^[I][1] := 0;
    Binormals.Data^[I][2] := 1;
  end;
end;
{ @end $4F8DEC }

{ @routine $4F8E8C TMeshObject_CreateOwned }
constructor TMeshObject.CreateOwned(AOwner: TMeshObjectList);
begin
  Owner := AOwner;
  Create;
  if Owner <> nil then
    Owner.Add(Self);
end;
{ @end $4F8E8C }

{ @routine $4F8EDC TMeshObject_Create }
constructor TMeshObject.Create;
begin
   Mode:=momTriangles;
   TexCoords:=TAffineVectorList.Create;
   LightMapTexCoords:=TTexPointList.Create;
   Colors:=TVectorList.Create;
   FaceGroups:=TFaceGroups.CreateOwned(Self);
   FTexCoordsEx:=TList.Create;
   FTangentsTexCoordIndex:=1;
   FBinormalsTexCoordIndex:=2;

   FHasTangentSpace:=False;

   inherited;
end;
{ @end $4F8EDC }

{ @routine $4F8F74 TMeshObject_Destroy }
destructor TMeshObject.Destroy;
var
   i : Integer;
begin

   FaceGroups.Free;
   Colors.Free;
   TexCoords.Free;
   LightMapTexCoords.Free;
   for i:=0 to FTexCoordsEx.Count-1 do
      TAffineVectorList(FTexCoordsEx[i]).Free;
   FTexCoordsEx.Free;
   if Assigned(Owner) then
      Owner.Remove(Self);
   inherited;
end;
{ @end $4F8F74 }

{ @routine $4F8FF4 TMeshObject_WriteToFiler }
procedure TMeshObject.WriteToFiler(writer : TVirtualWriter);
var
   i : Integer;
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(2);
      TexCoords.WriteToFiler(writer);
      LightMapTexCoords.WriteToFiler(writer);
      Colors.WriteToFiler(writer);
      FaceGroups.WriteToFiler(writer);
      WriteInteger(Integer(Mode));
      WriteInteger(SizeOf(FRenderingOptions));
      Write(FRenderingOptions, SizeOf(FRenderingOptions));
      WriteInteger(FTexCoordsEx.Count);
      for i:=0 to FTexCoordsEx.Count-1 do
         TexCoordsEx[i].WriteToFiler(writer);
      WriteInteger(BinormalsTexCoordIndex);
      WriteInteger(TangentsTexCoordIndex);
   end;
end;
{ @end $4F8FF4 }

{ @routine $4F90A8 TMeshObject_ReadFromFiler }
procedure TMeshObject.ReadFromFiler(reader : TVirtualReader);
var
   i, Count, archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion in [0..2] then with reader do begin
      TexCoords.ReadFromFiler(reader);
      if archiveVersion>=1 then
         LightMapTexCoords.ReadFromFiler(reader)
      else LightMapTexCoords.Clear;
      Colors.ReadFromFiler(reader);
      FaceGroups.ReadFromFiler(reader);
      Mode:=TMeshObjectMode(ReadInteger);
      { The stored size is retained from the original archive format. }
      if ReadInteger <> SizeOf(FRenderingOptions) then
      begin
      end;
      Read(FRenderingOptions, SizeOf(FRenderingOptions));
      if archiveVersion>=2 then begin
         Count:=ReadInteger;
         for i:=0 to Count-1 do
            TexCoordsEx[i].ReadFromFiler(reader);
         BinormalsTexCoordIndex:=ReadInteger;
         TangentsTexCoordIndex:=ReadInteger;
      end;
   end else RaiseFilerException(archiveVersion);
end;
{ @end $4F90A8 }

{ @routine $4F9180 TMeshObject_Clear }
procedure TMeshObject.Clear;
var
   i : Integer;
begin
   inherited;
   FaceGroups.Clear;
   Colors.Clear;
   TexCoords.Clear;
   LightMapTexCoords.Clear;
   for i:=0 to FTexCoordsEx.Count-1 do
      TexCoordsEx[i].Clear;
end;
{ @end $4F9180 }

{ @routine $4F91D0 TMeshObject_ExtractTriangles }
function TMeshObject.ExtractTriangles(texCoords : TAffineVectorList;
                                      normals : TAffineVectorList) : TAffineVectorList;
begin
   case mode of
      momTriangles : begin
         Result:=inherited ExtractTriangles(nil, nil);
         if Assigned(texCoords) then
            texCoords.Assign(Self.TexCoords);
         if Assigned(normals) then
            normals.Assign(Self.Normals);
      end;
      momTriangleStrip : begin
         Result:=TAffineVectorList.Create;
         ConvertStripToList(Vertices, Result);
         if Assigned(texCoords) then
            ConvertStripToList(Self.TexCoords, texCoords);
         if Assigned(normals) then
            ConvertStripToList(Self.Normals, normals);
      end;
      momFaceGroups : begin
         Result:=TAffineVectorList.Create;
         FaceGroups.AddToTriangles(Result, texCoords, normals);
      end;
   else
      Result:=nil;
   end;
end;
{ @end $4F91D0 }

{ @routine $4F9270 TMeshObject_ConvertToDrawArrays }
procedure TMeshObject.ConvertToDrawArrays;
begin
  if Mode = momFaceGroups then
    FaceGroups.ConvertToDrawArrays;
end;
{ @end $4F9270 }

{ @routine $4F9280 TMeshObject_TriangleCount }
function TMeshObject.TriangleCount : Integer;
var
   i : Integer;
begin
   case Mode of
      momTriangles :
         Result:=(Vertices.Count div 3);
      momTriangleStrip : begin
         Result:=Vertices.Count-2;
         if Result<0 then Result:=0;
      end;
      momFaceGroups : begin
         Result:=0;
         for i:=FaceGroups.Count-1 downto 0 do
            Result:=Result+FaceGroups[i].TriangleCount;
      end;
   else
      Result:=0;
   end;
end;
{ @end $4F9280 }

{ @routine $4F92E8 TMeshObject_PrepareMaterialLibraryCache }
procedure TMeshObject.PrepareMaterialLibraryCache(MatLib: TOSWMaterialLibrary);
begin
  FaceGroups.PrepareMaterialLibraryCache(MatLib);
end;
{ @end $4F92E8 }

{ @routine $4F92F4 TMeshObject_DropMaterialLibraryCache }
procedure TMeshObject.DropMaterialLibraryCache;
begin
  FaceGroups.DropMaterialLibraryCache;
end;
{ @end $4F92F4 }

{ @routine $4F9300 TMeshObject_Prepare }
procedure TMeshObject.Prepare;
var
  I: Integer;
begin
  for I := FaceGroups.Count - 1 downto 0 do
    FaceGroups[I].Prepare;
end;
{ @end $4F9300 }

{ @routine $4F9328 TMeshObject_PointInObject }
function TMeshObject.PointInObject(const APoint: TAffineVector): Boolean;
var
  Min, Max: TAffineVector;
begin
  GetExtents(Min, Max);
  Result := (APoint[0] >= Min[0]) and (APoint[1] >= Min[1]) and (APoint[2] >= Min[2])
    and (APoint[0] <= Max[0]) and (APoint[1] <= Max[1]) and (APoint[2] <= Max[2]);
end;
{ @end $4F9328 }

procedure TMeshObject.SetTexCoords(const val : TAffineVectorList);
begin
   TexCoords.Assign(val);
end;

procedure TMeshObject.SetLightmapTexCoords(const val : TTexPointList);
begin
   LightMapTexCoords.Assign(val);
end;

{ @routine $4F938C TMeshObject_SetColors }
procedure TMeshObject.SetColors(const Value: TVectorList);
begin
   Colors.Assign(Value);
end;
{ @end $4F938C }

procedure TMeshObject.SetTexCoordsEx(index : Integer; const val : TAffineVectorList);
begin
   TexCoordsEx[index].Assign(val);
end;

{ @routine $4F9398 TMeshObject_GetTexCoordsEx }
function TMeshObject.GetTexCoordsEx(index : Integer) : TAffineVectorList;
var
   i : Integer;
begin
   if index>FTexCoordsEx.Count-1 then
      for i:=FTexCoordsEx.Count-1 to index do
         FTexCoordsEx.Add(TAffineVectorList.Create);
   Result:=TAffineVectorList(FTexCoordsEx[index]);
end;
{ @end $4F9398 }

procedure TMeshObject.SetBinormals(const val : TAffineVectorList);
begin
   Binormals.Assign(val);
end;

{ @routine $4F93D8 TMeshObject_GetBinormals }
function TMeshObject.GetBinormals: TAffineVectorList;
begin
  Result := GetTexCoordsEx(FBinormalsTexCoordIndex);
end;
{ @end $4F93D8 }

{ @routine $4F93E4 TMeshObject_SetBinormalsTexCoordIndex }
procedure TMeshObject.SetBinormalsTexCoordIndex(const Value : Integer);
begin
   if Value<>FBinormalsTexCoordIndex then begin
      FBinormalsTexCoordIndex:=Value;
   end;
end;
{ @end $4F93E4 }

procedure TMeshObject.SetTangents(const val : TAffineVectorList);
begin
   Tangents.Assign(val);
end;

{ @routine $4F93F0 TMeshObject_GetTangents }
function TMeshObject.GetTangents: TAffineVectorList;
begin
  Result := GetTexCoordsEx(FTangentsTexCoordIndex);
end;
{ @end $4F93F0 }

{ @routine $4F93FC TMeshObject_SetTangentsTexCoordIndex }
procedure TMeshObject.SetTangentsTexCoordIndex(const Value : Integer);
begin
   if Value<>FTangentsTexCoordIndex then begin
      FTangentsTexCoordIndex:=Value;
   end;
end;
{ @end $4F93FC }

{ @routine $4F9408 TMeshObject_GetTriangleTexCoordData }
procedure TMeshObject.GetTriangleTexCoordData(Tri: Integer; var V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  Group: TFaceGroup;
begin
  case Mode of
    momTriangles: begin
      V0 := TexCoords[3 * Tri];
      V1 := TexCoords[3 * Tri + 1];
      V2 := TexCoords[3 * Tri + 2];
    end;
    momTriangleStrip: begin
      V0 := TexCoords[Tri];
      V1 := TexCoords[Tri + 1];
      V2 := TexCoords[Tri + 2];
    end;
    momFaceGroups: begin
      Count := 0;
      for I := 0 to FaceGroups.Count - 1 do begin
        LastCount := Count;
        Group := FaceGroups[I];
        Count := Count + Group.TriangleCount;
        if Count > Tri then begin
          Count := Tri - LastCount;
          Group.GetTriangleTexCoordData(Count, V0, V1, V2);
          Break;
        end;
      end;
    end;
  end;
end;
{ @end $4F9408 }

{ @routine $4F9568 TMeshObject_GetTriangleNormalData }
procedure TMeshObject.GetTriangleNormalData(Tri: Integer; var V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  Group: TFaceGroup;
begin
  case Mode of
    momTriangles: begin
      V0 := Normals[3 * Tri];
      V1 := Normals[3 * Tri + 1];
      V2 := Normals[3 * Tri + 2];
    end;
    momTriangleStrip: begin
      V0 := Normals[Tri];
      V1 := Normals[Tri + 1];
      V2 := Normals[Tri + 2];
    end;
    momFaceGroups: begin
      Count := 0;
      for I := 0 to FaceGroups.Count - 1 do begin
        LastCount := Count;
        Group := FaceGroups[I];
        Count := Count + Group.TriangleCount;
        if Count > Tri then begin
          Count := Tri - LastCount;
          Group.GetTriangleNormalData(Count, V0, V1, V2);
          Break;
        end;
      end;
    end;
  end;
end;
{ @end $4F9568 }

procedure TMeshObject.SetTriangleTexCoordData(Tri: Integer; const V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  Group: TFaceGroup;
begin
  case Mode of
    momTriangles: begin
      TexCoords[3 * Tri] := V0;
      TexCoords[3 * Tri + 1] := V1;
      TexCoords[3 * Tri + 2] := V2;
    end;
    momTriangleStrip: begin
      TexCoords[Tri] := V0;
      TexCoords[Tri + 1] := V1;
      TexCoords[Tri + 2] := V2;
    end;
    momFaceGroups: begin
      Count := 0;
      for I := 0 to FaceGroups.Count - 1 do begin
        LastCount := Count;
        Group := FaceGroups[I];
        Count := Count + Group.TriangleCount;
        if Count > Tri then begin
          Count := Tri - LastCount;
          Group.SetTriangleTexCoordData(Count, V0, V1, V2);
          Break;
        end;
      end;
    end;
  end;
end;

procedure TMeshObject.SetTriangleNormalData(Tri: Integer; const V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  Group: TFaceGroup;
begin
  case Mode of
    momTriangles: begin
      Normals[3 * Tri] := V0;
      Normals[3 * Tri + 1] := V1;
      Normals[3 * Tri + 2] := V2;
    end;
    momTriangleStrip: begin
      Normals[Tri] := V0;
      Normals[Tri + 1] := V1;
      Normals[Tri + 2] := V2;
    end;
    momFaceGroups: begin
      Count := 0;
      for I := 0 to FaceGroups.Count - 1 do begin
        LastCount := Count;
        Group := FaceGroups[I];
        Count := Count + Group.TriangleCount;
        if Count > Tri then begin
          Count := Tri - LastCount;
          Group.SetTriangleNormalData(Count, V0, V1, V2);
          Break;
        end;
      end;
    end;
  end;
end;

procedure TMeshObject.GetTriangleIndices(Tri: Integer; var V0, V1, V2: Integer);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         v0:=3*tri;
         v1:=3*tri+1;
         v2:=3*tri+2;
      end;
      momTriangleStrip : begin
         v0:=tri;
         v1:=tri+1;
         v2:=tri+2;
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     v0:=fg.VertexIndices[3*Count];
                     v1:=fg.VertexIndices[3*Count+1];
                     v2:=fg.VertexIndices[3*Count+2];
                  end;
                  fgmmTriangleStrip : begin
                     v0:=fg.VertexIndices[Count];
                     v1:=fg.VertexIndices[Count+1];
                     v2:=fg.VertexIndices[Count+2];
                  end;
                  fgmmTriangleFan : begin
                     v0:=fg.VertexIndices[0];
                     v1:=fg.VertexIndices[Count+1];
                     v2:=fg.VertexIndices[Count+2];
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        v0:=fg.VertexIndices[4*(Count div 2)];
                        v1:=fg.VertexIndices[4*(Count div 2)+1];
                        v2:=fg.VertexIndices[4*(Count div 2)+2];
                     end else begin
                        v0:=fg.VertexIndices[4*(Count div 2)];
                        v1:=fg.VertexIndices[4*(Count div 2)+2];
                        v2:=fg.VertexIndices[4*(Count div 2)+3];
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;

{ @routine $4F96C8 TMeshObject_GetTriangleData }
procedure TMeshObject.GetTriangleData(Tri: Integer; List: TAffineVectorList; var V0, V1, V2: TAffineVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         v0:=list[3*tri];
         v1:=list[3*tri+1];
         v2:=list[3*tri+2];
      end;
      momTriangleStrip : begin
         v0:=list[tri];
         v1:=list[tri+1];
         v2:=list[tri+2];
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     v0:=list[fg.VertexIndices[3*Count]];
                     v1:=list[fg.VertexIndices[3*Count+1]];
                     v2:=list[fg.VertexIndices[3*Count+2]];
                  end;
                  fgmmTriangleStrip : begin
                     v0:=list[fg.VertexIndices[Count]];
                     v1:=list[fg.VertexIndices[Count+1]];
                     v2:=list[fg.VertexIndices[Count+2]];
                  end;
                  fgmmTriangleFan : begin
                     v0:=list[fg.VertexIndices[0]];
                     v1:=list[fg.VertexIndices[Count+1]];
                     v2:=list[fg.VertexIndices[Count+2]];
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        v0:=list[fg.VertexIndices[4*(Count div 2)]];
                        v1:=list[fg.VertexIndices[4*(Count div 2)+1]];
                        v2:=list[fg.VertexIndices[4*(Count div 2)+2]];
                     end else begin
                        v0:=list[fg.VertexIndices[4*(Count div 2)]];
                        v1:=list[fg.VertexIndices[4*(Count div 2)+2]];
                        v2:=list[fg.VertexIndices[4*(Count div 2)+3]];
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;
{ @end $4F96C8 }

procedure TMeshObject.GetTriangleData(Tri: Integer; List: TVectorList; var V0, V1, V2: TVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         v0:=List.Get(3*tri);
         v1:=List.Get(3*tri+1);
         v2:=List.Get(3*tri+2);
      end;
      momTriangleStrip : begin
         v0:=List.Get(tri);
         v1:=List.Get(tri+1);
         v2:=List.Get(tri+2);
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     v0:=List.Get(fg.VertexIndices[3*Count]);
                     v1:=List.Get(fg.VertexIndices[3*Count+1]);
                     v2:=List.Get(fg.VertexIndices[3*Count+2]);
                  end;
                  fgmmTriangleStrip : begin
                     v0:=List.Get(fg.VertexIndices[Count]);
                     v1:=List.Get(fg.VertexIndices[Count+1]);
                     v2:=List.Get(fg.VertexIndices[Count+2]);
                  end;
                  fgmmTriangleFan : begin
                     v0:=List.Get(fg.VertexIndices[0]);
                     v1:=List.Get(fg.VertexIndices[Count+1]);
                     v2:=List.Get(fg.VertexIndices[Count+2]);
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        v0:=List.Get(fg.VertexIndices[4*(Count div 2)]);
                        v1:=List.Get(fg.VertexIndices[4*(Count div 2)+1]);
                        v2:=List.Get(fg.VertexIndices[4*(Count div 2)+2]);
                     end else begin
                        v0:=List.Get(fg.VertexIndices[4*(Count div 2)]);
                        v1:=List.Get(fg.VertexIndices[4*(Count div 2)+2]);
                        v2:=List.Get(fg.VertexIndices[4*(Count div 2)+3]);
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;

{ @routine $4F9B34 TMeshObject_TranslateTriangleData }
procedure TMeshObject.TranslateTriangleData(Tri: Integer; List: TAffineVectorList; const V0, V1, V2: TAffineVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         AddVector(List.Data^[3*tri], v0);
         AddVector(List.Data^[3*tri+1], v1);
         AddVector(List.Data^[3*tri+2], v2);
      end;
      momTriangleStrip : begin
         AddVector(List.Data^[tri], v0);
         AddVector(List.Data^[tri+1], v1);
         AddVector(List.Data^[tri+2], v2);
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     AddVector(List.Data^[fg.VertexIndices[3*Count]], v0);
                     AddVector(List.Data^[fg.VertexIndices[3*Count+1]], v1);
                     AddVector(List.Data^[fg.VertexIndices[3*Count+2]], v2);
                  end;
                  fgmmTriangleStrip : begin
                     AddVector(List.Data^[fg.VertexIndices[Count]], v0);
                     AddVector(List.Data^[fg.VertexIndices[Count+1]], v1);
                     AddVector(List.Data^[fg.VertexIndices[Count+2]], v2);
                  end;
                  fgmmTriangleFan : begin
                     AddVector(List.Data^[fg.VertexIndices[0]], v0);
                     AddVector(List.Data^[fg.VertexIndices[Count+1]], v1);
                     AddVector(List.Data^[fg.VertexIndices[Count+2]], v2);
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)]], v0);
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)+1]], v1);
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)+2]], v2);
                     end else begin
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)]], v0);
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)+2]], v1);
                        AddVector(List.Data^[fg.VertexIndices[4*(Count div 2)+3]], v2);
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;
{ @end $4F9B34 }

procedure TMeshObject.SetTriangleData(Tri: Integer; List: TAffineVectorList; const V0, V1, V2: TAffineVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         List.Put(3*tri, v0);
         List.Put(3*tri+1, v1);
         List.Put(3*tri+2, v2);
      end;
      momTriangleStrip : begin
         List.Put(tri, v0);
         List.Put(tri+1, v1);
         List.Put(tri+2, v2);
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     List.Put(fg.VertexIndices[3*Count], v0);
                     List.Put(fg.VertexIndices[3*Count+1], v1);
                     List.Put(fg.VertexIndices[3*Count+2], v2);
                  end;
                  fgmmTriangleStrip : begin
                     List.Put(fg.VertexIndices[Count], v0);
                     List.Put(fg.VertexIndices[Count+1], v1);
                     List.Put(fg.VertexIndices[Count+2], v2);
                  end;
                  fgmmTriangleFan : begin
                     List.Put(fg.VertexIndices[0], v0);
                     List.Put(fg.VertexIndices[Count+1], v1);
                     List.Put(fg.VertexIndices[Count+2], v2);
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        List.Put(fg.VertexIndices[4*(Count div 2)], v0);
                        List.Put(fg.VertexIndices[4*(Count div 2)+1], v1);
                        List.Put(fg.VertexIndices[4*(Count div 2)+2], v2);
                     end else begin
                        List.Put(fg.VertexIndices[4*(Count div 2)], v0);
                        List.Put(fg.VertexIndices[4*(Count div 2)+2], v1);
                        List.Put(fg.VertexIndices[4*(Count div 2)+3], v2);
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;

procedure TMeshObject.SetTriangleData(Tri: Integer; List: TVectorList; const V0, V1, V2: TVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         List.Put(3*tri, v0);
         List.Put(3*tri+1, v1);
         List.Put(3*tri+2, v2);
      end;
      momTriangleStrip : begin
         List.Put(tri, v0);
         List.Put(tri+1, v1);
         List.Put(tri+2, v2);
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     List.Put(fg.VertexIndices[3*Count], v0);
                     List.Put(fg.VertexIndices[3*Count+1], v1);
                     List.Put(fg.VertexIndices[3*Count+2], v2);
                  end;
                  fgmmTriangleStrip : begin
                     List.Put(fg.VertexIndices[Count], v0);
                     List.Put(fg.VertexIndices[Count+1], v1);
                     List.Put(fg.VertexIndices[Count+2], v2);
                  end;
                  fgmmTriangleFan : begin
                     List.Put(fg.VertexIndices[0], v0);
                     List.Put(fg.VertexIndices[Count+1], v1);
                     List.Put(fg.VertexIndices[Count+2], v2);
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        List.Put(fg.VertexIndices[4*(Count div 2)], v0);
                        List.Put(fg.VertexIndices[4*(Count div 2)+1], v1);
                        List.Put(fg.VertexIndices[4*(Count div 2)+2], v2);
                     end else begin
                        List.Put(fg.VertexIndices[4*(Count div 2)], v0);
                        List.Put(fg.VertexIndices[4*(Count div 2)+2], v1);
                        List.Put(fg.VertexIndices[4*(Count div 2)+3], v2);
                     end;
                  end;
               end;
               break;
            end;
         end;

      end;
   end;
end;

{ @routine $4FA014 TMeshObject_BuildTangentSpace }
procedure TMeshObject.BuildTangentSpace(BuildBinormals, BuildTangents: Boolean);
var
   i,j        : Integer;
   v,n,t      : array[0..2] of TAffineVector;
   tangent,
   binormal   : array[0..2] of TAffineVector;
   vt,tt      : TAffineVector;
   interp,dot : Single;

   // @nested $4F9E78 SortVertexData
   procedure SortVertexData(sortidx : Integer); // @addr $4F9E78
   begin
      if t[0][sortidx]<t[1][sortidx] then begin
         vt:=v[0];   tt:=t[0];
         v[0]:=v[1]; t[0]:=t[1];
         v[1]:=vt;   t[1]:=tt;
      end;
      if t[0][sortidx]<t[2][sortidx] then begin
         vt:=v[0];   tt:=t[0];
         v[0]:=v[2]; t[0]:=t[2];
         v[2]:=vt;   t[2]:=tt;
      end;
      if t[1][sortidx]<t[2][sortidx] then begin
         vt:=v[1];   tt:=t[1];
         v[1]:=v[2]; t[1]:=t[2];
         v[2]:=vt;   t[2]:=tt;
      end;
   end;

begin
   Tangents.Clear;
   Binormals.Clear;
   if buildTangents then Tangents.SetCount(Vertices.Count);
   if buildBinormals then Binormals.SetCount(Vertices.Count);
   for i:=0 to TriangleCount-1 do begin
      // Get triangle data
      GetTriangleData(i,Vertices,v[0],v[1],v[2]);
      GetTriangleNormalData(i,n[0],n[1],n[2]);
      GetTriangleTexCoordData(i,t[0],t[1],t[2]);

      for j:=0 to 2 do begin
         // Compute tangent
         if buildTangents then begin
            SortVertexData(1);

            if (t[2][1]-t[0][1]) = 0 then interp:=1
            else interp:=(t[1][1]-t[0][1])/(t[2][1]-t[0][1]);

            vt:=VectorLerp(v[0],v[2],interp);
            interp:=t[0][0]+(t[2][0]-t[0][0])*interp;
            vt:=VectorSubtract(vt,v[1]);
            if t[1][0]<interp then vt:=VectorNegate(vt);
            dot:=VectorDotProduct(vt,n[j]);
            vt[0]:=vt[0]-n[j][0]*dot;
            vt[1]:=vt[1]-n[j][1]*dot;
            vt[2]:=vt[2]-n[j][2]*dot;
            tangent[j]:=VectorNormalize(vt);
         end;

         // Compute Bi-Normal
         if buildBinormals then begin
            SortVertexData(0);

            if (t[2][0]-t[0][0]) = 0 then interp:=1
            else interp:=(t[1][0]-t[0][0])/(t[2][0]-t[0][0]);

            vt:=VectorLerp(v[0],v[2],interp);
            interp:=t[0][1]+(t[2][1]-t[0][1])*interp;
            vt:=VectorSubtract(vt,v[1]);
            if t[1][1]<interp then vt:=VectorNegate(vt);
            dot:=VectorDotProduct(vt,n[j]);
            vt[0]:=vt[0]-n[j][0]*dot;
            vt[1]:=vt[1]-n[j][1]*dot;
            vt[2]:=vt[2]-n[j][2]*dot;
            binormal[j]:=VectorNormalize(vt);
         end;
      end;

      if buildTangents then TranslateTriangleData(i,Tangents,tangent[0],tangent[1],tangent[2]);
      if buildBinormals then TranslateTriangleData(i,Binormals,binormal[0],binormal[1],binormal[2]);
   end;
   if buildTangents then Tangents.NormalizeNaN;
   if buildBinormals then Binormals.NormalizeNaN;
end;
{ @end $4FA014 }

procedure TMeshObject.SaveTangentSpace(Stream: TStream);
begin
  if Tangents.Count = Binormals.Count then
  begin
    Stream.Write(Tangents.Count, SizeOf(Integer));
    if Tangents.Count > 0 then
    begin
      Stream.Write(Tangents.Data^, Tangents.DataSize);
      Stream.Write(Binormals.Data^, Binormals.DataSize);
    end;
  end;
end;

procedure TMeshObject.LoadTangentSpace(Stream: TStream);
var N: Integer;
begin
  FHasTangentSpace := True;
  Stream.Read(N, SizeOf(N));
  Tangents.SetCount(N);
  Binormals.SetCount(N);
  if Tangents.Count > 0 then
  begin
    Stream.Read(Tangents.Data^, Tangents.DataSize);
    Stream.Read(Binormals.Data^, Binormals.DataSize);
  end;
end;

{ @routine $4FA3E4 TMeshObject_DeclareArraysToOpenGL }
procedure TMeshObject.DeclareArraysToOpenGL(var RCI : TRenderContextInfo; evenIfAlreadyDeclared : Boolean);
var
   i : Integer;
   currentMapping : Cardinal;
begin
   if evenIfAlreadyDeclared or (not FUseVertexArrays) then begin
      if Vertices.Count>0 then begin
         glEnableClientState($8074);
         glVertexPointer(3, $1406, 0, Vertices.Data);
      end else glDisableClientState($8074);
      if not RCI.IgnoreMaterials then begin
         if Normals.Count>0 then begin
            glEnableClientState($8075);
            glNormalPointer($1406, 0, Normals.Data);
         end else glDisableClientState($8075);
         if (Colors.Count>0) and (not RCI.IgnoreMaterials) then begin
            glEnableClientState($8076);
            glColorPointer(4, $1406, 0, Colors.Data);
         end else glDisableClientState($8076);
         if TexCoords.Count>0 then begin
            xglEnableClientState($8078);
            xglTexCoordPointer(2, $1406, SizeOf(TAffineVector), TexCoords.Data);
         end else xglDisableClientState($8078);
         if GL_ARB_multitexture then begin
            if LightMapTexCoords.Count>0 then begin
               glClientActiveTextureARB($84C1);
               glTexCoordPointer(2, $1406, SizeOf(TTexPoint), LightMapTexCoords.FList);
               glEnableClientState($8078);
            end;
            for i:=0 to FTexCoordsEx.Count-1 do begin
               if TexCoordsEx[i].Count>0 then begin
                  glClientActiveTextureARB($84C0 + i);
                  glTexCoordPointer(3, $1406, SizeOf(TAffineVector), TexCoordsEx[i].Data);
                  glEnableClientState($8078);
               end;
            end;
            glClientActiveTextureARB($84C0);
         end;
      end else begin
         glDisableClientState($8075);
         glDisableClientState($8076);
         xglDisableClientState($8078);
      end;
      if GL_EXT_compiled_vertex_array and (LightMapTexCoords.Count=0) then
         glLockArraysEXT(0, vertices.Count);
      FLastLightMapIndex:=-1;
      FUseVertexArrays:=True;
      FLightMapArrayEnabled:=False;
      if RCI.drawState <> dsPicking then
        FLastXOpenGLTexMapping:=xglGetBitwiseMapping;
   end else begin
      if not RCI.IgnoreMaterials and not (RCI.drawState = dsPicking) then
         if TexCoords.Count>0 then begin
         currentMapping:=xglGetBitwiseMapping;
            if FLastXOpenGLTexMapping<>currentMapping then begin
               xglEnableClientState($8078);
               xglTexCoordPointer(2, $1406, SizeOf(TAffineVector), TexCoords.Data);
               FLastXOpenGLTexMapping:=currentMapping;
            end;
         end;
   end;
end;
{ @end $4FA3E4 }

{ @routine $4FA650 TMeshObject_DisableOpenGLArrays }
procedure TMeshObject.DisableOpenGLArrays(var RCI : TRenderContextInfo);
var
   i : Integer;
begin
   if FUseVertexArrays then begin
      DisableLightMapArray(RCI);
      if GL_EXT_compiled_vertex_array and (LightMapTexCoords.Count=0) then
         glUnLockArraysEXT;
      if Vertices.Count>0 then
         glDisableClientState($8074);
      if not RCI.IgnoreMaterials then begin
         if Normals.Count>0 then
            glDisableClientState($8075);
         if (Colors.Count>0) and (not RCI.IgnoreMaterials) then
            glDisableClientState($8076);
         if TexCoords.Count>0 then
            xglDisableClientState($8078);
         if GL_ARB_multitexture then begin
            if LightMapTexCoords.Count>0 then begin
               glClientActiveTextureARB($84C1);
               glDisableClientState($8078);
            end;
            for i:=0 to FTexCoordsEx.Count-1 do begin
               if TexCoordsEx[i].Count>0 then begin
                  glClientActiveTextureARB($84C0 + i);
                  glDisableClientState($8078);
               end;
            end;
            glClientActiveTextureARB($84C0);
         end;
      end;
      FUseVertexArrays:=False;
   end;
end;
{ @end $4FA650 }

{ @routine $4FA768 TMeshObject_EnableLightMapArray }
procedure TMeshObject.EnableLightMapArray(var RCI : TRenderContextInfo);
begin
   if GL_ARB_multitexture and (not RCI.IgnoreMaterials) then begin
      if not FLightMapArrayEnabled then begin
         glActiveTextureARB($84C1);
         glEnable($DE1);
         glActiveTextureARB($84C0);
         FLightMapArrayEnabled:=True;
      end;
   end;
end;
{ @end $4FA768 }

{ @routine $4FA7B0 TMeshObject_DisableLightMapArray }
procedure TMeshObject.DisableLightMapArray(var RCI : TRenderContextInfo);
begin
   if GL_ARB_multitexture and FLightMapArrayEnabled then begin
      glActiveTextureARB($84C1);
      glDisable($DE1);
      glActiveTextureARB($84C0);
      FLightMapArrayEnabled:=False;
   end;
end;
{ @end $4FA7B0 }

{ @routine $4FA7F0 TMeshObject_PrepareBuildList }
procedure TMeshObject.PrepareBuildList(var RCI : TRenderContextInfo);
var
   i : Integer;
begin
   if (Mode=momFaceGroups) and Assigned(RCI.materialLibrary) then begin
      for i:=0 to FaceGroups.Count-1 do with TFaceGroup(FaceGroups.List^[i]) do begin
         if MaterialCache<>nil then
            MaterialCache.PrepareBuildList;
      end;
   end;
end;
{ @end $4FA7F0 }

{ @routine $4FA860 TMeshObject_BuildList }
procedure TMeshObject.BuildList(var RCI : TRenderContextInfo);
var
   i, j, groupID, nbGroups : Integer;
   gotNormals, gotTexCoords, gotColor : Boolean;
   gotTexCoordsEx : array of Boolean;
   libMat : TOSWLibMaterial;
   fg : TFaceGroup;
begin
   FUseVertexArrays:=False;
   FLastXOpenGLTexMapping:=0;
   gotColor:=(Vertices.Count=Colors.Count);
   case Mode of
      momTriangles, momTriangleStrip : if Vertices.Count>0 then begin
         DeclareArraysToOpenGL(RCI, False);
         gotNormals:=(Vertices.Count=Normals.Count);
         gotTexCoords:=(Vertices.Count=TexCoords.Count);
         SetLength(gotTexCoordsEx, FTexCoordsEx.Count);
         for i:=0 to FTexCoordsEx.Count-1 do
            gotTexCoordsEx[i]:=(TexCoordsEx[i].Count>0) and GL_ARB_multitexture;
         if Mode=momTriangles then
            glBegin(4)
         else glBegin(5);
         for i:=0 to Vertices.Count-1 do begin
            if gotNormals   then glNormal3fv(@Normals.Data^[i]);
            if gotColor     then glColor4fv(@Colors.Data^[i]);
            if FTexCoordsEx.Count>0 then begin
               if gotTexCoordsEx[0] then
                  glMultiTexCoord3fvARB($84C0, @TexCoordsEx[0].Data^[i])
               else if gotTexCoords then
                  xglTexCoord2fv(@TexCoords.Data^[i]);
               for j:=1 to FTexCoordsEx.Count-1 do
                  if gotTexCoordsEx[j] then
                     glMultiTexCoord3fvARB($84C0+j, @TexCoordsEx[j].Data^[i]);
            end else begin
               if gotTexCoords then
                  xglTexCoord2fv(@TexCoords.Data^[i]);
            end;
            glVertex3fv(@Vertices.Data^[i]);
         end;
         glEnd;
      end;
      momFaceGroups : begin
         if Assigned(RCI.materialLibrary) then begin
            if moroGroupByMaterial in FRenderingOptions then begin
               groupID:=NextRenderGroupID;
               Inc(NextRenderGroupID);
               for i:=0 to FaceGroups.Count-1 do begin
                  if FaceGroups[i].FRenderGroupID<>groupID then begin
                     libMat:=FaceGroups[i].MaterialCache;
                     if Assigned(libMat) then
                        libMat.Apply(RCI);
                     repeat
                        for j:=i to FaceGroups.Count-1 do with FaceGroups[j] do begin
                           if (FRenderGroupID<>groupID)
                                 and (MaterialCache=libMat) then begin
                              FRenderGroupID:=groupID;
                              BuildList(RCI);
                           end;
                        end;
                     until (not Assigned(libMat)) or (not libMat.UnApply(RCI));
                  end;
               end;
            end else begin
               i:=0;
               nbGroups:=FaceGroups.Count;
               while i<nbGroups do begin
                  libMat:=FaceGroups[i].MaterialCache;
                  if Assigned(libMat) then begin
                     libMat.Apply(RCI);
                     repeat
                        j:=i;
                        while j<nbGroups do begin
                           fg:=FaceGroups[j];
                           if fg.MaterialCache<>libMat then Break;
                           fg.BuildList(RCI);
                           Inc(j);
                        end;
                     until not libMat.UnApply(RCI);
                     i:=j;
                  end else begin
                     FaceGroups[i].BuildList(RCI);
                     Inc(i);
                  end;
               end;
            end;
            if (stCullFace in RCI.States.EnabledStates) then begin
               if not RCI.FaceCulling then
                  RCI.States.UnSetGLState(stCullFace);
            end else begin
               if RCI.FaceCulling then
                  RCI.States.SetGLState(stCullFace);
            end;
         end else for i:=0 to FaceGroups.Count-1 do
            FaceGroups[i].BuildList(RCI);
      end;
   end;
   DisableOpenGLArrays(RCI);
end;
{ @end $4FA860 }

{ @routine $4FAC98 TMeshObjectList_CreateOwned }
constructor TMeshObjectList.CreateOwned(AOwner: TOSWBaseMesh);
begin
  Owner := AOwner;
  MeshMode := 0;
  FCachedMorphTargetCount := -1;
  BlendMesh := nil;
  Create;
end;
{ @end $4FAC98 }

{ @routine $4FACE4 TMeshObjectList_Destroy }
destructor TMeshObjectList.Destroy;
begin
   Clear;
   inherited;
end;
{ @end $4FACE4 }

{ @routine $4FAD10 TMeshObjectList_ReadFromFiler }
procedure TMeshObjectList.ReadFromFiler(reader : TVirtualReader);
var
   i : Integer;
   mesh : TMeshObject;
begin
   inherited;
   for i:=0 to Count-1 do begin
      mesh:=Items[i];
      mesh.Owner:=Self;
      if mesh is TSkeletonMeshObject then
         TSkeletonMeshObject(mesh).PrepareBoneMatrixInvertedMeshes;
   end;
end;
{ @end $4FAD10 }

{ @routine $4FAD58 TMeshObjectList_PrepareMaterialLibraryCache }
procedure TMeshObjectList.PrepareMaterialLibraryCache(matLib : TOSWMaterialLibrary);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      TMeshObject(List^[i]).PrepareMaterialLibraryCache(matLib);
end;
{ @end $4FAD58 }

{ @routine $4FAD84 TMeshObjectList_DropMaterialLibraryCache }
procedure TMeshObjectList.DropMaterialLibraryCache;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      TMeshObject(List^[i]).DropMaterialLibraryCache;
end;
{ @end $4FAD84 }

{ @routine $4FADA8 TMeshObjectList_PrepareBuildList }
procedure TMeshObjectList.PrepareBuildList(var RCI : TRenderContextInfo);
var
   i : Integer;
begin
   for i:=0 to Count-1 do with Items[i] do
      if Visible then
         PrepareBuildList(RCI);
end;
{ @end $4FADA8 }

{ @routine $4FADDC TMeshObjectList_BuildList }
procedure TMeshObjectList.BuildList(var RCI : TRenderContextInfo);
var
   i : Integer;
begin
   for i:=0 to Count-1 do with Items[i] do
      if Visible then
         BuildList(RCI);
end;
{ @end $4FADDC }

{ @routine $4FAE10 TMeshObjectList_BuildListMorphTarget }
procedure TMeshObjectList.BuildListMorphTarget(var RCI: TRenderContextInfo; Frame: Integer);
var
  I, VertexCount, IndexCount: Integer;
  VertexData, DrawVertices: PAffineVectorArray;
  Indices: PListIntegers;
  Group: TFGIndexTexCoordList;
begin
  if Count > 0 then
  begin
    with TMorphableMeshObject(Items[0]) do
      if (Mode = momFaceGroups) and (FaceGroups.Count > 0) then
      begin
        if RCI.IgnoreMaterials then
        begin
          VertexData := MorphTargets.GetMeshMorphTarget(Frame).Vertices.Data;
          VertexCount := MorphTargets.GetMeshMorphTarget(Frame).Vertices.Count;
          Indices := TFGVertexIndexList(FaceGroups[0]).VertexIndices.Data;
          IndexCount := TFGVertexIndexList(FaceGroups[0]).VertexIndices.Count;
          glEnableClientState($8074);
          glVertexPointer(3, $1406, 0, VertexData);
          if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, VertexCount);
          glDrawElements(4, IndexCount, $1405, Indices);
          if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
          glDisableClientState($8074);
        end
        else
        begin
          if BlendMesh = nil then BlendMesh := TAffineVectorList.Create;
          Group := TFGIndexTexCoordList(FaceGroups[0]);
          VertexData := MorphTargets.GetMeshMorphTarget(Frame).Vertices.Data;
          VertexCount := MorphTargets.GetMeshMorphTarget(Frame).Vertices.Count;
          Indices := Group.VertexIndices.Data;
          IndexCount := Group.VertexIndices.Count;
          if TAffineVectorList(BlendMesh).Count <> IndexCount then
            TAffineVectorList(BlendMesh).SetCount(IndexCount);
          DrawVertices := TAffineVectorList(BlendMesh).Data;
          for I := IndexCount - 1 downto 0 do
            DrawVertices^[I] := VertexData^[Indices^[I]];
          glEnableClientState($8074);
          glVertexPointer(3, $1406, 0, DrawVertices);
          xglEnableClientState($8078);
          xglTexCoordPointer(2, $1406, 12, Group.TexCoords.Data);
          if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, IndexCount);
          glDrawArrays(4, 0, IndexCount);
          if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
          xglDisableClientState($8078);
          glDisableClientState($8074);
        end;
      end;
  end;
end;
{ @end $4FAE10 }

{ @routine $4FB024 TMeshObjectList_MorphTo }
procedure TMeshObjectList.MorphTo(Frame: Integer);
var
   i : Integer;
begin
   for i:=0 to Count-1 do if Self.Items[i] is TMorphableMeshObject then
      TMorphableMeshObject(Self.Items[i]).MorphTo(Frame);
end;
{ @end $4FB024 }

{ @routine $4FB068 TMeshObjectList_Lerp }
procedure TMeshObjectList.Lerp(First, Last: Integer; Delta: Single);
var
   i : Integer;
begin
   for i:=0 to Count-1 do if Self.Items[i] is TMorphableMeshObject then
      TMorphableMeshObject(Self.Items[i]).Lerp(First, Last, Delta);
end;
{ @end $4FB068 }

{ @routine $4FB0C0 TMeshObjectList_MorphTargetCount }
function TMeshObjectList.MorphTargetCount: Integer;
var
  I: Integer;
begin
  if FCachedMorphTargetCount = -1 then begin
    FCachedMorphTargetCount := MaxInt;
    for I := 0 to Count - 1 do
      if Items[I] is TMorphableMeshObject then
        with TMorphableMeshObject(Items[I]) do
          if MorphTargets.Count < FCachedMorphTargetCount then
            FCachedMorphTargetCount := MorphTargets.Count;
    if FCachedMorphTargetCount = MaxInt then
      FCachedMorphTargetCount := 0;
  end;
  Result := FCachedMorphTargetCount;
end;
{ @end $4FB0C0 }

procedure TMeshObjectList.ConvertToDrawArrays;
var I: Integer;
begin
  for I := 0 to Count - 1 do Items[I].ConvertToDrawArrays;
end;

{ @routine $4FB128 TMeshObjectList_PrepareTangentSpace }
procedure TMeshObjectList.PrepareTangentSpace;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Items[I].PrepareTangentSpace;
end;
{ @end $4FB128 }

{ @routine $4FB150 TMeshObjectList_PrepareTangentSpaceFake }
procedure TMeshObjectList.PrepareTangentSpaceFake;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Items[I].PrepareTangentSpaceFake;
end;
{ @end $4FB150 }

procedure TMeshObjectList.SaveTangentSpace(const Path: AnsiString);
var
  Stream: TStream;
  I: Integer;
begin
  if Path = '' then Exit;
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    for I := 0 to Count - 1 do Items[I].SaveTangentSpace(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TMeshObjectList.LoadTangentSpace(const Path: AnsiString);
begin
  PrepareTangentSpaceFake;
end;

{ @routine $4FB178 TMeshObjectList_SetBinormalsTexCoordIndex }
procedure TMeshObjectList.SetBinormalsTexCoordIndex(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Items[I].SetBinormalsTexCoordIndex(Value);
end;
{ @end $4FB178 }

{ @routine $4FB1A4 TMeshObjectList_SetTangentsTexCoordIndex }
procedure TMeshObjectList.SetTangentsTexCoordIndex(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Items[I].SetTangentsTexCoordIndex(Value);
end;
{ @end $4FB1A4 }

{ @routine $4FB1D0 TMeshObjectList_SetWeightsTexCoordIndex }
procedure TMeshObjectList.SetWeightsTexCoordIndex(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I] is TSkinnedMeshObject then
      TSkinnedMeshObject(Items[I]).SetWeightsTexCoordIndex(Value);
end;
{ @end $4FB1D0 }

{ @routine $4FB214 TMeshObjectList_SetMatIndicesTexCoordIndex }
procedure TMeshObjectList.SetMatIndicesTexCoordIndex(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Items[I] is TSkinnedMeshObject then
      TSkinnedMeshObject(Items[I]).SetMatIndicesTexCoordIndex(Value);
end;
{ @end $4FB214 }

{ @routine $4FB258 TMeshObjectList_GetBoneCount }
function TMeshObjectList.GetBoneCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if Items[I] is TSkinnedMeshObject then
      Result := Result + TSkinnedMeshObject(Items[I]).GetBoneCount;
end;
{ @end $4FB258 }

{ @routine $4FB2A0 TMeshObjectList_Clear }
procedure TMeshObjectList.Clear;
var
  I: Integer;
begin
  DropMaterialLibraryCache;
  for I := 0 to Count - 1 do
    with Items[I] do
    begin
      Owner := nil;
      Free;
    end;
  inherited Clear;
  FCachedMorphTargetCount := -1;
  BlendMesh.Free;
  BlendMesh := nil;
end;
{ @end $4FB2A0 }

{ @routine $4FB2F0 TMeshObjectList_GetMeshObject }
function TMeshObjectList.GetMeshObject(Index: Integer): TMeshObject;
begin
   Result:=TMeshObject(List^[Index]);
end;
{ @end $4FB2F0 }

{ @routine $4FB2F8 TMeshObjectList_GetExtents }
procedure TMeshObjectList.GetExtents(var Minimum, Maximum: TAffineVector);
var
  Index, Axis: Integer;
  MeshMinimum, MeshMaximum: TAffineVector;
begin
  SetVector(Minimum, MeshListExtentHigh, MeshListExtentHigh, MeshListExtentHigh);
  SetVector(Maximum, MeshListExtentLow, MeshListExtentLow, MeshListExtentLow);
  for Index := 0 to Count - 1 do
  begin
    Items[Index].GetExtents(MeshMinimum, MeshMaximum);
    for Axis := 0 to 2 do
    begin
      if MeshMinimum[Axis] < Minimum[Axis] then
        Minimum[Axis] := MeshMinimum[Axis];
      if MeshMaximum[Axis] > Maximum[Axis] then
        Maximum[Axis] := MeshMaximum[Axis];
    end;
  end;
end;
{ @end $4FB2F8 }

{ @routine $4FB3C4 TMeshObjectList_Translate }
procedure TMeshObjectList.Translate(const delta : TAffineVector);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      GetMeshObject(i).Translate(delta);
end;
{ @end $4FB3C4 }

{ @routine $4FB3F0 TMeshObjectList_ExtractTriangles }
function TMeshObjectList.ExtractTriangles(TexCoords, Normals: TAffineVectorList): TAffineVectorList;
var
  Index: Integer;
  Triangles, MeshTexCoords, MeshNormals: TAffineVectorList;
begin
  Result := TAffineVectorList.Create;
  if Assigned(TexCoords) then
    MeshTexCoords := TAffineVectorList.Create
  else
    MeshTexCoords := nil;
  if Assigned(Normals) then
    MeshNormals := TAffineVectorList.Create
  else
    MeshNormals := nil;
  try
    for Index := 0 to Count - 1 do
    begin
      Triangles := Items[Index].ExtractTriangles(MeshTexCoords, MeshNormals);
      try
        Result.Add(Triangles);
        if Assigned(TexCoords) then
        begin
          TexCoords.Add(MeshTexCoords);
          MeshTexCoords.SetCount(0);
        end;
        if Assigned(Normals) then
        begin
          Normals.Add(MeshNormals);
          MeshNormals.SetCount(0);
        end;
      finally
        Triangles.Free;
      end;
    end;
  finally
    MeshTexCoords.Free;
    MeshNormals.Free;
  end;
end;
{ @end $4FB3F0 }

{ @routine $4FB530 TMeshObjectList_TriangleCount }
function TMeshObjectList.TriangleCount : Integer;
var
   i : Integer;
begin
   Result:=0;
   for i:=0 to Count-1 do
      Result:=Result+Items[i].TriangleCount;
end;
{ @end $4FB530 }

{ @routine $4FB560 TMeshObjectList_Prepare }
procedure TMeshObjectList.Prepare;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      Items[i].Prepare;
end;
{ @end $4FB560 }

function TMeshObjectList.FindMeshByName(MeshName : AnsiString) : TMeshObject;
var
   i : integer;
begin
   Result:=nil;
   for i:=0 to Count-1 do
      if Items[i].Name = MeshName then begin
        Result:=Items[i];
        break;
      end;
end;

{ @routine $4FB588 TMeshMorphTarget_CreateOwned }
constructor TMeshMorphTarget.CreateOwned(AOwner: TMeshMorphTargetList);
begin
   Owner:=AOwner;
   Create;
   if Assigned(Owner) then
      Owner.Add(Self);
end;
{ @end $4FB588 }

{ @routine $4FB5D8 TMeshMorphTarget_Destroy }
destructor TMeshMorphTarget.Destroy;
begin
   if Assigned(Owner) then
      Owner.Remove(Self);
   inherited;
end;
{ @end $4FB5D8 }

{ @routine $4FB60C TMeshMorphTarget_WriteToFiler }
procedure TMeshMorphTarget.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;
{ @end $4FB60C }

{ @routine $4FB624 TMeshMorphTarget_ReadFromFiler }
procedure TMeshMorphTarget.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion <> 0 then
     RaiseFilerException(archiveVersion);
end;
{ @end $4FB624 }

{ @routine $4FB64C TMeshMorphTargetList_CreateOwned }
constructor TMeshMorphTargetList.CreateOwned(AOwner: TPersistent);
begin
   Owner:=AOwner;
   Create;
end;
{ @end $4FB64C }

{ @routine $4FB684 TMeshMorphTargetList_Destroy }
destructor TMeshMorphTargetList.Destroy;
begin
   Clear;
   inherited;
end;
{ @end $4FB684 }

{ @routine $4FB6B0 TMeshMorphTargetList_ReadFromFiler }
procedure TMeshMorphTargetList.ReadFromFiler(reader : TVirtualReader);
var
   i : Integer;
begin
   inherited;
   for i:=0 to Count-1 do GetMeshMorphTarget(i).Owner:=Self;
end;
{ @end $4FB6B0 }

{ @routine $4FB6DC TMeshMorphTargetList_Translate }
procedure TMeshMorphTargetList.Translate(const delta : TAffineVector);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      GetMeshMorphTarget(i).Translate(delta);
end;
{ @end $4FB6DC }

{ @routine $4FB708 TMeshMorphTargetList_Clear }
procedure TMeshMorphTargetList.Clear;
var
   i : Integer;
begin
   for i:=0 to Count-1 do with GetMeshMorphTarget(i) do begin
      Owner:=nil;
      Free;
   end;
   inherited;
end;
{ @end $4FB708 }

{ @routine $4FB73C TMeshMorphTargetList_GetMeshMorphTarget }
function TMeshMorphTargetList.GetMeshMorphTarget(Index: Integer): TMeshMorphTarget;
begin
  Result := TMeshMorphTarget(List^[Index]);
end;
{ @end $4FB73C }

{ @routine $4FB744 TMorphableMeshObject_Create }
constructor TMorphableMeshObject.Create;
begin
   inherited;
   MorphTargets:=TMeshMorphTargetList.CreateOwned(Self);
end;
{ @end $4FB744 }

{ @routine $4FB78C TMorphableMeshObject_Destroy }
destructor TMorphableMeshObject.Destroy;
begin
   MorphTargets.Free;
   inherited;
end;
{ @end $4FB78C }

{ @routine $4FB7BC TMorphableMeshObject_WriteToFiler }
procedure TMorphableMeshObject.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);  // Archive Version 0
      MorphTargets.WriteToFiler(writer);
   end;
end;
{ @end $4FB7BC }

{ @routine $4FB7E4 TMorphableMeshObject_ReadFromFiler }
procedure TMorphableMeshObject.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      MorphTargets.ReadFromFiler(reader);
   end else RaiseFilerException(archiveVersion);
end;
{ @end $4FB7E4 }

{ @routine $4FB818 TMorphableMeshObject_Clear }
procedure TMorphableMeshObject.Clear;
begin
   inherited;
   MorphTargets.Clear;
end;
{ @end $4FB818 }

{ @routine $4FB82C TMorphableMeshObject_Translate }
procedure TMorphableMeshObject.Translate(const delta : TAffineVector);
begin
   inherited;
   MorphTargets.Translate(delta);
end;
{ @end $4FB82C }

{ @routine $4FB848 TMorphableMeshObject_MorphTo }
procedure TMorphableMeshObject.MorphTo(Frame: Integer);
begin
   if (Frame=0) and (MorphTargets.Count=0) then Exit;
   with MorphTargets.GetMeshMorphTarget(Frame) do begin
      if Vertices.Count>0 then
         Self.Vertices.Assign(Vertices);
      if Normals.Count>0 then
         Self.Normals.Assign(Normals);
   end;
end;
{ @end $4FB848 }

{ @routine $4FB88C TMorphableMeshObject_Lerp }
procedure TMorphableMeshObject.Lerp(First, Last: Integer; Delta: Single);
var
  A, B: TMeshMorphTarget;
begin
  if Delta = 0 then MorphTo(First)
  else if Delta = 1 then MorphTo(Last)
  else begin
    A := MorphTargets.GetMeshMorphTarget(First);
    B := MorphTargets.GetMeshMorphTarget(Last);
    if A.Vertices.Count > 0 then
      Vertices.Lerp(A.Vertices, B.Vertices, Delta);
    if A.Normals.Count > 0 then begin
      Normals.Lerp(A.Normals, B.Normals, Delta);
      Normals.Normalize;
    end;
  end;
end;
{ @end $4FB88C }

{ @routine $4FB930 TSkinnedMeshObject_GetBoneCount }
function TSkinnedMeshObject.GetBoneCount: Integer;
begin
  Result := BoneFrames.Count;
end;
{ @end $4FB930 }

procedure TSkinnedMeshObject.SetNameBoneMatricesParam(const Value: AnsiString);
begin
  ShaderMatricesName := Value;
  ShaderMatricesLocation := -1;
end;

{ @routine $4FB938 TSkinnedMeshObject_SetWeightsTexCoordIndex }
procedure TSkinnedMeshObject.SetWeightsTexCoordIndex(Value: Integer);
begin
  if Value <> WeightsTexCoordIndex then
  begin
    WeightsTexCoordIndex := Value;
    if ShaderDrawList <> nil then
    begin
      ShaderDrawList.DestroyHandle;
      ShaderDrawList.Destroy;
      ShaderDrawList := nil;
    end;
    if ShaderTangentList <> nil then
    begin
      ShaderTangentList.DestroyHandle;
      ShaderTangentList.Destroy;
      ShaderTangentList := nil;
    end;
    if ShaderShadowList <> nil then
    begin
      ShaderShadowList.DestroyHandle;
      ShaderShadowList.Destroy;
      ShaderShadowList := nil;
    end;
  end;
end;
{ @end $4FB938 }

{ @routine $4FB9B8 TSkinnedMeshObject_SetMatIndicesTexCoordIndex }
procedure TSkinnedMeshObject.SetMatIndicesTexCoordIndex(Value: Integer);
begin
  if Value <> BoneIDsTexCoordIndex then
  begin
    BoneIDsTexCoordIndex := Value;
    if ShaderDrawList <> nil then
    begin
      ShaderDrawList.DestroyHandle;
      ShaderDrawList.Destroy;
      ShaderDrawList := nil;
    end;
    if ShaderTangentList <> nil then
    begin
      ShaderTangentList.DestroyHandle;
      ShaderTangentList.Destroy;
      ShaderTangentList := nil;
    end;
    if ShaderShadowList <> nil then
    begin
      ShaderShadowList.DestroyHandle;
      ShaderShadowList.Destroy;
      ShaderShadowList := nil;
    end;
  end;
end;
{ @end $4FB9B8 }

{ @routine $4FBA38 TSkinnedMeshObject_SetVerticeBoneWeightCount }
procedure TSkinnedMeshObject.SetVerticeBoneWeightCount(Value: Integer);
begin
  if Value <> VertexBoneWeightCount then begin
    VertexBoneWeightCount := Value;
    if VertexBoneWeightCount > VertexBoneWeightCapacity then
      SetVerticeBoneWeightCapacity(VertexBoneWeightCount + 16);
    FLastWeightCount := VertexBoneWeightCount;
  end;
end;
{ @end $4FBA38 }

{ @routine $4FBA60 TSkinnedMeshObject_SetVerticeBoneWeightCapacity }
procedure TSkinnedMeshObject.SetVerticeBoneWeightCapacity(Value: Integer);
begin
  if Value <> VertexBoneWeightCapacity then begin
    VertexBoneWeightCapacity := Value;
    ResizeVerticesBonesWeights;
  end;
end;
{ @end $4FBA60 }

{ @routine $4FBA70 TSkinnedMeshObject_SetBonesPerVertex }
procedure TSkinnedMeshObject.SetBonesPerVertex(Value: Integer);
begin
  if Value <> BonesPerVertex then begin
    BonesPerVertex := Value;
    ResizeVerticesBonesWeights;
  end;
end;
{ @end $4FBA70 }

{ @routine $4FBA80 TSkinnedMeshObject_ResizeVerticesBonesWeights }
procedure TSkinnedMeshObject.ResizeVerticesBonesWeights;
var
   n, m, i, j : Integer;
   newArea : PVerticesBoneWeights;
begin
   n:=BonesPerVertex*VertexBoneWeightCapacity;
   if n=0 then begin
      // release everything
      if Assigned(VerticesBonesWeights) then begin
         FreeMem(VerticesBonesWeights[0]);
         FreeMem(VerticesBonesWeights);
         VerticesBonesWeights:=nil;
      end;
   end else begin
      // allocate new area
      GetMem(newArea, VertexBoneWeightCapacity*SizeOf(PVertexBoneWeightArray));
      newArea[0]:=AllocMem(n*SizeOf(TVertexBoneWeight));
      for i:=1 to VertexBoneWeightCapacity-1 do
         newArea[i]:=PVertexBoneWeightArray(PAnsiChar(newArea[0])+i*SizeOf(TVertexBoneWeight)*BonesPerVertex);
      // transfer old data
      if FLastWeightCount<VertexBoneWeightCount then
         n:=FLastWeightCount
      else n:=VertexBoneWeightCount;
      if FLastBonesPerVertex<BonesPerVertex then
         m:=FLastBonesPerVertex
      else m:=BonesPerVertex;
      for i:=0 to n-1 do
         for j:=0 to m-1 do newArea[i][j]:=VerticesBonesWeights[i][j];
      // release old area and switch to new
      if Assigned(VerticesBonesWeights) then begin
         FreeMem(VerticesBonesWeights[0]);
         FreeMem(VerticesBonesWeights);
      end;
      VerticesBonesWeights:=newArea;
   end;
   FLastWeightCount:=VertexBoneWeightCount;
   FLastBonesPerVertex:=BonesPerVertex;
end;
{ @end $4FBA80 }

procedure TSkinnedMeshObject.CreateVBO;
begin
  if GL_ARB_vertex_buffer_object then
  begin
    glGenBuffersARB(1, @BoneBuffers[0]);
    glGenBuffersARB(1, @BoneBuffers[1]);
    glGenBuffersARB(1, @BoneBuffers[2]);
    glGenBuffersARB(1, @BoneBuffers[3]);
  end;
end;

{ @routine $4FBB94 TSkinnedMeshObject_DeleteVBO }
procedure TSkinnedMeshObject.DeleteVBO;
begin
  if GL_ARB_vertex_buffer_object then begin
    if BoneBuffers[0] <> 0 then glDeleteBuffersARB(1, @BoneBuffers[0]);
    if BoneBuffers[1] <> 0 then glDeleteBuffersARB(1, @BoneBuffers[1]);
    if BoneBuffers[2] <> 0 then glDeleteBuffersARB(1, @BoneBuffers[2]);
    if BoneBuffers[3] <> 0 then glDeleteBuffersARB(1, @BoneBuffers[3]);
    BoneBuffers[0] := 0;
    BoneBuffers[1] := 0;
    BoneBuffers[2] := 0;
    BoneBuffers[3] := 0;
  end;
end;
{ @end $4FBB94 }

{ @routine $4FBC34 TSkinnedMeshObject_PrepareTangentSpace }
procedure TSkinnedMeshObject.PrepareTangentSpace;
begin
  inherited;
  if not Assigned(SkinnedBinormals) then SkinnedBinormals := TAffineVectorList.Create;
  if not Assigned(SkinnedTangents) then SkinnedTangents := TAffineVectorList.Create;
  if not Assigned(RenderBinormals) then RenderBinormals := TAffineVectorList.Create;
  if not Assigned(RenderTangents) then RenderTangents := TAffineVectorList.Create;
end;
{ @end $4FBC34 }

{ @routine $4FBCAC TSkinnedMeshObject_PrepareTangentSpaceFake }
procedure TSkinnedMeshObject.PrepareTangentSpaceFake;
begin
  inherited;
  if not Assigned(SkinnedBinormals) then SkinnedBinormals := TAffineVectorList.Create;
  if not Assigned(SkinnedTangents) then SkinnedTangents := TAffineVectorList.Create;
  if not Assigned(RenderBinormals) then RenderBinormals := TAffineVectorList.Create;
  if not Assigned(RenderTangents) then RenderTangents := TAffineVectorList.Create;
end;
{ @end $4FBCAC }

{ @routine $4FBD24 TSkinnedMeshObject_Create }
constructor TSkinnedMeshObject.Create;
begin
  BoneFrames := TSkeletonFrameList.Create;
  FrameCount := 0;
  SkinnedVertices := TAffineVectorList.Create;
  SkinnedNormals := TAffineVectorList.Create;
  SkinnedBinormals := nil;
  SkinnedTangents := nil;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := False;
  RenderVertices := TAffineVectorList.Create;
  RenderNormals := TAffineVectorList.Create;
  RenderTexCoords := TAffineVectorList.Create;
  RenderBinormals := nil;
  RenderTangents := nil;
  FUseVertexArrays := True;
  BoneMatrices := nil;
  FUseBoneBuffers := False;
  BoneBuffers[0] := 0;
  BoneBuffers[1] := 0;
  BoneBuffers[2] := 0;
  BoneBuffers[3] := 0;
  FUseDisplayLists := True;
  ShaderDrawList := nil;
  ShaderTangentList := nil;
  ShaderShadowList := nil;
  WeightsTexCoordIndex := 4;
  BoneIDsTexCoordIndex := 5;
  ShaderMatricesLocation := -1;
  ShaderMatricesName := 'boneMatrices[0]';
  DrawBoneWeights := nil;
  DrawBoneIDs := nil;
  VertexBoneWeights := nil;
  VertexBoneIDs := nil;
  CurrentFrame := 0;
  NextFrame := 0;
  FrameDelta := 0;
  InterpolateFrames := False;
  inherited Create;
end;
{ @end $4FBD24 }

{ @routine $4FBEDC TSkinnedMeshObject_Destroy }
destructor TSkinnedMeshObject.Destroy;
begin
  Clear;
  BoneFrames.Free;
  SkinnedVertices.Free;
  SkinnedNormals.Free;
  SkinnedBinormals.Free;
  SkinnedTangents.Free;
  RenderVertices.Free;
  RenderNormals.Free;
  RenderTexCoords.Free;
  RenderBinormals.Free;
  RenderTangents.Free;
  ShaderDrawList.Free;
  ShaderTangentList.Free;
  ShaderShadowList.Free;
  inherited Destroy;
end;
{ @end $4FBEDC }

{ @routine $4FBF94 TSkinnedMeshObject_PrepareRender }
procedure TSkinnedMeshObject.PrepareRender(var RCI: TRenderContextInfo;
  TangentSpace, TangentSpaceReady: Boolean);
var
  SavedIgnoreMaterials: Boolean;
begin
  SavedIgnoreMaterials := RCI.IgnoreMaterials;
  RCI.IgnoreMaterials := False;
  FLastFrame := -1;
  if TangentSpaceReady then
    if TangentSpace then BuildListFrameGPUTangentSpace(0, RCI, True)
    else BuildListFrameGPU(0, RCI, True);
  FLastFrame := -1;
  if TangentSpace then BuildListFrameTangentSpace(0, RCI)
  else BuildListFrame(0, RCI);

  RCI.IgnoreMaterials := True;
  FLastFrame := -1;
  if TangentSpaceReady then
    if TangentSpace then BuildListFrameGPUTangentSpace(0, RCI, True)
    else BuildListFrameGPU(0, RCI, True);
  FLastFrame := -1;
  if TangentSpace then BuildListFrameTangentSpace(0, RCI)
  else BuildListFrame(0, RCI);
  RCI.IgnoreMaterials := SavedIgnoreMaterials;
end;
{ @end $4FBF94 }

{ @routine $4FC078 TSkinnedMeshObject_BuildList }
procedure TSkinnedMeshObject.BuildList(var RCI: TRenderContextInfo);
var
  TangentSpace, UseShader: Boolean;
begin
  TangentSpace := stagTangentSpace in RCI.States.ShaderOptions;
  UseShader := stagHardwareSkinned in RCI.States.ShaderOptions;
  if InterpolateFrames then begin
    if UseShader then begin
      if TangentSpace then BuildListLerpFrameGPUTangentSpace(CurrentFrame, NextFrame, FrameDelta, RCI)
      else BuildListLerpFrameGPU(CurrentFrame, NextFrame, FrameDelta, RCI);
    end else
      if TangentSpace then BuildListLerpFrameTangentSpace(CurrentFrame, NextFrame, FrameDelta, RCI)
      else BuildListLerpFrame(CurrentFrame, NextFrame, FrameDelta, RCI);
  end else begin
    if UseShader then begin
      if TangentSpace then BuildListFrameGPUTangentSpace(CurrentFrame, RCI, False)
      else BuildListFrameGPU(CurrentFrame, RCI, False);
    end else
      if TangentSpace then BuildListFrameTangentSpace(CurrentFrame, RCI)
      else BuildListFrame(CurrentFrame, RCI);
  end;
end;
{ @end $4FC078 }

{ @routine $4FC164 TSkinnedMeshObject_BuildListExt }
procedure TSkinnedMeshObject.BuildListExt(Frame: Integer; var RCI: TRenderContextInfo);
begin
  with RCI.States do
    if stagHardwareSkinned in ShaderOptions then begin
      if stagTangentSpace in ShaderOptions then BuildListFrameGPUTangentSpace(Frame, RCI, False)
      else BuildListFrameGPU(Frame, RCI, False);
    end else
      if stagTangentSpace in ShaderOptions then BuildListFrameTangentSpace(Frame, RCI)
      else BuildListFrame(Frame, RCI);
end;
{ @end $4FC164 }

{ @routine $4FC1B4 TSkinnedMeshObject_BuildListLerpExt }
procedure TSkinnedMeshObject.BuildListLerpExt(First, Last: Integer; Delta: Single; var RCI: TRenderContextInfo);
begin
  with RCI.States do
    if stagHardwareSkinned in ShaderOptions then begin
      if stagTangentSpace in ShaderOptions then BuildListLerpFrameGPUTangentSpace(First, Last, Delta, RCI)
      else BuildListLerpFrameGPU(First, Last, Delta, RCI);
    end else
      if stagTangentSpace in ShaderOptions then BuildListLerpFrameTangentSpace(First, Last, Delta, RCI)
      else BuildListLerpFrame(First, Last, Delta, RCI);
end;
{ @end $4FC1B4 }

{ @routine $4FC21C TSkinnedMeshObject_BuildListBlendExt }
procedure TSkinnedMeshObject.BuildListBlendExt(BlendFrame, Frame: Integer; Weight: Single; var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, Frame, BlendFrame, Weight);
  with RCI.States do
    if stagHardwareSkinned in ShaderOptions then begin
      if stagTangentSpace in ShaderOptions then BuildListFrameGPUTangentSpaceBlend(RCI)
      else BuildListFrameGPUBlend(RCI);
    end else
      if stagTangentSpace in ShaderOptions then BuildListFrameTangentSpaceBlend(RCI)
      else BuildListFrameBlend(RCI);
  vSkinnedMeshesBlendCount := vSkinnedMeshesBlendCount + 1;
end;
{ @end $4FC21C }

{ @routine $4FC2E4 TSkinnedMeshObject_BuildListLerpBlendExt }
procedure TSkinnedMeshObject.BuildListLerpBlendExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; var RCI: TRenderContextInfo);
var
  I: Integer;
  A, B: TMatrix;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do begin
    BoneFrames.InterpolatedMatrixQ(A, I, Frame, NextFrame, Delta);
    BoneFrames.InterpolatedMatrixQ(B, I, BlendFrame, NextBlend, Delta);
    MatrixLerp(A, B, Weight, BoneMatrices^[I]);
  end;
  with RCI.States do
    if stagHardwareSkinned in ShaderOptions then begin
      if stagTangentSpace in ShaderOptions then BuildListFrameGPUTangentSpaceBlend(RCI)
      else BuildListFrameGPUBlend(RCI);
    end else
      if stagTangentSpace in ShaderOptions then BuildListFrameTangentSpaceBlend(RCI)
      else BuildListFrameBlend(RCI);
  vSkinnedMeshesLerpBlendCount := vSkinnedMeshesLerpBlendCount + 1;
end;
{ @end $4FC2E4 }

procedure TSkinnedMeshObject.PoolBuildListBlendExt(BlendFrame, Frame: Integer; Weight: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, Frame, BlendFrame, Weight);
  PoolBuildListFrameBlend(Matrix, RCI);
  vSkinnedMeshesBlendCount := vSkinnedMeshesBlendCount + 1;
end;

{ @routine $4FC3E0 TSkinnedMeshObject_PoolBuildListBlendToDAExt }
procedure TSkinnedMeshObject.PoolBuildListBlendToDAExt(BlendFrame, Frame: Integer; Weight: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, Frame, BlendFrame, Weight);
  PoolBuildListFrameBlendToDrawArrays(Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, RCI);
  Inc(vSkinnedMeshesBlendCount);
end;
{ @end $4FC3E0 }

procedure TSkinnedMeshObject.PoolBuildListLerpBlendExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo);
var
  I: Integer;
  A, B: TMatrix;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do begin
    BoneFrames.InterpolatedMatrixQ(A, I, Frame, NextFrame, Delta);
    BoneFrames.InterpolatedMatrixQ(B, I, BlendFrame, NextBlend, Delta);
    MatrixLerp(A, B, Weight, BoneMatrices^[I]);
  end;
  PoolBuildListFrameBlend(Matrix, RCI);
  vSkinnedMeshesLerpBlendCount := vSkinnedMeshesLerpBlendCount + 1;
end;

{ @routine $4FC468 TSkinnedMeshObject_PoolBuildListLerpBlendToDAExt }
procedure TSkinnedMeshObject.PoolBuildListLerpBlendToDAExt(BlendFrame, NextBlend, Frame, NextFrame: Integer; Delta, Weight: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo);
var
  I: Integer;
  A, B: TMatrix;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do begin
    BoneFrames.InterpolatedMatrixQ(A, I, Frame, NextFrame, Delta);
    BoneFrames.InterpolatedMatrixQ(B, I, BlendFrame, NextBlend, Delta);
    MatrixLerp(A, B, Weight, BoneMatrices^[I]);
  end;
  PoolBuildListFrameBlendToDrawArrays(Matrix, OutVertices, OutNormals, OutTexCoords, VertexIndex, RCI);
  Inc(vSkinnedMeshesLerpBlendCount);
end;
{ @end $4FC468 }

{ @routine $4FC528 TSkinnedMeshObject_BuildListFrameBlend }
procedure TSkinnedMeshObject.BuildListFrameBlend(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData: PAffineVectorArray;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
begin
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
    VertexData := Vertices.Data;
    if not RCI.IgnoreMaterials then begin
      NormalData := Normals.Data;
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        DestNormal := @SkinnedNormals.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        DestNormal^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
          mov edx, DestNormal
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        Normal := @NormalData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ <> 0 then begin
              CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
              CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
            end else Break;
          end;
      end;
    end else
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ <> 0 then begin
              CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
            end else Break;
          end;
      end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
        for I := RenderVertices.Count - 1 downto 0 do begin
          DrawNormals^[I] := NormalData^[NormalMap^[I]];
          DrawVertices^[I] := VertexData^[VertexMap^[I]];
        end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $4FC528 }

{ @routine $4FCAB0 TSkinnedMeshObject_BuildListFrameTangentSpaceBlend }
procedure TSkinnedMeshObject.BuildListFrameTangentSpaceBlend(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, BinormalData, TangentData: PAffineVectorArray;
  Vertex, Normal, Binormal, Tangent: PAffineVector;
  DestVertex, DestNormal, DestBinormal, DestTangent: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
begin
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
  if SkinnedBinormals.Count <> Vertices.Count then begin
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    if FUseVertexArrays then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
  end;
  VertexData := Vertices.Data;
  if not RCI.IgnoreMaterials then begin
    NormalData := Normals.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      DestBinormal := @SkinnedBinormals.Data^[I];
      DestTangent := @SkinnedTangents.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      DestBinormal^ := NullVector;
      DestTangent^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestBinormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestTangent
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      Normal := @NormalData^[I];
      Binormal := @BinormalData^[I];
      Tangent := @TangentData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestBinormal^, Binormal^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestTangent^, Tangent^, BoneMatrices^[BoneID], Weight);
          end else Break;
        end;
    end;
  end else
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          end else Break;
        end;
    end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  BinormalData := SkinnedBinormals.Data;
  TangentData := SkinnedTangents.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
      DrawBinormals := RenderBinormals.Data;
      DrawTangents := RenderTangents.Data;
      for I := RenderVertices.Count - 1 downto 0 do begin
        DrawNormals^[I] := NormalData^[NormalMap^[I]];
        DrawVertices^[I] := VertexData^[VertexMap^[I]];
        DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
        DrawTangents^[I] := TangentData^[VertexMap^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $4FCAB0 }

{ @routine $4FD314 TSkinnedMeshObject_BuildListFrameGPUBlend }
procedure TSkinnedMeshObject.BuildListFrameGPUBlend(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
  if RCI.States.BoneMatricesLocation >= 0 then
    ShaderMatricesLocation := RCI.States.BoneMatricesLocation
  else if ShaderMatricesLocation < 0 then
    ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
  if ShaderMatricesLocation = -1 then Exit;
  glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderDrawList) or (ShaderDrawList.Handle = 0) then begin
        if not Assigned(ShaderDrawList) then ShaderDrawList := TOSWListHandle.Create;
        ShaderDrawList.AllocateHandle;
        glNewList(ShaderDrawList.Handle, $1300);
      end else begin
        glCallList(ShaderDrawList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $4FD314 }

{ @routine $4FE168 TSkinnedMeshObject_BuildListFrameGPUTangentSpaceBlend }
procedure TSkinnedMeshObject.BuildListFrameGPUTangentSpaceBlend(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, BinormalData, TangentData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
  if RCI.States.BoneMatricesLocation >= 0 then
    ShaderMatricesLocation := RCI.States.BoneMatricesLocation
  else if ShaderMatricesLocation < 0 then
    ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
  if ShaderMatricesLocation = -1 then Exit;
  glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderTangentList) or (ShaderTangentList.Handle = 0) then begin
        if not Assigned(ShaderTangentList) then ShaderTangentList := TOSWListHandle.Create;
        ShaderTangentList.AllocateHandle;
        glNewList(ShaderTangentList.Handle, $1300);
      end else begin
        glCallList(ShaderTangentList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if ((RenderBinormals.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTangents.SetCount(Group.VertexIndices.Count + 3);
      RenderBinormals.Put(RenderBinormals.Count - 3, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 2, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 1, XVector);
      RenderTangents.Put(RenderBinormals.Count - 3, XVector);
      RenderTangents.Put(RenderBinormals.Count - 2, XVector);
      RenderTangents.Put(RenderBinormals.Count - 1, XVector);
    end else begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
    DrawBinormals := RenderBinormals.Data;
    DrawTangents := RenderTangents.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
      DrawTangents^[I] := TangentData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  BinormalData := Binormals.Data;
  TangentData := Tangents.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawBinormals := RenderBinormals.Data;
  DrawTangents := RenderTangents.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $4FE168 }

procedure TSkinnedMeshObject.PoolBuildListFrameBlend(const Matrix: TMatrix; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if not RCI.IgnoreMaterials then
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      Normal := @Normals.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end
  else
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(TransformedNormal, NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glNormal3fv(@TransformedNormal);
      xglTexCoord2fv(@TexData^[TexMap^[I]]);
      glVertex3fv(@TransformedVertex);
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glVertex3fv(@TransformedVertex);
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;

{ @routine $4FF2F0 TSkinnedMeshObject_PoolBuildListFrameBlendToDrawArrays }
procedure TSkinnedMeshObject.PoolBuildListFrameBlendToDrawArrays(const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if not RCI.IgnoreMaterials then
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      Normal := @Normals.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end
  else
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(OutNormals^[VertexIndex], NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      OutTexCoords^[VertexIndex] := TexData^[TexMap^[I]];
      VertexIndex := VertexIndex + 1;
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      VertexIndex := VertexIndex + 1;
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $4FF2F0 }

{ @routine $4FF680 TSkinnedMeshObject_BuildListFrame }
procedure TSkinnedMeshObject.BuildListFrame(Frame: Integer; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  Matrices: PMatrixArray;
  VertexData, NormalData: PAffineVectorArray;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
begin
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastFrame := -1;
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if FLastFrame <> Frame then begin
    VertexData := Vertices.Data;
    if not RCI.IgnoreMaterials then begin
      NormalData := Normals.Data;
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        DestNormal := @SkinnedNormals.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        DestNormal^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
          mov edx, DestNormal
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        Normal := @NormalData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, Matrices^[Frame], Weight);
          end;
      end;
    end else
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
          end;
      end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
      if FLastFrame <> Frame then
        for I := RenderVertices.Count - 1 downto 0 do begin
          DrawNormals^[I] := NormalData^[NormalMap^[I]];
          DrawVertices^[I] := VertexData^[VertexMap^[I]];
        end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := Frame;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesCount := vSkinnedMeshesCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $4FF680 }

{ @routine $4FFC78 TSkinnedMeshObject_BuildListFrameTangentSpace }
procedure TSkinnedMeshObject.BuildListFrameTangentSpace(Frame: Integer; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  Matrices: PMatrixArray;
  VertexData, NormalData, BinormalData, TangentData: PAffineVectorArray;
  Vertex, Normal, Binormal, Tangent: PAffineVector;
  DestVertex, DestNormal, DestBinormal, DestTangent: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
begin
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    FLastFrame := -1;
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
  if SkinnedBinormals.Count <> Vertices.Count then begin
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    FLastFrame := -1;
    if FUseVertexArrays then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if FLastFrame <> Frame then begin
  VertexData := Vertices.Data;
  if not RCI.IgnoreMaterials then begin
    NormalData := Normals.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      DestBinormal := @SkinnedBinormals.Data^[I];
      DestTangent := @SkinnedTangents.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      DestBinormal^ := NullVector;
      DestTangent^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestBinormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestTangent
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      Normal := @NormalData^[I];
      Binormal := @BinormalData^[I];
      Tangent := @TangentData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestBinormal^, Binormal^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestTangent^, Tangent^, Matrices^[Frame], Weight);
          end else Break;
        end;
    end;
  end else
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
          end else Break;
        end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  BinormalData := SkinnedBinormals.Data;
  TangentData := SkinnedTangents.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
      DrawBinormals := RenderBinormals.Data;
      DrawTangents := RenderTangents.Data;
      if FLastFrame <> Frame then
      for I := RenderVertices.Count - 1 downto 0 do begin
        DrawNormals^[I] := NormalData^[NormalMap^[I]];
        DrawVertices^[I] := VertexData^[VertexMap^[I]];
        DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
        DrawTangents^[I] := TangentData^[VertexMap^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := Frame;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesCount := vSkinnedMeshesCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $4FFC78 }

{ @routine $50057C TSkinnedMeshObject_BuildListLerpFrame }
procedure TSkinnedMeshObject.BuildListLerpFrame(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData: PAffineVectorArray;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, FirstFrame, LastFrame, Delta);
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
    VertexData := Vertices.Data;
    if not RCI.IgnoreMaterials then begin
      NormalData := Normals.Data;
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        DestNormal := @SkinnedNormals.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        DestNormal^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
          mov edx, DestNormal
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        Normal := @NormalData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ <> 0 then begin
              CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
              CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
            end else Break;
          end;
      end;
    end else
      for I := Vertices.Count - 1 downto 0 do begin
        DestVertex := @SkinnedVertices.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @VertexData^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do begin
            if PInteger(@Weight)^ <> 0 then begin
              CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
            end else Break;
          end;
      end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
        for I := RenderVertices.Count - 1 downto 0 do begin
          DrawNormals^[I] := NormalData^[NormalMap^[I]];
          DrawVertices^[I] := VertexData^[VertexMap^[I]];
        end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $50057C }

{ @routine $500B58 TSkinnedMeshObject_BuildListLerpFrameTangentSpace }
procedure TSkinnedMeshObject.BuildListLerpFrameTangentSpace(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, BinormalData, TangentData: PAffineVectorArray;
  Vertex, Normal, Binormal, Tangent: PAffineVector;
  DestVertex, DestNormal, DestBinormal, DestTangent: PAffineVector;
  TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
begin
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, FirstFrame, LastFrame, Delta);
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  TexCoordData := TexCoords.Data;
  if (SkinnedVertices.Count <> Vertices.Count) or
     (FUseVertexArrays and (RenderVertices.Count <> Group.VertexIndices.Count)) then begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    if FUseVertexArrays then begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
      DrawTexCoords := RenderTexCoords.Data;
      for I := Group.VertexIndices.Count - 1 downto 0 do
        DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
    end;
  end;
  if SkinnedBinormals.Count <> Vertices.Count then begin
    SkinnedBinormals.SetCount(Vertices.Count);
    SkinnedTangents.SetCount(Vertices.Count);
    if FUseVertexArrays then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
  end;
  VertexData := Vertices.Data;
  if not RCI.IgnoreMaterials then begin
    NormalData := Normals.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      DestBinormal := @SkinnedBinormals.Data^[I];
      DestTangent := @SkinnedTangents.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      DestBinormal^ := NullVector;
      DestTangent^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestBinormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestTangent
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      Normal := @NormalData^[I];
      Binormal := @BinormalData^[I];
      Tangent := @TangentData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestBinormal^, Binormal^, BoneMatrices^[BoneID], Weight);
            CombineVector3fTransformW0(DestTangent^, Tangent^, BoneMatrices^[BoneID], Weight);
          end else Break;
        end;
    end;
  end else
    for I := Vertices.Count - 1 downto 0 do begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @VertexData^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if PInteger(@Weight)^ <> 0 then begin
            CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          end else Break;
        end;
    end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  BinormalData := SkinnedBinormals.Data;
  TangentData := SkinnedTangents.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      DrawVertices := RenderVertices.Data;
      DrawNormals := RenderNormals.Data;
      DrawTexCoords := RenderTexCoords.Data;
      DrawBinormals := RenderBinormals.Data;
      DrawTangents := RenderTangents.Data;
      for I := RenderVertices.Count - 1 downto 0 do begin
        DrawNormals^[I] := NormalData^[NormalMap^[I]];
        DrawVertices^[I] := VertexData^[VertexMap^[I]];
        DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
        DrawTangents^[I] := TangentData^[VertexMap^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, SkinnedVertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do
        glVertex3fv(@VertexData^[VertexMap^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $500B58 }

{ @routine $501420 TSkinnedMeshObject_BuildListFrameGPU }
procedure TSkinnedMeshObject.BuildListFrameGPU(Frame: Integer; var RCI: TRenderContextInfo; PrepareOnly: Boolean);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if not PrepareOnly then begin
    if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
    if RCI.States.BoneMatricesLocation >= 0 then
      ShaderMatricesLocation := RCI.States.BoneMatricesLocation
    else if ShaderMatricesLocation < 0 then
      ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
    if ShaderMatricesLocation = -1 then Exit;
    if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
    if not Assigned(BoneMatrices) then
      BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
    if FLastFrame <> Frame then
      for I := BoneFrames.Count - 1 downto 0 do
        BoneMatrices^[I] := BoneFrames[I].LocalMatrixList^[Frame];
    glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  end else begin
    if not Assigned(BoneMatrices) then
      BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
    for I := BoneFrames.Count - 1 downto 0 do
      BoneMatrices^[I] := BoneFrames[I].LocalMatrixList^[Frame];
  end;
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderDrawList) or (ShaderDrawList.Handle = 0) then begin
        if not Assigned(ShaderDrawList) then ShaderDrawList := TOSWListHandle.Create;
        ShaderDrawList.AllocateHandle;
        glNewList(ShaderDrawList.Handle, $1300);
      end else begin
        glCallList(ShaderDrawList.Handle);
        FLastFrame := Frame;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := Frame;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := Frame;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $501420 }

{ @routine $5022EC TSkinnedMeshObject_BuildListFrameGPUTangentSpace }
procedure TSkinnedMeshObject.BuildListFrameGPUTangentSpace(Frame: Integer; var RCI: TRenderContextInfo; PrepareOnly: Boolean);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, BinormalData, TangentData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if not PrepareOnly then begin
    if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
    if RCI.States.BoneMatricesLocation >= 0 then
      ShaderMatricesLocation := RCI.States.BoneMatricesLocation
    else if ShaderMatricesLocation < 0 then
      ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
    if ShaderMatricesLocation = -1 then Exit;
    if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
    if not Assigned(BoneMatrices) then
      BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
    if FLastFrame <> Frame then
      for I := BoneFrames.Count - 1 downto 0 do
        BoneMatrices^[I] := BoneFrames[I].LocalMatrixList^[Frame];
    glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  end else begin
    if not Assigned(BoneMatrices) then
      BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
    for I := BoneFrames.Count - 1 downto 0 do
      BoneMatrices^[I] := BoneFrames[I].LocalMatrixList^[Frame];
  end;
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderTangentList) or (ShaderTangentList.Handle = 0) then begin
        if not Assigned(ShaderTangentList) then ShaderTangentList := TOSWListHandle.Create;
        ShaderTangentList.AllocateHandle;
        glNewList(ShaderTangentList.Handle, $1300);
      end else begin
        glCallList(ShaderTangentList.Handle);
        FLastFrame := Frame;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := Frame;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if ((RenderBinormals.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTangents.SetCount(Group.VertexIndices.Count + 3);
      RenderBinormals.Put(RenderBinormals.Count - 3, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 2, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 1, XVector);
      RenderTangents.Put(RenderBinormals.Count - 3, XVector);
      RenderTangents.Put(RenderBinormals.Count - 2, XVector);
      RenderTangents.Put(RenderBinormals.Count - 1, XVector);
    end else begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
    DrawBinormals := RenderBinormals.Data;
    DrawTangents := RenderTangents.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
      DrawTangents^[I] := TangentData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  BinormalData := Binormals.Data;
  TangentData := Tangents.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawBinormals := RenderBinormals.Data;
  DrawTangents := RenderTangents.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := Frame;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesCount := vGPUSkinnedMeshesCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $5022EC }

{ @routine $5034D8 TSkinnedMeshObject_BuildListLerpFrameGPU }
procedure TSkinnedMeshObject.BuildListLerpFrameGPU(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
  if RCI.States.BoneMatricesLocation >= 0 then
    ShaderMatricesLocation := RCI.States.BoneMatricesLocation
  else if ShaderMatricesLocation < 0 then
    ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
  if ShaderMatricesLocation = -1 then Exit;
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, FirstFrame, LastFrame, Delta);
  glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderDrawList) or (ShaderDrawList.Handle = 0) then begin
        if not Assigned(ShaderDrawList) then ShaderDrawList := TOSWListHandle.Create;
        ShaderDrawList.AllocateHandle;
        glNewList(ShaderDrawList.Handle, $1300);
      end else begin
        glCallList(ShaderDrawList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $5034D8 }

{ @routine $504308 TSkinnedMeshObject_BuildListLerpFrameGPUTangentSpace }
procedure TSkinnedMeshObject.BuildListLerpFrameGPUTangentSpace(FirstFrame, LastFrame: Integer; Delta: Single; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, BinormalData, TangentData, TexCoordData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  DrawVertices, DrawNormals, DrawBinormals, DrawTangents, DrawTexCoords: PAffineVectorArray;
  Weights, BoneIDs: TVector;
  InfluenceCount: Single;
  InfluenceLimit: Integer;
begin
  if (RCI.States.AppliedShader = nil) or not TOSWShader(RCI.States.AppliedShader).Enabled then Exit;
  if RCI.States.BoneMatricesLocation >= 0 then
    ShaderMatricesLocation := RCI.States.BoneMatricesLocation
  else if ShaderMatricesLocation < 0 then
    ShaderMatricesLocation := TOSWShader(RCI.States.AppliedShader).GetUniformLocation(ShaderMatricesName);
  if ShaderMatricesLocation = -1 then Exit;
  if not Assigned(BoneMatrices) then
    BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, FirstFrame, LastFrame, Delta);
  glUniformMatrix4fvARB(ShaderMatricesLocation, BoneFrames.Count, False, @BoneMatrices^[0][0][0]);
  if FUseDisplayLists then begin
    if not RCI.IgnoreMaterials then begin
      if not Assigned(ShaderTangentList) or (ShaderTangentList.Handle = 0) then begin
        if not Assigned(ShaderTangentList) then ShaderTangentList := TOSWListHandle.Create;
        ShaderTangentList.AllocateHandle;
        glNewList(ShaderTangentList.Handle, $1300);
      end else begin
        glCallList(ShaderTangentList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end else begin
      if not Assigned(ShaderShadowList) or (ShaderShadowList.Handle = 0) then begin
        if not Assigned(ShaderShadowList) then ShaderShadowList := TOSWListHandle.Create;
        ShaderShadowList.AllocateHandle;
        glNewList(ShaderShadowList.Handle, $1300);
      end else begin
        glCallList(ShaderShadowList.Handle);
        FLastFrame := -1;
        FLastBatchFrame := -1;
        FLastIgnoreMaterials := RCI.IgnoreMaterials;
        vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
        vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
        Exit;
      end;
    end;
  end;
  InfluenceLimit := BonesPerVertex;
  if InfluenceLimit > 4 then InfluenceLimit := 4;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then
    NormalMap := Group.NormalIndices.Data
  else
    NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then
    TexCoordMap := Group.TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if ((RenderVertices.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderVertices.SetCount(Group.VertexIndices.Count + 3);
      RenderNormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTexCoords.SetCount(Group.VertexIndices.Count + 3);
      RenderVertices.Put(RenderVertices.Count - 3, NullVector);
      RenderVertices.Put(RenderVertices.Count - 2, NullVector);
      RenderVertices.Put(RenderVertices.Count - 1, NullVector);
      RenderNormals.Put(RenderVertices.Count - 3, XVector);
      RenderNormals.Put(RenderVertices.Count - 2, XVector);
      RenderNormals.Put(RenderVertices.Count - 1, XVector);
      RenderTexCoords.Put(RenderVertices.Count - 3, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 2, NullVector);
      RenderTexCoords.Put(RenderVertices.Count - 1, NullVector);
    end else begin
      RenderVertices.SetCount(Group.VertexIndices.Count);
      RenderNormals.SetCount(Group.VertexIndices.Count);
      RenderTexCoords.SetCount(Group.VertexIndices.Count);
    end;
    DrawVertices := RenderVertices.Data;
    DrawNormals := RenderNormals.Data;
    DrawTexCoords := RenderTexCoords.Data;
    VertexData := Vertices.Data;
    NormalData := Normals.Data;
    TexCoordData := TexCoords.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawTexCoords^[I] := TexCoordData^[TexCoordMap^[I]];
      DrawNormals^[I] := NormalData^[NormalMap^[I]];
      DrawVertices^[I] := VertexData^[VertexMap^[I]];
    end;
  end;
  if ((RenderBinormals.Count <> Group.VertexIndices.Count) or FUseDisplayLists) and FUseVertexArrays then begin
    FLastFrame := -1;
    if FUseDisplayLists then begin
      RenderBinormals.SetCount(Group.VertexIndices.Count + 3);
      RenderTangents.SetCount(Group.VertexIndices.Count + 3);
      RenderBinormals.Put(RenderBinormals.Count - 3, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 2, XVector);
      RenderBinormals.Put(RenderBinormals.Count - 1, XVector);
      RenderTangents.Put(RenderBinormals.Count - 3, XVector);
      RenderTangents.Put(RenderBinormals.Count - 2, XVector);
      RenderTangents.Put(RenderBinormals.Count - 1, XVector);
    end else begin
      RenderBinormals.SetCount(Group.VertexIndices.Count);
      RenderTangents.SetCount(Group.VertexIndices.Count);
    end;
    DrawBinormals := RenderBinormals.Data;
    DrawTangents := RenderTangents.Data;
    BinormalData := Binormals.Data;
    TangentData := Tangents.Data;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      DrawBinormals^[I] := BinormalData^[VertexMap^[I]];
      DrawTangents^[I] := TangentData^[VertexMap^[I]];
    end;
  end;
  if not Assigned(DrawBoneWeights) and FUseVertexArrays then begin
    if not Assigned(DrawBoneWeights) then
      DrawBoneWeights := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if not Assigned(DrawBoneIDs) then
      DrawBoneIDs := AllocMem(RenderVertices.Count * SizeOf(TVector));
    if FUseDisplayLists then begin
      DrawBoneWeights^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 3] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 2] := NullHmgVector;
      DrawBoneWeights^[RenderVertices.Count - 1] := NullHmgVector;
      DrawBoneIDs^[RenderVertices.Count - 1] := NullHmgVector;
    end;
    for I := Group.VertexIndices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      DrawBoneWeights^[I] := Weights;
      DrawBoneIDs^[I] := BoneIDs;
    end;
    if not Assigned(VertexBoneWeights) then
      VertexBoneWeights := AllocMem(Vertices.Count * SizeOf(TVector));
    if not Assigned(VertexBoneIDs) then
      VertexBoneIDs := AllocMem(Vertices.Count * SizeOf(TVector));
    for I := Vertices.Count - 1 downto 0 do begin
      InfluenceCount := 0;
      Weights := NullHmgVector;
      BoneIDs := NullHmgVector;
      for J := 0 to InfluenceLimit - 1 do
        with VerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Weights[J] := Weight;
          BoneIDs[J] := BoneID;
          InfluenceCount := InfluenceCount + 1;
        end;
      VertexBoneWeights^[I] := Weights;
      VertexBoneIDs^[I] := BoneIDs;
    end;
  end;
  VertexData := Vertices.Data;
  NormalData := Normals.Data;
  BinormalData := Binormals.Data;
  TangentData := Tangents.Data;
  TexCoordData := TexCoords.Data;
  DrawVertices := RenderVertices.Data;
  DrawNormals := RenderNormals.Data;
  DrawBinormals := RenderBinormals.Data;
  DrawTangents := RenderTangents.Data;
  DrawTexCoords := RenderTexCoords.Data;
  if FUseVertexArrays then begin
    if not RCI.IgnoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DrawVertices);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DrawNormals);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DrawTexCoords);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, DrawBoneIDs);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawBinormals);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glTexCoordPointer(3, $1406, 12, DrawTangents);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, RenderVertices.Count);
      glDrawArrays(4, 0, RenderVertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + TangentsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + BinormalsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VertexData);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneWeights);
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, VertexBoneIDs);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glLockArraysEXT(0, Vertices.Count);
      glDrawElements(4, Group.VertexIndices.Count, $1405, VertexMap);
      if GL_EXT_compiled_vertex_array and (Vertices.Count > 0) then glUnlockArraysEXT();
      glClientActiveTextureARB($84C0 + BoneIDsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + WeightsTexCoordIndex);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not RCI.IgnoreMaterials then
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + BinormalsTexCoordIndex, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB($84C0 + TangentsTexCoordIndex, @TangentData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end
    else
      for I := 0 to Group.VertexIndices.Count - 1 do begin
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        InfluenceCount := 0;
        Weights := NullHmgVector;
        BoneIDs := NullHmgVector;
        for J := 0 to InfluenceLimit - 1 do
          with VerticesBonesWeights^[VertexMap^[I]]^[J] do begin
            if Weight = 0 then Break;
            Weights[J] := Weight;
            BoneIDs[J] := BoneID;
            InfluenceCount := InfluenceCount + 1;
          end;
        glMultiTexCoord4fvARB($84C0 + WeightsTexCoordIndex, @Weights);
        glMultiTexCoord4fvARB($84C0 + BoneIDsTexCoordIndex, @BoneIDs);
      end;
    glEnd;
  end;
  if FUseDisplayLists then glEndList;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vGPUSkinnedMeshesLerpCount := vGPUSkinnedMeshesLerpCount + 1;
  vGPUBonesCount := vGPUBonesCount + BoneFrames.Count;
end;
{ @end $504308 }

procedure TSkinnedMeshObject.PoolBuildListFrame(Frame: Integer; const Matrix: TMatrix; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  Matrices: PMatrixArray;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if FLastBatchFrame <> Frame then
  begin
    if not RCI.IgnoreMaterials then
    begin
      for I := Vertices.Count - 1 downto 0 do
      begin
        DestVertex := @SkinnedVertices.Data^[I];
        DestNormal := @SkinnedNormals.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        DestNormal^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
          mov edx, DestNormal
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @Vertices.Data^[I];
        Normal := @Normals.Data^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, Matrices^[Frame], Weight);
          end;
      end;
    end
    else
    begin
      for I := Vertices.Count - 1 downto 0 do
      begin
        DestVertex := @SkinnedVertices.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @Vertices.Data^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
          end;
      end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(TransformedNormal, NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glNormal3fv(@TransformedNormal);
      xglTexCoord2fv(@TexData^[TexMap^[I]]);
      glVertex3fv(@TransformedVertex);
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glVertex3fv(@TransformedVertex);
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := Frame;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesCount := vSkinnedMeshesCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;

{ @routine $505458 TSkinnedMeshObject_PoolBuildListFrameToDrawArrays }
procedure TSkinnedMeshObject.PoolBuildListFrameToDrawArrays(Frame: Integer; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  // The immediate renderer uses both affine results. The adjacent 16-byte slot
  // is consistent with the homogeneous vector used by the skinning transforms.
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  Matrices: PMatrixArray;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if FLastBatchFrame <> Frame then
  begin
    if not RCI.IgnoreMaterials then
    begin
      for I := Vertices.Count - 1 downto 0 do
      begin
        DestVertex := @SkinnedVertices.Data^[I];
        DestNormal := @SkinnedNormals.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        DestNormal^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
          mov edx, DestNormal
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @Vertices.Data^[I];
        Normal := @Normals.Data^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
            CombineVector3fTransformW0(DestNormal^, Normal^, Matrices^[Frame], Weight);
          end;
      end;
    end
    else
    begin
      for I := Vertices.Count - 1 downto 0 do
      begin
        DestVertex := @SkinnedVertices.Data^[I];
        {$IFDEF CPUX86_64}
        DestVertex^ := NullVector;
        {$ELSE}
        asm
          xor ecx, ecx
          mov edx, DestVertex
          mov [edx], ecx
          mov [edx + 4], ecx
          mov [edx + 8], ecx
        end;
        {$ENDIF}
        Vertex := @Vertices.Data^[I];
        for J := 0 to BonesPerVertex - 1 do
          with VerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then Break;
            Matrices := BoneFrames[BoneID].LocalMatrixList;
            CombineVector3fTransformW1(DestVertex^, Vertex^, Matrices^[Frame], Weight);
          end;
      end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(OutNormals^[VertexIndex], NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      OutTexCoords^[VertexIndex] := TexData^[TexMap^[I]];
      VertexIndex := VertexIndex + 1;
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      VertexIndex := VertexIndex + 1;
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := Frame;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesCount := vSkinnedMeshesCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $505458 }

procedure TSkinnedMeshObject.PoolBuildListLerpFrame(Frame, Following: Integer; Delta: Single; const Matrix: TMatrix; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  if BoneMatrices = nil then BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, Frame, Following, Delta);
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if not RCI.IgnoreMaterials then
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      Normal := @Normals.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end
  else
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  if Group.NormalIndices.Count > 0 then NormalMap := Group.NormalIndices.Data
  else NormalMap := VertexMap;
  if Group.TexCoordIndices.Count > 0 then TexMap := Group.TexCoordIndices.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(TransformedNormal, NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glNormal3fv(@TransformedNormal);
      xglTexCoord2fv(@TexData^[TexMap^[I]]);
      glVertex3fv(@TransformedVertex);
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(TransformedVertex, VertexData^[VertexMap^[I]], Matrix);
      glVertex3fv(@TransformedVertex);
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;

{ @routine $505828 TSkinnedMeshObject_PoolBuildListLerpFrameToDrawArrays }
procedure TSkinnedMeshObject.PoolBuildListLerpFrameToDrawArrays(Frame, Following: Integer; Delta: Single; const Matrix: TMatrix; OutVertices, OutNormals, OutTexCoords: PAffineVectorArray; var VertexIndex: Integer; var RCI: TRenderContextInfo);
var
  I, J: Integer;
  TransformedVertex, TransformedNormal: TAffineVector;
  HomogeneousVector: TVector;
  Group: TFGVertexNormalTexIndexList;
  VertexData, NormalData, TexData: PAffineVectorArray;
  NormalMap, TexMap, VertexMap: PListIntegers;
  Vertex, Normal: PAffineVector;
  DestVertex, DestNormal: PAffineVector;
  IndexList: TIntegerList;
  NormalMatrix: TMatrix;
begin
  NormalMatrix := Matrix;
  NormalMatrix[3] := WHmgVector;
  if BoneMatrices = nil then BoneMatrices := AllocMem(BoneFrames.Count * SizeOf(TMatrix));
  for I := BoneFrames.Count - 1 downto 0 do
    BoneFrames.InterpolatedMatrixQ(BoneMatrices^[I], I, Frame, Following, Delta);
  Group := TFGVertexNormalTexIndexList(FaceGroups[0]);
  if SkinnedVertices.Count <> Vertices.Count then
  begin
    SkinnedVertices.SetCount(Vertices.Count);
    SkinnedNormals.SetCount(Normals.Count);
    FLastBatchFrame := -1;
  end;
  if FLastIgnoreMaterials <> RCI.IgnoreMaterials then FLastFrame := -1;
  if not RCI.IgnoreMaterials then
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      DestNormal := @SkinnedNormals.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      DestNormal^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
        mov edx, DestNormal
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      Normal := @Normals.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
          CombineVector3fTransformW0(DestNormal^, Normal^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end
  else
  begin
    for I := Vertices.Count - 1 downto 0 do
    begin
      DestVertex := @SkinnedVertices.Data^[I];
      {$IFDEF CPUX86_64}
      DestVertex^ := NullVector;
      {$ELSE}
      asm
        xor ecx, ecx
        mov edx, DestVertex
        mov [edx], ecx
        mov [edx + 4], ecx
        mov [edx + 8], ecx
      end;
      {$ENDIF}
      Vertex := @Vertices.Data^[I];
      for J := 0 to BonesPerVertex - 1 do
        with VerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then Break;
          CombineVector3fTransformW1(DestVertex^, Vertex^, BoneMatrices^[BoneID], Weight);
        end;
    end;
  end;
  VertexData := SkinnedVertices.Data;
  NormalData := SkinnedNormals.Data;
  TexData := TexCoords.Data;
  VertexMap := Group.VertexIndices.Data;
  IndexList := Group.NormalIndices;
  if IndexList.Count > 0 then NormalMap := IndexList.Data
  else NormalMap := VertexMap;
  IndexList := Group.TexCoordIndices;
  if IndexList.Count > 0 then TexMap := IndexList.Data
  else TexMap := VertexMap;
  if not RCI.IgnoreMaterials then
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      NormTransform(OutNormals^[VertexIndex], NormalData^[NormalMap^[I]], NormalMatrix);
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      OutTexCoords^[VertexIndex] := TexData^[TexMap^[I]];
      VertexIndex := VertexIndex + 1;
    end;
  end
  else
  begin
    for I := 0 to Group.VertexIndices.Count - 1 do
    begin
      VectorTransform(OutVertices^[VertexIndex], VertexData^[VertexMap^[I]], Matrix);
      VertexIndex := VertexIndex + 1;
    end;
  end;
  FLastFrame := -1;
  FLastBatchFrame := -1;
  FLastIgnoreMaterials := RCI.IgnoreMaterials;
  vSkinnedMeshesLerpCount := vSkinnedMeshesLerpCount + 1;
  vBonesCount := vBonesCount + BoneFrames.Count;
end;
{ @end $505828 }

{ @routine $505C0C TSkinnedMeshObject_Clear }
procedure TSkinnedMeshObject.Clear;
begin
  inherited;
  VertexBoneWeightCount := 0;
  BonesPerVertex := 0;
  ResizeVerticesBonesWeights;
  BoneFrames.Clear;
  SkinnedVertices.Clear;
  SkinnedNormals.Clear;
  if Assigned(SkinnedBinormals) then SkinnedBinormals.Clear;
  if Assigned(SkinnedTangents) then SkinnedTangents.Clear;
  FLastFrame := -1;
  RenderVertices.Clear;
  RenderNormals.Clear;
  RenderTexCoords.Clear;
  if Assigned(RenderBinormals) then RenderBinormals.Clear;
  if Assigned(RenderTangents) then RenderTangents.Clear;
  FlushBonesMatrixList;
  DeleteVBO;
  ShaderDrawList.Free;
  ShaderDrawList := nil;
  ShaderTangentList.Free;
  ShaderTangentList := nil;
  ShaderShadowList.Free;
  ShaderShadowList := nil;
  FlushWeightsPoolList;
end;
{ @end $505C0C }

{ @routine $505CFC TSkinnedMeshObject_FlushBonesMatrixList }
procedure TSkinnedMeshObject.FlushBonesMatrixList;
begin
  if Assigned(BoneMatrices) then begin
    FreeMem(BoneMatrices);
    BoneMatrices := nil;
  end;
end;
{ @end $505CFC }

{ @routine $505D18 TSkinnedMeshObject_FlushWeightsPoolList }
procedure TSkinnedMeshObject.FlushWeightsPoolList;
begin
  if Assigned(DrawBoneWeights) then begin
    FreeMem(DrawBoneWeights);
    DrawBoneWeights := nil;
  end;
  if Assigned(DrawBoneIDs) then begin
    FreeMem(DrawBoneIDs);
    DrawBoneIDs := nil;
  end;
  if Assigned(VertexBoneWeights) then begin
    FreeMem(VertexBoneWeights);
    VertexBoneWeights := nil;
  end;
  if Assigned(VertexBoneIDs) then begin
    FreeMem(VertexBoneIDs);
    VertexBoneIDs := nil;
  end;
end;
{ @end $505D18 }

procedure TSkinnedMeshObject.AddWeightedBone(aBoneID : Integer; aWeight : Single);
begin
   if BonesPerVertex<1 then SetBonesPerVertex(1);
   SetVerticeBoneWeightCount(VertexBoneWeightCount+1);
   with VerticesBonesWeights[VertexBoneWeightCount-1][0] do begin
      BoneID:=aBoneID;
      Weight:=aWeight;
   end;
end;

procedure TSkinnedMeshObject.AddWeightedBones(const boneIDs : TVertexBoneWeightDynArray);
var
   i : Integer;
   n : Integer;
begin
   n:=Length(boneIDs);
   if BonesPerVertex<n then SetBonesPerVertex(n);
   SetVerticeBoneWeightCount(VertexBoneWeightCount+1);
   for i:=0 to n-1 do begin
      with VerticesBonesWeights[VertexBoneWeightCount-1][i] do begin
         BoneID:=boneIDs[i].BoneID;
         Weight:=boneIDs[i].Weight;
      end;
   end;
end;

{ @routine $505D7C TSkinnedMeshObject_SetWeightedBone }
procedure TSkinnedMeshObject.SetWeightedBone(VertexIndex, Influence, ID: Integer; Value: Single);
begin
  with VerticesBonesWeights^[VertexIndex]^[Influence] do begin
    BoneID := ID;
    Weight := Value;
  end;
end;
{ @end $505D7C }

procedure TSkinnedMeshObject.SetWeightedBones(Index: Integer; const Weights: TVertexBoneWeightDynArray);
var I: Integer;
begin
  for I := 0 to Length(Weights) - 1 do
    with VerticesBonesWeights^[Index]^[I] do
    begin
      BoneID := Weights[I].BoneID;
      Weight := Weights[I].Weight;
    end;
end;

{ @routine $505D98 TSkinnedMeshObject_GetExtentsFrame }
procedure TSkinnedMeshObject.GetExtentsFrame(Frame: Integer; var Minimum, Maximum: TAffineVector);
var
  I, J, K: Integer;
  Matrices: PMatrixArray;
  Position, Vertex: TAffineVector;
  Value: Single;
begin
  SetVector(Minimum, SkinnedMeshExtentHigh, SkinnedMeshExtentHigh, SkinnedMeshExtentHigh);
  SetVector(Maximum, SkinnedMeshExtentLow, SkinnedMeshExtentLow, SkinnedMeshExtentLow);
  for I := Vertices.Count - 1 downto 0 do begin
    Position := NullVector;
    for J := 0 to BonesPerVertex - 1 do
      with VerticesBonesWeights^[I]^[J] do begin
        if PInteger(@Weight)^ = 0 then Break;
        Matrices := BoneFrames[BoneID].LocalMatrixList;
        CombineVector(Position, VectorTransform(Vertices.Data^[I], Matrices^[Frame]), Weight);
      end;
    Vertex := Position;
    for K := 0 to 2 do begin
      Value := Vertex[K];
      if Value < Minimum[K] then Minimum[K] := Value;
      if Value > Maximum[K] then Maximum[K] := Value;
    end;
  end;
end;
{ @end $505D98 }

constructor TSkeletonMeshObject.Create;
begin
   BoneMatrixInvertedMeshes:=TList.Create;
	inherited Create;
end;

destructor TSkeletonMeshObject.Destroy;
begin
   Clear;
   BoneMatrixInvertedMeshes.Free;
	inherited Destroy;
end;

procedure TSkeletonMeshObject.WriteToFiler(writer : TVirtualWriter);
var
   i : Integer;
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0); // Archive Version 0
      WriteInteger(VertexBoneWeightCount);
      WriteInteger(BonesPerVertex);
      for i:=0 to VertexBoneWeightCount-1 do
         Write(VerticesBonesWeights[i][0], BonesPerVertex*SizeOf(TVertexBoneWeight));
   end;
end;

procedure TSkeletonMeshObject.ReadFromFiler(reader : TVirtualReader);
var
	archiveVersion, i : integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
	if archiveVersion=0 then with reader do begin
      VertexBoneWeightCount:=ReadInteger;
      BonesPerVertex:=ReadInteger;
      ResizeVerticesBonesWeights;
      for i:=0 to VertexBoneWeightCount-1 do
         Read(VerticesBonesWeights[i][0], BonesPerVertex*SizeOf(TVertexBoneWeight));
	end else RaiseFilerException(archiveVersion);
end;

procedure TSkeletonMeshObject.Clear;
var
   i : Integer;
begin
   inherited;
   VertexBoneWeightCount:=0;
   BonesPerVertex:=0;
   ResizeVerticesBonesWeights;
   for i:=0 to BoneMatrixInvertedMeshes.Count-1 do
      TBaseMeshObject(BoneMatrixInvertedMeshes[i]).Free;
   BoneMatrixInvertedMeshes.Clear;
end;

procedure TSkeletonMeshObject.SetVerticeBoneWeightCount(const val : Integer);
begin
   if val<>VertexBoneWeightCount then begin
      VertexBoneWeightCount:=val;
      if VertexBoneWeightCount>VertexBoneWeightCapacity then
         SetVerticeBoneWeightCapacity(VertexBoneWeightCount+16);
      LastVertexBoneWeightCount:=VertexBoneWeightCount;
   end;
end;

procedure TSkeletonMeshObject.SetVerticeBoneWeightCapacity(const val : Integer);
begin
   if val<>VertexBoneWeightCapacity then begin
      VertexBoneWeightCapacity:=val;
      ResizeVerticesBonesWeights;
   end;
end;

procedure TSkeletonMeshObject.SetBonesPerVertex(const val : Integer);
begin
   if val<>BonesPerVertex then begin
      BonesPerVertex:=val;
      ResizeVerticesBonesWeights;
   end;
end;

procedure TSkeletonMeshObject.ResizeVerticesBonesWeights;
var
   n, m, i, j : Integer;
   newArea : PVerticesBoneWeights;
begin
   n:=BonesPerVertex*VertexBoneWeightCapacity;
   if n=0 then begin
      // release everything
      if Assigned(VerticesBonesWeights) then begin
         FreeMem(VerticesBonesWeights[0]);
         FreeMem(VerticesBonesWeights);
         VerticesBonesWeights:=nil;
      end;
   end else begin
      // allocate new area
      GetMem(newArea, VertexBoneWeightCapacity*SizeOf(PVertexBoneWeightArray));
      newArea[0]:=AllocMem(n*SizeOf(TVertexBoneWeight));
      for i:=1 to VertexBoneWeightCapacity-1 do
         newArea[i]:=PVertexBoneWeightArray(PAnsiChar(newArea[0])+i*SizeOf(TVertexBoneWeight)*BonesPerVertex);
      // transfer old data
      if LastVertexBoneWeightCount<VertexBoneWeightCount then
         n:=LastVertexBoneWeightCount
      else n:=VertexBoneWeightCount;
      if LastBonesPerVertex<BonesPerVertex then
         m:=LastBonesPerVertex
      else m:=BonesPerVertex;
      for i:=0 to n-1 do
         for j:=0 to m-1 do newArea[i][j]:=VerticesBonesWeights[i][j];
      // release old area and switch to new
      if Assigned(VerticesBonesWeights) then begin
         FreeMem(VerticesBonesWeights[0]);
         FreeMem(VerticesBonesWeights);
      end;
      VerticesBonesWeights:=newArea;
   end;
   LastVertexBoneWeightCount:=VertexBoneWeightCount;
   LastBonesPerVertex:=BonesPerVertex;
end;

procedure TSkeletonMeshObject.AddWeightedBone(aBoneID : Integer; aWeight : Single);
begin
   if BonesPerVertex<1 then SetBonesPerVertex(1);
   SetVerticeBoneWeightCount(VertexBoneWeightCount+1);
   with VerticesBonesWeights[VertexBoneWeightCount-1][0] do begin
      BoneID:=aBoneID;
      Weight:=aWeight;
   end;
end;

procedure TSkeletonMeshObject.AddWeightedBones(const boneIDs : TVertexBoneWeightDynArray);
var
   i : Integer;
   n : Integer;
begin
   n:=Length(boneIDs);
   if BonesPerVertex<n then SetBonesPerVertex(n);
   SetVerticeBoneWeightCount(VertexBoneWeightCount+1);
   for i:=0 to n-1 do begin
      with VerticesBonesWeights[VertexBoneWeightCount-1][i] do begin
         BoneID:=boneIDs[i].BoneID;
         Weight:=boneIDs[i].Weight;
      end;
   end;
end;

function TSkeletonMeshObject.FindOrAdd(boneID : Integer;
                                       const vertex, normal : TAffineVector) : Integer;
var
   i : Integer;
   dynArray : TVertexBoneWeightDynArray;
begin
   if BonesPerVertex>1 then begin
      SetLength(dynArray, 1);
      dynArray[0].BoneID:=boneID;
      dynArray[0].Weight:=1;
      Result:=FindOrAdd(dynArray, vertex, normal);
      Exit;
   end;
   Result:=-1;
   for i:=0 to Vertices.Count-1 do
      if (VerticesBonesWeights[i][0].BoneID=boneID)
            and VectorEquals(Vertices.Data^[i], vertex)
            and VectorEquals(Normals.Data^[i], normal) then begin
         Result:=i;
         Break;
      end;
   if Result<0 then begin
      AddWeightedBone(boneID, 1);
      Vertices.Add(vertex);
      Result:=Normals.Add(normal);
   end;
end;

function TSkeletonMeshObject.FindOrAdd(const boneIDs : TVertexBoneWeightDynArray;
                                       const vertex, normal : TAffineVector) : Integer;
var
   i, j : Integer;
   bonesMatch : Boolean;
begin
   Result:=-1;
   for i:=0 to Vertices.Count-1 do begin
      bonesMatch:=True;
      for j:=0 to High(boneIDs) do begin
         if    (boneIDs[j].BoneID<>VerticesBonesWeights[i][j].BoneID)
            or (boneIDs[j].Weight<>VerticesBonesWeights[i][j].Weight) then begin
            bonesMatch:=False;
            Break;
         end;
      end;
      if bonesMatch and VectorEquals(Vertices[i], vertex)
                    and VectorEquals(Normals[i], normal) then begin
         Result:=i;
         Break;
      end;
   end;
   if Result<0 then begin
      AddWeightedBones(boneIDs);
      Vertices.Add(vertex);
      Result:=Normals.Add(normal);
   end;
end;

{ @routine $505EE4 TSkeletonMeshObject_PrepareBoneMatrixInvertedMeshes }
procedure TSkeletonMeshObject.PrepareBoneMatrixInvertedMeshes;
var
  I, K, BoneIndex: Integer;
  InvMesh: TBaseMeshObject;
  InvMat: TMatrix;
  Bone: TSkeletonBone;
  Point: TVector;
begin
  for I := 0 to BoneMatrixInvertedMeshes.Count - 1 do
    TBaseMeshObject(BoneMatrixInvertedMeshes[I]).Free;
  BoneMatrixInvertedMeshes.Clear;
  for K := 0 to BonesPerVertex - 1 do begin
    InvMesh := TBaseMeshObject.Create;
    BoneMatrixInvertedMeshes.Add(InvMesh);
    InvMesh.SetVertices(Vertices);
    InvMesh.SetNormals(Normals);
    for I := 0 to Vertices.Count - 1 do begin
      BoneIndex := VerticesBonesWeights^[I]^[K].BoneID;
      Bone := Owner.Owner.Skeleton.RootBones.BoneByID(BoneIndex);
      MakePoint(Point, Vertices[I]);
      InvMat := Bone.GlobalMatrix;
      InvertMatrix(InvMat);
      Point := VectorTransform(Point, InvMat);
      InvMesh.Vertices.Put(I, PAffineVector(@Point)^);
      SetVector(Point, Normals[I], 0);
      InvMat := Bone.GlobalMatrix;
      InvMat[3] := NullHmgPoint;
      InvertMatrix(InvMat);
      Point := VectorTransform(Point, InvMat);
      InvMesh.Normals.Put(I, PAffineVector(@Point)^);
    end;
  end;
end;
{ @end $505EE4 }

procedure TSkeletonMeshObject.ApplyCurrentSkeletonFrame(normalize : Boolean);
var
   i, j, boneID : Integer;
   refVertices, refNormals : TAffineVectorList;
   n, nt : TVector;
   bone : TSkeletonBone;
   skeleton : TSkeleton;
   tempvert,
   tempnorm : TAffineVector;
begin
   with TBaseMeshObject(BoneMatrixInvertedMeshes[0]) do begin
      refVertices:=Vertices;
      refNormals:=Normals;
   end;
   skeleton:=Owner.Owner.Skeleton;
   n[3]:=0;
   if BonesPerVertex=1 then begin
      // simple case, one bone per vertex
      for i:=0 to refVertices.Count-1 do begin
         boneID:=VerticesBonesWeights[i][0].BoneID;
         bone:=skeleton.BoneByID(boneID);
         Vertices.Data^[i]:=VectorTransform(refVertices.Data^[i], bone.GlobalMatrix);
         PAffineVector(@n)^:=refNormals.Data^[i];
         nt:=VectorTransform(n, bone.GlobalMatrix);
         Normals.Data^[i]:=PAffineVector(@nt)^;
      end;
   end else begin
      // multiple bones per vertex
      for i:=0 to refVertices.Count-1 do begin
         tempvert:=NullVector;
         tempnorm:=NullVector;
         for j:=0 to BonesPerVertex-1 do begin
            with TBaseMeshObject(BoneMatrixInvertedMeshes[j]) do begin
               refVertices:=Vertices;
               refNormals:=Normals;
            end;
            if VerticesBonesWeights[i][j].Weight<>0 then begin
               boneID:=VerticesBonesWeights[i][j].BoneID;
               bone:=skeleton.BoneByID(boneID);
               CombineVector(tempvert,
                             VectorTransform(refVertices.Data^[i], bone.GlobalMatrix),
                             VerticesBonesWeights[i][j].Weight);
               PAffineVector(@n)^:=refNormals.Data^[i];
               n:=VectorTransform(n, bone.GlobalMatrix);
               CombineVector(tempnorm,
                             PAffineVector(@n)^,
                             VerticesBonesWeights[i][j].Weight);
            end;
         end;
         Vertices.Data^[i]:=tempvert;
         Normals.Data^[i]:=tempnorm;
      end;
   end;
   if normalize then
      Normals.Normalize;
end;

{ @routine $5060A0 TFaceGroup_CreateOwned }
constructor TFaceGroup.CreateOwned(AOwner : TFaceGroups);
begin
   Owner:=AOwner;
   LightMapIndex:=-1;
   Create;
   if Assigned(Owner) then
      Owner.Add(Self);
end;
{ @end $5060A0 }

{ @routine $5060F4 TFaceGroup_Destroy }
destructor TFaceGroup.Destroy;
begin
   if Assigned(Owner) then
      Owner.Remove(Self);
   inherited;
end;
{ @end $5060F4 }

{ @routine $506128 TFaceGroup_WriteToFiler }
procedure TFaceGroup.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      if LightMapIndex<0 then begin
         WriteInteger(0);
         WriteString(MaterialName);
      end else begin
         WriteInteger(1);
         WriteString(MaterialName);
         WriteInteger(LightMapIndex);
      end;
   end;
end;
{ @end $506128 }

{ @routine $506178 TFaceGroup_ReadFromFiler }
procedure TFaceGroup.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion in [0..1] then with reader do begin
      MaterialName:=ReadString;
      if archiveVersion>=1 then
         LightMapIndex:=ReadInteger
      else LightMapIndex:=-1;
   end else RaiseFilerException(archiveVersion);
end;
{ @end $506178 }

{ @routine $506204 TFaceGroup_AttachLightmap }
procedure TFaceGroup.AttachLightmap(Texture: TOSWTexture; var RCI: TRenderContextInfo);
begin
  if GL_ARB_multitexture then
  begin
    glActiveTextureARB($84C1);
    RCI.States.SetGLCurrentTexture(1, $DE1, Texture.GetHandle);
    glTexEnvi($2300, $2200, $2100);
    glActiveTextureARB($84C0);
  end;
end;
{ @end $506204 }

{ @routine $506264 TFaceGroup_AttachOrDetachLightmap }
procedure TFaceGroup.AttachOrDetachLightmap(var RCI: TRenderContextInfo);
var
  Material: TOSWLibMaterial;
begin
  if GL_ARB_multitexture and not RCI.IgnoreMaterials then
    if Assigned(RCI.LightmapLibrary) then
        if Owner.OwnerMesh.FLastLightMapIndex <> LightMapIndex then
        begin
          Owner.OwnerMesh.FLastLightMapIndex := LightMapIndex;
          if LightMapIndex >= 0 then
          begin
            Material := TOSWMaterialLibrary(RCI.LightmapLibrary).Materials.GetItems(LightMapIndex);
            AttachLightmap(Material.Material.GetTexture, RCI);
            Owner.OwnerMesh.EnableLightMapArray(RCI);
          end
          else Owner.OwnerMesh.DisableLightMapArray(RCI);
        end;
end;
{ @end $506264 }

{ @routine $5062D8 TFaceGroup_PrepareMaterialLibraryCache }
procedure TFaceGroup.PrepareMaterialLibraryCache(matLib : TOSWMaterialLibrary);
begin
   if (MaterialName<>'') and (matLib<>nil) then
      MaterialCache:=matLib.Materials.GetLibMaterialByName(MaterialName)
   else MaterialCache:=nil;
end;
{ @end $5062D8 }

{ @routine $506304 TFaceGroup_DropMaterialLibraryCache }
procedure TFaceGroup.DropMaterialLibraryCache;
begin
   MaterialCache:=nil;
end;
{ @end $506304 }

{ @routine $50630C TFaceGroup_AddToTriangles }
procedure TFaceGroup.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
begin

end;
{ @end $50630C }

{ @routine $506314 TFaceGroup_Reverse }
procedure TFaceGroup.Reverse;
begin

end;
{ @end $506314 }

{ @routine $506318 TFaceGroup_Prepare }
procedure TFaceGroup.Prepare;
begin

end;
{ @end $506318 }

{ @routine $50631C TFGVertexIndexList_Create }
constructor TFGVertexIndexList.Create;
begin
   inherited;
   VertexIndices:=TIntegerList.Create;
   Mode:=fgmmTriangles;
end;
{ @end $50631C }

{ @routine $506364 TFGVertexIndexList_Destroy }
destructor TFGVertexIndexList.Destroy;
begin
   VertexIndices.Free;
   inherited;
end;
{ @end $506364 }

{ @routine $506394 TFGVertexIndexList_WriteToFiler }
procedure TFGVertexIndexList.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);
      VertexIndices.WriteToFiler(writer);
      WriteInteger(Integer(Mode));
   end;
end;
{ @end $506394 }

{ @routine $5063C8 TFGVertexIndexList_ReadFromFiler }
procedure TFGVertexIndexList.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      VertexIndices.ReadFromFiler(reader);
      Mode:=TFaceGroupMeshMode(ReadInteger);
   end else RaiseFilerException(archiveVersion);
end;
{ @end $5063C8 }

procedure TFGVertexIndexList.SetVertexIndices(const val : TIntegerList);
begin
   VertexIndices.Assign(val);
end;

{ @routine $506408 TFGVertexIndexList_BuildList }
procedure TFGVertexIndexList.BuildList(var RCI: TRenderContextInfo);
begin
  if VertexIndices.Count = 0 then Exit;
  Owner.OwnerMesh.DeclareArraysToOpenGL(RCI, False);
  AttachOrDetachLightmap(RCI);
  glDrawElements(FaceGroupPrimitiveModes[Ord(Mode)], VertexIndices.Count, $1405, VertexIndices.Data);
end;
{ @end $506408 }

{ @routine $506454 TFGVertexIndexList_AddToList }
procedure TFGVertexIndexList.AddToList(Source, Destination: TAffineVectorList; Indices: TIntegerList);
var
   i, n : Integer;
begin
   if not Assigned(destination) then Exit;
   if indices.Count<3 then Exit;
   case Mode of
      fgmmTriangles, fgmmFlatTriangles : begin
         n:=(indices.Count div 3)*3;
         if source.Count>0 then begin
            destination.AdjustCapacityToAtLeast(destination.Count+n);
            for i:=0 to n-1 do
               destination.Add(source[indices.Data^[i]]);
         end else destination.AddNulls(destination.Count+n);
      end;
      fgmmTriangleStrip : begin
         if source.Count>0 then
            ConvertStripToList(source, indices, destination)
         else destination.AddNulls(destination.Count+(indices.Count-2)*3);
      end;
      fgmmTriangleFan : begin
         n:=(indices.Count-2)*3;
         if source.Count>0 then begin
            destination.AdjustCapacityToAtLeast(destination.Count+n);
            for i:=2 to VertexIndices.Count-1 do begin
               destination.Add(source[indices.Data^[0]],
                               source[indices.Data^[i-1]],
                               source[indices.Data^[i]]);
            end;
         end else destination.AddNulls(destination.Count+n);
      end;
      fgmmQuads : begin
         n:=indices.Count div 4;
         if source.Count>0 then begin
            destination.AdjustCapacityToAtLeast(destination.Count+n*6);
            i:=0;
            while n>0 do begin
               destination.Add(source[indices.Data^[i]],
                               source[indices.Data^[i+1]],
                               source[indices.Data^[i+2]]);
               destination.Add(source[indices.Data^[i]],
                               source[indices.Data^[i+2]],
                               source[indices.Data^[i+3]]);
               Inc(i, 4);
               Dec(n);
            end;
         end else destination.AddNulls(destination.Count+n*6);
      end;

   end;
end;
{ @end $506454 }

{ @routine $5066E8 TFGVertexIndexList_AddToTriangles }
procedure TFGVertexIndexList.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
var
   mo : TMeshObject;
begin
   mo:=Owner.OwnerMesh;
   AddToList(mo.Vertices,  aList,      VertexIndices);
   AddToList(mo.TexCoords, aTexCoords, VertexIndices);
   AddToList(mo.Normals,   aNormals,   VertexIndices);
end;
{ @end $5066E8 }

{ @routine $506734 TFGVertexIndexList_TriangleCount }
function TFGVertexIndexList.TriangleCount: Integer;
begin
   case Mode of
      fgmmTriangles, fgmmFlatTriangles :
         Result:=VertexIndices.Count div 3;
      fgmmTriangleFan, fgmmTriangleStrip : begin
         Result:=VertexIndices.Count-2;
         if Result<0 then Result:=0;
      end;
      fgmmQuads:
        result:=VertexIndices.Count div 2;
   else
      Result:=0;

   end;
end;
{ @end $506734 }

{ @routine $50678C TFGVertexIndexList_Reverse }
procedure TFGVertexIndexList.Reverse;
begin
  VertexIndices.Reverse;
end;
{ @end $50678C }

{ @routine $506798 TFGVertexIndexList_AddVertex }
procedure TFGVertexIndexList.Add(Index: Integer); // @identity AddVertex
begin
  VertexIndices.Add(Index);
end;
{ @end $506798 }

procedure TFGVertexIndexList.GetExtents(var min, max : TAffineVector);
var
   i, k : Integer;
   f : Single;
   ref : PAffineVector;
const
   cBigValue : Single = 1e50;
   cSmallValue : Single = -1e50;
begin
   SetVector(min, cBigValue, cBigValue, cBigValue);
   SetVector(max, cSmallValue, cSmallValue, cSmallValue);
   for i:=0 to VertexIndices.Count-1 do begin
      ref:=PAffineVector(Owner.OwnerMesh.Vertices.GetItemAddress(VertexIndices[i]));
      for k:=0 to 2 do begin
         f:=ref^[k];
         if f<min[k] then min[k]:=f;
         if f>max[k] then max[k]:=f;
      end;
   end;
end;

procedure TFGVertexIndexList.ConvertToList;
var
   i : Integer;
   bufList : TIntegerList;
begin
   if VertexIndices.Count>=3 then begin
      case Mode of
         fgmmTriangleStrip : begin
            bufList:=TIntegerList.Create;
            try
               ConvertStripToList(VertexIndices, bufList);
               SetVertexIndices(bufList);
            finally
               bufList.Free;
            end;
            Mode:=fgmmTriangles;
         end;
         fgmmTriangleFan : begin
            bufList:=TIntegerList.Create;
            try
               for i:=0 to VertexIndices.Count-3 do
                  bufList.Add(VertexIndices[0], VertexIndices[i], VertexIndices[i+1]);
               SetVertexIndices(bufList);
            finally
               bufList.Free;
            end;
            Mode:=fgmmTriangles;
         end;
      end;
   end;
end;

{ @routine $5067A4 TFGVertexIndexList_ConvertToDrawArrays }
procedure TFGVertexIndexList.ConvertToDrawArrays;
var
  Mesh: TMeshObject;
  I, J, K: Integer;
  Indices: PListIntegers;
  VertexData, NormalData, TexCoordData: PAffineVectorArray;
  ColorData: PVectorArray;
  BinormalData, TangentData: PAffineVectorArray;
  GotNormals, GotTexCoords, GotColors, GotBinormals, GotTangents: Boolean;
  NewVertices, NewNormals, NewTexCoords, NewBinormals, NewTangents: TAffineVectorList;
  NewColors: TVectorList;
begin
  Mesh := Owner.OwnerMesh;
  Indices := VertexIndices.Data;
  VertexData := Mesh.Vertices.Data;
  NormalData := Mesh.Normals.Data;
  TexCoordData := Mesh.TexCoords.Data;
  ColorData := Mesh.Colors.Data;
  if Mesh.FHasTangentSpace then
  begin
    if (Mesh.BinormalsTexCoordIndex > -1) and (Mesh.BinormalsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      BinormalData := Mesh.Binormals.Data;
      GotBinormals := Mesh.Vertices.Count = Mesh.Binormals.Count;
    end
    else
    begin
      BinormalData := nil;
      GotBinormals := False;
    end;
    if (Mesh.TangentsTexCoordIndex > -1) and (Mesh.TangentsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      TangentData := Mesh.Tangents.Data;
      GotTangents := Mesh.Vertices.Count = Mesh.Tangents.Count;
    end
    else
    begin
      TangentData := nil;
      GotTangents := False;
    end;
  end
  else
  begin
    BinormalData := nil;
    GotBinormals := False;
    TangentData := nil;
    GotTangents := False;
  end;
  GotNormals := Mesh.Vertices.Count = Mesh.Normals.Count;
  GotTexCoords := Mesh.Vertices.Count = Mesh.TexCoords.Count;
  GotColors := Mesh.Vertices.Count = Mesh.Colors.Count;
  NewVertices := TAffineVectorList.Create;
  NewNormals := TAffineVectorList.Create;
  NewTexCoords := TAffineVectorList.Create;
  NewColors := TVectorList.Create;
  NewBinormals := TAffineVectorList.Create;
  NewTangents := TAffineVectorList.Create;
  NewVertices.SetCount(VertexIndices.Count);
  if GotNormals then NewNormals.SetCount(VertexIndices.Count);
  if GotTexCoords then NewTexCoords.SetCount(VertexIndices.Count);
  if GotColors then NewColors.SetCount(VertexIndices.Count);
  if GotBinormals then NewBinormals.SetCount(VertexIndices.Count);
  if GotTangents then NewTangents.SetCount(VertexIndices.Count);
  if Mesh is TMorphableMeshObject then
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      K := Indices^[I];
      if Mesh.Vertices.Count > 0 then NewVertices.Data^[I] := VertexData^[K];
      if GotNormals and (Mesh.Normals.Count > 0) then NewNormals.Data^[I] := NormalData^[K];
      if GotTexCoords then NewTexCoords.Data^[I] := TexCoordData^[K];
      if GotColors then NewColors.Data^[I] := ColorData^[K];
      if GotBinormals then NewBinormals.Data^[I] := BinormalData^[K];
      if GotTangents then NewTangents.Data^[I] := TangentData^[K];
    end;
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.TexCoords.Assign(NewTexCoords);
    Mesh.Colors.Assign(NewColors);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
    for J := 0 to TMorphableMeshObject(Mesh).MorphTargets.Count - 1 do
    begin
      VertexData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Data;
      NormalData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Data;
      for I := 0 to VertexIndices.Count - 1 do
      begin
        K := Indices^[I];
        NewVertices.Data^[I] := VertexData^[K];
        NewNormals.Data^[I] := NormalData^[K];
      end;
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Assign(NewVertices);
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Assign(NewNormals);
    end;
    for I := 0 to VertexIndices.Count - 1 do Indices^[I] := I;
  end
  else
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      K := Indices^[I];
      NewVertices.Data^[I] := VertexData^[K];
      if GotNormals then NewNormals.Data^[I] := NormalData^[K];
      if GotTexCoords then NewTexCoords.Data^[I] := TexCoordData^[K];
      if GotColors then NewColors.Data^[I] := ColorData^[K];
      if GotBinormals then NewBinormals.Data^[I] := BinormalData^[K];
      if GotTangents then NewTangents.Data^[I] := TangentData^[K];
      Indices^[I] := I;
    end;
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.TexCoords.Assign(NewTexCoords);
    Mesh.Colors.Assign(NewColors);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
  end;
  NewVertices.Free;
  NewNormals.Free;
  NewTexCoords.Free;
  NewColors.Free;
  NewBinormals.Free;
  NewTangents.Free;
end;
{ @end $5067A4 }

function TFGVertexIndexList.GetNormal: TAffineVector;
begin
  if VertexIndices.Count < 3 then Result := NullVector
  else with Owner.OwnerMesh.Vertices do
    CalcPlaneNormal(Items[VertexIndices[0]], Items[VertexIndices[1]], Items[VertexIndices[2]], Result);
end;

{ @routine $506E60 TFGVertexIndexList_GetTriangleData }
procedure TFGVertexIndexList.GetTriangleData(Triangle: Integer; Data: PAffineVectorArray; Indices: TIntegerList; var A, B, C: TAffineVector);
begin
  if Indices = nil then
  case Mode of
    fgmmTriangles, fgmmFlatTriangles:
      begin
        A := Data^[Triangle * 3];
        B := Data^[Triangle * 3 + 1];
        C := Data^[Triangle * 3 + 2];
      end;
    fgmmTriangleStrip:
      begin
        A := Data^[Triangle];
        B := Data^[Triangle + 1];
        C := Data^[Triangle + 2];
      end;
    fgmmTriangleFan:
      begin
        A := Data^[0];
        B := Data^[Triangle + 1];
        C := Data^[Triangle + 2];
      end;
    fgmmQuads:
      if Triangle mod 2 = 0 then
      begin
        A := Data^[(Triangle div 2) * 4];
        B := Data^[(Triangle div 2) * 4 + 1];
        C := Data^[(Triangle div 2) * 4 + 2];
      end
      else
      begin
        A := Data^[(Triangle div 2) * 4];
        B := Data^[(Triangle div 2) * 4 + 2];
        C := Data^[(Triangle div 2) * 4 + 3];
      end;
  end
  else
  case Mode of
    fgmmTriangles, fgmmFlatTriangles:
      begin
        A := Data^[Indices[Triangle * 3]];
        B := Data^[Indices[Triangle * 3 + 1]];
        C := Data^[Indices[Triangle * 3 + 2]];
      end;
    fgmmTriangleStrip:
      begin
        A := Data^[Indices[Triangle]];
        B := Data^[Indices[Triangle + 1]];
        C := Data^[Indices[Triangle + 2]];
      end;
    fgmmTriangleFan:
      begin
        A := Data^[Indices[0]];
        B := Data^[Indices[Triangle + 1]];
        C := Data^[Indices[Triangle + 2]];
      end;
    fgmmQuads:
      if Triangle mod 2 = 0 then
      begin
        A := Data^[Indices[(Triangle div 2) * 4]];
        B := Data^[Indices[(Triangle div 2) * 4 + 1]];
        C := Data^[Indices[(Triangle div 2) * 4 + 2]];
      end
      else
      begin
        A := Data^[Indices[(Triangle div 2) * 4]];
        B := Data^[Indices[(Triangle div 2) * 4 + 2]];
        C := Data^[Indices[(Triangle div 2) * 4 + 3]];
      end;
  end;
end;
{ @end $506E60 }

{ @routine $507300 TFGVertexIndexList_SetTriangleData }
procedure TFGVertexIndexList.SetTriangleData(Triangle: Integer; Data: PAffineVectorArray; Indices: TIntegerList; const A, B, C: TAffineVector);
begin
  if Indices = nil then
  case Mode of
    fgmmTriangles, fgmmFlatTriangles:
      begin
        Data^[Triangle * 3] := A;
        Data^[Triangle * 3 + 1] := B;
        Data^[Triangle * 3 + 2] := C;
      end;
    fgmmTriangleStrip:
      begin
        Data^[Triangle] := A;
        Data^[Triangle + 1] := B;
        Data^[Triangle + 2] := C;
      end;
    fgmmTriangleFan:
      begin
        Data^[0] := A;
        Data^[Triangle + 1] := B;
        Data^[Triangle + 2] := C;
      end;
    fgmmQuads:
      if Triangle mod 2 = 0 then
      begin
        Data^[(Triangle div 2) * 4] := A;
        Data^[(Triangle div 2) * 4 + 1] := B;
        Data^[(Triangle div 2) * 4 + 2] := C;
      end
      else
      begin
        Data^[(Triangle div 2) * 4] := A;
        Data^[(Triangle div 2) * 4 + 2] := B;
        Data^[(Triangle div 2) * 4 + 3] := C;
      end;
  end
  else
  case Mode of
    fgmmTriangles, fgmmFlatTriangles:
      begin
        Data^[Indices[Triangle * 3]] := A;
        Data^[Indices[Triangle * 3 + 1]] := B;
        Data^[Indices[Triangle * 3 + 2]] := C;
      end;
    fgmmTriangleStrip:
      begin
        Data^[Indices[Triangle]] := A;
        Data^[Indices[Triangle + 1]] := B;
        Data^[Indices[Triangle + 2]] := C;
      end;
    fgmmTriangleFan:
      begin
        Data^[Indices[0]] := A;
        Data^[Indices[Triangle + 1]] := B;
        Data^[Indices[Triangle + 2]] := C;
      end;
    fgmmQuads:
      if Triangle mod 2 = 0 then
      begin
        Data^[Indices[(Triangle div 2) * 4]] := A;
        Data^[Indices[(Triangle div 2) * 4 + 1]] := B;
        Data^[Indices[(Triangle div 2) * 4 + 2]] := C;
      end
      else
      begin
        Data^[Indices[(Triangle div 2) * 4]] := A;
        Data^[Indices[(Triangle div 2) * 4 + 2]] := B;
        Data^[Indices[(Triangle div 2) * 4 + 3]] := C;
      end;
  end;
end;
{ @end $507300 }

{ @routine $5077A0 TFGVertexIndexList_GetTriangleVertexData }
procedure TFGVertexIndexList.GetTriangleVertexData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  GetTriangleData(Triangle, Owner.OwnerMesh.Vertices.Data, VertexIndices, A, B, C);
end;
{ @end $5077A0 }

{ @routine $5077C8 TFGVertexIndexList_GetTriangleTexCoordData }
procedure TFGVertexIndexList.GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  GetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, VertexIndices, A, B, C);
end;
{ @end $5077C8 }

{ @routine $5077F0 TFGVertexIndexList_GetTriangleNormalData }
procedure TFGVertexIndexList.GetTriangleNormalData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  GetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, VertexIndices, A, B, C);
end;
{ @end $5077F0 }

{ @routine $507818 TFGVertexIndexList_SetTriangleVertexData }
procedure TFGVertexIndexList.SetTriangleVertexData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  SetTriangleData(Triangle, Owner.OwnerMesh.Vertices.Data, VertexIndices, A, B, C);
end;
{ @end $507818 }

{ @routine $507840 TFGVertexIndexList_SetTriangleTexCoordData }
procedure TFGVertexIndexList.SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  SetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, VertexIndices, A, B, C);
end;
{ @end $507840 }

{ @routine $507868 TFGVertexIndexList_SetTriangleNormalData }
procedure TFGVertexIndexList.SetTriangleNormalData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  SetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, VertexIndices, A, B, C);
end;
{ @end $507868 }

{ @routine $507890 TFGVertexNormalTexIndexList_Create }
constructor TFGVertexNormalTexIndexList.Create;
begin
   inherited;
   NormalIndices:=TIntegerList.Create;
   TexCoordIndices:=TIntegerList.Create;
end;
{ @end $507890 }

{ @routine $5078E4 TFGVertexNormalTexIndexList_Destroy }
destructor TFGVertexNormalTexIndexList.Destroy;
begin
   TexCoordIndices.Free;
   NormalIndices.Free;
   inherited;
end;
{ @end $5078E4 }

{ @routine $50791C TFGVertexNormalTexIndexList_WriteToFiler }
procedure TFGVertexNormalTexIndexList.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);
      NormalIndices.WriteToFiler(writer);
      TexCoordIndices.WriteToFiler(writer);
   end;
end;
{ @end $50791C }

{ @routine $50794C TFGVertexNormalTexIndexList_ReadFromFiler }
procedure TFGVertexNormalTexIndexList.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      NormalIndices.ReadFromFiler(reader);
      TexCoordIndices.ReadFromFiler(reader);
   end else RaiseFilerException(archiveVersion);
end;
{ @end $50794C }

procedure TFGVertexNormalTexIndexList.SetNormalIndices(const val : TIntegerList);
begin
   NormalIndices.Assign(val);
end;

procedure TFGVertexNormalTexIndexList.SetTexCoordIndices(const val : TIntegerList);
begin
   TexCoordIndices.Assign(val);
end;

{ @routine $50798C TFGVertexNormalTexIndexList_BuildList }
procedure TFGVertexNormalTexIndexList.BuildList(var RCI: TRenderContextInfo);
var
  I: Integer;
  VertexData, NormalData, TexCoordData, BinormalData, TangentData: PAffineVectorArray;
  NormalMap, TexCoordMap, VertexMap: PListIntegers;
  BinormalUnit, TangentUnit: Cardinal;
  Mesh: TMeshObject;
begin
  Mesh := Owner.OwnerMesh;
  VertexData := Mesh.Vertices.Data;
  NormalData := Mesh.Normals.Data;
  TexCoordData := Mesh.TexCoords.Data;
  if Mesh.FHasTangentSpace then begin
    BinormalData := Mesh.Binormals.Data;
    TangentData := Mesh.Tangents.Data;
    BinormalUnit := $84C0 + Mesh.BinormalsTexCoordIndex;
    TangentUnit := $84C0 + Mesh.TangentsTexCoordIndex;
  end else begin
    BinormalData := nil;
    TangentData := nil;
  end;
  case Mode of
    fgmmTriangles, fgmmFlatTriangles: glBegin(4);
    fgmmTriangleStrip: glBegin(5);
    fgmmTriangleFan: glBegin(6);
  end;
  VertexMap := VertexIndices.Data;
  if NormalIndices.Count > 0 then
    NormalMap := NormalIndices.Data
  else
    NormalMap := VertexMap;
  if TexCoordIndices.Count > 0 then
    TexCoordMap := TexCoordIndices.Data
  else
    TexCoordMap := VertexMap;
  if Assigned(TexCoordData) then begin
    if Assigned(BinormalData) then
      for I := 0 to VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB(BinormalUnit, @BinormalData^[VertexMap^[I]]);
        glMultiTexCoord3fvARB(TangentUnit, @TangentData^[VertexMap^[I]]);
      end
    else
      for I := 0 to VertexIndices.Count - 1 do begin
        glNormal3fv(@NormalData^[NormalMap^[I]]);
        xglTexCoord2fv(@TexCoordData^[TexCoordMap^[I]]);
        glVertex3fv(@VertexData^[VertexMap^[I]]);
      end;
  end else
    for I := 0 to VertexIndices.Count - 1 do begin
      glNormal3fv(@NormalData^[NormalMap^[I]]);
      glVertex3fv(@VertexData^[VertexMap^[I]]);
    end;
  glEnd;
end;
{ @end $50798C }

{ @routine $507B94 TFGVertexNormalTexIndexList_AddToTriangles }
procedure TFGVertexNormalTexIndexList.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
begin
   AddToList(Owner.OwnerMesh.Vertices,  aList,      VertexIndices);
   AddToList(Owner.OwnerMesh.TexCoords, aTexCoords, TexCoordIndices);
   AddToList(Owner.OwnerMesh.Normals,   aNormals,   NormalIndices);
end;
{ @end $507B94 }

{ @routine $507BE8 TFGVertexNormalTexIndexList_Add }
procedure TFGVertexNormalTexIndexList.Add(VertexIndex, NormalIndex, TexCoordIndex: Integer);
begin
  inherited Add(VertexIndex);
  NormalIndices.Add(NormalIndex);
  TexCoordIndices.Add(TexCoordIndex);
end;
{ @end $507BE8 }

{ @routine $507C14 TFGVertexNormalTexIndexList_ConvertToDrawArrays }
procedure TFGVertexNormalTexIndexList.ConvertToDrawArrays;
var
  Mesh: TMeshObject;
  I, J, K: Integer;
  VertexData, NormalData, TexCoordData: PAffineVectorArray;
  BinormalData, TangentData: PAffineVectorArray;
  GotNormals, GotTexCoords, GotBinormals, GotTangents: Boolean;
  NewVertices, NewNormals, NewTexCoords, NewBinormals, NewTangents: TAffineVectorList;
  NormalMap, TexCoordMap, Indices: PListIntegers;
begin
  Mesh := Owner.OwnerMesh;
  Indices := VertexIndices.Data;
  if NormalIndices.Count > 0 then NormalMap := NormalIndices.Data else NormalMap := Indices;
  if TexCoordIndices.Count > 0 then TexCoordMap := TexCoordIndices.Data else TexCoordMap := Indices;
  if Mesh.FHasTangentSpace then
  begin
    if (Mesh.BinormalsTexCoordIndex > -1) and (Mesh.BinormalsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      BinormalData := Mesh.Binormals.Data;
      GotBinormals := Mesh.Vertices.Count = Mesh.Binormals.Count;
    end
    else
    begin
      BinormalData := nil;
      GotBinormals := False;
    end;
    if (Mesh.TangentsTexCoordIndex > -1) and (Mesh.TangentsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      TangentData := Mesh.Tangents.Data;
      GotTangents := Mesh.Vertices.Count = Mesh.Tangents.Count;
    end
    else
    begin
      TangentData := nil;
      GotTangents := False;
    end;
  end
  else
  begin
    BinormalData := nil;
    GotBinormals := False;
    TangentData := nil;
    GotTangents := False;
  end;
  VertexData := Mesh.Vertices.Data;
  NormalData := Mesh.Normals.Data;
  TexCoordData := Mesh.TexCoords.Data;
  GotNormals := NormalData <> nil;
  GotTexCoords := TexCoordData <> nil;
  NewVertices := TAffineVectorList.Create;
  NewNormals := TAffineVectorList.Create;
  NewTexCoords := TAffineVectorList.Create;
  NewBinormals := TAffineVectorList.Create;
  NewTangents := TAffineVectorList.Create;
  NewVertices.SetCount(VertexIndices.Count);
  if GotNormals then NewNormals.SetCount(VertexIndices.Count);
  if GotTexCoords then NewTexCoords.SetCount(VertexIndices.Count);
  if GotBinormals then NewBinormals.SetCount(VertexIndices.Count);
  if GotTangents then NewTangents.SetCount(VertexIndices.Count);
  if Mesh is TMorphableMeshObject then
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      if Mesh.Vertices.Count > 0 then
      begin
        K := Indices^[I];
        NewVertices.Data^[I] := VertexData^[K];
      end;
      if GotNormals and (Mesh.Normals.Count > 0) then
      begin
        K := NormalMap^[I];
        NewNormals.Data^[I] := NormalData^[K];
      end;
      if GotTexCoords then
      begin
        K := TexCoordMap^[I];
        NewTexCoords.Data^[I] := TexCoordData^[K];
      end;
      if GotBinormals then
      begin
        K := Indices^[I];
        NewBinormals.Data^[I] := BinormalData^[K];
      end;
      if GotTangents then
      begin
        K := Indices^[I];
        NewTangents.Data^[I] := TangentData^[K];
      end;
    end;
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.TexCoords.Assign(NewTexCoords);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
    for J := 0 to TMorphableMeshObject(Mesh).MorphTargets.Count - 1 do
    begin
      VertexData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Data;
      NormalData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Data;
      for I := 0 to VertexIndices.Count - 1 do
      begin
        K := Indices^[I];
        NewVertices.Data^[I] := VertexData^[K];
        K := NormalMap^[I];
        NewNormals.Data^[I] := NormalData^[K];
      end;
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Assign(NewVertices);
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Assign(NewNormals);
    end;
    for I := 0 to VertexIndices.Count - 1 do Indices^[I] := I;
    TexCoordIndices.SetCount(0);
    NormalIndices.SetCount(0);
  end
  else
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      K := Indices^[I];
      NewVertices.Data^[I] := VertexData^[K];
      if GotBinormals then NewBinormals.Data^[I] := BinormalData^[K];
      if GotTangents then NewTangents.Data^[I] := TangentData^[K];
      if GotNormals then
      begin
        K := NormalMap^[I];
        NewNormals.Data^[I] := NormalData^[K];
      end;
      if GotTexCoords then
      begin
        K := TexCoordMap^[I];
        NewTexCoords.Data^[I] := TexCoordData^[K];
      end;
      Indices^[I] := I;
    end;
    TexCoordIndices.SetCount(0);
    NormalIndices.SetCount(0);
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.TexCoords.Assign(NewTexCoords);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
  end;
  NewVertices.Free;
  NewNormals.Free;
  NewTexCoords.Free;
  NewBinormals.Free;
  NewTangents.Free;
end;
{ @end $507C14 }

{ @routine $508298 TFGVertexNormalTexIndexList_GetTriangleTexCoordData }
procedure TFGVertexNormalTexIndexList.GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  if TexCoordIndices.Count > 0 then
    GetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, TexCoordIndices, A, B, C)
  else
    GetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, VertexIndices, A, B, C);
end;
{ @end $508298 }

{ @routine $5082E8 TFGVertexNormalTexIndexList_GetTriangleNormalData }
procedure TFGVertexNormalTexIndexList.GetTriangleNormalData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  if NormalIndices.Count > 0 then
    GetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, NormalIndices, A, B, C)
  else
    GetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, VertexIndices, A, B, C);
end;
{ @end $5082E8 }

{ @routine $508338 TFGVertexNormalTexIndexList_SetTriangleTexCoordData }
procedure TFGVertexNormalTexIndexList.SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  if TexCoordIndices.Count > 0 then
    SetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, TexCoordIndices, A, B, C)
  else
    SetTriangleData(Triangle, Owner.OwnerMesh.TexCoords.Data, VertexIndices, A, B, C);
end;
{ @end $508338 }

{ @routine $508388 TFGVertexNormalTexIndexList_SetTriangleNormalData }
procedure TFGVertexNormalTexIndexList.SetTriangleNormalData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  if NormalIndices.Count > 0 then
    SetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, NormalIndices, A, B, C)
  else
    SetTriangleData(Triangle, Owner.OwnerMesh.Normals.Data, VertexIndices, A, B, C);
end;
{ @end $508388 }

{ @routine $5083D8 TFGIndexTexCoordList_Create }
constructor TFGIndexTexCoordList.Create;
begin
   inherited;
   TexCoords:=TAffineVectorList.Create;
end;
{ @end $5083D8 }

{ @routine $50841C TFGIndexTexCoordList_Destroy }
destructor TFGIndexTexCoordList.Destroy;
begin
   TexCoords.Free;
   inherited;
end;
{ @end $50841C }

{ @routine $50844C TFGIndexTexCoordList_WriteToFiler }
procedure TFGIndexTexCoordList.WriteToFiler(Writer: TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);  // Archive Version 0
      TexCoords.WriteToFiler(writer);
   end;
end;
{ @end $50844C }

{ @routine $508474 TFGIndexTexCoordList_ReadFromFiler }
procedure TFGIndexTexCoordList.ReadFromFiler(Reader: TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      TexCoords.ReadFromFiler(reader);
   end else RaiseFilerException(archiveVersion);
end;
{ @end $508474 }

procedure TFGIndexTexCoordList.SetTexCoords(const val : TAffineVectorList);
begin
   TexCoords.Assign(val);
end;

{ @routine $5084A8 TFGIndexTexCoordList_BuildList }
procedure TFGIndexTexCoordList.BuildList(var RCI: TRenderContextInfo);
var
  I, K: Integer;
  TexCoordData, VertexData, NormalData: PAffineVectorArray;
  Indices: PListIntegers;
  ColorData: PVectorArray;
  HasColors: Boolean;
  BinormalData, TangentData: PAffineVectorArray;
  BinormalUnit, TangentUnit: Cardinal;
  Mesh: TMeshObject;
begin
  TexCoordData := TexCoords.Data;
  Indices := @VertexIndices.Data^[0];
  Mesh := Owner.OwnerMesh;
  VertexData := Mesh.Vertices.Data;
  ColorData := @Mesh.Colors.Data^[0];
  HasColors := Mesh.Vertices.Count = Mesh.Colors.Count;
  if Mesh.Normals.Count = Mesh.Vertices.Count then
    NormalData := Mesh.Normals.Data
  else
    NormalData := nil;
  if Mesh.FHasTangentSpace then begin
    BinormalData := Mesh.Binormals.Data;
    TangentData := Mesh.Tangents.Data;
    BinormalUnit := $84C0 + Mesh.BinormalsTexCoordIndex;
    TangentUnit := $84C0 + Mesh.TangentsTexCoordIndex;
  end else begin
    BinormalData := nil;
    TangentData := nil;
  end;
  case Mode of
    fgmmTriangles, fgmmFlatTriangles: glBegin(4);
    fgmmTriangleStrip: glBegin(5);
    fgmmTriangleFan: glBegin(6);
  end;
  if HasColors then begin
    if Assigned(NormalData) then begin
      if Assigned(BinormalData) then
        for I := 0 to VertexIndices.Count - 1 do begin
          xglTexCoord2fv(@TexCoordData^[I]);
          K := Indices^[I];
          glColor4fv(@ColorData^[K]);
          glNormal3fv(@NormalData^[K]);
          glVertex3fv(@VertexData^[K]);
          glMultiTexCoord3fvARB(BinormalUnit, @BinormalData^[K]);
          glMultiTexCoord3fvARB(TangentUnit, @TangentData^[K]);
        end
      else
        for I := 0 to VertexIndices.Count - 1 do begin
          xglTexCoord2fv(@TexCoordData^[I]);
          K := Indices^[I];
          glColor4fv(@ColorData^[K]);
          glNormal3fv(@NormalData^[K]);
          glVertex3fv(@VertexData^[K]);
        end;
    end else
      for I := 0 to VertexIndices.Count - 1 do begin
        xglTexCoord2fv(@TexCoordData^[I]);
        glColor4fv(@ColorData^[Indices^[I]]);
        glVertex3fv(@VertexData^[Indices^[I]]);
      end;
  end else if Assigned(NormalData) then begin
    if Assigned(BinormalData) then
      for I := 0 to VertexIndices.Count - 1 do begin
        xglTexCoord2fv(@TexCoordData^[I]);
        K := Indices^[I];
        glNormal3fv(@NormalData^[K]);
        glVertex3fv(@VertexData^[K]);
        glMultiTexCoord3fvARB(BinormalUnit, @BinormalData^[K]);
        glMultiTexCoord3fvARB(TangentUnit, @TangentData^[K]);
      end
    else
      for I := 0 to VertexIndices.Count - 1 do begin
        xglTexCoord2fv(@TexCoordData^[I]);
        K := Indices^[I];
        glNormal3fv(@NormalData^[K]);
        glVertex3fv(@VertexData^[K]);
      end;
  end else
    for I := 0 to VertexIndices.Count - 1 do begin
      xglTexCoord2fv(@TexCoordData^[I]);
      glVertex3fv(@VertexData^[Indices^[I]]);
    end;
  glEnd;
end;
{ @end $5084A8 }

{ @routine $508818 TFGIndexTexCoordList_AddToTriangles }
procedure TFGIndexTexCoordList.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
var
   i, n : Integer;
   texCoordList : TAffineVectorList;
begin
   AddToList(Owner.OwnerMesh.Vertices,  aList,      VertexIndices);
   AddToList(Owner.OwnerMesh.Normals,   aNormals,   VertexIndices);
   texCoordList:=Self.TexCoords;
   case Mode of
      fgmmTriangles, fgmmFlatTriangles : begin
         if Assigned(aTexCoords) then begin
            n:=(VertexIndices.Count div 3)*3;
            aTexCoords.AdjustCapacityToAtLeast(aTexCoords.Count+n);
            for i:=0 to n-1 do
               aTexCoords.Add(texCoordList[i]);
         end;
      end;
      fgmmTriangleStrip : begin
         if Assigned(aTexCoords) then
            ConvertStripToList(aTexCoords, texCoordList);
      end;
      fgmmTriangleFan : begin
         if Assigned(aTexCoords) then begin
            aTexCoords.AdjustCapacityToAtLeast(aTexCoords.Count+(VertexIndices.Count-2)*3);
            for i:=2 to VertexIndices.Count-1 do begin
               aTexCoords.Add(texCoordList[0],
                              texCoordList[i-1],
                              texCoordList[i]);
            end;
         end;
      end;
   end;
end;
{ @end $508818 }

procedure TFGIndexTexCoordList.Add(Index: Integer; const TexCoord: TAffineVector);
begin
  TexCoords.Add(TexCoord);
  inherited Add(Index);
end;

{ @routine $508954 TFGIndexTexCoordList_Add }
procedure TFGIndexTexCoordList.Add(Index: Integer; S, T: Single);
begin
  TexCoords.Add(S, T, 0);
  Add(Index);
end;
{ @end $508954 }

{ @routine $50897C TFGIndexTexCoordList_ConvertToDrawArrays }
procedure TFGIndexTexCoordList.ConvertToDrawArrays;
var
  Mesh: TMeshObject;
  I, J, K: Integer;
  Indices: PListIntegers;
  VertexData, NormalData: PAffineVectorArray;
  ColorData: PVectorArray;
  BinormalData, TangentData: PAffineVectorArray;
  GotNormals, GotColors, GotBinormals, GotTangents: Boolean;
  NewVertices, NewNormals, NewBinormals, NewTangents: TAffineVectorList;
  NewColors: TVectorList;
begin
  Mesh := Owner.OwnerMesh;
  Indices := VertexIndices.Data;
  VertexData := Mesh.Vertices.Data;
  NormalData := Mesh.Normals.Data;
  ColorData := Mesh.Colors.Data;
  if Mesh.FHasTangentSpace then
  begin
    if (Mesh.BinormalsTexCoordIndex > -1) and (Mesh.BinormalsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      BinormalData := Mesh.Binormals.Data;
      GotBinormals := Mesh.Vertices.Count = Mesh.Binormals.Count;
    end
    else
    begin
      BinormalData := nil;
      GotBinormals := False;
    end;
    if (Mesh.TangentsTexCoordIndex > -1) and (Mesh.TangentsTexCoordIndex < Mesh.TexCoords.Count) then
    begin
      TangentData := Mesh.Tangents.Data;
      GotTangents := Mesh.Vertices.Count = Mesh.Tangents.Count;
    end
    else
    begin
      TangentData := nil;
      GotTangents := False;
    end;
  end
  else
  begin
    BinormalData := nil;
    GotBinormals := False;
    TangentData := nil;
    GotTangents := False;
  end;
  GotNormals := Mesh.Vertices.Count = Mesh.Normals.Count;
  GotColors := Mesh.Vertices.Count = Mesh.Colors.Count;
  NewVertices := TAffineVectorList.Create;
  NewNormals := TAffineVectorList.Create;
  NewColors := TVectorList.Create;
  NewBinormals := TAffineVectorList.Create;
  NewTangents := TAffineVectorList.Create;
  NewVertices.SetCount(VertexIndices.Count);
  if GotNormals then NewNormals.SetCount(VertexIndices.Count);
  if GotColors then NewColors.SetCount(VertexIndices.Count);
  if GotBinormals then NewBinormals.SetCount(VertexIndices.Count);
  if GotTangents then NewTangents.SetCount(VertexIndices.Count);
  if Mesh is TMorphableMeshObject then
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      K := Indices^[I];
      if Mesh.Vertices.Count > 0 then NewVertices.Data^[I] := VertexData^[K];
      if GotNormals and (Mesh.Normals.Count > 0) then NewNormals.Data^[I] := NormalData^[K];
      if GotColors then NewColors.Data^[I] := ColorData^[K];
      if GotBinormals then NewBinormals.Data^[I] := BinormalData^[K];
      if GotTangents then NewTangents.Data^[I] := TangentData^[K];
    end;
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.Colors.Assign(NewColors);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
    for J := 0 to TMorphableMeshObject(Mesh).MorphTargets.Count - 1 do
    begin
      VertexData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Data;
      NormalData := TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Data;
      for I := 0 to VertexIndices.Count - 1 do
      begin
        K := Indices^[I];
        NewVertices.Data^[I] := VertexData^[K];
        NewNormals.Data^[I] := NormalData^[K];
      end;
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Vertices.Assign(NewVertices);
      TMorphableMeshObject(Mesh).MorphTargets.GetMeshMorphTarget(J).Normals.Assign(NewNormals);
    end;
    for I := 0 to VertexIndices.Count - 1 do Indices^[I] := I;
  end
  else
  begin
    for I := 0 to VertexIndices.Count - 1 do
    begin
      K := Indices^[I];
      NewVertices.Data^[I] := VertexData^[K];
      if GotNormals then NewNormals.Data^[I] := NormalData^[K];
      if GotColors then NewColors.Data^[I] := ColorData^[K];
      if GotBinormals then NewBinormals.Data^[I] := BinormalData^[K];
      if GotTangents then NewTangents.Data^[I] := TangentData^[K];
      Indices^[I] := I;
    end;
    Mesh.Vertices.Assign(NewVertices);
    Mesh.Normals.Assign(NewNormals);
    Mesh.Colors.Assign(NewColors);
    if GotBinormals then Mesh.Binormals.Assign(NewBinormals);
    if GotTangents then Mesh.Tangents.Assign(NewTangents);
  end;
  NewVertices.Free;
  NewNormals.Free;
  NewColors.Free;
  NewBinormals.Free;
  NewTangents.Free;
end;
{ @end $50897C }

{ @routine $508F6C TFGIndexTexCoordList_GetTriangleTexCoordData }
procedure TFGIndexTexCoordList.GetTriangleTexCoordData(Triangle: Integer; var A, B, C: TAffineVector);
begin
  GetTriangleData(Triangle, TexCoords.Data, nil, A, B, C);
end;
{ @end $508F6C }

{ @routine $508F8C TFGIndexTexCoordList_SetTriangleTexCoordData }
procedure TFGIndexTexCoordList.SetTriangleTexCoordData(Triangle: Integer; const A, B, C: TAffineVector);
begin
  SetTriangleData(Triangle, TexCoords.Data, nil, A, B, C);
end;
{ @end $508F8C }

{ @routine $508FAC TFaceGroups_CreateOwned }
constructor TFaceGroups.CreateOwned(AOwner : TMeshObject);
begin
   OwnerMesh:=AOwner;
   Create;
end;
{ @end $508FAC }

{ @routine $508FE4 TFaceGroups_Destroy }
destructor TFaceGroups.Destroy;
begin
   Clear;
   inherited;
end;
{ @end $508FE4 }

{ @routine $509010 TFaceGroups_ReadFromFiler }
procedure TFaceGroups.ReadFromFiler(reader : TVirtualReader);
var
   i : Integer;
begin
   inherited;
   for i:=0 to Count-1 do Items[i].Owner:=Self;
end;
{ @end $509010 }

{ @routine $50903C TFaceGroups_Clear }
procedure TFaceGroups.Clear;
var
   i : Integer;
   fg : TFaceGroup;
begin
   for i:=0 to Count-1 do begin
      fg:=GetFaceGroup(i);
      if Assigned(fg) then begin
         fg.Owner:=nil;
         fg.Free;
      end;
   end;
   inherited Clear;
end;
{ @end $50903C }

{ @routine $509074 TFaceGroups_GetFaceGroup }
function TFaceGroups.GetFaceGroup(Index: Integer): TFaceGroup;
begin
   Result:=TFaceGroup(List^[Index]);
end;
{ @end $509074 }

{ @routine $50907C TFaceGroups_PrepareMaterialLibraryCache }
procedure TFaceGroups.PrepareMaterialLibraryCache(matLib : TOSWMaterialLibrary);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      TFaceGroup(List^[i]).PrepareMaterialLibraryCache(matLib);
end;
{ @end $50907C }

{ @routine $5090A8 TFaceGroups_DropMaterialLibraryCache }
procedure TFaceGroups.DropMaterialLibraryCache;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      TFaceGroup(List^[i]).DropMaterialLibraryCache;
end;
{ @end $5090A8 }

{ @routine $5090CC TFaceGroups_AddToTriangles }
procedure TFaceGroups.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      Items[i].AddToTriangles(aList, aTexCoords, aNormals);
end;
{ @end $5090CC }

function TFaceGroups.MaterialLibrary : TOSWMaterialLibrary;
var
   mol : TMeshObjectList;
   bm : TOSWBaseMesh;
begin
   if Assigned(OwnerMesh) then begin
      mol:=OwnerMesh.Owner;
      if Assigned(mol) then begin
         bm:=mol.Owner;
         if Assigned(bm) then begin
            Result:=bm.MaterialLibrary;
            Exit;
         end;
      end;
   end;
   Result:=nil;
end;

{ @routine $509130 CompareMaterials }
function CompareMaterials(item1, item2 : TObject) : Integer;

   // @nested $509114 MaterialIsOpaque
   function MaterialIsOpaque(fg : TFaceGroup) : Boolean; // @addr $509114
   var
      libMat : TOSWLibMaterial;
   begin
      libMat:=fg.MaterialCache;
      Result:=(not Assigned(libMat)) or (not libMat.Material.Blended);
   end;

var
   fg1, fg2 : TFaceGroup;
   opaque1, opaque2 : Boolean;
begin
   fg1:=TFaceGroup(item1);
   opaque1:=MaterialIsOpaque(fg1);
   fg2:=TFaceGroup(item2);
   opaque2:=MaterialIsOpaque(fg2);
   if opaque1=opaque2 then begin
      Result:=CompareStr(fg1.MaterialName, fg2.MaterialName);
      if Result=0 then
         result:=fg1.LightMapIndex-fg2.LightMapIndex;
   end else if opaque1 then
      Result:=-1
   else Result:=1;
end;
{ @end $509130 }

{ @routine $509174 TFaceGroups_SortByMaterial }
procedure TFaceGroups.SortByMaterial;
begin
   PrepareMaterialLibraryCache(OwnerMesh.Owner.Owner.MaterialLibrary);
   Sort(@CompareMaterials);
end;
{ @end $509174 }

{ @routine $50919C TFaceGroups_ConvertToDrawArrays }
procedure TFaceGroups.ConvertToDrawArrays;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TFaceGroup(List^[I]).ConvertToDrawArrays;
end;
{ @end $50919C }

{ @routine $5091C0 TVectorFile_Create }
constructor TVectorFile.Create(AOwner: TPersistent);
begin
  inherited;
  ScaleFrames := 1;
end;
{ @end $5091C0 }

{ @routine $5091FC TVectorFile_Owner }
function TVectorFile.Owner: TOSWBaseMesh;
begin
  Result := TOSWBaseMesh(GetOwner);
end;
{ @end $5091FC }

{ @routine $509210 TVectorFile_SetNormalsOrientation }
procedure TVectorFile.SetNormalsOrientation(Value: TMeshNormalsOrientation);
begin
  FNormalsOrientation := Value;
end;
{ @end $509210 }

class function TOSWMVectorFile.Capabilities : TDataFileCapabilities;
begin
   Result:=[dfcRead, dfcWrite];
end;

procedure TOSWMVectorFile.LoadFromStream(Stream: TStream);
begin
   Owner.GetMeshObjects.LoadFromStream(Stream, nil);
end;

procedure TOSWMVectorFile.SaveToStream(Stream: TStream);
begin
   Owner.GetMeshObjects.SaveToStream(Stream, nil);
end;

{ @routine $509214 TOSWBaseMesh_Create }
constructor TOSWBaseMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDoesTemperWithColorsOrFaceWinding];
  if not Assigned(MeshObjects) then
    MeshObjects := TMeshObjectList.CreateOwned(Self);
  if not Assigned(Skeleton) then
    Skeleton := TSkeleton.CreateOwned(Self);
  FUseMeshMaterials := True;
  FAutoCentering := [];
  FDimensionsCache[0] := -1;
  FAutoScaling := TOSWCoordinates.CreateInitialized(Self, TVector(XYZWHmgVector), csPoint);
end;
{ @end $509214 }

{ @routine $5092D0 TOSWBaseMesh_Destroy }
destructor TOSWBaseMesh.Destroy;
begin
  FConnectivity.Free;
  DropMaterialLibraryCache;
  Skeleton.Free;
  MeshObjects.Free;
  FAutoScaling.Free;
  inherited Destroy;
end;
{ @end $5092D0 }

{ @routine $509328 TOSWBaseMesh_Assign }
procedure TOSWBaseMesh.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseMesh then
  begin
    Skeleton.Clear;
    with TOSWBaseMesh(Source) do
    begin
      Self.FNormalsOrientation := NormalsOrientation;
      Self.FMaterialLibrary := MaterialLibrary;
      Self.FLightmapLibrary := LightmapLibrary;
      Self.FDimensionsCache := FDimensionsCache;
      Self.FUseMeshMaterials := UseMeshMaterials;
      Self.FOverlaySkeleton := FOverlaySkeleton;
      Self.IgnoreMissingTextures := IgnoreMissingTextures;
      Self.FAutoCentering := AutoCentering;
      Self.FAutoScaling.Assign(FAutoScaling);
      Self.Skeleton.Assign(Skeleton);
      Self.Skeleton.RootBones.PrepareGlobalMatrices;
      Self.MeshObjects.Assign(MeshObjects);
    end;
  end;
  inherited Assign(Source);
end;
{ @end $509328 }

{ @routine $509408 TOSWBaseMesh_LoadFromFile }
procedure TOSWBaseMesh.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileName <> '' then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(FileName, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $509408 }

{ @routine $509468 TOSWBaseMesh_LoadFromStream }
procedure TOSWBaseMesh.LoadFromStream(const FileName: AnsiString; Stream: TStream);
type
  TLoaderClass = class of TVectorFile;
var
  VectorFile: TVectorFile;
  VectorFileClass: TLoaderClass;
begin
  if FileName <> '' then
  begin
    GetMeshObjects.Clear;
    Skeleton.Clear;
    VectorFileClass := TLoaderClass(GetVectorFileFormats.FindFromFileName(FileName));
    VectorFile := VectorFileClass.Create(Self);
    try
      VectorFile.FResourceName := FileName;
      PrepareVectorFile(VectorFile);
      if Assigned(Scene) then Scene.BeginUpdate;
      try
        VectorFile.LoadFromStream(Stream);
      finally
        if Assigned(Scene) then Scene.EndUpdate;
      end;
    finally
      VectorFile.Free;
    end;
    PerformAutoScaling;
    PerformAutoCentering;
    PrepareMesh;
  end;
end;
{ @end $509468 }

{ @routine $50956C TOSWBaseMesh_SaveToFile }
procedure TOSWBaseMesh.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if Path <> '' then
  begin
    Stream := CreateFileStream(Path, fmCreate, False);
    try
      SaveToStream(Path, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $50956C }

{ @routine $5095CC TOSWBaseMesh_SaveToStream }
procedure TOSWBaseMesh.SaveToStream(const Path: AnsiString; Stream: TStream);
type
  TLoaderClass = class of TVectorFile;
var
  VectorFile: TVectorFile;
  VectorFileClass: TLoaderClass;
begin
  if Path <> '' then
  begin
    VectorFileClass := TLoaderClass(GetVectorFileFormats.FindFromFileName(Path));
    VectorFile := VectorFileClass.Create(Self);
    try
      VectorFile.FResourceName := Path;
      PrepareVectorFile(VectorFile);
      VectorFile.SaveToStream(Stream);
    finally
      VectorFile.Free;
    end;
  end;
end;
{ @end $5095CC }

{ @routine $509648 TOSWBaseMesh_AddDataFromFile }
procedure TOSWBaseMesh.AddDataFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileName <> '' then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      AddDataFromStream(FileName, Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $509648 }

{ @routine $5096A8 TOSWBaseMesh_AddDataFromStream }
procedure TOSWBaseMesh.AddDataFromStream(const FileName: AnsiString; Stream: TStream);
type
  TLoaderClass = class of TVectorFile;
var
  VectorFile: TVectorFile;
  VectorFileClass: TLoaderClass;
begin
  if FileName <> '' then
  begin
    VectorFileClass := TLoaderClass(GetVectorFileFormats.FindFromFileName(FileName));
    VectorFile := VectorFileClass.Create(Self);
    VectorFile.FResourceName := FileName;
    PrepareVectorFile(VectorFile);
    try
      if Assigned(Scene) then Scene.BeginUpdate;
      VectorFile.LoadFromStream(Stream);
      if Assigned(Scene) then Scene.EndUpdate;
    finally
      VectorFile.Free;
    end;
    PrepareMesh;
  end;
end;
{ @end $5096A8 }

{ @routine $509758 TOSWBaseMesh_GetExtents }
procedure TOSWBaseMesh.GetExtents(var Minimum, Maximum: TAffineVector);
var
  Index, Axis: Integer;
  MeshMinimum, MeshMaximum: TAffineVector;
begin
  SetVector(Minimum, BaseMeshExtentHigh, BaseMeshExtentHigh, BaseMeshExtentHigh);
  SetVector(Maximum, BaseMeshExtentLow, BaseMeshExtentLow, BaseMeshExtentLow);
  for Index := 0 to GetMeshObjects.Count - 1 do
  begin
    GetMeshObjects[Index].GetExtents(MeshMinimum, MeshMaximum);
    for Axis := 0 to 2 do
    begin
      if MeshMinimum[Axis] < Minimum[Axis] then
        Minimum[Axis] := MeshMinimum[Axis];
      if MeshMaximum[Axis] > Maximum[Axis] then
        Maximum[Axis] := MeshMaximum[Axis];
    end;
  end;
end;
{ @end $509758 }

{ @routine $509834 TOSWBaseMesh_GetBarycenter }
function TOSWBaseMesh.GetBarycenter: TAffineVector;
var
  Index, VertexCount: Integer;
begin
  Result := NullVector;
  VertexCount := 0;
  for Index := 0 to GetMeshObjects.Count - 1 do
    GetMeshObjects[Index].ContributeToBarycenter(Result, VertexCount);
  if VertexCount > 0 then
    ScaleVector(Result, 1 / VertexCount);
end;
{ @end $509834 }

{ @routine $5098C4 TOSWBaseMesh_SetMaterialLibrary }
procedure TOSWBaseMesh.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  if Value <> MaterialLibrary then
  begin
    if FMaterialCachePrepared then
      DropMaterialLibraryCache;
    if Assigned(MaterialLibrary) then
    begin
      DestroyHandle;
      MaterialLibrary.RemoveFreeNotification(Self);
    end;
    FMaterialLibrary := Value;
    if Assigned(MaterialLibrary) then
      MaterialLibrary.FreeNotification(Self);
    StructureChanged;
  end;
end;
{ @end $5098C4 }

{ @routine $509920 TOSWBaseMesh_SetLightmapLibrary }
procedure TOSWBaseMesh.SetLightmapLibrary(Value: TOSWMaterialLibrary);
begin
  if Value <> LightmapLibrary then
  begin
    if Assigned(LightmapLibrary) then
    begin
      DestroyHandle;
      LightmapLibrary.RemoveFreeNotification(Self);
    end;
    FLightmapLibrary := Value;
    if Assigned(LightmapLibrary) then
      LightmapLibrary.FreeNotification(Self);
    StructureChanged;
  end;
end;
{ @end $509920 }

{ @routine $509968 TOSWBaseMesh_SetNormalsOrientation }
procedure TOSWBaseMesh.SetNormalsOrientation(Value: TMeshNormalsOrientation);
begin
  if Value <> NormalsOrientation then
  begin
    FNormalsOrientation := Value;
    StructureChanged;
  end;
end;
{ @end $509968 }

procedure TOSWBaseMesh.SetOverlaySkeleton(const val : Boolean);
begin
   if FOverlaySkeleton<>val then begin
      FOverlaySkeleton:=val;
   end;
end;

procedure TOSWBaseMesh.SetAutoScaling(const Value: TOSWCoordinates);
begin
   FAutoScaling.SetPoint(Value.DirectX, Value.DirectY, Value.DirectZ);
end;

{ @routine $509980 TOSWBaseMesh_Notification }
procedure TOSWBaseMesh.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
    if AComponent = MaterialLibrary then
      SetMaterialLibrary(nil)
    else if AComponent = LightmapLibrary then
      SetLightmapLibrary(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $509980 }

{ @routine $5099C4 TOSWBaseMesh_AxisAlignedDimensionsUnscaled }
function TOSWBaseMesh.AxisAlignedDimensionsUnscaled: TVector;
var
  Minimum, Maximum: TAffineVector;
begin
  if FDimensionsCache[0] < 0 then
  begin
    GetMeshObjects.GetExtents(Minimum, Maximum);
    FDimensionsCache[0] := OSWGeometry.MaxFloat(Abs(Minimum[0]), Abs(Maximum[0]));
    FDimensionsCache[1] := OSWGeometry.MaxFloat(Abs(Minimum[1]), Abs(Maximum[1]));
    FDimensionsCache[2] := OSWGeometry.MaxFloat(Abs(Minimum[2]), Abs(Maximum[2]));
  end;
  SetVector(Result, FDimensionsCache);
end;
{ @end $5099C4 }

{ @routine $509A80 TOSWBaseMesh_DestroyHandle }
procedure TOSWBaseMesh.DestroyHandle;
begin
  if Assigned(MaterialLibrary) then
    MaterialLibrary.DestroyHandles;
  if Assigned(LightmapLibrary) then
    LightmapLibrary.DestroyHandles;
  inherited DestroyHandle;
end;
{ @end $509A80 }

{ @routine $509AAC TOSWBaseMesh_PrepareVectorFile }
procedure TOSWBaseMesh.PrepareVectorFile(VectorFile: TVectorFile);
begin
  VectorFile.NormalsOrientation := NormalsOrientation;
end;
{ @end $509AAC }

{ @routine $509ABC TOSWBaseMesh_PerformAutoCentering }
procedure TOSWBaseMesh.PerformAutoCentering;
var
  Delta, Minimum, Maximum: TAffineVector;
begin
  if macUseBarycenter in AutoCentering then
    Delta := VectorNegate(GetBarycenter)
  else
  begin
    GetExtents(Minimum, Maximum);
    if macCenterX in AutoCentering then
      Delta[0] := -0.5 * (Minimum[0] + Maximum[0])
    else
      Delta[0] := 0;
    if macCenterY in AutoCentering then
      Delta[1] := -0.5 * (Minimum[1] + Maximum[1])
    else
      Delta[1] := 0;
    if macCenterZ in AutoCentering then
      Delta[2] := -0.5 * (Minimum[2] + Maximum[2])
    else
      Delta[2] := 0;
  end;
  GetMeshObjects.Translate(Delta);
end;
{ @end $509ABC }

{ @routine $509B78 TOSWBaseMesh_PerformAutoScaling }
procedure TOSWBaseMesh.PerformAutoScaling;
var
  Index: Integer;
  Factors: TAffineVector;
begin
  if (FAutoScaling.FCoords[0] <> 1) or (FAutoScaling.FCoords[1] <> 1) or (FAutoScaling.FCoords[2] <> 1) then
  begin
    MakeVector(Factors, FAutoScaling.FCoords[0], FAutoScaling.FCoords[1], FAutoScaling.FCoords[2]);
    for Index := 0 to GetMeshObjects.Count - 1 do
      GetMeshObjects[Index].Vertices.Scale(Factors);
  end;
end;
{ @end $509B78 }

{ @routine $509C08 TOSWBaseMesh_PrepareMesh }
procedure TOSWBaseMesh.PrepareMesh;
begin
  StructureChanged;
end;
{ @end $509C08 }

{ @routine $509C14 TOSWBaseMesh_PrepareMaterialLibraryCache }
procedure TOSWBaseMesh.PrepareMaterialLibraryCache;
begin
  if FMaterialCachePrepared then
    DropMaterialLibraryCache;
  GetMeshObjects.PrepareMaterialLibraryCache(MaterialLibrary);
  FMaterialCachePrepared := True;
end;
{ @end $509C14 }

{ @routine $509C48 TOSWBaseMesh_DropMaterialLibraryCache }
procedure TOSWBaseMesh.DropMaterialLibraryCache;
begin
  if FMaterialCachePrepared then
  begin
    GetMeshObjects.DropMaterialLibraryCache;
    FMaterialCachePrepared := False;
  end;
end;
{ @end $509C48 }

{ @routine $509C6C TOSWBaseMesh_PrepareBuildList }
procedure TOSWBaseMesh.PrepareBuildList(var RCI: TRenderContextInfo);
begin
  GetMeshObjects.PrepareBuildList(RCI);
  if Assigned(LightmapLibrary) then LightmapLibrary.Materials.PrepareBuildList;
end;
{ @end $509C6C }

{ @routine $509C98 TOSWBaseMesh_GetMeshObjects }
function TOSWBaseMesh.GetMeshObjects: TMeshObjectList;
begin
  Result := MeshObjects;
end;
{ @end $509C98 }

{ @routine $509CA0 TOSWBaseMesh_SetMeshObjects }
procedure TOSWBaseMesh.SetMeshObjects(const Value: TMeshObjectList);
begin
  MeshObjects.Assign(Value);
end;
{ @end $509CA0 }

{ @routine $509CAC TOSWBaseMesh_SetUseMeshMaterials }
procedure TOSWBaseMesh.SetUseMeshMaterials(Value: Boolean);
begin
  if Value <> UseMeshMaterials then
  begin
    FUseMeshMaterials := Value;
    if FMaterialCachePrepared and not Value then
      DropMaterialLibraryCache;
    StructureChanged;
  end;
end;
{ @end $509CAC }

{ @routine $509CE0 TOSWBaseMesh_BuildList }
procedure TOSWBaseMesh.BuildList(var RCI: TRenderContextInfo);
begin
  GetMeshObjects.BuildList(RCI);
end;
{ @end $509CE0 }

{ @routine $509CFC TOSWBaseMesh_DoRender }
procedure TOSWBaseMesh.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if Assigned(LightmapLibrary) then xglForbidSecondTextureUnit;
  if RenderSelf then
  begin
    case NormalsOrientation of
      mnoDefault: ;
      mnoInvert: RCI.States.InvertGLFrontFace;
    end;
    if not RCI.IgnoreMaterials then
    begin
      if UseMeshMaterials and Assigned(MaterialLibrary) then
      begin
        RCI.MaterialLibrary := MaterialLibrary;
        if not FMaterialCachePrepared then PrepareMaterialLibraryCache;
      end
      else RCI.MaterialLibrary := nil;
      if Assigned(LightmapLibrary) then RCI.LightmapLibrary := LightmapLibrary
      else RCI.LightmapLibrary := nil;
      if RCI.Amalgamating or (not ListHandleAllocated and not (osDirectDraw in ObjectStyle)) then
        PrepareBuildList(RCI);
      Material.Apply(RCI);
      repeat
        if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then BuildList(RCI)
        else glCallList(GetHandle(RCI));
      until not Material.UnApply(RCI);
      RCI.MaterialLibrary := nil;
    end
    else
    begin
      if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then BuildList(RCI)
      else glCallList(GetHandle(RCI));
    end;
    if NormalsOrientation <> mnoDefault then RCI.States.InvertGLFrontFace;
  end;
  if Assigned(LightmapLibrary) then xglAllowSecondTextureUnit;
  if RenderChildren and (GetCount > 0) then Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $509CFC }

{ @routine $509E78 TOSWBaseMesh_StructureChanged }
procedure TOSWBaseMesh.StructureChanged;
begin
  FDimensionsCache[0] := -1;
  DropMaterialLibraryCache;
  GetMeshObjects.Prepare;
  inherited StructureChanged;
end;
{ @end $509E78 }

procedure TOSWBaseMesh.StructureChangedNoPrepare;
begin
   inherited StructureChanged;
end;

{ @routine $509EA4 TOSWBaseMesh_RayCastIntersect }
function TOSWBaseMesh.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  I: Integer;
  Triangles: TAffineVectorList;
  LocalStart, LocalVector, Point, Normal: TVector;
  Distance, BestDistance: Single;
begin
  Triangles := GetMeshObjects.ExtractTriangles(nil, nil);
  try
    SetVector(LocalStart, AbsoluteToLocal(RayStart));
    SetVector(LocalVector, AbsoluteToLocal(RayVector));
    BestDistance := -1;
    I := 0;
    while I < Triangles.Count do
    begin
      if RayCastTriangleIntersect(LocalStart, LocalVector, Triangles.Data^[I],
        Triangles.Data^[I + 1], Triangles.Data^[I + 2], @Point, @Normal) then
      begin
        Distance := VectorDistance2(LocalStart, Point);
        if (Distance < BestDistance) or (BestDistance < 0) then
        begin
          BestDistance := Distance;
          if Assigned(IntersectPoint) then IntersectPoint^ := Point;
          if Assigned(IntersectNormal) then IntersectNormal^ := Normal;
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
    if Assigned(IntersectPoint) then SetVector(IntersectPoint^, LocalToAbsolute(IntersectPoint^));
    if Assigned(IntersectNormal) then
    begin
      SetVector(IntersectNormal^, LocalToAbsolute(IntersectNormal^));
      if NormalsOrientation = mnoInvert then NegateVector(IntersectNormal^);
    end;
  end;
end;
{ @end $509EA4 }

{ @routine $50A048 TOSWBaseMesh_GenerateSilhouette }
function TOSWBaseMesh.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  Connectivity: TOSWBaseMeshConnectivity;
  Silhouette: TOSWSilhouette;
begin
  Silhouette := nil;
  if Assigned(FConnectivity) then
  begin
    Connectivity := TOSWBaseMeshConnectivity(FConnectivity);
    Connectivity.CreateSilhouette(SilhouetteParameters, Silhouette, True);
  end
  else
  begin
    Connectivity := TOSWBaseMeshConnectivity.CreateFromMesh(Self);
    try
      Connectivity.CreateSilhouette(SilhouetteParameters, Silhouette, True);
    finally
      Connectivity.Free;
    end;
  end;
  Result := Silhouette;
end;
{ @end $50A048 }

procedure TOSWBaseMesh.BuildSilhouetteConnectivityData;
var I, J: Integer; Mesh: TMeshObject;
begin
  OSWCrossPlatform.FreeAndNil(FConnectivity);
  for I := 0 to GetMeshObjects.Count - 1 do
  begin
    Mesh := GetMeshObjects[I] as TMeshObject;
    if Mesh.Mode <> momFaceGroups then Exit;
    for J := 0 to Mesh.FaceGroups.Count - 1 do
      if not Mesh.FaceGroups[J].InheritsFrom(TFGVertexIndexList) then Exit;
  end;
  FConnectivity := TOSWBaseMeshConnectivity.CreateFromMesh(Self);
end;

constructor TOSWFreeForm.Create(AOwner:TComponent);
begin
   inherited;
   FUseMeshMaterials:=True;
end;

destructor TOSWFreeForm.Destroy;
begin
   FOctree.Free;
   inherited Destroy;
end;

function TOSWFreeForm.GetOctree : TOctree;
begin


   Result:=FOctree;
end;

procedure TOSWFreeForm.BuildOctree(TreeDepth: integer = 3);
var
   emin, emax : TAffineVector;
   tl : TAffineVectorList;
begin
   if not Assigned(FOctree) then
      FOctree:=TOctree.Create;

   GetExtents(emin, emax);
   tl:=GetMeshObjects.ExtractTriangles(nil, nil);
   try
      with Octree do begin
         DisposeTree;
         InitializeTree(emin, emax, tl, TreeDepth);
      end;
   finally
      tl.Free;
   end;
end;

function TOSWFreeForm.OctreeRayCastIntersect(const rayStart, rayVector : TVector;
                                          intersectPoint : PVector = nil;
                                          intersectNormal : PVector = nil) : Boolean;
var
   locRayStart, locRayVector : TVector;
begin
   Assert(Assigned(FOctree), 'Octree must have been prepared and setup before use.');
   SetVector(locRayStart,  AbsoluteToLocal(rayStart));
   SetVector(locRayVector, AbsoluteToLocal(rayVector));
   Result:=Octree.RayCastIntersect(locRayStart, locRayVector,
                                       intersectPoint, intersectNormal);
   if Result then begin
      if intersectPoint<>nil then
         SetVector(intersectPoint^,  LocalToAbsolute(intersectPoint^));
      if intersectNormal<>nil then begin
         SetVector(intersectNormal^, LocalToAbsolute(intersectNormal^));
         if NormalsOrientation=mnoInvert then
            NegateVector(intersectNormal^);
      end;
   end;
end;

function TOSWFreeForm.OctreePointInMesh(const Point: TVector): boolean;
const
  cPointRadiusStep = 10000;
var
  BRad, hitDot: double;
  rayStart, rayVector, hitPoint: TVector;
  HitCount: integer;
  hitNormal: TVector;
begin
  Assert(Assigned(FOctree), 'Octree must have been prepared and setup before use.');

  result := false;


  if not PointInObject(Point) then
    exit;

  BRad := BoundingSphereRadius;



  rayVector := VectorMake(2*Random-1, 2*Random-1, 2*Random-1, 0);
  rayStart := VectorAdd(VectorScale(rayVector, -BRad), Point);

  HitCount := 0;

  while OctreeRayCastIntersect(rayStart, rayVector, @hitPoint, @hitNormal) do begin

    if VectorDotProduct(rayVector, VectorSubtract(Point, hitPoint))<0 then begin
      result := HitCount>0;
      exit;
    end;

    hitDot := VectorDotProduct(hitNormal, rayVector);
    if hitDot<0 then
      inc(HitCount)
    else if hitDot>0 then
      dec(HitCount);







    rayStart := VectorAdd(hitPoint, VectorScale(rayVector, BRad/cPointRadiusStep));
  end;
end;

function TOSWFreeForm.OctreeSphereSweepIntersect(const rayStart, rayVector : TVector;
                                         const velocity, radius: Single;
                                         intersectPoint : PVector = nil;
                                         intersectNormal : PVector = nil) : Boolean;
var
   locRayStart, locRayVector : TVector;
begin
   Assert(Assigned(FOctree), 'Octree must have been prepared and setup before use.');
   SetVector(locRayStart,  AbsoluteToLocal(rayStart));
   SetVector(locRayVector, AbsoluteToLocal(rayVector));
   Result:=Octree.SphereSweepIntersect(locRayStart, locRayVector,
                                      velocity, radius,
                                      intersectPoint, intersectNormal);
   if Result then begin
      if intersectPoint<>nil then
         SetVector(intersectPoint^,  LocalToAbsolute(intersectPoint^));
      if intersectNormal<>nil then begin
         SetVector(intersectNormal^, LocalToAbsolute(intersectNormal^));
         if NormalsOrientation=mnoInvert then
            NegateVector(intersectNormal^);
      end;
   end;
end;

function TOSWFreeForm.OctreeTriangleIntersect(const v1, v2, v3: TAffineVector): boolean;
var
  t1, t2, t3: TAffineVector;
begin
   Assert(Assigned(FOctree), 'Octree must have been prepared and setup before use.');
   SetVector(t1, AbsoluteToLocal(v1));
   SetVector(t2, AbsoluteToLocal(v2));
   SetVector(t3, AbsoluteToLocal(v3));

   Result:= Octree.TriangleIntersect(t1, t2, t3);
end;

function TOSWFreeForm.OctreeAABBIntersect(const AABB: TAABB;
objMatrix, invObjMatrix: TMatrix; triangles:TAffineVectorList = nil): boolean;
var
  m1to2, m2to1: TMatrix;
begin
     Assert(Assigned(FOctree), 'Octree must have been prepared and setup before use.');

     //get matrixes needed
     //object to self
     MatrixMultiply(objMatrix, InvAbsoluteMatrix, m1to2);
     //self to object
     MatrixMultiply( AbsoluteMatrix,invObjMatrix, m2to1);

     result:=octree.AABBIntersect(aabb,m1to2,m2to1,triangles);
end;

constructor TActorAnimation.Create(Collection : TCollection);
begin
   inherited Create(Collection);
end;

destructor TActorAnimation.Destroy;
begin
   with (Collection as TActorAnimations).FOwner do
      if FTargetSmoothAnimation=Self then
         FTargetSmoothAnimation:=nil;
   inherited Destroy;
end;

procedure TActorAnimation.Assign(Source: TPersistent);
begin
   if Source is TActorAnimation then begin
      FName:=TActorAnimation(Source).FName;
      FStartFrame:=TActorAnimation(Source).FStartFrame;
      FEndFrame:=TActorAnimation(Source).FEndFrame;
      FReference:=TActorAnimation(Source).FReference;
   end else inherited;
end;

function TActorAnimation.GetDisplayName : AnsiString;
begin
   Result:=Format('%d-%s [%d-%d]', [Index, Name, StartFrame, EndFrame]);
end;

function TActorAnimation.FrameCount : Integer;
begin
   case Reference of
      aarMorph :
         Result:=TActorAnimations(Collection).FOwner.GetMeshObjects.MorphTargetCount;
      aarSkeleton :
         Result:=TActorAnimations(Collection).FOwner.Skeleton.Frames.Count;
   else
      Result:=0;
      Assert(False);
   end;
end;

procedure TActorAnimation.SetStartFrame(const val : Integer);
var
   m : Integer;
begin
   if val<0 then
      FStartFrame:=0
   else begin
      m:=FrameCount;
      if val>=m then
         FStartFrame:=m-1
      else FStartFrame:=val;
   end;
   if FStartFrame>FEndFrame then
      FEndFrame:=FStartFrame;
end;

procedure TActorAnimation.SetEndFrame(const val : Integer);
var
   m : Integer;
begin
   if val<0 then
      FEndFrame:=0
   else begin
      m:=FrameCount;
      if val>=m then
        FEndFrame:=m-1
      else FEndFrame:=val;
   end;
   if FStartFrame>FEndFrame then
      FStartFrame:=FEndFrame;
end;

procedure TActorAnimation.SetReference(val : TActorAnimationReference);
begin
   if val<>FReference then begin
      FReference:=val;
      StartFrame:=StartFrame;
      EndFrame:=EndFrame;
   end;
end;

procedure TActorAnimation.SetAsString(const val : AnsiString);
var
   sl : TStringList;
begin
   sl:=TStringList.Create;
   try
      sl.CommaText:=val;
      Assert(sl.Count>=3);
      FName:=sl[0];
      FStartFrame:=StrToInt(sl[1]);
      FEndFrame:=StrToInt(sl[2]);
      if sl.Count=4 then begin
         if LowerCase(sl[3])='morph' then
            Reference:=aarMorph
         else if LowerCase(sl[3])='skeleton' then
            Reference:=aarSkeleton
         else Assert(False);
      end else Reference:=aarMorph;
   finally
      sl.Free;
   end;
end;

function TActorAnimation.GetAsString : AnsiString;
const
   cAARToString: array[0..1] of AnsiString = ('morph', 'skeleton'); // @addr $8F5CBC
begin
   Result:=Format('"%s",%d,%d,%s',
                  [FName, FStartFrame, FEndFrame, cAARToString[Ord(Reference)]]);
end;

function TActorAnimation.OwnerActor : TOSWActor;
begin
   Result:=((Collection as TActorAnimations).GetOwner as TOSWActor);
end;

procedure TActorAnimation.MakeSkeletalTranslationStatic;
begin
   OwnerActor.Skeleton.MakeSkeletalTranslationStatic(StartFrame, EndFrame);
end;

procedure TActorAnimation.MakeSkeletalRotationDelta;
begin
   OwnerActor.Skeleton.MakeSkeletalRotationDelta(StartFrame, EndFrame);
end;

constructor TActorAnimations.Create(AOwner : TOSWActor);
begin
   FOwner:=AOwner;
   inherited Create(TActorAnimation);
end;

function TActorAnimations.GetOwner: TPersistent;
begin
   Result:=FOwner;
end;

procedure TActorAnimations.SetItems(index : Integer; const val : TActorAnimation);
begin
   inherited Items[index]:=val;
end;

function TActorAnimations.GetItems(index : Integer) : TActorAnimation;
begin
   Result:=TActorAnimation(inherited Items[index]);
end;

function TActorAnimations.Last : TActorAnimation;
begin
   if Count>0 then
      Result:=TActorAnimation(inherited Items[Count-1])
   else Result:=nil;
end;

function TActorAnimations.Add: TActorAnimation;
begin
   Result:=(inherited Add) as TActorAnimation;
end;

function TActorAnimations.FindItemID(ID: Integer): TActorAnimation;
begin
   Result:=(inherited FindItemID(ID)) as TActorAnimation;
end;

function TActorAnimations.FindName(const aName : AnsiString) : TActorAnimation;
var
   i : Integer;
begin
   Result:=nil;
   for i:=0 to Count-1 do if CompareText(Items[i].Name, aName)=0 then begin
      Result:=Items[i];
      Break;
   end;
end;

function TActorAnimations.FindFrame(aFrame : Integer;
                        aReference : TActorAnimationReference) : TActorAnimation;
var
   i : Integer;
begin
   Result:=nil;
   for i:=0 to Count-1 do with Items[i] do
      if (StartFrame<=aFrame) and (EndFrame>=aFrame)
            and (Reference=aReference) then begin
         Result:=Items[i];
         Break;
      end;
end;

procedure TActorAnimations.SetToStrings(aStrings : TStrings);

var
   i : Integer;
begin
   with aStrings do begin
      BeginUpdate;
      Clear;
      for i:=0 to Self.Count-1 do
         Add(Self.Items[i].Name);
      EndUpdate;
   end;
end;

procedure TActorAnimations.SaveToStream(aStream : TStream);
var
   i : Integer;
begin
   WriteCRLFString(aStream, 'AAF');
   WriteCRLFString(aStream, IntToStr(Count));
   for i:=0 to Count-1 do
      WriteCRLFString(aStream, Items[i].AsString);
end;

procedure TActorAnimations.LoadFromStream(aStream : TStream);
var
   i, n : Integer;
begin
   Clear;
   if ReadCRLFString(aStream)<>'AAF' then Assert(False);
   n:=StrToInt(ReadCRLFString(aStream));
   for i:=0 to n-1 do
      Add.AsString:=ReadCRLFString(aStream);
end;

procedure TActorAnimations.SaveToFile(const fileName : AnsiString);
var
   fs : TStream;
begin
   fs:=CreateFileStream(fileName, fmCreate, False);
   try
      SaveToStream(fs);
   finally
      fs.Free;
   end;
end;

procedure TActorAnimations.LoadFromFile(const fileName : AnsiString);
var
   fs : TStream;
begin
   fs:=CreateFileStream(fileName, fmOpenRead+fmShareDenyWrite, False);
   try
      LoadFromStream(fs);
   finally
      fs.Free;
   end;
end;

constructor TOSWBaseAnimationControler.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);
   FEnabled:=True;
end;

destructor TOSWBaseAnimationControler.Destroy;
begin
   SetActor(nil);
   inherited Destroy;
end;

procedure TOSWBaseAnimationControler.Notification(AComponent: TComponent; Operation: TOperation);
begin
   if (AComponent=FActor) and (Operation=opRemove) then
      SetActor(nil);
   inherited;
end;

procedure TOSWBaseAnimationControler.DoChange;
begin
   if Assigned(FActor) then
      FActor.NotifyChange(Self);
end;

procedure TOSWBaseAnimationControler.SetEnabled(const val : Boolean);
begin
   if val<>FEnabled then begin
      FEnabled:=val;
      if Assigned(FActor) then DoChange;
   end;
end;

procedure TOSWBaseAnimationControler.SetActor(const val : TOSWActor);
begin
   if FActor<>val then begin
      if Assigned(FActor) then
         FActor.UnRegisterControler(Self);
      FActor:=val;
      if Assigned(FActor) then begin
         FActor.RegisterControler(Self);
         DoChange;
      end;
   end;
end;

function TOSWBaseAnimationControler.Apply(var lerpInfo : TBlendedLerpInfo) : Boolean;
begin

   Result:=False;
end;

procedure TOSWAnimationControler.DoChange;
begin
   if AnimationName<>'' then
      inherited;
end;

procedure TOSWAnimationControler.SetAnimationName(const val : AnsiString);
begin
   if FAnimationName<>val then begin
      FAnimationName:=val;
      DoChange;
   end;
end;

procedure TOSWAnimationControler.SetRatio(const val : Single);
begin
   if FRatio<>val then begin
      FRatio:=ClampValue(val, 0, 1);
      DoChange;
   end;
end;

function TOSWAnimationControler.Apply(var lerpInfo : TBlendedLerpInfo) : Boolean;
var
   anim : TActorAnimation;
   baseDelta : Integer;
begin
   if not Enabled then begin
      Result:=False;
      Exit;
   end;

   anim:=Actor.Animations.FindName(AnimationName);
   Result:=(anim<>nil);
   if not Result then Exit;

   with lerpInfo do begin
      if Ratio=0 then begin
         frameIndex1:=anim.StartFrame;
         frameIndex2:=frameIndex1;
         lerpFactor:=0;
      end else if Ratio=1 then begin
         frameIndex1:=anim.EndFrame;
         frameIndex2:=frameIndex1;
         lerpFactor:=0;
      end else begin
         baseDelta:=anim.EndFrame-anim.StartFrame;
         lerpFactor:=anim.StartFrame+baseDelta*Ratio;
         frameIndex1:=Trunc(lerpFactor);
         frameIndex2:=frameIndex1+1;
         lerpFactor:=Frac(lerpFactor);
      end;
      weight:=1;
      externalRotations:=nil;
      externalQuaternions:=nil;
   end;
end;

constructor TOSWActor.Create(AOwner:TComponent);
begin
   inherited Create(AOwner);
   ObjectStyle:=ObjectStyle+[osDirectDraw];
   FFrameInterpolation:=afpLinear;
   FAnimationMode:=aamNone;
   FInterval:=100;
   FAnimations:=TActorAnimations.Create(Self);
   FControlers:=nil;
   FOptions:=[aoSkeletonNormalizeNormals];
end;

destructor TOSWActor.Destroy;
begin
   inherited Destroy;
   FControlers.Free;
   FAnimations.Free;
end;

procedure TOSWActor.Assign(Source: TPersistent);
begin
   inherited Assign(Source);
   if Source is TOSWActor then begin
      FAnimations.Assign(TOSWActor(Source).FAnimations);
      FAnimationMode:=TOSWActor(Source).FAnimationMode;
      Synchronize(TOSWActor(Source));
   end;
end;

procedure TOSWActor.RegisterControler(aControler : TOSWBaseAnimationControler);
begin
   if not Assigned(FControlers) then
      FControlers:=TList.Create;
   FControlers.Add(aControler);
   FreeNotification(aControler);
end;

procedure TOSWActor.UnRegisterControler(aControler : TOSWBaseAnimationControler);
begin
   Assert(Assigned(FControlers));
   FControlers.Remove(aControler);
   RemoveFreeNotification(aControler);
   if FControlers.Count=0 then
      OSWCrossPlatform.FreeAndNil(FControlers);
end;

procedure TOSWActor.SetCurrentFrame(val : Integer);
begin
  if val<>CurrentFrame then begin
    if val>FrameCount-1 then
      FCurrentFrame:=FrameCount-1
    else if val<0 then
      FCurrentFrame:=0
    else
      FCurrentFrame:=val;
    FCurrentFrameDelta:=0;
    case AnimationMode of
      aamPlayOnce: if CurrentFrame=EndFrame then FAnimationMode:=aamNone;
      aamBounceForward: if CurrentFrame=EndFrame then FAnimationMode:=aamBounceBackward;
      aamBounceBackward: if CurrentFrame=StartFrame then FAnimationMode:=aamBounceForward;
    end;
    StructureChanged;
    if Assigned(FOnFrameChanged) then
      FOnFrameChanged(Self);
  end;
end;

procedure TOSWActor.SetStartFrame(val : Integer);
begin
   if (val>=0) and (val<FrameCount) and (val<>StartFrame) then
      FStartFrame:=val;
   if EndFrame<StartFrame then
      FEndFrame:=FStartFrame;
   if CurrentFrame<StartFrame then
      CurrentFrame:=FStartFrame;
end;

procedure TOSWActor.SetEndFrame(val : Integer);
begin
   if (val>=0) and (val<FrameCount) and (val<>EndFrame) then
      FEndFrame:=val;
   if CurrentFrame>EndFrame then
      CurrentFrame:=FEndFrame;
end;

procedure TOSWActor.SetReference(val : TActorAnimationReference);
begin
   if val<>Reference then begin
      FReference:=val;
      StartFrame:=StartFrame;
      EndFrame:=EndFrame;
      CurrentFrame:=CurrentFrame;
      StructureChanged;
   end;
end;

procedure TOSWActor.SetAnimations(const val : TActorAnimations);
begin
   FAnimations.Assign(val);
end;

function TOSWActor.StoreAnimations : Boolean;
begin
   Result:=(FAnimations.Count>0);
end;

procedure TOSWActor.SetOptions(const val : TOSWActorOptions);
begin
   if val<>FOptions then begin
      FOptions:=val;
      StructureChanged;
   end;
end;

function TOSWActor.NextFrameIndex : Integer;
begin
   case AnimationMode of
      aamLoop, aamBounceForward : begin
         if FTargetSmoothAnimation<>nil then
            Result:=FTargetSmoothAnimation.StartFrame
         else begin
            Result:=CurrentFrame+1;
            if Result>EndFrame then begin
               Result:=StartFrame+(Result-EndFrame-1);
               if Result>EndFrame then
                  Result:=EndFrame;
            end;
         end;
      end;
      aamNone, aamPlayOnce : begin
         if FTargetSmoothAnimation<>nil then
            Result:=FTargetSmoothAnimation.StartFrame
         else begin
            Result:=CurrentFrame+1;
            if Result>EndFrame then
               Result:=EndFrame;
         end;
      end;
      aamBounceBackward,aamLoopBackward : begin
         if FTargetSmoothAnimation<>nil then
            Result:=FTargetSmoothAnimation.StartFrame
         else begin
            Result:=CurrentFrame-1;
            if Result<StartFrame then begin
               Result:=EndFrame-(StartFrame-Result-1);
               if Result<StartFrame then
                  Result:=StartFrame;
            end;
         end;
      end;
      aamExternal : Result:=CurrentFrame; // Do nothing
   else
      Result:=CurrentFrame;
      Assert(False);
   end;
end;

procedure TOSWActor.NextFrame(nbSteps : Integer);
var
   n : Integer;
begin
   n:=nbSteps;
   while n>0 do begin
      CurrentFrame:=NextFrameIndex;
      Dec(n);
      if Assigned(FOnEndFrameReached) and (CurrentFrame=EndFrame) then
         FOnEndFrameReached(Self);
      if Assigned(FOnStartFrameReached) and (CurrentFrame=StartFrame) then
         FOnStartFrameReached(Self);
   end;
end;

procedure TOSWActor.PrevFrame(nbSteps : Integer);
var
   value : Integer;
begin
   value:=FCurrentFrame-nbSteps;
   if value<FStartFrame then begin
      value:=FEndFrame-(FStartFrame-value);
      if value<FStartFrame then
         value:=FStartFrame;
   end;
   CurrentFrame:=Value;
end;

procedure TOSWActor.BuildList(var rci : TRenderContextInfo);
var
   i, k : Integer;
   nextFrameIdx : Integer;
   DepthTest: Boolean;
   lerpInfos : array of TBlendedLerpInfo;
begin
   nextFrameIdx:=NextFrameIndex;
   case Reference of
      aarMorph : if nextFrameIdx>=0 then begin
         case FrameInterpolation of
            afpLinear :
               GetMeshObjects.Lerp(CurrentFrame, nextFrameIdx, CurrentFrameDelta)
         else
            GetMeshObjects.MorphTo(CurrentFrame);
         end;
      end;
      aarSkeleton : if Skeleton.Frames.Count>0 then begin
         if Assigned(FControlers) and (AnimationMode<>aamExternal) then begin
            // Blended Skeletal Lerping
            SetLength(lerpInfos, FControlers.Count+1);
            if nextFrameIdx>=0 then begin
               case FrameInterpolation of
                  afpLinear : with lerpInfos[0] do begin
                     frameIndex1:=CurrentFrame;
                     frameIndex2:=nextFrameIdx;
                     lerpFactor:=CurrentFrameDelta;
                     weight:=1;
                  end;
               else
                  with lerpInfos[0] do begin
                     frameIndex1:=CurrentFrame;
                     frameIndex2:=CurrentFrame;
                     lerpFactor:=0;
                     weight:=1;
                  end;
               end;
            end else begin
               with lerpInfos[0] do begin
                  frameIndex1:=CurrentFrame;
                  frameIndex2:=CurrentFrame;
                  lerpFactor:=0;
                  weight:=1;
               end;
            end;
            k:=1;
            for i:=0 to FControlers.Count-1 do
               if TOSWBaseAnimationControler(FControlers[i]).Apply(lerpInfos[k]) then
                  Inc(k);
            SetLength(lerpInfos, k);
            Skeleton.BlendedLerps(lerpInfos);
         end else if (nextFrameIdx>=0) and (AnimationMode<>aamExternal) then begin
            // Single Skeletal Lerp
            case FrameInterpolation of
               afpLinear :
                  Skeleton.Lerp(CurrentFrame, nextFrameIdx, CurrentFrameDelta);
            else
               Skeleton.SetCurrentFrame(Skeleton.Frames[CurrentFrame]);
            end;
         end;
         Skeleton.MorphMesh(aoSkeletonNormalizeNormals in Options);
      end;
      aarNone : ; // do nothing
   end;
   inherited;
   if FOverlaySkeleton then begin
      DepthTest := stDepthTest in RCI.States.EnabledStates;
      RCI.States.Disable(stDepthTest);
      Skeleton.RootBones.BuildList(rci);
      RCI.States.SetGLState(stDepthTest, DepthTest);
   end;
end;

procedure TOSWActor.PrepareMesh;
begin
   FStartFrame:=0;
   FEndFrame:=FrameCount-1;
   FCurrentFrame:=0;
   if Assigned(FOnFrameChanged) then FOnFrameChanged(Self);
   inherited;
end;

procedure TOSWActor.PrepareBuildList(var mrci : TRenderContextInfo);
begin
   // no preparation needed for actors, they don't use buildlists
end;

function TOSWActor.FrameCount : Integer;
begin
   case Reference of
      aarMorph :
         Result:=GetMeshObjects.MorphTargetCount;
      aarSkeleton :
         Result:=Skeleton.Frames.Count;
      aarNone :
         Result:=0;
   else
      Result:=0;
      Assert(False);
   end;
end;

procedure TOSWActor.DoProgress(const progressTime : TProgressTimes);
var
   fDelta : Single;
begin
   inherited;
   if (AnimationMode<>aamNone) and (Interval>0) then begin
      if (StartFrame<>EndFrame) and (FrameCount>1)  then begin
         FCurrentFrameDelta:=FCurrentFrameDelta+(progressTime.deltaTime*1000)/FInterval;
         if FCurrentFrameDelta>1 then begin
            if Assigned(FTargetSmoothAnimation) then begin
               SwitchToAnimation(FTargetSmoothAnimation);
               FTargetSmoothAnimation:=nil;
            end;
            // we need to step on
            fDelta:=Frac(FCurrentFrameDelta);
            NextFrame(Trunc(FCurrentFrameDelta));
            FCurrentFrameDelta:=fDelta;
            StructureChanged;
         end else if FrameInterpolation<>afpNone then
            StructureChanged;
      end;
   end;
end;

procedure TOSWActor.LoadFromStream(const fileName : AnsiString; aStream : TStream);
begin
   if fileName<>'' then begin
      Animations.Clear;
      inherited LoadFromStream(fileName, aStream);
   end;
end;

procedure TOSWActor.SwitchToAnimation(const animationName : AnsiString; smooth : Boolean);
begin
   SwitchToAnimation(Animations.FindName(animationName), smooth);
end;

procedure TOSWActor.SwitchToAnimation(animationIndex : Integer; smooth : Boolean);
begin
   if (animationIndex>=0) and (animationIndex<Animations.Count) then
      SwitchToAnimation(Animations[animationIndex], smooth);
end;

procedure TOSWActor.SwitchToAnimation(anAnimation : TActorAnimation; smooth : Boolean);
begin
   if Assigned(anAnimation) then begin
      if smooth then begin
         FTargetSmoothAnimation:=anAnimation;
         FCurrentFrameDelta:=0;
      end else begin
         FReference:=anAnimation.Reference;
         StartFrame:=anAnimation.StartFrame;
         EndFrame:=anAnimation.EndFrame;
         CurrentFrame:=StartFrame;
      end;
   end;
end;

function TOSWActor.CurrentAnimation : AnsiString;
var
   aa : TActorAnimation;
begin
   aa:=Animations.FindFrame(CurrentFrame, Reference);
   if Assigned(aa) then
      Result:=aa.Name
   else Result:='';
end;

procedure TOSWActor.Synchronize(referenceActor : TOSWActor);
begin
   if Assigned(referenceActor) then begin
      if referenceActor.StartFrame<FrameCount then
         FStartFrame:=referenceActor.StartFrame;
      if referenceActor.EndFrame<FrameCount then
         FEndFrame:=referenceActor.EndFrame;
      FReference:=referenceActor.Reference;
      if referenceActor.CurrentFrame<FrameCount then
         FCurrentFrame:=referenceActor.CurrentFrame;
      FCurrentFrameDelta:=referenceActor.CurrentFrameDelta;
      FAnimationMode:=referenceActor.AnimationMode;
      FFrameInterpolation:=referenceActor.FrameInterpolation;
      if referenceActor.FTargetSmoothAnimation<>nil then
         FTargetSmoothAnimation:=Animations.FindName(referenceActor.FTargetSmoothAnimation.Name)
      else FTargetSmoothAnimation:=nil;
      if (Skeleton.Frames.Count>0) and (referenceActor.Skeleton.Frames.Count>0) then
         Skeleton.Synchronize(referenceActor.Skeleton);
   end;
end;


initialization
finalization
  VectorFileFormats.Free;
  TBNIndices.Free;

end.
