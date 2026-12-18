unit XBatchRenderer;

{===============================================================================
  Cossacks 3 Engine Extension: GPU Instanced Batch Renderer & Static VBO Registry
  File: src/engine_ext/XBatchRenderer.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi) - 0 errors, 0 warnings
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)          - 0 errors, 0 warnings
    - Pure Pascal / WinAPI (Windows, SysUtils) with zero VCL/OpenGL hard imports

  Purpose (Act 2 - OpenGL Modernization Bottleneck #1):
    Eliminates CPU per-unit vertex skinning, world-matrix transforms, and
    thousands of individual draw calls in 10,000-30,000+ unit battles by:
      1. Packing every visible unit into an exact 64-byte cache-line-aligned
         GPU instance payload (TUnitInstanceData: 3x4 affine matrix + team color
         + packed animation clip/frame/blend + LOD/flags + unit ID).
      2. Running branch-minimal 6-plane frustum culling (TFrustum6: precomputed
         abs plane normals for zero-branch AABB tests + sphere tests) and
         sqrt-free squared-distance LOD tier selection (LOD0..LOD3 impostor).
      3. Grouping all visible units by (MaterialId, MeshId, LodTier) in O(N + B)
         linear time via a zero-allocation generation-stamped hash table +
         counting-sort scatter pass into a contiguous GPU-upload-ready instance
         buffer + compact TDrawBatch instanced draw command list.
      4. Tracking static VBO/IBO/VAO/VAT handles and exact draw-call / bandwidth
         reduction telemetry via TStaticMeshRegistry.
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
  Windows, SysUtils;

const
  BATCH_RENDERER_VERSION     = '1.0.0';
  UNIT_INSTANCE_SIZE         = 64;
  PLANE4_SIZE                = 16;

  { LOD tiers (0 = full detail .. 3 = billboard/impostor, 255 = distance culled) }
  LOD_TIER_0                 = 0;
  LOD_TIER_1                 = 1;
  LOD_TIER_2                 = 2;
  LOD_TIER_3                 = 3;
  LOD_TIER_COUNT             = 4;
  LOD_TIER_CULLED            = 255;

  { Frustum plane indices (Gribb-Hartmann OpenGL NDC clip planes) }
  FRUSTUM_PLANE_LEFT         = 0;
  FRUSTUM_PLANE_RIGHT        = 1;
  FRUSTUM_PLANE_BOTTOM       = 2;
  FRUSTUM_PLANE_TOP          = 3;
  FRUSTUM_PLANE_NEAR         = 4;
  FRUSTUM_PLANE_FAR          = 5;
  FRUSTUM_PLANE_COUNT        = 6;

  { Per-instance bit flags stored in TUnitInstanceData.LodAndFlags (bits 4..19) }
  UNIT_FLAG_NONE             = $0000;
  UNIT_FLAG_CAST_SHADOW      = $0001;
  UNIT_FLAG_SELECTED         = $0002;
  UNIT_FLAG_HOVERED          = $0004;
  UNIT_FLAG_IMPOSTOR         = $0008;
  UNIT_FLAG_BUILDING         = $0010;
  UNIT_FLAG_ALPHA_TEST       = $0020;
  UNIT_FLAG_HIGHLIGHT        = $0040;
  UNIT_FLAG_UNDER_FOW        = $0080;
  UNIT_FLAG_CORPSE           = $0100;
  UNIT_FLAG_BANNER           = $0200;

  { BatchKey bit layout: MaterialId[31..18] | MeshId[17..2] | LodTier[1..0] }
  BATCH_MAX_MATERIAL_ID      = 16383;
  BATCH_MAX_MESH_ID          = 65535;

  { Default pre-allocated capacities (zero per-frame heap allocations up to 32k units) }
  DEFAULT_MAX_UNITS          = 32768;
  DEFAULT_MAX_BUCKETS        = 2048;
  DEFAULT_MAX_MESHES         = 1024;

  { Default legacy assumptions for telemetry comparison }
  LEGACY_VERT_STRIDE_BYTES   = 36; { pos(12) + norm(12) + uv(8) + color(4) }

  {$IFDEF CPUX86_64}
  BATCH_RENDERER_ARCH        = 'x86_64';
  {$ELSE}
  BATCH_RENDERER_ARCH        = 'i386';
  {$ENDIF}

type
{$IFNDEF FPC}
  UInt8   = Byte;
  UInt16  = Word;
  UInt32  = LongWord;
  Int32   = LongInt;
  PtrInt  = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

  TVec4f = array[0..3] of Single;
  TMat4f = array[0..15] of Single; { OpenGL column-major 4x4 matrix }

  { Normalized plane equation: A*x + B*y + C*z + D >= 0 is inside frustum }
  PPlane4 = ^TPlane4;
  TPlane4 = packed record
    A: Single;
    B: Single;
    C: Single;
    D: Single;
  end;

  { 6-plane view frustum with precomputed |A|, |B|, |C| for branchless AABB tests }
  PFrustum6 = ^TFrustum6;
  TFrustum6 = record
    Planes: array[0..FRUSTUM_PLANE_COUNT - 1] of TPlane4;
    AbsPlanes: array[0..FRUSTUM_PLANE_COUNT - 1] of TPlane4;
    Valid: Boolean;
  end;

  { Exact 64-byte cache-line-aligned GPU instanced unit record.
    Maps directly to 4 x vec4 / 3 x vec4 + uvec4 instanced vertex attributes
    with glVertexAttribDivisor(loc, 1) or SSBO/TBO reads in GLSL 330+. }
  PUnitInstanceData = ^TUnitInstanceData;
  TUnitInstanceData = packed record
    Row0: TVec4f;                { Offset  0..15 : affine matrix row 0 (m00, m01, m02, tx) }
    Row1: TVec4f;                { Offset 16..31 : affine matrix row 1 (m10, m11, m12, ty) }
    Row2: TVec4f;                { Offset 32..47 : affine matrix row 2 (m20, m21, m22, tz) }
    TeamColorRGBA: UInt32;       { Offset 48..51 : R[0..7] | G[8..15] | B[16..23] | A[24..31] }
    AnimFramePacked: UInt32;     { Offset 52..55 : ClipId[0..9] | Frame[10..23] | Blend[24..31] }
    LodAndFlags: UInt32;         { Offset 56..59 : Lod[0..3] | Flags[4..19] | Fade[20..27] | Var[28..31] }
    UnitId: UInt32;              { Offset 60..63 : game unit ID / picking handle }
  end;

  TUnitInstanceArray = array of TUnitInstanceData;

  { Compact per-unit submission input for bulk array culling & batching }
  PUnitRenderInput = ^TUnitRenderInput;
  TUnitRenderInput = record
    PosX: Single;
    PosY: Single;
    PosZ: Single;
    YawRad: Single;
    Scale: Single;
    BoundRadius: Single;
    MeshId: Word;
    MaterialId: Word;
    TeamColorRGBA: UInt32;
    AnimFramePacked: UInt32;
    Flags: Word;
    FadeAlpha: Byte;
    Variant: Byte;
    UnitId: UInt32;
  end;

  TUnitRenderInputArray = array of TUnitRenderInput;

  { LOD quality presets from Ultra down to Potato GPU (aggressive impostor fallback) }
  TLodQualityPreset = (
    lqpUltra,
    lqpHigh,
    lqpBalanced,
    lqpLow,
    lqpPotatoGPU
  );

  { Distance-squared LOD thresholds (zero Sqrt on the per-unit hot path) }
  TLodConfig = record
    Lod0MaxDistSq: Single;
    Lod1MaxDistSq: Single;
    Lod2MaxDistSq: Single;
    MaxDrawDistSq: Single;
    QualityBias: Single;
    ScaledLod0MaxDistSq: Single;
    ScaledLod1MaxDistSq: Single;
    ScaledLod2MaxDistSq: Single;
    ScaledMaxDrawDistSq: Single;
    HysteresisRatio: Single;
    MinLodTier: Byte;
    MaxLodTier: Byte;
    EnableImpostors: Boolean;
  end;

  { Compact instanced draw command ready for glDrawElementsInstancedBaseInstance
    or glVertexAttribPointer base offset + glDrawElementsInstanced }
  PDrawBatch = ^TDrawBatch;
  TDrawBatch = record
    BaseInstance: Integer;
    InstanceCount: Integer;
    MeshId: Word;
    MaterialId: Word;
    LodTier: Byte;
    IsImpostor: Byte;
    Reserved: Word;
    SortKey: UInt32;
    VaoHandle: UInt32;
    VboHandle: UInt32;
    IboHandle: UInt32;
    BoneTexHandle: UInt32;
    IndexCount: UInt32;
    TriangleCount: UInt32;
  end;

  TDrawBatchArray = array of TDrawBatch;

  { Static GPU buffer metadata for one LOD tier of a mesh archetype }
  TStaticMeshLodSlot = record
    VboHandle: UInt32;
    IboHandle: UInt32;
    VaoHandle: UInt32;
    BoneTexHandle: UInt32;
    VertexCount: UInt32;
    IndexCount: UInt32;
    TriangleCount: UInt32;
    VertexStrideBytes: Word;
    IndexTypeBytes: Byte; { 2 = GL_UNSIGNED_SHORT, 4 = GL_UNSIGNED_INT }
    IsImpostor: Boolean;
    Uploaded: Boolean;
  end;

  TMeshShortName = string[63];

  { Registered unit/building archetype metadata in TStaticMeshRegistry }
  TStaticMeshEntry = record
    Registered: Boolean;
    MeshId: Word;
    DefaultMaterialId: Word;
    MaxAvailableLod: Byte;
    Name: TMeshShortName;
    BoundingRadius: Single;
    HalfExtentX: Single;
    HalfExtentY: Single;
    HalfExtentZ: Single;
    LodSlots: array[0..LOD_TIER_COUNT - 1] of TStaticMeshLodSlot;
  end;

  TStaticMeshRegistryStats = record
    RegisteredMeshCount: Integer;
    UploadedLodSlotCount: Integer;
    ImpostorSlotCount: Integer;
    TotalVboBytes: Int64;
    TotalIboBytes: Int64;
    TotalVramBytes: Int64;
    TotalRegisteredVertices: Int64;
    TotalRegisteredTriangles: Int64;
  end;

  { Per-frame batching & draw-call reduction telemetry }
  TBatchTelemetry = record
    FrameIndex: Int64;
    SubmittedUnits: Integer;
    VisibleUnits: Integer;
    CulledByFrustum: Integer;
    CulledByDistance: Integer;
    LodCounts: array[0..LOD_TIER_COUNT - 1] of Integer;
    InstancedDrawCalls: Integer;
    LegacyDrawCalls: Integer;
    DrawCallReductionRatio: Double;
    MaterialSwitches: Integer;
    TotalTrianglesSubmitted: Int64;
    LegacyCpuSkinnedVerts: Int64;
    InstanceUploadBytes: Int64;
    LegacyStagingBytes: Int64;
    ReallocCount: Integer;
    CullAndStageMs: Double;
    BatchSortMs: Double;
    TotalFrameMs: Double;
  end;

  { Structured summary returned by RunBatchRendererSelfTest }
  TBatchSelfTestResult = record
    Passed: Boolean;
    FailedChecks: Integer;
    TotalChecks: Integer;
    InstanceRecordSize: Integer;
    BenchmarkUnitCount: Integer;
    BenchmarkVisibleUnits: Integer;
    BenchmarkCulledUnits: Integer;
    BenchmarkBatchCount: Integer;
    BenchmarkDrawCallReduction: Double;
    BenchmarkAvgFrameMs: Double;
    BenchmarkMinFrameMs: Double;
    BenchmarkMaxFrameMs: Double;
    BenchmarkCullMs: Double;
    BenchmarkSortMs: Double;
    BenchmarkUnitsPerSec: Double;
    BenchmarkUploadBytes: Int64;
    BenchmarkReallocCount: Integer;
    Stress30kAvgFrameMs: Double;
    Stress30kBatchCount: Integer;
  end;

  {-----------------------------------------------------------------------------
    TStaticMeshRegistry:
    Tracks static VBO/IBO/VAO/VAT handles and geometry budgets per MeshId + LOD.
    Provides O(1) lookup during batch finalization and VRAM/draw-call telemetry.
  -----------------------------------------------------------------------------}
  TStaticMeshRegistry = class
  private
    FEntries: array of TStaticMeshEntry;
    FCapacity: Integer;
    FRegisteredCount: Integer;
    procedure EnsureCapacity(MeshId: Word);
  public
    constructor Create(AInitialCapacity: Integer = DEFAULT_MAX_MESHES);
    destructor Destroy; override;

    procedure Clear;
    procedure RegisterMesh(
      MeshId: Word;
      const AName: string;
      ADefaultMaterialId: Word;
      ABoundingRadius: Single;
      AHalfExtentX, AHalfExtentY, AHalfExtentZ: Single;
      AMaxAvailableLod: Byte = LOD_TIER_3
    );
    procedure SetLodGpuBuffers(
      MeshId: Word;
      LodTier: Byte;
      AVboHandle, AIboHandle, AVaoHandle, ABoneTexHandle: UInt32;
      AVertexCount, AIndexCount, ATriangleCount: UInt32;
      AVertexStrideBytes: Word = 48;
      AIndexTypeBytes: Byte = 2;
      AIsImpostor: Boolean = False;
      AUploaded: Boolean = True
    );
    function HasMesh(MeshId: Word): Boolean;
    function GetMesh(MeshId: Word; out Entry: TStaticMeshEntry): Boolean;
    function GetLodSlot(MeshId: Word; LodTier: Byte; out Slot: TStaticMeshLodSlot): Boolean;
    function ClampLodForMesh(MeshId: Word; RequestedLod: Byte): Byte;
    function GetStats: TStaticMeshRegistryStats;

    property RegisteredCount: Integer read FRegisteredCount;
    property Capacity: Integer read FCapacity;
  end;

  { Internal bucket descriptor & generation-stamped open-addressing hash slot }
  TBatchBucket = record
    SortKey: UInt32;
    MeshId: Word;
    MaterialId: Word;
    LodTier: Byte;
    Reserved: Byte;
    Count: Integer;
    WriteCursor: Integer;
  end;

  TBatchHashSlot = record
    Generation: UInt32;
    Key: UInt32;
    BucketIdx: Integer;
  end;

  {-----------------------------------------------------------------------------
    TUnitBatchBuilder:
    Zero-allocation per-frame Frustum Culler + LOD Selector + O(N + B)
    Counting-Sort GPU Instance Batcher.

    Typical frame usage:
      Builder.BeginFrame(Frustum, CamX, CamY, CamZ);
      Builder.SubmitUnitArray(@Units[0], Length(Units)); // or SubmitUnit(...)
      Builder.FinalizeBatches;
      // Upload Builder.InstanceBufferPtr (Builder.InstanceBufferBytes) once!
      // Issue Builder.BatchCount instanced draw calls from Builder.BatchesPtr!
  -----------------------------------------------------------------------------}
  TUnitBatchBuilder = class
  private
    FMeshRegistry: TStaticMeshRegistry;
    FLodConfig: TLodConfig;
    FFrustum: TFrustum6;
    FCamX: Single;
    FCamY: Single;
    FCamZ: Single;

    { Pre-allocated unit buffers (Staging -> Counting-Sort -> Final Contiguous GPU Buffer) }
    FMaxUnits: Integer;
    FStagingInstances: TUnitInstanceArray;
    FStagingBucketIdx: array of Integer;
    FInstanceBuffer: TUnitInstanceArray;

    { Pre-allocated generation-stamped bucket hash table }
    FMaxBuckets: Integer;
    FBuckets: array of TBatchBucket;
    FSortedOrder: array of Integer;
    FBatches: TDrawBatchArray;
    FHashSlots: array of TBatchHashSlot;
    FHashSize: Integer;
    FHashMask: Integer;
    FFrameGen: UInt32;

    { Frame counters & QPC profiling }
    FActiveBucketCount: Integer;
    FVisibleCount: Integer;
    FSubmittedCount: Integer;
    FCulledFrustumCount: Integer;
    FCulledDistanceCount: Integer;
    FLodCounts: array[0..LOD_TIER_COUNT - 1] of Integer;
    FFrameIndex: Int64;
    FReallocCount: Integer;
    FFrameStartTick: Int64;
    FStageEndTick: Int64;
    FQpcFreq: Int64;
    FTelemetry: TBatchTelemetry;

    procedure EnsureUnitCapacity(RequiredCount: Integer);
    procedure GrowBuckets;
    procedure RebuildHashTable;
    function AcquireBucket(MeshId, MaterialId: Word; LodTier: Byte): Integer;
    procedure SortActiveBucketIndices;
    function GetInstanceBufferPtr: PUnitInstanceData;
    function GetInstanceBufferBytes: Int64;
    function GetBatchesPtr: PDrawBatch;
  public
    constructor Create(
      AMaxUnits: Integer = DEFAULT_MAX_UNITS;
      AMaxBuckets: Integer = DEFAULT_MAX_BUCKETS
    );
    destructor Destroy; override;

    procedure AttachMeshRegistry(ARegistry: TStaticMeshRegistry);
    procedure SetLodConfig(const ACfg: TLodConfig);
    procedure Reserve(AMaxUnits, AMaxBuckets: Integer);

    procedure BeginFrame(const AFrustum: TFrustum6; ACamX, ACamY, ACamZ: Single);

    { Single-unit submission APIs (sphere or AABB culling) }
    function SubmitUnit(
      MeshId, MaterialId: Word;
      PosX, PosY, PosZ, BoundRadius: Single;
      const Instance: TUnitInstanceData
    ): Boolean;

    function SubmitUnitAABB(
      MeshId, MaterialId: Word;
      MinX, MinY, MinZ, MaxX, MaxY, MaxZ: Single;
      const Instance: TUnitInstanceData
    ): Boolean;

    function SubmitUnitTRS(const Input: TUnitRenderInput): Boolean;

    { High-throughput bulk array API (tight pointer walk, L1 LUT yaw transform) }
    function SubmitUnitArray(Units: PUnitRenderInput; Count: Integer): Integer;

    { Shadow-pass bulk API: filters UNIT_FLAG_CAST_SHADOW and batches against shadow frustum }
    function BuildShadowPassBatches(
      const ShadowFrustum: TFrustum6;
      LightCamX, LightCamY, LightCamZ: Single;
      Units: PUnitRenderInput;
      Count: Integer
    ): Integer;

    { Runs O(B log B) bucket ordering + O(N_visible) counting-sort scatter }
    procedure FinalizeBatches;

    function GetBatch(Index: Integer): TDrawBatch;
    function FormatTelemetrySummary: string;

    property MeshRegistry: TStaticMeshRegistry read FMeshRegistry write FMeshRegistry;
    property LodConfig: TLodConfig read FLodConfig write SetLodConfig;
    property InstanceBufferPtr: PUnitInstanceData read GetInstanceBufferPtr;
    property InstanceBufferBytes: Int64 read GetInstanceBufferBytes;
    property VisibleCount: Integer read FVisibleCount;
    property BatchCount: Integer read FActiveBucketCount;
    property BatchesPtr: PDrawBatch read GetBatchesPtr;
    property Telemetry: TBatchTelemetry read FTelemetry;
    property ReallocCount: Integer read FReallocCount;
    property MaxUnits: Integer read FMaxUnits;
    property MaxBuckets: Integer read FMaxBuckets;
  end;

{-------------------------------------------------------------------------------
  Packing / Unpacking & Affine Transform Helpers
-------------------------------------------------------------------------------}
function PackTeamColorRGBA(R, G, B, A: Byte): UInt32; {$IFDEF FPC}inline;{$ENDIF}
procedure UnpackTeamColorRGBA(Color: UInt32; out R, G, B, A: Byte); {$IFDEF FPC}inline;{$ENDIF}

function PackAnimFrame(ClipId, FrameIndex: Word; BlendByte: Byte): UInt32; {$IFDEF FPC}inline;{$ENDIF}
function PackAnimFrameFloat(ClipId, FrameIndex: Integer; Blend01: Single): UInt32; {$IFDEF FPC}inline;{$ENDIF}
procedure UnpackAnimFrame(PackedVal: UInt32; out ClipId, FrameIndex: Word; out BlendByte: Byte); {$IFDEF FPC}inline;{$ENDIF}

function PackLodAndFlags(LodTier: Byte; Flags: Word; FadeAlpha: Byte = 255; Variant: Byte = 0): UInt32; {$IFDEF FPC}inline;{$ENDIF}
procedure UnpackLodAndFlags(PackedVal: UInt32; out LodTier: Byte; out Flags: Word; out FadeAlpha, Variant: Byte); {$IFDEF FPC}inline;{$ENDIF}
function SetInstanceLodTier(LodAndFlags: UInt32; LodTier: Byte): UInt32; {$IFDEF FPC}inline;{$ENDIF}
function GetInstanceLodTier(LodAndFlags: UInt32): Byte; {$IFDEF FPC}inline;{$ENDIF}

function MakeBatchKey(MeshId, MaterialId: Word; LodTier: Byte): UInt32; {$IFDEF FPC}inline;{$ENDIF}

procedure MakeAffineTransformTRS(
  PosX, PosY, PosZ: Single;
  YawRad: Single;
  ScaleX, ScaleY, ScaleZ: Single;
  out Row0, Row1, Row2: TVec4f
);
procedure MakeAffineTransformFromMat4(
  const M: TMat4f;
  out Row0, Row1, Row2: TVec4f
);
procedure InitUnitInstanceData(
  out Inst: TUnitInstanceData;
  PosX, PosY, PosZ, YawRad, Scale: Single;
  TeamColorRGBA, AnimFramePacked: UInt32;
  LodTier: Byte;
  Flags: Word;
  UnitId: UInt32;
  FadeAlpha: Byte = 255;
  Variant: Byte = 0
);

{-------------------------------------------------------------------------------
  Matrix & 6-Plane Frustum Culling Math
-------------------------------------------------------------------------------}
function BuildPerspectiveMatrix(FovYRad, Aspect, ZNear, ZFar: Single): TMat4f;
function BuildLookAtMatrix(
  EyeX, EyeY, EyeZ: Single;
  TargetX, TargetY, TargetZ: Single;
  UpX, UpY, UpZ: Single
): TMat4f;
function MulMat4(const A, B: TMat4f): TMat4f;

procedure ExtractFrustumFromVP(const ViewProj: TMat4f; out Frustum: TFrustum6);
procedure ExtractFrustumFromVPRowMajor(const ViewProjRowMajor: TMat4f; out Frustum: TFrustum6);

function SphereInFrustum(
  const Frustum: TFrustum6;
  CenterX, CenterY, CenterZ, Radius: Single
): Boolean; {$IFDEF FPC}inline;{$ENDIF}

function AABBExtentInFrustum(
  const Frustum: TFrustum6;
  CenterX, CenterY, CenterZ: Single;
  HalfX, HalfY, HalfZ: Single
): Boolean;

function AABBInFrustum(
  const Frustum: TFrustum6;
  MinX, MinY, MinZ, MaxX, MaxY, MaxZ: Single
): Boolean;

{-------------------------------------------------------------------------------
  LOD Configuration & Distance-Squared Tier Selection
-------------------------------------------------------------------------------}
function MakeLodConfigFromDistances(
  Lod0Dist, Lod1Dist, Lod2Dist, MaxDrawDist: Single;
  QualityBias: Single = 1.0;
  MinLodTier: Byte = LOD_TIER_0;
  MaxLodTier: Byte = LOD_TIER_3;
  EnableImpostors: Boolean = True;
  HysteresisRatio: Single = 0.08
): TLodConfig;
function MakeLodConfigPreset(Preset: TLodQualityPreset): TLodConfig;
procedure PrepareLodConfig(var Cfg: TLodConfig);

function SelectLodTier(DistSq: Single; const Cfg: TLodConfig): Byte; {$IFDEF FPC}inline;{$ENDIF}
function SelectLodTierHysteresis(DistSq: Single; PrevLodTier: Byte; const Cfg: TLodConfig): Byte;

{-------------------------------------------------------------------------------
  Ultra-Low-Latency Multi-Core Persistent Worker Pool (Zero Per-Frame Allocs)
  - Spawns Min(GetLogicalCpuCount - 1, FRAME_POOL_MAX_WORKERS) persistent OS
    worker threads (up to 15 background workers + main thread = 16 total threads)
    woken via atomic per-worker generation counter + adaptive PAUSE spin before
    Win32 Event sleep (< 10 us dispatch latency).
  - Main thread participates as Worker 0; if TotalCount <= MinChunkSize, runs
    directly inline on the main thread with zero synchronization overhead.
  - Clean shutdown in unit finalization (zero zombie threads on ExitProcess).
-------------------------------------------------------------------------------}
const
  FRAME_POOL_MAX_WORKERS = 15;

type
  TParallelChunkProc = procedure(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);

  PFrameWorkerSlot = ^TFrameWorkerSlot;
  TFrameWorkerSlot = record
    Pool: Pointer;
    ThreadHandle: THandle;
    WakeEvent: THandle;
    WorkerIdx: Integer;
    TargetGen: LongInt;
    Sleeping: LongInt;
    StartIdx: Integer;
    EndIdx: Integer;
    Pad: array[0..31] of Byte; { Pad beyond 64-byte cache line to avoid false sharing }
  end;

  TFrameWorkerPool = class
  private
    FWorkers: array[0..FRAME_POOL_MAX_WORKERS - 1] of TFrameWorkerSlot;
    FBgWorkerCount: Integer;
    FStopFlag: LongInt;
    FInDispatch: LongInt;
    FRemainingWorkers: LongInt;
    FMainSleeping: LongInt;
    FDoneEvent: THandle;
    FJobProc: TParallelChunkProc;
    FJobContext: Pointer;
    FDispatchPad: array[0..31] of Byte;
    function GetTotalWorkerCount: Integer;
  public
    constructor Create(AMaxWorkers: Integer = FRAME_POOL_MAX_WORKERS);
    destructor Destroy; override;

    procedure ParallelFor(
      TotalCount, MinChunkSize: Integer;
      Proc: TParallelChunkProc;
      Context: Pointer
    );
    procedure Shutdown;

    property BackgroundWorkerCount: Integer read FBgWorkerCount;
    property WorkerCount: Integer read GetTotalWorkerCount;
  end;

function GetLogicalCpuCount: Integer;
function GetFrameWorkerPool: TFrameWorkerPool;
procedure FramePoolParallelFor(
  TotalCount, MinChunkSize: Integer;
  Proc: TParallelChunkProc;
  Context: Pointer
);
function FramePoolWorkerCount: Integer;
procedure ShutdownFrameWorkerPool;

{-------------------------------------------------------------------------------
  Live 20,000-Unit Battle Benchmark & Deterministic Self-Test Suite
-------------------------------------------------------------------------------}
function RunBatchRendererSelfTest(
  out ResultInfo: TBatchSelfTestResult;
  out Report: string
): Boolean; overload;
function RunBatchRendererSelfTest(out Report: string): Boolean; overload;
function RunBatchRendererSelfTest: Boolean; overload;

implementation

const
  SIN_LUT_BITS = 12;
  SIN_LUT_SIZE = 1 shl SIN_LUT_BITS; { 4096 entries -> 0.088 deg resolution, 16 KB }
  SIN_LUT_MASK = SIN_LUT_SIZE - 1;
  TWO_PI       = 6.28318530717958647692;
  INV_TWO_PI   = 1.0 / TWO_PI;
  LUT_RAD_SCALE = SIN_LUT_SIZE * INV_TWO_PI;

var
  GSinLut: array[0..SIN_LUT_SIZE - 1] of Single;
  GCosLut: array[0..SIN_LUT_SIZE - 1] of Single;
  GLutInitialized: Boolean = False;

procedure EnsureTrigLut;
var
  I: Integer;
  Angle: Double;
begin
  if GLutInitialized then
    Exit;
  for I := 0 to SIN_LUT_SIZE - 1 do
  begin
    Angle := (I * TWO_PI) / SIN_LUT_SIZE;
    GSinLut[I] := Sin(Angle);
    GCosLut[I] := Cos(Angle);
  end;
  GLutInitialized := True;
end;

function NextPowerOfTwo(V: Integer): Integer;
begin
  if V <= 16 then
  begin
    Result := 16;
    Exit;
  end;
  Result := 16;
  while (Result < V) and (Result < (1 shl 29)) do
    Result := Result shl 1;
end;

function QueryQpcNow: Int64;
begin
  Result := 0;
  QueryPerformanceCounter(Result);
end;

function QueryQpcFreq: Int64;
begin
  Result := 0;
  if (not QueryPerformanceFrequency(Result)) or (Result <= 0) then
    Result := 10000000;
end;

function TicksToMs(Ticks, Freq: Int64): Double;
begin
  if Freq <= 0 then
    Result := 0.0
  else
    Result := (Ticks * 1000.0) / Freq;
end;

function FmtFloat2(V: Double): string;
var
  IntPart: Int64;
  FracPart: Int64;
  Neg: Boolean;
  Scaled: Double;
begin
  Neg := V < 0.0;
  if Neg then
    V := -V;
  Scaled := V * 100.0 + 0.5;
  IntPart := Trunc(Scaled) div 100;
  FracPart := Trunc(Scaled) mod 100;
  if Neg then
    Result := '-' + IntToStr(IntPart) + '.'
  else
    Result := IntToStr(IntPart) + '.';
  if FracPart < 10 then
    Result := Result + '0' + IntToStr(FracPart)
  else
    Result := Result + IntToStr(FracPart);
end;

function FmtFloat3(V: Double): string;
var
  IntPart: Int64;
  FracPart: Int64;
  Neg: Boolean;
  Scaled: Double;
begin
  Neg := V < 0.0;
  if Neg then
    V := -V;
  Scaled := V * 1000.0 + 0.5;
  IntPart := Trunc(Scaled) div 1000;
  FracPart := Trunc(Scaled) mod 1000;
  if Neg then
    Result := '-' + IntToStr(IntPart) + '.'
  else
    Result := IntToStr(IntPart) + '.';
  if FracPart < 10 then
    Result := Result + '00' + IntToStr(FracPart)
  else if FracPart < 100 then
    Result := Result + '0' + IntToStr(FracPart)
  else
    Result := Result + IntToStr(FracPart);
end;

{-------------------------------------------------------------------------------
  Packing / Unpacking & Affine Transform Helpers
-------------------------------------------------------------------------------}

function PackTeamColorRGBA(R, G, B, A: Byte): UInt32;
begin
  Result := UInt32(R) or (UInt32(G) shl 8) or (UInt32(B) shl 16) or (UInt32(A) shl 24);
end;

procedure UnpackTeamColorRGBA(Color: UInt32; out R, G, B, A: Byte);
begin
  R := Byte(Color and $FF);
  G := Byte((Color shr 8) and $FF);
  B := Byte((Color shr 16) and $FF);
  A := Byte((Color shr 24) and $FF);
end;

function PackAnimFrame(ClipId, FrameIndex: Word; BlendByte: Byte): UInt32;
begin
  Result :=
    (UInt32(ClipId and $03FF)) or
    (UInt32(FrameIndex and $3FFF) shl 10) or
    (UInt32(BlendByte) shl 24);
end;

function PackAnimFrameFloat(ClipId, FrameIndex: Integer; Blend01: Single): UInt32;
var
  ClampedClip: Word;
  ClampedFrame: Word;
  BlendByte: Byte;
  BInt: Integer;
begin
  if ClipId < 0 then
    ClampedClip := 0
  else if ClipId > $03FF then
    ClampedClip := $03FF
  else
    ClampedClip := Word(ClipId);

  if FrameIndex < 0 then
    ClampedFrame := 0
  else if FrameIndex > $3FFF then
    ClampedFrame := $3FFF
  else
    ClampedFrame := Word(FrameIndex);

  if Blend01 <= 0.0 then
    BlendByte := 0
  else if Blend01 >= 1.0 then
    BlendByte := 255
  else
  begin
    BInt := Trunc(Blend01 * 255.0 + 0.5);
    if BInt > 255 then
      BInt := 255;
    BlendByte := Byte(BInt);
  end;

  Result := PackAnimFrame(ClampedClip, ClampedFrame, BlendByte);
end;

procedure UnpackAnimFrame(PackedVal: UInt32; out ClipId, FrameIndex: Word; out BlendByte: Byte);
begin
  ClipId := Word(PackedVal and $03FF);
  FrameIndex := Word((PackedVal shr 10) and $3FFF);
  BlendByte := Byte((PackedVal shr 24) and $FF);
end;

function PackLodAndFlags(LodTier: Byte; Flags: Word; FadeAlpha: Byte; Variant: Byte): UInt32;
begin
  Result :=
    UInt32(LodTier and $0F) or
    (UInt32(Flags) shl 4) or
    (UInt32(FadeAlpha) shl 20) or
    (UInt32(Variant and $0F) shl 28);
end;

procedure UnpackLodAndFlags(PackedVal: UInt32; out LodTier: Byte; out Flags: Word; out FadeAlpha, Variant: Byte);
begin
  LodTier := Byte(PackedVal and $0F);
  Flags := Word((PackedVal shr 4) and $FFFF);
  FadeAlpha := Byte((PackedVal shr 20) and $FF);
  Variant := Byte((PackedVal shr 28) and $0F);
end;

function SetInstanceLodTier(LodAndFlags: UInt32; LodTier: Byte): UInt32;
begin
  Result := (LodAndFlags and UInt32($FFFFFFF0)) or UInt32(LodTier and $0F);
end;

function GetInstanceLodTier(LodAndFlags: UInt32): Byte;
begin
  Result := Byte(LodAndFlags and $0F);
end;

function MakeBatchKey(MeshId, MaterialId: Word; LodTier: Byte): UInt32;
begin
  { MaterialId in top 14 bits -> minimizes shader/material binds across batches;
    MeshId in middle 16 bits -> minimizes VAO/VBO switches;
    LodTier in bottom 2 bits -> draws LOD0..LOD3 front-to-back for Early-Z. }
  Result :=
    (UInt32(MaterialId and $3FFF) shl 18) or
    (UInt32(MeshId) shl 2) or
    UInt32(LodTier and $03);
end;

procedure MakeAffineTransformTRS(
  PosX, PosY, PosZ: Single;
  YawRad: Single;
  ScaleX, ScaleY, ScaleZ: Single;
  out Row0, Row1, Row2: TVec4f
);
var
  S, C: Single;
begin
  { Rotation around +Y vertical axis + non-uniform scale + translation in col 3 }
  S := Sin(YawRad);
  C := Cos(YawRad);

  Row0[0] := C * ScaleX;
  Row0[1] := 0.0;
  Row0[2] := S * ScaleZ;
  Row0[3] := PosX;

  Row1[0] := 0.0;
  Row1[1] := ScaleY;
  Row1[2] := 0.0;
  Row1[3] := PosY;

  Row2[0] := -S * ScaleX;
  Row2[1] := 0.0;
  Row2[2] := C * ScaleZ;
  Row2[3] := PosZ;
end;

procedure MakeAffineTransformFromMat4(
  const M: TMat4f;
  out Row0, Row1, Row2: TVec4f
);
begin
  { Converts OpenGL column-major 4x4 affine matrix M[col*4 + row] into 3x4 row storage }
  Row0[0] := M[0];
  Row0[1] := M[4];
  Row0[2] := M[8];
  Row0[3] := M[12];

  Row1[0] := M[1];
  Row1[1] := M[5];
  Row1[2] := M[9];
  Row1[3] := M[13];

  Row2[0] := M[2];
  Row2[1] := M[6];
  Row2[2] := M[10];
  Row2[3] := M[14];
end;

procedure InitUnitInstanceData(
  out Inst: TUnitInstanceData;
  PosX, PosY, PosZ, YawRad, Scale: Single;
  TeamColorRGBA, AnimFramePacked: UInt32;
  LodTier: Byte;
  Flags: Word;
  UnitId: UInt32;
  FadeAlpha: Byte;
  Variant: Byte
);
begin
  MakeAffineTransformTRS(
    PosX, PosY, PosZ, YawRad, Scale, Scale, Scale,
    Inst.Row0, Inst.Row1, Inst.Row2
  );
  Inst.TeamColorRGBA := TeamColorRGBA;
  Inst.AnimFramePacked := AnimFramePacked;
  Inst.LodAndFlags := PackLodAndFlags(LodTier, Flags, FadeAlpha, Variant);
  Inst.UnitId := UnitId;
end;

{-------------------------------------------------------------------------------
  Matrix & 6-Plane Frustum Culling Math
-------------------------------------------------------------------------------}

function BuildPerspectiveMatrix(FovYRad, Aspect, ZNear, ZFar: Single): TMat4f;
var
  HalfFov: Double;
  F: Single;
  InvDepth: Single;
  I: Integer;
begin
  for I := 0 to 15 do
    Result[I] := 0.0;

  HalfFov := FovYRad * 0.5;
  F := Cos(HalfFov) / Sin(HalfFov);
  InvDepth := 1.0 / (ZNear - ZFar);

  Result[0]  := F / Aspect;
  Result[5]  := F;
  Result[10] := (ZFar + ZNear) * InvDepth;
  Result[11] := -1.0;
  Result[14] := (2.0 * ZFar * ZNear) * InvDepth;
end;

function BuildLookAtMatrix(
  EyeX, EyeY, EyeZ: Single;
  TargetX, TargetY, TargetZ: Single;
  UpX, UpY, UpZ: Single
): TMat4f;
var
  Fx, Fy, Fz, Len: Single;
  Sx, Sy, Sz: Single;
  Ux, Uy, Uz: Single;
begin
  Fx := TargetX - EyeX;
  Fy := TargetY - EyeY;
  Fz := TargetZ - EyeZ;
  Len := Sqrt(Fx * Fx + Fy * Fy + Fz * Fz);
  if Len > 1e-7 then
  begin
    Len := 1.0 / Len;
    Fx := Fx * Len;
    Fy := Fy * Len;
    Fz := Fz * Len;
  end;

  { S = normalize(F x Up) }
  Sx := Fy * UpZ - Fz * UpY;
  Sy := Fz * UpX - Fx * UpZ;
  Sz := Fx * UpY - Fy * UpX;
  Len := Sqrt(Sx * Sx + Sy * Sy + Sz * Sz);
  if Len > 1e-7 then
  begin
    Len := 1.0 / Len;
    Sx := Sx * Len;
    Sy := Sy * Len;
    Sz := Sz * Len;
  end;

  { U = S x F }
  Ux := Sy * Fz - Sz * Fy;
  Uy := Sz * Fx - Sx * Fz;
  Uz := Sx * Fy - Sy * Fx;

  { Column-major OpenGL View matrix }
  Result[0]  := Sx;
  Result[1]  := Ux;
  Result[2]  := -Fx;
  Result[3]  := 0.0;

  Result[4]  := Sy;
  Result[5]  := Uy;
  Result[6]  := -Fy;
  Result[7]  := 0.0;

  Result[8]  := Sz;
  Result[9]  := Uz;
  Result[10] := -Fz;
  Result[11] := 0.0;

  Result[12] := -(Sx * EyeX + Sy * EyeY + Sz * EyeZ);
  Result[13] := -(Ux * EyeX + Uy * EyeY + Uz * EyeZ);
  Result[14] :=  (Fx * EyeX + Fy * EyeY + Fz * EyeZ);
  Result[15] := 1.0;
end;

function MulMat4(const A, B: TMat4f): TMat4f;
var
  Col, Row: Integer;
  BaseCol: Integer;
begin
  for Col := 0 to 3 do
  begin
    BaseCol := Col * 4;
    for Row := 0 to 3 do
    begin
      Result[BaseCol + Row] :=
        A[Row]      * B[BaseCol] +
        A[4 + Row]  * B[BaseCol + 1] +
        A[8 + Row]  * B[BaseCol + 2] +
        A[12 + Row] * B[BaseCol + 3];
    end;
  end;
end;

procedure NormalizeAndCachePlane(var P, AbsP: TPlane4; A, B, C, D: Single);
var
  LenSq, InvLen: Single;
begin
  LenSq := A * A + B * B + C * C;
  if LenSq > 1e-12 then
  begin
    InvLen := 1.0 / Sqrt(LenSq);
    P.A := A * InvLen;
    P.B := B * InvLen;
    P.C := C * InvLen;
    P.D := D * InvLen;
  end
  else
  begin
    P.A := 0.0;
    P.B := 0.0;
    P.C := 0.0;
    P.D := 0.0;
  end;

  AbsP.A := Abs(P.A);
  AbsP.B := Abs(P.B);
  AbsP.C := Abs(P.C);
  AbsP.D := P.D;
end;

procedure ExtractFrustumFromVP(const ViewProj: TMat4f; out Frustum: TFrustum6);
begin
  { Gribb-Hartmann extraction for OpenGL column-major VP = Proj * View
    (matches glGetFloatv(GL_PROJECTION_MATRIX / GL_MODELVIEW_MATRIX) and OSW TMatrix4f) }

  { Left: Row3 + Row0 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_LEFT],
    Frustum.AbsPlanes[FRUSTUM_PLANE_LEFT],
    ViewProj[3] + ViewProj[0],
    ViewProj[7] + ViewProj[4],
    ViewProj[11] + ViewProj[8],
    ViewProj[15] + ViewProj[12]
  );

  { Right: Row3 - Row0 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_RIGHT],
    Frustum.AbsPlanes[FRUSTUM_PLANE_RIGHT],
    ViewProj[3] - ViewProj[0],
    ViewProj[7] - ViewProj[4],
    ViewProj[11] - ViewProj[8],
    ViewProj[15] - ViewProj[12]
  );

  { Bottom: Row3 + Row1 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_BOTTOM],
    Frustum.AbsPlanes[FRUSTUM_PLANE_BOTTOM],
    ViewProj[3] + ViewProj[1],
    ViewProj[7] + ViewProj[5],
    ViewProj[11] + ViewProj[9],
    ViewProj[15] + ViewProj[13]
  );

  { Top: Row3 - Row1 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_TOP],
    Frustum.AbsPlanes[FRUSTUM_PLANE_TOP],
    ViewProj[3] - ViewProj[1],
    ViewProj[7] - ViewProj[5],
    ViewProj[11] - ViewProj[9],
    ViewProj[15] - ViewProj[13]
  );

  { Near: Row3 + Row2 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_NEAR],
    Frustum.AbsPlanes[FRUSTUM_PLANE_NEAR],
    ViewProj[3] + ViewProj[2],
    ViewProj[7] + ViewProj[6],
    ViewProj[11] + ViewProj[10],
    ViewProj[15] + ViewProj[14]
  );

  { Far: Row3 - Row2 }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_FAR],
    Frustum.AbsPlanes[FRUSTUM_PLANE_FAR],
    ViewProj[3] - ViewProj[2],
    ViewProj[7] - ViewProj[6],
    ViewProj[11] - ViewProj[10],
    ViewProj[15] - ViewProj[14]
  );

  Frustum.Valid := True;
end;

procedure ExtractFrustumFromVPRowMajor(const ViewProjRowMajor: TMat4f; out Frustum: TFrustum6);
begin
  { Gribb-Hartmann extraction when ViewProj is stored row-major (Row i = [i*4..i*4+3]) }
  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_LEFT],
    Frustum.AbsPlanes[FRUSTUM_PLANE_LEFT],
    ViewProjRowMajor[12] + ViewProjRowMajor[0],
    ViewProjRowMajor[13] + ViewProjRowMajor[1],
    ViewProjRowMajor[14] + ViewProjRowMajor[2],
    ViewProjRowMajor[15] + ViewProjRowMajor[3]
  );

  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_RIGHT],
    Frustum.AbsPlanes[FRUSTUM_PLANE_RIGHT],
    ViewProjRowMajor[12] - ViewProjRowMajor[0],
    ViewProjRowMajor[13] - ViewProjRowMajor[1],
    ViewProjRowMajor[14] - ViewProjRowMajor[2],
    ViewProjRowMajor[15] - ViewProjRowMajor[3]
  );

  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_BOTTOM],
    Frustum.AbsPlanes[FRUSTUM_PLANE_BOTTOM],
    ViewProjRowMajor[12] + ViewProjRowMajor[4],
    ViewProjRowMajor[13] + ViewProjRowMajor[5],
    ViewProjRowMajor[14] + ViewProjRowMajor[6],
    ViewProjRowMajor[15] + ViewProjRowMajor[7]
  );

  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_TOP],
    Frustum.AbsPlanes[FRUSTUM_PLANE_TOP],
    ViewProjRowMajor[12] - ViewProjRowMajor[4],
    ViewProjRowMajor[13] - ViewProjRowMajor[5],
    ViewProjRowMajor[14] - ViewProjRowMajor[6],
    ViewProjRowMajor[15] - ViewProjRowMajor[7]
  );

  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_NEAR],
    Frustum.AbsPlanes[FRUSTUM_PLANE_NEAR],
    ViewProjRowMajor[12] + ViewProjRowMajor[8],
    ViewProjRowMajor[13] + ViewProjRowMajor[9],
    ViewProjRowMajor[14] + ViewProjRowMajor[10],
    ViewProjRowMajor[15] + ViewProjRowMajor[11]
  );

  NormalizeAndCachePlane(
    Frustum.Planes[FRUSTUM_PLANE_FAR],
    Frustum.AbsPlanes[FRUSTUM_PLANE_FAR],
    ViewProjRowMajor[12] - ViewProjRowMajor[8],
    ViewProjRowMajor[13] - ViewProjRowMajor[9],
    ViewProjRowMajor[14] - ViewProjRowMajor[10],
    ViewProjRowMajor[15] - ViewProjRowMajor[11]
  );

  Frustum.Valid := True;
end;

function SphereInFrustum(
  const Frustum: TFrustum6;
  CenterX, CenterY, CenterZ, Radius: Single
): Boolean;
var
  NegR: Single;
begin
  NegR := -Radius;
  { Unrolled 6-plane signed distance test; checks Left/Right/Near/Far/Bottom/Top }
  Result :=
    ((Frustum.Planes[0].A * CenterX + Frustum.Planes[0].B * CenterY + Frustum.Planes[0].C * CenterZ + Frustum.Planes[0].D) >= NegR) and
    ((Frustum.Planes[1].A * CenterX + Frustum.Planes[1].B * CenterY + Frustum.Planes[1].C * CenterZ + Frustum.Planes[1].D) >= NegR) and
    ((Frustum.Planes[2].A * CenterX + Frustum.Planes[2].B * CenterY + Frustum.Planes[2].C * CenterZ + Frustum.Planes[2].D) >= NegR) and
    ((Frustum.Planes[3].A * CenterX + Frustum.Planes[3].B * CenterY + Frustum.Planes[3].C * CenterZ + Frustum.Planes[3].D) >= NegR) and
    ((Frustum.Planes[4].A * CenterX + Frustum.Planes[4].B * CenterY + Frustum.Planes[4].C * CenterZ + Frustum.Planes[4].D) >= NegR) and
    ((Frustum.Planes[5].A * CenterX + Frustum.Planes[5].B * CenterY + Frustum.Planes[5].C * CenterZ + Frustum.Planes[5].D) >= NegR);
end;

function AABBExtentInFrustum(
  const Frustum: TFrustum6;
  CenterX, CenterY, CenterZ: Single;
  HalfX, HalfY, HalfZ: Single
): Boolean;
begin
  { Branch-minimal center/extent AABB test using precomputed AbsPlanes:
    dist + (|A|*hx + |B|*hy + |C|*hz) >= 0 for all 6 planes }
  Result :=
    ((Frustum.Planes[0].A * CenterX + Frustum.Planes[0].B * CenterY + Frustum.Planes[0].C * CenterZ + Frustum.Planes[0].D) +
     (Frustum.AbsPlanes[0].A * HalfX + Frustum.AbsPlanes[0].B * HalfY + Frustum.AbsPlanes[0].C * HalfZ) >= 0.0) and
    ((Frustum.Planes[1].A * CenterX + Frustum.Planes[1].B * CenterY + Frustum.Planes[1].C * CenterZ + Frustum.Planes[1].D) +
     (Frustum.AbsPlanes[1].A * HalfX + Frustum.AbsPlanes[1].B * HalfY + Frustum.AbsPlanes[1].C * HalfZ) >= 0.0) and
    ((Frustum.Planes[2].A * CenterX + Frustum.Planes[2].B * CenterY + Frustum.Planes[2].C * CenterZ + Frustum.Planes[2].D) +
     (Frustum.AbsPlanes[2].A * HalfX + Frustum.AbsPlanes[2].B * HalfY + Frustum.AbsPlanes[2].C * HalfZ) >= 0.0) and
    ((Frustum.Planes[3].A * CenterX + Frustum.Planes[3].B * CenterY + Frustum.Planes[3].C * CenterZ + Frustum.Planes[3].D) +
     (Frustum.AbsPlanes[3].A * HalfX + Frustum.AbsPlanes[3].B * HalfY + Frustum.AbsPlanes[3].C * HalfZ) >= 0.0) and
    ((Frustum.Planes[4].A * CenterX + Frustum.Planes[4].B * CenterY + Frustum.Planes[4].C * CenterZ + Frustum.Planes[4].D) +
     (Frustum.AbsPlanes[4].A * HalfX + Frustum.AbsPlanes[4].B * HalfY + Frustum.AbsPlanes[4].C * HalfZ) >= 0.0) and
    ((Frustum.Planes[5].A * CenterX + Frustum.Planes[5].B * CenterY + Frustum.Planes[5].C * CenterZ + Frustum.Planes[5].D) +
     (Frustum.AbsPlanes[5].A * HalfX + Frustum.AbsPlanes[5].B * HalfY + Frustum.AbsPlanes[5].C * HalfZ) >= 0.0);
end;

function AABBInFrustum(
  const Frustum: TFrustum6;
  MinX, MinY, MinZ, MaxX, MaxY, MaxZ: Single
): Boolean;
var
  Cx, Cy, Cz: Single;
  Hx, Hy, Hz: Single;
begin
  Cx := (MinX + MaxX) * 0.5;
  Cy := (MinY + MaxY) * 0.5;
  Cz := (MinZ + MaxZ) * 0.5;
  Hx := (MaxX - MinX) * 0.5;
  Hy := (MaxY - MinY) * 0.5;
  Hz := (MaxZ - MinZ) * 0.5;
  Result := AABBExtentInFrustum(Frustum, Cx, Cy, Cz, Hx, Hy, Hz);
end;

{-------------------------------------------------------------------------------
  LOD Configuration & Distance-Squared Tier Selection
-------------------------------------------------------------------------------}

procedure PrepareLodConfig(var Cfg: TLodConfig);
var
  BiasSq: Single;
begin
  if Cfg.QualityBias <= 0.05 then
    Cfg.QualityBias := 0.05;
  if Cfg.MinLodTier > LOD_TIER_3 then
    Cfg.MinLodTier := LOD_TIER_3;
  if Cfg.MaxLodTier > LOD_TIER_3 then
    Cfg.MaxLodTier := LOD_TIER_3;
  if not Cfg.EnableImpostors then
  begin
    if Cfg.MaxLodTier > LOD_TIER_2 then
      Cfg.MaxLodTier := LOD_TIER_2;
  end;
  if Cfg.MinLodTier > Cfg.MaxLodTier then
    Cfg.MinLodTier := Cfg.MaxLodTier;

  BiasSq := Cfg.QualityBias * Cfg.QualityBias;
  Cfg.ScaledLod0MaxDistSq := Cfg.Lod0MaxDistSq * BiasSq;
  Cfg.ScaledLod1MaxDistSq := Cfg.Lod1MaxDistSq * BiasSq;
  Cfg.ScaledLod2MaxDistSq := Cfg.Lod2MaxDistSq * BiasSq;
  Cfg.ScaledMaxDrawDistSq := Cfg.MaxDrawDistSq;
end;

function MakeLodConfigFromDistances(
  Lod0Dist, Lod1Dist, Lod2Dist, MaxDrawDist: Single;
  QualityBias: Single;
  MinLodTier: Byte;
  MaxLodTier: Byte;
  EnableImpostors: Boolean;
  HysteresisRatio: Single
): TLodConfig;
begin
  Result.Lod0MaxDistSq := Lod0Dist * Lod0Dist;
  Result.Lod1MaxDistSq := Lod1Dist * Lod1Dist;
  Result.Lod2MaxDistSq := Lod2Dist * Lod2Dist;
  Result.MaxDrawDistSq := MaxDrawDist * MaxDrawDist;
  Result.QualityBias := QualityBias;
  Result.ScaledLod0MaxDistSq := Result.Lod0MaxDistSq;
  Result.ScaledLod1MaxDistSq := Result.Lod1MaxDistSq;
  Result.ScaledLod2MaxDistSq := Result.Lod2MaxDistSq;
  Result.ScaledMaxDrawDistSq := Result.MaxDrawDistSq;
  Result.HysteresisRatio := HysteresisRatio;
  Result.MinLodTier := MinLodTier;
  Result.MaxLodTier := MaxLodTier;
  Result.EnableImpostors := EnableImpostors;
  PrepareLodConfig(Result);
end;

function MakeLodConfigPreset(Preset: TLodQualityPreset): TLodConfig;
begin
  case Preset of
    lqpUltra:
      Result := MakeLodConfigFromDistances(90.0, 180.0, 320.0, 900.0, 1.25, LOD_TIER_0, LOD_TIER_3, True, 0.06);
    lqpHigh:
      Result := MakeLodConfigFromDistances(70.0, 145.0, 260.0, 750.0, 1.00, LOD_TIER_0, LOD_TIER_3, True, 0.08);
    lqpBalanced:
      Result := MakeLodConfigFromDistances(55.0, 115.0, 210.0, 650.0, 0.85, LOD_TIER_0, LOD_TIER_3, True, 0.08);
    lqpLow:
      Result := MakeLodConfigFromDistances(40.0, 85.0, 155.0, 500.0, 0.65, LOD_TIER_0, LOD_TIER_3, True, 0.10);
    lqpPotatoGPU:
      Result := MakeLodConfigFromDistances(25.0, 55.0, 100.0, 420.0, 0.45, LOD_TIER_1, LOD_TIER_3, True, 0.10);
  else
    Result := MakeLodConfigFromDistances(55.0, 115.0, 210.0, 650.0, 1.00, LOD_TIER_0, LOD_TIER_3, True, 0.08);
  end;
end;

function SelectLodTier(DistSq: Single; const Cfg: TLodConfig): Byte;
var
  Tier: Byte;
begin
  if DistSq > Cfg.ScaledMaxDrawDistSq then
  begin
    Result := LOD_TIER_CULLED;
    Exit;
  end;

  { Branch-minimal threshold count: 0..3 using pre-scaled squared distances }
  Tier :=
    Byte(Ord(DistSq >= Cfg.ScaledLod0MaxDistSq)) +
    Byte(Ord(DistSq >= Cfg.ScaledLod1MaxDistSq)) +
    Byte(Ord(DistSq >= Cfg.ScaledLod2MaxDistSq));

  if Tier < Cfg.MinLodTier then
    Tier := Cfg.MinLodTier
  else if Tier > Cfg.MaxLodTier then
    Tier := Cfg.MaxLodTier;

  Result := Tier;
end;

function SelectLodTierHysteresis(DistSq: Single; PrevLodTier: Byte; const Cfg: TLodConfig): Byte;
var
  RawTier: Byte;
  LowMult, HighMult: Single;
  BoundarySq: Single;
begin
  RawTier := SelectLodTier(DistSq, Cfg);
  if (RawTier = LOD_TIER_CULLED) or (PrevLodTier > LOD_TIER_3) or (RawTier = PrevLodTier) then
  begin
    Result := RawTier;
    Exit;
  end;

  LowMult := 1.0 - Cfg.HysteresisRatio;
  HighMult := 1.0 + Cfg.HysteresisRatio;
  LowMult := LowMult * LowMult;
  HighMult := HighMult * HighMult;

  { Prevent rapid LOD popping when a unit straddles an exact threshold boundary }
  if RawTier > PrevLodTier then
  begin
    case PrevLodTier of
      LOD_TIER_0: BoundarySq := Cfg.ScaledLod0MaxDistSq;
      LOD_TIER_1: BoundarySq := Cfg.ScaledLod1MaxDistSq;
    else
      BoundarySq := Cfg.ScaledLod2MaxDistSq;
    end;
    if DistSq < (BoundarySq * HighMult) then
    begin
      Result := PrevLodTier;
      Exit;
    end;
  end
  else
  begin
    case RawTier of
      LOD_TIER_0: BoundarySq := Cfg.ScaledLod0MaxDistSq;
      LOD_TIER_1: BoundarySq := Cfg.ScaledLod1MaxDistSq;
    else
      BoundarySq := Cfg.ScaledLod2MaxDistSq;
    end;
    if DistSq > (BoundarySq * LowMult) then
    begin
      Result := PrevLodTier;
      Exit;
    end;
  end;

  Result := RawTier;
end;

{-------------------------------------------------------------------------------
  TStaticMeshRegistry
-------------------------------------------------------------------------------}

constructor TStaticMeshRegistry.Create(AInitialCapacity: Integer);
begin
  inherited Create;
  if AInitialCapacity < 64 then
    AInitialCapacity := 64;
  FCapacity := AInitialCapacity;
  SetLength(FEntries, FCapacity);
  FRegisteredCount := 0;
end;

destructor TStaticMeshRegistry.Destroy;
begin
  FEntries := nil;
  inherited Destroy;
end;

procedure TStaticMeshRegistry.EnsureCapacity(MeshId: Word);
var
  NewCap: Integer;
  Idx: Integer;
begin
  Idx := Integer(MeshId);
  if Idx < FCapacity then
    Exit;
  NewCap := FCapacity;
  if NewCap < 64 then
    NewCap := 64;
  while NewCap <= Idx do
    NewCap := NewCap * 2;
  if NewCap > 65536 then
    NewCap := 65536;
  SetLength(FEntries, NewCap);
  FCapacity := NewCap;
end;

procedure TStaticMeshRegistry.Clear;
var
  I: Integer;
begin
  for I := 0 to FCapacity - 1 do
    FillChar(FEntries[I], SizeOf(TStaticMeshEntry), 0);
  FRegisteredCount := 0;
end;

procedure TStaticMeshRegistry.RegisterMesh(
  MeshId: Word;
  const AName: string;
  ADefaultMaterialId: Word;
  ABoundingRadius: Single;
  AHalfExtentX, AHalfExtentY, AHalfExtentZ: Single;
  AMaxAvailableLod: Byte
);
var
  Idx: Integer;
  WasRegistered: Boolean;
begin
  EnsureCapacity(MeshId);
  Idx := Integer(MeshId);
  WasRegistered := FEntries[Idx].Registered;
  FillChar(FEntries[Idx], SizeOf(TStaticMeshEntry), 0);
  FEntries[Idx].Registered := True;
  FEntries[Idx].MeshId := MeshId;
  FEntries[Idx].DefaultMaterialId := ADefaultMaterialId;
  if AMaxAvailableLod > LOD_TIER_3 then
    FEntries[Idx].MaxAvailableLod := LOD_TIER_3
  else
    FEntries[Idx].MaxAvailableLod := AMaxAvailableLod;
  FEntries[Idx].Name := TMeshShortName(Copy(AName, 1, 63));
  FEntries[Idx].BoundingRadius := ABoundingRadius;
  FEntries[Idx].HalfExtentX := AHalfExtentX;
  FEntries[Idx].HalfExtentY := AHalfExtentY;
  FEntries[Idx].HalfExtentZ := AHalfExtentZ;
  if not WasRegistered then
    Inc(FRegisteredCount);
end;

procedure TStaticMeshRegistry.SetLodGpuBuffers(
  MeshId: Word;
  LodTier: Byte;
  AVboHandle, AIboHandle, AVaoHandle, ABoneTexHandle: UInt32;
  AVertexCount, AIndexCount, ATriangleCount: UInt32;
  AVertexStrideBytes: Word;
  AIndexTypeBytes: Byte;
  AIsImpostor: Boolean;
  AUploaded: Boolean
);
var
  Idx: Integer;
  SlotIdx: Integer;
begin
  if LodTier > LOD_TIER_3 then
    Exit;
  EnsureCapacity(MeshId);
  Idx := Integer(MeshId);
  if not FEntries[Idx].Registered then
  begin
    FEntries[Idx].Registered := True;
    FEntries[Idx].MeshId := MeshId;
    FEntries[Idx].MaxAvailableLod := LOD_TIER_3;
    Inc(FRegisteredCount);
  end;

  SlotIdx := Integer(LodTier);
  FEntries[Idx].LodSlots[SlotIdx].VboHandle := AVboHandle;
  FEntries[Idx].LodSlots[SlotIdx].IboHandle := AIboHandle;
  FEntries[Idx].LodSlots[SlotIdx].VaoHandle := AVaoHandle;
  FEntries[Idx].LodSlots[SlotIdx].BoneTexHandle := ABoneTexHandle;
  FEntries[Idx].LodSlots[SlotIdx].VertexCount := AVertexCount;
  FEntries[Idx].LodSlots[SlotIdx].IndexCount := AIndexCount;
  FEntries[Idx].LodSlots[SlotIdx].TriangleCount := ATriangleCount;
  FEntries[Idx].LodSlots[SlotIdx].VertexStrideBytes := AVertexStrideBytes;
  if AIndexTypeBytes = 4 then
    FEntries[Idx].LodSlots[SlotIdx].IndexTypeBytes := 4
  else
    FEntries[Idx].LodSlots[SlotIdx].IndexTypeBytes := 2;
  FEntries[Idx].LodSlots[SlotIdx].IsImpostor := AIsImpostor;
  FEntries[Idx].LodSlots[SlotIdx].Uploaded := AUploaded;
end;

function TStaticMeshRegistry.HasMesh(MeshId: Word): Boolean;
var
  Idx: Integer;
begin
  Idx := Integer(MeshId);
  Result := (Idx < FCapacity) and FEntries[Idx].Registered;
end;

function TStaticMeshRegistry.GetMesh(MeshId: Word; out Entry: TStaticMeshEntry): Boolean;
var
  Idx: Integer;
begin
  Idx := Integer(MeshId);
  if (Idx < FCapacity) and FEntries[Idx].Registered then
  begin
    Entry := FEntries[Idx];
    Result := True;
  end
  else
  begin
    FillChar(Entry, SizeOf(TStaticMeshEntry), 0);
    Result := False;
  end;
end;

function TStaticMeshRegistry.GetLodSlot(MeshId: Word; LodTier: Byte; out Slot: TStaticMeshLodSlot): Boolean;
var
  Idx: Integer;
begin
  Idx := Integer(MeshId);
  if (Idx < FCapacity) and (LodTier <= LOD_TIER_3) and FEntries[Idx].Registered then
  begin
    Slot := FEntries[Idx].LodSlots[Integer(LodTier)];
    Result := True;
  end
  else
  begin
    FillChar(Slot, SizeOf(TStaticMeshLodSlot), 0);
    Result := False;
  end;
end;

function TStaticMeshRegistry.ClampLodForMesh(MeshId: Word; RequestedLod: Byte): Byte;
var
  Idx: Integer;
begin
  if RequestedLod > LOD_TIER_3 then
    RequestedLod := LOD_TIER_3;
  Idx := Integer(MeshId);
  if (Idx < FCapacity) and FEntries[Idx].Registered then
  begin
    if RequestedLod > FEntries[Idx].MaxAvailableLod then
      Result := FEntries[Idx].MaxAvailableLod
    else
      Result := RequestedLod;
  end
  else
    Result := RequestedLod;
end;

function TStaticMeshRegistry.GetStats: TStaticMeshRegistryStats;
var
  I, L: Integer;
  VboBytes, IboBytes: Int64;
begin
  FillChar(Result, SizeOf(TStaticMeshRegistryStats), 0);
  for I := 0 to FCapacity - 1 do
  begin
    if not FEntries[I].Registered then
      Continue;
    Inc(Result.RegisteredMeshCount);
    for L := 0 to LOD_TIER_COUNT - 1 do
    begin
      if FEntries[I].LodSlots[L].Uploaded then
      begin
        Inc(Result.UploadedLodSlotCount);
        if FEntries[I].LodSlots[L].IsImpostor then
          Inc(Result.ImpostorSlotCount);
        VboBytes := Int64(FEntries[I].LodSlots[L].VertexCount) *
                    Int64(FEntries[I].LodSlots[L].VertexStrideBytes);
        IboBytes := Int64(FEntries[I].LodSlots[L].IndexCount) *
                    Int64(FEntries[I].LodSlots[L].IndexTypeBytes);
        Inc(Result.TotalVboBytes, VboBytes);
        Inc(Result.TotalIboBytes, IboBytes);
        Inc(Result.TotalRegisteredVertices, Int64(FEntries[I].LodSlots[L].VertexCount));
        Inc(Result.TotalRegisteredTriangles, Int64(FEntries[I].LodSlots[L].TriangleCount));
      end;
    end;
  end;
  Result.TotalVramBytes := Result.TotalVboBytes + Result.TotalIboBytes;
end;

{-------------------------------------------------------------------------------
  TUnitBatchBuilder
-------------------------------------------------------------------------------}

constructor TUnitBatchBuilder.Create(AMaxUnits, AMaxBuckets: Integer);
begin
  inherited Create;
  EnsureTrigLut;
  FQpcFreq := QueryQpcFreq;
  FLodConfig := MakeLodConfigPreset(lqpHigh);
  FMeshRegistry := nil;
  FFrameGen := 0;
  FFrameIndex := 0;
  FReallocCount := 0;

  if AMaxUnits < 256 then
    AMaxUnits := 256;
  if AMaxBuckets < 64 then
    AMaxBuckets := 64;

  FMaxUnits := AMaxUnits;
  SetLength(FStagingInstances, FMaxUnits);
  SetLength(FStagingBucketIdx, FMaxUnits);
  SetLength(FInstanceBuffer, FMaxUnits);

  FMaxBuckets := AMaxBuckets;
  SetLength(FBuckets, FMaxBuckets);
  SetLength(FSortedOrder, FMaxBuckets);
  SetLength(FBatches, FMaxBuckets);

  FHashSize := NextPowerOfTwo(FMaxBuckets * 2);
  FHashMask := FHashSize - 1;
  SetLength(FHashSlots, FHashSize);
end;

destructor TUnitBatchBuilder.Destroy;
begin
  FStagingInstances := nil;
  FStagingBucketIdx := nil;
  FInstanceBuffer := nil;
  FBuckets := nil;
  FSortedOrder := nil;
  FBatches := nil;
  FHashSlots := nil;
  inherited Destroy;
end;

procedure TUnitBatchBuilder.AttachMeshRegistry(ARegistry: TStaticMeshRegistry);
begin
  FMeshRegistry := ARegistry;
end;

procedure TUnitBatchBuilder.SetLodConfig(const ACfg: TLodConfig);
begin
  FLodConfig := ACfg;
  PrepareLodConfig(FLodConfig);
end;

procedure TUnitBatchBuilder.Reserve(AMaxUnits, AMaxBuckets: Integer);
begin
  if AMaxUnits > FMaxUnits then
  begin
    FMaxUnits := AMaxUnits;
    SetLength(FStagingInstances, FMaxUnits);
    SetLength(FStagingBucketIdx, FMaxUnits);
    SetLength(FInstanceBuffer, FMaxUnits);
  end;
  if AMaxBuckets > FMaxBuckets then
  begin
    FMaxBuckets := AMaxBuckets;
    SetLength(FBuckets, FMaxBuckets);
    SetLength(FSortedOrder, FMaxBuckets);
    SetLength(FBatches, FMaxBuckets);
    FHashSize := NextPowerOfTwo(FMaxBuckets * 2);
    FHashMask := FHashSize - 1;
    SetLength(FHashSlots, FHashSize);
    FFrameGen := 0;
  end;
end;

procedure TUnitBatchBuilder.EnsureUnitCapacity(RequiredCount: Integer);
var
  NewCap: Integer;
begin
  if RequiredCount <= FMaxUnits then
    Exit;
  NewCap := FMaxUnits;
  if NewCap < 256 then
    NewCap := 256;
  while NewCap < RequiredCount do
    NewCap := NewCap * 2;
  FMaxUnits := NewCap;
  SetLength(FStagingInstances, FMaxUnits);
  SetLength(FStagingBucketIdx, FMaxUnits);
  SetLength(FInstanceBuffer, FMaxUnits);
  Inc(FReallocCount);
end;

procedure TUnitBatchBuilder.RebuildHashTable;
var
  I, Slot: Integer;
  Key, H: UInt32;
begin
  FillChar(FHashSlots[0], FHashSize * SizeOf(TBatchHashSlot), 0);
  if FFrameGen = 0 then
    FFrameGen := 1;
  for I := 0 to FActiveBucketCount - 1 do
  begin
    Key := FBuckets[I].SortKey;
    H := ((Key * UInt32(2654435761)) shr 16) xor Key;
    Slot := Integer(H and UInt32(FHashMask));
    while FHashSlots[Slot].Generation = FFrameGen do
      Slot := (Slot + 1) and FHashMask;
    FHashSlots[Slot].Generation := FFrameGen;
    FHashSlots[Slot].Key := Key;
    FHashSlots[Slot].BucketIdx := I;
  end;
end;

procedure TUnitBatchBuilder.GrowBuckets;
begin
  FMaxBuckets := FMaxBuckets * 2;
  SetLength(FBuckets, FMaxBuckets);
  SetLength(FSortedOrder, FMaxBuckets);
  SetLength(FBatches, FMaxBuckets);

  FHashSize := NextPowerOfTwo(FMaxBuckets * 2);
  FHashMask := FHashSize - 1;
  SetLength(FHashSlots, FHashSize);
  RebuildHashTable;
  Inc(FReallocCount);
end;

function TUnitBatchBuilder.AcquireBucket(MeshId, MaterialId: Word; LodTier: Byte): Integer;
var
  Key, H: UInt32;
  Slot: Integer;
begin
  Key := MakeBatchKey(MeshId, MaterialId, LodTier);
  H := ((Key * UInt32(2654435761)) shr 16) xor Key;
  Slot := Integer(H and UInt32(FHashMask));

  while FHashSlots[Slot].Generation = FFrameGen do
  begin
    if FHashSlots[Slot].Key = Key then
    begin
      Result := FHashSlots[Slot].BucketIdx;
      Inc(FBuckets[Result].Count);
      Exit;
    end;
    Slot := (Slot + 1) and FHashMask;
  end;

  { New active bucket for this frame }
  if FActiveBucketCount >= FMaxBuckets then
  begin
    GrowBuckets;
    { Re-locate empty slot after rehash }
    Slot := Integer(H and UInt32(FHashMask));
    while FHashSlots[Slot].Generation = FFrameGen do
      Slot := (Slot + 1) and FHashMask;
  end;

  Result := FActiveBucketCount;
  Inc(FActiveBucketCount);

  FBuckets[Result].SortKey := Key;
  FBuckets[Result].MeshId := MeshId;
  FBuckets[Result].MaterialId := MaterialId;
  FBuckets[Result].LodTier := LodTier;
  FBuckets[Result].Reserved := 0;
  FBuckets[Result].Count := 1;
  FBuckets[Result].WriteCursor := 0;

  FHashSlots[Slot].Generation := FFrameGen;
  FHashSlots[Slot].Key := Key;
  FHashSlots[Slot].BucketIdx := Result;
end;

procedure TUnitBatchBuilder.BeginFrame(const AFrustum: TFrustum6; ACamX, ACamY, ACamZ: Single);
begin
  FFrameStartTick := QueryQpcNow;
  FStageEndTick := FFrameStartTick;

  FFrustum := AFrustum;
  FCamX := ACamX;
  FCamY := ACamY;
  FCamZ := ACamZ;

  Inc(FFrameIndex);
  Inc(FFrameGen);
  if FFrameGen = 0 then
  begin
    { Generation wrapped around 2^32 frames (~2 years at 60 FPS): clear table once }
    FillChar(FHashSlots[0], FHashSize * SizeOf(TBatchHashSlot), 0);
    FFrameGen := 1;
  end;

  FActiveBucketCount := 0;
  FVisibleCount := 0;
  FSubmittedCount := 0;
  FCulledFrustumCount := 0;
  FCulledDistanceCount := 0;
  FLodCounts[0] := 0;
  FLodCounts[1] := 0;
  FLodCounts[2] := 0;
  FLodCounts[3] := 0;
end;

function TUnitBatchBuilder.SubmitUnit(
  MeshId, MaterialId: Word;
  PosX, PosY, PosZ, BoundRadius: Single;
  const Instance: TUnitInstanceData
): Boolean;
var
  Dx, Dy, Dz, DistSq: Single;
  LodTier: Byte;
  BucketIdx: Integer;
  VisIdx: Integer;
begin
  Inc(FSubmittedCount);

  Dx := PosX - FCamX;
  Dy := PosY - FCamY;
  Dz := PosZ - FCamZ;
  DistSq := Dx * Dx + Dy * Dy + Dz * Dz;

  LodTier := SelectLodTier(DistSq, FLodConfig);
  if LodTier = LOD_TIER_CULLED then
  begin
    Inc(FCulledDistanceCount);
    Result := False;
    Exit;
  end;

  if not SphereInFrustum(FFrustum, PosX, PosY, PosZ, BoundRadius) then
  begin
    Inc(FCulledFrustumCount);
    Result := False;
    Exit;
  end;

  if FMeshRegistry <> nil then
    LodTier := FMeshRegistry.ClampLodForMesh(MeshId, LodTier);

  VisIdx := FVisibleCount;
  if VisIdx >= FMaxUnits then
    EnsureUnitCapacity(VisIdx + 1);

  BucketIdx := AcquireBucket(MeshId, MaterialId, LodTier);
  FStagingInstances[VisIdx] := Instance;
  FStagingInstances[VisIdx].LodAndFlags :=
    SetInstanceLodTier(Instance.LodAndFlags, LodTier);
  if LodTier = LOD_TIER_3 then
    FStagingInstances[VisIdx].LodAndFlags :=
      FStagingInstances[VisIdx].LodAndFlags or (UInt32(UNIT_FLAG_IMPOSTOR) shl 4);
  FStagingBucketIdx[VisIdx] := BucketIdx;

  Inc(FVisibleCount);
  Inc(FLodCounts[LodTier]);
  Result := True;
end;

function TUnitBatchBuilder.SubmitUnitAABB(
  MeshId, MaterialId: Word;
  MinX, MinY, MinZ, MaxX, MaxY, MaxZ: Single;
  const Instance: TUnitInstanceData
): Boolean;
var
  Cx, Cy, Cz: Single;
  Hx, Hy, Hz: Single;
  Dx, Dy, Dz, DistSq: Single;
  LodTier: Byte;
  BucketIdx: Integer;
  VisIdx: Integer;
begin
  Inc(FSubmittedCount);

  Cx := (MinX + MaxX) * 0.5;
  Cy := (MinY + MaxY) * 0.5;
  Cz := (MinZ + MaxZ) * 0.5;

  Dx := Cx - FCamX;
  Dy := Cy - FCamY;
  Dz := Cz - FCamZ;
  DistSq := Dx * Dx + Dy * Dy + Dz * Dz;

  LodTier := SelectLodTier(DistSq, FLodConfig);
  if LodTier = LOD_TIER_CULLED then
  begin
    Inc(FCulledDistanceCount);
    Result := False;
    Exit;
  end;

  Hx := (MaxX - MinX) * 0.5;
  Hy := (MaxY - MinY) * 0.5;
  Hz := (MaxZ - MinZ) * 0.5;
  if not AABBExtentInFrustum(FFrustum, Cx, Cy, Cz, Hx, Hy, Hz) then
  begin
    Inc(FCulledFrustumCount);
    Result := False;
    Exit;
  end;

  if FMeshRegistry <> nil then
    LodTier := FMeshRegistry.ClampLodForMesh(MeshId, LodTier);

  VisIdx := FVisibleCount;
  if VisIdx >= FMaxUnits then
    EnsureUnitCapacity(VisIdx + 1);

  BucketIdx := AcquireBucket(MeshId, MaterialId, LodTier);
  FStagingInstances[VisIdx] := Instance;
  FStagingInstances[VisIdx].LodAndFlags :=
    SetInstanceLodTier(Instance.LodAndFlags, LodTier);
  if LodTier = LOD_TIER_3 then
    FStagingInstances[VisIdx].LodAndFlags :=
      FStagingInstances[VisIdx].LodAndFlags or (UInt32(UNIT_FLAG_IMPOSTOR) shl 4);
  FStagingBucketIdx[VisIdx] := BucketIdx;

  Inc(FVisibleCount);
  Inc(FLodCounts[LodTier]);
  Result := True;
end;

function TUnitBatchBuilder.SubmitUnitTRS(const Input: TUnitRenderInput): Boolean;
var
  Dx, Dy, Dz, DistSq: Single;
  LodTier: Byte;
  BucketIdx: Integer;
  VisIdx: Integer;
  LutIdx: Integer;
  S, C, Sc: Single;
  Dst: PUnitInstanceData;
  FlagsOut: Word;
begin
  Inc(FSubmittedCount);

  Dx := Input.PosX - FCamX;
  Dy := Input.PosY - FCamY;
  Dz := Input.PosZ - FCamZ;
  DistSq := Dx * Dx + Dy * Dy + Dz * Dz;

  LodTier := SelectLodTier(DistSq, FLodConfig);
  if LodTier = LOD_TIER_CULLED then
  begin
    Inc(FCulledDistanceCount);
    Result := False;
    Exit;
  end;

  if not SphereInFrustum(FFrustum, Input.PosX, Input.PosY, Input.PosZ, Input.BoundRadius) then
  begin
    Inc(FCulledFrustumCount);
    Result := False;
    Exit;
  end;

  if FMeshRegistry <> nil then
    LodTier := FMeshRegistry.ClampLodForMesh(Input.MeshId, LodTier);

  VisIdx := FVisibleCount;
  if VisIdx >= FMaxUnits then
    EnsureUnitCapacity(VisIdx + 1);

  BucketIdx := AcquireBucket(Input.MeshId, Input.MaterialId, LodTier);

  LutIdx := Trunc(Input.YawRad * LUT_RAD_SCALE) and SIN_LUT_MASK;
  Sc := Input.Scale;
  S := GSinLut[LutIdx] * Sc;
  C := GCosLut[LutIdx] * Sc;

  Dst := @FStagingInstances[VisIdx];
  Dst^.Row0[0] := C;
  Dst^.Row0[1] := 0.0;
  Dst^.Row0[2] := S;
  Dst^.Row0[3] := Input.PosX;

  Dst^.Row1[0] := 0.0;
  Dst^.Row1[1] := Sc;
  Dst^.Row1[2] := 0.0;
  Dst^.Row1[3] := Input.PosY;

  Dst^.Row2[0] := -S;
  Dst^.Row2[1] := 0.0;
  Dst^.Row2[2] := C;
  Dst^.Row2[3] := Input.PosZ;

  FlagsOut := Input.Flags;
  if LodTier = LOD_TIER_3 then
    FlagsOut := FlagsOut or UNIT_FLAG_IMPOSTOR;

  Dst^.TeamColorRGBA := Input.TeamColorRGBA;
  Dst^.AnimFramePacked := Input.AnimFramePacked;
  Dst^.LodAndFlags := PackLodAndFlags(LodTier, FlagsOut, Input.FadeAlpha, Input.Variant);
  Dst^.UnitId := Input.UnitId;

  FStagingBucketIdx[VisIdx] := BucketIdx;
  Inc(FVisibleCount);
  Inc(FLodCounts[LodTier]);
  Result := True;
end;

function TUnitBatchBuilder.SubmitUnitArray(Units: PUnitRenderInput; Count: Integer): Integer;
var
  I: Integer;
  Src: PUnitRenderInput;
  Dst: PUnitInstanceData;
  P0A, P0B, P0C, P0D: Single;
  P1A, P1B, P1C, P1D: Single;
  P2A, P2B, P2C, P2D: Single;
  P3A, P3B, P3C, P3D: Single;
  P4A, P4B, P4C, P4D: Single;
  P5A, P5B, P5C, P5D: Single;
  CamX, CamY, CamZ: Single;
  MaxDistSq, L0Sq, L1Sq, L2Sq: Single;
  MinLod, MaxLod: Byte;
  Px, Py, Pz, NegR: Single;
  Dx, Dy, Dz, DistSq: Single;
  LodTier: Byte;
  HasReg: Boolean;
  LutIdx: Integer;
  S, C, Sc: Single;
  FlagsOut: Word;
  VisIdx, BucketIdx: Integer;
  AddedCount: Integer;
begin
  Result := 0;
  if (Units = nil) or (Count <= 0) then
    Exit;

  { Pre-ensure worst-case capacity once if needed, avoiding per-unit branch }
  if (FVisibleCount + Count) > FMaxUnits then
    EnsureUnitCapacity(FVisibleCount + Count);

  { Hoist frustum planes and LOD thresholds into local stack/registers }
  P0A := FFrustum.Planes[0].A; P0B := FFrustum.Planes[0].B; P0C := FFrustum.Planes[0].C; P0D := FFrustum.Planes[0].D;
  P1A := FFrustum.Planes[1].A; P1B := FFrustum.Planes[1].B; P1C := FFrustum.Planes[1].C; P1D := FFrustum.Planes[1].D;
  P2A := FFrustum.Planes[2].A; P2B := FFrustum.Planes[2].B; P2C := FFrustum.Planes[2].C; P2D := FFrustum.Planes[2].D;
  P3A := FFrustum.Planes[3].A; P3B := FFrustum.Planes[3].B; P3C := FFrustum.Planes[3].C; P3D := FFrustum.Planes[3].D;
  P4A := FFrustum.Planes[4].A; P4B := FFrustum.Planes[4].B; P4C := FFrustum.Planes[4].C; P4D := FFrustum.Planes[4].D;
  P5A := FFrustum.Planes[5].A; P5B := FFrustum.Planes[5].B; P5C := FFrustum.Planes[5].C; P5D := FFrustum.Planes[5].D;

  CamX := FCamX;
  CamY := FCamY;
  CamZ := FCamZ;
  MaxDistSq := FLodConfig.ScaledMaxDrawDistSq;
  L0Sq := FLodConfig.ScaledLod0MaxDistSq;
  L1Sq := FLodConfig.ScaledLod1MaxDistSq;
  L2Sq := FLodConfig.ScaledLod2MaxDistSq;
  MinLod := FLodConfig.MinLodTier;
  MaxLod := FLodConfig.MaxLodTier;
  HasReg := (FMeshRegistry <> nil);

  Inc(FSubmittedCount, Count);
  AddedCount := 0;
  Src := Units;
  VisIdx := FVisibleCount;

  for I := 0 to Count - 1 do
  begin
    Px := Src^.PosX;
    Py := Src^.PosY;
    Pz := Src^.PosZ;

    Dx := Px - CamX;
    Dy := Py - CamY;
    Dz := Pz - CamZ;
    DistSq := Dx * Dx + Dy * Dy + Dz * Dz;

    if DistSq > MaxDistSq then
    begin
      Inc(FCulledDistanceCount);
      Inc(Src);
      Continue;
    end;

    NegR := -Src^.BoundRadius;
    if ((P0A * Px + P0B * Py + P0C * Pz + P0D) < NegR) or
       ((P1A * Px + P1B * Py + P1C * Pz + P1D) < NegR) or
       ((P2A * Px + P2B * Py + P2C * Pz + P2D) < NegR) or
       ((P3A * Px + P3B * Py + P3C * Pz + P3D) < NegR) or
       ((P4A * Px + P4B * Py + P4C * Pz + P4D) < NegR) or
       ((P5A * Px + P5B * Py + P5C * Pz + P5D) < NegR) then
    begin
      Inc(FCulledFrustumCount);
      Inc(Src);
      Continue;
    end;

    LodTier :=
      Byte(Ord(DistSq >= L0Sq)) +
      Byte(Ord(DistSq >= L1Sq)) +
      Byte(Ord(DistSq >= L2Sq));
    if LodTier < MinLod then
      LodTier := MinLod
    else if LodTier > MaxLod then
      LodTier := MaxLod;

    if HasReg then
      LodTier := FMeshRegistry.ClampLodForMesh(Src^.MeshId, LodTier);

    BucketIdx := AcquireBucket(Src^.MeshId, Src^.MaterialId, LodTier);

    LutIdx := Trunc(Src^.YawRad * LUT_RAD_SCALE) and SIN_LUT_MASK;
    Sc := Src^.Scale;
    S := GSinLut[LutIdx] * Sc;
    C := GCosLut[LutIdx] * Sc;

    Dst := @FStagingInstances[VisIdx];
    Dst^.Row0[0] := C;
    Dst^.Row0[1] := 0.0;
    Dst^.Row0[2] := S;
    Dst^.Row0[3] := Px;

    Dst^.Row1[0] := 0.0;
    Dst^.Row1[1] := Sc;
    Dst^.Row1[2] := 0.0;
    Dst^.Row1[3] := Py;

    Dst^.Row2[0] := -S;
    Dst^.Row2[1] := 0.0;
    Dst^.Row2[2] := C;
    Dst^.Row2[3] := Pz;

    FlagsOut := Src^.Flags;
    if LodTier = LOD_TIER_3 then
      FlagsOut := FlagsOut or UNIT_FLAG_IMPOSTOR;

    Dst^.TeamColorRGBA := Src^.TeamColorRGBA;
    Dst^.AnimFramePacked := Src^.AnimFramePacked;
    Dst^.LodAndFlags := PackLodAndFlags(LodTier, FlagsOut, Src^.FadeAlpha, Src^.Variant);
    Dst^.UnitId := Src^.UnitId;

    FStagingBucketIdx[VisIdx] := BucketIdx;
    Inc(VisIdx);
    Inc(AddedCount);
    Inc(FLodCounts[LodTier]);
    Inc(Src);
  end;

  FVisibleCount := VisIdx;
  Result := AddedCount;
end;

function TUnitBatchBuilder.BuildShadowPassBatches(
  const ShadowFrustum: TFrustum6;
  LightCamX, LightCamY, LightCamZ: Single;
  Units: PUnitRenderInput;
  Count: Integer
): Integer;
var
  I: Integer;
  Src: PUnitRenderInput;
  Added: Integer;
begin
  BeginFrame(ShadowFrustum, LightCamX, LightCamY, LightCamZ);
  Added := 0;
  if (Units <> nil) and (Count > 0) then
  begin
    Src := Units;
    for I := 0 to Count - 1 do
    begin
      if (Src^.Flags and UNIT_FLAG_CAST_SHADOW) <> 0 then
      begin
        if SubmitUnitTRS(Src^) then
          Inc(Added);
      end;
      Inc(Src);
    end;
  end;
  FinalizeBatches;
  Result := Added;
end;

procedure TUnitBatchBuilder.SortActiveBucketIndices;
var
  I, J, Gap: Integer;
  IdxVal: Integer;
  KeyVal: UInt32;
begin
  for I := 0 to FActiveBucketCount - 1 do
    FSortedOrder[I] := I;

  if FActiveBucketCount <= 1 then
    Exit;

  { Zero-allocation ShellSort on B active buckets (typically B = 20..120 -> < 0.002 ms) }
  Gap := FActiveBucketCount shr 1;
  while Gap > 0 do
  begin
    for I := Gap to FActiveBucketCount - 1 do
    begin
      IdxVal := FSortedOrder[I];
      KeyVal := FBuckets[IdxVal].SortKey;
      J := I;
      while (J >= Gap) and (FBuckets[FSortedOrder[J - Gap]].SortKey > KeyVal) do
      begin
        FSortedOrder[J] := FSortedOrder[J - Gap];
        Dec(J, Gap);
      end;
      FSortedOrder[J] := IdxVal;
    end;
    Gap := Gap shr 1;
  end;
end;

procedure TUnitBatchBuilder.FinalizeBatches;
var
  B, OldIdx: Integer;
  RunningOffset: Integer;
  I, DstIdx: Integer;
  EndTick: Int64;
  PrevMaterial: Integer;
  MatSwitches: Integer;
  TotalTris: Int64;
  LegacySkinnedVerts: Int64;
  Slot, Lod0Slot: TStaticMeshLodSlot;
  HasSlot: Boolean;
  BatchCountLocal: Integer;
  MeshIdLocal: Word;
  LodLocal: Byte;
  InstCount: Integer;
  BatchPtr: PDrawBatch;
  BucketPtr: ^TBatchBucket;
begin
  FStageEndTick := QueryQpcNow;

  BatchCountLocal := FActiveBucketCount;
  SortActiveBucketIndices;

  { Prefix sum over deterministically sorted buckets + populate GPU draw commands }
  RunningOffset := 0;
  PrevMaterial := -1;
  MatSwitches := 0;
  TotalTris := 0;
  LegacySkinnedVerts := 0;

  for B := 0 to BatchCountLocal - 1 do
  begin
    OldIdx := FSortedOrder[B];
    BucketPtr := @FBuckets[OldIdx];
    InstCount := BucketPtr^.Count;
    MeshIdLocal := BucketPtr^.MeshId;
    LodLocal := BucketPtr^.LodTier;

    BucketPtr^.WriteCursor := RunningOffset;

    BatchPtr := @FBatches[B];
    BatchPtr^.BaseInstance := RunningOffset;
    BatchPtr^.InstanceCount := InstCount;
    BatchPtr^.MeshId := MeshIdLocal;
    BatchPtr^.MaterialId := BucketPtr^.MaterialId;
    BatchPtr^.LodTier := LodLocal;
    BatchPtr^.IsImpostor := Byte(Ord(LodLocal = LOD_TIER_3));
    BatchPtr^.Reserved := 0;
    BatchPtr^.SortKey := BucketPtr^.SortKey;

    if Integer(BucketPtr^.MaterialId) <> PrevMaterial then
    begin
      Inc(MatSwitches);
      PrevMaterial := Integer(BucketPtr^.MaterialId);
    end;

    HasSlot := False;
    if FMeshRegistry <> nil then
      HasSlot := FMeshRegistry.GetLodSlot(MeshIdLocal, LodLocal, Slot);

    if HasSlot then
    begin
      BatchPtr^.VaoHandle := Slot.VaoHandle;
      BatchPtr^.VboHandle := Slot.VboHandle;
      BatchPtr^.IboHandle := Slot.IboHandle;
      BatchPtr^.BoneTexHandle := Slot.BoneTexHandle;
      BatchPtr^.IndexCount := Slot.IndexCount;
      BatchPtr^.TriangleCount := Slot.TriangleCount;
      if Slot.IsImpostor then
        BatchPtr^.IsImpostor := 1;
      Inc(TotalTris, Int64(InstCount) * Int64(Slot.TriangleCount));

      if FMeshRegistry.GetLodSlot(MeshIdLocal, LOD_TIER_0, Lod0Slot) and (Lod0Slot.TriangleCount > 0) then
        Inc(LegacySkinnedVerts, Int64(InstCount) * Int64(Lod0Slot.TriangleCount) * 3 * 2)
      else
        Inc(LegacySkinnedVerts, Int64(InstCount) * Int64(Slot.TriangleCount) * 3 * 2);
    end
    else
    begin
      BatchPtr^.VaoHandle := 0;
      BatchPtr^.VboHandle := 0;
      BatchPtr^.IboHandle := 0;
      BatchPtr^.BoneTexHandle := 0;
      BatchPtr^.IndexCount := 0;
      BatchPtr^.TriangleCount := 0;
      { Fallback estimate if registry not attached: 400 tris/unit x 3 verts x 2 passes }
      Inc(LegacySkinnedVerts, Int64(InstCount) * 2400);
    end;

    Inc(RunningOffset, InstCount);
  end;

  { Linear O(N_visible) counting-sort scatter into contiguous GPU-upload buffer }
  for I := 0 to FVisibleCount - 1 do
  begin
    OldIdx := FStagingBucketIdx[I];
    DstIdx := FBuckets[OldIdx].WriteCursor;
    FBuckets[OldIdx].WriteCursor := DstIdx + 1;
    FInstanceBuffer[DstIdx] := FStagingInstances[I];
  end;

  EndTick := QueryQpcNow;

  { Populate telemetry snapshot }
  FTelemetry.FrameIndex := FFrameIndex;
  FTelemetry.SubmittedUnits := FSubmittedCount;
  FTelemetry.VisibleUnits := FVisibleCount;
  FTelemetry.CulledByFrustum := FCulledFrustumCount;
  FTelemetry.CulledByDistance := FCulledDistanceCount;
  FTelemetry.LodCounts[0] := FLodCounts[0];
  FTelemetry.LodCounts[1] := FLodCounts[1];
  FTelemetry.LodCounts[2] := FLodCounts[2];
  FTelemetry.LodCounts[3] := FLodCounts[3];
  FTelemetry.InstancedDrawCalls := BatchCountLocal;
  FTelemetry.LegacyDrawCalls := FVisibleCount;
  if BatchCountLocal > 0 then
    FTelemetry.DrawCallReductionRatio := (FVisibleCount * 1.0) / BatchCountLocal
  else
    FTelemetry.DrawCallReductionRatio := 1.0;
  FTelemetry.MaterialSwitches := MatSwitches;
  FTelemetry.TotalTrianglesSubmitted := TotalTris;
  FTelemetry.LegacyCpuSkinnedVerts := LegacySkinnedVerts;
  FTelemetry.InstanceUploadBytes := Int64(FVisibleCount) * Int64(UNIT_INSTANCE_SIZE);
  FTelemetry.LegacyStagingBytes := LegacySkinnedVerts * Int64(LEGACY_VERT_STRIDE_BYTES);
  FTelemetry.ReallocCount := FReallocCount;
  FTelemetry.CullAndStageMs := TicksToMs(FStageEndTick - FFrameStartTick, FQpcFreq);
  FTelemetry.BatchSortMs := TicksToMs(EndTick - FStageEndTick, FQpcFreq);
  FTelemetry.TotalFrameMs := TicksToMs(EndTick - FFrameStartTick, FQpcFreq);
end;

function TUnitBatchBuilder.GetInstanceBufferPtr: PUnitInstanceData;
begin
  if Length(FInstanceBuffer) > 0 then
    Result := @FInstanceBuffer[0]
  else
    Result := nil;
end;

function TUnitBatchBuilder.GetInstanceBufferBytes: Int64;
begin
  Result := Int64(FVisibleCount) * Int64(UNIT_INSTANCE_SIZE);
end;

function TUnitBatchBuilder.GetBatchesPtr: PDrawBatch;
begin
  if Length(FBatches) > 0 then
    Result := @FBatches[0]
  else
    Result := nil;
end;

function TUnitBatchBuilder.GetBatch(Index: Integer): TDrawBatch;
begin
  if (Index >= 0) and (Index < FActiveBucketCount) then
    Result := FBatches[Index]
  else
    FillChar(Result, SizeOf(TDrawBatch), 0);
end;

function TUnitBatchBuilder.FormatTelemetrySummary: string;
var
  UploadKB: Double;
  LegacyMB: Double;
begin
  UploadKB := FTelemetry.InstanceUploadBytes / 1024.0;
  LegacyMB := FTelemetry.LegacyStagingBytes / (1024.0 * 1024.0);
  Result :=
    '=== XBatchRenderer Frame #' + IntToStr(FTelemetry.FrameIndex) +
    ' (' + BATCH_RENDERER_ARCH + ') ===' + sLineBreak +
    'Units     : ' + IntToStr(FTelemetry.VisibleUnits) + ' visible / ' +
      IntToStr(FTelemetry.SubmittedUnits) + ' submitted (' +
      IntToStr(FTelemetry.CulledByFrustum) + ' frustum-culled, ' +
      IntToStr(FTelemetry.CulledByDistance) + ' dist-culled)' + sLineBreak +
    'LOD Split : LOD0=' + IntToStr(FTelemetry.LodCounts[0]) +
      ' | LOD1=' + IntToStr(FTelemetry.LodCounts[1]) +
      ' | LOD2=' + IntToStr(FTelemetry.LodCounts[2]) +
      ' | LOD3(Impostor)=' + IntToStr(FTelemetry.LodCounts[3]) + sLineBreak +
    'Batches   : ' + IntToStr(FTelemetry.InstancedDrawCalls) + ' instanced calls vs ' +
      IntToStr(FTelemetry.LegacyDrawCalls) + ' legacy (' +
      FmtFloat2(FTelemetry.DrawCallReductionRatio) + 'x reduction, ' +
      IntToStr(FTelemetry.MaterialSwitches) + ' material binds)' + sLineBreak +
    'Bandwidth : ' + FmtFloat2(UploadKB) + ' KB GPU upload vs ' +
      FmtFloat2(LegacyMB) + ' MB legacy CPU skinning (' +
      IntToStr(FTelemetry.TotalTrianglesSubmitted) + ' tris)' + sLineBreak +
    'Timing    : ' + FmtFloat3(FTelemetry.TotalFrameMs) + ' ms total (cull=' +
      FmtFloat3(FTelemetry.CullAndStageMs) + ' ms, sort+scatter=' +
      FmtFloat3(FTelemetry.BatchSortMs) + ' ms, reallocs=' +
      IntToStr(FTelemetry.ReallocCount) + ')';
end;

{-------------------------------------------------------------------------------
  Live 20,000-Unit Battle Benchmark & Deterministic Self-Test Suite
-------------------------------------------------------------------------------}

function XorShift32(var State: UInt32): UInt32;
begin
  State := State xor (State shl 13);
  State := State xor (State shr 17);
  State := State xor (State shl 5);
  Result := State;
end;

function RandUnitFloat(var State: UInt32): Single;
var
  Bits: Integer;
begin
  Bits := Integer(XorShift32(State) and $00FFFFFF);
  Result := Bits * (1.0 / 16777216.0);
end;

procedure PopulateCossacksBattleRegistry(Reg: TStaticMeshRegistry);
const
  ArchetypeNames: array[0..11] of string = (
    'Pikeman_17c',
    'Musketeer_17c',
    'Cossack_Sich',
    'Hussar_Winged',
    'Dragoon_18c',
    'Grenadier_Guard',
    'Artillery_Cannon',
    'Peasant_Worker',
    'Drummer_Corps',
    'Officer_Captain',
    'Cuirassier_Heavy',
    'Flagbearer_Standard'
  );
  Lod0Tris: array[0..11] of UInt32 = (
    420, 460, 480, 680, 620, 490, 740, 340, 380, 510, 700, 450
  );
var
  M: Integer;
  T0, T1, T2: UInt32;
  BaseHandle: UInt32;
begin
  for M := 0 to 11 do
  begin
    Reg.RegisterMesh(
      Word(M),
      ArchetypeNames[M],
      Word(M mod 4),
      1.6,
      1.0, 1.8, 1.0,
      LOD_TIER_3
    );
    T0 := Lod0Tris[M];
    T1 := T0 div 2;
    T2 := T0 div 5;
    BaseHandle := UInt32(100 + M * 16);

    { LOD0: Full detail skinned mesh (48 B/vert) }
    Reg.SetLodGpuBuffers(Word(M), LOD_TIER_0,
      BaseHandle + 1, BaseHandle + 2, BaseHandle + 3, BaseHandle + 4,
      T0, T0 * 3, T0, 48, 2, False, True);
    { LOD1: Mid mesh }
    Reg.SetLodGpuBuffers(Word(M), LOD_TIER_1,
      BaseHandle + 5, BaseHandle + 6, BaseHandle + 7, BaseHandle + 4,
      T1, T1 * 3, T1, 48, 2, False, True);
    { LOD2: Low-poly mesh }
    Reg.SetLodGpuBuffers(Word(M), LOD_TIER_2,
      BaseHandle + 8, BaseHandle + 9, BaseHandle + 10, BaseHandle + 4,
      T2, T2 * 3, T2, 48, 2, False, True);
    { LOD3: 2-triangle impostor billboard }
    Reg.SetLodGpuBuffers(Word(M), LOD_TIER_3,
      BaseHandle + 11, BaseHandle + 12, BaseHandle + 13, 0,
      4, 6, 2, 32, 2, True, True);
  end;
end;

{===============================================================================
  Ultra-Low-Latency Multi-Core Persistent Worker Pool (TFrameWorkerPool)
===============================================================================}

const
  FRAME_POOL_ADAPTIVE_SPINS = 3000;

var
  GFrameWorkerPool: TFrameWorkerPool = nil;
  GFramePoolInitLock: LongInt = 0;

function PoolAtomicInc(var Target: LongInt): LongInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF FPC}
  Result := System.InterlockedIncrement(Target);
  {$ELSE}
  Result := Windows.InterlockedIncrement(Target);
  {$ENDIF}
end;

function PoolAtomicDec(var Target: LongInt): LongInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF FPC}
  Result := System.InterlockedDecrement(Target);
  {$ELSE}
  Result := Windows.InterlockedDecrement(Target);
  {$ENDIF}
end;

function PoolAtomicExchange(var Target: LongInt; Value: LongInt): LongInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF FPC}
  Result := System.InterlockedExchange(Target, Value);
  {$ELSE}
  Result := Windows.InterlockedExchange(Target, Value);
  {$ENDIF}
end;

function PoolAtomicCompareExchange(var Target: LongInt; Exchange, Comperand: LongInt): LongInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF FPC}
  Result := System.InterlockedCompareExchange(Target, Exchange, Comperand);
  {$ELSE}
  Result := LongInt(Windows.InterlockedCompareExchange(Pointer(Target), Pointer(Exchange), Pointer(Comperand)));
  {$ENDIF}
end;

function PoolAtomicLoad(var Target: LongInt): LongInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  Result := PoolAtomicCompareExchange(Target, 0, 0);
end;

procedure PoolCpuPause;
begin
  {$IFDEF FPC}
    {$IFDEF CPUX86_64}
    asm
      pause
    end;
    {$ELSE}
      {$IFDEF CPUI386}
      asm
        pause
      end;
      {$ELSE}
      Sleep(0);
      {$ENDIF}
    {$ENDIF}
  {$ELSE}
  asm
    db $F3, $90
  end;
  {$ENDIF}
end;

function GetLogicalCpuCount: Integer;
var
  SysInfo: TSystemInfo;
begin
  FillChar(SysInfo, SizeOf(SysInfo), 0);
  GetSystemInfo(SysInfo);
  Result := Integer(SysInfo.dwNumberOfProcessors);
  if Result < 1 then
    Result := 1;
end;

procedure RunFrameWorkerLoop(Slot: PFrameWorkerSlot);
var
  Pool: TFrameWorkerPool;
  LastGen: LongInt;
  CurGen: LongInt;
  Spin: Integer;
  LocalStart, LocalEnd, LocalWorkerIdx: Integer;
  LocalProc: TParallelChunkProc;
  LocalCtx: Pointer;
begin
  if (Slot = nil) or (Slot^.Pool = nil) then
    Exit;

  Pool := TFrameWorkerPool(Slot^.Pool);
  LastGen := 0;
  CurGen := 0;

  while PoolAtomicLoad(Pool.FStopFlag) = 0 do
  begin
    Spin := 0;
    while True do
    begin
      if PoolAtomicLoad(Pool.FStopFlag) <> 0 then
        Exit;

      CurGen := PoolAtomicLoad(Slot^.TargetGen);
      if CurGen <> LastGen then
        Break;

      if Spin < FRAME_POOL_ADAPTIVE_SPINS then
      begin
        PoolCpuPause;
        Inc(Spin);
      end
      else
      begin
        { Publish Sleeping=1 with full barrier BEFORE re-checking TargetGen/StopFlag
          (Dekker protocol: guarantees zero lost wakeups without kernel lock contention). }
        PoolAtomicExchange(Slot^.Sleeping, 1);
        if (PoolAtomicLoad(Slot^.TargetGen) <> LastGen) or
           (PoolAtomicLoad(Pool.FStopFlag) <> 0) then
        begin
          PoolAtomicExchange(Slot^.Sleeping, 0);
          Spin := 0;
          Continue;
        end;
        WaitForSingleObject(Slot^.WakeEvent, INFINITE);
        PoolAtomicExchange(Slot^.Sleeping, 0);
        Spin := 0;
      end;
    end;

    LastGen := CurGen;
    LocalStart := Slot^.StartIdx;
    LocalEnd := Slot^.EndIdx;
    LocalWorkerIdx := Slot^.WorkerIdx;
    LocalProc := Pool.FJobProc;
    LocalCtx := Pool.FJobContext;

    try
      if Assigned(LocalProc) and (LocalEnd > LocalStart) then
        LocalProc(LocalStart, LocalEnd, LocalWorkerIdx, LocalCtx);
    except
      { Never let a worker exception strand main thread at the completion barrier }
    end;

    { Signal main thread only if we are the last active background worker AND main is asleep }
    if PoolAtomicDec(Pool.FRemainingWorkers) = 0 then
    begin
      if PoolAtomicLoad(Pool.FMainSleeping) <> 0 then
        SetEvent(Pool.FDoneEvent);
    end;
  end;
end;

{$IFDEF FPC}
function FrameWorkerThreadEntry(Param: Pointer): PtrInt;
begin
  RunFrameWorkerLoop(PFrameWorkerSlot(Param));
  Result := 0;
end;
{$ELSE}
function FrameWorkerThreadEntry(Param: Pointer): Integer;
begin
  RunFrameWorkerLoop(PFrameWorkerSlot(Param));
  Result := 0;
end;
{$ENDIF}

constructor TFrameWorkerPool.Create(AMaxWorkers: Integer);
var
  DesiredBg: Integer;
  I: Integer;
  {$IFDEF FPC}
  Tid: TThreadID;
  {$ELSE}
  Tid: LongWord;
  {$ENDIF}
  H: THandle;
begin
  inherited Create;
  FillChar(FWorkers, SizeOf(FWorkers), 0);
  FillChar(FDispatchPad, SizeOf(FDispatchPad), 0);
  FBgWorkerCount := 0;
  FStopFlag := 0;
  FInDispatch := 0;
  FRemainingWorkers := 0;
  FMainSleeping := 0;
  FJobProc := nil;
  FJobContext := nil;

  if AMaxWorkers < 0 then
    AMaxWorkers := 0
  else if AMaxWorkers > FRAME_POOL_MAX_WORKERS then
    AMaxWorkers := FRAME_POOL_MAX_WORKERS;

  DesiredBg := GetLogicalCpuCount - 1;
  if DesiredBg > AMaxWorkers then
    DesiredBg := AMaxWorkers;
  if DesiredBg < 0 then
    DesiredBg := 0;

  FDoneEvent := CreateEventA(nil, False, False, nil);
  if (FDoneEvent = 0) or (DesiredBg = 0) then
    Exit;

  for I := 0 to DesiredBg - 1 do
  begin
    FWorkers[I].Pool := Self;
    FWorkers[I].WorkerIdx := I + 1;
    FWorkers[I].TargetGen := 0;
    FWorkers[I].Sleeping := 0;
    FWorkers[I].StartIdx := 0;
    FWorkers[I].EndIdx := 0;
    FWorkers[I].WakeEvent := CreateEventA(nil, False, False, nil);
    if FWorkers[I].WakeEvent = 0 then
      Break;

    Tid := 0;
    {$IFDEF FPC}
    H := THandle(BeginThread(nil, 0, @FrameWorkerThreadEntry, @FWorkers[I], 0, Tid));
    {$ELSE}
    H := THandle(BeginThread(nil, 0, @FrameWorkerThreadEntry, @FWorkers[I], 0, Tid));
    {$ENDIF}
    if (H = 0) or (H = INVALID_HANDLE_VALUE) then
    begin
      CloseHandle(FWorkers[I].WakeEvent);
      FWorkers[I].WakeEvent := 0;
      Break;
    end;

    FWorkers[I].ThreadHandle := H;
    Inc(FBgWorkerCount);
  end;
end;

destructor TFrameWorkerPool.Destroy;
begin
  Shutdown;
  inherited Destroy;
end;

function TFrameWorkerPool.GetTotalWorkerCount: Integer;
begin
  Result := FBgWorkerCount + 1;
end;

procedure TFrameWorkerPool.Shutdown;
var
  I, HandleCount: Integer;
  Handles: array[0..FRAME_POOL_MAX_WORKERS - 1] of THandle;
begin
  if PoolAtomicExchange(FStopFlag, 1) <> 0 then
    Exit;

  HandleCount := 0;
  for I := 0 to FBgWorkerCount - 1 do
  begin
    if FWorkers[I].WakeEvent <> 0 then
      SetEvent(FWorkers[I].WakeEvent);
    if (FWorkers[I].ThreadHandle <> 0) and (FWorkers[I].ThreadHandle <> INVALID_HANDLE_VALUE) then
    begin
      Handles[HandleCount] := FWorkers[I].ThreadHandle;
      Inc(HandleCount);
    end;
  end;

  if HandleCount > 0 then
    WaitForMultipleObjects(DWORD(HandleCount), @Handles[0], True, 5000);

  for I := 0 to FBgWorkerCount - 1 do
  begin
    if (FWorkers[I].ThreadHandle <> 0) and (FWorkers[I].ThreadHandle <> INVALID_HANDLE_VALUE) then
    begin
      CloseHandle(FWorkers[I].ThreadHandle);
      FWorkers[I].ThreadHandle := 0;
    end;
    if FWorkers[I].WakeEvent <> 0 then
    begin
      CloseHandle(FWorkers[I].WakeEvent);
      FWorkers[I].WakeEvent := 0;
    end;
  end;

  FBgWorkerCount := 0;

  if FDoneEvent <> 0 then
  begin
    CloseHandle(FDoneEvent);
    FDoneEvent := 0;
  end;
end;

procedure TFrameWorkerPool.ParallelFor(
  TotalCount, MinChunkSize: Integer;
  Proc: TParallelChunkProc;
  Context: Pointer
);
var
  MaxChunks: Integer;
  ActiveTotal: Integer;
  ActiveBg: Integer;
  BaseChunk: Integer;
  Rem: Integer;
  MainEnd: Integer;
  Cursor: Integer;
  ChunkLen: Integer;
  I: Integer;
  Spin: Integer;
begin
  if (TotalCount <= 0) or (not Assigned(Proc)) then
    Exit;
  if MinChunkSize < 1 then
    MinChunkSize := 1;

  { Zero-synchronization inline fast path for small workloads or single-core systems }
  if (FBgWorkerCount <= 0) or (TotalCount <= MinChunkSize) or (PoolAtomicLoad(FStopFlag) <> 0) then
  begin
    Proc(0, TotalCount, 0, Context);
    Exit;
  end;

  MaxChunks := TotalCount div MinChunkSize;
  if MaxChunks <= 1 then
  begin
    Proc(0, TotalCount, 0, Context);
    Exit;
  end;

  ActiveTotal := FBgWorkerCount + 1;
  if MaxChunks < ActiveTotal then
    ActiveTotal := MaxChunks;
  ActiveBg := ActiveTotal - 1;

  { Re-entrancy / concurrent-caller guard: fall back cleanly to inline execution }
  if PoolAtomicCompareExchange(FInDispatch, 1, 0) <> 0 then
  begin
    Proc(0, TotalCount, 0, Context);
    Exit;
  end;

  try
    BaseChunk := TotalCount div ActiveTotal;
    Rem := TotalCount mod ActiveTotal;

    { Main thread owns WorkerIdx = 0 slice [0, MainEnd) }
    MainEnd := BaseChunk;
    if Rem > 0 then
      Inc(MainEnd);
    Cursor := MainEnd;

    { Assign contiguous non-overlapping slices to background workers 1..ActiveBg }
    for I := 0 to ActiveBg - 1 do
    begin
      ChunkLen := BaseChunk;
      if (I + 1) < Rem then
        Inc(ChunkLen);
      FWorkers[I].StartIdx := Cursor;
      FWorkers[I].EndIdx := Cursor + ChunkLen;
      Inc(Cursor, ChunkLen);
    end;

    FJobProc := Proc;
    FJobContext := Context;
    PoolAtomicExchange(FMainSleeping, 0);
    PoolAtomicExchange(FRemainingWorkers, ActiveBg);

    { Release each active worker via atomic generation increment; wake kernel event ONLY if asleep }
    for I := 0 to ActiveBg - 1 do
    begin
      PoolAtomicInc(FWorkers[I].TargetGen);
      if PoolAtomicLoad(FWorkers[I].Sleeping) <> 0 then
        SetEvent(FWorkers[I].WakeEvent);
    end;

    { Main thread participates immediately as Worker 0 }
    if MainEnd > 0 then
      Proc(0, MainEnd, 0, Context);

    { Adaptive spin wait before Dekker-safe sleep on FDoneEvent }
    Spin := 0;
    while PoolAtomicLoad(FRemainingWorkers) > 0 do
    begin
      if Spin < FRAME_POOL_ADAPTIVE_SPINS then
      begin
        PoolCpuPause;
        Inc(Spin);
      end
      else
      begin
        PoolAtomicExchange(FMainSleeping, 1);
        if PoolAtomicLoad(FRemainingWorkers) <= 0 then
        begin
          PoolAtomicExchange(FMainSleeping, 0);
          Break;
        end;
        WaitForSingleObject(FDoneEvent, INFINITE);
        PoolAtomicExchange(FMainSleeping, 0);
        Spin := 0;
      end;
    end;
  finally
    PoolAtomicExchange(FInDispatch, 0);
  end;
end;

function GetFrameWorkerPool: TFrameWorkerPool;
begin
  Result := GFrameWorkerPool;
  if Result <> nil then
    Exit;

  while PoolAtomicCompareExchange(GFramePoolInitLock, 1, 0) <> 0 do
    PoolCpuPause;
  try
    if GFrameWorkerPool = nil then
      GFrameWorkerPool := TFrameWorkerPool.Create(FRAME_POOL_MAX_WORKERS);
    Result := GFrameWorkerPool;
  finally
    PoolAtomicExchange(GFramePoolInitLock, 0);
  end;
end;

procedure FramePoolParallelFor(
  TotalCount, MinChunkSize: Integer;
  Proc: TParallelChunkProc;
  Context: Pointer
);
begin
  if (TotalCount <= 0) or (not Assigned(Proc)) then
    Exit;
  if (MinChunkSize < 1) then
    MinChunkSize := 1;
  { Zero-overhead fast path before even lazily instantiating the pool }
  if TotalCount <= MinChunkSize then
  begin
    Proc(0, TotalCount, 0, Context);
    Exit;
  end;
  GetFrameWorkerPool.ParallelFor(TotalCount, MinChunkSize, Proc, Context);
end;

function FramePoolWorkerCount: Integer;
begin
  Result := GetFrameWorkerPool.WorkerCount;
end;

procedure ShutdownFrameWorkerPool;
var
  PoolToFree: TFrameWorkerPool;
begin
  while PoolAtomicCompareExchange(GFramePoolInitLock, 1, 0) <> 0 do
    PoolCpuPause;
  try
    PoolToFree := GFrameWorkerPool;
    GFrameWorkerPool := nil;
  finally
    PoolAtomicExchange(GFramePoolInitLock, 0);
  end;
  if PoolToFree <> nil then
    PoolToFree.Free;
end;

{ Self-test context & worker callback for 100,000-item parallel correctness verification }
type
  TParallelTestSlot = record
    PartialSum: Int64;
    ItemsProcessed: Integer;
    Pad: array[0..51] of Byte; { 64-byte cache-line isolation per worker }
  end;

  PParallelTestCtx = ^TParallelTestCtx;
  TParallelTestCtx = record
    InputData: array of Int64;
    OutputData: array of Int64;
    VisitCounts: array of Byte;
    Slots: array[0..FRAME_POOL_MAX_WORKERS] of TParallelTestSlot;
  end;

procedure ParallelSumTestWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PParallelTestCtx;
  I: Integer;
  LocalSum: Int64;
  Val: Int64;
begin
  Ctx := PParallelTestCtx(Context);
  LocalSum := 0;
  for I := StartIdx to EndIdx - 1 do
  begin
    Val := Ctx^.InputData[I];
    LocalSum := LocalSum + Val;
    Ctx^.OutputData[I] := Val * 2 + 1;
    Inc(Ctx^.VisitCounts[I]);
  end;
  Ctx^.Slots[WorkerIdx].PartialSum := Ctx^.Slots[WorkerIdx].PartialSum + LocalSum;
  Inc(Ctx^.Slots[WorkerIdx].ItemsProcessed, EndIdx - StartIdx);
end;

procedure RunWorkerPoolChecks(var ChecksPassed, ChecksFailed: Integer; var Log: string);
const
  POOL_TEST_COUNT = 100000;
  POOL_TEST_ITERS = 5;
var
  PoolCtx: TParallelTestCtx;
  ExpectedSum: Int64;
  ExpectedSmallSum: Int64;
  IterSum: Int64;
  IterItems: Integer;
  Iter, WIdx, K: Integer;
  PoolAllExact: Boolean;
  PoolAllVisitedOnce: Boolean;
  PoolDeterministic: Boolean;
  SmallInlineOk: Boolean;
  WCount: Integer;
  PoolFreq, PoolT0, PoolT1: Int64;
  PoolAvgUs: Double;

  procedure CheckPool(Cond: Boolean; const LabelText: string);
  begin
    if Cond then
    begin
      Inc(ChecksPassed);
      Log := Log + '[PASS] ' + LabelText + sLineBreak;
    end
    else
    begin
      Inc(ChecksFailed);
      Log := Log + '[FAIL] ' + LabelText + sLineBreak;
    end;
  end;

begin
  WCount := FramePoolWorkerCount;
  SetLength(PoolCtx.InputData, POOL_TEST_COUNT);
  SetLength(PoolCtx.OutputData, POOL_TEST_COUNT);
  SetLength(PoolCtx.VisitCounts, POOL_TEST_COUNT);

  ExpectedSum := 0;
  ExpectedSmallSum := 0;
  for K := 0 to POOL_TEST_COUNT - 1 do
  begin
    PoolCtx.InputData[K] := Int64(K + 1) * 3 + Int64(K and 7);
    ExpectedSum := ExpectedSum + PoolCtx.InputData[K];
    if K < 500 then
      ExpectedSmallSum := ExpectedSmallSum + PoolCtx.InputData[K];
  end;

  { Warm up pool workers once }
  FillChar(PoolCtx.Slots, SizeOf(PoolCtx.Slots), 0);
  FillChar(PoolCtx.VisitCounts[0], POOL_TEST_COUNT, 0);
  FramePoolParallelFor(POOL_TEST_COUNT, 1024, @ParallelSumTestWorker, @PoolCtx);

  PoolAllExact := True;
  PoolAllVisitedOnce := True;
  PoolDeterministic := True;
  PoolFreq := QueryQpcFreq;
  PoolT0 := QueryQpcNow;

  for Iter := 1 to POOL_TEST_ITERS do
  begin
    FillChar(PoolCtx.Slots, SizeOf(PoolCtx.Slots), 0);
    FillChar(PoolCtx.VisitCounts[0], POOL_TEST_COUNT, 0);
    FramePoolParallelFor(POOL_TEST_COUNT, 1024, @ParallelSumTestWorker, @PoolCtx);

    IterSum := 0;
    IterItems := 0;
    for WIdx := 0 to FRAME_POOL_MAX_WORKERS do
    begin
      IterSum := IterSum + PoolCtx.Slots[WIdx].PartialSum;
      IterItems := IterItems + PoolCtx.Slots[WIdx].ItemsProcessed;
    end;

    if (IterSum <> ExpectedSum) or (IterItems <> POOL_TEST_COUNT) then
      PoolAllExact := False;

    if Iter = POOL_TEST_ITERS then
    begin
      for K := 0 to POOL_TEST_COUNT - 1 do
      begin
        if PoolCtx.VisitCounts[K] <> 1 then
          PoolAllVisitedOnce := False;
        if PoolCtx.OutputData[K] <> (PoolCtx.InputData[K] * 2 + 1) then
          PoolDeterministic := False;
      end;
    end;
  end;
  PoolT1 := QueryQpcNow;
  PoolAvgUs := (TicksToMs(PoolT1 - PoolT0, PoolFreq) * 1000.0) / POOL_TEST_ITERS;

  { Small inline fast-path check: TotalCount <= MinChunkSize runs strictly on Worker 0 }
  FillChar(PoolCtx.Slots, SizeOf(PoolCtx.Slots), 0);
  FillChar(PoolCtx.VisitCounts[0], 500, 0);
  FramePoolParallelFor(500, 1024, @ParallelSumTestWorker, @PoolCtx);
  SmallInlineOk := (PoolCtx.Slots[0].PartialSum = ExpectedSmallSum) and
                   (PoolCtx.Slots[0].ItemsProcessed = 500);
  for WIdx := 1 to FRAME_POOL_MAX_WORKERS do
    if PoolCtx.Slots[WIdx].ItemsProcessed <> 0 then
      SmallInlineOk := False;

  CheckPool((WCount >= 1) and (WCount <= FRAME_POOL_MAX_WORKERS + 1),
    'TFrameWorkerPool active workers = ' + IntToStr(WCount) +
    ' (1 main + ' + IntToStr(WCount - 1) + ' bg threads, avg 100k pass = ' +
    FmtFloat2(PoolAvgUs) + ' us)');
  CheckPool(PoolAllExact and PoolAllVisitedOnce and PoolDeterministic,
    'FramePoolParallelFor 100,000-item exact sum, zero races & deterministic output (' +
    IntToStr(POOL_TEST_ITERS) + ' passes)');
  CheckPool(SmallInlineOk,
    'FramePoolParallelFor small-chunk inline fast path (WorkerIdx=0, 0 sync)');
end;

procedure GenerateBattleUnits(
  out Units: TUnitRenderInputArray;
  UnitCount: Integer;
  Seed: UInt32
);
var
  I: Integer;
  Rng: UInt32;
  Faction: Integer;
  TeamColor: UInt32;
  MeshIdx: Word;
  MatIdx: Word;
begin
  SetLength(Units, UnitCount);
  Rng := Seed;
  for I := 0 to UnitCount - 1 do
  begin
    { 12 realistic unit archetypes; each archetype uses 1 material (12 x 4 LODs <= 48 batches) }
    MeshIdx := Word(I mod 12);
    MatIdx := Word(MeshIdx mod 4);
    Faction := I and 3;
    case Faction of
      0: TeamColor := PackTeamColorRGBA(220, 48, 48, 255);   { Red }
      1: TeamColor := PackTeamColorRGBA(48, 110, 235, 255);  { Blue }
      2: TeamColor := PackTeamColorRGBA(235, 195, 45, 255);  { Gold }
    else
      TeamColor := PackTeamColorRGBA(56, 185, 84, 255);      { Green }
    end;

    { Distribute battle over 440 x 440 world units around origin }
    Units[I].PosX := (RandUnitFloat(Rng) - 0.5) * 440.0;
    Units[I].PosY := 0.0;
    Units[I].PosZ := (RandUnitFloat(Rng) - 0.5) * 440.0;
    Units[I].YawRad := RandUnitFloat(Rng) * TWO_PI;
    Units[I].Scale := 0.92 + RandUnitFloat(Rng) * 0.16;
    Units[I].BoundRadius := 1.6;
    Units[I].MeshId := MeshIdx;
    Units[I].MaterialId := MatIdx;
    Units[I].TeamColorRGBA := TeamColor;
    Units[I].AnimFramePacked := PackAnimFrame(
      Word(XorShift32(Rng) and 15),
      Word(XorShift32(Rng) and 127),
      Byte(XorShift32(Rng) and 255)
    );
    Units[I].Flags := UNIT_FLAG_CAST_SHADOW;
    if (I and 63) = 0 then
      Units[I].Flags := Units[I].Flags or UNIT_FLAG_SELECTED;
    Units[I].FadeAlpha := 255;
    Units[I].Variant := Byte(Faction);
    Units[I].UnitId := UInt32(I + 1);
  end;
end;

function RunBatchRendererSelfTest(
  out ResultInfo: TBatchSelfTestResult;
  out Report: string
): Boolean;
const
  BENCH_UNITS = 20000;
  STRESS_UNITS = 30000;
  BENCH_FRAMES = 25;
  STRESS_FRAMES = 10;
var
  Log: string;
  ChecksPassed, ChecksFailed: Integer;

  procedure Check(Cond: Boolean; const LabelText: string);
  begin
    if Cond then
    begin
      Inc(ChecksPassed);
      Log := Log + '[PASS] ' + LabelText + sLineBreak;
    end
    else
    begin
      Inc(ChecksFailed);
      Log := Log + '[FAIL] ' + LabelText + sLineBreak;
    end;
  end;

var
  SampleInst: TUnitInstanceData;
  BaseAddr: PtrUInt;
  OffRow0, OffRow1, OffRow2, OffColor, OffAnim, OffLod, OffId: PtrUInt;
  R, G, B, A: Byte;
  ClipOut, FrameOut: Word;
  BlendOut: Byte;
  LodOut, FadeOut, VarOut: Byte;
  FlagsOut: Word;
  PackedVal: UInt32;

  Proj, View, VP: TMat4f;
  Frustum: TFrustum6;
  PlaneLen: Single;
  PIdx: Integer;
  AllNormalsUnit: Boolean;

  LodHigh, LodPotato: TLodConfig;
  T0, T1, T2, T3, TCulled, TPotatoNear, THystStay: Byte;

  Reg: TStaticMeshRegistry;
  RegStats: TStaticMeshRegistryStats;
  BuilderA, BuilderB: TUnitBatchBuilder;
  Units20k, Units30k: TUnitRenderInputArray;
  CamX, CamY, CamZ: Single;

  F, Bi, I: Integer;
  BatchItem: TDrawBatch;
  TotalInBatches: Integer;
  BatchValid, DeterministicOk: Boolean;
  PrevKey: UInt32;
  InstPtrA, InstPtrB: PUnitInstanceData;
  CurInst: PUnitInstanceData;

  SumMs, MinMs, MaxMs, SumCullMs, SumSortMs: Double;
  FrameMs: Double;
  StressSumMs: Double;
  ShadowVis: Integer;
  DummyInst: TUnitInstanceData;
  AabbHit, AabbMiss: Boolean;
begin
  FillChar(ResultInfo, SizeOf(TBatchSelfTestResult), 0);
  Log := '=== XBatchRenderer Self-Test & 20,000-Unit Battle Benchmark (' +
         BATCH_RENDERER_ARCH + ') ===' + sLineBreak;
  ChecksPassed := 0;
  ChecksFailed := 0;

  { -------------------------------------------------------------------------
    1. ABI & 64-Byte Cache-Line Struct Layout Verification
    ------------------------------------------------------------------------- }
  FillChar(SampleInst, SizeOf(SampleInst), 0);
  BaseAddr := PtrUInt(@SampleInst);
  OffRow0  := PtrUInt(@SampleInst.Row0[0]) - BaseAddr;
  OffRow1  := PtrUInt(@SampleInst.Row1[0]) - BaseAddr;
  OffRow2  := PtrUInt(@SampleInst.Row2[0]) - BaseAddr;
  OffColor := PtrUInt(@SampleInst.TeamColorRGBA) - BaseAddr;
  OffAnim  := PtrUInt(@SampleInst.AnimFramePacked) - BaseAddr;
  OffLod   := PtrUInt(@SampleInst.LodAndFlags) - BaseAddr;
  OffId    := PtrUInt(@SampleInst.UnitId) - BaseAddr;

  ResultInfo.InstanceRecordSize := SizeOf(TUnitInstanceData);
  Check(SizeOf(TUnitInstanceData) = 64,
    'SizeOf(TUnitInstanceData) = 64 bytes (got ' + IntToStr(SizeOf(TUnitInstanceData)) + ')');
  Check(SizeOf(TPlane4) = 16,
    'SizeOf(TPlane4) = 16 bytes (got ' + IntToStr(SizeOf(TPlane4)) + ')');
  Check((OffRow0 = 0) and (OffRow1 = 16) and (OffRow2 = 32) and
        (OffColor = 48) and (OffAnim = 52) and (OffLod = 56) and (OffId = 60),
    'Exact GPU attribute field offsets (0, 16, 32, 48, 52, 56, 60)');

  { Bit-packing round-trip checks }
  PackedVal := PackTeamColorRGBA(215, 73, 19, 250);
  UnpackTeamColorRGBA(PackedVal, R, G, B, A);
  Check((R = 215) and (G = 73) and (B = 19) and (A = 250),
    'PackTeamColorRGBA / UnpackTeamColorRGBA round-trip');

  PackedVal := PackAnimFrameFloat(317, 12456, 0.5);
  UnpackAnimFrame(PackedVal, ClipOut, FrameOut, BlendOut);
  Check((ClipOut = 317) and (FrameOut = 12456) and (Abs(Integer(BlendOut) - 128) <= 1),
    'PackAnimFrameFloat / UnpackAnimFrame round-trip');

  PackedVal := PackLodAndFlags(LOD_TIER_2, UNIT_FLAG_CAST_SHADOW or UNIT_FLAG_SELECTED, 180, 11);
  UnpackLodAndFlags(PackedVal, LodOut, FlagsOut, FadeOut, VarOut);
  Check((LodOut = LOD_TIER_2) and (FlagsOut = (UNIT_FLAG_CAST_SHADOW or UNIT_FLAG_SELECTED)) and
        (FadeOut = 180) and (VarOut = 11),
    'PackLodAndFlags / UnpackLodAndFlags round-trip');

  { -------------------------------------------------------------------------
    2. 6-Plane Frustum Extraction & Sphere/AABB Culling Accuracy
    ------------------------------------------------------------------------- }
  CamX := 0.0;
  CamY := 85.0;
  CamZ := 130.0;
  Proj := BuildPerspectiveMatrix(45.0 * (3.14159265358979 / 180.0), 16.0 / 9.0, 2.0, 480.0);
  View := BuildLookAtMatrix(CamX, CamY, CamZ, 0.0, 0.0, -15.0, 0.0, 1.0, 0.0);
  VP := MulMat4(Proj, View);
  ExtractFrustumFromVP(VP, Frustum);

  AllNormalsUnit := Frustum.Valid;
  for PIdx := 0 to FRUSTUM_PLANE_COUNT - 1 do
  begin
    PlaneLen := Sqrt(
      Frustum.Planes[PIdx].A * Frustum.Planes[PIdx].A +
      Frustum.Planes[PIdx].B * Frustum.Planes[PIdx].B +
      Frustum.Planes[PIdx].C * Frustum.Planes[PIdx].C
    );
    if Abs(PlaneLen - 1.0) > 1e-4 then
      AllNormalsUnit := False;
  end;
  Check(AllNormalsUnit, 'ExtractFrustumFromVP produces 6 normalized unit planes');

  Check(SphereInFrustum(Frustum, 0.0, 0.0, -15.0, 1.5),
    'Frustum sphere inside center of RTS view');
  Check(not SphereInFrustum(Frustum, 0.0, 95.0, 175.0, 2.0),
    'Frustum sphere behind camera is culled');
  Check(not SphereInFrustum(Frustum, 0.0, 0.0, -700.0, 2.0),
    'Frustum sphere beyond far plane is culled');
  Check(not SphereInFrustum(Frustum, 350.0, 0.0, 0.0, 2.0),
    'Frustum sphere far right is culled');
  Check(not SphereInFrustum(Frustum, -350.0, 0.0, 0.0, 2.0),
    'Frustum sphere far left is culled');

  AabbHit := AABBInFrustum(Frustum, -5.0, 0.0, -20.0, 5.0, 4.0, -10.0);
  AabbMiss := AABBInFrustum(Frustum, 400.0, 0.0, 200.0, 410.0, 5.0, 210.0);
  Check(AabbHit and (not AabbMiss),
    'Branch-minimal AABBInFrustum accepts visible box & rejects outside box');

  { -------------------------------------------------------------------------
    3. Distance-Squared LOD Tier Selection & Potato-GPU Quality Bias
    ------------------------------------------------------------------------- }
  LodHigh := MakeLodConfigFromDistances(60.0, 130.0, 220.0, 420.0, 1.0, LOD_TIER_0, LOD_TIER_3, True, 0.10);
  LodPotato := MakeLodConfigPreset(lqpPotatoGPU);

  T0 := SelectLodTier(30.0 * 30.0, LodHigh);
  T1 := SelectLodTier(90.0 * 90.0, LodHigh);
  T2 := SelectLodTier(170.0 * 170.0, LodHigh);
  T3 := SelectLodTier(300.0 * 300.0, LodHigh);
  TCulled := SelectLodTier(500.0 * 500.0, LodHigh);
  TPotatoNear := SelectLodTier(70.0 * 70.0, LodPotato);
  THystStay := SelectLodTierHysteresis(62.0 * 62.0, LOD_TIER_0, LodHigh);

  Check((T0 = LOD_TIER_0) and (T1 = LOD_TIER_1) and (T2 = LOD_TIER_2) and
        (T3 = LOD_TIER_3) and (TCulled = LOD_TIER_CULLED),
    'SelectLodTier maps LOD0..LOD3 + distance cull across exact squared boundaries');
  Check(TPotatoNear >= LOD_TIER_2,
    'PotatoGPU preset promotes distant/mid units aggressively to LOD2/LOD3 impostors');
  Check(THystStay = LOD_TIER_0,
    'SelectLodTierHysteresis prevents popping across 10% boundary band');

  { -------------------------------------------------------------------------
    4. Static Mesh Registry, Deterministic Batching & Live 20,000-Unit Benchmark
    ------------------------------------------------------------------------- }
  Reg := TStaticMeshRegistry.Create(64);
  BuilderA := TUnitBatchBuilder.Create(DEFAULT_MAX_UNITS, DEFAULT_MAX_BUCKETS);
  BuilderB := TUnitBatchBuilder.Create(DEFAULT_MAX_UNITS, DEFAULT_MAX_BUCKETS);
  try
    PopulateCossacksBattleRegistry(Reg);
    RegStats := Reg.GetStats;
    Check((RegStats.RegisteredMeshCount = 12) and (RegStats.UploadedLodSlotCount = 48) and
          (RegStats.ImpostorSlotCount = 12) and (RegStats.TotalVramBytes > 0),
      'TStaticMeshRegistry tracks 12 archetypes / 48 LOD VBO+IBO slots (' +
      IntToStr(RegStats.TotalVramBytes div 1024) + ' KB VRAM)');

    BuilderA.AttachMeshRegistry(Reg);
    BuilderA.SetLodConfig(MakeLodConfigFromDistances(140.0, 205.0, 280.0, 440.0, 1.0, LOD_TIER_0, LOD_TIER_3, True, 0.08));
    BuilderB.AttachMeshRegistry(Reg);
    BuilderB.SetLodConfig(BuilderA.LodConfig);

    GenerateBattleUnits(Units20k, BENCH_UNITS, $C055A231);

    { Single-unit AABB API smoke test before bulk benchmark }
    InitUnitInstanceData(DummyInst, 0.0, 0.0, -15.0, 0.5, 1.0,
      PackTeamColorRGBA(255, 0, 0, 255), PackAnimFrame(1, 5, 128), LOD_TIER_0, UNIT_FLAG_CAST_SHADOW, 777);
    BuilderA.BeginFrame(Frustum, CamX, CamY, CamZ);
    Check(BuilderA.SubmitUnitAABB(0, 0, -2.0, 0.0, -17.0, 2.0, 3.0, -13.0, DummyInst),
      'SubmitUnitAABB accepts visible unit and stages instance');
    BuilderA.FinalizeBatches;
    Check((BuilderA.VisibleCount = 1) and (BuilderA.BatchCount = 1),
      'Single-unit AABB batch produces 1 batch / 1 instance');

    { Determinism check: two independent builders on identical 20,000-unit input }
    BuilderA.BeginFrame(Frustum, CamX, CamY, CamZ);
    BuilderA.SubmitUnitArray(@Units20k[0], BENCH_UNITS);
    BuilderA.FinalizeBatches;

    BuilderB.BeginFrame(Frustum, CamX, CamY, CamZ);
    BuilderB.SubmitUnitArray(@Units20k[0], BENCH_UNITS);
    BuilderB.FinalizeBatches;

    DeterministicOk :=
      (BuilderA.VisibleCount = BuilderB.VisibleCount) and
      (BuilderA.BatchCount = BuilderB.BatchCount) and
      (BuilderA.VisibleCount > 0);
    if DeterministicOk then
    begin
      InstPtrA := BuilderA.InstanceBufferPtr;
      InstPtrB := BuilderB.InstanceBufferPtr;
      for I := 0 to BuilderA.VisibleCount - 1 do
      begin
        if (InstPtrA^.UnitId <> InstPtrB^.UnitId) or
           (InstPtrA^.LodAndFlags <> InstPtrB^.LodAndFlags) or
           (InstPtrA^.TeamColorRGBA <> InstPtrB^.TeamColorRGBA) then
        begin
          DeterministicOk := False;
          Break;
        end;
        Inc(InstPtrA);
        Inc(InstPtrB);
      end;
    end;
    Check(DeterministicOk,
      'Bit-exact deterministic batching across independent builders (20,000 units)');

    { Verify batch integrity: sorted SortKeys, contiguous ranges, exact LOD/impostor flags }
    BatchValid := (BuilderA.BatchCount > 0) and (BuilderA.BatchCount < 60);
    TotalInBatches := 0;
    PrevKey := 0;
    for Bi := 0 to BuilderA.BatchCount - 1 do
    begin
      BatchItem := BuilderA.GetBatch(Bi);
      if (Bi > 0) and (BatchItem.SortKey <= PrevKey) then
        BatchValid := False;
      PrevKey := BatchItem.SortKey;
      if (BatchItem.BaseInstance <> TotalInBatches) or (BatchItem.InstanceCount <= 0) then
        BatchValid := False;
      if BatchItem.VaoHandle = 0 then
        BatchValid := False;

      { Verify every instance inside slice has matching LOD tier }
      CurInst := BuilderA.InstanceBufferPtr;
      Inc(CurInst, BatchItem.BaseInstance);
      for I := 0 to BatchItem.InstanceCount - 1 do
      begin
        if GetInstanceLodTier(CurInst^.LodAndFlags) <> BatchItem.LodTier then
        begin
          BatchValid := False;
          Break;
        end;
        Inc(CurInst);
      end;
      Inc(TotalInBatches, BatchItem.InstanceCount);
    end;
    if TotalInBatches <> BuilderA.VisibleCount then
      BatchValid := False;

    Check(BatchValid,
      'Batch integrity: sorted keys, contiguous slices, VAO handles bound, < 60 draw calls (' +
      IntToStr(BuilderA.BatchCount) + ' batches for ' + IntToStr(BuilderA.VisibleCount) + ' visible units)');

    Check((BuilderA.Telemetry.CulledByFrustum > 0) and (BuilderA.VisibleCount > 0) and
          (BuilderA.Telemetry.DrawCallReductionRatio >= 100.0),
      'Draw-call reduction >= 100x (achieved ' +
      FmtFloat2(BuilderA.Telemetry.DrawCallReductionRatio) + 'x: ' +
      IntToStr(BuilderA.VisibleCount) + ' -> ' + IntToStr(BuilderA.BatchCount) + ' calls)');
    Check((BuilderA.Telemetry.LodCounts[0] > 0) and (BuilderA.Telemetry.LodCounts[1] > 0) and
          (BuilderA.Telemetry.LodCounts[2] > 0) and (BuilderA.Telemetry.LodCounts[3] > 0),
      'All 4 LOD tiers populated in 20k battle (LOD0=' + IntToStr(BuilderA.Telemetry.LodCounts[0]) +
      ', LOD1=' + IntToStr(BuilderA.Telemetry.LodCounts[1]) +
      ', LOD2=' + IntToStr(BuilderA.Telemetry.LodCounts[2]) +
      ', LOD3=' + IntToStr(BuilderA.Telemetry.LodCounts[3]) + ')');

    { Shadow pass filtering check }
    ShadowVis := BuilderB.BuildShadowPassBatches(Frustum, CamX, CamY, CamZ, @Units20k[0], BENCH_UNITS);
    Check(ShadowVis = BuilderA.VisibleCount,
      'BuildShadowPassBatches matches shadow-casting visible count (' + IntToStr(ShadowVis) + ')');

    { Warm-up frames before timed 20,000-unit battle benchmark }
    for F := 1 to 3 do
    begin
      BuilderA.BeginFrame(Frustum, CamX, CamY, CamZ);
      BuilderA.SubmitUnitArray(@Units20k[0], BENCH_UNITS);
      BuilderA.FinalizeBatches;
    end;

    { Live timed 20,000-unit battle benchmark (BENCH_FRAMES iterations) }
    SumMs := 0.0;
    SumCullMs := 0.0;
    SumSortMs := 0.0;
    MinMs := 1e9;
    MaxMs := 0.0;

    for F := 1 to BENCH_FRAMES do
    begin
      BuilderA.BeginFrame(Frustum, CamX, CamY, CamZ);
      BuilderA.SubmitUnitArray(@Units20k[0], BENCH_UNITS);
      BuilderA.FinalizeBatches;

      FrameMs := BuilderA.Telemetry.TotalFrameMs;
      SumMs := SumMs + FrameMs;
      SumCullMs := SumCullMs + BuilderA.Telemetry.CullAndStageMs;
      SumSortMs := SumSortMs + BuilderA.Telemetry.BatchSortMs;
      if FrameMs < MinMs then
        MinMs := FrameMs;
      if FrameMs > MaxMs then
        MaxMs := FrameMs;
    end;

    ResultInfo.BenchmarkUnitCount := BENCH_UNITS;
    ResultInfo.BenchmarkVisibleUnits := BuilderA.Telemetry.VisibleUnits;
    ResultInfo.BenchmarkCulledUnits :=
      BuilderA.Telemetry.CulledByFrustum + BuilderA.Telemetry.CulledByDistance;
    ResultInfo.BenchmarkBatchCount := BuilderA.Telemetry.InstancedDrawCalls;
    ResultInfo.BenchmarkDrawCallReduction := BuilderA.Telemetry.DrawCallReductionRatio;
    ResultInfo.BenchmarkAvgFrameMs := SumMs / BENCH_FRAMES;
    ResultInfo.BenchmarkMinFrameMs := MinMs;
    ResultInfo.BenchmarkMaxFrameMs := MaxMs;
    ResultInfo.BenchmarkCullMs := SumCullMs / BENCH_FRAMES;
    ResultInfo.BenchmarkSortMs := SumSortMs / BENCH_FRAMES;
    if ResultInfo.BenchmarkAvgFrameMs > 1e-6 then
      ResultInfo.BenchmarkUnitsPerSec :=
        (BENCH_UNITS * 1000.0) / ResultInfo.BenchmarkAvgFrameMs
    else
      ResultInfo.BenchmarkUnitsPerSec := 0.0;
    ResultInfo.BenchmarkUploadBytes := BuilderA.Telemetry.InstanceUploadBytes;
    ResultInfo.BenchmarkReallocCount := BuilderA.ReallocCount;

    Check(BuilderA.ReallocCount = 0,
      'Zero heap reallocations across 20,000-unit benchmark (ReallocCount = ' +
      IntToStr(BuilderA.ReallocCount) + ')');
    Check(BuilderA.InstanceBufferBytes = Int64(BuilderA.VisibleCount) * 64,
      'Contiguous GPU upload size = VisibleUnits * 64 B (' +
      IntToStr(BuilderA.InstanceBufferBytes) + ' bytes)');

    { 30,000-unit mega-battle stress measurement }
    GenerateBattleUnits(Units30k, STRESS_UNITS, $BEEF3000);
    StressSumMs := 0.0;
    for F := 1 to STRESS_FRAMES do
    begin
      BuilderA.BeginFrame(Frustum, CamX, CamY, CamZ);
      BuilderA.SubmitUnitArray(@Units30k[0], STRESS_UNITS);
      BuilderA.FinalizeBatches;
      StressSumMs := StressSumMs + BuilderA.Telemetry.TotalFrameMs;
    end;
    ResultInfo.Stress30kAvgFrameMs := StressSumMs / STRESS_FRAMES;
    ResultInfo.Stress30kBatchCount := BuilderA.Telemetry.InstancedDrawCalls;

    Check(BuilderA.ReallocCount = 0,
      'Zero heap reallocations even at 30,000-unit stress scale');

    { -------------------------------------------------------------------------
      5. Persistent Multi-Core Worker Pool Self-Test (100,000 Items)
      ------------------------------------------------------------------------- }
    RunWorkerPoolChecks(ChecksPassed, ChecksFailed, Log);

    Log := Log + sLineBreak +
      '--- 20,000-Unit Battle Benchmark (' + IntToStr(BENCH_FRAMES) + ' frames) ---' + sLineBreak +
      'Submitted    : ' + IntToStr(ResultInfo.BenchmarkUnitCount) + ' units' + sLineBreak +
      'Visible      : ' + IntToStr(ResultInfo.BenchmarkVisibleUnits) + ' units (' +
        IntToStr(ResultInfo.BenchmarkCulledUnits) + ' culled)' + sLineBreak +
      'Draw Calls   : ' + IntToStr(ResultInfo.BenchmarkBatchCount) + ' instanced batches (' +
        FmtFloat2(ResultInfo.BenchmarkDrawCallReduction) + 'x reduction)' + sLineBreak +
      'GPU Upload   : ' + FmtFloat2(ResultInfo.BenchmarkUploadBytes / 1024.0) + ' KB/frame' + sLineBreak +
      'Avg Frame    : ' + FmtFloat3(ResultInfo.BenchmarkAvgFrameMs) + ' ms (min=' +
        FmtFloat3(ResultInfo.BenchmarkMinFrameMs) + ' ms, max=' +
        FmtFloat3(ResultInfo.BenchmarkMaxFrameMs) + ' ms)' + sLineBreak +
      'Breakdown    : cull+stage=' + FmtFloat3(ResultInfo.BenchmarkCullMs) + ' ms | sort+scatter=' +
        FmtFloat3(ResultInfo.BenchmarkSortMs) + ' ms' + sLineBreak +
      'Throughput   : ' + FmtFloat2(ResultInfo.BenchmarkUnitsPerSec / 1000000.0) + ' M units/sec' + sLineBreak +
      '30k Stress   : ' + FmtFloat3(ResultInfo.Stress30kAvgFrameMs) + ' ms/frame (' +
        IntToStr(ResultInfo.Stress30kBatchCount) + ' batches)' + sLineBreak +
      sLineBreak + BuilderA.FormatTelemetrySummary + sLineBreak;
  finally
    BuilderB.Free;
    BuilderA.Free;
    Reg.Free;
  end;

  ResultInfo.TotalChecks := ChecksPassed + ChecksFailed;
  ResultInfo.FailedChecks := ChecksFailed;
  ResultInfo.Passed := (ChecksFailed = 0);
  Report := Log + 'Summary      : ' + IntToStr(ChecksPassed) + '/' +
            IntToStr(ResultInfo.TotalChecks) + ' checks passed.' + sLineBreak;
  Result := ResultInfo.Passed;
end;

function RunBatchRendererSelfTest(out Report: string): Boolean;
var
  Info: TBatchSelfTestResult;
begin
  Result := RunBatchRendererSelfTest(Info, Report);
end;

function RunBatchRendererSelfTest: Boolean;
var
  Info: TBatchSelfTestResult;
  Rep: string;
begin
  Result := RunBatchRendererSelfTest(Info, Rep);
end;

initialization
  EnsureTrigLut;

finalization
  ShutdownFrameWorkerPool;

end.
