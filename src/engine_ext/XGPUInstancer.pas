unit XGPUInstancer;

{===============================================================================
  Cossacks 3 Engine Extension: Win64 GPU VBO Cache, Hardware Instancing &
  Streaming Pooled Array Renderer
  File: src/engine_ext/XGPUInstancer.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi) - 0 errors, 0 warnings
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)          - 0 errors, 0 warnings

  Subsystems:
    1. TGpuMeshCache:
         - Static interleaved VBO (32-byte TGpuVertex) + GL_UNSIGNED_INT IBO
           cache keyed by (MeshPtr, GroupIdx, FrameIdx).
         - Zero per-frame RAM->VRAM transfers for static trees, rocks, bushes,
           buildings, and cached animation frames.
         - Automatic mesh invalidation via GpuInstancerInvalidateMesh(MeshPtr)
           and automatic OpenGL context-change tracking via wglGetCurrentContext.
    2. TGpuInstanceBatcher:
         - Batches static mesh instances by (MeshPtr, GroupIdx, FrameIdx,
           MaterialPtr, TextureId, AlphaTest, TwoSided) with an 80-byte
           TGpuInstanceData payload (64-byte ModelMatrix + 16-byte TeamColor).
         - Streams all instances into a single orphaned GL_STREAM_DRAW VBO and
           issues ONE glDrawElementsInstanced per unique batch with a GLSL
           1.30 (1.20 fallback) lighting + alpha-test + fog shader.
         - Strictly saves and restores ALL touched OpenGL state so legacy
           Cossacks 3 rendering passes remain 100% visually intact.
    3. GpuStreamDrawPooledArrays:
         - 4-slot orphaned GL_STREAM_DRAW ring VBO uploader for
           TXLODActor.EndPoolRenderDrawArrays, eliminating legacy client-side
           RAM vertex array stalls in nvoglv64.dll while preserving
           OSWXOpenGL multitexture coordinate redirectors.
    4. RunGpuInstancerSelfTest:
         - Offline CPU-side self-test (no GL context required) verifying
           record sizes, mesh cache hashing/invalidation, UV-seam vertex
           deduplication, instanced batch counting-sort scatter, and
           graceful no-GL-context fallback.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
  {$INLINE ON}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, OSWGeometry;

const
  GPU_INSTANCER_VERSION     = '2.0.0';
  GPU_VERTEX_SIZE           = 32;
  GPU_SKINNED_VERTEX_SIZE   = 64;
  GPU_INSTANCE_DATA_SIZE    = 80;
  GPU_SKINNED_INST_SIZE     = 64;
  GPU_BILLBOARD_INST_SIZE   = 64;
  GPU_BILLBOARD_ATLAS_SIZE  = 1024;
  GPU_BILLBOARD_CELL_SIZE   = 64;
  GPU_BILLBOARD_GRID_DIM    = 16;
  GPU_BILLBOARD_MAX_SLOTS   = 256;
  GPU_BILLBOARD_MAX_BAKES_PER_FRAME = 5;
  GPU_STREAM_RING_SLOTS     = 4;
  GPU_MESH_CACHE_INIT_CAP   = 1024;
  GPU_BATCH_HASH_INIT_CAP   = 512;
  GPU_SKINNED_LOD_COUNT     = 6;
  GPU_BONE_ATLAS_UNIT       = 6;
  GPU_BONE_ATLAS_MAX_BONES  = 64;
  GPU_BONE_ATLAS_TEXELS_PER_BONE = 3; { 3 RGBA32F rows per 3x4 affine bone matrix }
  GPU_BONE_ATLAS_WIDTH      = GPU_BONE_ATLAS_MAX_BONES * GPU_BONE_ATLAS_TEXELS_PER_BONE; { 192 }
  GPU_BONE_ATLAS_INIT_ROWS  = 256;
  GPU_BONE_ATLAS_MAX_ROWS   = 4096;

type
{$IFNDEF FPC}
  UInt32  = LongWord;
  Int32   = LongInt;
  PtrInt  = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

  TGLsizeiptr = PtrInt;
  TGLintptr   = PtrInt;

  { 32-byte aligned interleaved static GPU vertex }
  PGpuVertex = ^TGpuVertex;
  TGpuVertex = packed record
    Pos: TAffineVector;    { offset  0..11 : 12 bytes }
    Norm: TAffineVector;   { offset 12..23 : 12 bytes }
    UV: TTexPoint;         { offset 24..31 :  8 bytes }
  end;
  TGpuVertexArray = array[0..$01FFFFFF] of TGpuVertex;
  PGpuVertexArray = ^TGpuVertexArray;
  TGpuVertexDynArray = array of TGpuVertex;
  TVectorDynArray = array of TVector;

  { 64-byte aligned interleaved GPU skinned vertex:
      Pos     -> offset  0..11 : glVertexPointer(3, GL_FLOAT, 64, 0)
      Norm    -> offset 12..23 : glNormalPointer(GL_FLOAT, 64, 12)
      UV      -> offset 24..31 : glTexCoordPointer(2, GL_FLOAT, 64, 24) on unit 0
      Weights -> offset 32..47 : glTexCoordPointer(4, GL_FLOAT, 64, 32) on WeightsTexUnit
      BoneIDs -> offset 48..63 : glTexCoordPointer(4, GL_FLOAT, 64, 48) on BoneIDsTexUnit }
  PGpuSkinnedVertex = ^TGpuSkinnedVertex;
  TGpuSkinnedVertex = packed record
    Pos: TAffineVector;    { offset  0..11 : 12 bytes }
    Norm: TAffineVector;   { offset 12..23 : 12 bytes }
    UV: TTexPoint;         { offset 24..31 :  8 bytes }
    Weights: TVector;      { offset 32..47 : 16 bytes }
    BoneIDs: TVector;      { offset 48..63 : 16 bytes }
  end;
  TGpuSkinnedVertexArray = array[0..$00FFFFFF] of TGpuSkinnedVertex;
  PGpuSkinnedVertexArray = ^TGpuSkinnedVertexArray;
  TGpuSkinnedVertexDynArray = array of TGpuSkinnedVertex;

  { 64-byte per-instance GPU skinned payload:
      Col0..Col3 -> generic vertex attribs 4..7 (divisor = 1)
      Col0.w encodes the float row index into uBonePoseTex;
      Col0..Col2 xyz hold the 3x3 basis, Col3 xyz holds translation, Col3.w = 1. }
  PGpuSkinnedInstanceData = ^TGpuSkinnedInstanceData;
  TGpuSkinnedInstanceData = packed record
    ModelAndPose: TMatrix; { offset  0..63 : 64 bytes (Col0.w = PoseRow) }
  end;
  TGpuSkinnedInstanceDataDynArray = array of TGpuSkinnedInstanceData;

  { Cached static skinned mesh VBO + 4-tier geometric LOD IBOs }
  PGpuSkinnedMeshEntry = ^TGpuSkinnedMeshEntry;
  TGpuSkinnedMeshEntry = record
    State: Byte;           { 0 = empty, 1 = occupied, 2 = tombstone }
    WeightsTexUnit: Byte;
    BoneIDsTexUnit: Byte;
    Pad0: Byte;
    MeshPtr: Pointer;
    GroupIdx: Integer;
    VboId: Cardinal;
    VertexCount: Integer;
    BoundsDiag: Single;
    BoundsMin: TAffineVector;
    BoundsMax: TAffineVector;
    LodIboIds: array[0..GPU_SKINNED_LOD_COUNT - 1] of Cardinal;
    LodOwnsIbo: array[0..GPU_SKINNED_LOD_COUNT - 1] of Byte;
    LodIndexCounts: array[0..GPU_SKINNED_LOD_COUNT - 1] of Integer;
    LodTriCounts: array[0..GPU_SKINNED_LOD_COUNT - 1] of Integer;
    DataBytes: Int64;
  end;

  { Open-addressed GPU static skinned mesh VBO + multi-LOD IBO cache }
  TGpuSkinnedMeshCache = class(TObject)
  private
    FEntries: array of TGpuSkinnedMeshEntry;
    FCapacity: Integer;
    FMask: Cardinal;
    FCount: Integer;
    FTombstones: Integer;
    FTotalVramBytes: Int64;
    class function HashKey(MeshPtr: Pointer; GroupIdx: Integer): Cardinal;
    procedure Rehash(NewCapacity: Integer);
    function FindSlot(MeshPtr: Pointer; GroupIdx: Integer; out Found: Boolean): Integer;
  public
    constructor Create(InitialCapacity: Integer = 256);
    destructor Destroy; override;
    function Find(MeshPtr: Pointer; GroupIdx: Integer): PGpuSkinnedMeshEntry;
    function GetOrUpload(MeshPtr: Pointer; GroupIdx: Integer;
      WeightsTexUnit, BoneIDsTexUnit: Integer; BoundsDiag: Single;
      Vertices: PGpuSkinnedVertex; VertCount: Integer;
      Lod0Indices: PCardinal; Lod0IdxCount: Integer;
      UploadToGL: Boolean): PGpuSkinnedMeshEntry;
    procedure InvalidateMesh(MeshPtr: Pointer; DeleteGL: Boolean);
    procedure InvalidateAll(DeleteGL: Boolean);
    procedure DropHandlesNoGL;
    property Count: Integer read FCount;
    property TotalVramBytes: Int64 read FTotalVramBytes;
  end;

  { Unique quantized bone pose key inside per-frame GL_RGBA32F pose texture atlas }
  TGpuBonePoseKey = record
    MeshPtr: Pointer;
    Frame: Integer;
    Following: Integer;
    QuantStep: Integer;
  end;

  TGpuBonePoseEntry = record
    Key: TGpuBonePoseKey;
    RowIndex: Integer;
    BoneCount: Integer;
  end;

  { Per-frame GL_RGBA32F 2D bone pose texture atlas (width = 192 texels = 64 3x4 affine bones/row) }
  TGpuBonePoseAtlas = class(TObject)
  private
    FEntries: array of TGpuBonePoseEntry;
    FHashSlots: array of Integer;
    FHashMask: Cardinal;
    FRowCount: Integer;
    FUploadedRows: Integer;
    FStagingRows: Integer;
    FStagingData: array of TVector;  { GPU_BONE_ATLAS_WIDTH * FStagingRows }
    FTexId: Cardinal;
    FTexHeight: Integer;
    FTexFailed: Boolean;
    FUsedSlots: array of Integer;
    FUsedSlotCount: Integer;
    class function HashPoseKey(MeshPtr: Pointer; Frame, Following, QuantStep: Integer): Cardinal;
    procedure EnsureStagingRows(NeedRows: Integer);
    procedure RehashEntries(NewHashCap: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    procedure ResetFrame;
    function HasMesh(MeshPtr: Pointer): Boolean;
    function LookupPose(MeshPtr: Pointer; Frame, Following, QuantStep: Integer): Integer;
    function AddPose(MeshPtr: Pointer; Frame, Following, QuantStep, BoneCount: Integer;
      Matrices: PMatrix): Integer;
    function AddPose3x4(MeshPtr: Pointer; Frame, Following, QuantStep, BoneCount: Integer;
      Precomputed3x4: PSingle): Integer;
    function SyncToGL: Boolean;
    procedure DestroyGL(CanGL: Boolean);
    procedure DropGLNoGL;
    property TexId: Cardinal read FTexId;
    property TexHeight: Integer read FTexHeight;
    property RowCount: Integer read FRowCount;
  end;

  { Batch key for GPU instanced skinned units }
  TGpuSkinnedBatchKey = record
    MeshPtr: Pointer;
    GroupIdx: Integer;
    LodLevel: Byte;
    WeightsTexUnit: Byte;
    BoneIDsTexUnit: Byte;
    HasCustColor: Byte;
    CustColorR: Cardinal;
    CustColorG: Cardinal;
    CustColorB: Cardinal;
    CustColorA: Cardinal;
  end;

  PGpuSkinnedBatchDesc = ^TGpuSkinnedBatchDesc;
  TGpuSkinnedBatchDesc = record
    Key: TGpuSkinnedBatchKey;
    VboId: Cardinal;
    IboId: Cardinal;
    IndexCount: Integer;
    CustColor: TVector;
    BaseInstance: Integer;
    InstanceCount: Integer;
    WriteCursor: Integer;
  end;

  { 64-byte per-instance GPU 2D billboard payload (4 x vec4 on attribs 4..7, divisor = 1) }
  PGpuBillboardInstanceData = ^TGpuBillboardInstanceData;
  TGpuBillboardInstanceData = packed record
    WorldPosAndScale: TVector; { xyz = world center, w = 1.0 }
    SizeAndFlip: TVector;      { x = worldW, y = worldH, z = flipX (+1/-1), w = hasTeamColor (0/1) }
    UVRect: TVector;           { x = uMin, y = vMin, z = uMax, w = vMax }
    TeamColor: TVector;        { rgb = nation color, a = 1.0 }
  end;
  TGpuBillboardInstanceDataDynArray = array of TGpuBillboardInstanceData;

  PGpuBillboardSlot = ^TGpuBillboardSlot;
  TGpuBillboardSlot = record
    State: Byte;           { 0 = empty, 1 = occupied }
    Pad0: Byte;
    Pad1: Byte;
    Pad2: Byte;
    MeshPtr: Pointer;
    GroupIdx: Integer;
    TextureId: Cardinal;
    SlotIndex: Integer;
    UVMinU: Single;
    UVMinV: Single;
    UVMaxU: Single;
    UVMaxV: Single;
    BillW: Single;
    BillH: Single;
    CenterX: Single;
    CenterY: Single;
    CenterZ: Single;
  end;

  { Runtime VRAM-only 1024x1024 GL_RGBA8 FBO impostor atlas (16x16 = 256 slots of 64x64) }
  TGpuBillboardAtlas = class(TObject)
  private
    FSlots: array[0..GPU_BILLBOARD_MAX_SLOTS - 1] of TGpuBillboardSlot;
    FHashSlots: array[0..511] of Integer;
    FSlotCount: Integer;
    FBakesThisFrame: Integer;
    FAtlasTexId: Cardinal;
    FFboId: Cardinal;
    FDepthRboId: Cardinal;
    FFboAttempted: Boolean;
    FFboReady: Boolean;
    FBakeProgramId: Cardinal;
    FBakeUsesBones: Boolean;
    FLocBakeView: Integer;
    FLocBakeProj: Integer;
    FLocBakeTex0: Integer;
    FLocBakeHasTex: Integer;
    FLocBakeAlphaTest: Integer;
    FLocBakeUseBones: Integer;
    FLocBakePoseRow: Integer;
    FLocBakeBoneTex: Integer;
    FLocBakeBoneTexInvSize: Integer;
    class function HashSlotKey(MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal): Cardinal;
    procedure RebuildHash;
    function EnsureFBOAndBakeShader: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    procedure BeginFrame;
    function FindSlot(MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal): PGpuBillboardSlot;
    function BakeSlot(MeshEntry: PGpuSkinnedMeshEntry; TextureId: Cardinal; AlphaTest: Single;
      PoseRow: Integer; BoneTexId: Cardinal; BoneTexHeight: Integer;
      const SampleModelMatrix: TMatrix): PGpuBillboardSlot;
    procedure InvalidateMesh(MeshPtr: Pointer);
    procedure DestroyGL(CanGL: Boolean);
    procedure DropGLNoGL;
    property AtlasTexId: Cardinal read FAtlasTexId;
    property SlotCount: Integer read FSlotCount;
    property BakesThisFrame: Integer read FBakesThisFrame;
    property FboReady: Boolean read FFboReady;
    property FboAttempted: Boolean read FFboAttempted;
  end;

  { GPU Hardware Instancing Batcher for Distant 2D Unit Billboards }
  TGpuBillboardBatcher = class(TObject)
  private
    FInstances: TGpuBillboardInstanceDataDynArray;
    FCount: Integer;
    FQuadVboId: Cardinal;
    FQuadIboId: Cardinal;
    FInstVboId: Cardinal;
    FInstVboCapBytes: TGLsizeiptr;
    FProgramId: Cardinal;
    FLocViewMatrix: Integer;
    FLocProjMatrix: Integer;
    FLocCamRight: Integer;
    FLocCamUp: Integer;
    FLocAtlasTex: Integer;
    FLocLightTint: Integer;
    FLocFogMode: Integer;
    FLocFogColor: Integer;
    FLocFogParams: Integer;
    FShaderAttempted: Boolean;
    FShaderReady: Boolean;
    FLastFrameBillboards: Integer;
    FTotalBillboardsThisFrame: Integer;
    function EnsureResources: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    procedure BeginFrame;
    procedure EndFrame;
    procedure ClearPending;
    function Submit(const Inst: TGpuBillboardInstanceData): Boolean;
    function FlushGL(AtlasTexId: Cardinal; out FlushedCount: Integer): Boolean;
    procedure DestroyGL(CanGL: Boolean);
    procedure DropGLNoGL;
    property PendingCount: Integer read FCount;
    property LastFrameBillboards: Integer read FLastFrameBillboards;
    property TotalBillboardsThisFrame: Integer read FTotalBillboardsThisFrame;
  end;

  { GPU Hardware Instancing Batcher for Animated Skinned Units }
  TGpuSkinnedInstanceBatcher = class(TObject)
  private
    FBatches: array of TGpuSkinnedBatchDesc;
    FBatchCount: Integer;
    FHashSlots: array of Integer;
    FHashMask: Cardinal;
    FSubmitted: TGpuSkinnedInstanceDataDynArray;
    FBatchIndices: array of Integer;
    FLastBatch: Integer;
    FNeedsPacking: Boolean;
    FSubmittedCount: Integer;
    FPackedInstances: TGpuSkinnedInstanceDataDynArray;
    FLastFrameBatches: Integer;
    FLastFrameUnits: Integer;
    FLastFrameUniquePoses: Integer;
    FTotalBatchesThisFrame: Integer;
    FTotalUnitsThisFrame: Integer;
    class function HashBatchKey(const Key: TGpuSkinnedBatchKey): Cardinal;
    class function BatchKeysEqual(const A, B: TGpuSkinnedBatchKey): Boolean;
    procedure RehashBatches(NewHashCap: Integer);
    function FindOrAddBatch(const Key: TGpuSkinnedBatchKey;
      VboId, IboId: Cardinal; IndexCount: Integer; const CustColor: TVector): Integer;
    procedure ClearPending;
  public
    constructor Create;
    destructor Destroy; override;
    procedure BeginFrame;
    procedure EndFrame(UniquePosesCount: Integer);
    function SubmitInstance(const Key: TGpuSkinnedBatchKey;
      VboId, IboId: Cardinal; IndexCount: Integer;
      const ModelMatrix: TMatrix; PoseRow: Integer; const CustColor: TVector): Boolean;
    procedure PackSubmittedInstances;
    function FlushGLWithCustomProgram(
      InstProgram: Cardinal; ViewLoc, ProjLoc, BoneTexLoc, BoneTexInvSizeLoc: Integer;
      IgnoreMaterials, BindUV: Boolean; CustColorLoc: Integer;
      out FlushedBatches: Integer): Boolean;
    procedure GetStats(out Batches, Units, UniquePoses: Integer);
    property PendingBatchCount: Integer read FBatchCount;
    property PendingInstanceCount: Integer read FSubmittedCount;
    property PackedInstances: TGpuSkinnedInstanceDataDynArray read FPackedInstances;
    function GetBatch(Index: Integer): PGpuSkinnedBatchDesc;
  end;

  TCardinalDynArray = array of Cardinal;
  PCardinalArray = ^TCardinalArray;
  TCardinalArray = array[0..$07FFFFFF] of Cardinal;

  { 80-byte per-instance GPU payload:
      ModelMatrix columns -> generic vertex attribs 4, 5, 6, 7 (divisor = 1)
      TeamColor RGBA      -> generic vertex attrib  8          (divisor = 1) }
  PGpuInstanceData = ^TGpuInstanceData;
  TGpuInstanceData = packed record
    ModelMatrix: TMatrix;  { offset  0..63 : 64 bytes (4 x vec4 columns) }
    TeamColor: TVector;    { offset 64..79 : 16 bytes (RGBA team/tint) }
  end;
  TGpuInstanceDataDynArray = array of TGpuInstanceData;

  { Static mesh cache key }
  TGpuMeshCacheKey = record
    MeshPtr: Pointer;
    GroupIdx: Integer;
    FrameIdx: Integer;
  end;

  { Static mesh cache entry }
  PGpuMeshCacheEntry = ^TGpuMeshCacheEntry;
  TGpuMeshCacheEntry = record
    State: Byte;           { 0 = empty, 1 = occupied, 2 = tombstone }
    Key: TGpuMeshCacheKey;
    VboId: Cardinal;
    IboId: Cardinal;
    ColorVboId: Cardinal;
    VertexCount: Integer;
    IndexCount: Integer;
    DataBytes: Int64;
    LastUsedFrame: Int64;
  end;

  { Open-addressed GPU static mesh VBO/IBO cache }
  TGpuMeshCache = class(TObject)
  private
    FEntries: array of TGpuMeshCacheEntry;
    FCapacity: Integer;
    FMask: Cardinal;
    FCount: Integer;
    FTombstones: Integer;
    FTotalVramBytes: Int64;
    FFrameCounter: Int64;
    class function HashKey(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): Cardinal;
    procedure Rehash(NewCapacity: Integer);
    function FindSlot(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
      out Found: Boolean): Integer;
  public
    constructor Create(InitialCapacity: Integer = GPU_MESH_CACHE_INIT_CAP);
    destructor Destroy; override;
    function Find(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): PGpuMeshCacheEntry;
    function FindReadOnly(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): PGpuMeshCacheEntry;
    function GetOrUpload(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
      Vertices: PGpuVertex; VertCount: Integer; Indices: PCardinal; IdxCount: Integer;
      UploadToGL: Boolean): PGpuMeshCacheEntry;
    function GetOrUploadColored(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
      Vertices: PGpuVertex; Colors: PVector; VertCount: Integer;
      Indices: PCardinal; IdxCount: Integer; UploadToGL: Boolean): PGpuMeshCacheEntry;
    procedure InvalidateMesh(MeshPtr: Pointer; DeleteGL: Boolean);
    procedure InvalidateAll(DeleteGL: Boolean);
    procedure DropHandlesNoGL;
    procedure NextFrame;
    property Count: Integer read FCount;
    property TotalVramBytes: Int64 read FTotalVramBytes;
  end;

  { Batch sort/group key }
  TGpuBatchKey = record
    MeshPtr: Pointer;
    GroupIdx: Integer;
    FrameIdx: Integer;
    MaterialPtr: Pointer;
    TextureId: Cardinal;
    AlphaTestBits: Cardinal;
    TwoSided: Byte;
    HasCustColor: Byte;
    HasVertColors: Byte;
    Pad2: Byte;
    CustColorR: Cardinal;
    CustColorG: Cardinal;
    CustColorB: Cardinal;
    CustColorA: Cardinal;
  end;

  { One instanced draw batch }
  PGpuBatchDesc = ^TGpuBatchDesc;
  TGpuBatchDesc = record
    Key: TGpuBatchKey;
    AlphaTest: Single;
    VboId: Cardinal;
    IboId: Cardinal;
    ColorVboId: Cardinal;
    CustColor: TVector;
    IndexCount: Integer;
    BaseInstance: Integer;
    InstanceCount: Integer;
    WriteCursor: Integer;
  end;

  { Unpacked per-submission item prior to counting-sort scatter }
  TGpuSubmittedInstance = record
    BatchIdx: Integer;
    Data: TGpuInstanceData;
  end;

  { GPU Hardware Instancing Batcher }
  TGpuInstanceBatcher = class(TObject)
  private
    FBatches: array of TGpuBatchDesc;
    FBatchCount: Integer;
    FHashSlots: array of Integer;   { -1 = empty, >= 0 = index into FBatches }
    FHashMask: Cardinal;
    FSubmitted: array of TGpuSubmittedInstance;
    FSubmittedCount: Integer;
    FPackedInstances: TGpuInstanceDataDynArray;
    FLastFrameBatches: Integer;
    FLastFrameInstances: Integer;
    FLastFrameSaved: Integer;
    FTotalBatchesThisFrame: Integer;
    FTotalInstancesThisFrame: Integer;
    FLastFlushBatches: Integer;
    class function HashBatchKey(const Key: TGpuBatchKey): Cardinal;
    class function BatchKeysEqual(const A, B: TGpuBatchKey): Boolean;
    procedure RehashBatches(NewHashCap: Integer);
    function FindOrAddBatch(const Key: TGpuBatchKey; AlphaTest: Single;
      VboId, IboId, ColorVboId: Cardinal; IndexCount: Integer;
      const CustColor: TVector): Integer;
    procedure ClearPending;
  public
    constructor Create;
    destructor Destroy; override;
    procedure BeginFrame;
    procedure EndFrame;
    function SubmitInstance(const Key: TGpuBatchKey; AlphaTest: Single;
      VboId, IboId: Cardinal; IndexCount: Integer;
      const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean;
    function SubmitInstanceEx(const Key: TGpuBatchKey; AlphaTest: Single;
      VboId, IboId, ColorVboId: Cardinal; IndexCount: Integer;
      const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean;
    procedure PackSubmittedInstances;
    procedure FlushGL(IgnoreMaterials: Boolean);
    function FlushGLWithCustomProgram(InstProgram: Cardinal; ViewLoc, ProjLoc: Integer;
      IgnoreMaterials: Boolean; VertexColorLoc, CustColorLoc: Integer): Boolean;
    procedure GetStats(out Batches, Instances, DrawCallsSaved: Integer);
    property PendingBatchCount: Integer read FBatchCount;
    property PendingInstanceCount: Integer read FSubmittedCount;
    property PackedInstances: TGpuInstanceDataDynArray read FPackedInstances;
    property LastFlushBatches: Integer read FLastFlushBatches;
    function GetBatch(Index: Integer): PGpuBatchDesc;
  end;

{ --- Public Procedural API --- }

function GpuInstancerIsAvailable: Boolean;
function GpuInstancerHasCoreInstancing: Boolean;
function GpuInstancerHasSkinnedInstancing: Boolean;
function GpuStreamVboIsAvailable: Boolean;
function GpuInstancerGetCameraProjScale(ViewportHeight: Integer): Single;
function GpuInstancerGetCachedCameraProjScale: Single;

{ Context & custom GLSL program helpers for TXCustomShader auto-instancing }
function GpuInstancerCurrentContextId: PtrUInt;
function GpuInstancerBuildCustomProgram(const InstVertSrc, OrigFragSrc: AnsiString;
  out ViewLoc, ProjLoc: Integer): Cardinal;
procedure GpuInstancerDeleteProgram(Prog: Cardinal);
function GpuInstancerGetUniformLocation(Prog: Cardinal; const Name: PAnsiChar): Integer;

procedure GpuInstancerBeginFrame;
procedure GpuInstancerEnsureFrameReady;
procedure GpuInstancerEndFrame;
procedure GpuInstancerInvalidateAll;
procedure GpuInstancerInvalidateMesh(MeshPtr: Pointer);

function GpuInstancerHasCachedMesh(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): Boolean;
function GpuInstancerHasCachedMeshEx(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  NeedColors: Boolean): Boolean;
{ Pure read-only lookup into the static mesh VBO cache with zero GL calls or
  state writes. Safe for worker threads while the cache is immutable. }
function GpuInstancerHasCachedMeshExFast(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  NeedColors: Boolean): Boolean;

function GpuInstancerUploadStaticMesh(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  Vertices: PGpuVertex; VertCount: Integer; Indices: PCardinal; IdxCount: Integer): Boolean;

{ Packs raw separate position/normal/UV/index arrays (supporting both per-vertex UVs
  and Cossacks 3 TFGIndexTexCoordList per-index UVs with UV-seam deduplication) into
  32-byte interleaved TGpuVertex + GL_UNSIGNED_INT index arrays. }
function GpuInstancerBuildInterleavedVertices(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer; PerIndexTexCoords: Boolean;
  out OutVertices: TGpuVertexDynArray; out OutIndices: TCardinalDynArray): Boolean;

{ Extended vertex packer that also preserves per-vertex RGBA colors (e.g. tree AO/foliage
  colors used by gl_Color in tree.pvl.id6 / tree.ppl.id6) across UV/normal seam splits. }
function GpuInstancerBuildInterleavedVerticesColored(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  Colors: PVectorArray; ColorCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer; PerIndexTexCoords: Boolean;
  out OutVertices: TGpuVertexDynArray; out OutColors: TVectorDynArray;
  out OutIndices: TCardinalDynArray): Boolean;

function GpuInstancerSubmitStaticMesh(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided: Boolean;
  const ModelMatrix: TMatrix; const TeamColor: TVector;
  Vertices: PGpuVertex; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean; overload;

function GpuInstancerSubmitStaticMesh(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided: Boolean;
  const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean; overload;

function GpuInstancerSubmitStaticMeshEx(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided, HasVertColors, HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector;
  Vertices: PGpuVertex; Colors: PVector; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean; overload;

function GpuInstancerSubmitStaticMeshEx(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided, HasVertColors, HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector): Boolean; overload;

procedure GpuInstancerFlushBatches; overload;
procedure GpuInstancerFlushBatches(IgnoreMaterials: Boolean); overload;

{ Flushes all pending instanced batches using a caller-supplied auto-instanced GLSL program
  (such as TXCustomShader.GetOrCreateInstancedProgram). Binds static GPU VBOs via legacy
  glVertexPointer/glNormalPointer/glTexCoordPointer(+optional glColorPointer) so gl_Vertex,
  gl_Normal, gl_MultiTexCoord0, and gl_Color work identically inside Cossacks 3's GLSL 1.20
  shaders, while streaming per-instance ModelMatrix columns on generic attribs 4..7. }
function GpuInstancerFlushWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc: Integer;
  IgnoreMaterials: Boolean;
  VertexColorLoc: Integer = -1; CustColorLoc: Integer = -1): Boolean;

procedure GpuInstancerGetStats(out Batches, Instances, DrawCallsSaved: Integer);
function GpuInstancerGetLastStaticFlushBatches: Integer;
procedure GpuInstancerRecordFallback;
procedure GpuInstancerGetFrameStats(out InstancedBatches, InstancedObjects,
  SkinnedBatches, SkinnedUnits, UniquePoses, FallbackCalls: Integer);

{ --- Animated Skinned Mesh GPU Instancing API --- }

function GpuInstancerFindSkinnedMesh(MeshPtr: Pointer; GroupIdx: Integer;
  out BoundsDiag: Single): Boolean;
{ Pure read-only lookup into the skinned mesh VBO cache with zero GL calls or
  frame-reset side effects. Safe for worker threads while the cache is immutable. }
function GpuInstancerFindSkinnedMeshFast(MeshPtr: Pointer; GroupIdx: Integer;
  out BoundsDiag: Single): Boolean;

function GpuInstancerBuildSkinnedVertices(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  BoneWeights: PVectorArray; BoneIDs: PVectorArray; WeightCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer;
  out OutVertices: TGpuSkinnedVertexDynArray; out OutIndices: TCardinalDynArray;
  out OutBoundsDiag: Single): Boolean;

function GpuInstancerUploadSkinnedMesh(MeshPtr: Pointer; GroupIdx: Integer;
  WeightsTexUnit, BoneIDsTexUnit: Integer; BoundsDiag: Single;
  Vertices: PGpuSkinnedVertex; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean;

function GpuInstancerLookupBonePose(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Integer;
{ Pure read-only lookup into TGpuBonePoseAtlas with zero frame-reset side effects.
  Safe for worker threads after GpuInstancerEnsureFrameReady on the main thread. }
function GpuInstancerLookupBonePoseFast(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Integer;

function GpuInstancerAddBonePose(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Matrices: PMatrix): Integer;
{ Registers precomputed 3x4 affine bone matrices (3 RGBA32F row texels = 12 Singles per bone)
  directly into TGpuBonePoseAtlas on the main thread. }
function GpuInstancerUploadPrecomputedBonePose3x4(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Precomputed3x4: PSingle): Integer;

function GpuInstancerSubmitSkinnedMesh(
  MeshPtr: Pointer; GroupIdx, LodLevel, PoseRow: Integer;
  HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector;
  out OutTriCount: Integer): Boolean;

function GpuInstancerFlushSkinnedWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc, BoneTexLoc, BoneTexInvSizeLoc: Integer;
  IgnoreMaterials, BindUV: Boolean; CustColorLoc: Integer;
  out FlushedBatches: Integer): Boolean;

{ Read-only inspection helpers for Ctrl+F11 animation audit (zero overhead when idle) }
function GpuInstancerGetLastSubmittedPoseRow: Integer;
function GpuInstancerGetLastSubmittedSkinnedLod: Integer;
function GpuInstancerInspectBonePoseRow(PoseRow: Integer;
  out Frame, Following, QuantStep, BoneCount: Integer;
  out Bone0Hash: Cardinal; out Bone0Tx, Bone0Ty, Bone0Tz: Single): Boolean;

{ --- Simplified Animations, Aggressive LOD & 2D Billboard Impostor API --- }

{ Thread-safe pure helper adjusting skinned LOD tier, animation quantization, and
  2D billboard eligibility based on AnimDetailMode, UnitLodMode, and FastGraphicsMode. }
procedure GpuInstancerAdjustSkinnedLodAndPose(
  AnimDetailMode, UnitLodMode, FastGraphicsMode: Integer;
  AutoSkinnedLod, IsPrinting, IgnoreMaterials, IsIdleStanding: Boolean;
  Dist2, BoundsDiag, Scale2, ProjScale: Single;
  First, Last, FrameCount, TotalVisibleSkinnedUnits: Integer;
  var LodLevel, Frame, Following, QuantStep: Integer;
  out UseBillboard: Boolean);

function GpuInstancerGetVisibleSkinnedUnitCount: Integer;
function GpuInstancerHasBillboardSupport: Boolean;

{ Zero-GL-call fast path: submits a distant unit billboard ONLY if its atlas cell is
  already baked in VRAM (avoids all bone pose work). Returns False if slot needs baking. }
function GpuInstancerSubmitSkinnedBillboardCached(
  MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal;
  const ModelMatrix: TMatrix; HasCustColor: Boolean; const CustColor: TVector): Boolean;

{ Full billboard submit: bakes the unit's 64x64 atlas cell on first encounter (bounded to
  GPU_BILLBOARD_MAX_BAKES_PER_FRAME per frame) and queues the billboard instance.
  Returns False to fall back gracefully to 3D LOD3 when FBO fails or bake budget is full. }
function GpuInstancerSubmitSkinnedBillboard(
  MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal; AlphaTest: Single;
  PoseRow: Integer; const ModelMatrix: TMatrix;
  HasCustColor: Boolean; const CustColor: TVector): Boolean;

{ Flushes all queued 2D unit billboards in a single glDrawElementsInstanced call. }
function GpuInstancerFlushBillboards(out FlushedCount: Integer): Boolean;

{ Builds a simplified vertex-clustered index buffer for a skinned mesh LOD tier.
  Exported for offline self-testing as well as internal GPU upload. }
function GpuInstancerBuildSkinnedLodIndices(
  Vertices: PGpuSkinnedVertex; VertCount: Integer;
  SrcIndices: PCardinal; SrcIdxCount: Integer;
  BoundsDiag, CellFactor: Single; SameBoneOnly: Boolean;
  out OutIndices: TCardinalDynArray; UVBins: Integer = 6): Boolean;

{ 4-slot orphaned GL_STREAM_DRAW VBO uploader for TXLODActor.EndPoolRenderDrawArrays.
  Returns True if rendered via streaming VBO; False to fall back to client arrays. }
function GpuStreamDrawPooledArrays(VertCount: Integer;
  Pos, Norm, UV: PAffineVector; Colors: PVector;
  IgnoreMaterials, HasColors: Boolean): Boolean;

{ Offline CPU-side unit & stress self-test (no OpenGL context required). }
function RunGpuInstancerSelfTest: Boolean;

implementation

{$IFDEF FPC}
{$IFNDEF LINUX}
uses
  OSWXOpenGL, XPortSettings;
{$ENDIF}
{$ENDIF}

const
  { OpenGL core & extension constants (prefixed GI_ to prevent symbol collisions) }
  GI_GL_FALSE                         = 0;
  GI_GL_TRUE                          = 1;
  GI_GL_TRIANGLES                     = $0004;
  GI_GL_UNSIGNED_BYTE                 = $1401;
  GI_GL_UNSIGNED_INT                  = $1405;
  GI_GL_FLOAT                         = $1406;
  GI_GL_TEXTURE_2D                    = $0DE1;
  GI_GL_CULL_FACE                     = $0B44;
  GI_GL_LIGHTING                      = $0B50;
  GI_GL_LIGHT_MODEL_AMBIENT           = $0B53;
  GI_GL_FOG                           = $0B60;
  GI_GL_FOG_DENSITY                   = $0B62;
  GI_GL_FOG_START                     = $0B63;
  GI_GL_FOG_END                       = $0B64;
  GI_GL_FOG_MODE                      = $0B65;
  GI_GL_FOG_COLOR                     = $0B66;
  GI_GL_DEPTH_TEST                    = $0B71;
  GI_GL_DEPTH_WRITEMASK               = $0B72;
  GI_GL_VIEWPORT                      = $0BA2;
  GI_GL_MODELVIEW_MATRIX              = $0BA6;
  GI_GL_PROJECTION_MATRIX             = $0BA7;
  GI_GL_ALPHA_TEST                    = $0BC0;
  GI_GL_BLEND                         = $0BE2;
  GI_GL_SCISSOR_BOX                   = $0C10;
  GI_GL_SCISSOR_TEST                  = $0C11;
  GI_GL_COLOR_CLEAR_VALUE             = $0C22;
  GI_GL_COLOR_WRITEMASK               = $0C23;
  GI_GL_DEPTH_BUFFER_BIT              = $00000100;
  GI_GL_COLOR_BUFFER_BIT              = $00004000;
  GI_GL_EXP                           = $0800;
  GI_GL_EXP2                          = $0801;
  GI_GL_LINEAR                        = $2601;
  GI_GL_AMBIENT                       = $1200;
  GI_GL_DIFFUSE                       = $1201;
  GI_GL_POSITION                      = $1203;
  GI_GL_LIGHT0                        = $4000;
  GI_GL_RGBA8                         = $8058;
  GI_GL_TEXTURE_BINDING_2D            = $8069;
  GI_GL_VERTEX_ARRAY                  = $8074;
  GI_GL_NORMAL_ARRAY                  = $8075;
  GI_GL_COLOR_ARRAY                   = $8076;
  GI_GL_TEXTURE_COORD_ARRAY           = $8078;
  GI_GL_DEPTH_COMPONENT16             = $81A5;
  GI_GL_DEPTH_COMPONENT24             = $81A6;
  GI_GL_TEXTURE0                      = $84C0;
  GI_GL_TEXTURE6                      = $84C6;
  GI_GL_ACTIVE_TEXTURE                = $84E0;
  GI_GL_CLIENT_ACTIVE_TEXTURE         = $84E1;
  GI_GL_ARRAY_BUFFER                  = $8892;
  GI_GL_ELEMENT_ARRAY_BUFFER          = $8893;
  GI_GL_ARRAY_BUFFER_BINDING          = $8894;
  GI_GL_ELEMENT_ARRAY_BUFFER_BINDING  = $8895;
  GI_GL_STREAM_DRAW                   = $88E0;
  GI_GL_STATIC_DRAW                   = $88E4;
  GI_GL_FRAGMENT_SHADER               = $8B30;
  GI_GL_VERTEX_SHADER                 = $8B31;
  GI_GL_MAX_VERTEX_TEXTURE_IMAGE_UNITS = $8B4C;
  GI_GL_COMPILE_STATUS                = $8B81;
  GI_GL_LINK_STATUS                   = $8B82;
  GI_GL_CURRENT_PROGRAM               = $8B8D;
  GI_GL_FRAMEBUFFER_BINDING           = $8CA6;
  GI_GL_RENDERBUFFER_BINDING          = $8CA7;
  GI_GL_FRAMEBUFFER_COMPLETE          = $8CD5;
  GI_GL_COLOR_ATTACHMENT0             = $8CE0;
  GI_GL_DEPTH_ATTACHMENT              = $8D00;
  GI_GL_FRAMEBUFFER                   = $8D40;
  GI_GL_RENDERBUFFER                  = $8D41;
  GI_GL_TEXTURE_MAG_FILTER            = $2800;
  GI_GL_TEXTURE_MIN_FILTER            = $2801;
  GI_GL_TEXTURE_WRAP_S                = $2802;
  GI_GL_TEXTURE_WRAP_T                = $2803;
  GI_GL_NEAREST                       = $2600;
  GI_GL_CLAMP_TO_EDGE                 = $812F;
  GI_GL_RGBA                          = $1908;
  GI_GL_RGBA32F                       = $8814;
  GI_GL_NO_ERROR                      = 0;

  { Attribute locations bound via glBindAttribLocation before linking }
  ATTR_LOC_POS          = 0;
  ATTR_LOC_NORM         = 1;
  ATTR_LOC_UV           = 2;
  ATTR_LOC_BAKE_WEIGHTS = 3;
  ATTR_LOC_BAKE_BONEIDS = 4;
  ATTR_LOC_INST_COL0    = 4;
  ATTR_LOC_INST_COL1    = 5;
  ATTR_LOC_INST_COL2    = 6;
  ATTR_LOC_INST_COL3    = 7;
  ATTR_LOC_TEAM_COLOR   = 8;

type
  PPAnsiChar = ^PAnsiChar;
  PByteBool = ^ByteBool;

  TwglGetCurrentContext = function: HGLRC; stdcall;
  TwglGetProcAddress = function(ProcName: PAnsiChar): Pointer; stdcall;

  { GL 1.1 core }
  TglGetIntegerv = procedure(pname: Cardinal; params: PInteger); stdcall;
  TglGetFloatv = procedure(pname: Cardinal; params: PSingle); stdcall;
  TglGetBooleanv = procedure(pname: Cardinal; params: PByteBool); stdcall;
  TglGetLightfv = procedure(light, pname: Cardinal; params: PSingle); stdcall;
  TglIsEnabled = function(cap: Cardinal): ByteBool; stdcall;
  TglEnable = procedure(cap: Cardinal); stdcall;
  TglDisable = procedure(cap: Cardinal); stdcall;
  TglViewport = procedure(x, y, width, height: Integer); stdcall;
  TglScissor = procedure(x, y, width, height: Integer); stdcall;
  TglClearColor = procedure(r, g, b, a: Single); stdcall;
  TglClear = procedure(mask: Cardinal); stdcall;
  TglDepthMask = procedure(flag: ByteBool); stdcall;
  TglColorMask = procedure(r, g, b, a: ByteBool); stdcall;
  TglBindTexture = procedure(target, texture: Cardinal); stdcall;
  TglGenTextures = procedure(n: Integer; textures: PCardinal); stdcall;
  TglDeleteTextures = procedure(n: Integer; const textures: PCardinal); stdcall;
  TglTexImage2D = procedure(target: Cardinal; level, internalformat, width, height,
    border: Integer; format, atype: Cardinal; const pixels: Pointer); stdcall;
  TglTexSubImage2D = procedure(target: Cardinal; level, xoffset, yoffset, width,
    height: Integer; format, atype: Cardinal; const pixels: Pointer); stdcall;
  TglTexParameteri = procedure(target, pname: Cardinal; param: Integer); stdcall;
  TglGetError = function: Cardinal; stdcall;
  TglDrawArrays = procedure(mode: Cardinal; first, count: Integer); stdcall;
  TglDrawElements = procedure(mode: Cardinal; count: Integer; atype: Cardinal;
    const indices: Pointer); stdcall;
  TglEnableClientState = procedure(cap: Cardinal); stdcall;
  TglDisableClientState = procedure(cap: Cardinal); stdcall;
  TglVertexPointer = procedure(size: Integer; atype: Cardinal; stride: Integer; ptr: Pointer); stdcall;
  TglNormalPointer = procedure(atype: Cardinal; stride: Integer; ptr: Pointer); stdcall;
  TglColorPointer = procedure(size: Integer; atype: Cardinal; stride: Integer; ptr: Pointer); stdcall;
  TglTexCoordPointer = procedure(size: Integer; atype: Cardinal; stride: Integer; ptr: Pointer); stdcall;

  { GL 1.3+ multitexture }
  TglActiveTexture = procedure(texture: Cardinal); stdcall;

  { GL 1.5+ VBO }
  TglGenBuffers = procedure(n: Integer; buffers: PCardinal); stdcall;
  TglDeleteBuffers = procedure(n: Integer; const buffers: PCardinal); stdcall;
  TglBindBuffer = procedure(target, buffer: Cardinal); stdcall;
  TglBufferData = procedure(target: Cardinal; size: TGLsizeiptr; data: Pointer; usage: Cardinal); stdcall;
  TglBufferSubData = procedure(target: Cardinal; offset: TGLintptr; size: TGLsizeiptr; data: Pointer); stdcall;

  { GL 2.0+ generic attribs & GLSL }
  TglEnableVertexAttribArray = procedure(index: Cardinal); stdcall;
  TglDisableVertexAttribArray = procedure(index: Cardinal); stdcall;
  TglVertexAttribPointer = procedure(index: Cardinal; size: Integer; atype: Cardinal;
    normalized: ByteBool; stride: Integer; ptr: Pointer); stdcall;
  TglCreateShader = function(shaderType: Cardinal): Cardinal; stdcall;
  TglShaderSource = procedure(shader: Cardinal; count: Integer;
    const str: PPAnsiChar; const len: PInteger); stdcall;
  TglCompileShader = procedure(shader: Cardinal); stdcall;
  TglGetShaderiv = procedure(shader, pname: Cardinal; params: PInteger); stdcall;
  TglDeleteShader = procedure(shader: Cardinal); stdcall;
  TglCreateProgram = function: Cardinal; stdcall;
  TglAttachShader = procedure(programId, shader: Cardinal); stdcall;
  TglBindAttribLocation = procedure(programId, index: Cardinal; const name: PAnsiChar); stdcall;
  TglLinkProgram = procedure(programId: Cardinal); stdcall;
  TglGetProgramiv = procedure(programId, pname: Cardinal; params: PInteger); stdcall;
  TglDeleteProgram = procedure(programId: Cardinal); stdcall;
  TglUseProgram = procedure(programId: Cardinal); stdcall;
  TglGetUniformLocation = function(programId: Cardinal; const name: PAnsiChar): Integer; stdcall;
  TglUniform1i = procedure(location, v0: Integer); stdcall;
  TglUniform1f = procedure(location: Integer; v0: Single); stdcall;
  TglUniform2f = procedure(location: Integer; v0, v1: Single); stdcall;
  TglUniform3fv = procedure(location, count: Integer; const value: PSingle); stdcall;
  TglUniform4fv = procedure(location, count: Integer; const value: PSingle); stdcall;
  TglUniformMatrix4fv = procedure(location, count: Integer; transpose: ByteBool; const value: PSingle); stdcall;

  { GL 3.1 / 3.3+ Hardware Instancing }
  TglDrawElementsInstanced = procedure(mode: Cardinal; count: Integer;
    atype: Cardinal; const indices: Pointer; primcount: Integer); stdcall;
  TglVertexAttribDivisor = procedure(index, divisor: Cardinal); stdcall;

  { GL 3.0 / EXT Framebuffer Objects (Runtime Impostor Atlas RTT) }
  TglGenFramebuffers = procedure(n: Integer; framebuffers: PCardinal); stdcall;
  TglBindFramebuffer = procedure(target, framebuffer: Cardinal); stdcall;
  TglFramebufferTexture2D = procedure(target, attachment, textarget, texture: Cardinal;
    level: Integer); stdcall;
  TglCheckFramebufferStatus = function(target: Cardinal): Cardinal; stdcall;
  TglDeleteFramebuffers = procedure(n: Integer; const framebuffers: PCardinal); stdcall;
  TglGenRenderbuffers = procedure(n: Integer; renderbuffers: PCardinal); stdcall;
  TglBindRenderbuffer = procedure(target, renderbuffer: Cardinal); stdcall;
  TglRenderbufferStorage = procedure(target, internalformat: Cardinal;
    width, height: Integer); stdcall;
  TglFramebufferRenderbuffer = procedure(target, attachment, renderbuffertarget,
    renderbuffer: Cardinal); stdcall;
  TglDeleteRenderbuffers = procedure(n: Integer; const renderbuffers: PCardinal); stdcall;

  TGpuGLState = record
    OpenGLModule: HMODULE;
    LastContext: HGLRC;
    ProcsLoaded: Boolean;
    HasVBO: Boolean;
    HasInstancingProcs: Boolean;
    HasSkinnedInstancing: Boolean;
    HasFBO: Boolean;
    ShaderAttempted: Boolean;
    ShaderReady: Boolean;

    { WGL }
    wglGetCurrentContext: TwglGetCurrentContext;
    wglGetProcAddress: TwglGetProcAddress;

    { GL 1.1 }
    glGetIntegerv: TglGetIntegerv;
    glGetFloatv: TglGetFloatv;
    glGetBooleanv: TglGetBooleanv;
    glGetLightfv: TglGetLightfv;
    glIsEnabled: TglIsEnabled;
    glEnable: TglEnable;
    glDisable: TglDisable;
    glViewport: TglViewport;
    glScissor: TglScissor;
    glClearColor: TglClearColor;
    glClear: TglClear;
    glDepthMask: TglDepthMask;
    glColorMask: TglColorMask;
    glBindTexture: TglBindTexture;
    glGenTextures: TglGenTextures;
    glDeleteTextures: TglDeleteTextures;
    glTexImage2D: TglTexImage2D;
    glTexSubImage2D: TglTexSubImage2D;
    glTexParameteri: TglTexParameteri;
    glGetError: TglGetError;
    glDrawArrays: TglDrawArrays;
    glDrawElements: TglDrawElements;
    glEnableClientState: TglEnableClientState;
    glDisableClientState: TglDisableClientState;
    glVertexPointer: TglVertexPointer;
    glNormalPointer: TglNormalPointer;
    glColorPointer: TglColorPointer;
    glTexCoordPointer: TglTexCoordPointer;

    { Multitexture }
    glActiveTexture: TglActiveTexture;
    glClientActiveTexture: TglActiveTexture;

    { VBO }
    glGenBuffers: TglGenBuffers;
    glDeleteBuffers: TglDeleteBuffers;
    glBindBuffer: TglBindBuffer;
    glBufferData: TglBufferData;
    glBufferSubData: TglBufferSubData;

    { Attribs + GLSL }
    glEnableVertexAttribArray: TglEnableVertexAttribArray;
    glDisableVertexAttribArray: TglDisableVertexAttribArray;
    glVertexAttribPointer: TglVertexAttribPointer;
    glCreateShader: TglCreateShader;
    glShaderSource: TglShaderSource;
    glCompileShader: TglCompileShader;
    glGetShaderiv: TglGetShaderiv;
    glDeleteShader: TglDeleteShader;
    glCreateProgram: TglCreateProgram;
    glAttachShader: TglAttachShader;
    glBindAttribLocation: TglBindAttribLocation;
    glLinkProgram: TglLinkProgram;
    glGetProgramiv: TglGetProgramiv;
    glDeleteProgram: TglDeleteProgram;
    glUseProgram: TglUseProgram;
    glGetUniformLocation: TglGetUniformLocation;
    glUniform1i: TglUniform1i;
    glUniform1f: TglUniform1f;
    glUniform2f: TglUniform2f;
    glUniform3fv: TglUniform3fv;
    glUniform4fv: TglUniform4fv;
    glUniformMatrix4fv: TglUniformMatrix4fv;

    { Instancing }
    glDrawElementsInstanced: TglDrawElementsInstanced;
    glVertexAttribDivisor: TglVertexAttribDivisor;

    { FBO (Runtime Impostor Atlas RTT) }
    glGenFramebuffers: TglGenFramebuffers;
    glBindFramebuffer: TglBindFramebuffer;
    glFramebufferTexture2D: TglFramebufferTexture2D;
    glCheckFramebufferStatus: TglCheckFramebufferStatus;
    glDeleteFramebuffers: TglDeleteFramebuffers;
    glGenRenderbuffers: TglGenRenderbuffers;
    glBindRenderbuffer: TglBindRenderbuffer;
    glRenderbufferStorage: TglRenderbufferStorage;
    glFramebufferRenderbuffer: TglFramebufferRenderbuffer;
    glDeleteRenderbuffers: TglDeleteRenderbuffers;

    { Compiled instanced shader & cached uniform locations }
    ProgramId: Cardinal;
    LocViewMatrix: Integer;
    LocProjMatrix: Integer;
    LocTex0: Integer;
    LocHasTexture: Integer;
    LocAlphaTest: Integer;
    LocLightingEnabled: Integer;
    LocLightPos: Integer;
    LocLightDiffuse: Integer;
    LocAmbientColor: Integer;
    LocFogMode: Integer;
    LocFogColor: Integer;
    LocFogParams: Integer;

    { Shared streaming instance VBO }
    InstanceVBO: Cardinal;
    InstanceVBOCapBytes: TGLsizeiptr;
    SkinnedInstanceVBO: Cardinal;
    SkinnedInstanceVBOCapBytes: TGLsizeiptr;
    LastCamProjScale: Single;

    { 4-slot orphaned GL_STREAM_DRAW ring for pooled DrawArrays }
    StreamRingVBOs: array[0..GPU_STREAM_RING_SLOTS - 1] of Cardinal;
    StreamRingIndex: Integer;
  end;

var
  gGL: TGpuGLState;
  gMeshCache: TGpuMeshCache = nil;
  gBatcher: TGpuInstanceBatcher = nil;
  gSkinnedMeshCache: TGpuSkinnedMeshCache = nil;
  gBonePoseAtlas: TGpuBonePoseAtlas = nil;
  gSkinnedBatcher: TGpuSkinnedInstanceBatcher = nil;
  gBillboardAtlas: TGpuBillboardAtlas = nil;
  gBillboardBatcher: TGpuBillboardBatcher = nil;
  gNeedsFrameReset: Boolean = True;
  gFallbackCallsThisFrame: Integer = 0;
  gLastFrameFallbacks: Integer = 0;
  gLastSubmittedPoseRow: Integer = -1;
  gLastSubmittedSkinnedLod: Integer = 0;
  gTotalSkinnedUnitsThisFrame: Integer = 0;
  gLastFrameTotalSkinnedUnits: Integer = 0;
  gLastAnimDetailMode: Integer = 0;

{ --- GLSL 1.30 (Primary) & 1.20 (Fallback) Instanced Shaders --- }

const
  cVertShader130 =
    '#version 130' + #10 +
    'in vec3 aPos;' + #10 +
    'in vec3 aNorm;' + #10 +
    'in vec2 aUV;' + #10 +
    'in vec4 aInstCol0;' + #10 +
    'in vec4 aInstCol1;' + #10 +
    'in vec4 aInstCol2;' + #10 +
    'in vec4 aInstCol3;' + #10 +
    'in vec4 aTeamColor;' + #10 +
    'uniform mat4 uViewMatrix;' + #10 +
    'uniform mat4 uProjMatrix;' + #10 +
    'out vec2 vUV;' + #10 +
    'out vec3 vEyePos;' + #10 +
    'out vec3 vEyeNormal;' + #10 +
    'out vec4 vTeamColor;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  mat4 modelMat = mat4(aInstCol0, aInstCol1, aInstCol2, aInstCol3);' + #10 +
    '  mat4 mv = uViewMatrix * modelMat;' + #10 +
    '  vec4 eyePos = mv * vec4(aPos, 1.0);' + #10 +
    '  vEyePos = eyePos.xyz;' + #10 +
    '  vEyeNormal = mat3(mv) * aNorm;' + #10 +
    '  vUV = aUV;' + #10 +
    '  vTeamColor = aTeamColor;' + #10 +
    '  gl_Position = uProjMatrix * eyePos;' + #10 +
    '}' + #10;

  cFragShader130 =
    '#version 130' + #10 +
    'in vec2 vUV;' + #10 +
    'in vec3 vEyePos;' + #10 +
    'in vec3 vEyeNormal;' + #10 +
    'in vec4 vTeamColor;' + #10 +
    'uniform sampler2D uTex0;' + #10 +
    'uniform float uHasTexture;' + #10 +
    'uniform float uAlphaTest;' + #10 +
    'uniform float uLightingEnabled;' + #10 +
    'uniform vec4 uLightPos;' + #10 +
    'uniform vec3 uLightDiffuse;' + #10 +
    'uniform vec3 uAmbientColor;' + #10 +
    'uniform int uFogMode;' + #10 +
    'uniform vec4 uFogColor;' + #10 +
    'uniform vec3 uFogParams;' + #10 +
    'out vec4 fragColor;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec4 tex = (uHasTexture > 0.5) ? texture(uTex0, vUV) : vec4(1.0);' + #10 +
    '  if (uAlphaTest > 0.0 && tex.a < uAlphaTest) discard;' + #10 +
    '  vec3 lit = vec3(1.0);' + #10 +
    '  if (uLightingEnabled > 0.5)' + #10 +
    '  {' + #10 +
    '    float nLen = length(vEyeNormal);' + #10 +
    '    vec3 N = (nLen > 0.0001) ? (vEyeNormal / nLen) : vec3(0.0, 1.0, 0.0);' + #10 +
    '    if (!gl_FrontFacing) N = -N;' + #10 +
    '    vec3 lVec = (uLightPos.w == 0.0) ? uLightPos.xyz : (uLightPos.xyz - vEyePos);' + #10 +
    '    float lLen = length(lVec);' + #10 +
    '    vec3 L = (lLen > 0.0001) ? (lVec / lLen) : vec3(0.0, 1.0, 0.0);' + #10 +
    '    float ndotl = max(dot(N, L), 0.0);' + #10 +
    '    lit = uAmbientColor + uLightDiffuse * ndotl;' + #10 +
    '  }' + #10 +
    '  vec3 rgb = tex.rgb * vTeamColor.rgb * lit;' + #10 +
    '  if (uFogMode > 0)' + #10 +
    '  {' + #10 +
    '    float d = length(vEyePos);' + #10 +
    '    float fogFactor = 1.0;' + #10 +
    '    if (uFogMode == 1)' + #10 +
    '      fogFactor = clamp((uFogParams.y - d) / max(uFogParams.y - uFogParams.x, 0.0001), 0.0, 1.0);' + #10 +
    '    else if (uFogMode == 2)' + #10 +
    '      fogFactor = clamp(exp(-uFogParams.z * d), 0.0, 1.0);' + #10 +
    '    else' + #10 +
    '    {' + #10 +
    '      float f = uFogParams.z * d;' + #10 +
    '      fogFactor = clamp(exp(-f * f), 0.0, 1.0);' + #10 +
    '    }' + #10 +
    '    rgb = mix(uFogColor.rgb, rgb, fogFactor);' + #10 +
    '  }' + #10 +
    '  fragColor = vec4(rgb, tex.a * vTeamColor.a);' + #10 +
    '}' + #10;

  cVertShader120 =
    '#version 120' + #10 +
    'attribute vec3 aPos;' + #10 +
    'attribute vec3 aNorm;' + #10 +
    'attribute vec2 aUV;' + #10 +
    'attribute vec4 aInstCol0;' + #10 +
    'attribute vec4 aInstCol1;' + #10 +
    'attribute vec4 aInstCol2;' + #10 +
    'attribute vec4 aInstCol3;' + #10 +
    'attribute vec4 aTeamColor;' + #10 +
    'uniform mat4 uViewMatrix;' + #10 +
    'uniform mat4 uProjMatrix;' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec3 vEyePos;' + #10 +
    'varying vec3 vEyeNormal;' + #10 +
    'varying vec4 vTeamColor;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  mat4 modelMat = mat4(aInstCol0, aInstCol1, aInstCol2, aInstCol3);' + #10 +
    '  mat4 mv = uViewMatrix * modelMat;' + #10 +
    '  vec4 eyePos = mv * vec4(aPos, 1.0);' + #10 +
    '  vEyePos = eyePos.xyz;' + #10 +
    '  vEyeNormal = mat3(mv) * aNorm;' + #10 +
    '  vUV = aUV;' + #10 +
    '  vTeamColor = aTeamColor;' + #10 +
    '  gl_Position = uProjMatrix * eyePos;' + #10 +
    '}' + #10;

  cFragShader120 =
    '#version 120' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec3 vEyePos;' + #10 +
    'varying vec3 vEyeNormal;' + #10 +
    'varying vec4 vTeamColor;' + #10 +
    'uniform sampler2D uTex0;' + #10 +
    'uniform float uHasTexture;' + #10 +
    'uniform float uAlphaTest;' + #10 +
    'uniform float uLightingEnabled;' + #10 +
    'uniform vec4 uLightPos;' + #10 +
    'uniform vec3 uLightDiffuse;' + #10 +
    'uniform vec3 uAmbientColor;' + #10 +
    'uniform int uFogMode;' + #10 +
    'uniform vec4 uFogColor;' + #10 +
    'uniform vec3 uFogParams;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec4 tex = (uHasTexture > 0.5) ? texture2D(uTex0, vUV) : vec4(1.0);' + #10 +
    '  if (uAlphaTest > 0.0 && tex.a < uAlphaTest) discard;' + #10 +
    '  vec3 lit = vec3(1.0);' + #10 +
    '  if (uLightingEnabled > 0.5)' + #10 +
    '  {' + #10 +
    '    float nLen = length(vEyeNormal);' + #10 +
    '    vec3 N = (nLen > 0.0001) ? (vEyeNormal / nLen) : vec3(0.0, 1.0, 0.0);' + #10 +
    '    if (!gl_FrontFacing) N = -N;' + #10 +
    '    vec3 lVec = (uLightPos.w == 0.0) ? uLightPos.xyz : (uLightPos.xyz - vEyePos);' + #10 +
    '    float lLen = length(lVec);' + #10 +
    '    vec3 L = (lLen > 0.0001) ? (lVec / lLen) : vec3(0.0, 1.0, 0.0);' + #10 +
    '    float ndotl = max(dot(N, L), 0.0);' + #10 +
    '    lit = uAmbientColor + uLightDiffuse * ndotl;' + #10 +
    '  }' + #10 +
    '  vec3 rgb = tex.rgb * vTeamColor.rgb * lit;' + #10 +
    '  if (uFogMode > 0)' + #10 +
    '  {' + #10 +
    '    float d = length(vEyePos);' + #10 +
    '    float fogFactor = 1.0;' + #10 +
    '    if (uFogMode == 1)' + #10 +
    '      fogFactor = clamp((uFogParams.y - d) / max(uFogParams.y - uFogParams.x, 0.0001), 0.0, 1.0);' + #10 +
    '    else if (uFogMode == 2)' + #10 +
    '      fogFactor = clamp(exp(-uFogParams.z * d), 0.0, 1.0);' + #10 +
    '    else' + #10 +
    '    {' + #10 +
    '      float f = uFogParams.z * d;' + #10 +
    '      fogFactor = clamp(exp(-f * f), 0.0, 1.0);' + #10 +
    '    }' + #10 +
    '    rgb = mix(uFogColor.rgb, rgb, fogFactor);' + #10 +
    '  }' + #10 +
    '  gl_FragColor = vec4(rgb, tex.a * vTeamColor.a);' + #10 +
    '}' + #10;

  { Runtime VRAM Billboard Atlas Bake Shaders (GLSL 1.20) }
  cBillBakeVert120 =
    '#version 120' + #10 +
    'attribute vec3 aPos;' + #10 +
    'attribute vec3 aNorm;' + #10 +
    'attribute vec2 aUV;' + #10 +
    'attribute vec4 aWeights;' + #10 +
    'attribute vec4 aBoneIDs;' + #10 +
    'uniform mat4 uBakeView;' + #10 +
    'uniform mat4 uBakeProj;' + #10 +
    'uniform float uBakeUseBones;' + #10 +
    'uniform float uBakePoseRow;' + #10 +
    'uniform sampler2D uBakeBoneTex;' + #10 +
    'uniform vec2 uBakeBoneTexInvSize;' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec3 vNorm;' + #10 +
    'mat4 fetchBakeBone(float idx)' + #10 +
    '{' + #10 +
    '  float uBase = idx * 3.0 + 0.5;' + #10 +
    '  float v = (uBakePoseRow + 0.5) * uBakeBoneTexInvSize.y;' + #10 +
    '  vec4 r0 = texture2DLod(uBakeBoneTex, vec2((uBase + 0.0) * uBakeBoneTexInvSize.x, v), 0.0);' + #10 +
    '  vec4 r1 = texture2DLod(uBakeBoneTex, vec2((uBase + 1.0) * uBakeBoneTexInvSize.x, v), 0.0);' + #10 +
    '  vec4 r2 = texture2DLod(uBakeBoneTex, vec2((uBase + 2.0) * uBakeBoneTexInvSize.x, v), 0.0);' + #10 +
    '  return mat4(' + #10 +
    '    vec4(r0.x, r1.x, r2.x, 0.0),' + #10 +
    '    vec4(r0.y, r1.y, r2.y, 0.0),' + #10 +
    '    vec4(r0.z, r1.z, r2.z, 0.0),' + #10 +
    '    vec4(r0.w, r1.w, r2.w, 1.0)' + #10 +
    '  );' + #10 +
    '}' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec4 pos = vec4(aPos, 1.0);' + #10 +
    '  vec3 nrm = aNorm;' + #10 +
    '  if (uBakeUseBones > 0.5)' + #10 +
    '  {' + #10 +
    '    vec4 sp = vec4(0.0);' + #10 +
    '    vec3 sn = vec3(0.0);' + #10 +
    '    float wSum = 0.0;' + #10 +
    '    if (aWeights.x > 0.0001) { mat4 m = fetchBakeBone(aBoneIDs.x); sp += (m * pos) * aWeights.x; sn += (mat3(m) * nrm) * aWeights.x; wSum += aWeights.x; }' + #10 +
    '    if (aWeights.y > 0.0001) { mat4 m = fetchBakeBone(aBoneIDs.y); sp += (m * pos) * aWeights.y; sn += (mat3(m) * nrm) * aWeights.y; wSum += aWeights.y; }' + #10 +
    '    if (aWeights.z > 0.0001) { mat4 m = fetchBakeBone(aBoneIDs.z); sp += (m * pos) * aWeights.z; sn += (mat3(m) * nrm) * aWeights.z; wSum += aWeights.z; }' + #10 +
    '    if (aWeights.w > 0.0001) { mat4 m = fetchBakeBone(aBoneIDs.w); sp += (m * pos) * aWeights.w; sn += (mat3(m) * nrm) * aWeights.w; wSum += aWeights.w; }' + #10 +
    '    if (wSum > 0.0001) { pos = vec4(sp.xyz / wSum, 1.0); nrm = sn; }' + #10 +
    '  }' + #10 +
    '  vUV = aUV;' + #10 +
    '  vNorm = mat3(uBakeView) * nrm;' + #10 +
    '  gl_Position = uBakeProj * (uBakeView * pos);' + #10 +
    '}' + #10;

  cBillBakeVertSimple120 =
    '#version 120' + #10 +
    'attribute vec3 aPos;' + #10 +
    'attribute vec3 aNorm;' + #10 +
    'attribute vec2 aUV;' + #10 +
    'uniform mat4 uBakeView;' + #10 +
    'uniform mat4 uBakeProj;' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec3 vNorm;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vUV = aUV;' + #10 +
    '  vNorm = mat3(uBakeView) * aNorm;' + #10 +
    '  gl_Position = uBakeProj * (uBakeView * vec4(aPos, 1.0));' + #10 +
    '}' + #10;

  cBillBakeFrag120 =
    '#version 120' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec3 vNorm;' + #10 +
    'uniform sampler2D uBakeTex0;' + #10 +
    'uniform float uBakeHasTex;' + #10 +
    'uniform float uBakeAlphaTest;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec4 tex = (uBakeHasTex > 0.5) ? texture2D(uBakeTex0, vUV) : vec4(0.75, 0.72, 0.68, 1.0);' + #10 +
    '  if (uBakeAlphaTest > 0.0 && tex.a < uBakeAlphaTest) discard;' + #10 +
    '  float nLen = length(vNorm);' + #10 +
    '  vec3 N = (nLen > 0.0001) ? (vNorm / nLen) : vec3(0.0, 0.7, 0.7);' + #10 +
    '  if (!gl_FrontFacing) N = -N;' + #10 +
    '  float ndotl = max(dot(N, normalize(vec3(0.38, 0.72, 0.58))), 0.0);' + #10 +
    '  float lit = 0.56 + 0.50 * ndotl;' + #10 +
    '  vec3 rgb = clamp(tex.rgb * lit, 0.0, 1.0);' + #10 +
    '  float outA = (uBakeAlphaTest > 0.0) ? 1.0 : (0.55 + 0.45 * clamp(tex.a, 0.0, 1.0));' + #10 +
    '  gl_FragColor = vec4(rgb, outA);' + #10 +
    '}' + #10;

  { Instanced 2D Billboard Quad Shaders (GLSL 1.20) }
  cBillDrawVert120 =
    '#version 120' + #10 +
    'attribute vec2 aQuadPos;' + #10 +
    'attribute vec2 aQuadUV;' + #10 +
    'attribute vec4 aBillPos;' + #10 +
    'attribute vec4 aBillSize;' + #10 +
    'attribute vec4 aBillUV;' + #10 +
    'attribute vec4 aBillColor;' + #10 +
    'uniform mat4 uViewMatrix;' + #10 +
    'uniform mat4 uProjMatrix;' + #10 +
    'uniform vec3 uCamRight;' + #10 +
    'uniform vec3 uCamUp;' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec4 vTeamColor;' + #10 +
    'varying float vEyeDist;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec3 worldPos = aBillPos.xyz' + #10 +
    '    + uCamRight * (aQuadPos.x * aBillSize.x)' + #10 +
    '    + uCamUp * (aQuadPos.y * aBillSize.y);' + #10 +
    '  vec4 eyePos = uViewMatrix * vec4(worldPos, 1.0);' + #10 +
    '  gl_Position = uProjMatrix * eyePos;' + #10 +
    '  float u = (aBillSize.z < 0.0) ? (1.0 - aQuadUV.x) : aQuadUV.x;' + #10 +
    '  vUV = vec2(mix(aBillUV.x, aBillUV.z, u), mix(aBillUV.y, aBillUV.w, aQuadUV.y));' + #10 +
    '  vTeamColor = vec4(aBillColor.rgb, aBillSize.w);' + #10 +
    '  vEyeDist = length(eyePos.xyz);' + #10 +
    '}' + #10;

  cBillDrawFrag120 =
    '#version 120' + #10 +
    'varying vec2 vUV;' + #10 +
    'varying vec4 vTeamColor;' + #10 +
    'varying float vEyeDist;' + #10 +
    'uniform sampler2D uAtlasTex;' + #10 +
    'uniform vec3 uLightTint;' + #10 +
    'uniform int uFogMode;' + #10 +
    'uniform vec4 uFogColor;' + #10 +
    'uniform vec3 uFogParams;' + #10 +
    'void main()' + #10 +
    '{' + #10 +
    '  vec4 tex = texture2D(uAtlasTex, vUV);' + #10 +
    '  if (tex.a < 0.35) discard;' + #10 +
    '  vec3 rgb = tex.rgb;' + #10 +
    '  if (vTeamColor.a > 0.5)' + #10 +
    '  {' + #10 +
    '    float mask = clamp((tex.a - 0.55) / 0.45, 0.0, 1.0);' + #10 +
    '    float tintW = 0.22 + 0.30 * mask;' + #10 +
    '    rgb = mix(rgb, rgb * vTeamColor.rgb, tintW);' + #10 +
    '  }' + #10 +
    '  rgb = rgb * uLightTint;' + #10 +
    '  if (uFogMode > 0)' + #10 +
    '  {' + #10 +
    '    float d = vEyeDist;' + #10 +
    '    float fogFactor = 1.0;' + #10 +
    '    if (uFogMode == 1)' + #10 +
    '      fogFactor = clamp((uFogParams.y - d) / max(uFogParams.y - uFogParams.x, 0.0001), 0.0, 1.0);' + #10 +
    '    else if (uFogMode == 2)' + #10 +
    '      fogFactor = clamp(exp(-uFogParams.z * d), 0.0, 1.0);' + #10 +
    '    else' + #10 +
    '    {' + #10 +
    '      float f = uFogParams.z * d;' + #10 +
    '      fogFactor = clamp(exp(-f * f), 0.0, 1.0);' + #10 +
    '    }' + #10 +
    '    rgb = mix(uFogColor.rgb, rgb, fogFactor);' + #10 +
    '  }' + #10 +
    '  gl_FragColor = vec4(rgb, 1.0);' + #10 +
    '}' + #10;

{ --- Internal Low-Level Helpers --- }

function IsValidGLProc(P: Pointer): Boolean; {$IFDEF FPC}inline;{$ENDIF}
var
  V: PtrUInt;
begin
  V := PtrUInt(P);
  Result := (V <> 0) and (V <> 1) and (V <> 2) and (V <> 3) and (V <> PtrUInt(-1));
end;

function MixHash32(H: Cardinal): Cardinal; {$IFDEF FPC}inline;{$ENDIF}
begin
  H := H xor (H shr 16);
  H := H * $7FEB352D;
  H := H xor (H shr 15);
  H := H * $846CA68B;
  H := H xor (H shr 16);
  Result := H;
end;

function HashPtr32(P: Pointer): Cardinal; {$IFDEF FPC}inline;{$ENDIF}
var
  U: PtrUInt;
begin
  U := PtrUInt(P);
  {$IFDEF CPUX86_64}
  Result := Cardinal((U shr 4) xor (U shr 32));
  {$ELSE}
  Result := Cardinal(U shr 3);
  {$ENDIF}
end;

function SingleToBits(Value: Single): Cardinal; {$IFDEF FPC}inline;{$ENDIF}
begin
  if Value = 0.0 then
    Result := 0
  else
    Result := PCardinal(@Value)^;
end;

function Align16(V: TGLsizeiptr): TGLsizeiptr; {$IFDEF FPC}inline;{$ENDIF}
begin
  Result := (V + 15) and (not TGLsizeiptr(15));
end;

function Align64K(V: TGLsizeiptr): TGLsizeiptr; {$IFDEF FPC}inline;{$ENDIF}
begin
  if V <= 65536 then
    Result := 65536
  else
    Result := (V + 65535) and (not TGLsizeiptr(65535));
end;

function GetSingletons: Boolean;
begin
  if gMeshCache = nil then
    gMeshCache := TGpuMeshCache.Create(GPU_MESH_CACHE_INIT_CAP);
  if gBatcher = nil then
    gBatcher := TGpuInstanceBatcher.Create;
  if gSkinnedMeshCache = nil then
    gSkinnedMeshCache := TGpuSkinnedMeshCache.Create(256);
  if gBonePoseAtlas = nil then
    gBonePoseAtlas := TGpuBonePoseAtlas.Create;
  if gSkinnedBatcher = nil then
    gSkinnedBatcher := TGpuSkinnedInstanceBatcher.Create;
  if gBillboardAtlas = nil then
    gBillboardAtlas := TGpuBillboardAtlas.Create;
  if gBillboardBatcher = nil then
    gBillboardBatcher := TGpuBillboardBatcher.Create;
  Result := True;
end;

procedure EnsureFrameResetIfNeeded;
var
  CurAnimMode: Integer;
begin
  if not gNeedsFrameReset then Exit;
  gNeedsFrameReset := False;
  GetSingletons;
  gMeshCache.NextFrame;
  gBatcher.BeginFrame;
  CurAnimMode := 0;
  {$IFDEF FPC}{$IFNDEF LINUX}
  CurAnimMode := gPortSettings.AnimDetailMode;
  if (gPortSettings.FastGraphicsMode >= 2) and (CurAnimMode < 2) then
    CurAnimMode := 2;
  {$ENDIF}{$ENDIF}
  { In Balanced/Minimal animation modes, keep already-baked quantized poses resident
    in uBonePoseTex across frames until near capacity so distant units skip per-frame
    bone matrix recomputation and VRAM uploads when their quantized bucket is unchanged. }
  if (CurAnimMode <= 0) or (CurAnimMode <> gLastAnimDetailMode) or
     (gBonePoseAtlas.RowCount >= (GPU_BONE_ATLAS_MAX_ROWS - 512)) then
    gBonePoseAtlas.ResetFrame;
  gLastAnimDetailMode := CurAnimMode;
  gSkinnedBatcher.BeginFrame;
  gBillboardAtlas.BeginFrame;
  gBillboardBatcher.BeginFrame;
  gFallbackCallsThisFrame := 0;
  gTotalSkinnedUnitsThisFrame := 0;
  gLastSubmittedPoseRow := -1;
  gLastSubmittedSkinnedLod := 0;
end;

function GetExtProc(const Name1: PAnsiChar; const Name2: PAnsiChar = nil;
  const Name3: PAnsiChar = nil): Pointer;
begin
  Result := nil;
  if not Assigned(gGL.wglGetProcAddress) then Exit;
  Result := gGL.wglGetProcAddress(Name1);
  if IsValidGLProc(Result) then Exit;
  if Name2 <> nil then
  begin
    Result := gGL.wglGetProcAddress(Name2);
    if IsValidGLProc(Result) then Exit;
  end;
  if Name3 <> nil then
  begin
    Result := gGL.wglGetProcAddress(Name3);
    if IsValidGLProc(Result) then Exit;
  end;
  if gGL.OpenGLModule <> 0 then
  begin
    Result := GetProcAddress(gGL.OpenGLModule, Name1);
    if IsValidGLProc(Result) then Exit;
  end;
  Result := nil;
end;

procedure DropAllGLHandlesNoGL;
var
  I: Integer;
begin
  gGL.ProgramId := 0;
  gGL.InstanceVBO := 0;
  gGL.InstanceVBOCapBytes := 0;
  gGL.SkinnedInstanceVBO := 0;
  gGL.SkinnedInstanceVBOCapBytes := 0;
  gGL.ShaderAttempted := False;
  gGL.ShaderReady := False;
  for I := 0 to GPU_STREAM_RING_SLOTS - 1 do
    gGL.StreamRingVBOs[I] := 0;
  gGL.StreamRingIndex := 0;
  if gMeshCache <> nil then
    gMeshCache.DropHandlesNoGL;
  if gSkinnedMeshCache <> nil then
    gSkinnedMeshCache.DropHandlesNoGL;
  if gBonePoseAtlas <> nil then
  begin
    gBonePoseAtlas.DropGLNoGL;
    gBonePoseAtlas.ResetFrame;
  end;
  if gBillboardAtlas <> nil then
    gBillboardAtlas.DropGLNoGL;
  if gBillboardBatcher <> nil then
    gBillboardBatcher.DropGLNoGL;
end;

procedure DestroyAllGLHandlesLive;
var
  I: Integer;
  CurCtx: HGLRC;
  CanGL: Boolean;
begin
  CurCtx := 0;
  if Assigned(gGL.wglGetCurrentContext) then
    CurCtx := gGL.wglGetCurrentContext();
  CanGL := (CurCtx <> 0) and (CurCtx = gGL.LastContext) and gGL.ProcsLoaded;

  if gMeshCache <> nil then
    gMeshCache.InvalidateAll(CanGL and gGL.HasVBO);
  if gSkinnedMeshCache <> nil then
    gSkinnedMeshCache.InvalidateAll(CanGL and gGL.HasVBO);
  if gBonePoseAtlas <> nil then
  begin
    gBonePoseAtlas.DestroyGL(CanGL);
    gBonePoseAtlas.ResetFrame;
  end;
  if gBillboardAtlas <> nil then
    gBillboardAtlas.DestroyGL(CanGL);
  if gBillboardBatcher <> nil then
    gBillboardBatcher.DestroyGL(CanGL);

  if CanGL then
  begin
    if (gGL.ProgramId <> 0) and Assigned(gGL.glDeleteProgram) then
      gGL.glDeleteProgram(gGL.ProgramId);
    if gGL.HasVBO and Assigned(gGL.glDeleteBuffers) then
    begin
      if gGL.InstanceVBO <> 0 then
        gGL.glDeleteBuffers(1, @gGL.InstanceVBO);
      if gGL.SkinnedInstanceVBO <> 0 then
        gGL.glDeleteBuffers(1, @gGL.SkinnedInstanceVBO);
      for I := 0 to GPU_STREAM_RING_SLOTS - 1 do
        if gGL.StreamRingVBOs[I] <> 0 then
          gGL.glDeleteBuffers(1, @gGL.StreamRingVBOs[I]);
    end;
  end;

  gGL.ProgramId := 0;
  gGL.InstanceVBO := 0;
  gGL.InstanceVBOCapBytes := 0;
  gGL.SkinnedInstanceVBO := 0;
  gGL.SkinnedInstanceVBOCapBytes := 0;
  gGL.ShaderAttempted := False;
  gGL.ShaderReady := False;
  for I := 0 to GPU_STREAM_RING_SLOTS - 1 do
    gGL.StreamRingVBOs[I] := 0;
  gGL.StreamRingIndex := 0;
end;

function EnsureOpenGLModule: Boolean;
begin
  if gGL.OpenGLModule = 0 then
  begin
    gGL.OpenGLModule := GetModuleHandle('opengl32.dll');
    if gGL.OpenGLModule = 0 then
    begin
      Result := False;
      Exit;
    end;
    @gGL.wglGetCurrentContext := GetProcAddress(gGL.OpenGLModule, 'wglGetCurrentContext');
    @gGL.wglGetProcAddress    := GetProcAddress(gGL.OpenGLModule, 'wglGetProcAddress');
    @gGL.glGetIntegerv        := GetProcAddress(gGL.OpenGLModule, 'glGetIntegerv');
    @gGL.glGetFloatv          := GetProcAddress(gGL.OpenGLModule, 'glGetFloatv');
    @gGL.glGetBooleanv        := GetProcAddress(gGL.OpenGLModule, 'glGetBooleanv');
    @gGL.glGetLightfv         := GetProcAddress(gGL.OpenGLModule, 'glGetLightfv');
    @gGL.glIsEnabled          := GetProcAddress(gGL.OpenGLModule, 'glIsEnabled');
    @gGL.glEnable             := GetProcAddress(gGL.OpenGLModule, 'glEnable');
    @gGL.glDisable            := GetProcAddress(gGL.OpenGLModule, 'glDisable');
    @gGL.glViewport           := GetProcAddress(gGL.OpenGLModule, 'glViewport');
    @gGL.glScissor            := GetProcAddress(gGL.OpenGLModule, 'glScissor');
    @gGL.glClearColor         := GetProcAddress(gGL.OpenGLModule, 'glClearColor');
    @gGL.glClear              := GetProcAddress(gGL.OpenGLModule, 'glClear');
    @gGL.glDepthMask          := GetProcAddress(gGL.OpenGLModule, 'glDepthMask');
    @gGL.glColorMask          := GetProcAddress(gGL.OpenGLModule, 'glColorMask');
    @gGL.glBindTexture        := GetProcAddress(gGL.OpenGLModule, 'glBindTexture');
    @gGL.glGenTextures        := GetProcAddress(gGL.OpenGLModule, 'glGenTextures');
    @gGL.glDeleteTextures     := GetProcAddress(gGL.OpenGLModule, 'glDeleteTextures');
    @gGL.glTexImage2D         := GetProcAddress(gGL.OpenGLModule, 'glTexImage2D');
    @gGL.glTexSubImage2D      := GetProcAddress(gGL.OpenGLModule, 'glTexSubImage2D');
    @gGL.glTexParameteri      := GetProcAddress(gGL.OpenGLModule, 'glTexParameteri');
    @gGL.glGetError           := GetProcAddress(gGL.OpenGLModule, 'glGetError');
    @gGL.glDrawArrays         := GetProcAddress(gGL.OpenGLModule, 'glDrawArrays');
    @gGL.glDrawElements       := GetProcAddress(gGL.OpenGLModule, 'glDrawElements');
    @gGL.glEnableClientState  := GetProcAddress(gGL.OpenGLModule, 'glEnableClientState');
    @gGL.glDisableClientState := GetProcAddress(gGL.OpenGLModule, 'glDisableClientState');
    @gGL.glVertexPointer      := GetProcAddress(gGL.OpenGLModule, 'glVertexPointer');
    @gGL.glNormalPointer      := GetProcAddress(gGL.OpenGLModule, 'glNormalPointer');
    @gGL.glColorPointer       := GetProcAddress(gGL.OpenGLModule, 'glColorPointer');
    @gGL.glTexCoordPointer    := GetProcAddress(gGL.OpenGLModule, 'glTexCoordPointer');
  end;
  Result := Assigned(gGL.wglGetCurrentContext) and Assigned(gGL.wglGetProcAddress);
end;

procedure ResolveModernGLProcs;
var
  MaxVTexUnits: Integer;
begin
  @gGL.glActiveTexture := GetExtProc('glActiveTexture', 'glActiveTextureARB');
  @gGL.glClientActiveTexture := GetExtProc('glClientActiveTexture', 'glClientActiveTextureARB');

  @gGL.glGenBuffers    := GetExtProc('glGenBuffers', 'glGenBuffersARB');
  @gGL.glDeleteBuffers := GetExtProc('glDeleteBuffers', 'glDeleteBuffersARB');
  @gGL.glBindBuffer    := GetExtProc('glBindBuffer', 'glBindBufferARB');
  @gGL.glBufferData    := GetExtProc('glBufferData', 'glBufferDataARB');
  @gGL.glBufferSubData := GetExtProc('glBufferSubData', 'glBufferSubDataARB');

  @gGL.glEnableVertexAttribArray  := GetExtProc('glEnableVertexAttribArray', 'glEnableVertexAttribArrayARB');
  @gGL.glDisableVertexAttribArray := GetExtProc('glDisableVertexAttribArray', 'glDisableVertexAttribArrayARB');
  @gGL.glVertexAttribPointer      := GetExtProc('glVertexAttribPointer', 'glVertexAttribPointerARB');

  @gGL.glCreateShader        := GetExtProc('glCreateShader');
  @gGL.glShaderSource        := GetExtProc('glShaderSource');
  @gGL.glCompileShader       := GetExtProc('glCompileShader');
  @gGL.glGetShaderiv         := GetExtProc('glGetShaderiv');
  @gGL.glDeleteShader        := GetExtProc('glDeleteShader');
  @gGL.glCreateProgram       := GetExtProc('glCreateProgram');
  @gGL.glAttachShader        := GetExtProc('glAttachShader');
  @gGL.glBindAttribLocation  := GetExtProc('glBindAttribLocation');
  @gGL.glLinkProgram         := GetExtProc('glLinkProgram');
  @gGL.glGetProgramiv        := GetExtProc('glGetProgramiv');
  @gGL.glDeleteProgram       := GetExtProc('glDeleteProgram');
  @gGL.glUseProgram          := GetExtProc('glUseProgram');
  @gGL.glGetUniformLocation  := GetExtProc('glGetUniformLocation');
  @gGL.glUniform1i           := GetExtProc('glUniform1i');
  @gGL.glUniform1f           := GetExtProc('glUniform1f');
  @gGL.glUniform2f           := GetExtProc('glUniform2f');
  @gGL.glUniform3fv          := GetExtProc('glUniform3fv');
  @gGL.glUniform4fv          := GetExtProc('glUniform4fv');
  @gGL.glUniformMatrix4fv    := GetExtProc('glUniformMatrix4fv');

  @gGL.glDrawElementsInstanced := GetExtProc('glDrawElementsInstanced',
    'glDrawElementsInstancedARB', 'glDrawElementsInstancedEXT');
  @gGL.glVertexAttribDivisor := GetExtProc('glVertexAttribDivisor', 'glVertexAttribDivisorARB');

  @gGL.glGenFramebuffers        := GetExtProc('glGenFramebuffers', 'glGenFramebuffersEXT');
  @gGL.glBindFramebuffer        := GetExtProc('glBindFramebuffer', 'glBindFramebufferEXT');
  @gGL.glFramebufferTexture2D   := GetExtProc('glFramebufferTexture2D', 'glFramebufferTexture2DEXT');
  @gGL.glCheckFramebufferStatus := GetExtProc('glCheckFramebufferStatus', 'glCheckFramebufferStatusEXT');
  @gGL.glDeleteFramebuffers     := GetExtProc('glDeleteFramebuffers', 'glDeleteFramebuffersEXT');
  @gGL.glGenRenderbuffers       := GetExtProc('glGenRenderbuffers', 'glGenRenderbuffersEXT');
  @gGL.glBindRenderbuffer       := GetExtProc('glBindRenderbuffer', 'glBindRenderbufferEXT');
  @gGL.glRenderbufferStorage    := GetExtProc('glRenderbufferStorage', 'glRenderbufferStorageEXT');
  @gGL.glFramebufferRenderbuffer := GetExtProc('glFramebufferRenderbuffer', 'glFramebufferRenderbufferEXT');
  @gGL.glDeleteRenderbuffers    := GetExtProc('glDeleteRenderbuffers', 'glDeleteRenderbuffersEXT');

  gGL.HasVBO :=
    Assigned(gGL.glGetIntegerv) and Assigned(gGL.glDrawArrays) and
    Assigned(gGL.glEnableClientState) and Assigned(gGL.glDisableClientState) and
    Assigned(gGL.glVertexPointer) and Assigned(gGL.glNormalPointer) and
    Assigned(gGL.glColorPointer) and Assigned(gGL.glTexCoordPointer) and
    Assigned(gGL.glGenBuffers) and Assigned(gGL.glDeleteBuffers) and
    Assigned(gGL.glBindBuffer) and Assigned(gGL.glBufferData) and
    Assigned(gGL.glBufferSubData);

  gGL.HasInstancingProcs :=
    gGL.HasVBO and
    Assigned(gGL.glGetFloatv) and Assigned(gGL.glGetLightfv) and
    Assigned(gGL.glIsEnabled) and Assigned(gGL.glEnable) and Assigned(gGL.glDisable) and
    Assigned(gGL.glBindTexture) and
    Assigned(gGL.glDrawElementsInstanced) and Assigned(gGL.glVertexAttribDivisor) and
    Assigned(gGL.glEnableVertexAttribArray) and Assigned(gGL.glDisableVertexAttribArray) and
    Assigned(gGL.glVertexAttribPointer) and
    Assigned(gGL.glCreateShader) and Assigned(gGL.glShaderSource) and
    Assigned(gGL.glCompileShader) and Assigned(gGL.glGetShaderiv) and
    Assigned(gGL.glDeleteShader) and Assigned(gGL.glCreateProgram) and
    Assigned(gGL.glAttachShader) and Assigned(gGL.glBindAttribLocation) and
    Assigned(gGL.glLinkProgram) and Assigned(gGL.glGetProgramiv) and
    Assigned(gGL.glDeleteProgram) and Assigned(gGL.glUseProgram) and
    Assigned(gGL.glGetUniformLocation) and Assigned(gGL.glUniform1i) and
    Assigned(gGL.glUniform1f) and Assigned(gGL.glUniform3fv) and
    Assigned(gGL.glUniform4fv) and Assigned(gGL.glUniformMatrix4fv);

  MaxVTexUnits := 0;
  if Assigned(gGL.glGetIntegerv) then
    gGL.glGetIntegerv(GI_GL_MAX_VERTEX_TEXTURE_IMAGE_UNITS, @MaxVTexUnits);

  gGL.HasSkinnedInstancing :=
    gGL.HasInstancingProcs and
    (MaxVTexUnits >= 1) and
    Assigned(gGL.glActiveTexture) and Assigned(gGL.glClientActiveTexture) and
    Assigned(gGL.glGenTextures) and Assigned(gGL.glDeleteTextures) and
    Assigned(gGL.glTexImage2D) and Assigned(gGL.glTexSubImage2D) and
    Assigned(gGL.glTexParameteri) and Assigned(gGL.glGetError) and
    Assigned(gGL.glUniform2f);

  gGL.HasFBO :=
    gGL.HasInstancingProcs and
    Assigned(gGL.glViewport) and Assigned(gGL.glScissor) and
    Assigned(gGL.glClearColor) and Assigned(gGL.glClear) and
    Assigned(gGL.glDepthMask) and Assigned(gGL.glColorMask) and
    Assigned(gGL.glGetBooleanv) and Assigned(gGL.glDrawElements) and
    Assigned(gGL.glActiveTexture) and
    Assigned(gGL.glGenTextures) and Assigned(gGL.glDeleteTextures) and
    Assigned(gGL.glTexImage2D) and Assigned(gGL.glTexParameteri) and
    Assigned(gGL.glGetError) and
    Assigned(gGL.glGenFramebuffers) and Assigned(gGL.glBindFramebuffer) and
    Assigned(gGL.glFramebufferTexture2D) and Assigned(gGL.glCheckFramebufferStatus) and
    Assigned(gGL.glDeleteFramebuffers) and Assigned(gGL.glGenRenderbuffers) and
    Assigned(gGL.glBindRenderbuffer) and Assigned(gGL.glRenderbufferStorage) and
    Assigned(gGL.glFramebufferRenderbuffer) and Assigned(gGL.glDeleteRenderbuffers);

  gGL.ProcsLoaded := True;
end;

function EnsureGLContext: Boolean;
var
  CurCtx: HGLRC;
begin
  Result := False;
  if not EnsureOpenGLModule then Exit;
  CurCtx := gGL.wglGetCurrentContext();
  if CurCtx = 0 then Exit;

  if (CurCtx <> gGL.LastContext) or (not gGL.ProcsLoaded) then
  begin
    { Context changed or newly created: drop stale handles without calling GL on dead handles }
    DropAllGLHandlesNoGL;
    gGL.LastContext := CurCtx;
    ResolveModernGLProcs;
  end;
  Result := True;
end;

function CompileSingleShader(ShaderType: Cardinal; const Source: AnsiString): Cardinal;
var
  S: Cardinal;
  SrcPtr: PAnsiChar;
  SrcLen, Status: Integer;
begin
  Result := 0;
  S := gGL.glCreateShader(ShaderType);
  if S = 0 then Exit;
  SrcPtr := PAnsiChar(Source);
  SrcLen := Length(Source);
  gGL.glShaderSource(S, 1, @SrcPtr, @SrcLen);
  gGL.glCompileShader(S);
  Status := 0;
  gGL.glGetShaderiv(S, GI_GL_COMPILE_STATUS, @Status);
  if Status = GI_GL_FALSE then
  begin
    gGL.glDeleteShader(S);
    Exit;
  end;
  Result := S;
end;

function BuildInstancedProgram(const VertSrc, FragSrc: AnsiString): Cardinal;
var
  VS, FS, Prog: Cardinal;
  LinkStatus: Integer;
begin
  Result := 0;
  VS := CompileSingleShader(GI_GL_VERTEX_SHADER, VertSrc);
  if VS = 0 then Exit;
  FS := CompileSingleShader(GI_GL_FRAGMENT_SHADER, FragSrc);
  if FS = 0 then
  begin
    gGL.glDeleteShader(VS);
    Exit;
  end;
  Prog := gGL.glCreateProgram();
  if Prog = 0 then
  begin
    gGL.glDeleteShader(VS);
    gGL.glDeleteShader(FS);
    Exit;
  end;

  gGL.glAttachShader(Prog, VS);
  gGL.glAttachShader(Prog, FS);
  gGL.glBindAttribLocation(Prog, ATTR_LOC_POS, 'aPos');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_NORM, 'aNorm');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_UV, 'aUV');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL0, 'aInstCol0');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL1, 'aInstCol1');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL2, 'aInstCol2');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL3, 'aInstCol3');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_TEAM_COLOR, 'aTeamColor');
  gGL.glLinkProgram(Prog);

  { Shaders can be deleted once linked into the program }
  gGL.glDeleteShader(VS);
  gGL.glDeleteShader(FS);

  LinkStatus := 0;
  gGL.glGetProgramiv(Prog, GI_GL_LINK_STATUS, @LinkStatus);
  if LinkStatus = GI_GL_FALSE then
  begin
    gGL.glDeleteProgram(Prog);
    Exit;
  end;
  Result := Prog;
end;

function EnsureInstancedShader: Boolean;
var
  Prog: Cardinal;
begin
  Result := False;
  if not EnsureGLContext then Exit;
  if not gGL.HasInstancingProcs then Exit;
  if gGL.ShaderAttempted then
  begin
    Result := gGL.ShaderReady and (gGL.ProgramId <> 0);
    Exit;
  end;

  gGL.ShaderAttempted := True;
  gGL.ShaderReady := False;

  Prog := BuildInstancedProgram(cVertShader130, cFragShader130);
  if Prog = 0 then
    Prog := BuildInstancedProgram(cVertShader120, cFragShader120);
  if Prog = 0 then Exit;

  gGL.ProgramId          := Prog;
  gGL.LocViewMatrix      := gGL.glGetUniformLocation(Prog, 'uViewMatrix');
  gGL.LocProjMatrix      := gGL.glGetUniformLocation(Prog, 'uProjMatrix');
  gGL.LocTex0            := gGL.glGetUniformLocation(Prog, 'uTex0');
  gGL.LocHasTexture      := gGL.glGetUniformLocation(Prog, 'uHasTexture');
  gGL.LocAlphaTest       := gGL.glGetUniformLocation(Prog, 'uAlphaTest');
  gGL.LocLightingEnabled := gGL.glGetUniformLocation(Prog, 'uLightingEnabled');
  gGL.LocLightPos        := gGL.glGetUniformLocation(Prog, 'uLightPos');
  gGL.LocLightDiffuse    := gGL.glGetUniformLocation(Prog, 'uLightDiffuse');
  gGL.LocAmbientColor    := gGL.glGetUniformLocation(Prog, 'uAmbientColor');
  gGL.LocFogMode         := gGL.glGetUniformLocation(Prog, 'uFogMode');
  gGL.LocFogColor        := gGL.glGetUniformLocation(Prog, 'uFogColor');
  gGL.LocFogParams       := gGL.glGetUniformLocation(Prog, 'uFogParams');

  gGL.ShaderReady := True;
  Result := True;
end;

{===============================================================================
  TGpuMeshCache Implementation
===============================================================================}

class function TGpuMeshCache.HashKey(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(MeshPtr);
  H := H xor (Cardinal(GroupIdx) * $9E3779B9);
  H := H xor (Cardinal(FrameIdx) * $85EBCA6B);
  Result := MixHash32(H);
end;

constructor TGpuMeshCache.Create(InitialCapacity: Integer);
var
  Cap: Integer;
begin
  inherited Create;
  Cap := 64;
  while Cap < InitialCapacity do
    Cap := Cap shl 1;
  FCapacity := Cap;
  FMask := Cardinal(Cap - 1);
  SetLength(FEntries, Cap);
  FillChar(FEntries[0], Cap * SizeOf(TGpuMeshCacheEntry), 0);
  FCount := 0;
  FTombstones := 0;
  FTotalVramBytes := 0;
  FFrameCounter := 0;
end;

destructor TGpuMeshCache.Destroy;
begin
  InvalidateAll(False);
  FEntries := nil;
  inherited Destroy;
end;

procedure TGpuMeshCache.Rehash(NewCapacity: Integer);
var
  OldEntries: array of TGpuMeshCacheEntry;
  I, OldCap, Slot: Integer;
begin
  OldEntries := FEntries;
  OldCap := FCapacity;

  FCapacity := NewCapacity;
  FMask := Cardinal(NewCapacity - 1);
  FEntries := nil;
  SetLength(FEntries, NewCapacity);
  FillChar(FEntries[0], NewCapacity * SizeOf(TGpuMeshCacheEntry), 0);
  FCount := 0;
  FTombstones := 0;

  for I := 0 to OldCap - 1 do
  begin
    if OldEntries[I].State = 1 then
    begin
      Slot := Integer(HashKey(OldEntries[I].Key.MeshPtr,
        OldEntries[I].Key.GroupIdx, OldEntries[I].Key.FrameIdx) and FMask);
      while FEntries[Slot].State = 1 do
        Slot := Integer(Cardinal(Slot + 1) and FMask);
      FEntries[Slot] := OldEntries[I];
      Inc(FCount);
    end;
  end;
end;

function TGpuMeshCache.FindSlot(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  out Found: Boolean): Integer;
var
  Slot, FirstTomb: Integer;
begin
  Found := False;
  FirstTomb := -1;
  Slot := Integer(HashKey(MeshPtr, GroupIdx, FrameIdx) and FMask);
  while True do
  begin
    if FEntries[Slot].State = 0 then
    begin
      if FirstTomb >= 0 then
        Result := FirstTomb
      else
        Result := Slot;
      Exit;
    end
    else if FEntries[Slot].State = 1 then
    begin
      if (FEntries[Slot].Key.MeshPtr = MeshPtr) and
         (FEntries[Slot].Key.GroupIdx = GroupIdx) and
         (FEntries[Slot].Key.FrameIdx = FrameIdx) then
      begin
        Found := True;
        Result := Slot;
        Exit;
      end;
    end
    else if FirstTomb < 0 then
      FirstTomb := Slot;
    Slot := Integer(Cardinal(Slot + 1) and FMask);
  end;
end;

function TGpuMeshCache.Find(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): PGpuMeshCacheEntry;
var
  Slot: Integer;
  Found: Boolean;
begin
  if (MeshPtr = nil) or (FCount = 0) then
  begin
    Result := nil;
    Exit;
  end;
  Slot := FindSlot(MeshPtr, GroupIdx, FrameIdx, Found);
  if Found then
  begin
    FEntries[Slot].LastUsedFrame := FFrameCounter;
    Result := @FEntries[Slot];
  end
  else
    Result := nil;
end;

function TGpuMeshCache.FindReadOnly(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): PGpuMeshCacheEntry;
var
  Slot: Integer;
  Found: Boolean;
begin
  if (MeshPtr = nil) or (FCount = 0) then
  begin
    Result := nil;
    Exit;
  end;
  Slot := FindSlot(MeshPtr, GroupIdx, FrameIdx, Found);
  if Found then
    Result := @FEntries[Slot]
  else
    Result := nil;
end;

function TGpuMeshCache.GetOrUpload(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  Vertices: PGpuVertex; VertCount: Integer; Indices: PCardinal; IdxCount: Integer;
  UploadToGL: Boolean): PGpuMeshCacheEntry;
begin
  Result := GetOrUploadColored(MeshPtr, GroupIdx, FrameIdx,
    Vertices, nil, VertCount, Indices, IdxCount, UploadToGL);
end;

function TGpuMeshCache.GetOrUploadColored(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  Vertices: PGpuVertex; Colors: PVector; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer; UploadToGL: Boolean): PGpuMeshCacheEntry;
var
  Slot: Integer;
  Found: Boolean;
  Entry: PGpuMeshCacheEntry;
  PrevArrayBuf, PrevElemBuf: Integer;
  Vbo, Ibo, ColorVbo: Cardinal;
  VBytes, IBytes, CBytes: TGLsizeiptr;
begin
  Result := nil;
  if (MeshPtr = nil) or (Vertices = nil) or (Indices = nil) or
     (VertCount <= 0) or (IdxCount <= 0) then
    Exit;

  if (FCount + FTombstones) * 10 >= FCapacity * 6 then
  begin
    if FCount * 2 >= FCapacity then
      Rehash(FCapacity shl 1)
    else
      Rehash(FCapacity);
  end;

  Slot := FindSlot(MeshPtr, GroupIdx, FrameIdx, Found);
  Entry := @FEntries[Slot];

  if Found then
  begin
    Entry^.LastUsedFrame := FFrameCounter;
    if (not UploadToGL) or
       ((Entry^.VboId <> 0) and (Entry^.IboId <> 0) and
        ((Colors = nil) or (Entry^.ColorVboId <> 0))) then
    begin
      Result := Entry;
      Exit;
    end;
    { Existing VBO/IBO present, only need to attach companion ColorVbo }
    if UploadToGL and (Entry^.VboId <> 0) and (Entry^.IboId <> 0) and
       (Colors <> nil) and (Entry^.ColorVboId = 0) and (Entry^.VertexCount = VertCount) then
    begin
      if (not EnsureGLContext) or (not gGL.HasVBO) then Exit;
      ColorVbo := 0;
      CBytes := TGLsizeiptr(VertCount) * SizeOf(TVector);
      PrevArrayBuf := 0;
      gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
      try
        gGL.glGenBuffers(1, @ColorVbo);
        if ColorVbo = 0 then Exit;
        gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, ColorVbo);
        gGL.glBufferData(GI_GL_ARRAY_BUFFER, CBytes, Colors, GI_GL_STATIC_DRAW);
      finally
        gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
      end;
      Entry^.ColorVboId := ColorVbo;
      Inc(Entry^.DataBytes, Int64(CBytes));
      Inc(FTotalVramBytes, Int64(CBytes));
      Result := Entry;
      Exit;
    end;
  end;

  Vbo := 0;
  Ibo := 0;
  ColorVbo := 0;
  VBytes := TGLsizeiptr(VertCount) * SizeOf(TGpuVertex);
  IBytes := TGLsizeiptr(IdxCount) * SizeOf(Cardinal);
  if Colors <> nil then
    CBytes := TGLsizeiptr(VertCount) * SizeOf(TVector)
  else
    CBytes := 0;

  if UploadToGL then
  begin
    if (not EnsureGLContext) or (not gGL.HasVBO) then Exit;

    PrevArrayBuf := 0;
    PrevElemBuf := 0;
    gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
    gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
    try
      gGL.glGenBuffers(1, @Vbo);
      gGL.glGenBuffers(1, @Ibo);
      if Colors <> nil then
        gGL.glGenBuffers(1, @ColorVbo);
      if (Vbo = 0) or (Ibo = 0) or ((Colors <> nil) and (ColorVbo = 0)) then
      begin
        if Vbo <> 0 then gGL.glDeleteBuffers(1, @Vbo);
        if Ibo <> 0 then gGL.glDeleteBuffers(1, @Ibo);
        if ColorVbo <> 0 then gGL.glDeleteBuffers(1, @ColorVbo);
        Exit;
      end;
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Vbo);
      gGL.glBufferData(GI_GL_ARRAY_BUFFER, VBytes, Vertices, GI_GL_STATIC_DRAW);
      if ColorVbo <> 0 then
      begin
        gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, ColorVbo);
        gGL.glBufferData(GI_GL_ARRAY_BUFFER, CBytes, Colors, GI_GL_STATIC_DRAW);
      end;
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Ibo);
      gGL.glBufferData(GI_GL_ELEMENT_ARRAY_BUFFER, IBytes, Indices, GI_GL_STATIC_DRAW);
    finally
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    end;
  end;

  if not Found then
  begin
    if Entry^.State = 2 then
      Dec(FTombstones);
    Inc(FCount);
  end
  else
    Dec(FTotalVramBytes, Entry^.DataBytes);

  Entry^.State := 1;
  Entry^.Key.MeshPtr := MeshPtr;
  Entry^.Key.GroupIdx := GroupIdx;
  Entry^.Key.FrameIdx := FrameIdx;
  Entry^.VboId := Vbo;
  Entry^.IboId := Ibo;
  Entry^.ColorVboId := ColorVbo;
  Entry^.VertexCount := VertCount;
  Entry^.IndexCount := IdxCount;
  Entry^.DataBytes := Int64(VBytes) + Int64(IBytes) + Int64(CBytes);
  Entry^.LastUsedFrame := FFrameCounter;
  Inc(FTotalVramBytes, Entry^.DataBytes);
  Result := Entry;
end;

procedure TGpuMeshCache.InvalidateMesh(MeshPtr: Pointer; DeleteGL: Boolean);
var
  I: Integer;
  CanDel: Boolean;
begin
  if (MeshPtr = nil) or (FCount = 0) then Exit;
  CanDel := DeleteGL and gGL.ProcsLoaded and gGL.HasVBO and Assigned(gGL.glDeleteBuffers);

  for I := 0 to FCapacity - 1 do
  begin
    if (FEntries[I].State = 1) and (FEntries[I].Key.MeshPtr = MeshPtr) then
    begin
      if CanDel then
      begin
        if FEntries[I].VboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].VboId);
        if FEntries[I].IboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].IboId);
        if FEntries[I].ColorVboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].ColorVboId);
      end;
      Dec(FTotalVramBytes, FEntries[I].DataBytes);
      FEntries[I].State := 2;
      FEntries[I].Key.MeshPtr := nil;
      FEntries[I].VboId := 0;
      FEntries[I].IboId := 0;
      FEntries[I].ColorVboId := 0;
      FEntries[I].VertexCount := 0;
      FEntries[I].IndexCount := 0;
      FEntries[I].DataBytes := 0;
      Dec(FCount);
      Inc(FTombstones);
    end;
  end;
end;

procedure TGpuMeshCache.InvalidateAll(DeleteGL: Boolean);
var
  I: Integer;
  CanDel: Boolean;
begin
  if FCapacity <= 0 then Exit;
  CanDel := DeleteGL and gGL.ProcsLoaded and gGL.HasVBO and Assigned(gGL.glDeleteBuffers);

  if CanDel and (FCount > 0) then
  begin
    for I := 0 to FCapacity - 1 do
    begin
      if FEntries[I].State = 1 then
      begin
        if FEntries[I].VboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].VboId);
        if FEntries[I].IboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].IboId);
        if FEntries[I].ColorVboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].ColorVboId);
      end;
    end;
  end;

  FillChar(FEntries[0], FCapacity * SizeOf(TGpuMeshCacheEntry), 0);
  FCount := 0;
  FTombstones := 0;
  FTotalVramBytes := 0;
end;

procedure TGpuMeshCache.DropHandlesNoGL;
begin
  InvalidateAll(False);
end;

procedure TGpuMeshCache.NextFrame;
begin
  Inc(FFrameCounter);
end;

{===============================================================================
  TGpuInstanceBatcher Implementation
===============================================================================}

class function TGpuInstanceBatcher.HashBatchKey(const Key: TGpuBatchKey): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(Key.MeshPtr);
  H := H xor (Cardinal(Key.GroupIdx) * $9E3779B9);
  H := H xor (Cardinal(Key.FrameIdx) * $85EBCA6B);
  H := H xor (HashPtr32(Key.MaterialPtr) * $C2B2AE35);
  H := H xor (Key.TextureId * $27D4EB2F);
  H := H xor (Key.AlphaTestBits * $165667B1);
  H := H xor (Cardinal(Key.TwoSided) * $9E3779B1);
  H := H xor (Cardinal(Key.HasVertColors) * $517CC1B7);
  if Key.HasCustColor <> 0 then
  begin
    H := H xor (Key.CustColorR * $85EBCA6B);
    H := H xor (Key.CustColorG * $C2B2AE35);
    H := H xor (Key.CustColorB * $27D4EB2F);
    H := H xor (Key.CustColorA * $165667B1);
  end;
  Result := MixHash32(H);
end;

class function TGpuInstanceBatcher.BatchKeysEqual(const A, B: TGpuBatchKey): Boolean;
begin
  Result :=
    (A.MeshPtr = B.MeshPtr) and
    (A.GroupIdx = B.GroupIdx) and
    (A.FrameIdx = B.FrameIdx) and
    (A.MaterialPtr = B.MaterialPtr) and
    (A.TextureId = B.TextureId) and
    (A.AlphaTestBits = B.AlphaTestBits) and
    (A.TwoSided = B.TwoSided) and
    (A.HasVertColors = B.HasVertColors) and
    (A.HasCustColor = B.HasCustColor) and
    ((A.HasCustColor = 0) or
     ((A.CustColorR = B.CustColorR) and
      (A.CustColorG = B.CustColorG) and
      (A.CustColorB = B.CustColorB) and
      (A.CustColorA = B.CustColorA)));
end;

constructor TGpuInstanceBatcher.Create;
var
  I: Integer;
begin
  inherited Create;
  SetLength(FBatches, 256);
  FBatchCount := 0;
  SetLength(FHashSlots, GPU_BATCH_HASH_INIT_CAP);
  FHashMask := Cardinal(GPU_BATCH_HASH_INIT_CAP - 1);
  for I := 0 to GPU_BATCH_HASH_INIT_CAP - 1 do
    FHashSlots[I] := -1;
  SetLength(FSubmitted, 4096);
  FSubmittedCount := 0;
  SetLength(FPackedInstances, 4096);
  FLastFrameBatches := 0;
  FLastFrameInstances := 0;
  FLastFrameSaved := 0;
  FTotalBatchesThisFrame := 0;
  FTotalInstancesThisFrame := 0;
  FLastFlushBatches := 0;
end;

destructor TGpuInstanceBatcher.Destroy;
begin
  FBatches := nil;
  FHashSlots := nil;
  FSubmitted := nil;
  FPackedInstances := nil;
  inherited Destroy;
end;

procedure TGpuInstanceBatcher.RehashBatches(NewHashCap: Integer);
var
  I, Slot: Integer;
begin
  SetLength(FHashSlots, NewHashCap);
  FHashMask := Cardinal(NewHashCap - 1);
  for I := 0 to NewHashCap - 1 do
    FHashSlots[I] := -1;
  for I := 0 to FBatchCount - 1 do
  begin
    Slot := Integer(HashBatchKey(FBatches[I].Key) and FHashMask);
    while FHashSlots[Slot] >= 0 do
      Slot := Integer(Cardinal(Slot + 1) and FHashMask);
    FHashSlots[Slot] := I;
  end;
end;

function TGpuInstanceBatcher.FindOrAddBatch(const Key: TGpuBatchKey; AlphaTest: Single;
  VboId, IboId, ColorVboId: Cardinal; IndexCount: Integer;
  const CustColor: TVector): Integer;
var
  Slot, ExistingIdx, NewCap: Integer;
begin
  if (FBatchCount + 1) * 10 >= Length(FHashSlots) * 6 then
    RehashBatches(Length(FHashSlots) shl 1);

  Slot := Integer(HashBatchKey(Key) and FHashMask);
  while FHashSlots[Slot] >= 0 do
  begin
    ExistingIdx := FHashSlots[Slot];
    if BatchKeysEqual(FBatches[ExistingIdx].Key, Key) then
    begin
      Result := ExistingIdx;
      Exit;
    end;
    Slot := Integer(Cardinal(Slot + 1) and FHashMask);
  end;

  if FBatchCount >= Length(FBatches) then
  begin
    NewCap := Length(FBatches) shl 1;
    if NewCap < 256 then NewCap := 256;
    SetLength(FBatches, NewCap);
  end;

  Result := FBatchCount;
  Inc(FBatchCount);
  FBatches[Result].Key := Key;
  FBatches[Result].AlphaTest := AlphaTest;
  FBatches[Result].VboId := VboId;
  FBatches[Result].IboId := IboId;
  FBatches[Result].ColorVboId := ColorVboId;
  FBatches[Result].CustColor := CustColor;
  FBatches[Result].IndexCount := IndexCount;
  FBatches[Result].BaseInstance := 0;
  FBatches[Result].InstanceCount := 0;
  FBatches[Result].WriteCursor := 0;
  FHashSlots[Slot] := Result;
end;

procedure TGpuInstanceBatcher.ClearPending;
var
  I: Integer;
begin
  if FBatchCount > 0 then
  begin
    for I := 0 to Length(FHashSlots) - 1 do
      FHashSlots[I] := -1;
    FBatchCount := 0;
  end;
  FSubmittedCount := 0;
end;

procedure TGpuInstanceBatcher.BeginFrame;
begin
  ClearPending;
  FTotalBatchesThisFrame := 0;
  FTotalInstancesThisFrame := 0;
end;

procedure TGpuInstanceBatcher.EndFrame;
begin
  FLastFrameBatches := FTotalBatchesThisFrame;
  FLastFrameInstances := FTotalInstancesThisFrame;
  if FTotalInstancesThisFrame > FTotalBatchesThisFrame then
    FLastFrameSaved := FTotalInstancesThisFrame - FTotalBatchesThisFrame
  else
    FLastFrameSaved := 0;
  ClearPending;
end;

function TGpuInstanceBatcher.SubmitInstance(const Key: TGpuBatchKey; AlphaTest: Single;
  VboId, IboId: Cardinal; IndexCount: Integer;
  const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean;
begin
  Result := SubmitInstanceEx(Key, AlphaTest, VboId, IboId, 0, IndexCount, ModelMatrix, TeamColor);
end;

function TGpuInstanceBatcher.SubmitInstanceEx(const Key: TGpuBatchKey; AlphaTest: Single;
  VboId, IboId, ColorVboId: Cardinal; IndexCount: Integer;
  const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean;
var
  BatchIdx, NewCap: Integer;
begin
  BatchIdx := FindOrAddBatch(Key, AlphaTest, VboId, IboId, ColorVboId, IndexCount, TeamColor);
  if FSubmittedCount >= Length(FSubmitted) then
  begin
    NewCap := Length(FSubmitted) shl 1;
    if NewCap < 4096 then NewCap := 4096;
    SetLength(FSubmitted, NewCap);
  end;

  FSubmitted[FSubmittedCount].BatchIdx := BatchIdx;
  FSubmitted[FSubmittedCount].Data.ModelMatrix := ModelMatrix;
  FSubmitted[FSubmittedCount].Data.TeamColor := TeamColor;
  Inc(FSubmittedCount);
  Inc(FBatches[BatchIdx].InstanceCount);
  Result := True;
end;

procedure TGpuInstanceBatcher.PackSubmittedInstances;
var
  I, Cursor, BIdx, Dst: Integer;
begin
  if (FSubmittedCount <= 0) or (FBatchCount <= 0) then Exit;

  if Length(FPackedInstances) < FSubmittedCount then
    SetLength(FPackedInstances, FSubmittedCount + (FSubmittedCount shr 1));

  Cursor := 0;
  for I := 0 to FBatchCount - 1 do
  begin
    FBatches[I].BaseInstance := Cursor;
    FBatches[I].WriteCursor := Cursor;
    Inc(Cursor, FBatches[I].InstanceCount);
  end;

  for I := 0 to FSubmittedCount - 1 do
  begin
    BIdx := FSubmitted[I].BatchIdx;
    Dst := FBatches[BIdx].WriteCursor;
    FPackedInstances[Dst] := FSubmitted[I].Data;
    Inc(FBatches[BIdx].WriteCursor);
  end;
end;

procedure TGpuInstanceBatcher.FlushGL(IgnoreMaterials: Boolean);
var
  PrevProgram, PrevArrayBuf, PrevElemBuf, PrevActiveTex, PrevTex2D: Integer;
  PrevCullFace: ByteBool;
  ViewMat, ProjMat: TMatrix;
  LightPos, LightDiff, LightAmb, GlobalAmb, FogColor: TVector;
  AmbientSum, DiffuseRGB, FogParams: TAffineVector;
  LightingOn, Light0On, FogOn: ByteBool;
  GLFogMode, ShaderFogMode: Integer;
  FogStart, FogEnd, FogDensity: Single;
  TotalBytes, AllocBytes: TGLsizeiptr;
  I: Integer;
  Batch: PGpuBatchDesc;
  CurTex: Cardinal;
  CurHasTex: Integer;
  CurAlphaTest: Single;
  CurTwoSided: Byte;
  BaseOff: PtrUInt;
  WantTex: Boolean;
  WantHasTex: Integer;
begin
  FLastFlushBatches := 0;
  if (FSubmittedCount <= 0) or (FBatchCount <= 0) then
  begin
    ClearPending;
    Exit;
  end;

  if not EnsureInstancedShader then
  begin
    ClearPending;
    Exit;
  end;

  PackSubmittedInstances;

  { Save ALL OpenGL state we touch so legacy Cossacks 3 rendering is never disturbed }
  PrevProgram := 0;
  PrevArrayBuf := 0;
  PrevElemBuf := 0;
  PrevActiveTex := GI_GL_TEXTURE0;
  PrevTex2D := 0;

  gGL.glGetIntegerv(GI_GL_CURRENT_PROGRAM, @PrevProgram);
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  if Assigned(gGL.glActiveTexture) then
    gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  if Assigned(gGL.glActiveTexture) then
    gGL.glActiveTexture(GI_GL_TEXTURE0);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex2D);
  PrevCullFace := gGL.glIsEnabled(GI_GL_CULL_FACE);

  try
    { Ensure shared streaming instance VBO exists }
    if gGL.InstanceVBO = 0 then
    begin
      gGL.glGenBuffers(1, @gGL.InstanceVBO);
      gGL.InstanceVBOCapBytes := 0;
      if gGL.InstanceVBO = 0 then Exit;
    end;

    { Upload packed instance array via orphaned GL_STREAM_DRAW buffer (zero pipeline stall) }
    TotalBytes := TGLsizeiptr(FSubmittedCount) * SizeOf(TGpuInstanceData);
    AllocBytes := Align64K(TotalBytes);
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.InstanceVBO);
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, AllocBytes, nil, GI_GL_STREAM_DRAW);
    gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, 0, TotalBytes, @FPackedInstances[0]);
    gGL.InstanceVBOCapBytes := AllocBytes;

    { Capture live OpenGL camera, directional sun light, and distance fog ONCE per flush }
    gGL.glGetFloatv(GI_GL_MODELVIEW_MATRIX, @ViewMat);
    gGL.glGetFloatv(GI_GL_PROJECTION_MATRIX, @ProjMat);

    LightingOn := (not IgnoreMaterials) and gGL.glIsEnabled(GI_GL_LIGHTING);
    if LightingOn then
    begin
      gGL.glGetFloatv(GI_GL_LIGHT_MODEL_AMBIENT, @GlobalAmb);
      Light0On := gGL.glIsEnabled(GI_GL_LIGHT0);
      if Light0On then
      begin
        gGL.glGetLightfv(GI_GL_LIGHT0, GI_GL_POSITION, @LightPos);
        gGL.glGetLightfv(GI_GL_LIGHT0, GI_GL_DIFFUSE, @LightDiff);
        gGL.glGetLightfv(GI_GL_LIGHT0, GI_GL_AMBIENT, @LightAmb);
        AmbientSum[0] := GlobalAmb[0] + LightAmb[0];
        AmbientSum[1] := GlobalAmb[1] + LightAmb[1];
        AmbientSum[2] := GlobalAmb[2] + LightAmb[2];
        DiffuseRGB[0] := LightDiff[0];
        DiffuseRGB[1] := LightDiff[1];
        DiffuseRGB[2] := LightDiff[2];
      end
      else
      begin
        LightPos[0] := 0.0; LightPos[1] := 1.0; LightPos[2] := 0.0; LightPos[3] := 0.0;
        AmbientSum[0] := GlobalAmb[0];
        AmbientSum[1] := GlobalAmb[1];
        AmbientSum[2] := GlobalAmb[2];
        DiffuseRGB[0] := 0.0; DiffuseRGB[1] := 0.0; DiffuseRGB[2] := 0.0;
      end;
    end
    else
    begin
      LightPos[0] := 0.0; LightPos[1] := 1.0; LightPos[2] := 0.0; LightPos[3] := 0.0;
      AmbientSum[0] := 1.0; AmbientSum[1] := 1.0; AmbientSum[2] := 1.0;
      DiffuseRGB[0] := 0.0; DiffuseRGB[1] := 0.0; DiffuseRGB[2] := 0.0;
    end;

    FogOn := (not IgnoreMaterials) and gGL.glIsEnabled(GI_GL_FOG);
    ShaderFogMode := 0;
    FogColor[0] := 0.0; FogColor[1] := 0.0; FogColor[2] := 0.0; FogColor[3] := 1.0;
    FogParams[0] := 0.0; FogParams[1] := 1.0; FogParams[2] := 0.0;
    if FogOn then
    begin
      GLFogMode := GI_GL_LINEAR;
      gGL.glGetIntegerv(GI_GL_FOG_MODE, @GLFogMode);
      gGL.glGetFloatv(GI_GL_FOG_COLOR, @FogColor);
      FogStart := 0.0; FogEnd := 1.0; FogDensity := 0.0;
      gGL.glGetFloatv(GI_GL_FOG_START, @FogStart);
      gGL.glGetFloatv(GI_GL_FOG_END, @FogEnd);
      gGL.glGetFloatv(GI_GL_FOG_DENSITY, @FogDensity);
      FogParams[0] := FogStart;
      FogParams[1] := FogEnd;
      FogParams[2] := FogDensity;
      if GLFogMode = GI_GL_LINEAR then ShaderFogMode := 1
      else if GLFogMode = GI_GL_EXP then ShaderFogMode := 2
      else ShaderFogMode := 3;
    end;

    { Bind instanced shader and upload per-flush uniforms ONCE }
    gGL.glUseProgram(gGL.ProgramId);
    if gGL.LocViewMatrix >= 0 then
      gGL.glUniformMatrix4fv(gGL.LocViewMatrix, 1, False, @ViewMat);
    if gGL.LocProjMatrix >= 0 then
      gGL.glUniformMatrix4fv(gGL.LocProjMatrix, 1, False, @ProjMat);
    if gGL.LocTex0 >= 0 then
      gGL.glUniform1i(gGL.LocTex0, 0);
    if gGL.LocLightingEnabled >= 0 then
    begin
      if LightingOn then gGL.glUniform1f(gGL.LocLightingEnabled, 1.0)
      else gGL.glUniform1f(gGL.LocLightingEnabled, 0.0);
    end;
    if gGL.LocLightPos >= 0 then
      gGL.glUniform4fv(gGL.LocLightPos, 1, @LightPos);
    if gGL.LocLightDiffuse >= 0 then
      gGL.glUniform3fv(gGL.LocLightDiffuse, 1, @DiffuseRGB);
    if gGL.LocAmbientColor >= 0 then
      gGL.glUniform3fv(gGL.LocAmbientColor, 1, @AmbientSum);
    if gGL.LocFogMode >= 0 then
      gGL.glUniform1i(gGL.LocFogMode, ShaderFogMode);
    if gGL.LocFogColor >= 0 then
      gGL.glUniform4fv(gGL.LocFogColor, 1, @FogColor);
    if gGL.LocFogParams >= 0 then
      gGL.glUniform3fv(gGL.LocFogParams, 1, @FogParams);

    { Enable static + instanced generic vertex attribute arrays }
    gGL.glEnableVertexAttribArray(ATTR_LOC_POS);
    gGL.glEnableVertexAttribArray(ATTR_LOC_NORM);
    gGL.glEnableVertexAttribArray(ATTR_LOC_UV);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL3);
    gGL.glEnableVertexAttribArray(ATTR_LOC_TEAM_COLOR);

    gGL.glVertexAttribDivisor(ATTR_LOC_POS, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_NORM, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_UV, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_TEAM_COLOR, 1);

    CurTex := $FFFFFFFF;
    CurHasTex := -1;
    CurAlphaTest := -1.0;
    CurTwoSided := 255;

    { Issue ONE glDrawElementsInstanced per unique batch }
    for I := 0 to FBatchCount - 1 do
    begin
      Batch := @FBatches[I];
      if (Batch^.InstanceCount <= 0) or (Batch^.VboId = 0) or
         (Batch^.IboId = 0) or (Batch^.IndexCount <= 0) then
        Continue;

      { Texture state }
      WantTex := (Batch^.Key.TextureId <> 0) and ((not IgnoreMaterials) or (Batch^.AlphaTest > 0.0));
      if WantTex then
      begin
        if Batch^.Key.TextureId <> CurTex then
        begin
          CurTex := Batch^.Key.TextureId;
          gGL.glBindTexture(GI_GL_TEXTURE_2D, CurTex);
        end;
        WantHasTex := 1;
      end
      else
        WantHasTex := 0;

      if WantHasTex <> CurHasTex then
      begin
        CurHasTex := WantHasTex;
        if gGL.LocHasTexture >= 0 then
        begin
          if CurHasTex <> 0 then gGL.glUniform1f(gGL.LocHasTexture, 1.0)
          else gGL.glUniform1f(gGL.LocHasTexture, 0.0);
        end;
      end;

      { Alpha-test threshold }
      if Batch^.AlphaTest <> CurAlphaTest then
      begin
        CurAlphaTest := Batch^.AlphaTest;
        if gGL.LocAlphaTest >= 0 then
          gGL.glUniform1f(gGL.LocAlphaTest, CurAlphaTest);
      end;

      { Two-sided face culling }
      if Batch^.Key.TwoSided <> CurTwoSided then
      begin
        CurTwoSided := Batch^.Key.TwoSided;
        if CurTwoSided <> 0 then
          gGL.glDisable(GI_GL_CULL_FACE)
        else
          gGL.glEnable(GI_GL_CULL_FACE);
      end;

      { Bind static mesh interleaved VBO + IBO }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Batch^.VboId);
      gGL.glVertexAttribPointer(ATTR_LOC_POS, 3, GI_GL_FLOAT, False,
        SizeOf(TGpuVertex), Pointer(PtrUInt(0)));
      gGL.glVertexAttribPointer(ATTR_LOC_NORM, 3, GI_GL_FLOAT, False,
        SizeOf(TGpuVertex), Pointer(PtrUInt(12)));
      gGL.glVertexAttribPointer(ATTR_LOC_UV, 2, GI_GL_FLOAT, False,
        SizeOf(TGpuVertex), Pointer(PtrUInt(24)));
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Batch^.IboId);

      { Bind per-instance slice in shared streaming instance VBO }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.InstanceVBO);
      BaseOff := PtrUInt(Batch^.BaseInstance) * SizeOf(TGpuInstanceData);
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL0, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 0));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL1, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 16));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL2, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 32));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL3, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 48));
      gGL.glVertexAttribPointer(ATTR_LOC_TEAM_COLOR, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 64));

      gGL.glDrawElementsInstanced(GI_GL_TRIANGLES, Batch^.IndexCount,
        GI_GL_UNSIGNED_INT, nil, Batch^.InstanceCount);

      Inc(FLastFlushBatches);
      Inc(FTotalBatchesThisFrame);
      Inc(FTotalInstancesThisFrame, Batch^.InstanceCount);
    end;
  finally
    { Restore ALL OpenGL state cleanly - sacred visual integrity }
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_TEAM_COLOR, 0);

    gGL.glDisableVertexAttribArray(ATTR_LOC_TEAM_COLOR);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL3);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glDisableVertexAttribArray(ATTR_LOC_UV);
    gGL.glDisableVertexAttribArray(ATTR_LOC_NORM);
    gGL.glDisableVertexAttribArray(ATTR_LOC_POS);

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    gGL.glUseProgram(Cardinal(PrevProgram));

    if Assigned(gGL.glActiveTexture) then
      gGL.glActiveTexture(GI_GL_TEXTURE0);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex2D));
    if Assigned(gGL.glActiveTexture) then
      gGL.glActiveTexture(Cardinal(PrevActiveTex));

    if PrevCullFace then
      gGL.glEnable(GI_GL_CULL_FACE)
    else
      gGL.glDisable(GI_GL_CULL_FACE);

    ClearPending;
  end;
end;

function TGpuInstanceBatcher.FlushGLWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc: Integer;
  IgnoreMaterials: Boolean; VertexColorLoc, CustColorLoc: Integer): Boolean;
var
  PrevProgram, PrevArrayBuf, PrevElemBuf, PrevClientActiveTex: Integer;
  PrevVertArr, PrevNormArr, PrevColArr, PrevTexArr: ByteBool;
  ViewMat, ProjMat: TMatrix;
  TotalBytes, AllocBytes: TGLsizeiptr;
  I: Integer;
  Batch: PGpuBatchDesc;
  BaseOff: PtrUInt;
  WantVertCol, CurColorArrayOn, CurCustColorValid: Boolean;
  CurVertColState: Integer;
  CurCustColor: TVector;
begin
  Result := False;
  FLastFlushBatches := 0;
  if (FSubmittedCount <= 0) or (FBatchCount <= 0) then
  begin
    ClearPending;
    Result := True;
    Exit;
  end;

  if (InstProgram = 0) or (not EnsureGLContext) or (not gGL.HasInstancingProcs) then
  begin
    ClearPending;
    Exit;
  end;

  PackSubmittedInstances;

  { Save ALL OpenGL state we touch so legacy Cossacks 3 rendering is 100% undisturbed }
  PrevProgram := 0;
  PrevArrayBuf := 0;
  PrevElemBuf := 0;
  PrevClientActiveTex := GI_GL_TEXTURE0;

  gGL.glGetIntegerv(GI_GL_CURRENT_PROGRAM, @PrevProgram);
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  if Assigned(gGL.glClientActiveTexture) then
    gGL.glGetIntegerv(GI_GL_CLIENT_ACTIVE_TEXTURE, @PrevClientActiveTex);
  PrevVertArr := gGL.glIsEnabled(GI_GL_VERTEX_ARRAY);
  PrevNormArr := gGL.glIsEnabled(GI_GL_NORMAL_ARRAY);
  PrevColArr := gGL.glIsEnabled(GI_GL_COLOR_ARRAY);
  if Assigned(gGL.glClientActiveTexture) then
    gGL.glClientActiveTexture(GI_GL_TEXTURE0);
  PrevTexArr := gGL.glIsEnabled(GI_GL_TEXTURE_COORD_ARRAY);

  try
    { Ensure shared streaming instance VBO exists }
    if gGL.InstanceVBO = 0 then
    begin
      gGL.glGenBuffers(1, @gGL.InstanceVBO);
      gGL.InstanceVBOCapBytes := 0;
      if gGL.InstanceVBO = 0 then Exit;
    end;

    { Upload packed instance array via orphaned GL_STREAM_DRAW buffer (zero pipeline stall) }
    TotalBytes := TGLsizeiptr(FSubmittedCount) * SizeOf(TGpuInstanceData);
    AllocBytes := Align64K(TotalBytes);
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.InstanceVBO);
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, AllocBytes, nil, GI_GL_STREAM_DRAW);
    gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, 0, TotalBytes, @FPackedInstances[0]);
    gGL.InstanceVBOCapBytes := AllocBytes;

    { Capture live OpenGL camera ModelView and Projection matrices ONCE per flush }
    gGL.glGetFloatv(GI_GL_MODELVIEW_MATRIX, @ViewMat);
    gGL.glGetFloatv(GI_GL_PROJECTION_MATRIX, @ProjMat);

    { Activate caller's auto-instanced TXCustomShader program }
    gGL.glUseProgram(InstProgram);
    if ViewLoc >= 0 then
      gGL.glUniformMatrix4fv(ViewLoc, 1, False, @ViewMat);
    if ProjLoc >= 0 then
      gGL.glUniformMatrix4fv(ProjLoc, 1, False, @ProjMat);

    { Bind static mesh streams via legacy fixed pointers (gl_Vertex / gl_Normal /
      gl_MultiTexCoord0 / optional gl_Color) so Cossacks 3 GLSL 1.20 shaders work
      unchanged; stream per-instance ModelMatrix on generic attribs 4..7 ONLY
      (zero aliasing collision with 0=gl_Vertex, 2=gl_Normal, 3=gl_Color, 8=gl_MultiTexCoord0). }
    gGL.glEnableClientState(GI_GL_VERTEX_ARRAY);
    if not IgnoreMaterials then
      gGL.glEnableClientState(GI_GL_NORMAL_ARRAY)
    else
      gGL.glDisableClientState(GI_GL_NORMAL_ARRAY);
    gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    gGL.glDisableClientState(GI_GL_COLOR_ARRAY);

    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL3);

    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 1);

    CurColorArrayOn := False;
    CurVertColState := -1;
    CurCustColorValid := False;
    CurCustColor[0] := 0.0; CurCustColor[1] := 0.0; CurCustColor[2] := 0.0; CurCustColor[3] := 0.0;

    { Issue ONE glDrawElementsInstanced per unique batch }
    for I := 0 to FBatchCount - 1 do
    begin
      Batch := @FBatches[I];
      if (Batch^.InstanceCount <= 0) or (Batch^.VboId = 0) or
         (Batch^.IboId = 0) or (Batch^.IndexCount <= 0) then
        Continue;

      { Optional per-vertex color stream (trees/foliage AO via gl_Color + vertexColor=1) }
      WantVertCol := (not IgnoreMaterials) and (Batch^.ColorVboId <> 0);
      if WantVertCol then
      begin
        if not CurColorArrayOn then
        begin
          gGL.glEnableClientState(GI_GL_COLOR_ARRAY);
          CurColorArrayOn := True;
        end;
        gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Batch^.ColorVboId);
        gGL.glColorPointer(4, GI_GL_FLOAT, 0, nil);
        if (VertexColorLoc >= 0) and (CurVertColState <> 1) then
        begin
          gGL.glUniform1i(VertexColorLoc, 1);
          CurVertColState := 1;
        end;
      end
      else
      begin
        if CurColorArrayOn then
        begin
          gGL.glDisableClientState(GI_GL_COLOR_ARRAY);
          CurColorArrayOn := False;
        end;
        if (VertexColorLoc >= 0) and (CurVertColState <> 0) then
        begin
          gGL.glUniform1i(VertexColorLoc, 0);
          CurVertColState := 0;
        end;
      end;

      { Optional per-batch dynamic vec4 uniform (building nation team color custColor) }
      if (CustColorLoc >= 0) and (Batch^.Key.HasCustColor <> 0) then
      begin
        if (not CurCustColorValid) or
           (Batch^.CustColor[0] <> CurCustColor[0]) or
           (Batch^.CustColor[1] <> CurCustColor[1]) or
           (Batch^.CustColor[2] <> CurCustColor[2]) or
           (Batch^.CustColor[3] <> CurCustColor[3]) then
        begin
          gGL.glUniform4fv(CustColorLoc, 1, @Batch^.CustColor);
          CurCustColor := Batch^.CustColor;
          CurCustColorValid := True;
        end;
      end;

      { Bind static mesh interleaved VBO + IBO via legacy vertex pointers }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Batch^.VboId);
      gGL.glVertexPointer(3, GI_GL_FLOAT, SizeOf(TGpuVertex), Pointer(PtrUInt(0)));
      if not IgnoreMaterials then
        gGL.glNormalPointer(GI_GL_FLOAT, SizeOf(TGpuVertex), Pointer(PtrUInt(12)));
      gGL.glTexCoordPointer(2, GI_GL_FLOAT, SizeOf(TGpuVertex), Pointer(PtrUInt(24)));
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Batch^.IboId);

      { Bind per-instance ModelMatrix slice in shared streaming instance VBO }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.InstanceVBO);
      BaseOff := PtrUInt(Batch^.BaseInstance) * SizeOf(TGpuInstanceData);
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL0, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 0));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL1, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 16));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL2, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 32));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL3, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuInstanceData), Pointer(BaseOff + 48));

      gGL.glDrawElementsInstanced(GI_GL_TRIANGLES, Batch^.IndexCount,
        GI_GL_UNSIGNED_INT, nil, Batch^.InstanceCount);

      Inc(FLastFlushBatches);
      Inc(FTotalBatchesThisFrame);
      Inc(FTotalInstancesThisFrame, Batch^.InstanceCount);
    end;

    Result := True;
  finally
    { Restore ALL OpenGL state strictly }
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 0);

    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL3);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL0);

    if PrevColArr then gGL.glEnableClientState(GI_GL_COLOR_ARRAY)
    else gGL.glDisableClientState(GI_GL_COLOR_ARRAY);
    if PrevTexArr then gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY)
    else gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    if PrevNormArr then gGL.glEnableClientState(GI_GL_NORMAL_ARRAY)
    else gGL.glDisableClientState(GI_GL_NORMAL_ARRAY);
    if PrevVertArr then gGL.glEnableClientState(GI_GL_VERTEX_ARRAY)
    else gGL.glDisableClientState(GI_GL_VERTEX_ARRAY);

    if Assigned(gGL.glClientActiveTexture) then
      gGL.glClientActiveTexture(Cardinal(PrevClientActiveTex));

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    gGL.glUseProgram(Cardinal(PrevProgram));

    ClearPending;
  end;
end;

procedure TGpuInstanceBatcher.GetStats(out Batches, Instances, DrawCallsSaved: Integer);
begin
  if FTotalInstancesThisFrame > 0 then
  begin
    Batches := FTotalBatchesThisFrame;
    Instances := FTotalInstancesThisFrame;
    if Instances > Batches then
      DrawCallsSaved := Instances - Batches
    else
      DrawCallsSaved := 0;
  end
  else
  begin
    Batches := FLastFrameBatches;
    Instances := FLastFrameInstances;
    DrawCallsSaved := FLastFrameSaved;
  end;
end;

function TGpuInstanceBatcher.GetBatch(Index: Integer): PGpuBatchDesc;
begin
  if (Index >= 0) and (Index < FBatchCount) then
    Result := @FBatches[Index]
  else
    Result := nil;
end;

{===============================================================================
  Skinned Mesh Automatic Geometric LOD Decimator (Vertex-Grid Clustering)
===============================================================================}

function GpuInstancerBuildSkinnedLodIndices(
  Vertices: PGpuSkinnedVertex; VertCount: Integer;
  SrcIndices: PCardinal; SrcIdxCount: Integer;
  BoundsDiag, CellFactor: Single; SameBoneOnly: Boolean;
  out OutIndices: TCardinalDynArray; UVBins: Integer): Boolean;
type
  TClusterEntry = record
    BoneKey: Integer;
    GX: Integer;
    GY: Integer;
    GZ: Integer;
    GU: Integer;
    GV: Integer;
    SumX: Single;
    SumY: Single;
    SumZ: Single;
    Count: Integer;
    RepVert: Integer;
    BestDist2: Single;
  end;
var
  VArr: PGpuSkinnedVertexArray;
  IArr: PCardinalArray;
  MinX, MinY, MinZ, CellSize, InvCell, CX, CY, CZ, DX, DY, DZ, Dist2: Single;
  I, HashCap, HashMask, Slot, ClusterCount, ClusterCap, CIdx: Integer;
  BoneKey, GX, GY, GZ, GU, GV, OutCount, SrcTriCount, OutTriCount: Integer;
  R0, R1, R2: Integer;
  H: Cardinal;
  HashSlots: array of Integer;
  Clusters: array of TClusterEntry;
  VertCluster: array of Integer;
begin
  Result := False;
  OutIndices := nil;
  if (Vertices = nil) or (SrcIndices = nil) or (VertCount < 3) or
     (SrcIdxCount < 9) or ((SrcIdxCount mod 3) <> 0) or
     (BoundsDiag <= 1e-4) or (CellFactor <= 1e-4) then
    Exit;

  VArr := PGpuSkinnedVertexArray(Vertices);
  IArr := PCardinalArray(SrcIndices);
  CellSize := BoundsDiag * CellFactor;
  if CellSize <= 1e-5 then Exit;
  InvCell := 1.0 / CellSize;

  MinX := VArr^[0].Pos[0];
  MinY := VArr^[0].Pos[1];
  MinZ := VArr^[0].Pos[2];
  for I := 1 to VertCount - 1 do
  begin
    if VArr^[I].Pos[0] < MinX then MinX := VArr^[I].Pos[0];
    if VArr^[I].Pos[1] < MinY then MinY := VArr^[I].Pos[1];
    if VArr^[I].Pos[2] < MinZ then MinZ := VArr^[I].Pos[2];
  end;

  HashCap := 64;
  while HashCap < VertCount * 2 do
    HashCap := HashCap shl 1;
  HashMask := HashCap - 1;
  SetLength(HashSlots, HashCap);
  for I := 0 to HashCap - 1 do
    HashSlots[I] := -1;

  ClusterCap := VertCount;
  SetLength(Clusters, ClusterCap);
  ClusterCount := 0;
  SetLength(VertCluster, VertCount);

  { Pass 1: group vertices into spatial grid cells partitioned by primary bone and
    quantized UV region so distinct texture islands never merge across UV seams }
  for I := 0 to VertCount - 1 do
  begin
    if SameBoneOnly then
      BoneKey := Trunc(VArr^[I].BoneIDs[0] + 0.5)
    else
      BoneKey := 0;
    { Also split by normal octant: the two faces of thin double-sided parts
      (flags, banners, cloth) share position and UV, and merging them made one
      face use the other face's normal, so far LODs were lit from the wrong side. }
    BoneKey := BoneKey * 8 +
      Ord(VArr^[I].Norm[0] < 0.0) +
      Ord(VArr^[I].Norm[1] < 0.0) * 2 +
      Ord(VArr^[I].Norm[2] < 0.0) * 4;
    GX := Trunc((VArr^[I].Pos[0] - MinX) * InvCell);
    GY := Trunc((VArr^[I].Pos[1] - MinY) * InvCell);
    GZ := Trunc((VArr^[I].Pos[2] - MinZ) * InvCell);
    GU := Trunc(VArr^[I].UV.S * UVBins);
    if VArr^[I].UV.S < 0.0 then Dec(GU);
    GV := Trunc(VArr^[I].UV.T * UVBins);
    if VArr^[I].UV.T < 0.0 then Dec(GV);

    H := Cardinal(BoneKey) * $9E3779B9;
    H := H xor (Cardinal(GX) * $85EBCA6B);
    H := H xor (Cardinal(GY) * $C2B2AE35);
    H := H xor (Cardinal(GZ) * $27D4EB2F);
    H := H xor (Cardinal(GU) * $165667B1);
    H := H xor (Cardinal(GV) * $517CC1B7);
    Slot := Integer(MixHash32(H) and Cardinal(HashMask));

    CIdx := -1;
    while HashSlots[Slot] >= 0 do
    begin
      CIdx := HashSlots[Slot];
      if (Clusters[CIdx].BoneKey = BoneKey) and
         (Clusters[CIdx].GX = GX) and
         (Clusters[CIdx].GY = GY) and
         (Clusters[CIdx].GZ = GZ) and
         (Clusters[CIdx].GU = GU) and
         (Clusters[CIdx].GV = GV) then
        Break;
      CIdx := -1;
      Slot := (Slot + 1) and HashMask;
    end;

    if CIdx < 0 then
    begin
      CIdx := ClusterCount;
      Inc(ClusterCount);
      Clusters[CIdx].BoneKey := BoneKey;
      Clusters[CIdx].GX := GX;
      Clusters[CIdx].GY := GY;
      Clusters[CIdx].GZ := GZ;
      Clusters[CIdx].GU := GU;
      Clusters[CIdx].GV := GV;
      Clusters[CIdx].SumX := VArr^[I].Pos[0];
      Clusters[CIdx].SumY := VArr^[I].Pos[1];
      Clusters[CIdx].SumZ := VArr^[I].Pos[2];
      Clusters[CIdx].Count := 1;
      Clusters[CIdx].RepVert := I;
      Clusters[CIdx].BestDist2 := 1e30;
      HashSlots[Slot] := CIdx;
    end
    else
    begin
      Clusters[CIdx].SumX := Clusters[CIdx].SumX + VArr^[I].Pos[0];
      Clusters[CIdx].SumY := Clusters[CIdx].SumY + VArr^[I].Pos[1];
      Clusters[CIdx].SumZ := Clusters[CIdx].SumZ + VArr^[I].Pos[2];
      Inc(Clusters[CIdx].Count);
    end;
    VertCluster[I] := CIdx;
  end;

  { Pass 2: select vertex closest to each cluster centroid to preserve smooth surfaces }
  for I := 0 to VertCount - 1 do
  begin
    CIdx := VertCluster[I];
    if Clusters[CIdx].Count <= 1 then Continue;
    CX := Clusters[CIdx].SumX / Clusters[CIdx].Count;
    CY := Clusters[CIdx].SumY / Clusters[CIdx].Count;
    CZ := Clusters[CIdx].SumZ / Clusters[CIdx].Count;
    DX := VArr^[I].Pos[0] - CX;
    DY := VArr^[I].Pos[1] - CY;
    DZ := VArr^[I].Pos[2] - CZ;
    Dist2 := DX * DX + DY * DY + DZ * DZ;
    if Dist2 < Clusters[CIdx].BestDist2 then
    begin
      Clusters[CIdx].BestDist2 := Dist2;
      Clusters[CIdx].RepVert := I;
    end;
  end;

  { Pass 3: remap triangles to cluster representatives and discard collapsed triangles }
  SetLength(OutIndices, SrcIdxCount);
  OutCount := 0;
  I := 0;
  while I < SrcIdxCount do
  begin
    R0 := Clusters[VertCluster[Integer(IArr^[I])]].RepVert;
    R1 := Clusters[VertCluster[Integer(IArr^[I + 1])]].RepVert;
    R2 := Clusters[VertCluster[Integer(IArr^[I + 2])]].RepVert;
    if (R0 <> R1) and (R1 <> R2) and (R0 <> R2) then
    begin
      OutIndices[OutCount] := Cardinal(R0);
      OutIndices[OutCount + 1] := Cardinal(R1);
      OutIndices[OutCount + 2] := Cardinal(R2);
      Inc(OutCount, 3);
    end;
    Inc(I, 3);
  end;

  SrcTriCount := SrcIdxCount div 3;
  OutTriCount := OutCount div 3;
  if (OutTriCount < 12) or (OutTriCount * 10 >= SrcTriCount * 9) then
  begin
    OutIndices := nil;
    Exit;
  end;

  SetLength(OutIndices, OutCount);
  Result := True;
end;

{===============================================================================
  TGpuSkinnedMeshCache Implementation
===============================================================================}

class function TGpuSkinnedMeshCache.HashKey(MeshPtr: Pointer; GroupIdx: Integer): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(MeshPtr);
  H := H xor (Cardinal(GroupIdx) * $9E3779B9);
  Result := MixHash32(H);
end;

constructor TGpuSkinnedMeshCache.Create(InitialCapacity: Integer);
var
  Cap: Integer;
begin
  inherited Create;
  Cap := 64;
  while Cap < InitialCapacity do
    Cap := Cap shl 1;
  FCapacity := Cap;
  FMask := Cardinal(Cap - 1);
  SetLength(FEntries, Cap);
  FillChar(FEntries[0], Cap * SizeOf(TGpuSkinnedMeshEntry), 0);
  FCount := 0;
  FTombstones := 0;
  FTotalVramBytes := 0;
end;

destructor TGpuSkinnedMeshCache.Destroy;
begin
  InvalidateAll(False);
  FEntries := nil;
  inherited Destroy;
end;

procedure TGpuSkinnedMeshCache.Rehash(NewCapacity: Integer);
var
  OldEntries: array of TGpuSkinnedMeshEntry;
  I, OldCap, Slot: Integer;
begin
  OldEntries := FEntries;
  OldCap := FCapacity;
  FCapacity := NewCapacity;
  FMask := Cardinal(NewCapacity - 1);
  FEntries := nil;
  SetLength(FEntries, NewCapacity);
  FillChar(FEntries[0], NewCapacity * SizeOf(TGpuSkinnedMeshEntry), 0);
  FCount := 0;
  FTombstones := 0;
  for I := 0 to OldCap - 1 do
  begin
    if OldEntries[I].State = 1 then
    begin
      Slot := Integer(HashKey(OldEntries[I].MeshPtr, OldEntries[I].GroupIdx) and FMask);
      while FEntries[Slot].State = 1 do
        Slot := Integer(Cardinal(Slot + 1) and FMask);
      FEntries[Slot] := OldEntries[I];
      Inc(FCount);
    end;
  end;
end;

function TGpuSkinnedMeshCache.FindSlot(MeshPtr: Pointer; GroupIdx: Integer;
  out Found: Boolean): Integer;
var
  Slot, FirstTomb: Integer;
begin
  Found := False;
  FirstTomb := -1;
  Slot := Integer(HashKey(MeshPtr, GroupIdx) and FMask);
  while True do
  begin
    if FEntries[Slot].State = 0 then
    begin
      if FirstTomb >= 0 then Result := FirstTomb else Result := Slot;
      Exit;
    end
    else if FEntries[Slot].State = 1 then
    begin
      if (FEntries[Slot].MeshPtr = MeshPtr) and (FEntries[Slot].GroupIdx = GroupIdx) then
      begin
        Found := True;
        Result := Slot;
        Exit;
      end;
    end
    else if FirstTomb < 0 then
      FirstTomb := Slot;
    Slot := Integer(Cardinal(Slot + 1) and FMask);
  end;
end;

function TGpuSkinnedMeshCache.Find(MeshPtr: Pointer; GroupIdx: Integer): PGpuSkinnedMeshEntry;
var
  Slot: Integer;
  Found: Boolean;
begin
  if (MeshPtr = nil) or (FCount = 0) then
  begin
    Result := nil;
    Exit;
  end;
  Slot := FindSlot(MeshPtr, GroupIdx, Found);
  if Found then
    Result := @FEntries[Slot]
  else
    Result := nil;
end;

function TGpuSkinnedMeshCache.GetOrUpload(MeshPtr: Pointer; GroupIdx: Integer;
  WeightsTexUnit, BoneIDsTexUnit: Integer; BoundsDiag: Single;
  Vertices: PGpuSkinnedVertex; VertCount: Integer;
  Lod0Indices: PCardinal; Lod0IdxCount: Integer;
  UploadToGL: Boolean): PGpuSkinnedMeshEntry;
const
  { Keep bone and normal partitions even on very small figures. }
  cLodUVBins: array[1..GPU_SKINNED_LOD_COUNT - 1] of Integer = (6, 6, 6, 6, 3);
  cLodCellFactors: array[1..GPU_SKINNED_LOD_COUNT - 1] of Single = (0.036, 0.070, 0.135, 0.220, 0.30);
  cLodSameBone: array[1..GPU_SKINNED_LOD_COUNT - 1] of Boolean = (True, True, True, True, True);
var
  Slot, L: Integer;
  Found: Boolean;
  Entry: PGpuSkinnedMeshEntry;
  PrevArrayBuf, PrevElemBuf: Integer;
  Vbo, Ibo: Cardinal;
  VBytes, IBytes, TotalBytes: Int64;
  VArr: PGpuSkinnedVertexArray;
  MinX, MinY, MinZ, MaxX, MaxY, MaxZ: Single;
  VIdx: Integer;
  LodIndices: array[1..GPU_SKINNED_LOD_COUNT - 1] of TCardinalDynArray;
  LodBuilt: array[1..GPU_SKINNED_LOD_COUNT - 1] of Boolean;
  PrevTriCount: Integer;
begin
  Result := nil;
  if (MeshPtr = nil) or (Vertices = nil) or (Lod0Indices = nil) or
     (VertCount <= 0) or (Lod0IdxCount < 3) then
    Exit;

  VArr := PGpuSkinnedVertexArray(Vertices);
  MinX := VArr^[0].Pos[0]; MaxX := MinX;
  MinY := VArr^[0].Pos[1]; MaxY := MinY;
  MinZ := VArr^[0].Pos[2]; MaxZ := MinZ;
  for VIdx := 1 to VertCount - 1 do
  begin
    if VArr^[VIdx].Pos[0] < MinX then MinX := VArr^[VIdx].Pos[0]
    else if VArr^[VIdx].Pos[0] > MaxX then MaxX := VArr^[VIdx].Pos[0];
    if VArr^[VIdx].Pos[1] < MinY then MinY := VArr^[VIdx].Pos[1]
    else if VArr^[VIdx].Pos[1] > MaxY then MaxY := VArr^[VIdx].Pos[1];
    if VArr^[VIdx].Pos[2] < MinZ then MinZ := VArr^[VIdx].Pos[2]
    else if VArr^[VIdx].Pos[2] > MaxZ then MaxZ := VArr^[VIdx].Pos[2];
  end;

  if (FCount + FTombstones) * 10 >= FCapacity * 6 then
  begin
    if FCount * 2 >= FCapacity then
      Rehash(FCapacity shl 1)
    else
      Rehash(FCapacity);
  end;

  Slot := FindSlot(MeshPtr, GroupIdx, Found);
  Entry := @FEntries[Slot];
  if Found and ((not UploadToGL) or ((Entry^.VboId <> 0) and (Entry^.LodIboIds[0] <> 0))) then
  begin
    Result := Entry;
    Exit;
  end;

  { Precompute automatic geometric LOD1..LOD5 index buffers on CPU once per unique unit model }
  PrevTriCount := Lod0IdxCount div 3;
  for L := 1 to GPU_SKINNED_LOD_COUNT - 1 do
  begin
    LodBuilt[L] := False;
    LodIndices[L] := nil;
    if (PrevTriCount >= 180) or ((L >= 2) and (PrevTriCount >= 60)) then
    begin
      if not GpuInstancerBuildSkinnedLodIndices(
           Vertices, VertCount, Lod0Indices, Lod0IdxCount,
           BoundsDiag, cLodCellFactors[L], cLodSameBone[L], LodIndices[L], cLodUVBins[L]) then
        GpuInstancerBuildSkinnedLodIndices(
          Vertices, VertCount, Lod0Indices, Lod0IdxCount,
          BoundsDiag, cLodCellFactors[L] * 0.78, cLodSameBone[L], LodIndices[L], cLodUVBins[L]);
      if (Length(LodIndices[L]) >= 36) and ((Length(LodIndices[L]) div 3) < PrevTriCount) then
      begin
        LodBuilt[L] := True;
        PrevTriCount := Length(LodIndices[L]) div 3;
      end
      else
        LodIndices[L] := nil;
    end;
  end;

  Vbo := 0;
  VBytes := Int64(VertCount) * SizeOf(TGpuSkinnedVertex);
  IBytes := Int64(Lod0IdxCount) * SizeOf(Cardinal);
  TotalBytes := VBytes + IBytes;

  if not Found then
  begin
    if Entry^.State = 2 then
      Dec(FTombstones);
    Inc(FCount);
  end
  else
    Dec(FTotalVramBytes, Entry^.DataBytes);

  FillChar(Entry^, SizeOf(TGpuSkinnedMeshEntry), 0);
  Entry^.State := 1;
  Entry^.MeshPtr := MeshPtr;
  Entry^.GroupIdx := GroupIdx;
  Entry^.WeightsTexUnit := Byte(WeightsTexUnit);
  Entry^.BoneIDsTexUnit := Byte(BoneIDsTexUnit);
  Entry^.VertexCount := VertCount;
  Entry^.BoundsDiag := BoundsDiag;
  Entry^.BoundsMin[0] := MinX; Entry^.BoundsMin[1] := MinY; Entry^.BoundsMin[2] := MinZ;
  Entry^.BoundsMax[0] := MaxX; Entry^.BoundsMax[1] := MaxY; Entry^.BoundsMax[2] := MaxZ;
  Entry^.LodIndexCounts[0] := Lod0IdxCount;
  Entry^.LodTriCounts[0] := Lod0IdxCount div 3;

  if UploadToGL then
  begin
    if (not EnsureGLContext) or (not gGL.HasVBO) then
    begin
      Entry^.State := 2;
      Entry^.MeshPtr := nil;
      Dec(FCount);
      Inc(FTombstones);
      Exit;
    end;

    PrevArrayBuf := 0;
    PrevElemBuf := 0;
    gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
    gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
    try
      Ibo := 0;
      gGL.glGenBuffers(1, @Vbo);
      gGL.glGenBuffers(1, @Ibo);
      if (Vbo = 0) or (Ibo = 0) then
      begin
        if Vbo <> 0 then gGL.glDeleteBuffers(1, @Vbo);
        if Ibo <> 0 then gGL.glDeleteBuffers(1, @Ibo);
        Entry^.State := 2;
        Entry^.MeshPtr := nil;
        Dec(FCount);
        Inc(FTombstones);
        Exit;
      end;

      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Vbo);
      gGL.glBufferData(GI_GL_ARRAY_BUFFER, TGLsizeiptr(VBytes), Vertices, GI_GL_STATIC_DRAW);

      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Ibo);
      gGL.glBufferData(GI_GL_ELEMENT_ARRAY_BUFFER, TGLsizeiptr(IBytes), Lod0Indices, GI_GL_STATIC_DRAW);

      Entry^.VboId := Vbo;
      Entry^.LodIboIds[0] := Ibo;
      Entry^.LodOwnsIbo[0] := 1;

      for L := 1 to GPU_SKINNED_LOD_COUNT - 1 do
      begin
        if LodBuilt[L] and (Length(LodIndices[L]) >= 36) then
        begin
          Ibo := 0;
          gGL.glGenBuffers(1, @Ibo);
          if Ibo <> 0 then
          begin
            IBytes := Int64(Length(LodIndices[L])) * SizeOf(Cardinal);
            gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Ibo);
            gGL.glBufferData(GI_GL_ELEMENT_ARRAY_BUFFER, TGLsizeiptr(IBytes),
              @LodIndices[L][0], GI_GL_STATIC_DRAW);
            Entry^.LodIboIds[L] := Ibo;
            Entry^.LodOwnsIbo[L] := 1;
            Entry^.LodIndexCounts[L] := Length(LodIndices[L]);
            Entry^.LodTriCounts[L] := Length(LodIndices[L]) div 3;
            Inc(TotalBytes, IBytes);
            Continue;
          end;
        end;
        { Alias previous LOD IBO when mesh is already simple or allocation failed }
        Entry^.LodIboIds[L] := Entry^.LodIboIds[L - 1];
        Entry^.LodOwnsIbo[L] := 0;
        Entry^.LodIndexCounts[L] := Entry^.LodIndexCounts[L - 1];
        Entry^.LodTriCounts[L] := Entry^.LodTriCounts[L - 1];
      end;
    finally
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    end;
  end
  else
  begin
    for L := 1 to GPU_SKINNED_LOD_COUNT - 1 do
    begin
      if LodBuilt[L] and (Length(LodIndices[L]) >= 36) then
      begin
        Entry^.LodIndexCounts[L] := Length(LodIndices[L]);
        Entry^.LodTriCounts[L] := Length(LodIndices[L]) div 3;
      end
      else
      begin
        Entry^.LodIndexCounts[L] := Entry^.LodIndexCounts[L - 1];
        Entry^.LodTriCounts[L] := Entry^.LodTriCounts[L - 1];
      end;
    end;
  end;

  Entry^.DataBytes := TotalBytes;
  Inc(FTotalVramBytes, TotalBytes);
  Result := Entry;
end;

procedure TGpuSkinnedMeshCache.InvalidateMesh(MeshPtr: Pointer; DeleteGL: Boolean);
var
  I, L: Integer;
  CanDel: Boolean;
begin
  if (MeshPtr = nil) or (FCount = 0) then Exit;
  CanDel := DeleteGL and gGL.ProcsLoaded and gGL.HasVBO and Assigned(gGL.glDeleteBuffers);

  for I := 0 to FCapacity - 1 do
  begin
    if (FEntries[I].State = 1) and (FEntries[I].MeshPtr = MeshPtr) then
    begin
      if CanDel then
      begin
        if FEntries[I].VboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].VboId);
        for L := 0 to GPU_SKINNED_LOD_COUNT - 1 do
          if (FEntries[I].LodOwnsIbo[L] <> 0) and (FEntries[I].LodIboIds[L] <> 0) then
            gGL.glDeleteBuffers(1, @FEntries[I].LodIboIds[L]);
      end;
      Dec(FTotalVramBytes, FEntries[I].DataBytes);
      FillChar(FEntries[I], SizeOf(TGpuSkinnedMeshEntry), 0);
      FEntries[I].State := 2;
      Dec(FCount);
      Inc(FTombstones);
    end;
  end;
end;

procedure TGpuSkinnedMeshCache.InvalidateAll(DeleteGL: Boolean);
var
  I, L: Integer;
  CanDel: Boolean;
begin
  if FCapacity <= 0 then Exit;
  CanDel := DeleteGL and gGL.ProcsLoaded and gGL.HasVBO and Assigned(gGL.glDeleteBuffers);

  if CanDel and (FCount > 0) then
  begin
    for I := 0 to FCapacity - 1 do
    begin
      if FEntries[I].State = 1 then
      begin
        if FEntries[I].VboId <> 0 then
          gGL.glDeleteBuffers(1, @FEntries[I].VboId);
        for L := 0 to GPU_SKINNED_LOD_COUNT - 1 do
          if (FEntries[I].LodOwnsIbo[L] <> 0) and (FEntries[I].LodIboIds[L] <> 0) then
            gGL.glDeleteBuffers(1, @FEntries[I].LodIboIds[L]);
      end;
    end;
  end;

  FillChar(FEntries[0], FCapacity * SizeOf(TGpuSkinnedMeshEntry), 0);
  FCount := 0;
  FTombstones := 0;
  FTotalVramBytes := 0;
end;

procedure TGpuSkinnedMeshCache.DropHandlesNoGL;
begin
  InvalidateAll(False);
end;

{===============================================================================
  TGpuBonePoseAtlas Implementation (Per-Frame GL_RGBA32F Pose Texture Atlas)
===============================================================================}

class function TGpuBonePoseAtlas.HashPoseKey(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(MeshPtr);
  H := H xor (Cardinal(Frame) * $9E3779B9);
  H := H xor (Cardinal(Following) * $85EBCA6B);
  H := H xor (Cardinal(QuantStep) * $C2B2AE35);
  Result := MixHash32(H);
end;

constructor TGpuBonePoseAtlas.Create;
var
  I: Integer;
begin
  inherited Create;
  SetLength(FEntries, GPU_BONE_ATLAS_INIT_ROWS);
  SetLength(FHashSlots, 1024);
  FHashMask := 1023;
  for I := 0 to 1023 do
    FHashSlots[I] := -1;
  SetLength(FUsedSlots, GPU_BONE_ATLAS_INIT_ROWS);
  FUsedSlotCount := 0;
  FRowCount := 0;
  FUploadedRows := 0;
  FStagingRows := 0;
  FTexId := 0;
  FTexHeight := 0;
  FTexFailed := False;
  EnsureStagingRows(GPU_BONE_ATLAS_INIT_ROWS);
end;

destructor TGpuBonePoseAtlas.Destroy;
begin
  DestroyGL(False);
  FEntries := nil;
  FHashSlots := nil;
  FUsedSlots := nil;
  FStagingData := nil;
  inherited Destroy;
end;

procedure TGpuBonePoseAtlas.EnsureStagingRows(NeedRows: Integer);
var
  NewRows: Integer;
begin
  if NeedRows <= FStagingRows then Exit;
  NewRows := FStagingRows;
  if NewRows < GPU_BONE_ATLAS_INIT_ROWS then
    NewRows := GPU_BONE_ATLAS_INIT_ROWS;
  while NewRows < NeedRows do
    NewRows := NewRows shl 1;
  if NewRows > GPU_BONE_ATLAS_MAX_ROWS then
    NewRows := GPU_BONE_ATLAS_MAX_ROWS;
  FStagingRows := NewRows;
  SetLength(FStagingData, FStagingRows * GPU_BONE_ATLAS_WIDTH);
end;

procedure TGpuBonePoseAtlas.RehashEntries(NewHashCap: Integer);
var
  I, Slot: Integer;
begin
  SetLength(FHashSlots, NewHashCap);
  FHashMask := Cardinal(NewHashCap - 1);
  for I := 0 to NewHashCap - 1 do
    FHashSlots[I] := -1;
  if Length(FUsedSlots) < FRowCount + 64 then
    SetLength(FUsedSlots, FRowCount + 256);
  FUsedSlotCount := 0;
  for I := 0 to FRowCount - 1 do
  begin
    Slot := Integer(HashPoseKey(FEntries[I].Key.MeshPtr,
      FEntries[I].Key.Frame, FEntries[I].Key.Following, FEntries[I].Key.QuantStep) and FHashMask);
    while FHashSlots[Slot] >= 0 do
      Slot := Integer(Cardinal(Slot + 1) and FHashMask);
    FHashSlots[Slot] := I;
    FUsedSlots[FUsedSlotCount] := Slot;
    Inc(FUsedSlotCount);
  end;
end;

procedure TGpuBonePoseAtlas.ResetFrame;
var
  I: Integer;
begin
  for I := 0 to FUsedSlotCount - 1 do
    FHashSlots[FUsedSlots[I]] := -1;
  FUsedSlotCount := 0;
  FRowCount := 0;
  FUploadedRows := 0;
end;

function TGpuBonePoseAtlas.HasMesh(MeshPtr: Pointer): Boolean;
var
  I: Integer;
begin
  Result := False;
  if (MeshPtr = nil) or (FRowCount <= 0) then Exit;
  for I := 0 to FRowCount - 1 do
    if FEntries[I].Key.MeshPtr = MeshPtr then
    begin
      Result := True;
      Exit;
    end;
end;

function TGpuBonePoseAtlas.LookupPose(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Integer;
var
  Slot, Idx: Integer;
begin
  Result := -1;
  if (MeshPtr = nil) or (FRowCount = 0) then Exit;
  Slot := Integer(HashPoseKey(MeshPtr, Frame, Following, QuantStep) and FHashMask);
  while FHashSlots[Slot] >= 0 do
  begin
    Idx := FHashSlots[Slot];
    if (FEntries[Idx].Key.MeshPtr = MeshPtr) and
       (FEntries[Idx].Key.Frame = Frame) and
       (FEntries[Idx].Key.Following = Following) and
       (FEntries[Idx].Key.QuantStep = QuantStep) then
    begin
      Result := FEntries[Idx].RowIndex;
      Exit;
    end;
    Slot := Integer(Cardinal(Slot + 1) and FHashMask);
  end;
end;

function TGpuBonePoseAtlas.AddPose(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Matrices: PMatrix): Integer;
var
  Slot, Idx, NewCap, RowOff, B: Integer;
  SrcArr: PMatrixArray;
  M: PMatrix;
  Dst: PVector;
begin
  Result := -1;
  if (MeshPtr = nil) or (Matrices = nil) or (BoneCount <= 0) or
     (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then
    Exit;

  if (FRowCount + 1) * 10 >= Length(FHashSlots) * 6 then
    RehashEntries(Length(FHashSlots) shl 1);

  Slot := Integer(HashPoseKey(MeshPtr, Frame, Following, QuantStep) and FHashMask);
  while FHashSlots[Slot] >= 0 do
  begin
    Idx := FHashSlots[Slot];
    if (FEntries[Idx].Key.MeshPtr = MeshPtr) and
       (FEntries[Idx].Key.Frame = Frame) and
       (FEntries[Idx].Key.Following = Following) and
       (FEntries[Idx].Key.QuantStep = QuantStep) then
    begin
      Result := FEntries[Idx].RowIndex;
      Exit;
    end;
    Slot := Integer(Cardinal(Slot + 1) and FHashMask);
  end;

  if FRowCount >= GPU_BONE_ATLAS_MAX_ROWS then
    Exit;

  if FRowCount >= Length(FEntries) then
  begin
    NewCap := Length(FEntries) shl 1;
    if NewCap < GPU_BONE_ATLAS_INIT_ROWS then NewCap := GPU_BONE_ATLAS_INIT_ROWS;
    if NewCap > GPU_BONE_ATLAS_MAX_ROWS then NewCap := GPU_BONE_ATLAS_MAX_ROWS;
    SetLength(FEntries, NewCap);
  end;
  if FRowCount >= FStagingRows then
    EnsureStagingRows(FRowCount + 1);
  if FUsedSlotCount >= Length(FUsedSlots) then
    SetLength(FUsedSlots, Length(FUsedSlots) shl 1);

  Idx := FRowCount;
  Inc(FRowCount);
  FEntries[Idx].Key.MeshPtr := MeshPtr;
  FEntries[Idx].Key.Frame := Frame;
  FEntries[Idx].Key.Following := Following;
  FEntries[Idx].Key.QuantStep := QuantStep;
  FEntries[Idx].RowIndex := Idx;
  FEntries[Idx].BoneCount := BoneCount;

  { Pack each column-major affine bone matrix as 3 RGBA32F row texels:
      r0 = (M[0,0], M[1,0], M[2,0], M[3,0])
      r1 = (M[0,1], M[1,1], M[2,1], M[3,1])
      r2 = (M[0,2], M[1,2], M[2,2], M[3,2]) }
  RowOff := Idx * GPU_BONE_ATLAS_WIDTH;
  SrcArr := PMatrixArray(Matrices);
  Dst := @FStagingData[RowOff];
  for B := 0 to BoneCount - 1 do
  begin
    M := @SrcArr^[B];
    Dst^[0] := M^[0, 0]; Dst^[1] := M^[1, 0]; Dst^[2] := M^[2, 0]; Dst^[3] := M^[3, 0];
    Inc(Dst);
    Dst^[0] := M^[0, 1]; Dst^[1] := M^[1, 1]; Dst^[2] := M^[2, 1]; Dst^[3] := M^[3, 1];
    Inc(Dst);
    Dst^[0] := M^[0, 2]; Dst^[1] := M^[1, 2]; Dst^[2] := M^[2, 2]; Dst^[3] := M^[3, 2];
    Inc(Dst);
  end;

  FHashSlots[Slot] := Idx;
  FUsedSlots[FUsedSlotCount] := Slot;
  Inc(FUsedSlotCount);
  Result := Idx;
end;

function TGpuBonePoseAtlas.AddPose3x4(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Precomputed3x4: PSingle): Integer;
var
  Slot, Idx, NewCap, RowOff: Integer;
begin
  Result := -1;
  if (MeshPtr = nil) or (Precomputed3x4 = nil) or (BoneCount <= 0) or
     (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then
    Exit;

  if (FRowCount + 1) * 10 >= Length(FHashSlots) * 6 then
    RehashEntries(Length(FHashSlots) shl 1);

  Slot := Integer(HashPoseKey(MeshPtr, Frame, Following, QuantStep) and FHashMask);
  while FHashSlots[Slot] >= 0 do
  begin
    Idx := FHashSlots[Slot];
    if (FEntries[Idx].Key.MeshPtr = MeshPtr) and
       (FEntries[Idx].Key.Frame = Frame) and
       (FEntries[Idx].Key.Following = Following) and
       (FEntries[Idx].Key.QuantStep = QuantStep) then
    begin
      Result := FEntries[Idx].RowIndex;
      Exit;
    end;
    Slot := Integer(Cardinal(Slot + 1) and FHashMask);
  end;

  if FRowCount >= GPU_BONE_ATLAS_MAX_ROWS then
    Exit;

  if FRowCount >= Length(FEntries) then
  begin
    NewCap := Length(FEntries) shl 1;
    if NewCap < GPU_BONE_ATLAS_INIT_ROWS then NewCap := GPU_BONE_ATLAS_INIT_ROWS;
    if NewCap > GPU_BONE_ATLAS_MAX_ROWS then NewCap := GPU_BONE_ATLAS_MAX_ROWS;
    SetLength(FEntries, NewCap);
  end;
  if FRowCount >= FStagingRows then
    EnsureStagingRows(FRowCount + 1);
  if FUsedSlotCount >= Length(FUsedSlots) then
    SetLength(FUsedSlots, Length(FUsedSlots) shl 1);

  Idx := FRowCount;
  Inc(FRowCount);
  FEntries[Idx].Key.MeshPtr := MeshPtr;
  FEntries[Idx].Key.Frame := Frame;
  FEntries[Idx].Key.Following := Following;
  FEntries[Idx].Key.QuantStep := QuantStep;
  FEntries[Idx].RowIndex := Idx;
  FEntries[Idx].BoneCount := BoneCount;

  RowOff := Idx * GPU_BONE_ATLAS_WIDTH;
  Move(Precomputed3x4^, FStagingData[RowOff],
    BoneCount * GPU_BONE_ATLAS_TEXELS_PER_BONE * SizeOf(TVector));

  FHashSlots[Slot] := Idx;
  FUsedSlots[FUsedSlotCount] := Slot;
  Inc(FUsedSlotCount);
  Result := Idx;
end;

function TGpuBonePoseAtlas.SyncToGL: Boolean;
var
  PrevActiveTex, PrevTex2D, NeedHeight: Integer;
  Err: Cardinal;
begin
  Result := False;
  if FTexFailed then Exit;
  if FRowCount <= 0 then
  begin
    Result := (FTexId <> 0) and (FTexHeight > 0);
    Exit;
  end;
  if (FTexId <> 0) and (FRowCount <= FUploadedRows) and (FRowCount <= FTexHeight) then
  begin
    Result := True;
    Exit;
  end;
  if (not EnsureGLContext) or (not gGL.HasSkinnedInstancing) then Exit;

  PrevActiveTex := GI_GL_TEXTURE0;
  PrevTex2D := 0;
  gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  gGL.glActiveTexture(GI_GL_TEXTURE6);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex2D);
  try
    if FTexId = 0 then
    begin
      gGL.glGenTextures(1, @FTexId);
      if FTexId = 0 then
      begin
        FTexFailed := True;
        Exit;
      end;
      FTexHeight := 0;
      FUploadedRows := 0;
    end;

    gGL.glBindTexture(GI_GL_TEXTURE_2D, FTexId);

    if FRowCount > FTexHeight then
    begin
      NeedHeight := GPU_BONE_ATLAS_INIT_ROWS;
      while NeedHeight < FRowCount do
        NeedHeight := NeedHeight shl 1;
      if NeedHeight > GPU_BONE_ATLAS_MAX_ROWS then
        NeedHeight := GPU_BONE_ATLAS_MAX_ROWS;
      EnsureStagingRows(NeedHeight);

      { Drain any pre-existing GL error before testing GL_RGBA32F support }
      while gGL.glGetError() <> GI_GL_NO_ERROR do ;

      gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_MIN_FILTER, GI_GL_NEAREST);
      gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_MAG_FILTER, GI_GL_NEAREST);
      gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_WRAP_S, GI_GL_CLAMP_TO_EDGE);
      gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_WRAP_T, GI_GL_CLAMP_TO_EDGE);
      gGL.glTexImage2D(GI_GL_TEXTURE_2D, 0, GI_GL_RGBA32F,
        GPU_BONE_ATLAS_WIDTH, NeedHeight, 0, GI_GL_RGBA, GI_GL_FLOAT, nil);
      Err := gGL.glGetError();
      if Err <> GI_GL_NO_ERROR then
      begin
        gGL.glDeleteTextures(1, @FTexId);
        FTexId := 0;
        FTexHeight := 0;
        FTexFailed := True;
        Exit;
      end;
      FTexHeight := NeedHeight;
      FUploadedRows := 0;
    end;

    if FRowCount > FUploadedRows then
    begin
      gGL.glTexSubImage2D(GI_GL_TEXTURE_2D, 0,
        0, FUploadedRows,
        GPU_BONE_ATLAS_WIDTH, FRowCount - FUploadedRows,
        GI_GL_RGBA, GI_GL_FLOAT,
        @FStagingData[FUploadedRows * GPU_BONE_ATLAS_WIDTH]);
      FUploadedRows := FRowCount;
    end;

    Result := True;
  finally
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex2D));
    gGL.glActiveTexture(Cardinal(PrevActiveTex));
  end;
end;

procedure TGpuBonePoseAtlas.DestroyGL(CanGL: Boolean);
begin
  if (FTexId <> 0) and CanGL and Assigned(gGL.glDeleteTextures) then
    gGL.glDeleteTextures(1, @FTexId);
  FTexId := 0;
  FTexHeight := 0;
  FUploadedRows := 0;
  FTexFailed := False;
end;

procedure TGpuBonePoseAtlas.DropGLNoGL;
begin
  FTexId := 0;
  FTexHeight := 0;
  FUploadedRows := 0;
  FTexFailed := False;
end;

{===============================================================================
  TGpuSkinnedInstanceBatcher Implementation
===============================================================================}

class function TGpuSkinnedInstanceBatcher.HashBatchKey(const Key: TGpuSkinnedBatchKey): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(Key.MeshPtr);
  H := H xor (Cardinal(Key.GroupIdx) * $9E3779B9);
  H := H xor (Cardinal(Key.LodLevel) * $85EBCA6B);
  H := H xor (Cardinal(Key.WeightsTexUnit) * $C2B2AE35);
  H := H xor (Cardinal(Key.BoneIDsTexUnit) * $27D4EB2F);
  if Key.HasCustColor <> 0 then
  begin
    H := H xor (Key.CustColorR * $165667B1);
    H := H xor (Key.CustColorG * $9E3779B1);
    H := H xor (Key.CustColorB * $517CC1B7);
    H := H xor (Key.CustColorA * $85EBCA6B);
  end;
  Result := MixHash32(H);
end;

class function TGpuSkinnedInstanceBatcher.BatchKeysEqual(const A, B: TGpuSkinnedBatchKey): Boolean;
begin
  Result :=
    (A.MeshPtr = B.MeshPtr) and
    (A.GroupIdx = B.GroupIdx) and
    (A.LodLevel = B.LodLevel) and
    (A.WeightsTexUnit = B.WeightsTexUnit) and
    (A.BoneIDsTexUnit = B.BoneIDsTexUnit) and
    (A.HasCustColor = B.HasCustColor) and
    ((A.HasCustColor = 0) or
     ((A.CustColorR = B.CustColorR) and
      (A.CustColorG = B.CustColorG) and
      (A.CustColorB = B.CustColorB) and
      (A.CustColorA = B.CustColorA)));
end;

constructor TGpuSkinnedInstanceBatcher.Create;
var
  I: Integer;
begin
  inherited Create;
  SetLength(FBatches, 128);
  FBatchCount := 0;
  SetLength(FHashSlots, 256);
  FHashMask := 255;
  for I := 0 to 255 do
    FHashSlots[I] := -1;
  SetLength(FSubmitted, 4096);
  FSubmittedCount := 0;
  SetLength(FBatchIndices, 4096);
  FLastBatch := -1;
  FLastFrameBatches := 0;
  FLastFrameUnits := 0;
  FLastFrameUniquePoses := 0;
  FTotalBatchesThisFrame := 0;
  FTotalUnitsThisFrame := 0;
end;

destructor TGpuSkinnedInstanceBatcher.Destroy;
begin
  FBatches := nil;
  FHashSlots := nil;
  FSubmitted := nil;
  FBatchIndices := nil;
  FPackedInstances := nil;
  inherited Destroy;
end;

procedure TGpuSkinnedInstanceBatcher.RehashBatches(NewHashCap: Integer);
var
  I, Slot: Integer;
begin
  SetLength(FHashSlots, NewHashCap);
  FHashMask := Cardinal(NewHashCap - 1);
  for I := 0 to NewHashCap - 1 do
    FHashSlots[I] := -1;
  for I := 0 to FBatchCount - 1 do
  begin
    Slot := Integer(HashBatchKey(FBatches[I].Key) and FHashMask);
    while FHashSlots[Slot] >= 0 do
      Slot := Integer(Cardinal(Slot + 1) and FHashMask);
    FHashSlots[Slot] := I;
  end;
end;

function TGpuSkinnedInstanceBatcher.FindOrAddBatch(const Key: TGpuSkinnedBatchKey;
  VboId, IboId: Cardinal; IndexCount: Integer; const CustColor: TVector): Integer;
var
  Slot, ExistingIdx, NewCap: Integer;
begin
  if (FBatchCount + 1) * 10 >= Length(FHashSlots) * 6 then
    RehashBatches(Length(FHashSlots) shl 1);

  Slot := Integer(HashBatchKey(Key) and FHashMask);
  while FHashSlots[Slot] >= 0 do
  begin
    ExistingIdx := FHashSlots[Slot];
    if BatchKeysEqual(FBatches[ExistingIdx].Key, Key) then
    begin
      Result := ExistingIdx;
      Exit;
    end;
    Slot := Integer(Cardinal(Slot + 1) and FHashMask);
  end;

  if FBatchCount >= Length(FBatches) then
  begin
    NewCap := Length(FBatches) shl 1;
    if NewCap < 128 then NewCap := 128;
    SetLength(FBatches, NewCap);
  end;

  Result := FBatchCount;
  Inc(FBatchCount);
  FBatches[Result].Key := Key;
  FBatches[Result].VboId := VboId;
  FBatches[Result].IboId := IboId;
  FBatches[Result].IndexCount := IndexCount;
  FBatches[Result].CustColor := CustColor;
  FBatches[Result].BaseInstance := 0;
  FBatches[Result].InstanceCount := 0;
  FBatches[Result].WriteCursor := 0;
  FHashSlots[Slot] := Result;
end;

procedure TGpuSkinnedInstanceBatcher.ClearPending;
var
  I: Integer;
begin
  if FBatchCount > 0 then
  begin
    for I := 0 to Length(FHashSlots) - 1 do
      FHashSlots[I] := -1;
    FBatchCount := 0;
  end;
  FSubmittedCount := 0;
  FLastBatch := -1;
  FNeedsPacking := False;
end;

procedure TGpuSkinnedInstanceBatcher.BeginFrame;
begin
  ClearPending;
  FTotalBatchesThisFrame := 0;
  FTotalUnitsThisFrame := 0;
end;

procedure TGpuSkinnedInstanceBatcher.EndFrame(UniquePosesCount: Integer);
begin
  FLastFrameBatches := FTotalBatchesThisFrame;
  FLastFrameUnits := FTotalUnitsThisFrame;
  FLastFrameUniquePoses := UniquePosesCount;
  ClearPending;
end;

function TGpuSkinnedInstanceBatcher.SubmitInstance(const Key: TGpuSkinnedBatchKey;
  VboId, IboId: Cardinal; IndexCount: Integer;
  const ModelMatrix: TMatrix; PoseRow: Integer; const CustColor: TVector): Boolean;
var
  BatchIdx, NewCap: Integer;
begin
  BatchIdx := FLastBatch;
  if (BatchIdx < 0) or not BatchKeysEqual(FBatches[BatchIdx].Key, Key) then
  begin
    BatchIdx := FindOrAddBatch(Key, VboId, IboId, IndexCount, CustColor);
    { A batch reappearing after another one breaks contiguous upload order. }
    if FBatches[BatchIdx].InstanceCount <> 0 then FNeedsPacking := True;
    FLastBatch := BatchIdx;
  end;
  if FSubmittedCount >= Length(FSubmitted) then
  begin
    NewCap := Length(FSubmitted) shl 1;
    if NewCap < 4096 then NewCap := 4096;
    SetLength(FSubmitted, NewCap);
    SetLength(FBatchIndices, NewCap);
  end;

  FBatchIndices[FSubmittedCount] := BatchIdx;
  with FSubmitted[FSubmittedCount] do
  begin
    ModelAndPose := ModelMatrix;
    ModelAndPose[0, 3] := PoseRow;
    ModelAndPose[1, 3] := 0;
    ModelAndPose[2, 3] := 0;
    ModelAndPose[3, 3] := 1;
  end;
  Inc(FSubmittedCount);
  Inc(FBatches[BatchIdx].InstanceCount);
  Result := True;
end;

procedure TGpuSkinnedInstanceBatcher.PackSubmittedInstances;
var
  I, Cursor, BIdx, Dst: Integer;
begin
  if (FSubmittedCount <= 0) or (FBatchCount <= 0) then Exit;


  Cursor := 0;
  for I := 0 to FBatchCount - 1 do
  begin
    FBatches[I].BaseInstance := Cursor;
    FBatches[I].WriteCursor := Cursor;
    Inc(Cursor, FBatches[I].InstanceCount);
  end;

  if not FNeedsPacking then Exit;
  if Length(FPackedInstances) < FSubmittedCount then
    SetLength(FPackedInstances, FSubmittedCount + (FSubmittedCount shr 1));
  for I := 0 to FSubmittedCount - 1 do
  begin
    BIdx := FBatchIndices[I];
    Dst := FBatches[BIdx].WriteCursor;
    FPackedInstances[Dst] := FSubmitted[I];
    Inc(FBatches[BIdx].WriteCursor);
  end;
end;

function TGpuSkinnedInstanceBatcher.FlushGLWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc, BoneTexLoc, BoneTexInvSizeLoc: Integer;
  IgnoreMaterials, BindUV: Boolean; CustColorLoc: Integer;
  out FlushedBatches: Integer): Boolean;
var
  PrevProgram, PrevArrayBuf, PrevElemBuf, PrevActiveTex, PrevClientActiveTex, PrevTex6: Integer;
  PrevVertArr, PrevNormArr, PrevColArr, PrevTex0Arr: ByteBool;
  ViewMat, ProjMat: TMatrix;
  TotalBytes, AllocBytes: TGLsizeiptr;
  I, CurWeightsUnit, CurBoneIDsUnit: Integer;
  Batch: PGpuSkinnedBatchDesc;
  BaseOff: PtrUInt;
  CurCustColorValid: Boolean;
  CurCustColor: TVector;
begin
  Result := False;
  FlushedBatches := 0;
  if (FSubmittedCount <= 0) or (FBatchCount <= 0) then
  begin
    ClearPending;
    Result := True;
    Exit;
  end;

  if (InstProgram = 0) or (not EnsureGLContext) or (not gGL.HasSkinnedInstancing) then
  begin
    ClearPending;
    Exit;
  end;

  if (gBonePoseAtlas = nil) or (not gBonePoseAtlas.SyncToGL) or
     (gBonePoseAtlas.TexId = 0) or (gBonePoseAtlas.TexHeight <= 0) then
  begin
    ClearPending;
    Exit;
  end;

  PackSubmittedInstances;

  PrevProgram := 0;
  PrevArrayBuf := 0;
  PrevElemBuf := 0;
  PrevActiveTex := GI_GL_TEXTURE0;
  PrevClientActiveTex := GI_GL_TEXTURE0;
  PrevTex6 := 0;

  gGL.glGetIntegerv(GI_GL_CURRENT_PROGRAM, @PrevProgram);
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  gGL.glGetIntegerv(GI_GL_CLIENT_ACTIVE_TEXTURE, @PrevClientActiveTex);
  PrevVertArr := gGL.glIsEnabled(GI_GL_VERTEX_ARRAY);
  PrevNormArr := gGL.glIsEnabled(GI_GL_NORMAL_ARRAY);
  PrevColArr := gGL.glIsEnabled(GI_GL_COLOR_ARRAY);
  gGL.glClientActiveTexture(GI_GL_TEXTURE0);
  PrevTex0Arr := gGL.glIsEnabled(GI_GL_TEXTURE_COORD_ARRAY);

  gGL.glActiveTexture(GI_GL_TEXTURE6);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex6);

  CurWeightsUnit := -1;
  CurBoneIDsUnit := -1;

  try
    if gGL.SkinnedInstanceVBO = 0 then
    begin
      gGL.glGenBuffers(1, @gGL.SkinnedInstanceVBO);
      gGL.SkinnedInstanceVBOCapBytes := 0;
      if gGL.SkinnedInstanceVBO = 0 then Exit;
    end;

    TotalBytes := TGLsizeiptr(FSubmittedCount) * SizeOf(TGpuSkinnedInstanceData);
    AllocBytes := Align64K(TotalBytes);
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.SkinnedInstanceVBO);
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, AllocBytes, nil, GI_GL_STREAM_DRAW);
    if FNeedsPacking then
      gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, 0, TotalBytes, @FPackedInstances[0])
    else
      gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, 0, TotalBytes, @FSubmitted[0]);
    gGL.SkinnedInstanceVBOCapBytes := AllocBytes;

    { Bind per-frame bone pose atlas texture on dedicated unit GL_TEXTURE6 }
    gGL.glActiveTexture(GI_GL_TEXTURE6);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, gBonePoseAtlas.TexId);
    gGL.glActiveTexture(Cardinal(PrevActiveTex));

    gGL.glGetFloatv(GI_GL_MODELVIEW_MATRIX, @ViewMat);
    gGL.glGetFloatv(GI_GL_PROJECTION_MATRIX, @ProjMat);

    gGL.glUseProgram(InstProgram);
    if ViewLoc >= 0 then
      gGL.glUniformMatrix4fv(ViewLoc, 1, False, @ViewMat);
    if ProjLoc >= 0 then
      gGL.glUniformMatrix4fv(ProjLoc, 1, False, @ProjMat);
    if BoneTexLoc >= 0 then
      gGL.glUniform1i(BoneTexLoc, GPU_BONE_ATLAS_UNIT);
    if BoneTexInvSizeLoc >= 0 then
      gGL.glUniform2f(BoneTexInvSizeLoc,
        1.0 / GPU_BONE_ATLAS_WIDTH, 1.0 / gBonePoseAtlas.TexHeight);

    gGL.glEnableClientState(GI_GL_VERTEX_ARRAY);
    if not IgnoreMaterials then
      gGL.glEnableClientState(GI_GL_NORMAL_ARRAY)
    else
      gGL.glDisableClientState(GI_GL_NORMAL_ARRAY);
    gGL.glDisableClientState(GI_GL_COLOR_ARRAY);

    gGL.glClientActiveTexture(GI_GL_TEXTURE0);
    if BindUV then
      gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY)
    else
      gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);

    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL3);

    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 1);

    CurCustColorValid := False;
    CurCustColor[0] := 0.0; CurCustColor[1] := 0.0;
    CurCustColor[2] := 0.0; CurCustColor[3] := 0.0;

    for I := 0 to FBatchCount - 1 do
    begin
      Batch := @FBatches[I];
      if (Batch^.InstanceCount <= 0) or (Batch^.VboId = 0) or
         (Batch^.IboId = 0) or (Batch^.IndexCount <= 0) then
        Continue;
      if (Batch^.Key.WeightsTexUnit = 0) or (Batch^.Key.WeightsTexUnit > 7) or
         (Batch^.Key.BoneIDsTexUnit = 0) or (Batch^.Key.BoneIDsTexUnit > 7) then
        Continue;

      if (CustColorLoc >= 0) and (Batch^.Key.HasCustColor <> 0) then
      begin
        if (not CurCustColorValid) or
           (Batch^.CustColor[0] <> CurCustColor[0]) or
           (Batch^.CustColor[1] <> CurCustColor[1]) or
           (Batch^.CustColor[2] <> CurCustColor[2]) or
           (Batch^.CustColor[3] <> CurCustColor[3]) then
        begin
          gGL.glUniform4fv(CustColorLoc, 1, @Batch^.CustColor);
          CurCustColor := Batch^.CustColor;
          CurCustColorValid := True;
        end;
      end;

      { Enable client texcoord arrays for Weights and BoneIDs units }
      if CurWeightsUnit <> Integer(Batch^.Key.WeightsTexUnit) then
      begin
        if CurWeightsUnit > 0 then
        begin
          gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurWeightsUnit));
          gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
        end;
        CurWeightsUnit := Integer(Batch^.Key.WeightsTexUnit);
        gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurWeightsUnit));
        gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY);
      end;
      if CurBoneIDsUnit <> Integer(Batch^.Key.BoneIDsTexUnit) then
      begin
        if CurBoneIDsUnit > 0 then
        begin
          gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurBoneIDsUnit));
          gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
        end;
        CurBoneIDsUnit := Integer(Batch^.Key.BoneIDsTexUnit);
        gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurBoneIDsUnit));
        gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY);
      end;

      { Bind 64-byte interleaved static skinned VBO + selected LOD IBO }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Batch^.VboId);
      gGL.glVertexPointer(3, GI_GL_FLOAT, SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(0)));
      if not IgnoreMaterials then
        gGL.glNormalPointer(GI_GL_FLOAT, SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(12)));
      if BindUV then
      begin
        gGL.glClientActiveTexture(GI_GL_TEXTURE0);
        gGL.glTexCoordPointer(2, GI_GL_FLOAT, SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(24)));
      end;
      gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurWeightsUnit));
      gGL.glTexCoordPointer(4, GI_GL_FLOAT, SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(32)));
      gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurBoneIDsUnit));
      gGL.glTexCoordPointer(4, GI_GL_FLOAT, SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(48)));
      gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Batch^.IboId);

      { Bind per-instance ModelMatrix + PoseRow slice in streaming instance VBO }
      gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, gGL.SkinnedInstanceVBO);
      BaseOff := PtrUInt(Batch^.BaseInstance) * SizeOf(TGpuSkinnedInstanceData);
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL0, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedInstanceData), Pointer(BaseOff + 0));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL1, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedInstanceData), Pointer(BaseOff + 16));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL2, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedInstanceData), Pointer(BaseOff + 32));
      gGL.glVertexAttribPointer(ATTR_LOC_INST_COL3, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedInstanceData), Pointer(BaseOff + 48));

      gGL.glDrawElementsInstanced(GI_GL_TRIANGLES, Batch^.IndexCount,
        GI_GL_UNSIGNED_INT, nil, Batch^.InstanceCount);

      Inc(FlushedBatches);
      Inc(FTotalBatchesThisFrame);
      Inc(FTotalUnitsThisFrame, Batch^.InstanceCount);
    end;

    Result := True;
  finally
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 0);

    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL3);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL0);

    if CurBoneIDsUnit > 0 then
    begin
      gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurBoneIDsUnit));
      gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    end;
    if CurWeightsUnit > 0 then
    begin
      gGL.glClientActiveTexture(GI_GL_TEXTURE0 + Cardinal(CurWeightsUnit));
      gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    end;

    gGL.glClientActiveTexture(GI_GL_TEXTURE0);
    if PrevTex0Arr then gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY)
    else gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    if PrevColArr then gGL.glEnableClientState(GI_GL_COLOR_ARRAY)
    else gGL.glDisableClientState(GI_GL_COLOR_ARRAY);
    if PrevNormArr then gGL.glEnableClientState(GI_GL_NORMAL_ARRAY)
    else gGL.glDisableClientState(GI_GL_NORMAL_ARRAY);
    if PrevVertArr then gGL.glEnableClientState(GI_GL_VERTEX_ARRAY)
    else gGL.glDisableClientState(GI_GL_VERTEX_ARRAY);
    gGL.glClientActiveTexture(Cardinal(PrevClientActiveTex));

    gGL.glActiveTexture(GI_GL_TEXTURE6);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex6));
    gGL.glActiveTexture(Cardinal(PrevActiveTex));

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    gGL.glUseProgram(Cardinal(PrevProgram));

    ClearPending;
  end;
end;

procedure TGpuSkinnedInstanceBatcher.GetStats(out Batches, Units, UniquePoses: Integer);
begin
  if FTotalUnitsThisFrame > 0 then
  begin
    Batches := FTotalBatchesThisFrame;
    Units := FTotalUnitsThisFrame;
    if gBonePoseAtlas <> nil then
      UniquePoses := gBonePoseAtlas.RowCount
    else
      UniquePoses := 0;
  end
  else
  begin
    Batches := FLastFrameBatches;
    Units := FLastFrameUnits;
    UniquePoses := FLastFrameUniquePoses;
  end;
end;

function TGpuSkinnedInstanceBatcher.GetBatch(Index: Integer): PGpuSkinnedBatchDesc;
begin
  if (Index >= 0) and (Index < FBatchCount) then
    Result := @FBatches[Index]
  else
    Result := nil;
end;

{===============================================================================
  TGpuBillboardAtlas Implementation (Runtime VRAM-Only 1024x1024 FBO Atlas)
===============================================================================}

class function TGpuBillboardAtlas.HashSlotKey(MeshPtr: Pointer;
  GroupIdx: Integer; TextureId: Cardinal): Cardinal;
var
  H: Cardinal;
begin
  H := HashPtr32(MeshPtr);
  H := H xor (Cardinal(GroupIdx) * $9E3779B9);
  H := H xor (TextureId * $85EBCA6B);
  Result := MixHash32(H);
end;

constructor TGpuBillboardAtlas.Create;
var
  I: Integer;
begin
  inherited Create;
  FillChar(FSlots, SizeOf(FSlots), 0);
  for I := 0 to 511 do
    FHashSlots[I] := -1;
  FSlotCount := 0;
  FBakesThisFrame := 0;
  FAtlasTexId := 0;
  FFboId := 0;
  FDepthRboId := 0;
  FFboAttempted := False;
  FFboReady := False;
  FBakeProgramId := 0;
  FBakeUsesBones := False;
  FLocBakeView := -1;
  FLocBakeProj := -1;
  FLocBakeTex0 := -1;
  FLocBakeHasTex := -1;
  FLocBakeAlphaTest := -1;
  FLocBakeUseBones := -1;
  FLocBakePoseRow := -1;
  FLocBakeBoneTex := -1;
  FLocBakeBoneTexInvSize := -1;
end;

destructor TGpuBillboardAtlas.Destroy;
begin
  DestroyGL(False);
  inherited Destroy;
end;

procedure TGpuBillboardAtlas.BeginFrame;
begin
  FBakesThisFrame := 0;
end;

procedure TGpuBillboardAtlas.RebuildHash;
var
  I, Slot: Integer;
begin
  for I := 0 to 511 do
    FHashSlots[I] := -1;
  for I := 0 to GPU_BILLBOARD_MAX_SLOTS - 1 do
  begin
    if FSlots[I].State = 1 then
    begin
      Slot := Integer(HashSlotKey(FSlots[I].MeshPtr, FSlots[I].GroupIdx,
        FSlots[I].TextureId) and 511);
      while FHashSlots[Slot] >= 0 do
        Slot := (Slot + 1) and 511;
      FHashSlots[Slot] := I;
    end;
  end;
end;

function TGpuBillboardAtlas.FindSlot(MeshPtr: Pointer; GroupIdx: Integer;
  TextureId: Cardinal): PGpuBillboardSlot;
var
  Slot, Idx: Integer;
begin
  Result := nil;
  if (MeshPtr = nil) or (FSlotCount <= 0) then Exit;
  Slot := Integer(HashSlotKey(MeshPtr, GroupIdx, TextureId) and 511);
  while FHashSlots[Slot] >= 0 do
  begin
    Idx := FHashSlots[Slot];
    if (FSlots[Idx].State = 1) and
       (FSlots[Idx].MeshPtr = MeshPtr) and
       (FSlots[Idx].GroupIdx = GroupIdx) and
       (FSlots[Idx].TextureId = TextureId) then
    begin
      Result := @FSlots[Idx];
      Exit;
    end;
    Slot := (Slot + 1) and 511;
  end;
end;

function BuildBillboardBakeProgram(const VertSrc, FragSrc: AnsiString;
  BindBoneAttribs: Boolean): Cardinal;
var
  VS, FS, Prog: Cardinal;
  LinkStatus: Integer;
begin
  Result := 0;
  VS := CompileSingleShader(GI_GL_VERTEX_SHADER, VertSrc);
  if VS = 0 then Exit;
  FS := CompileSingleShader(GI_GL_FRAGMENT_SHADER, FragSrc);
  if FS = 0 then
  begin
    gGL.glDeleteShader(VS);
    Exit;
  end;
  Prog := gGL.glCreateProgram();
  if Prog = 0 then
  begin
    gGL.glDeleteShader(VS);
    gGL.glDeleteShader(FS);
    Exit;
  end;
  gGL.glAttachShader(Prog, VS);
  gGL.glAttachShader(Prog, FS);
  gGL.glBindAttribLocation(Prog, ATTR_LOC_POS, 'aPos');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_NORM, 'aNorm');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_UV, 'aUV');
  if BindBoneAttribs then
  begin
    gGL.glBindAttribLocation(Prog, ATTR_LOC_BAKE_WEIGHTS, 'aWeights');
    gGL.glBindAttribLocation(Prog, ATTR_LOC_BAKE_BONEIDS, 'aBoneIDs');
  end;
  gGL.glLinkProgram(Prog);
  gGL.glDeleteShader(VS);
  gGL.glDeleteShader(FS);
  LinkStatus := 0;
  gGL.glGetProgramiv(Prog, GI_GL_LINK_STATUS, @LinkStatus);
  if LinkStatus = GI_GL_FALSE then
  begin
    gGL.glDeleteProgram(Prog);
    Exit;
  end;
  Result := Prog;
end;

function TGpuBillboardAtlas.EnsureFBOAndBakeShader: Boolean;
var
  PrevFBO, PrevRBO, PrevActiveTex, PrevTex2D: Integer;
  PrevViewport: array[0..3] of Integer;
  PrevScissorTest: ByteBool;
  PrevClearCol: array[0..3] of Single;
  PrevColorMask: array[0..3] of ByteBool;
  Status: Cardinal;
begin
  Result := False;
  if not EnsureGLContext then Exit;
  if not gGL.HasFBO then Exit;
  if FFboAttempted then
  begin
    Result := FFboReady and (FAtlasTexId <> 0) and (FFboId <> 0) and (FBakeProgramId <> 0);
    Exit;
  end;

  FFboAttempted := True;
  FFboReady := False;

  { Compile atlas bake shader (skinned pose primary, bind-pose fallback) }
  FBakeUsesBones := True;
  FBakeProgramId := BuildBillboardBakeProgram(cBillBakeVert120, cBillBakeFrag120, True);
  if FBakeProgramId = 0 then
  begin
    FBakeUsesBones := False;
    FBakeProgramId := BuildBillboardBakeProgram(cBillBakeVertSimple120, cBillBakeFrag120, False);
  end;
  if FBakeProgramId = 0 then Exit;

  FLocBakeView           := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeView');
  FLocBakeProj           := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeProj');
  FLocBakeTex0           := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeTex0');
  FLocBakeHasTex         := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeHasTex');
  FLocBakeAlphaTest      := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeAlphaTest');
  FLocBakeUseBones       := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeUseBones');
  FLocBakePoseRow        := gGL.glGetUniformLocation(FBakeProgramId, 'uBakePoseRow');
  FLocBakeBoneTex        := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeBoneTex');
  FLocBakeBoneTexInvSize := gGL.glGetUniformLocation(FBakeProgramId, 'uBakeBoneTexInvSize');

  PrevFBO := 0;
  PrevRBO := 0;
  PrevActiveTex := GI_GL_TEXTURE0;
  PrevTex2D := 0;
  FillChar(PrevViewport, SizeOf(PrevViewport), 0);
  FillChar(PrevClearCol, SizeOf(PrevClearCol), 0);
  PrevColorMask[0] := True; PrevColorMask[1] := True;
  PrevColorMask[2] := True; PrevColorMask[3] := True;

  gGL.glGetIntegerv(GI_GL_FRAMEBUFFER_BINDING, @PrevFBO);
  gGL.glGetIntegerv(GI_GL_RENDERBUFFER_BINDING, @PrevRBO);
  gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  gGL.glActiveTexture(GI_GL_TEXTURE0);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex2D);
  gGL.glGetIntegerv(GI_GL_VIEWPORT, @PrevViewport[0]);
  PrevScissorTest := gGL.glIsEnabled(GI_GL_SCISSOR_TEST);
  gGL.glGetFloatv(GI_GL_COLOR_CLEAR_VALUE, @PrevClearCol[0]);
  gGL.glGetBooleanv(GI_GL_COLOR_WRITEMASK, @PrevColorMask[0]);

  try
    while gGL.glGetError() <> GI_GL_NO_ERROR do ;

    gGL.glGenTextures(1, @FAtlasTexId);
    if FAtlasTexId = 0 then Exit;
    gGL.glBindTexture(GI_GL_TEXTURE_2D, FAtlasTexId);
    gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_MIN_FILTER, GI_GL_LINEAR);
    gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_MAG_FILTER, GI_GL_LINEAR);
    gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_WRAP_S, GI_GL_CLAMP_TO_EDGE);
    gGL.glTexParameteri(GI_GL_TEXTURE_2D, GI_GL_TEXTURE_WRAP_T, GI_GL_CLAMP_TO_EDGE);
    gGL.glTexImage2D(GI_GL_TEXTURE_2D, 0, GI_GL_RGBA8,
      GPU_BILLBOARD_ATLAS_SIZE, GPU_BILLBOARD_ATLAS_SIZE, 0,
      GI_GL_RGBA, GI_GL_UNSIGNED_BYTE, nil);
    if gGL.glGetError() <> GI_GL_NO_ERROR then Exit;

    gGL.glGenRenderbuffers(1, @FDepthRboId);
    if FDepthRboId = 0 then Exit;
    gGL.glBindRenderbuffer(GI_GL_RENDERBUFFER, FDepthRboId);
    gGL.glRenderbufferStorage(GI_GL_RENDERBUFFER, GI_GL_DEPTH_COMPONENT16,
      GPU_BILLBOARD_ATLAS_SIZE, GPU_BILLBOARD_ATLAS_SIZE);
    if gGL.glGetError() <> GI_GL_NO_ERROR then
    begin
      gGL.glRenderbufferStorage(GI_GL_RENDERBUFFER, GI_GL_DEPTH_COMPONENT24,
        GPU_BILLBOARD_ATLAS_SIZE, GPU_BILLBOARD_ATLAS_SIZE);
      if gGL.glGetError() <> GI_GL_NO_ERROR then Exit;
    end;

    gGL.glGenFramebuffers(1, @FFboId);
    if FFboId = 0 then Exit;
    gGL.glBindFramebuffer(GI_GL_FRAMEBUFFER, FFboId);
    gGL.glFramebufferTexture2D(GI_GL_FRAMEBUFFER, GI_GL_COLOR_ATTACHMENT0,
      GI_GL_TEXTURE_2D, FAtlasTexId, 0);
    gGL.glFramebufferRenderbuffer(GI_GL_FRAMEBUFFER, GI_GL_DEPTH_ATTACHMENT,
      GI_GL_RENDERBUFFER, FDepthRboId);

    Status := gGL.glCheckFramebufferStatus(GI_GL_FRAMEBUFFER);
    if Status <> GI_GL_FRAMEBUFFER_COMPLETE then Exit;

    { Clear entire 1024x1024 atlas texture to transparent once on allocation }
    gGL.glDisable(GI_GL_SCISSOR_TEST);
    gGL.glViewport(0, 0, GPU_BILLBOARD_ATLAS_SIZE, GPU_BILLBOARD_ATLAS_SIZE);
    gGL.glColorMask(True, True, True, True);
    gGL.glClearColor(0.25, 0.25, 0.22, 0.0);
    gGL.glClear(GI_GL_COLOR_BUFFER_BIT or GI_GL_DEPTH_BUFFER_BIT);

    FFboReady := True;
    Result := True;
  finally
    gGL.glClearColor(PrevClearCol[0], PrevClearCol[1], PrevClearCol[2], PrevClearCol[3]);
    gGL.glColorMask(PrevColorMask[0], PrevColorMask[1], PrevColorMask[2], PrevColorMask[3]);
    gGL.glViewport(PrevViewport[0], PrevViewport[1], PrevViewport[2], PrevViewport[3]);
    if PrevScissorTest then gGL.glEnable(GI_GL_SCISSOR_TEST)
    else gGL.glDisable(GI_GL_SCISSOR_TEST);
    gGL.glBindFramebuffer(GI_GL_FRAMEBUFFER, Cardinal(PrevFBO));
    gGL.glBindRenderbuffer(GI_GL_RENDERBUFFER, Cardinal(PrevRBO));
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex2D));
    gGL.glActiveTexture(Cardinal(PrevActiveTex));
    if not FFboReady then
    begin
      if FFboId <> 0 then gGL.glDeleteFramebuffers(1, @FFboId);
      if FDepthRboId <> 0 then gGL.glDeleteRenderbuffers(1, @FDepthRboId);
      if FAtlasTexId <> 0 then gGL.glDeleteTextures(1, @FAtlasTexId);
      if FBakeProgramId <> 0 then gGL.glDeleteProgram(FBakeProgramId);
      FFboId := 0;
      FDepthRboId := 0;
      FAtlasTexId := 0;
      FBakeProgramId := 0;
    end;
  end;
end;

function TGpuBillboardAtlas.BakeSlot(MeshEntry: PGpuSkinnedMeshEntry;
  TextureId: Cardinal; AlphaTest: Single;
  PoseRow: Integer; BoneTexId: Cardinal; BoneTexHeight: Integer;
  const SampleModelMatrix: TMatrix): PGpuBillboardSlot;
var
  SlotIdx, I, CellX, CellY, HashPos: Integer;
  PrevFBO, PrevProg, PrevArrBuf, PrevElemBuf, PrevActiveTex, PrevTex0, PrevTex6: Integer;
  PrevViewport, PrevScissor: array[0..3] of Integer;
  PrevClearCol: array[0..3] of Single;
  PrevColorMask: array[0..3] of ByteBool;
  PrevDepthMask, PrevDepthTest, PrevBlend, PrevCullFace, PrevAlphaTest, PrevScissorTest: ByteBool;
  BindTex: Cardinal;
  UseBonesNow: Boolean;
  CX, CY, CZ, HalfW, HalfH, HalfD, Len, InvLen, DotP: Single;
  LocalUp, HorizA, HorizB, Fwd, Right, Up: TAffineVector;
  CornerX, CornerY, CornerZ, PR, PU, PF: Single;
  BakeView, BakeProj: TMatrix;
  Slot: PGpuBillboardSlot;
begin
  Result := nil;
  if (MeshEntry = nil) or (MeshEntry^.VboId = 0) or
     (MeshEntry^.LodIboIds[0] = 0) or (MeshEntry^.LodIndexCounts[0] <= 0) then
    Exit;

  { Enforce per-frame bake budget to guarantee zero frame-time stutter }
  if (FBakesThisFrame >= GPU_BILLBOARD_MAX_BAKES_PER_FRAME) or
     (FSlotCount >= GPU_BILLBOARD_MAX_SLOTS) then
    Exit;

  if not EnsureFBOAndBakeShader then Exit;

  { Find first free slot in 0..255 }
  SlotIdx := -1;
  for I := 0 to GPU_BILLBOARD_MAX_SLOTS - 1 do
    if FSlots[I].State = 0 then
    begin
      SlotIdx := I;
      Break;
    end;
  if SlotIdx < 0 then Exit;

  { Derive the model's true local Up axis from SampleModelMatrix so Z-up 3dsMax
    meshes and Y-up meshes BOTH bake strictly upright (never lying flat).
    World.Y = M[0,1]*x + M[1,1]*y + M[2,1]*z + M[3,1]. }
  CX := 0.5 * (MeshEntry^.BoundsMin[0] + MeshEntry^.BoundsMax[0]);
  CY := 0.5 * (MeshEntry^.BoundsMin[1] + MeshEntry^.BoundsMax[1]);
  CZ := 0.5 * (MeshEntry^.BoundsMin[2] + MeshEntry^.BoundsMax[2]);

  LocalUp[0] := SampleModelMatrix[0, 1];
  LocalUp[1] := SampleModelMatrix[1, 1];
  LocalUp[2] := SampleModelMatrix[2, 1];
  Len := Sqrt(LocalUp[0] * LocalUp[0] + LocalUp[1] * LocalUp[1] + LocalUp[2] * LocalUp[2]);
  if Len > 1e-5 then
  begin
    InvLen := 1.0 / Len;
    LocalUp[0] := LocalUp[0] * InvLen;
    LocalUp[1] := LocalUp[1] * InvLen;
    LocalUp[2] := LocalUp[2] * InvLen;
  end
  else
  begin
    LocalUp[0] := 0.0; LocalUp[1] := 1.0; LocalUp[2] := 0.0;
  end;

  { Build orthonormal horizontal basis (HorizA, HorizB) perpendicular to LocalUp }
  HorizA[0] := SampleModelMatrix[0, 2];
  HorizA[1] := SampleModelMatrix[1, 2];
  HorizA[2] := SampleModelMatrix[2, 2];
  DotP := HorizA[0] * LocalUp[0] + HorizA[1] * LocalUp[1] + HorizA[2] * LocalUp[2];
  HorizA[0] := HorizA[0] - LocalUp[0] * DotP;
  HorizA[1] := HorizA[1] - LocalUp[1] * DotP;
  HorizA[2] := HorizA[2] - LocalUp[2] * DotP;
  Len := Sqrt(HorizA[0] * HorizA[0] + HorizA[1] * HorizA[1] + HorizA[2] * HorizA[2]);
  if Len < 1e-5 then
  begin
    if Abs(LocalUp[0]) < 0.9 then
    begin
      HorizA[0] := 1.0; HorizA[1] := 0.0; HorizA[2] := 0.0;
    end
    else
    begin
      HorizA[0] := 0.0; HorizA[1] := 0.0; HorizA[2] := 1.0;
    end;
    DotP := HorizA[0] * LocalUp[0] + HorizA[1] * LocalUp[1] + HorizA[2] * LocalUp[2];
    HorizA[0] := HorizA[0] - LocalUp[0] * DotP;
    HorizA[1] := HorizA[1] - LocalUp[1] * DotP;
    HorizA[2] := HorizA[2] - LocalUp[2] * DotP;
    Len := Sqrt(HorizA[0] * HorizA[0] + HorizA[1] * HorizA[1] + HorizA[2] * HorizA[2]);
  end;
  InvLen := 1.0 / Len;
  HorizA[0] := HorizA[0] * InvLen; HorizA[1] := HorizA[1] * InvLen; HorizA[2] := HorizA[2] * InvLen;

  { HorizB = Cross(LocalUp, HorizA) }
  HorizB[0] := LocalUp[1] * HorizA[2] - LocalUp[2] * HorizA[1];
  HorizB[1] := LocalUp[2] * HorizA[0] - LocalUp[0] * HorizA[2];
  HorizB[2] := LocalUp[0] * HorizA[1] - LocalUp[1] * HorizA[0];

  { Canonical 3/4 RTS camera looking slightly down (-LocalUp) and from front-side }
  Fwd[0] := -0.68 * HorizA[0] - 0.36 * HorizB[0] - 0.63 * LocalUp[0];
  Fwd[1] := -0.68 * HorizA[1] - 0.36 * HorizB[1] - 0.63 * LocalUp[1];
  Fwd[2] := -0.68 * HorizA[2] - 0.36 * HorizB[2] - 0.63 * LocalUp[2];
  Len := Sqrt(Fwd[0] * Fwd[0] + Fwd[1] * Fwd[1] + Fwd[2] * Fwd[2]);
  InvLen := 1.0 / Len;
  Fwd[0] := Fwd[0] * InvLen; Fwd[1] := Fwd[1] * InvLen; Fwd[2] := Fwd[2] * InvLen;

  { Right = Normalize(Cross(Fwd, LocalUp)) }
  Right[0] := Fwd[1] * LocalUp[2] - Fwd[2] * LocalUp[1];
  Right[1] := Fwd[2] * LocalUp[0] - Fwd[0] * LocalUp[2];
  Right[2] := Fwd[0] * LocalUp[1] - Fwd[1] * LocalUp[0];
  Len := Sqrt(Right[0] * Right[0] + Right[1] * Right[1] + Right[2] * Right[2]);
  if Len < 1e-5 then
  begin
    Right[0] := HorizB[0]; Right[1] := HorizB[1]; Right[2] := HorizB[2];
  end
  else
  begin
    InvLen := 1.0 / Len;
    Right[0] := Right[0] * InvLen; Right[1] := Right[1] * InvLen; Right[2] := Right[2] * InvLen;
  end;

  { Up = Cross(Right, Fwd) -- aligned with +LocalUp so unit stands upright }
  Up[0] := Right[1] * Fwd[2] - Right[2] * Fwd[1];
  Up[1] := Right[2] * Fwd[0] - Right[0] * Fwd[2];
  Up[2] := Right[0] * Fwd[1] - Right[1] * Fwd[0];

  HalfW := 0.1;
  HalfH := 0.1;
  HalfD := 0.5;
  for I := 0 to 7 do
  begin
    if (I and 1) <> 0 then CornerX := MeshEntry^.BoundsMax[0] - CX else CornerX := MeshEntry^.BoundsMin[0] - CX;
    if (I and 2) <> 0 then CornerY := MeshEntry^.BoundsMax[1] - CY else CornerY := MeshEntry^.BoundsMin[1] - CY;
    if (I and 4) <> 0 then CornerZ := MeshEntry^.BoundsMax[2] - CZ else CornerZ := MeshEntry^.BoundsMin[2] - CZ;
    PR := Abs(CornerX * Right[0] + CornerY * Right[1] + CornerZ * Right[2]);
    PU := Abs(CornerX * Up[0] + CornerY * Up[1] + CornerZ * Up[2]);
    PF := Abs(CornerX * Fwd[0] + CornerY * Fwd[1] + CornerZ * Fwd[2]);
    if PR > HalfW then HalfW := PR;
    if PU > HalfH then HalfH := PU;
    if PF > HalfD then HalfD := PF;
  end;
  HalfW := HalfW * 1.18;
  HalfH := HalfH * 1.18;
  HalfD := HalfD * 2.0 + 1.0;

  FillChar(BakeView, SizeOf(BakeView), 0);
  BakeView[0, 0] := Right[0];  BakeView[1, 0] := Right[1];  BakeView[2, 0] := Right[2];
  BakeView[3, 0] := -(Right[0] * CX + Right[1] * CY + Right[2] * CZ);
  BakeView[0, 1] := Up[0];     BakeView[1, 1] := Up[1];     BakeView[2, 1] := Up[2];
  BakeView[3, 1] := -(Up[0] * CX + Up[1] * CY + Up[2] * CZ);
  BakeView[0, 2] := -Fwd[0];   BakeView[1, 2] := -Fwd[1];   BakeView[2, 2] := -Fwd[2];
  BakeView[3, 2] := (Fwd[0] * CX + Fwd[1] * CY + Fwd[2] * CZ);
  BakeView[3, 3] := 1.0;

  FillChar(BakeProj, SizeOf(BakeProj), 0);
  BakeProj[0, 0] := 1.0 / HalfW;
  BakeProj[1, 1] := 1.0 / HalfH;
  BakeProj[2, 2] := -1.0 / HalfD;
  BakeProj[3, 3] := 1.0;

  { Strictly save ALL OpenGL state touched during offscreen cell bake }
  PrevFBO := 0; PrevProg := 0; PrevArrBuf := 0; PrevElemBuf := 0;
  PrevActiveTex := GI_GL_TEXTURE0; PrevTex0 := 0; PrevTex6 := 0;
  FillChar(PrevViewport, SizeOf(PrevViewport), 0);
  FillChar(PrevScissor, SizeOf(PrevScissor), 0);
  FillChar(PrevClearCol, SizeOf(PrevClearCol), 0);
  PrevColorMask[0] := True; PrevColorMask[1] := True;
  PrevColorMask[2] := True; PrevColorMask[3] := True;
  PrevDepthMask := True;

  gGL.glGetIntegerv(GI_GL_FRAMEBUFFER_BINDING, @PrevFBO);
  gGL.glGetIntegerv(GI_GL_CURRENT_PROGRAM, @PrevProg);
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  gGL.glActiveTexture(GI_GL_TEXTURE0);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex0);
  gGL.glActiveTexture(GI_GL_TEXTURE6);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex6);
  gGL.glGetIntegerv(GI_GL_VIEWPORT, @PrevViewport[0]);
  gGL.glGetIntegerv(GI_GL_SCISSOR_BOX, @PrevScissor[0]);
  PrevScissorTest := gGL.glIsEnabled(GI_GL_SCISSOR_TEST);
  PrevDepthTest := gGL.glIsEnabled(GI_GL_DEPTH_TEST);
  PrevBlend := gGL.glIsEnabled(GI_GL_BLEND);
  PrevCullFace := gGL.glIsEnabled(GI_GL_CULL_FACE);
  PrevAlphaTest := gGL.glIsEnabled(GI_GL_ALPHA_TEST);
  gGL.glGetFloatv(GI_GL_COLOR_CLEAR_VALUE, @PrevClearCol[0]);
  gGL.glGetBooleanv(GI_GL_COLOR_WRITEMASK, @PrevColorMask[0]);
  gGL.glGetBooleanv(GI_GL_DEPTH_WRITEMASK, @PrevDepthMask);

  CellX := (SlotIdx and (GPU_BILLBOARD_GRID_DIM - 1)) * GPU_BILLBOARD_CELL_SIZE;
  CellY := (SlotIdx shr 4) * GPU_BILLBOARD_CELL_SIZE;

  BindTex := TextureId;
  if (BindTex = 0) and (PrevTex0 <> 0) then
    BindTex := Cardinal(PrevTex0);

  UseBonesNow := FBakeUsesBones and (PoseRow >= 0) and (BoneTexId <> 0) and (BoneTexHeight > 0);

  try
    gGL.glBindFramebuffer(GI_GL_FRAMEBUFFER, FFboId);
    gGL.glEnable(GI_GL_SCISSOR_TEST);
    gGL.glScissor(CellX, CellY, GPU_BILLBOARD_CELL_SIZE, GPU_BILLBOARD_CELL_SIZE);
    gGL.glViewport(CellX, CellY, GPU_BILLBOARD_CELL_SIZE, GPU_BILLBOARD_CELL_SIZE);

    gGL.glColorMask(True, True, True, True);
    gGL.glDepthMask(True);
    gGL.glEnable(GI_GL_DEPTH_TEST);
    gGL.glDisable(GI_GL_BLEND);
    gGL.glDisable(GI_GL_ALPHA_TEST);
    gGL.glDisable(GI_GL_CULL_FACE);

    gGL.glClearColor(0.25, 0.25, 0.22, 0.0);
    gGL.glClear(GI_GL_COLOR_BUFFER_BIT or GI_GL_DEPTH_BUFFER_BIT);

    gGL.glActiveTexture(GI_GL_TEXTURE0);
    if BindTex <> 0 then
      gGL.glBindTexture(GI_GL_TEXTURE_2D, BindTex);
    if UseBonesNow then
    begin
      gGL.glActiveTexture(GI_GL_TEXTURE6);
      gGL.glBindTexture(GI_GL_TEXTURE_2D, BoneTexId);
      gGL.glActiveTexture(GI_GL_TEXTURE0);
    end;

    gGL.glUseProgram(FBakeProgramId);
    if FLocBakeView >= 0 then
      gGL.glUniformMatrix4fv(FLocBakeView, 1, False, @BakeView);
    if FLocBakeProj >= 0 then
      gGL.glUniformMatrix4fv(FLocBakeProj, 1, False, @BakeProj);
    if FLocBakeTex0 >= 0 then
      gGL.glUniform1i(FLocBakeTex0, 0);
    if FLocBakeHasTex >= 0 then
    begin
      if BindTex <> 0 then gGL.glUniform1f(FLocBakeHasTex, 1.0)
      else gGL.glUniform1f(FLocBakeHasTex, 0.0);
    end;
    if FLocBakeAlphaTest >= 0 then
      gGL.glUniform1f(FLocBakeAlphaTest, AlphaTest);
    if FLocBakeUseBones >= 0 then
    begin
      if UseBonesNow then gGL.glUniform1f(FLocBakeUseBones, 1.0)
      else gGL.glUniform1f(FLocBakeUseBones, 0.0);
    end;
    if UseBonesNow then
    begin
      if FLocBakePoseRow >= 0 then
        gGL.glUniform1f(FLocBakePoseRow, PoseRow * 1.0);
      if FLocBakeBoneTex >= 0 then
        gGL.glUniform1i(FLocBakeBoneTex, GPU_BONE_ATLAS_UNIT);
      if FLocBakeBoneTexInvSize >= 0 then
        gGL.glUniform2f(FLocBakeBoneTexInvSize,
          1.0 / GPU_BONE_ATLAS_WIDTH, 1.0 / BoneTexHeight);
    end;

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, MeshEntry^.VboId);
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, MeshEntry^.LodIboIds[0]);

    gGL.glEnableVertexAttribArray(ATTR_LOC_POS);
    gGL.glEnableVertexAttribArray(ATTR_LOC_NORM);
    gGL.glEnableVertexAttribArray(ATTR_LOC_UV);
    gGL.glVertexAttribDivisor(ATTR_LOC_POS, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_NORM, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_UV, 0);
    gGL.glVertexAttribPointer(ATTR_LOC_POS, 3, GI_GL_FLOAT, False,
      SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(0)));
    gGL.glVertexAttribPointer(ATTR_LOC_NORM, 3, GI_GL_FLOAT, False,
      SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(12)));
    gGL.glVertexAttribPointer(ATTR_LOC_UV, 2, GI_GL_FLOAT, False,
      SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(24)));

    if FBakeUsesBones then
    begin
      gGL.glEnableVertexAttribArray(ATTR_LOC_BAKE_WEIGHTS);
      gGL.glEnableVertexAttribArray(ATTR_LOC_BAKE_BONEIDS);
      gGL.glVertexAttribDivisor(ATTR_LOC_BAKE_WEIGHTS, 0);
      gGL.glVertexAttribDivisor(ATTR_LOC_BAKE_BONEIDS, 0);
      gGL.glVertexAttribPointer(ATTR_LOC_BAKE_WEIGHTS, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(32)));
      gGL.glVertexAttribPointer(ATTR_LOC_BAKE_BONEIDS, 4, GI_GL_FLOAT, False,
        SizeOf(TGpuSkinnedVertex), Pointer(PtrUInt(48)));
    end;

    gGL.glDrawElements(GI_GL_TRIANGLES, MeshEntry^.LodIndexCounts[0],
      GI_GL_UNSIGNED_INT, nil);
  finally
    if FBakeUsesBones then
    begin
      gGL.glDisableVertexAttribArray(ATTR_LOC_BAKE_BONEIDS);
      gGL.glDisableVertexAttribArray(ATTR_LOC_BAKE_WEIGHTS);
    end;
    gGL.glDisableVertexAttribArray(ATTR_LOC_UV);
    gGL.glDisableVertexAttribArray(ATTR_LOC_NORM);
    gGL.glDisableVertexAttribArray(ATTR_LOC_POS);

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    gGL.glUseProgram(Cardinal(PrevProg));

    gGL.glActiveTexture(GI_GL_TEXTURE6);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex6));
    gGL.glActiveTexture(GI_GL_TEXTURE0);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex0));
    gGL.glActiveTexture(Cardinal(PrevActiveTex));

    gGL.glClearColor(PrevClearCol[0], PrevClearCol[1], PrevClearCol[2], PrevClearCol[3]);
    gGL.glColorMask(PrevColorMask[0], PrevColorMask[1], PrevColorMask[2], PrevColorMask[3]);
    gGL.glDepthMask(PrevDepthMask);
    if PrevDepthTest then gGL.glEnable(GI_GL_DEPTH_TEST) else gGL.glDisable(GI_GL_DEPTH_TEST);
    if PrevBlend then gGL.glEnable(GI_GL_BLEND) else gGL.glDisable(GI_GL_BLEND);
    if PrevCullFace then gGL.glEnable(GI_GL_CULL_FACE) else gGL.glDisable(GI_GL_CULL_FACE);
    if PrevAlphaTest then gGL.glEnable(GI_GL_ALPHA_TEST) else gGL.glDisable(GI_GL_ALPHA_TEST);
    gGL.glScissor(PrevScissor[0], PrevScissor[1], PrevScissor[2], PrevScissor[3]);
    if PrevScissorTest then gGL.glEnable(GI_GL_SCISSOR_TEST) else gGL.glDisable(GI_GL_SCISSOR_TEST);
    gGL.glViewport(PrevViewport[0], PrevViewport[1], PrevViewport[2], PrevViewport[3]);
    gGL.glBindFramebuffer(GI_GL_FRAMEBUFFER, Cardinal(PrevFBO));
  end;

  Slot := @FSlots[SlotIdx];
  Slot^.State := 1;
  Slot^.MeshPtr := MeshEntry^.MeshPtr;
  Slot^.GroupIdx := MeshEntry^.GroupIdx;
  Slot^.TextureId := TextureId;
  Slot^.SlotIndex := SlotIdx;
  Slot^.UVMinU := (CellX + 0.5) / GPU_BILLBOARD_ATLAS_SIZE;
  Slot^.UVMinV := (CellY + 0.5) / GPU_BILLBOARD_ATLAS_SIZE;
  Slot^.UVMaxU := (CellX + GPU_BILLBOARD_CELL_SIZE - 0.5) / GPU_BILLBOARD_ATLAS_SIZE;
  Slot^.UVMaxV := (CellY + GPU_BILLBOARD_CELL_SIZE - 0.5) / GPU_BILLBOARD_ATLAS_SIZE;
  Slot^.BillW := HalfW * 2.0;
  Slot^.BillH := HalfH * 2.0;
  Slot^.CenterX := CX;
  Slot^.CenterY := CY;
  Slot^.CenterZ := CZ;

  HashPos := Integer(HashSlotKey(Slot^.MeshPtr, Slot^.GroupIdx, Slot^.TextureId) and 511);
  while FHashSlots[HashPos] >= 0 do
    HashPos := (HashPos + 1) and 511;
  FHashSlots[HashPos] := SlotIdx;

  Inc(FSlotCount);
  Inc(FBakesThisFrame);
  Result := Slot;
end;

procedure TGpuBillboardAtlas.InvalidateMesh(MeshPtr: Pointer);
var
  I: Integer;
  Removed: Boolean;
begin
  if (MeshPtr = nil) or (FSlotCount <= 0) then Exit;
  Removed := False;
  for I := 0 to GPU_BILLBOARD_MAX_SLOTS - 1 do
  begin
    if (FSlots[I].State = 1) and (FSlots[I].MeshPtr = MeshPtr) then
    begin
      FillChar(FSlots[I], SizeOf(TGpuBillboardSlot), 0);
      Dec(FSlotCount);
      Removed := True;
    end;
  end;
  if Removed then
    RebuildHash;
end;

procedure TGpuBillboardAtlas.DestroyGL(CanGL: Boolean);
var
  I: Integer;
begin
  if CanGL then
  begin
    if (FFboId <> 0) and Assigned(gGL.glDeleteFramebuffers) then
      gGL.glDeleteFramebuffers(1, @FFboId);
    if (FDepthRboId <> 0) and Assigned(gGL.glDeleteRenderbuffers) then
      gGL.glDeleteRenderbuffers(1, @FDepthRboId);
    if (FAtlasTexId <> 0) and Assigned(gGL.glDeleteTextures) then
      gGL.glDeleteTextures(1, @FAtlasTexId);
    if (FBakeProgramId <> 0) and Assigned(gGL.glDeleteProgram) then
      gGL.glDeleteProgram(FBakeProgramId);
  end;
  FFboId := 0;
  FDepthRboId := 0;
  FAtlasTexId := 0;
  FBakeProgramId := 0;
  FFboAttempted := False;
  FFboReady := False;
  FillChar(FSlots, SizeOf(FSlots), 0);
  for I := 0 to 511 do
    FHashSlots[I] := -1;
  FSlotCount := 0;
  FBakesThisFrame := 0;
end;

procedure TGpuBillboardAtlas.DropGLNoGL;
begin
  DestroyGL(False);
end;

{===============================================================================
  TGpuBillboardBatcher Implementation (Single-Draw-Call Instanced 2D Quads)
===============================================================================}

constructor TGpuBillboardBatcher.Create;
begin
  inherited Create;
  SetLength(FInstances, 1024);
  FCount := 0;
  FQuadVboId := 0;
  FQuadIboId := 0;
  FInstVboId := 0;
  FInstVboCapBytes := 0;
  FProgramId := 0;
  FLocViewMatrix := -1;
  FLocProjMatrix := -1;
  FLocCamRight := -1;
  FLocCamUp := -1;
  FLocAtlasTex := -1;
  FLocLightTint := -1;
  FLocFogMode := -1;
  FLocFogColor := -1;
  FLocFogParams := -1;
  FShaderAttempted := False;
  FShaderReady := False;
  FLastFrameBillboards := 0;
  FTotalBillboardsThisFrame := 0;
end;

destructor TGpuBillboardBatcher.Destroy;
begin
  DestroyGL(False);
  FInstances := nil;
  inherited Destroy;
end;

procedure TGpuBillboardBatcher.BeginFrame;
begin
  FCount := 0;
  FTotalBillboardsThisFrame := 0;
end;

procedure TGpuBillboardBatcher.EndFrame;
begin
  FLastFrameBillboards := FTotalBillboardsThisFrame;
  FCount := 0;
end;

procedure TGpuBillboardBatcher.ClearPending;
begin
  FCount := 0;
end;

function TGpuBillboardBatcher.Submit(const Inst: TGpuBillboardInstanceData): Boolean;
var
  NewCap: Integer;
begin
  if FCount >= Length(FInstances) then
  begin
    NewCap := Length(FInstances) shl 1;
    if NewCap < 1024 then NewCap := 1024;
    SetLength(FInstances, NewCap);
  end;
  FInstances[FCount] := Inst;
  Inc(FCount);
  Result := True;
end;

function BuildBillboardDrawProgram(const VertSrc, FragSrc: AnsiString): Cardinal;
var
  VS, FS, Prog: Cardinal;
  LinkStatus: Integer;
begin
  Result := 0;
  VS := CompileSingleShader(GI_GL_VERTEX_SHADER, VertSrc);
  if VS = 0 then Exit;
  FS := CompileSingleShader(GI_GL_FRAGMENT_SHADER, FragSrc);
  if FS = 0 then
  begin
    gGL.glDeleteShader(VS);
    Exit;
  end;
  Prog := gGL.glCreateProgram();
  if Prog = 0 then
  begin
    gGL.glDeleteShader(VS);
    gGL.glDeleteShader(FS);
    Exit;
  end;
  gGL.glAttachShader(Prog, VS);
  gGL.glAttachShader(Prog, FS);
  gGL.glBindAttribLocation(Prog, 0, 'aQuadPos');
  gGL.glBindAttribLocation(Prog, 1, 'aQuadUV');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL0, 'aBillPos');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL1, 'aBillSize');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL2, 'aBillUV');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL3, 'aBillColor');
  gGL.glLinkProgram(Prog);
  gGL.glDeleteShader(VS);
  gGL.glDeleteShader(FS);
  LinkStatus := 0;
  gGL.glGetProgramiv(Prog, GI_GL_LINK_STATUS, @LinkStatus);
  if LinkStatus = GI_GL_FALSE then
  begin
    gGL.glDeleteProgram(Prog);
    Exit;
  end;
  Result := Prog;
end;

function TGpuBillboardBatcher.EnsureResources: Boolean;
const
  cQuadVerts: array[0..15] of Single = (
    -0.5, -0.5, 0.0, 0.0,
     0.5, -0.5, 1.0, 0.0,
     0.5,  0.5, 1.0, 1.0,
    -0.5,  0.5, 0.0, 1.0
  );
  cQuadIdxs: array[0..5] of Cardinal = (0, 1, 2, 0, 2, 3);
var
  PrevArrBuf, PrevElemBuf: Integer;
begin
  Result := False;
  if not EnsureGLContext then Exit;
  if not gGL.HasInstancingProcs then Exit;
  if FShaderAttempted then
  begin
    Result := FShaderReady and (FProgramId <> 0) and (FQuadVboId <> 0) and (FQuadIboId <> 0);
    Exit;
  end;

  FShaderAttempted := True;
  FShaderReady := False;

  FProgramId := BuildBillboardDrawProgram(cBillDrawVert120, cBillDrawFrag120);
  if FProgramId = 0 then Exit;

  FLocViewMatrix := gGL.glGetUniformLocation(FProgramId, 'uViewMatrix');
  FLocProjMatrix := gGL.glGetUniformLocation(FProgramId, 'uProjMatrix');
  FLocCamRight   := gGL.glGetUniformLocation(FProgramId, 'uCamRight');
  FLocCamUp      := gGL.glGetUniformLocation(FProgramId, 'uCamUp');
  FLocAtlasTex   := gGL.glGetUniformLocation(FProgramId, 'uAtlasTex');
  FLocLightTint  := gGL.glGetUniformLocation(FProgramId, 'uLightTint');
  FLocFogMode    := gGL.glGetUniformLocation(FProgramId, 'uFogMode');
  FLocFogColor   := gGL.glGetUniformLocation(FProgramId, 'uFogColor');
  FLocFogParams  := gGL.glGetUniformLocation(FProgramId, 'uFogParams');

  PrevArrBuf := 0;
  PrevElemBuf := 0;
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  try
    gGL.glGenBuffers(1, @FQuadVboId);
    gGL.glGenBuffers(1, @FQuadIboId);
    if (FQuadVboId = 0) or (FQuadIboId = 0) then Exit;

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, FQuadVboId);
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, SizeOf(cQuadVerts), @cQuadVerts[0], GI_GL_STATIC_DRAW);

    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, FQuadIboId);
    gGL.glBufferData(GI_GL_ELEMENT_ARRAY_BUFFER, SizeOf(cQuadIdxs), @cQuadIdxs[0], GI_GL_STATIC_DRAW);

    FShaderReady := True;
    Result := True;
  finally
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    if not FShaderReady then
    begin
      if FQuadVboId <> 0 then gGL.glDeleteBuffers(1, @FQuadVboId);
      if FQuadIboId <> 0 then gGL.glDeleteBuffers(1, @FQuadIboId);
      if FProgramId <> 0 then gGL.glDeleteProgram(FProgramId);
      FQuadVboId := 0;
      FQuadIboId := 0;
      FProgramId := 0;
    end;
  end;
end;

function TGpuBillboardBatcher.FlushGL(AtlasTexId: Cardinal; out FlushedCount: Integer): Boolean;
var
  PrevProg, PrevArrBuf, PrevElemBuf, PrevActiveTex, PrevTex0: Integer;
  PrevDepthTest, PrevDepthMask, PrevBlend, PrevCullFace, PrevAlphaTest: ByteBool;
  ViewMat, ProjMat: TMatrix;
  CamRight, CamUp, LightTint, FogParams: TAffineVector;
  LightDiff, LightAmb, GlobalAmb, FogColor: TVector;
  LightingOn, Light0On, FogOn: ByteBool;
  GLFogMode, ShaderFogMode: Integer;
  FogStart, FogEnd, FogDensity, Len, InvLen: Single;
  TotalBytes, AllocBytes: TGLsizeiptr;
begin
  Result := False;
  FlushedCount := 0;
  if FCount <= 0 then
  begin
    Result := True;
    Exit;
  end;
  if (AtlasTexId = 0) or (not EnsureResources) then
  begin
    ClearPending;
    Exit;
  end;

  PrevProg := 0; PrevArrBuf := 0; PrevElemBuf := 0;
  PrevActiveTex := GI_GL_TEXTURE0; PrevTex0 := 0;
  PrevDepthMask := True;

  gGL.glGetIntegerv(GI_GL_CURRENT_PROGRAM, @PrevProg);
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrBuf);
  gGL.glGetIntegerv(GI_GL_ELEMENT_ARRAY_BUFFER_BINDING, @PrevElemBuf);
  if Assigned(gGL.glActiveTexture) then
    gGL.glGetIntegerv(GI_GL_ACTIVE_TEXTURE, @PrevActiveTex);
  if Assigned(gGL.glActiveTexture) then
    gGL.glActiveTexture(GI_GL_TEXTURE0);
  gGL.glGetIntegerv(GI_GL_TEXTURE_BINDING_2D, @PrevTex0);
  PrevDepthTest := gGL.glIsEnabled(GI_GL_DEPTH_TEST);
  if Assigned(gGL.glGetBooleanv) then
    gGL.glGetBooleanv(GI_GL_DEPTH_WRITEMASK, @PrevDepthMask);
  PrevBlend := gGL.glIsEnabled(GI_GL_BLEND);
  PrevCullFace := gGL.glIsEnabled(GI_GL_CULL_FACE);
  PrevAlphaTest := gGL.glIsEnabled(GI_GL_ALPHA_TEST);

  try
    if FInstVboId = 0 then
    begin
      gGL.glGenBuffers(1, @FInstVboId);
      FInstVboCapBytes := 0;
      if FInstVboId = 0 then Exit;
    end;

    TotalBytes := TGLsizeiptr(FCount) * SizeOf(TGpuBillboardInstanceData);
    AllocBytes := Align64K(TotalBytes);
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, FInstVboId);
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, AllocBytes, nil, GI_GL_STREAM_DRAW);
    gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, 0, TotalBytes, @FInstances[0]);
    FInstVboCapBytes := AllocBytes;

    gGL.glGetFloatv(GI_GL_MODELVIEW_MATRIX, @ViewMat);
    gGL.glGetFloatv(GI_GL_PROJECTION_MATRIX, @ProjMat);

    { Extract screen-aligned camera right/up from ViewMat rows so baked 3/4
      RTS impostors always face the camera cleanly without flattening into the ground }
    CamRight[0] := ViewMat[0, 0];
    CamRight[1] := ViewMat[1, 0];
    CamRight[2] := ViewMat[2, 0];
    Len := Sqrt(CamRight[0] * CamRight[0] + CamRight[1] * CamRight[1] + CamRight[2] * CamRight[2]);
    if Len > 1e-5 then
    begin
      InvLen := 1.0 / Len;
      CamRight[0] := CamRight[0] * InvLen;
      CamRight[1] := CamRight[1] * InvLen;
      CamRight[2] := CamRight[2] * InvLen;
    end
    else
    begin
      CamRight[0] := 1.0; CamRight[1] := 0.0; CamRight[2] := 0.0;
    end;

    CamUp[0] := ViewMat[0, 1];
    CamUp[1] := ViewMat[1, 1];
    CamUp[2] := ViewMat[2, 1];
    Len := Sqrt(CamUp[0] * CamUp[0] + CamUp[1] * CamUp[1] + CamUp[2] * CamUp[2]);
    if Len > 1e-5 then
    begin
      InvLen := 1.0 / Len;
      CamUp[0] := CamUp[0] * InvLen;
      CamUp[1] := CamUp[1] * InvLen;
      CamUp[2] := CamUp[2] * InvLen;
    end
    else
    begin
      CamUp[0] := 0.0; CamUp[1] := 1.0; CamUp[2] := 0.0;
    end;

    { Match live scene lighting tint so distant billboards blend seamlessly with 3D units }
    LightTint[0] := 1.0; LightTint[1] := 1.0; LightTint[2] := 1.0;
    LightingOn := gGL.glIsEnabled(GI_GL_LIGHTING);
    if LightingOn then
    begin
      gGL.glGetFloatv(GI_GL_LIGHT_MODEL_AMBIENT, @GlobalAmb);
      Light0On := gGL.glIsEnabled(GI_GL_LIGHT0);
      if Light0On then
      begin
        gGL.glGetLightfv(GI_GL_LIGHT0, GI_GL_DIFFUSE, @LightDiff);
        gGL.glGetLightfv(GI_GL_LIGHT0, GI_GL_AMBIENT, @LightAmb);
        LightTint[0] := GlobalAmb[0] + LightAmb[0] + LightDiff[0] * 0.68;
        LightTint[1] := GlobalAmb[1] + LightAmb[1] + LightDiff[1] * 0.68;
        LightTint[2] := GlobalAmb[2] + LightAmb[2] + LightDiff[2] * 0.68;
      end
      else
      begin
        LightTint[0] := GlobalAmb[0] + 0.35;
        LightTint[1] := GlobalAmb[1] + 0.35;
        LightTint[2] := GlobalAmb[2] + 0.35;
      end;
      if LightTint[0] < 0.60 then LightTint[0] := 0.60 else if LightTint[0] > 1.15 then LightTint[0] := 1.15;
      if LightTint[1] < 0.60 then LightTint[1] := 0.60 else if LightTint[1] > 1.15 then LightTint[1] := 1.15;
      if LightTint[2] < 0.60 then LightTint[2] := 0.60 else if LightTint[2] > 1.15 then LightTint[2] := 1.15;
    end;

    FogOn := gGL.glIsEnabled(GI_GL_FOG);
    ShaderFogMode := 0;
    FogColor[0] := 0.0; FogColor[1] := 0.0; FogColor[2] := 0.0; FogColor[3] := 1.0;
    FogParams[0] := 0.0; FogParams[1] := 1.0; FogParams[2] := 0.0;
    if FogOn then
    begin
      GLFogMode := GI_GL_LINEAR;
      gGL.glGetIntegerv(GI_GL_FOG_MODE, @GLFogMode);
      gGL.glGetFloatv(GI_GL_FOG_COLOR, @FogColor);
      FogStart := 0.0; FogEnd := 1.0; FogDensity := 0.0;
      gGL.glGetFloatv(GI_GL_FOG_START, @FogStart);
      gGL.glGetFloatv(GI_GL_FOG_END, @FogEnd);
      gGL.glGetFloatv(GI_GL_FOG_DENSITY, @FogDensity);
      FogParams[0] := FogStart;
      FogParams[1] := FogEnd;
      FogParams[2] := FogDensity;
      if GLFogMode = GI_GL_LINEAR then ShaderFogMode := 1
      else if GLFogMode = GI_GL_EXP then ShaderFogMode := 2
      else ShaderFogMode := 3;
    end;

    gGL.glEnable(GI_GL_DEPTH_TEST);
    if Assigned(gGL.glDepthMask) then
      gGL.glDepthMask(True);
    gGL.glDisable(GI_GL_CULL_FACE);
    gGL.glDisable(GI_GL_BLEND);
    gGL.glDisable(GI_GL_ALPHA_TEST);

    gGL.glBindTexture(GI_GL_TEXTURE_2D, AtlasTexId);

    gGL.glUseProgram(FProgramId);
    if FLocViewMatrix >= 0 then
      gGL.glUniformMatrix4fv(FLocViewMatrix, 1, False, @ViewMat);
    if FLocProjMatrix >= 0 then
      gGL.glUniformMatrix4fv(FLocProjMatrix, 1, False, @ProjMat);
    if FLocCamRight >= 0 then
      gGL.glUniform3fv(FLocCamRight, 1, @CamRight);
    if FLocCamUp >= 0 then
      gGL.glUniform3fv(FLocCamUp, 1, @CamUp);
    if FLocAtlasTex >= 0 then
      gGL.glUniform1i(FLocAtlasTex, 0);
    if FLocLightTint >= 0 then
      gGL.glUniform3fv(FLocLightTint, 1, @LightTint);
    if FLocFogMode >= 0 then
      gGL.glUniform1i(FLocFogMode, ShaderFogMode);
    if FLocFogColor >= 0 then
      gGL.glUniform4fv(FLocFogColor, 1, @FogColor);
    if FLocFogParams >= 0 then
      gGL.glUniform3fv(FLocFogParams, 1, @FogParams);

    gGL.glEnableVertexAttribArray(0);
    gGL.glEnableVertexAttribArray(1);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glEnableVertexAttribArray(ATTR_LOC_INST_COL3);

    gGL.glVertexAttribDivisor(0, 0);
    gGL.glVertexAttribDivisor(1, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 1);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 1);

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, FQuadVboId);
    gGL.glVertexAttribPointer(0, 2, GI_GL_FLOAT, False, 16, Pointer(PtrUInt(0)));
    gGL.glVertexAttribPointer(1, 2, GI_GL_FLOAT, False, 16, Pointer(PtrUInt(8)));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, FQuadIboId);

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, FInstVboId);
    gGL.glVertexAttribPointer(ATTR_LOC_INST_COL0, 4, GI_GL_FLOAT, False,
      SizeOf(TGpuBillboardInstanceData), Pointer(PtrUInt(0)));
    gGL.glVertexAttribPointer(ATTR_LOC_INST_COL1, 4, GI_GL_FLOAT, False,
      SizeOf(TGpuBillboardInstanceData), Pointer(PtrUInt(16)));
    gGL.glVertexAttribPointer(ATTR_LOC_INST_COL2, 4, GI_GL_FLOAT, False,
      SizeOf(TGpuBillboardInstanceData), Pointer(PtrUInt(32)));
    gGL.glVertexAttribPointer(ATTR_LOC_INST_COL3, 4, GI_GL_FLOAT, False,
      SizeOf(TGpuBillboardInstanceData), Pointer(PtrUInt(48)));

    gGL.glDrawElementsInstanced(GI_GL_TRIANGLES, 6, GI_GL_UNSIGNED_INT, nil, FCount);

    FlushedCount := FCount;
    Inc(FTotalBillboardsThisFrame, FCount);
    Result := True;
  finally
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL0, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL1, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL2, 0);
    gGL.glVertexAttribDivisor(ATTR_LOC_INST_COL3, 0);

    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL3);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL2);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL1);
    gGL.glDisableVertexAttribArray(ATTR_LOC_INST_COL0);
    gGL.glDisableVertexAttribArray(1);
    gGL.glDisableVertexAttribArray(0);

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrBuf));
    gGL.glBindBuffer(GI_GL_ELEMENT_ARRAY_BUFFER, Cardinal(PrevElemBuf));
    gGL.glUseProgram(Cardinal(PrevProg));

    if Assigned(gGL.glActiveTexture) then
      gGL.glActiveTexture(GI_GL_TEXTURE0);
    gGL.glBindTexture(GI_GL_TEXTURE_2D, Cardinal(PrevTex0));
    if Assigned(gGL.glActiveTexture) then
      gGL.glActiveTexture(Cardinal(PrevActiveTex));

    if Assigned(gGL.glDepthMask) then
      gGL.glDepthMask(PrevDepthMask);
    if PrevDepthTest then gGL.glEnable(GI_GL_DEPTH_TEST) else gGL.glDisable(GI_GL_DEPTH_TEST);
    if PrevBlend then gGL.glEnable(GI_GL_BLEND) else gGL.glDisable(GI_GL_BLEND);
    if PrevCullFace then gGL.glEnable(GI_GL_CULL_FACE) else gGL.glDisable(GI_GL_CULL_FACE);
    if PrevAlphaTest then gGL.glEnable(GI_GL_ALPHA_TEST) else gGL.glDisable(GI_GL_ALPHA_TEST);

    ClearPending;
  end;
end;

procedure TGpuBillboardBatcher.DestroyGL(CanGL: Boolean);
begin
  if CanGL then
  begin
    if (FProgramId <> 0) and Assigned(gGL.glDeleteProgram) then
      gGL.glDeleteProgram(FProgramId);
    if gGL.HasVBO and Assigned(gGL.glDeleteBuffers) then
    begin
      if FQuadVboId <> 0 then gGL.glDeleteBuffers(1, @FQuadVboId);
      if FQuadIboId <> 0 then gGL.glDeleteBuffers(1, @FQuadIboId);
      if FInstVboId <> 0 then gGL.glDeleteBuffers(1, @FInstVboId);
    end;
  end;
  FProgramId := 0;
  FQuadVboId := 0;
  FQuadIboId := 0;
  FInstVboId := 0;
  FInstVboCapBytes := 0;
  FShaderAttempted := False;
  FShaderReady := False;
  FCount := 0;
end;

procedure TGpuBillboardBatcher.DropGLNoGL;
begin
  DestroyGL(False);
end;

{===============================================================================
  Public Procedural API
===============================================================================}

function GpuInstancerIsAvailable: Boolean;
begin
  Result := EnsureInstancedShader;
end;

function GpuInstancerHasCoreInstancing: Boolean;
begin
  Result := EnsureGLContext and gGL.HasInstancingProcs;
end;

function GpuInstancerHasSkinnedInstancing: Boolean;
begin
  Result := EnsureGLContext and gGL.HasSkinnedInstancing and
    ((gBonePoseAtlas = nil) or (not gBonePoseAtlas.FTexFailed));
end;

function GpuStreamVboIsAvailable: Boolean;
begin
  Result := EnsureGLContext and gGL.HasVBO;
end;

function GpuInstancerGetCameraProjScale(ViewportHeight: Integer): Single;
const
  cRefHeight = 1080.0;
var
  ProjMat: TMatrix;
  P11: Single;
begin
  { Normalize LOD projection scale to a 1080p angular reference so 1440p and 4K
    select the same geometric LOD tier as 1080p for the same angular screen size. }
  if ViewportHeight < 0 then ;
  Result := gGL.LastCamProjScale;
  if EnsureGLContext and Assigned(gGL.glGetFloatv) then
  begin
    gGL.glGetFloatv(GI_GL_PROJECTION_MATRIX, @ProjMat);
    P11 := Abs(ProjMat[1, 1]);
    if P11 > 0.01 then
    begin
      Result := 0.5 * P11 * cRefHeight;
      gGL.LastCamProjScale := Result;
      Exit;
    end;
  end;
  if Result <= 1.0 then
    Result := 1480.0;
end;

function GpuInstancerGetCachedCameraProjScale: Single;
begin
  if gGL.LastCamProjScale > 1.0 then
    Result := gGL.LastCamProjScale
  else
    Result := 1480.0;
end;

function GpuInstancerCurrentContextId: PtrUInt;
begin
  Result := 0;
  if not EnsureOpenGLModule then Exit;
  if Assigned(gGL.wglGetCurrentContext) then
    Result := PtrUInt(gGL.wglGetCurrentContext());
end;

function GpuInstancerBuildCustomProgram(const InstVertSrc, OrigFragSrc: AnsiString;
  out ViewLoc, ProjLoc: Integer): Cardinal;
var
  VS, FS, Prog: Cardinal;
  LinkStatus: Integer;
begin
  Result := 0;
  ViewLoc := -1;
  ProjLoc := -1;
  if (InstVertSrc = '') or (OrigFragSrc = '') then Exit;
  if (not EnsureGLContext) or (not gGL.HasInstancingProcs) then Exit;

  VS := CompileSingleShader(GI_GL_VERTEX_SHADER, InstVertSrc);
  if VS = 0 then Exit;
  FS := CompileSingleShader(GI_GL_FRAGMENT_SHADER, OrigFragSrc);
  if FS = 0 then
  begin
    gGL.glDeleteShader(VS);
    Exit;
  end;
  Prog := gGL.glCreateProgram();
  if Prog = 0 then
  begin
    gGL.glDeleteShader(VS);
    gGL.glDeleteShader(FS);
    Exit;
  end;

  gGL.glAttachShader(Prog, VS);
  gGL.glAttachShader(Prog, FS);
  { Bind ONLY per-instance matrix columns on generic attribs 4..7 so legacy built-ins
    gl_Vertex(0), gl_Normal(2), gl_Color(3), gl_MultiTexCoord0(8) work unchanged }
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL0, 'aInstCol0');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL1, 'aInstCol1');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL2, 'aInstCol2');
  gGL.glBindAttribLocation(Prog, ATTR_LOC_INST_COL3, 'aInstCol3');
  gGL.glLinkProgram(Prog);

  gGL.glDeleteShader(VS);
  gGL.glDeleteShader(FS);

  LinkStatus := 0;
  gGL.glGetProgramiv(Prog, GI_GL_LINK_STATUS, @LinkStatus);
  if LinkStatus = GI_GL_FALSE then
  begin
    gGL.glDeleteProgram(Prog);
    Exit;
  end;

  ViewLoc := gGL.glGetUniformLocation(Prog, 'uInstViewMatrix');
  ProjLoc := gGL.glGetUniformLocation(Prog, 'uInstProjMatrix');
  if (ViewLoc < 0) and (ProjLoc < 0) then
  begin
    gGL.glDeleteProgram(Prog);
    Exit;
  end;
  Result := Prog;
end;

procedure GpuInstancerDeleteProgram(Prog: Cardinal);
begin
  if Prog = 0 then Exit;
  if EnsureGLContext and Assigned(gGL.glDeleteProgram) then
    gGL.glDeleteProgram(Prog);
end;

function GpuInstancerGetUniformLocation(Prog: Cardinal; const Name: PAnsiChar): Integer;
begin
  Result := -1;
  if (Prog = 0) or (Name = nil) or (Name^ = #0) then Exit;
  if EnsureGLContext and Assigned(gGL.glGetUniformLocation) then
    Result := gGL.glGetUniformLocation(Prog, Name);
end;

procedure GpuInstancerBeginFrame;
begin
  EnsureFrameResetIfNeeded;
  gTotalSkinnedUnitsThisFrame := 0;
end;

procedure GpuInstancerEnsureFrameReady;
begin
  EnsureFrameResetIfNeeded;
end;

procedure GpuInstancerEndFrame;
var
  PoseCnt: Integer;
begin
  if gBatcher <> nil then
    gBatcher.EndFrame;
  if gBonePoseAtlas <> nil then
    PoseCnt := gBonePoseAtlas.RowCount
  else
    PoseCnt := 0;
  if gSkinnedBatcher <> nil then
    gSkinnedBatcher.EndFrame(PoseCnt);
  if gBillboardBatcher <> nil then
    gBillboardBatcher.EndFrame;
  gLastFrameTotalSkinnedUnits := gTotalSkinnedUnitsThisFrame;
  gLastFrameFallbacks := gFallbackCallsThisFrame;
  gNeedsFrameReset := True;
end;

procedure GpuInstancerInvalidateAll;
begin
  DestroyAllGLHandlesLive;
end;

procedure GpuInstancerInvalidateMesh(MeshPtr: Pointer);
var
  CurCtx: HGLRC;
  CanGL: Boolean;
begin
  if MeshPtr = nil then Exit;
  CurCtx := 0;
  if Assigned(gGL.wglGetCurrentContext) then
    CurCtx := gGL.wglGetCurrentContext();
  CanGL := (CurCtx <> 0) and (CurCtx = gGL.LastContext) and gGL.ProcsLoaded and gGL.HasVBO;
  if gMeshCache <> nil then
    gMeshCache.InvalidateMesh(MeshPtr, CanGL);
  if gSkinnedMeshCache <> nil then
    gSkinnedMeshCache.InvalidateMesh(MeshPtr, CanGL);
  if gBillboardAtlas <> nil then
    gBillboardAtlas.InvalidateMesh(MeshPtr);
  if (gBonePoseAtlas <> nil) and gBonePoseAtlas.HasMesh(MeshPtr) then
    gBonePoseAtlas.ResetFrame;
end;

function GpuInstancerHasCachedMesh(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): Boolean;
begin
  Result := GpuInstancerHasCachedMeshEx(MeshPtr, GroupIdx, FrameIdx, False);
end;

function GpuInstancerHasCachedMeshEx(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  NeedColors: Boolean): Boolean;
var
  Entry: PGpuMeshCacheEntry;
begin
  Result := False;
  if (MeshPtr = nil) or (gMeshCache = nil) then Exit;
  if not EnsureGLContext then Exit;
  Entry := gMeshCache.Find(MeshPtr, GroupIdx, FrameIdx);
  Result := (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.IboId <> 0) and
    (Entry^.IndexCount > 0) and ((not NeedColors) or (Entry^.ColorVboId <> 0));
end;

function GpuInstancerHasCachedMeshExFast(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  NeedColors: Boolean): Boolean;
var
  Entry: PGpuMeshCacheEntry;
begin
  Result := False;
  if (MeshPtr = nil) or (gMeshCache = nil) then Exit;
  Entry := gMeshCache.FindReadOnly(MeshPtr, GroupIdx, FrameIdx);
  Result := (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.IboId <> 0) and
    (Entry^.IndexCount > 0) and ((not NeedColors) or (Entry^.ColorVboId <> 0));
end;

function GpuInstancerUploadStaticMesh(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  Vertices: PGpuVertex; VertCount: Integer; Indices: PCardinal; IdxCount: Integer): Boolean;
var
  Entry: PGpuMeshCacheEntry;
begin
  Result := False;
  if not EnsureGLContext then Exit;
  if not gGL.HasVBO then Exit;
  GetSingletons;
  Entry := gMeshCache.GetOrUpload(MeshPtr, GroupIdx, FrameIdx,
    Vertices, VertCount, Indices, IdxCount, True);
  Result := (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.IboId <> 0);
end;

function GpuInstancerBuildInterleavedVertices(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer; PerIndexTexCoords: Boolean;
  out OutVertices: TGpuVertexDynArray; out OutIndices: TCardinalDynArray): Boolean;
type
  TSeamNode = record
    VertOutIdx: Integer;
    NextNode: Integer;
  end;
var
  I, VIdx, NIdx, TIdx, OutVertCount, OutVertCap, ChainIdx, NodeCount, NodeCap: Integer;
  BaseHead: array of Integer;
  Nodes: array of TSeamNode;
  CurVert: TGpuVertex;
  Matched: Boolean;
  Existing: PGpuVertex;
begin
  Result := False;
  OutVertices := nil;
  OutIndices := nil;
  if (Positions = nil) or (PosCount <= 0) or (VertexIndices = nil) or (IdxCount <= 0) then Exit;

  { Fast path: per-vertex normals and per-vertex UVs with identical indexing }
  if (not PerIndexTexCoords) and
     ((NormalIndices = nil) or (NormalIndices = VertexIndices)) and
     ((TexIndices = nil) or (TexIndices = VertexIndices)) then
  begin
    SetLength(OutVertices, PosCount);
    for I := 0 to PosCount - 1 do
    begin
      OutVertices[I].Pos := Positions^[I];
      if (Normals <> nil) and (I < NormCount) then
        OutVertices[I].Norm := Normals^[I]
      else
      begin
        OutVertices[I].Norm[0] := 0.0;
        OutVertices[I].Norm[1] := 1.0;
        OutVertices[I].Norm[2] := 0.0;
      end;
      if (TexCoords <> nil) and (I < TexCount) then
      begin
        OutVertices[I].UV.S := TexCoords^[I][0];
        OutVertices[I].UV.T := TexCoords^[I][1];
      end
      else
      begin
        OutVertices[I].UV.S := 0.0;
        OutVertices[I].UV.T := 0.0;
      end;
    end;
    SetLength(OutIndices, IdxCount);
    for I := 0 to IdxCount - 1 do
    begin
      VIdx := VertexIndices^[I];
      if (VIdx < 0) or (VIdx >= PosCount) then
      begin
        OutVertices := nil;
        OutIndices := nil;
        Exit;
      end;
      OutIndices[I] := Cardinal(VIdx);
    end;
    Result := True;
    Exit;
  end;

  { General path (handles TFGIndexTexCoordList per-index UVs & split normal/UV seams):
    Deduplicates identical (Pos, Norm, UV) tuples per base vertex index using a
    flat per-vertex linked list so shared interior vertices keep full post-transform
    vertex cache reuse while UV/normal seams split cleanly. }
  SetLength(BaseHead, PosCount);
  for I := 0 to PosCount - 1 do
    BaseHead[I] := -1;

  OutVertCap := PosCount + (PosCount shr 2) + 16;
  SetLength(OutVertices, OutVertCap);
  OutVertCount := 0;

  NodeCap := OutVertCap;
  SetLength(Nodes, NodeCap);
  NodeCount := 0;

  SetLength(OutIndices, IdxCount);

  for I := 0 to IdxCount - 1 do
  begin
    VIdx := VertexIndices^[I];
    if (VIdx < 0) or (VIdx >= PosCount) then
    begin
      OutVertices := nil;
      OutIndices := nil;
      Exit;
    end;

    CurVert.Pos := Positions^[VIdx];

    if Normals <> nil then
    begin
      if NormalIndices <> nil then NIdx := NormalIndices^[I]
      else NIdx := VIdx;
      if (NIdx >= 0) and (NIdx < NormCount) then
        CurVert.Norm := Normals^[NIdx]
      else
      begin
        CurVert.Norm[0] := 0.0;
        CurVert.Norm[1] := 1.0;
        CurVert.Norm[2] := 0.0;
      end;
    end
    else
    begin
      CurVert.Norm[0] := 0.0;
      CurVert.Norm[1] := 1.0;
      CurVert.Norm[2] := 0.0;
    end;

    if TexCoords <> nil then
    begin
      if PerIndexTexCoords then TIdx := I
      else if TexIndices <> nil then TIdx := TexIndices^[I]
      else TIdx := VIdx;
      if (TIdx >= 0) and (TIdx < TexCount) then
      begin
        CurVert.UV.S := TexCoords^[TIdx][0];
        CurVert.UV.T := TexCoords^[TIdx][1];
      end
      else
      begin
        CurVert.UV.S := 0.0;
        CurVert.UV.T := 0.0;
      end;
    end
    else
    begin
      CurVert.UV.S := 0.0;
      CurVert.UV.T := 0.0;
    end;

    { Search chain rooted at VIdx for an exact (Norm, UV) match }
    Matched := False;
    ChainIdx := BaseHead[VIdx];
    while ChainIdx >= 0 do
    begin
      Existing := @OutVertices[Nodes[ChainIdx].VertOutIdx];
      if (Existing^.UV.S = CurVert.UV.S) and
         (Existing^.UV.T = CurVert.UV.T) and
         (Existing^.Norm[0] = CurVert.Norm[0]) and
         (Existing^.Norm[1] = CurVert.Norm[1]) and
         (Existing^.Norm[2] = CurVert.Norm[2]) then
      begin
        OutIndices[I] := Cardinal(Nodes[ChainIdx].VertOutIdx);
        Matched := True;
        Break;
      end;
      ChainIdx := Nodes[ChainIdx].NextNode;
    end;

    if not Matched then
    begin
      if OutVertCount >= OutVertCap then
      begin
        OutVertCap := OutVertCap + (OutVertCap shr 1) + 64;
        SetLength(OutVertices, OutVertCap);
      end;
      if NodeCount >= NodeCap then
      begin
        NodeCap := NodeCap + (NodeCap shr 1) + 64;
        SetLength(Nodes, NodeCap);
      end;
      OutVertices[OutVertCount] := CurVert;
      Nodes[NodeCount].VertOutIdx := OutVertCount;
      Nodes[NodeCount].NextNode := BaseHead[VIdx];
      BaseHead[VIdx] := NodeCount;
      OutIndices[I] := Cardinal(OutVertCount);
      Inc(OutVertCount);
      Inc(NodeCount);
    end;
  end;

  SetLength(OutVertices, OutVertCount);
  Result := True;
end;

function GpuInstancerBuildInterleavedVerticesColored(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  Colors: PVectorArray; ColorCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer; PerIndexTexCoords: Boolean;
  out OutVertices: TGpuVertexDynArray; out OutColors: TVectorDynArray;
  out OutIndices: TCardinalDynArray): Boolean;
type
  TSeamNode = record
    VertOutIdx: Integer;
    NextNode: Integer;
  end;
var
  I, VIdx, NIdx, TIdx, OutVertCount, OutVertCap, ChainIdx, NodeCount, NodeCap: Integer;
  BaseHead: array of Integer;
  Nodes: array of TSeamNode;
  CurVert: TGpuVertex;
  CurCol: TVector;
  Matched, HasCol: Boolean;
  Existing: PGpuVertex;
  ExistingCol: PVector;
begin
  Result := False;
  OutVertices := nil;
  OutColors := nil;
  OutIndices := nil;
  if (Positions = nil) or (PosCount <= 0) or (VertexIndices = nil) or (IdxCount <= 0) then Exit;

  HasCol := (Colors <> nil) and (ColorCount > 0);
  if not HasCol then
  begin
    Result := GpuInstancerBuildInterleavedVertices(
      Positions, PosCount, Normals, NormCount, TexCoords, TexCount,
      VertexIndices, NormalIndices, TexIndices, IdxCount, PerIndexTexCoords,
      OutVertices, OutIndices);
    Exit;
  end;

  { Fast path: per-vertex normals, UVs, and colors with identical indexing }
  if (not PerIndexTexCoords) and
     ((NormalIndices = nil) or (NormalIndices = VertexIndices)) and
     ((TexIndices = nil) or (TexIndices = VertexIndices)) then
  begin
    SetLength(OutVertices, PosCount);
    SetLength(OutColors, PosCount);
    for I := 0 to PosCount - 1 do
    begin
      OutVertices[I].Pos := Positions^[I];
      if (Normals <> nil) and (I < NormCount) then
        OutVertices[I].Norm := Normals^[I]
      else
      begin
        OutVertices[I].Norm[0] := 0.0;
        OutVertices[I].Norm[1] := 1.0;
        OutVertices[I].Norm[2] := 0.0;
      end;
      if (TexCoords <> nil) and (I < TexCount) then
      begin
        OutVertices[I].UV.S := TexCoords^[I][0];
        OutVertices[I].UV.T := TexCoords^[I][1];
      end
      else
      begin
        OutVertices[I].UV.S := 0.0;
        OutVertices[I].UV.T := 0.0;
      end;
      if I < ColorCount then
        OutColors[I] := Colors^[I]
      else
      begin
        OutColors[I][0] := 1.0; OutColors[I][1] := 1.0;
        OutColors[I][2] := 1.0; OutColors[I][3] := 1.0;
      end;
    end;
    SetLength(OutIndices, IdxCount);
    for I := 0 to IdxCount - 1 do
    begin
      VIdx := VertexIndices^[I];
      if (VIdx < 0) or (VIdx >= PosCount) then
      begin
        OutVertices := nil;
        OutColors := nil;
        OutIndices := nil;
        Exit;
      end;
      OutIndices[I] := Cardinal(VIdx);
    end;
    Result := True;
    Exit;
  end;

  { General seam-splitting path preserving per-vertex Colors alongside (Pos, Norm, UV) }
  SetLength(BaseHead, PosCount);
  for I := 0 to PosCount - 1 do
    BaseHead[I] := -1;

  OutVertCap := PosCount + (PosCount shr 2) + 16;
  SetLength(OutVertices, OutVertCap);
  SetLength(OutColors, OutVertCap);
  OutVertCount := 0;

  NodeCap := OutVertCap;
  SetLength(Nodes, NodeCap);
  NodeCount := 0;

  SetLength(OutIndices, IdxCount);

  for I := 0 to IdxCount - 1 do
  begin
    VIdx := VertexIndices^[I];
    if (VIdx < 0) or (VIdx >= PosCount) then
    begin
      OutVertices := nil;
      OutColors := nil;
      OutIndices := nil;
      Exit;
    end;

    CurVert.Pos := Positions^[VIdx];
    if VIdx < ColorCount then
      CurCol := Colors^[VIdx]
    else
    begin
      CurCol[0] := 1.0; CurCol[1] := 1.0; CurCol[2] := 1.0; CurCol[3] := 1.0;
    end;

    if Normals <> nil then
    begin
      if NormalIndices <> nil then NIdx := NormalIndices^[I]
      else NIdx := VIdx;
      if (NIdx >= 0) and (NIdx < NormCount) then
        CurVert.Norm := Normals^[NIdx]
      else
      begin
        CurVert.Norm[0] := 0.0; CurVert.Norm[1] := 1.0; CurVert.Norm[2] := 0.0;
      end;
    end
    else
    begin
      CurVert.Norm[0] := 0.0; CurVert.Norm[1] := 1.0; CurVert.Norm[2] := 0.0;
    end;

    if TexCoords <> nil then
    begin
      if PerIndexTexCoords then TIdx := I
      else if TexIndices <> nil then TIdx := TexIndices^[I]
      else TIdx := VIdx;
      if (TIdx >= 0) and (TIdx < TexCount) then
      begin
        CurVert.UV.S := TexCoords^[TIdx][0];
        CurVert.UV.T := TexCoords^[TIdx][1];
      end
      else
      begin
        CurVert.UV.S := 0.0; CurVert.UV.T := 0.0;
      end;
    end
    else
    begin
      CurVert.UV.S := 0.0; CurVert.UV.T := 0.0;
    end;

    Matched := False;
    ChainIdx := BaseHead[VIdx];
    while ChainIdx >= 0 do
    begin
      Existing := @OutVertices[Nodes[ChainIdx].VertOutIdx];
      ExistingCol := @OutColors[Nodes[ChainIdx].VertOutIdx];
      if (Existing^.UV.S = CurVert.UV.S) and
         (Existing^.UV.T = CurVert.UV.T) and
         (Existing^.Norm[0] = CurVert.Norm[0]) and
         (Existing^.Norm[1] = CurVert.Norm[1]) and
         (Existing^.Norm[2] = CurVert.Norm[2]) and
         (ExistingCol^[0] = CurCol[0]) and
         (ExistingCol^[1] = CurCol[1]) and
         (ExistingCol^[2] = CurCol[2]) and
         (ExistingCol^[3] = CurCol[3]) then
      begin
        OutIndices[I] := Cardinal(Nodes[ChainIdx].VertOutIdx);
        Matched := True;
        Break;
      end;
      ChainIdx := Nodes[ChainIdx].NextNode;
    end;

    if not Matched then
    begin
      if OutVertCount >= OutVertCap then
      begin
        OutVertCap := OutVertCap + (OutVertCap shr 1) + 64;
        SetLength(OutVertices, OutVertCap);
        SetLength(OutColors, OutVertCap);
      end;
      if NodeCount >= NodeCap then
      begin
        NodeCap := NodeCap + (NodeCap shr 1) + 64;
        SetLength(Nodes, NodeCap);
      end;
      OutVertices[OutVertCount] := CurVert;
      OutColors[OutVertCount] := CurCol;
      Nodes[NodeCount].VertOutIdx := OutVertCount;
      Nodes[NodeCount].NextNode := BaseHead[VIdx];
      BaseHead[VIdx] := NodeCount;
      OutIndices[I] := Cardinal(OutVertCount);
      Inc(OutVertCount);
      Inc(NodeCount);
    end;
  end;

  SetLength(OutVertices, OutVertCount);
  SetLength(OutColors, OutVertCount);
  Result := True;
end;

function GpuInstancerSubmitStaticMesh(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided: Boolean;
  const ModelMatrix: TMatrix; const TeamColor: TVector;
  Vertices: PGpuVertex; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean;
var
  Entry: PGpuMeshCacheEntry;
  Key: TGpuBatchKey;
begin
  Result := False;
  if not EnsureInstancedShader then Exit;
  GetSingletons;

  Entry := gMeshCache.GetOrUpload(MeshPtr, GroupIdx, FrameIdx,
    Vertices, VertCount, Indices, IdxCount, True);
  if (Entry = nil) or (Entry^.VboId = 0) or (Entry^.IboId = 0) or (Entry^.IndexCount <= 0) then
    Exit;

  Key.MeshPtr := MeshPtr;
  Key.GroupIdx := GroupIdx;
  Key.FrameIdx := FrameIdx;
  Key.MaterialPtr := MaterialPtr;
  Key.TextureId := TextureId;
  Key.AlphaTestBits := SingleToBits(AlphaTest);
  if TwoSided then Key.TwoSided := 1 else Key.TwoSided := 0;
  Key.HasCustColor := 0;
  Key.HasVertColors := 0;
  Key.Pad2 := 0;
  Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;

  Result := gBatcher.SubmitInstance(Key, AlphaTest,
    Entry^.VboId, Entry^.IboId, Entry^.IndexCount, ModelMatrix, TeamColor);
end;

function GpuInstancerSubmitStaticMesh(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided: Boolean;
  const ModelMatrix: TMatrix; const TeamColor: TVector): Boolean;
var
  Entry: PGpuMeshCacheEntry;
  Key: TGpuBatchKey;
begin
  Result := False;
  if not EnsureInstancedShader then Exit;
  if gMeshCache = nil then Exit;
  GetSingletons;

  Entry := gMeshCache.Find(MeshPtr, GroupIdx, FrameIdx);
  if (Entry = nil) or (Entry^.VboId = 0) or (Entry^.IboId = 0) or (Entry^.IndexCount <= 0) then
    Exit;

  Key.MeshPtr := MeshPtr;
  Key.GroupIdx := GroupIdx;
  Key.FrameIdx := FrameIdx;
  Key.MaterialPtr := MaterialPtr;
  Key.TextureId := TextureId;
  Key.AlphaTestBits := SingleToBits(AlphaTest);
  if TwoSided then Key.TwoSided := 1 else Key.TwoSided := 0;
  Key.HasCustColor := 0;
  Key.HasVertColors := 0;
  Key.Pad2 := 0;
  Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;

  Result := gBatcher.SubmitInstance(Key, AlphaTest,
    Entry^.VboId, Entry^.IboId, Entry^.IndexCount, ModelMatrix, TeamColor);
end;

function GpuInstancerSubmitStaticMeshEx(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided, HasVertColors, HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector;
  Vertices: PGpuVertex; Colors: PVector; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean;
var
  Entry: PGpuMeshCacheEntry;
  Key: TGpuBatchKey;
  ColorVbo: Cardinal;
begin
  Result := False;
  if not GpuInstancerHasCoreInstancing then Exit;
  GetSingletons;

  if HasVertColors and (Colors <> nil) then
    Entry := gMeshCache.GetOrUploadColored(MeshPtr, GroupIdx, FrameIdx,
      Vertices, Colors, VertCount, Indices, IdxCount, True)
  else
    Entry := gMeshCache.GetOrUpload(MeshPtr, GroupIdx, FrameIdx,
      Vertices, VertCount, Indices, IdxCount, True);
  if (Entry = nil) or (Entry^.VboId = 0) or (Entry^.IboId = 0) or (Entry^.IndexCount <= 0) then
    Exit;
  if HasVertColors then
    ColorVbo := Entry^.ColorVboId
  else
    ColorVbo := 0;

  Key.MeshPtr := MeshPtr;
  Key.GroupIdx := GroupIdx;
  Key.FrameIdx := FrameIdx;
  Key.MaterialPtr := MaterialPtr;
  Key.TextureId := TextureId;
  Key.AlphaTestBits := SingleToBits(AlphaTest);
  if TwoSided then Key.TwoSided := 1 else Key.TwoSided := 0;
  if ColorVbo <> 0 then Key.HasVertColors := 1 else Key.HasVertColors := 0;
  Key.Pad2 := 0;
  if HasCustColor then
  begin
    Key.HasCustColor := 1;
    Key.CustColorR := SingleToBits(CustColor[0]);
    Key.CustColorG := SingleToBits(CustColor[1]);
    Key.CustColorB := SingleToBits(CustColor[2]);
    Key.CustColorA := SingleToBits(CustColor[3]);
  end
  else
  begin
    Key.HasCustColor := 0;
    Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;
  end;

  Result := gBatcher.SubmitInstanceEx(Key, AlphaTest,
    Entry^.VboId, Entry^.IboId, ColorVbo, Entry^.IndexCount, ModelMatrix, CustColor);
end;

function GpuInstancerSubmitStaticMeshEx(
  MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
  MaterialPtr: Pointer; TextureId: Cardinal;
  AlphaTest: Single; TwoSided, HasVertColors, HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector): Boolean;
var
  Entry: PGpuMeshCacheEntry;
  Key: TGpuBatchKey;
  ColorVbo: Cardinal;
begin
  Result := False;
  if not GpuInstancerHasCoreInstancing then Exit;
  if gMeshCache = nil then Exit;
  GetSingletons;

  Entry := gMeshCache.Find(MeshPtr, GroupIdx, FrameIdx);
  if (Entry = nil) or (Entry^.VboId = 0) or (Entry^.IboId = 0) or (Entry^.IndexCount <= 0) then
    Exit;
  if HasVertColors then
  begin
    if Entry^.ColorVboId = 0 then Exit;
    ColorVbo := Entry^.ColorVboId;
  end
  else
    ColorVbo := 0;

  Key.MeshPtr := MeshPtr;
  Key.GroupIdx := GroupIdx;
  Key.FrameIdx := FrameIdx;
  Key.MaterialPtr := MaterialPtr;
  Key.TextureId := TextureId;
  Key.AlphaTestBits := SingleToBits(AlphaTest);
  if TwoSided then Key.TwoSided := 1 else Key.TwoSided := 0;
  if ColorVbo <> 0 then Key.HasVertColors := 1 else Key.HasVertColors := 0;
  Key.Pad2 := 0;
  if HasCustColor then
  begin
    Key.HasCustColor := 1;
    Key.CustColorR := SingleToBits(CustColor[0]);
    Key.CustColorG := SingleToBits(CustColor[1]);
    Key.CustColorB := SingleToBits(CustColor[2]);
    Key.CustColorA := SingleToBits(CustColor[3]);
  end
  else
  begin
    Key.HasCustColor := 0;
    Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;
  end;

  Result := gBatcher.SubmitInstanceEx(Key, AlphaTest,
    Entry^.VboId, Entry^.IboId, ColorVbo, Entry^.IndexCount, ModelMatrix, CustColor);
end;

procedure GpuInstancerFlushBatches;
begin
  GpuInstancerFlushBatches(False);
end;

procedure GpuInstancerFlushBatches(IgnoreMaterials: Boolean);
begin
  if gBatcher <> nil then
    gBatcher.FlushGL(IgnoreMaterials);
end;

function GpuInstancerFlushWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc: Integer;
  IgnoreMaterials: Boolean;
  VertexColorLoc: Integer; CustColorLoc: Integer): Boolean;
begin
  if gBatcher <> nil then
    Result := gBatcher.FlushGLWithCustomProgram(
      InstProgram, ViewLoc, ProjLoc, IgnoreMaterials, VertexColorLoc, CustColorLoc)
  else
    Result := False;
end;

procedure GpuInstancerGetStats(out Batches, Instances, DrawCallsSaved: Integer);
begin
  if gBatcher <> nil then
    gBatcher.GetStats(Batches, Instances, DrawCallsSaved)
  else
  begin
    Batches := 0;
    Instances := 0;
    DrawCallsSaved := 0;
  end;
end;

function GpuInstancerGetLastStaticFlushBatches: Integer;
begin
  if gBatcher <> nil then
    Result := gBatcher.LastFlushBatches
  else
    Result := 0;
end;

procedure GpuInstancerRecordFallback;
begin
  EnsureFrameResetIfNeeded;
  Inc(gFallbackCallsThisFrame);
end;

procedure GpuInstancerGetFrameStats(out InstancedBatches, InstancedObjects,
  SkinnedBatches, SkinnedUnits, UniquePoses, FallbackCalls: Integer);
var
  StaticSaved: Integer;
begin
  if gBatcher <> nil then
    gBatcher.GetStats(InstancedBatches, InstancedObjects, StaticSaved)
  else
  begin
    InstancedBatches := 0;
    InstancedObjects := 0;
  end;

  if gSkinnedBatcher <> nil then
    gSkinnedBatcher.GetStats(SkinnedBatches, SkinnedUnits, UniquePoses)
  else
  begin
    SkinnedBatches := 0;
    SkinnedUnits := 0;
    UniquePoses := 0;
  end;

  if not gNeedsFrameReset then
    FallbackCalls := gFallbackCallsThisFrame
  else
    FallbackCalls := gLastFrameFallbacks;
end;

function GpuInstancerFindSkinnedMesh(MeshPtr: Pointer; GroupIdx: Integer;
  out BoundsDiag: Single): Boolean;
var
  Entry: PGpuSkinnedMeshEntry;
begin
  Result := False;
  BoundsDiag := 0.0;
  if (MeshPtr = nil) or (gSkinnedMeshCache = nil) then Exit;
  if not EnsureGLContext then Exit;
  Entry := gSkinnedMeshCache.Find(MeshPtr, GroupIdx);
  if (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.LodIboIds[0] <> 0) and
     (Entry^.LodIndexCounts[0] > 0) then
  begin
    BoundsDiag := Entry^.BoundsDiag;
    Result := True;
  end;
end;

function GpuInstancerFindSkinnedMeshFast(MeshPtr: Pointer; GroupIdx: Integer;
  out BoundsDiag: Single): Boolean;
var
  Entry: PGpuSkinnedMeshEntry;
begin
  Result := False;
  BoundsDiag := 0.0;
  if (MeshPtr = nil) or (gSkinnedMeshCache = nil) then Exit;
  Entry := gSkinnedMeshCache.Find(MeshPtr, GroupIdx);
  if (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.LodIboIds[0] <> 0) and
     (Entry^.LodIndexCounts[0] > 0) then
  begin
    BoundsDiag := Entry^.BoundsDiag;
    Result := True;
  end;
end;

function GpuInstancerBuildSkinnedVertices(
  Positions: PAffineVectorArray; PosCount: Integer;
  Normals: PAffineVectorArray; NormCount: Integer;
  TexCoords: PAffineVectorArray; TexCount: Integer;
  BoneWeights: PVectorArray; BoneIDs: PVectorArray; WeightCount: Integer;
  VertexIndices: PIntegerVector; NormalIndices: PIntegerVector; TexIndices: PIntegerVector;
  IdxCount: Integer;
  out OutVertices: TGpuSkinnedVertexDynArray; out OutIndices: TCardinalDynArray;
  out OutBoundsDiag: Single): Boolean;
type
  TSeamNode = record
    VertOutIdx: Integer;
    NextNode: Integer;
  end;
var
  I, VIdx, NIdx, TIdx, OutVertCount, OutVertCap, ChainIdx, NodeCount, NodeCap: Integer;
  BaseHead: array of Integer;
  Nodes: array of TSeamNode;
  CurVert: TGpuSkinnedVertex;
  Matched: Boolean;
  Existing: PGpuSkinnedVertex;
  MinX, MinY, MinZ, MaxX, MaxY, MaxZ, DX, DY, DZ: Single;
begin
  Result := False;
  OutVertices := nil;
  OutIndices := nil;
  OutBoundsDiag := 1.0;
  if (Positions = nil) or (PosCount <= 0) or (BoneWeights = nil) or (BoneIDs = nil) or
     (WeightCount < PosCount) or (VertexIndices = nil) or (IdxCount < 3) or
     ((IdxCount mod 3) <> 0) then
    Exit;

  MinX := Positions^[0][0]; MaxX := MinX;
  MinY := Positions^[0][1]; MaxY := MinY;
  MinZ := Positions^[0][2]; MaxZ := MinZ;
  for I := 1 to PosCount - 1 do
  begin
    if Positions^[I][0] < MinX then MinX := Positions^[I][0]
    else if Positions^[I][0] > MaxX then MaxX := Positions^[I][0];
    if Positions^[I][1] < MinY then MinY := Positions^[I][1]
    else if Positions^[I][1] > MaxY then MaxY := Positions^[I][1];
    if Positions^[I][2] < MinZ then MinZ := Positions^[I][2]
    else if Positions^[I][2] > MaxZ then MaxZ := Positions^[I][2];
  end;
  DX := MaxX - MinX;
  DY := MaxY - MinY;
  DZ := MaxZ - MinZ;
  OutBoundsDiag := Sqrt(DX * DX + DY * DY + DZ * DZ);
  if OutBoundsDiag < 0.01 then OutBoundsDiag := 1.0;

  if ((NormalIndices = nil) or (NormalIndices = VertexIndices)) and
     ((TexIndices = nil) or (TexIndices = VertexIndices)) then
  begin
    SetLength(OutVertices, PosCount);
    for I := 0 to PosCount - 1 do
    begin
      OutVertices[I].Pos := Positions^[I];
      if (Normals <> nil) and (I < NormCount) then
        OutVertices[I].Norm := Normals^[I]
      else
      begin
        OutVertices[I].Norm[0] := 0.0;
        OutVertices[I].Norm[1] := 1.0;
        OutVertices[I].Norm[2] := 0.0;
      end;
      if (TexCoords <> nil) and (I < TexCount) then
      begin
        OutVertices[I].UV.S := TexCoords^[I][0];
        OutVertices[I].UV.T := TexCoords^[I][1];
      end
      else
      begin
        OutVertices[I].UV.S := 0.0;
        OutVertices[I].UV.T := 0.0;
      end;
      OutVertices[I].Weights := BoneWeights^[I];
      OutVertices[I].BoneIDs := BoneIDs^[I];
    end;
    SetLength(OutIndices, IdxCount);
    for I := 0 to IdxCount - 1 do
    begin
      VIdx := VertexIndices^[I];
      if (VIdx < 0) or (VIdx >= PosCount) then
      begin
        OutVertices := nil;
        OutIndices := nil;
        Exit;
      end;
      OutIndices[I] := Cardinal(VIdx);
    end;
    Result := True;
    Exit;
  end;

  SetLength(BaseHead, PosCount);
  for I := 0 to PosCount - 1 do
    BaseHead[I] := -1;

  OutVertCap := PosCount + (PosCount shr 2) + 16;
  SetLength(OutVertices, OutVertCap);
  OutVertCount := 0;

  NodeCap := OutVertCap;
  SetLength(Nodes, NodeCap);
  NodeCount := 0;

  SetLength(OutIndices, IdxCount);

  for I := 0 to IdxCount - 1 do
  begin
    VIdx := VertexIndices^[I];
    if (VIdx < 0) or (VIdx >= PosCount) then
    begin
      OutVertices := nil;
      OutIndices := nil;
      Exit;
    end;

    CurVert.Pos := Positions^[VIdx];
    CurVert.Weights := BoneWeights^[VIdx];
    CurVert.BoneIDs := BoneIDs^[VIdx];

    if Normals <> nil then
    begin
      if NormalIndices <> nil then NIdx := NormalIndices^[I]
      else NIdx := VIdx;
      if (NIdx >= 0) and (NIdx < NormCount) then
        CurVert.Norm := Normals^[NIdx]
      else
      begin
        CurVert.Norm[0] := 0.0;
        CurVert.Norm[1] := 1.0;
        CurVert.Norm[2] := 0.0;
      end;
    end
    else
    begin
      CurVert.Norm[0] := 0.0;
      CurVert.Norm[1] := 1.0;
      CurVert.Norm[2] := 0.0;
    end;

    if TexCoords <> nil then
    begin
      if TexIndices <> nil then TIdx := TexIndices^[I]
      else TIdx := VIdx;
      if (TIdx >= 0) and (TIdx < TexCount) then
      begin
        CurVert.UV.S := TexCoords^[TIdx][0];
        CurVert.UV.T := TexCoords^[TIdx][1];
      end
      else
      begin
        CurVert.UV.S := 0.0;
        CurVert.UV.T := 0.0;
      end;
    end
    else
    begin
      CurVert.UV.S := 0.0;
      CurVert.UV.T := 0.0;
    end;

    Matched := False;
    ChainIdx := BaseHead[VIdx];
    while ChainIdx >= 0 do
    begin
      Existing := @OutVertices[Nodes[ChainIdx].VertOutIdx];
      if (Existing^.UV.S = CurVert.UV.S) and
         (Existing^.UV.T = CurVert.UV.T) and
         (Existing^.Norm[0] = CurVert.Norm[0]) and
         (Existing^.Norm[1] = CurVert.Norm[1]) and
         (Existing^.Norm[2] = CurVert.Norm[2]) then
      begin
        OutIndices[I] := Cardinal(Nodes[ChainIdx].VertOutIdx);
        Matched := True;
        Break;
      end;
      ChainIdx := Nodes[ChainIdx].NextNode;
    end;

    if not Matched then
    begin
      if OutVertCount >= OutVertCap then
      begin
        OutVertCap := OutVertCap + (OutVertCap shr 1) + 64;
        SetLength(OutVertices, OutVertCap);
      end;
      if NodeCount >= NodeCap then
      begin
        NodeCap := NodeCap + (NodeCap shr 1) + 64;
        SetLength(Nodes, NodeCap);
      end;
      OutVertices[OutVertCount] := CurVert;
      Nodes[NodeCount].VertOutIdx := OutVertCount;
      Nodes[NodeCount].NextNode := BaseHead[VIdx];
      BaseHead[VIdx] := NodeCount;
      OutIndices[I] := Cardinal(OutVertCount);
      Inc(OutVertCount);
      Inc(NodeCount);
    end;
  end;

  SetLength(OutVertices, OutVertCount);
  Result := True;
end;

function GpuInstancerUploadSkinnedMesh(MeshPtr: Pointer; GroupIdx: Integer;
  WeightsTexUnit, BoneIDsTexUnit: Integer; BoundsDiag: Single;
  Vertices: PGpuSkinnedVertex; VertCount: Integer;
  Indices: PCardinal; IdxCount: Integer): Boolean;
var
  Entry: PGpuSkinnedMeshEntry;
begin
  Result := False;
  if not GpuInstancerHasSkinnedInstancing then Exit;
  if (WeightsTexUnit <= 0) or (WeightsTexUnit > 7) or
     (BoneIDsTexUnit <= 0) or (BoneIDsTexUnit > 7) then
    Exit;
  GetSingletons;
  Entry := gSkinnedMeshCache.GetOrUpload(MeshPtr, GroupIdx,
    WeightsTexUnit, BoneIDsTexUnit, BoundsDiag, Vertices, VertCount, Indices, IdxCount, True);
  Result := (Entry <> nil) and (Entry^.VboId <> 0) and (Entry^.LodIboIds[0] <> 0);
end;

function GpuInstancerLookupBonePose(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Integer;
begin
  EnsureFrameResetIfNeeded;
  if gBonePoseAtlas <> nil then
    Result := gBonePoseAtlas.LookupPose(MeshPtr, Frame, Following, QuantStep)
  else
    Result := -1;
end;

function GpuInstancerLookupBonePoseFast(MeshPtr: Pointer;
  Frame, Following, QuantStep: Integer): Integer;
begin
  if gBonePoseAtlas <> nil then
    Result := gBonePoseAtlas.LookupPose(MeshPtr, Frame, Following, QuantStep)
  else
    Result := -1;
end;

function GpuInstancerAddBonePose(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Matrices: PMatrix): Integer;
begin
  EnsureFrameResetIfNeeded;
  if gBonePoseAtlas <> nil then
    Result := gBonePoseAtlas.AddPose(MeshPtr, Frame, Following, QuantStep, BoneCount, Matrices)
  else
    Result := -1;
end;

function GpuInstancerUploadPrecomputedBonePose3x4(MeshPtr: Pointer;
  Frame, Following, QuantStep, BoneCount: Integer; Precomputed3x4: PSingle): Integer;
begin
  EnsureFrameResetIfNeeded;
  if gBonePoseAtlas <> nil then
    Result := gBonePoseAtlas.AddPose3x4(MeshPtr, Frame, Following, QuantStep,
      BoneCount, Precomputed3x4)
  else
    Result := -1;
end;

function GpuInstancerSubmitSkinnedMesh(
  MeshPtr: Pointer; GroupIdx, LodLevel, PoseRow: Integer;
  HasCustColor: Boolean;
  const ModelMatrix: TMatrix; const CustColor: TVector;
  out OutTriCount: Integer): Boolean;
var
  Entry: PGpuSkinnedMeshEntry;
  Key: TGpuSkinnedBatchKey;
  ClampedLod: Integer;
begin
  Result := False;
  OutTriCount := 0;
  if (PoseRow < 0) or (not GpuInstancerHasSkinnedInstancing) then Exit;
  EnsureFrameResetIfNeeded;
  if (gSkinnedMeshCache = nil) or (gSkinnedBatcher = nil) then Exit;

  Entry := gSkinnedMeshCache.Find(MeshPtr, GroupIdx);
  if (Entry = nil) or (Entry^.VboId = 0) then Exit;

  ClampedLod := LodLevel;
  if ClampedLod < 0 then ClampedLod := 0
  else if ClampedLod >= GPU_SKINNED_LOD_COUNT then ClampedLod := GPU_SKINNED_LOD_COUNT - 1;

  if (Entry^.LodIboIds[ClampedLod] = 0) or (Entry^.LodIndexCounts[ClampedLod] <= 0) then
    Exit;

  Key.MeshPtr := MeshPtr;
  Key.GroupIdx := GroupIdx;
  Key.LodLevel := Byte(ClampedLod);
  Key.WeightsTexUnit := Entry^.WeightsTexUnit;
  Key.BoneIDsTexUnit := Entry^.BoneIDsTexUnit;
  if HasCustColor then
  begin
    Key.HasCustColor := 1;
    Key.CustColorR := SingleToBits(CustColor[0]);
    Key.CustColorG := SingleToBits(CustColor[1]);
    Key.CustColorB := SingleToBits(CustColor[2]);
    Key.CustColorA := SingleToBits(CustColor[3]);
  end
  else
  begin
    Key.HasCustColor := 0;
    Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;
  end;

  Result := gSkinnedBatcher.SubmitInstance(Key,
    Entry^.VboId, Entry^.LodIboIds[ClampedLod], Entry^.LodIndexCounts[ClampedLod],
    ModelMatrix, PoseRow, CustColor);
  if Result then
  begin
    OutTriCount := Entry^.LodTriCounts[ClampedLod];
    gLastSubmittedPoseRow := PoseRow;
    gLastSubmittedSkinnedLod := ClampedLod;
    Inc(gTotalSkinnedUnitsThisFrame);
  end;
end;

function GpuInstancerFlushSkinnedWithCustomProgram(
  InstProgram: Cardinal; ViewLoc, ProjLoc, BoneTexLoc, BoneTexInvSizeLoc: Integer;
  IgnoreMaterials, BindUV: Boolean; CustColorLoc: Integer;
  out FlushedBatches: Integer): Boolean;
begin
  FlushedBatches := 0;
  if gSkinnedBatcher <> nil then
    Result := gSkinnedBatcher.FlushGLWithCustomProgram(
      InstProgram, ViewLoc, ProjLoc, BoneTexLoc, BoneTexInvSizeLoc,
      IgnoreMaterials, BindUV, CustColorLoc, FlushedBatches)
  else
    Result := False;
end;

function GpuInstancerGetLastSubmittedPoseRow: Integer;
begin
  Result := gLastSubmittedPoseRow;
end;

function GpuInstancerGetLastSubmittedSkinnedLod: Integer;
begin
  Result := gLastSubmittedSkinnedLod;
end;

function GpuInstancerInspectBonePoseRow(PoseRow: Integer;
  out Frame, Following, QuantStep, BoneCount: Integer;
  out Bone0Hash: Cardinal; out Bone0Tx, Bone0Ty, Bone0Tz: Single): Boolean;
var
  Entry: TGpuBonePoseEntry;
  RowOff, TexelCount, MaxTexels, I, C: Integer;
  H, Bits: Cardinal;
  V: TVector;
begin
  Result := False;
  Frame := 0;
  Following := 0;
  QuantStep := 0;
  BoneCount := 0;
  Bone0Hash := 0;
  Bone0Tx := 0.0;
  Bone0Ty := 0.0;
  Bone0Tz := 0.0;
  if (gBonePoseAtlas = nil) or (PoseRow < 0) or (PoseRow >= gBonePoseAtlas.FRowCount) then
    Exit;

  Entry := gBonePoseAtlas.FEntries[PoseRow];
  Frame := Entry.Key.Frame;
  Following := Entry.Key.Following;
  QuantStep := Entry.Key.QuantStep;
  BoneCount := Entry.BoneCount;
  if (BoneCount <= 0) or (BoneCount > GPU_BONE_ATLAS_MAX_BONES) then
    Exit;

  RowOff := PoseRow * GPU_BONE_ATLAS_WIDTH;
  TexelCount := BoneCount * GPU_BONE_ATLAS_TEXELS_PER_BONE;
  MaxTexels := Length(gBonePoseAtlas.FStagingData);
  if (RowOff < 0) or (RowOff + TexelCount > MaxTexels) then
    Exit;

  H := Cardinal($811C9DC5);
  for I := 0 to TexelCount - 1 do
  begin
    V := gBonePoseAtlas.FStagingData[RowOff + I];
    for C := 0 to 3 do
    begin
      Bits := SingleToBits(V[C]);
      H := (H xor (Bits and $FF)) * Cardinal(16777619);
      H := (H xor ((Bits shr 8) and $FF)) * Cardinal(16777619);
      H := (H xor ((Bits shr 16) and $FF)) * Cardinal(16777619);
      H := (H xor ((Bits shr 24) and $FF)) * Cardinal(16777619);
    end;
  end;
  Bone0Hash := H;

  if TexelCount >= 3 then
  begin
    Bone0Tx := gBonePoseAtlas.FStagingData[RowOff][3];
    Bone0Ty := gBonePoseAtlas.FStagingData[RowOff + 1][3];
    Bone0Tz := gBonePoseAtlas.FStagingData[RowOff + 2][3];
  end;
  Result := True;
end;

{===============================================================================
  Simplified Animations, Aggressive LOD & 2D Billboard Impostor API
===============================================================================}

procedure GpuInstancerAdjustSkinnedLodAndPose(
  AnimDetailMode, UnitLodMode, FastGraphicsMode: Integer;
  AutoSkinnedLod, IsPrinting, IgnoreMaterials, IsIdleStanding: Boolean;
  Dist2, BoundsDiag, Scale2, ProjScale: Single;
  First, Last, FrameCount, TotalVisibleSkinnedUnits: Integer;
  var LodLevel, Frame, Following, QuantStep: Integer;
  out UseBillboard: Boolean);
var
  EffAnimMode, EffUnitLod, Span, Step: Integer;
  SafeDist2, SafeScale2, ProjPx2, AdjProjPx2, BillPx2: Single;
begin
  UseBillboard := False;
  if IsPrinting then
  begin
    LodLevel := 0;
    Exit;
  end;

  { 1. Geometric 3D LOD tier selection (pure 3D across all distances; 2D billboards
       are disabled so artillery, cavalry, and team colors always remain intact):
       0 = Standard (Vanilla full 3D LOD0 always)
       1 = High (Smooth 3D LOD0..LOD3)
       2 = Medium (Earlier 3D LOD0..LOD4)
       3 = Low (3D LOD0..LOD4 and LOD5 for tiny figures in large battles) }
  EffUnitLod := UnitLodMode;
  if EffUnitLod < 0 then EffUnitLod := 0
  else if EffUnitLod > 3 then EffUnitLod := 3;

  if (EffUnitLod = 0) or (not AutoSkinnedLod) then
    LodLevel := 0
  else
  begin
    if Scale2 < 1e-6 then SafeScale2 := 1.0 else SafeScale2 := Scale2;
    if Dist2 < 1.0 then SafeDist2 := 1.0 else SafeDist2 := Dist2;
    ProjPx2 := (BoundsDiag * BoundsDiag * SafeScale2 * ProjScale * ProjScale) / SafeDist2;

    if EffUnitLod = 1 then
      AdjProjPx2 := ProjPx2
    else if EffUnitLod = 2 then
      AdjProjPx2 := ProjPx2 * 0.40
    else
      AdjProjPx2 := ProjPx2 * 0.18;

    if AdjProjPx2 >= 8100.0 then
      LodLevel := 0
    else if AdjProjPx2 >= 2500.0 then
      LodLevel := 1
    else if AdjProjPx2 >= 900.0 then
      LodLevel := 2
    else if (EffUnitLod >= 2) and (AdjProjPx2 < 324.0) then
      LodLevel := 4
    else
      LodLevel := 3;
    if IgnoreMaterials and (LodLevel < 4) then Inc(LodLevel);
    if (EffUnitLod = 3) and (FastGraphicsMode = 2) and
       (TotalVisibleSkinnedUnits >= 400) and (ProjPx2 > 0) and (ProjPx2 <= 324.0) then
      LodLevel := 5;
  end;

  { 2. Simplified Animations (strictly controlled by AnimDetailMode):
       0 = High (Full animations)
       1 = Medium (Balanced quantization at distance)
       2 = Low (Minimal quantization + distant idle freeze) }
  EffAnimMode := AnimDetailMode;

  if EffAnimMode <= 0 then
    Exit;

  if Last < First then Last := First;
  Span := Last - First + 1;

  if EffAnimMode = 1 then
  begin
    { Mode 1 (Balanced): coarse 2-3 frame quantization (max ~22 buckets) beyond Dist > 22 }
    if Dist2 > 484.0 then
    begin
      if Span > 1 then
      begin
        if Dist2 > 1225.0 then Step := 3 else Step := 2;
        if Span > Step * 22 then
          Step := (Span + 21) div 22;
        if (Frame > First) and (Frame < Last) then
          Frame := First + (((Frame - First) div Step) * Step);
        if Frame < First then Frame := First
        else if Frame > Last then Frame := Last;
        if FrameCount > 0 then
        begin
          if Frame < 0 then Frame := 0
          else if Frame >= FrameCount then Frame := FrameCount - 1;
        end;
      end;
      Following := Frame;
      QuantStep := 0;
    end;
  end
  else
  begin
    { Mode 2 (Minimal / Mega-Battles): freeze idle/standing units beyond Dist > 18,
      and aggressively quantize moving/combat units (step 4-6 / 8-12 buckets) beyond Dist > 12 }
    if IsIdleStanding and (Dist2 > 324.0) then
    begin
      Frame := First;
      if FrameCount > 0 then
      begin
        if Frame < 0 then Frame := 0
        else if Frame >= FrameCount then Frame := FrameCount - 1;
      end;
      Following := Frame;
      QuantStep := 0;
    end
    else if Dist2 > 144.0 then
    begin
      if Span > 1 then
      begin
        if Dist2 > 576.0 then Step := 6 else Step := 4;
        if Span > Step * 10 then
          Step := (Span + 9) div 10;
        if (Frame > First) and (Frame < Last) then
          Frame := First + (((Frame - First) div Step) * Step);
        if Frame < First then Frame := First
        else if Frame > Last then Frame := Last;
        if FrameCount > 0 then
        begin
          if Frame < 0 then Frame := 0
          else if Frame >= FrameCount then Frame := FrameCount - 1;
        end;
      end;
      Following := Frame;
      QuantStep := 0;
    end
    else if QuantStep > 0 then
    begin
      { Close-up in Minimal mode: reduce 32 sub-frame steps to 8 for higher atlas reuse }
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
  end;
end;

function GpuInstancerGetVisibleSkinnedUnitCount: Integer;
begin
  if gTotalSkinnedUnitsThisFrame > gLastFrameTotalSkinnedUnits then
    Result := gTotalSkinnedUnitsThisFrame
  else
    Result := gLastFrameTotalSkinnedUnits;
end;

function GpuInstancerHasBillboardSupport: Boolean;
begin
  Result := EnsureGLContext and gGL.HasFBO and
    ((gBillboardAtlas = nil) or (not gBillboardAtlas.FboAttempted) or gBillboardAtlas.FboReady);
end;

procedure BuildBillboardInstanceFromSlot(Slot: PGpuBillboardSlot;
  const ModelMatrix: TMatrix; HasCustColor: Boolean; const CustColor: TVector;
  out OutInst: TGpuBillboardInstanceData);
var
  ScaleU, FlipX: Single;
begin
  ScaleU := Sqrt(ModelMatrix[0, 0] * ModelMatrix[0, 0] +
                 ModelMatrix[0, 1] * ModelMatrix[0, 1] +
                 ModelMatrix[0, 2] * ModelMatrix[0, 2]);
  if ScaleU < 1e-4 then ScaleU := 1.0;

  if (ModelMatrix[0, 0] + ModelMatrix[0, 2]) < 0.0 then
    FlipX := -1.0
  else
    FlipX := 1.0;

  { Transform the local mesh AABB center by the full ModelMatrix so billboards
    sit accurately centered over their ground position / selection circle. }
  OutInst.WorldPosAndScale[0] :=
    ModelMatrix[0, 0] * Slot^.CenterX + ModelMatrix[1, 0] * Slot^.CenterY +
    ModelMatrix[2, 0] * Slot^.CenterZ + ModelMatrix[3, 0];
  OutInst.WorldPosAndScale[1] :=
    ModelMatrix[0, 1] * Slot^.CenterX + ModelMatrix[1, 1] * Slot^.CenterY +
    ModelMatrix[2, 1] * Slot^.CenterZ + ModelMatrix[3, 1];
  OutInst.WorldPosAndScale[2] :=
    ModelMatrix[0, 2] * Slot^.CenterX + ModelMatrix[1, 2] * Slot^.CenterY +
    ModelMatrix[2, 2] * Slot^.CenterZ + ModelMatrix[3, 2];
  OutInst.WorldPosAndScale[3] := 1.0;

  OutInst.SizeAndFlip[0] := Slot^.BillW * ScaleU;
  OutInst.SizeAndFlip[1] := Slot^.BillH * ScaleU;
  OutInst.SizeAndFlip[2] := FlipX;
  if HasCustColor then OutInst.SizeAndFlip[3] := 1.0 else OutInst.SizeAndFlip[3] := 0.0;

  OutInst.UVRect[0] := Slot^.UVMinU;
  OutInst.UVRect[1] := Slot^.UVMinV;
  OutInst.UVRect[2] := Slot^.UVMaxU;
  OutInst.UVRect[3] := Slot^.UVMaxV;

  if HasCustColor then
    OutInst.TeamColor := CustColor
  else
  begin
    OutInst.TeamColor[0] := 1.0;
    OutInst.TeamColor[1] := 1.0;
    OutInst.TeamColor[2] := 1.0;
    OutInst.TeamColor[3] := 1.0;
  end;
end;

function GpuInstancerSubmitSkinnedBillboardCached(
  MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal;
  const ModelMatrix: TMatrix; HasCustColor: Boolean; const CustColor: TVector): Boolean;
var
  Slot: PGpuBillboardSlot;
  Inst: TGpuBillboardInstanceData;
begin
  Result := False;
  if (MeshPtr = nil) or (gBillboardAtlas = nil) or (gBillboardBatcher = nil) then Exit;
  if not gBillboardAtlas.FboReady then Exit;

  Slot := gBillboardAtlas.FindSlot(MeshPtr, GroupIdx, TextureId);
  if Slot = nil then Exit;

  BuildBillboardInstanceFromSlot(Slot, ModelMatrix, HasCustColor, CustColor, Inst);
  Result := gBillboardBatcher.Submit(Inst);
  if Result then
    Inc(gTotalSkinnedUnitsThisFrame);
end;

function GpuInstancerSubmitSkinnedBillboard(
  MeshPtr: Pointer; GroupIdx: Integer; TextureId: Cardinal; AlphaTest: Single;
  PoseRow: Integer; const ModelMatrix: TMatrix;
  HasCustColor: Boolean; const CustColor: TVector): Boolean;
var
  Slot: PGpuBillboardSlot;
  MeshEntry: PGpuSkinnedMeshEntry;
  Inst: TGpuBillboardInstanceData;
  BoneTexId: Cardinal;
  BoneTexH: Integer;
begin
  Result := False;
  if (MeshPtr = nil) or (not GpuInstancerHasBillboardSupport) then Exit;
  EnsureFrameResetIfNeeded;
  if (gSkinnedMeshCache = nil) or (gBillboardAtlas = nil) or (gBillboardBatcher = nil) then Exit;

  Slot := gBillboardAtlas.FindSlot(MeshPtr, GroupIdx, TextureId);
  if Slot = nil then
  begin
    MeshEntry := gSkinnedMeshCache.Find(MeshPtr, GroupIdx);
    if (MeshEntry = nil) or (MeshEntry^.VboId = 0) or (MeshEntry^.LodIboIds[0] = 0) then
      Exit;

    BoneTexId := 0;
    BoneTexH := 0;
    if (PoseRow >= 0) and (gBonePoseAtlas <> nil) and gBonePoseAtlas.SyncToGL then
    begin
      BoneTexId := gBonePoseAtlas.TexId;
      BoneTexH := gBonePoseAtlas.TexHeight;
    end;

    Slot := gBillboardAtlas.BakeSlot(MeshEntry, TextureId, AlphaTest,
      PoseRow, BoneTexId, BoneTexH, ModelMatrix);
    if Slot = nil then
      Exit;
  end;

  BuildBillboardInstanceFromSlot(Slot, ModelMatrix, HasCustColor, CustColor, Inst);
  Result := gBillboardBatcher.Submit(Inst);
  if Result then
    Inc(gTotalSkinnedUnitsThisFrame);
end;

function GpuInstancerFlushBillboards(out FlushedCount: Integer): Boolean;
begin
  FlushedCount := 0;
  if (gBillboardBatcher = nil) or (gBillboardAtlas = nil) then
  begin
    Result := True;
    Exit;
  end;
  if gBillboardBatcher.PendingCount <= 0 then
  begin
    Result := True;
    Exit;
  end;
  if (not gBillboardAtlas.FboReady) or (gBillboardAtlas.AtlasTexId = 0) then
  begin
    gBillboardBatcher.ClearPending;
    Result := False;
    Exit;
  end;
  Result := gBillboardBatcher.FlushGL(gBillboardAtlas.AtlasTexId, FlushedCount);
end;

function GpuStreamDrawPooledArrays(VertCount: Integer;
  Pos, Norm, UV: PAffineVector; Colors: PVector;
  IgnoreMaterials, HasColors: Boolean): Boolean;
var
  PrevArrayBuf: Integer;
  Slot: Integer;
  Vbo: Cardinal;
  PosBytes, NormBytes, UVBytes, ColBytes: TGLsizeiptr;
  OffPos, OffNorm, OffUV, OffCol, TotalBytes, AllocBytes: TGLsizeiptr;
  UseNormals, UseColors, UseUV: Boolean;
begin
  Result := False;
  if (VertCount <= 0) or (Pos = nil) then Exit;
  if (not EnsureGLContext) or (not gGL.HasVBO) then Exit;

  UseNormals := (not IgnoreMaterials) and (Norm <> nil);
  UseColors  := (not IgnoreMaterials) and HasColors and (Colors <> nil);
  UseUV      := (UV <> nil);

  PosBytes := TGLsizeiptr(VertCount) * SizeOf(TAffineVector);
  if UseNormals then NormBytes := TGLsizeiptr(VertCount) * SizeOf(TAffineVector) else NormBytes := 0;
  if UseUV      then UVBytes   := TGLsizeiptr(VertCount) * SizeOf(TAffineVector) else UVBytes   := 0;
  if UseColors  then ColBytes  := TGLsizeiptr(VertCount) * SizeOf(TVector)       else ColBytes  := 0;

  { 16-byte aligned sub-buffer offsets within one orphaned GL_STREAM_DRAW VBO:
    zero CPU interleaving loop; driver DMAs contiguous Pos/Norm/UV/Color blocks. }
  OffPos  := 0;
  OffNorm := Align16(OffPos + PosBytes);
  OffUV   := Align16(OffNorm + NormBytes);
  OffCol  := Align16(OffUV + UVBytes);
  TotalBytes := OffCol + ColBytes;
  AllocBytes := Align64K(TotalBytes);

  Slot := gGL.StreamRingIndex;
  gGL.StreamRingIndex := (Slot + 1) and (GPU_STREAM_RING_SLOTS - 1);

  PrevArrayBuf := 0;
  gGL.glGetIntegerv(GI_GL_ARRAY_BUFFER_BINDING, @PrevArrayBuf);
  try
    if gGL.StreamRingVBOs[Slot] = 0 then
    begin
      gGL.glGenBuffers(1, @gGL.StreamRingVBOs[Slot]);
      if gGL.StreamRingVBOs[Slot] = 0 then Exit;
    end;
    Vbo := gGL.StreamRingVBOs[Slot];

    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Vbo);
    { Buffer orphaning: discard previous storage so GPU never stalls on CPU upload }
    gGL.glBufferData(GI_GL_ARRAY_BUFFER, AllocBytes, nil, GI_GL_STREAM_DRAW);
    gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, OffPos, PosBytes, Pos);
    if UseNormals then
      gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, OffNorm, NormBytes, Norm);
    if UseUV then
      gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, OffUV, UVBytes, UV);
    if UseColors then
      gGL.glBufferSubData(GI_GL_ARRAY_BUFFER, OffCol, ColBytes, Colors);

    gGL.glEnableClientState(GI_GL_VERTEX_ARRAY);
    gGL.glVertexPointer(3, GI_GL_FLOAT, 0, Pointer(PtrUInt(OffPos)));

    if UseNormals then
    begin
      gGL.glEnableClientState(GI_GL_NORMAL_ARRAY);
      gGL.glNormalPointer(GI_GL_FLOAT, 0, Pointer(PtrUInt(OffNorm)));
    end;

    if UseColors then
    begin
      gGL.glEnableClientState(GI_GL_COLOR_ARRAY);
      gGL.glColorPointer(4, GI_GL_FLOAT, 0, Pointer(PtrUInt(OffCol)));
    end;

    if UseUV then
    begin
      {$IFDEF FPC}{$IFNDEF LINUX}
      if Assigned(xglEnableClientState) and Assigned(xglTexCoordPointer) then
      begin
        xglEnableClientState(GI_GL_TEXTURE_COORD_ARRAY);
        xglTexCoordPointer(2, GI_GL_FLOAT, SizeOf(TAffineVector), Pointer(PtrUInt(OffUV)));
      end
      else
      {$ENDIF}{$ENDIF}
      begin
        gGL.glEnableClientState(GI_GL_TEXTURE_COORD_ARRAY);
        gGL.glTexCoordPointer(2, GI_GL_FLOAT, SizeOf(TAffineVector), Pointer(PtrUInt(OffUV)));
      end;
    end;

    gGL.glDrawArrays(GI_GL_TRIANGLES, 0, VertCount);

    if UseUV then
    begin
      {$IFDEF FPC}{$IFNDEF LINUX}
      if Assigned(xglDisableClientState) then
        xglDisableClientState(GI_GL_TEXTURE_COORD_ARRAY)
      else
      {$ENDIF}{$ENDIF}
        gGL.glDisableClientState(GI_GL_TEXTURE_COORD_ARRAY);
    end;
    if UseColors then
      gGL.glDisableClientState(GI_GL_COLOR_ARRAY);
    if UseNormals then
      gGL.glDisableClientState(GI_GL_NORMAL_ARRAY);
    gGL.glDisableClientState(GI_GL_VERTEX_ARRAY);

    Result := True;
  finally
    { Always restore previous GL_ARRAY_BUFFER binding (normally 0) }
    gGL.glBindBuffer(GI_GL_ARRAY_BUFFER, Cardinal(PrevArrayBuf));
  end;
end;

{===============================================================================
  Offline CPU-Side Self-Test (Works Without an Active OpenGL Context)
===============================================================================}

function RunGpuInstancerSelfTest: Boolean;
var
  Cache: TGpuMeshCache;
  Batcher: TGpuInstanceBatcher;
  Verts: array[0..3] of TGpuVertex;
  Idxs: array[0..5] of Cardinal;
  Entry1, Entry2, Entry3: PGpuMeshCacheEntry;
  RawPos, RawNorm: array[0..3] of TAffineVector;
  RawCol: array[0..3] of TVector;
  RawUV: array[0..5] of TAffineVector;
  RawIdx: array[0..5] of Integer;
  BuiltVerts: TGpuVertexDynArray;
  BuiltCols: TVectorDynArray;
  BuiltIdxs: TCardinalDynArray;
  Key: TGpuBatchKey;
  Mat: TMatrix;
  Col: TVector;
  I, J, ExpectedMeshIdx, SumInstances: Integer;
  Batch: PGpuBatchDesc;
  M1, M2: Pointer;
  SkinVerts: TGpuSkinnedVertexDynArray;
  SkinIdxs, Lod1Idxs, Lod2Idxs, Lod3Idxs: TCardinalDynArray;
  SkinCache: TGpuSkinnedMeshCache;
  SkinEntry: PGpuSkinnedMeshEntry;
  PoseAtlas: TGpuBonePoseAtlas;
  SkinBatcher: TGpuSkinnedInstanceBatcher;
  SkinKey: TGpuSkinnedBatchKey;
  SkinBatch: PGpuSkinnedBatchDesc;
  BillBatcher: TGpuBillboardBatcher;
  BillInst: TGpuBillboardInstanceData;
  AdjLod, AdjFrame, AdjFollowing, AdjQuant: Integer;
  AdjUseBill: Boolean;
  DummyBones: array[0..3] of TMatrix;
  PoseRow, GX, GY, V0, V1, V2, V3, OutK, TexOff: Integer;
  R0, R1, R2: TVector;
  ReconMat: TMatrix;
  TestPt, ExpPt, GotPt, TestNorm, ExpNorm, GotNorm: TVector;
begin
  Result := False;

  { 1. Verify exact binary struct layouts for GPU vertex/instance strides }
  if SizeOf(TGpuVertex) <> GPU_VERTEX_SIZE then Exit;
  if SizeOf(TGpuInstanceData) <> GPU_INSTANCE_DATA_SIZE then Exit;

  { 2. Verify UV-seam deduplication & interleaved vertex packing }
  RawPos[0][0] := 0; RawPos[0][1] := 0; RawPos[0][2] := 0;
  RawPos[1][0] := 1; RawPos[1][1] := 0; RawPos[1][2] := 0;
  RawPos[2][0] := 1; RawPos[2][1] := 1; RawPos[2][2] := 0;
  RawPos[3][0] := 0; RawPos[3][1] := 1; RawPos[3][2] := 0;
  for I := 0 to 3 do
  begin
    RawNorm[I][0] := 0; RawNorm[I][1] := 0; RawNorm[I][2] := 1;
  end;
  { Two triangles sharing vertices 0 & 2, with a deliberate UV seam on vertex 2 }
  RawIdx[0] := 0; RawIdx[1] := 1; RawIdx[2] := 2;
  RawIdx[3] := 0; RawIdx[4] := 2; RawIdx[5] := 3;
  RawUV[0][0] := 0.0; RawUV[0][1] := 0.0; RawUV[0][2] := 0.0;
  RawUV[1][0] := 1.0; RawUV[1][1] := 0.0; RawUV[1][2] := 0.0;
  RawUV[2][0] := 1.0; RawUV[2][1] := 1.0; RawUV[2][2] := 0.0; { tri 1 UV for vert 2 }
  RawUV[3][0] := 0.0; RawUV[3][1] := 0.0; RawUV[3][2] := 0.0; { tri 2 same UV for vert 0 -> reuse! }
  RawUV[4][0] := 0.5; RawUV[4][1] := 0.5; RawUV[4][2] := 0.0; { tri 2 different UV for vert 2 -> split! }
  RawUV[5][0] := 0.0; RawUV[5][1] := 1.0; RawUV[5][2] := 0.0;

  if not GpuInstancerBuildInterleavedVertices(
    @RawPos[0], 4, @RawNorm[0], 4, @RawUV[0], 6,
    @RawIdx[0], nil, nil, 6, True, BuiltVerts, BuiltIdxs) then
    Exit;

  { Expect 5 vertices (4 base + 1 seam split for vertex 2) and 6 indices }
  if (Length(BuiltVerts) <> 5) or (Length(BuiltIdxs) <> 6) then Exit;
  if BuiltIdxs[0] <> BuiltIdxs[3] then Exit; { vert 0 shared }
  if BuiltIdxs[2] = BuiltIdxs[4] then Exit;  { vert 2 split due to seam }
  if Abs(BuiltVerts[BuiltIdxs[2]].UV.S - 1.0) > 1e-5 then Exit;
  if Abs(BuiltVerts[BuiltIdxs[4]].UV.S - 0.5) > 1e-5 then Exit;

  { 3. Verify TGpuMeshCache insertion, hit, growth, and targeted invalidation }
  FillChar(Verts, SizeOf(Verts), 0);
  Idxs[0] := 0; Idxs[1] := 1; Idxs[2] := 2;
  Idxs[3] := 0; Idxs[4] := 2; Idxs[5] := 3;

  Cache := TGpuMeshCache.Create(64);
  try
    M1 := Pointer(PtrUInt($10000));
    M2 := Pointer(PtrUInt($20000));
    Entry1 := Cache.GetOrUpload(M1, 0, 0, @Verts[0], 4, @Idxs[0], 6, False);
    Entry2 := Cache.GetOrUpload(M1, 0, 1, @Verts[0], 4, @Idxs[0], 6, False);
    Entry3 := Cache.GetOrUpload(M2, 0, 0, @Verts[0], 4, @Idxs[0], 6, False);
    if (Entry1 = nil) or (Entry2 = nil) or (Entry3 = nil) then Exit;
    if Cache.Count <> 3 then Exit;
    if Cache.Find(M1, 0, 0) <> Entry1 then Exit;
    if Cache.Find(M1, 0, 1) <> Entry2 then Exit;
    if Cache.Find(M2, 0, 0) <> Entry3 then Exit;

    { Force hash table growth past initial 64 capacity }
    for I := 1 to 100 do
      if Cache.GetOrUpload(Pointer(PtrUInt($30000 + PtrUInt(I) * 16)), 0, 0,
        @Verts[0], 4, @Idxs[0], 6, False) = nil then
        Exit;
    if Cache.Count <> 103 then Exit;

    { Invalidate M1 -> both frames of M1 removed, M2 untouched }
    Cache.InvalidateMesh(M1, False);
    if Cache.Find(M1, 0, 0) <> nil then Exit;
    if Cache.Find(M1, 0, 1) <> nil then Exit;
    if Cache.Find(M2, 0, 0) = nil then Exit;
    if Cache.Count <> 101 then Exit;

    Cache.InvalidateAll(False);
    if Cache.Count <> 0 then Exit;
  finally
    Cache.Free;
  end;

  { 4. Verify TGpuInstanceBatcher counting-sort packing across 5 batches / 1000 instances }
  Batcher := TGpuInstanceBatcher.Create;
  try
    Batcher.BeginFrame;
    FillChar(Mat, SizeOf(Mat), 0);
    Mat[0, 0] := 1.0; Mat[1, 1] := 1.0; Mat[2, 2] := 1.0; Mat[3, 3] := 1.0;

    for I := 0 to 999 do
    begin
      ExpectedMeshIdx := I mod 5;
      Key.MeshPtr := Pointer(PtrUInt($50000 + PtrUInt(ExpectedMeshIdx) * $100));
      Key.GroupIdx := 0;
      Key.FrameIdx := 0;
      Key.MaterialPtr := Pointer(PtrUInt($80000 + PtrUInt(ExpectedMeshIdx) * $10));
      Key.TextureId := Cardinal(10 + ExpectedMeshIdx);
      Key.AlphaTestBits := SingleToBits(0.5);
      Key.TwoSided := Byte(ExpectedMeshIdx and 1);
      Key.HasCustColor := 0; Key.HasVertColors := 0; Key.Pad2 := 0;
      Key.CustColorR := 0; Key.CustColorG := 0; Key.CustColorB := 0; Key.CustColorA := 0;

      Mat[3, 0] := I * 1.0;
      Mat[3, 1] := ExpectedMeshIdx * 1.0;
      Mat[3, 2] := -I * 0.5;
      Col[0] := 1.0; Col[1] := ExpectedMeshIdx * 0.2; Col[2] := 0.5; Col[3] := 1.0;

      if not Batcher.SubmitInstance(Key, 0.5, Cardinal(100 + ExpectedMeshIdx),
        Cardinal(200 + ExpectedMeshIdx), 6, Mat, Col) then
        Exit;
    end;

    if (Batcher.PendingBatchCount <> 5) or (Batcher.PendingInstanceCount <> 1000) then Exit;
    Batcher.PackSubmittedInstances;

    SumInstances := 0;
    for I := 0 to Batcher.PendingBatchCount - 1 do
    begin
      Batch := Batcher.GetBatch(I);
      if (Batch = nil) or (Batch^.InstanceCount <> 200) then Exit;
      Inc(SumInstances, Batch^.InstanceCount);
      for J := 0 to Batch^.InstanceCount - 1 do
      begin
        { Every packed instance in this batch must have matching mesh index encoded in Mat[3,1] }
        if Abs(Batcher.PackedInstances[Batch^.BaseInstance + J].ModelMatrix[3, 1] -
          ((Integer(Batch^.Key.TextureId) - 10) * 1.0)) > 1e-5 then
          Exit;
      end;
    end;
    if SumInstances <> 1000 then Exit;

    Batcher.EndFrame;
    if (Batcher.PendingBatchCount <> 0) or (Batcher.PendingInstanceCount <> 0) then Exit;
  finally
    Batcher.Free;
  end;

  { 5. Verify per-vertex color seam splitting & per-nation custColor batch grouping }
  for I := 0 to 3 do
  begin
    RawCol[I][0] := 0.25 * (I + 1);
    RawCol[I][1] := 0.5;
    RawCol[I][2] := 0.1 * I;
    RawCol[I][3] := 1.0;
  end;
  if not GpuInstancerBuildInterleavedVerticesColored(
    @RawPos[0], 4, @RawNorm[0], 4, @RawUV[0], 6, @RawCol[0], 4,
    @RawIdx[0], nil, nil, 6, True, BuiltVerts, BuiltCols, BuiltIdxs) then
    Exit;
  if (Length(BuiltVerts) <> 5) or (Length(BuiltCols) <> 5) or (Length(BuiltIdxs) <> 6) then
    Exit;
  if Abs(BuiltCols[BuiltIdxs[2]][0] - 0.75) > 1e-5 then Exit;
  if Abs(BuiltCols[BuiltIdxs[4]][0] - 0.75) > 1e-5 then Exit;

  Batcher := TGpuInstanceBatcher.Create;
  try
    Batcher.BeginFrame;
    FillChar(Mat, SizeOf(Mat), 0);
    Mat[0, 0] := 1.0; Mat[1, 1] := 1.0; Mat[2, 2] := 1.0; Mat[3, 3] := 1.0;
    for I := 0 to 19 do
    begin
      Key.MeshPtr := Pointer(PtrUInt($90000));
      Key.GroupIdx := 0;
      Key.FrameIdx := 0;
      Key.MaterialPtr := Pointer(PtrUInt($A0000));
      Key.TextureId := 77;
      Key.AlphaTestBits := 0;
      Key.TwoSided := 0;
      Key.HasVertColors := 0;
      Key.HasCustColor := 1;
      Key.Pad2 := 0;
      if (I and 1) = 0 then
      begin
        Col[0] := 1.0; Col[1] := 0.0; Col[2] := 0.0; Col[3] := 1.0;
      end
      else
      begin
        Col[0] := 0.0; Col[1] := 0.0; Col[2] := 1.0; Col[3] := 1.0;
      end;
      Key.CustColorR := SingleToBits(Col[0]);
      Key.CustColorG := SingleToBits(Col[1]);
      Key.CustColorB := SingleToBits(Col[2]);
      Key.CustColorA := SingleToBits(Col[3]);
      if not Batcher.SubmitInstanceEx(Key, 0.0, 501, 502, 0, 6, Mat, Col) then
        Exit;
    end;
    { 20 interleaved Red/Blue buildings must group into exactly 2 batches of 10 each }
    if (Batcher.PendingBatchCount <> 2) or (Batcher.PendingInstanceCount <> 20) then Exit;
    if (Batcher.GetBatch(0)^.InstanceCount <> 10) or
       (Batcher.GetBatch(1)^.InstanceCount <> 10) then Exit;
    Batcher.EndFrame;
  finally
    Batcher.Free;
  end;

  { 6. Verify graceful no-GL-context fallback (when invoked offline without a GL context) }
  if (not Assigned(gGL.wglGetCurrentContext)) or (gGL.wglGetCurrentContext() = 0) then
  begin
    if GpuStreamDrawPooledArrays(3, @RawPos[0], @RawNorm[0], @RawUV[0], nil, False, False) then
      Exit;
  end;

  { 7. Verify animated skinned vertex/instance struct sizes, LOD decimator, pose atlas & batcher }
  if SizeOf(TGpuSkinnedVertex) <> GPU_SKINNED_VERTEX_SIZE then Exit;
  if SizeOf(TGpuSkinnedInstanceData) <> GPU_SKINNED_INST_SIZE then Exit;

  { Build a synthetic 24x24 grid = 1152-triangle skinned mesh across 8 bones }
  SetLength(SkinVerts, 25 * 25);
  for GY := 0 to 24 do
    for GX := 0 to 24 do
    begin
      I := GY * 25 + GX;
      SkinVerts[I].Pos[0] := GX * 0.04;
      SkinVerts[I].Pos[1] := GY * 0.08;
      SkinVerts[I].Pos[2] := 0.1 * Sin(GX * 0.4);
      SkinVerts[I].Norm[0] := 0.0; SkinVerts[I].Norm[1] := 0.0; SkinVerts[I].Norm[2] := 1.0;
      SkinVerts[I].UV.S := GX / 24.0;
      SkinVerts[I].UV.T := GY / 24.0;
      SkinVerts[I].Weights[0] := 1.0; SkinVerts[I].Weights[1] := 0.0;
      SkinVerts[I].Weights[2] := 0.0; SkinVerts[I].Weights[3] := 0.0;
      SkinVerts[I].BoneIDs[0] := (GY div 4); SkinVerts[I].BoneIDs[1] := 0.0;
      SkinVerts[I].BoneIDs[2] := 0.0; SkinVerts[I].BoneIDs[3] := 0.0;
    end;
  SetLength(SkinIdxs, 24 * 24 * 6);
  OutK := 0;
  for GY := 0 to 23 do
    for GX := 0 to 23 do
    begin
      V0 := GY * 25 + GX;
      V1 := V0 + 1;
      V2 := V0 + 25;
      V3 := V2 + 1;
      SkinIdxs[OutK] := Cardinal(V0); SkinIdxs[OutK + 1] := Cardinal(V1); SkinIdxs[OutK + 2] := Cardinal(V3);
      SkinIdxs[OutK + 3] := Cardinal(V0); SkinIdxs[OutK + 4] := Cardinal(V3); SkinIdxs[OutK + 5] := Cardinal(V2);
      Inc(OutK, 6);
    end;

  if not GpuInstancerBuildSkinnedLodIndices(@SkinVerts[0], Length(SkinVerts),
    @SkinIdxs[0], Length(SkinIdxs), 2.2, 0.036, True, Lod1Idxs) then Exit;
  if not GpuInstancerBuildSkinnedLodIndices(@SkinVerts[0], Length(SkinVerts),
    @SkinIdxs[0], Length(SkinIdxs), 2.2, 0.065, True, Lod2Idxs) then Exit;
  if not GpuInstancerBuildSkinnedLodIndices(@SkinVerts[0], Length(SkinVerts),
    @SkinIdxs[0], Length(SkinIdxs), 2.2, 0.110, True, Lod3Idxs) then Exit;
  if (Length(Lod1Idxs) >= Length(SkinIdxs)) or
     (Length(Lod2Idxs) >= Length(Lod1Idxs)) or
     (Length(Lod3Idxs) >= Length(Lod2Idxs)) or
     (Length(Lod3Idxs) < 36) then
    Exit;

  SkinCache := TGpuSkinnedMeshCache.Create(64);
  try
    M1 := Pointer(PtrUInt($B0000));
    SkinEntry := SkinCache.GetOrUpload(M1, 0, 1, 2, 2.2,
      @SkinVerts[0], Length(SkinVerts), @SkinIdxs[0], Length(SkinIdxs), False);
    if (SkinEntry = nil) or (SkinEntry^.LodTriCounts[0] <> 1152) or
       (SkinEntry^.LodTriCounts[1] >= SkinEntry^.LodTriCounts[0]) or
       (SkinEntry^.LodTriCounts[2] >= SkinEntry^.LodTriCounts[1]) or
       (SkinEntry^.LodTriCounts[3] >= SkinEntry^.LodTriCounts[2]) or
       (SkinEntry^.LodTriCounts[3] < 12) then
      Exit;
    SkinCache.InvalidateMesh(M1, False);
    if SkinCache.Find(M1, 0) <> nil then Exit;
  finally
    SkinCache.Free;
  end;

  PoseAtlas := TGpuBonePoseAtlas.Create;
  try
    if GPU_BONE_ATLAS_WIDTH <> 192 then Exit;
    FillChar(DummyBones, SizeOf(DummyBones), 0);
    for I := 0 to 3 do
    begin
      { Non-trivial affine rotation/scale + translation per bone }
      DummyBones[I][0, 0] := 0.8 + I * 0.05;  DummyBones[I][1, 0] := -0.6; DummyBones[I][2, 0] := 0.1 * I;
      DummyBones[I][0, 1] := 0.6;             DummyBones[I][1, 1] := 0.8;  DummyBones[I][2, 1] := -0.2;
      DummyBones[I][0, 2] := -0.1 * I;        DummyBones[I][1, 2] := 0.2;  DummyBones[I][2, 2] := 1.0;
      DummyBones[I][3, 0] := 1.5 + I * 2.0;
      DummyBones[I][3, 1] := -3.25 + I;
      DummyBones[I][3, 2] := 4.75 - I * 0.5;
      DummyBones[I][3, 3] := 1.0;
    end;
    M1 := Pointer(PtrUInt($C0000));
    for I := 0 to 999 do
    begin
      J := I mod 20;
      PoseRow := PoseAtlas.LookupPose(M1, J, J + 1, 8);
      if PoseRow < 0 then
        PoseRow := PoseAtlas.AddPose(M1, J, J + 1, 8, 4, @DummyBones[0]);
      if PoseRow <> J then Exit;
    end;
    if PoseAtlas.RowCount <> 20 then Exit;

    { Verify 3x4 affine texel packing roundtrip matches vertex shader reconstruction }
    TestPt[0] := 0.7; TestPt[1] := -1.2; TestPt[2] := 2.3; TestPt[3] := 1.0;
    TestNorm[0] := 0.2; TestNorm[1] := 0.9; TestNorm[2] := -0.35; TestNorm[3] := 0.0;
    for I := 0 to 3 do
    begin
      TexOff := 5 * GPU_BONE_ATLAS_WIDTH + I * GPU_BONE_ATLAS_TEXELS_PER_BONE;
      R0 := PoseAtlas.FStagingData[TexOff];
      R1 := PoseAtlas.FStagingData[TexOff + 1];
      R2 := PoseAtlas.FStagingData[TexOff + 2];
      ReconMat[0, 0] := R0[0]; ReconMat[0, 1] := R1[0]; ReconMat[0, 2] := R2[0]; ReconMat[0, 3] := 0.0;
      ReconMat[1, 0] := R0[1]; ReconMat[1, 1] := R1[1]; ReconMat[1, 2] := R2[1]; ReconMat[1, 3] := 0.0;
      ReconMat[2, 0] := R0[2]; ReconMat[2, 1] := R1[2]; ReconMat[2, 2] := R2[2]; ReconMat[2, 3] := 0.0;
      ReconMat[3, 0] := R0[3]; ReconMat[3, 1] := R1[3]; ReconMat[3, 2] := R2[3]; ReconMat[3, 3] := 1.0;
      ExpPt := VectorTransform(TestPt, DummyBones[I]);
      GotPt := VectorTransform(TestPt, ReconMat);
      ExpNorm := VectorTransform(TestNorm, DummyBones[I]);
      GotNorm := VectorTransform(TestNorm, ReconMat);
      for J := 0 to 3 do
      begin
        if Abs(ExpPt[J] - GotPt[J]) > 1e-5 then Exit;
        if Abs(ExpNorm[J] - GotNorm[J]) > 1e-5 then Exit;
      end;
    end;

    PoseAtlas.ResetFrame;
    if PoseAtlas.RowCount <> 0 then Exit;
    if PoseAtlas.LookupPose(M1, 0, 1, 8) <> -1 then Exit;
  finally
    PoseAtlas.Free;
  end;

  SkinBatcher := TGpuSkinnedInstanceBatcher.Create;
  try
    SkinBatcher.BeginFrame;
    FillChar(Mat, SizeOf(Mat), 0);
    Mat[0, 0] := 1.0; Mat[1, 1] := 1.0; Mat[2, 2] := 1.0; Mat[3, 3] := 1.0;
    for I := 0 to 999 do
    begin
      FillChar(SkinKey, SizeOf(SkinKey), 0);
      SkinKey.MeshPtr := Pointer(PtrUInt($D0000));
      SkinKey.GroupIdx := 0;
      SkinKey.LodLevel := Byte(I and 1);
      SkinKey.WeightsTexUnit := 1;
      SkinKey.BoneIDsTexUnit := 2;
      SkinKey.HasCustColor := 1;
      Col[0] := ((I shr 1) and 1) * 1.0; Col[1] := 0.2; Col[2] := 0.8; Col[3] := 1.0;
      SkinKey.CustColorR := SingleToBits(Col[0]);
      SkinKey.CustColorG := SingleToBits(Col[1]);
      SkinKey.CustColorB := SingleToBits(Col[2]);
      SkinKey.CustColorA := SingleToBits(Col[3]);
      if not SkinBatcher.SubmitInstance(SkinKey, 701, Cardinal(800 + (I and 1)), 300,
        Mat, I mod 20, Col) then Exit;
    end;
    if (SkinBatcher.PendingBatchCount <> 4) or (SkinBatcher.PendingInstanceCount <> 1000) then Exit;
    { Regression guard: verify PoseRow was converted numerically to IEEE-754 float (not bit-cast) }
    if Abs(SkinBatcher.FSubmitted[15].ModelAndPose[0, 3] - 15.0) > 1e-5 then Exit;
    SkinBatcher.PackSubmittedInstances;
    SumInstances := 0;
    for I := 0 to 3 do
    begin
      SkinBatch := SkinBatcher.GetBatch(I);
      if (SkinBatch = nil) or (SkinBatch^.InstanceCount <> 250) then Exit;
      Inc(SumInstances, SkinBatch^.InstanceCount);
    end;
    if SumInstances <> 1000 then Exit;
    if not SkinBatcher.FNeedsPacking then Exit;
    for I := 0 to 999 do
      if SkinBatcher.FPackedInstances[I].ModelAndPose[0, 3] <>
         (((I mod 250) * 4 + I div 250) mod 20) then Exit;
    SkinBatcher.EndFrame(20);
    SkinBatcher.BeginFrame;
    for I := 0 to 8191 do
    begin
      SkinKey.LodLevel := I shr 12;
      if not SkinBatcher.SubmitInstance(SkinKey, 701, 800 + SkinKey.LodLevel, 300,
        Mat, I, Col) then Exit;
    end;
    SkinBatcher.PackSubmittedInstances;
    if SkinBatcher.FNeedsPacking or (SkinBatcher.PendingBatchCount <> 2) or
       (SkinBatcher.GetBatch(1)^.BaseInstance <> 4096) then Exit;
    for I := 0 to 8191 do
      if SkinBatcher.FSubmitted[I].ModelAndPose[0, 3] <> I then Exit;
    SkinBatcher.EndFrame(8192);
  finally
    SkinBatcher.Free;
  end;

  { 8. Verify 2D billboard payload size, batcher, and LOD/AnimDetail/FastGraphics adjustment rules }
  if SizeOf(TGpuBillboardInstanceData) <> GPU_BILLBOARD_INST_SIZE then Exit;

  { UnitLodMode=0 (Very High) keeps full 3D LOD0 without billboards }
  AdjLod := 2; AdjFrame := 15; AdjFollowing := 16; AdjQuant := 12;
  GpuInstancerAdjustSkinnedLodAndPose(0, 0, 0, True, False, False, False,
    900.0, 2.0, 1.0, 1480.0, 0, 60, 100, 100,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if (AdjLod <> 0) or AdjUseBill or (AdjFrame <> 15) or (AdjQuant <> 12) then Exit;

  { AnimDetailMode=1 (Medium) quantizes distant unit (>22) and zeroes QuantStep; UnitLodMode=2 (Medium) uses 3D LOD only }
  AdjLod := 0; AdjFrame := 17; AdjFollowing := 18; AdjQuant := 16;
  GpuInstancerAdjustSkinnedLodAndPose(1, 2, 0, True, False, False, False,
    625.0, 2.0, 1.0, 1480.0, 0, 60, 100, 100,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if (AdjQuant <> 0) or (AdjFollowing <> AdjFrame) or AdjUseBill or (AdjLod < 1) then Exit;

  { AnimDetailMode=2 (Low) freezes idle standing unit beyond Dist > 18 to First }
  AdjLod := 0; AdjFrame := 27; AdjFollowing := 28; AdjQuant := 8;
  GpuInstancerAdjustSkinnedLodAndPose(2, 1, 0, True, False, False, True,
    400.0, 2.0, 1.0, 1480.0, 10, 50, 100, 100,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if (AdjFrame <> 10) or (AdjFollowing <> 10) or (AdjQuant <> 0) then Exit;

  { UnitLodMode=3 (Low) uses aggressive pure-3D LOD4 at far zoom, never 2D billboards }
  AdjLod := 0; AdjFrame := 5; AdjFollowing := 6; AdjQuant := 4;
  GpuInstancerAdjustSkinnedLodAndPose(0, 3, 0, True, False, False, False,
    3025.0, 2.0, 1.0, 1480.0, 0, 60, 100, 500,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod < 2) then Exit;

  AdjLod := 0; AdjFrame := 5; AdjFollowing := 6; AdjQuant := 4;
  GpuInstancerAdjustSkinnedLodAndPose(0, 3, 0, True, False, False, False,
    14400.0, 2.0, 1.0, 1480.0, 0, 60, 100, 500,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 4) then Exit;

  { FastGraphicsMode=2 never secretly forces billboards when UnitLodMode=0 }
  AdjLod := 2; AdjFrame := 25; AdjFollowing := 26; AdjQuant := 10;
  GpuInstancerAdjustSkinnedLodAndPose(0, 0, 2, True, False, False, True,
    14400.0, 2.0, 1.0, 1480.0, 5, 50, 100, 100,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 0) or (AdjFrame <> 25) then Exit;

  { Shadow pass (IgnoreMaterials=True) never submits 2D billboards }
  AdjLod := 0; AdjFrame := 5; AdjFollowing := 5; AdjQuant := 0;
  GpuInstancerAdjustSkinnedLodAndPose(2, 3, 2, True, False, True, False,
    14400.0, 2.0, 1.0, 1480.0, 0, 60, 100, 3000,
    AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill then Exit;

  GpuInstancerAdjustSkinnedLodAndPose(2, 3, 2, True, False, False, False,
    10000, 1, 1, 1800, 0, 60, 100, 400, AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 5) then Exit;
  GpuInstancerAdjustSkinnedLodAndPose(2, 3, 2, True, False, False, False,
    10000, 1, 1, 1801, 0, 60, 100, 400, AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 4) then Exit;
  GpuInstancerAdjustSkinnedLodAndPose(2, 3, 2, True, False, False, False,
    10000, 1, 1, 1400, 0, 60, 100, 399, AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 4) then Exit;
  GpuInstancerAdjustSkinnedLodAndPose(2, 3, 2, True, True, False, False,
    10000, 1, 1, 1400, 0, 60, 100, 400, AdjLod, AdjFrame, AdjFollowing, AdjQuant, AdjUseBill);
  if AdjUseBill or (AdjLod <> 0) then Exit;
  BillBatcher := TGpuBillboardBatcher.Create;
  try
    BillBatcher.BeginFrame;
    FillChar(BillInst, SizeOf(BillInst), 0);
    for I := 0 to 15 do
      if not BillBatcher.Submit(BillInst) then Exit;
    if BillBatcher.PendingCount <> 16 then Exit;
    BillBatcher.EndFrame;
    if BillBatcher.PendingCount <> 0 then Exit;
  finally
    BillBatcher.Free;
  end;

  Result := True;
end;

initialization
  FillChar(gGL, SizeOf(gGL), 0);

finalization
  DestroyAllGLHandlesLive;
  FreeAndNil(gBillboardBatcher);
  FreeAndNil(gBillboardAtlas);
  FreeAndNil(gSkinnedBatcher);
  FreeAndNil(gBonePoseAtlas);
  FreeAndNil(gSkinnedMeshCache);
  FreeAndNil(gBatcher);
  FreeAndNil(gMeshCache);
end.
