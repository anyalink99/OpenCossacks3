unit XFastFowTerrain;

{******************************************************************************
 * XFastFowTerrain - GPU-Ready Flat Fog-of-War & Frame-Budgeted Terrain Cache
 *
 * Cross-compiler production module for Cossacks 3 (Act 2 Engine Modernization):
 *   - Eliminates OpenGL Modernization Bottleneck #4 (synchronous Terrain
 *     Display List rebuild hitches & per-quad glBegin in XHeightField.pas)
 *   - Eliminates OpenGL Modernization Bottleneck #5a (per-frame heap-allocated
 *     TLOSInfo/TFOWLerpInfo objects & 590k-vertex CPU FoW mesh rebuild in
 *     XFOWRender.pas)
 *   - Compiles with 0 errors & 0 warnings under BOTH:
 *       * Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
 *       * Borland Delphi 7.1 (DCC32.EXE, i386-win32)
 *   - Zero per-frame heap allocations on both FoW update and Terrain rebuild
 *     hot paths
 *
 * Subsystems:
 *   1. TFastFowGrid:
 *        - Contiguous flat GL_R8 visibility byte grid (0=shroud, 128=explored,
 *          255=visible) with 8.8 fixed-point temporal smooth fading
 *        - Precomputed exact-Euclidean circle-span scanline RevealCircle
 *        - Tight bounding dirty rectangle (TDirtyRect) for minimal-bandwidth
 *          glTexSubImage2D (GL_RED / GL_LUMINANCE) uploads
 *        - Pre-allocated sub-rect staging buffer + dynamic opengl32.dll upload
 *          helper (zero hard OpenGL unit dependencies)
 *   2. TTerrainChunkCache:
 *        - Partitions large maps (up to 512x512 tiles) into 16x16 VBO-ready
 *          terrain chunks (48-byte interleaved vertices + 16-bit indices)
 *        - Border-halo-aware dirty propagation (seamless cross-chunk normals)
 *        - Frustum-cullable AABBs (Gribb-Hartmann matrix extraction & fast
 *          p-vertex culling)
 *        - Frame-budgeted priority rebuild queue (MaxChunksPerFrame + optional
 *          ms budget) so crater/building edits never hitch a frame
 *   3. RunFastFowTerrainSelfTest:
 *        - Comprehensive unit verification + live 256x256 / 500-moving-unit
 *          FoW benchmark (< 0.5 ms/frame target) and 512x512 terrain chunk
 *          budgeted rebuild benchmark
 ******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, Math;

const
  FAST_FOW_TERRAIN_VERSION = '1.0.0';

  {$IFDEF CPUX86_64}
  FAST_FOW_TERRAIN_ARCH = 'x86_64';
  {$ELSE}
  FAST_FOW_TERRAIN_ARCH = 'i386';
  {$ENDIF}

  { Fog-of-War canonical visibility states (GL_R8 texel values) }
  FOW_STATE_SHROUD   = 0;
  FOW_STATE_EXPLORED = 128;
  FOW_STATE_VISIBLE  = 255;

  { Precomputed circle-span table ceiling (radii > 64 fall back to exact math) }
  FOW_MAX_CACHED_RADIUS = 64;

  { Default temporal fade rates in GL_R8 byte-units per second }
  FOW_DEFAULT_FADE_IN_SPEED  = 512.0;  { ~0.25s explored->visible, ~0.50s shroud->visible }
  FOW_DEFAULT_FADE_OUT_SPEED = 256.0;  { ~0.50s visible->explored }

  { Terrain chunk cache limits and defaults }
  TERRAIN_DEFAULT_CHUNK_SIZE           = 16;
  TERRAIN_MIN_CHUNK_SIZE               = 4;
  TERRAIN_MAX_CHUNK_SIZE               = 64;
  TERRAIN_MAX_MAP_SIZE                 = 512;
  TERRAIN_DEFAULT_MAX_CHUNKS_PER_FRAME = 4;

  { OpenGL tokens used by the dynamic opengl32.dll upload helper (prefixed to avoid clashes) }
  FFT_GL_TEXTURE_2D        = $0DE1;
  FFT_GL_R8                = $8229;
  FFT_GL_RED               = $1903;
  FFT_GL_LUMINANCE8        = $8040;
  FFT_GL_LUMINANCE         = $1909;
  FFT_GL_UNSIGNED_BYTE     = $1401;
  FFT_GL_UNPACK_ALIGNMENT  = $0CF5;
  FFT_GL_UNPACK_ROW_LENGTH = $0CF2;
  FFT_GL_TEXTURE_MAG_FILTER = $2800;
  FFT_GL_TEXTURE_MIN_FILTER = $2801;
  FFT_GL_TEXTURE_WRAP_S    = $2802;
  FFT_GL_TEXTURE_WRAP_T    = $2803;
  FFT_GL_LINEAR            = $2601;
  FFT_GL_CLAMP_TO_EDGE     = $812F;

type
{$IFNDEF FPC}
  PtrInt  = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

  TIntegerArray = array of Integer;

  { Tight inclusive bounding rectangle of modified grid tiles }
  TDirtyRect = record
    MinX: Integer;
    MinY: Integer;
    MaxX: Integer;
    MaxY: Integer;
    Valid: Boolean;
  end;

  { Batch unit vision stamp input }
  TFowUnitStamp = record
    TileX: Integer;
    TileY: Integer;
    Radius: Integer;
  end;
  PFowUnitStamp = ^TFowUnitStamp;
  TFowUnitStampArray = array of TFowUnitStamp;

  { Optional custom upload callback (allows custom GL / PBO / test capture) }
  TFowUploadCallback = procedure(
    TextureId: Cardinal;
    XOffset, YOffset, SubWidth, SubHeight: Integer;
    Pixels: PByte;
    RowLength: Integer;
    UseRedFormat: Boolean;
    UserData: Pointer
  );

  { Per-frame & cumulative Fog-of-War telemetry }
  TFowStats = record
    Width: Integer;
    Height: Integer;
    TotalTiles: Integer;
    DirtyRect: TDirtyRect;
    DirtyWidth: Integer;
    DirtyHeight: Integer;
    DirtyAreaTiles: Integer;
    DirtyPercent: Single;
    ActiveFadingTiles: Integer;
    LastStepMs: Double;
    TotalUploads: Int64;
    TotalBytesUploaded: Int64;
    TotalBytesSaved: Int64;
  end;

  {============================================================================
    TFastFowGrid - Zero-Allocation Flat GL_R8 Fog-of-War Grid & Dirty Tracker
   ============================================================================}
  TFastFowGrid = class
  private
    FWidth: Integer;
    FHeight: Integer;
    FCellCount: Integer;
    FTargetGrid: array of Byte;       { Logical gameplay state: 0, 128, 255 }
    FTextureData: array of Byte;      { Contiguous GL_R8 GPU byte buffer }
    FFadeFrac: array of Byte;         { 0.8 fractional byte for temporal fade }
    FUploadScratch: array of Byte;    { Pre-allocated sub-rect staging buffer }
    FDirtyRect: TDirtyRect;           { Tight GPU upload dirty rect }
    FActiveVisionRect: TDirtyRect;    { Tight bounds of currently visible tiles }
    FFadePendingRect: TDirtyRect;     { Tight bounds of tiles still fading }
    FSmoothFadeEnabled: Boolean;
    FFadeInSpeed: Single;
    FFadeOutSpeed: Single;
    FWorldOriginX: Single;
    FWorldOriginZ: Single;
    FWorldWidth: Single;
    FWorldHeight: Single;
    FActiveFadingTiles: Integer;
    FLastStepMs: Double;
    FTotalUploads: Int64;
    FTotalBytesUploaded: Int64;
    FTotalBytesSaved: Int64;
    FNeedsFullUpload: Boolean;
    FQpcFreq: Int64;
    function GetTextureDataPtr: PByte;
    function GetTargetDataPtr: PByte;
    function GetHasDirtyRect: Boolean;
    function GetHasPendingFade: Boolean;
    procedure SetFadeInSpeed(Value: Single);
    procedure SetFadeOutSpeed(Value: Single);
  public
    constructor Create(AWidth, AHeight: Integer; ASmoothFade: Boolean = True);
    destructor Destroy; override;

    { Resizes and clears the grid to shroud (only allocation point) }
    procedure Resize(AWidth, AHeight: Integer);

    { Configures optional world-to-grid coordinate mapping }
    procedure SetWorldBounds(AOriginX, AOriginZ, AWorldWidth, AWorldHeight: Single);
    procedure WorldToTile(WorldX, WorldZ: Single; out TileX, TileY: Integer);

    { Bulk state resets }
    procedure ResetToShroud;
    procedure RevealAll(AsExploredOnly: Boolean = False);

    { Vision stamping (zero heap allocation) }
    procedure ClearActiveVisionToExplored;
    procedure RevealCircle(CenterX, CenterY, Radius: Integer);
    procedure RevealCircleWorld(WorldX, WorldZ, WorldRadius: Single);
    procedure RevealRect(MinX, MinY, MaxX, MaxY: Integer);
    procedure RevealUnitsBatch(const Units: array of TFowUnitStamp; Count: Integer = -1);
    procedure SetTileTarget(X, Y: Integer; State: Byte);

    { Temporal smooth fade between shroud / explored / visible }
    function StepSmoothFade(DeltaSec: Single): Integer;
    procedure SnapDisplayToTarget;

    { Dirty-rect management & GPU upload }
    procedure ClearDirtyRect;
    procedure MarkFullDirty;
    function PackDirtySubRect(out SubWidth, SubHeight: Integer): PByte;
    function InitializeGLTexture(TextureId: Cardinal; UseRedFormat: Boolean = True): Boolean;
    function UploadDirtyToGLTexture(
      TextureId: Cardinal;
      UseRedFormat: Boolean = True;
      UseRowLength: Boolean = True;
      CustomUploader: TFowUploadCallback = nil;
      UserData: Pointer = nil
    ): Boolean;

    { Queries }
    function GetTargetVisibility(X, Y: Integer): Byte;
    function GetDisplayVisibility(X, Y: Integer): Byte;
    function IsTileVisible(X, Y: Integer): Boolean;
    function IsTileExplored(X, Y: Integer): Boolean;
    function SampleDisplayBilinear(NormU, NormV: Single): Single;
    function GetStats: TFowStats;

    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property CellCount: Integer read FCellCount;
    property TextureData: PByte read GetTextureDataPtr;
    property TargetData: PByte read GetTargetDataPtr;
    property DirtyRect: TDirtyRect read FDirtyRect;
    property HasDirtyRect: Boolean read GetHasDirtyRect;
    property HasPendingFade: Boolean read GetHasPendingFade;
    property SmoothFadeEnabled: Boolean read FSmoothFadeEnabled write FSmoothFadeEnabled;
    property FadeInSpeed: Single read FFadeInSpeed write SetFadeInSpeed;
    property FadeOutSpeed: Single read FFadeOutSpeed write SetFadeOutSpeed;
    property ActiveFadingTiles: Integer read FActiveFadingTiles;
    property LastStepMs: Double read FLastStepMs;
    property NeedsFullUpload: Boolean read FNeedsFullUpload;
  end;

  {============================================================================
    TTerrainChunkCache - 16x16 VBO-Ready Terrain Chunks & Frame-Budgeted Queue
   ============================================================================}

  { 48-byte 16-byte-aligned interleaved terrain VBO vertex }
  TTerrainVertex = packed record
    PosX, PosY, PosZ: Single;       { 12 B: world position (Y = elevation) }
    NormX, NormY, NormZ: Single;    { 12 B: unit surface normal }
    U, V: Single;                   {  8 B: global [0..1] map & FoW UV }
    TileU, TileV: Single;           {  8 B: tiled terrain detail UV }
    MaterialSplat: Cardinal;        {  4 B: packed primary/secondary material & blend }
    ColorRGBA: Cardinal;            {  4 B: packed vertex tint / AO (RGBA8) }
  end;
  PTerrainVertex = ^TTerrainVertex;
  TTerrainVertexArray = array of TTerrainVertex;
  TTerrainIndexArray = array of Word;

  { Axis-aligned bounding box for frustum culling }
  TTerrainAABB = record
    MinX, MinY, MinZ: Single;
    MaxX, MaxY, MaxZ: Single;
  end;

  { Normalized plane Ax + By + Cz + D = 0 (inside >= 0) }
  TTerrainPlane = record
    A, B, C, D: Single;
  end;

  { 6-plane camera / shadow frustum }
  TTerrainFrustum = record
    Planes: array[0..5] of TTerrainPlane;
  end;

  { Column-major 4x4 OpenGL matrix (M[Col*4 + Row]) }
  TTerrainMatrix4f = array[0..15] of Single;

  TTerrainDirtyPriority = (
    tdpLow,
    tdpNormal,
    tdpHigh,
    tdpImmediate
  );

  TTerrainChunk = record
    ChunkIndex: Integer;
    ChunkX: Integer;
    ChunkZ: Integer;
    StartTileX: Integer;
    StartTileZ: Integer;
    TileCountX: Integer;
    TileCountZ: Integer;
    Bounds: TTerrainAABB;
    Dirty: Boolean;
    Queued: Boolean;
    Priority: TTerrainDirtyPriority;
    MeshBuilt: Boolean;
    GpuNeedsUpload: Boolean;
    Revision: Cardinal;
    VboHandle: Cardinal;
    VertexCount: Integer;
    IndexCount: Integer;
    TriangleCount: Integer;
    LastRebuildMs: Double;
    Vertices: TTerrainVertexArray;
    Indices: TTerrainIndexArray;
  end;
  PTerrainChunk = ^TTerrainChunk;

  { Optional GPU VBO upload callback invoked by FlushGpuUploads }
  TTerrainChunkUploadCallback = procedure(
    ChunkIndex: Integer;
    const Chunk: TTerrainChunk;
    UserData: Pointer
  );

  { Optional heightfield sample function for bulk import }
  TTerrainHeightFunc = function(VX, VZ: Integer; UserData: Pointer): Single;

  TTerrainCacheStats = record
    MapWidth: Integer;
    MapHeight: Integer;
    ChunkSize: Integer;
    ChunksX: Integer;
    ChunksZ: Integer;
    TotalChunks: Integer;
    DirtyChunkCount: Integer;
    PendingQueueCount: Integer;
    BuiltChunkCount: Integer;
    PendingGpuUploads: Integer;
    TotalRebuilds: Int64;
    LastFrameRebuilds: Integer;
    LastVisibleChunks: Integer;
    LastFrameRebuildMs: Double;
    PeakChunkRebuildMs: Double;
    TotalVerticesAllocated: Int64;
    TotalIndicesAllocated: Int64;
    MemoryBytesAllocated: Int64;
  end;

  TTerrainChunkCache = class
  private
    FMapWidth: Integer;
    FMapHeight: Integer;
    FChunkSize: Integer;
    FChunksX: Integer;
    FChunksZ: Integer;
    FTotalChunks: Integer;
    FHeightStride: Integer;
    FHeightCount: Integer;
    FTileCount: Integer;
    FTileScaleX: Single;
    FTileScaleZ: Single;
    FOriginX: Single;
    FOriginZ: Single;
    FHeightGrid: array of Single;
    FMaterialGrid: array of Byte;
    FSplatGrid: array of Cardinal;
    FChunks: array of TTerrainChunk;
    FDirtyQueue: array of Integer;
    FDirtyQueueCount: Integer;
    FDirtyChunkCount: Integer;
    FBuiltChunkCount: Integer;
    FPendingGpuUploads: Integer;
    FTotalRebuilds: Int64;
    FLastFrameRebuilds: Integer;
    FLastVisibleChunks: Integer;
    FLastFrameRebuildMs: Double;
    FPeakChunkRebuildMs: Double;
    FTotalVerticesAllocated: Int64;
    FTotalIndicesAllocated: Int64;
    FMemoryBytesAllocated: Int64;
    FHasFocusPoint: Boolean;
    FFocusWorldX: Single;
    FFocusWorldZ: Single;
    FQpcFreq: Int64;
    procedure AllocateBuffers;
    procedure EnqueueChunkInternal(ChunkIdx: Integer; Priority: TTerrainDirtyPriority);
    procedure RebuildChunkInternal(ChunkIdx: Integer);
    function SelectNextQueueSlot: Integer;
    procedure RemoveQueueSlot(Slot: Integer);
    procedure MarkVertexRangeDirtyInternal(MinVX, MinVZ, MaxVX, MaxVZ: Integer; Priority: TTerrainDirtyPriority);
  public
    constructor Create(
      AMapWidth, AMapHeight: Integer;
      AChunkSize: Integer = TERRAIN_DEFAULT_CHUNK_SIZE;
      ATileScaleX: Single = 1.0;
      ATileScaleZ: Single = 1.0
    );
    destructor Destroy; override;

    procedure Resize(
      AMapWidth, AMapHeight: Integer;
      AChunkSize: Integer = TERRAIN_DEFAULT_CHUNK_SIZE;
      ATileScaleX: Single = 1.0;
      ATileScaleZ: Single = 1.0
    );
    procedure SetWorldOrigin(AOriginX, AOriginZ: Single);
    procedure SetCameraFocus(WorldX, WorldZ: Single);
    procedure ClearCameraFocus;

    { Height & material authoring / dynamic deformation (auto-dirties affected chunks) }
    function GetVertexHeight(VX, VZ: Integer): Single;
    procedure SetVertexHeight(VX, VZ: Integer; Height: Single; Priority: TTerrainDirtyPriority = tdpNormal);
    procedure FillHeightsFromFunc(HeightFn: TTerrainHeightFunc; UserData: Pointer = nil; MarkDirty: Boolean = True);
    procedure SetTileMaterial(TileX, TileZ: Integer; PrimaryMat: Byte; SecondaryMat: Byte = 0; BlendFactor: Byte = 0; Priority: TTerrainDirtyPriority = tdpNormal);
    function GetTileMaterial(TileX, TileZ: Integer): Byte;

    { Realistic RTS terrain edits (auto-dirty owning + border-halo chunks) }
    function ApplyCraterDeformation(CenterTileX, CenterTileZ, RadiusTiles, Depth: Single; Priority: TTerrainDirtyPriority = tdpHigh): Integer;
    function ApplyFlattenRect(MinTileX, MinTileZ, MaxTileX, MaxTileZ: Integer; TargetHeight: Single; Priority: TTerrainDirtyPriority = tdpHigh): Integer;

    { Explicit dirty marking }
    procedure MarkTileDirty(TileX, TileZ: Integer; Priority: TTerrainDirtyPriority = tdpNormal);
    procedure MarkTileRectDirty(MinTileX, MinTileZ, MaxTileX, MaxTileZ: Integer; Priority: TTerrainDirtyPriority = tdpNormal);
    procedure MarkChunkDirty(ChunkX, ChunkZ: Integer; Priority: TTerrainDirtyPriority = tdpNormal);
    procedure MarkAllDirty(Priority: TTerrainDirtyPriority = tdpNormal);

    { Frame-budgeted chunk mesh rebuild & GPU upload dispatch }
    function ProcessRebuildQueue(
      MaxChunksPerFrame: Integer = TERRAIN_DEFAULT_MAX_CHUNKS_PER_FRAME;
      MaxBudgetMs: Double = 0.0
    ): Integer;
    procedure RebuildChunkImmediate(ChunkIndex: Integer);
    function FlushAllDirtyChunks: Integer;
    function FlushGpuUploads(
      MaxUploadsPerFrame: Integer;
      Callback: TTerrainChunkUploadCallback;
      UserData: Pointer = nil
    ): Integer;

    { Frustum culling & chunk access }
    function GetChunkIndex(ChunkX, ChunkZ: Integer): Integer;
    function GetChunkPtr(ChunkIndex: Integer): PTerrainChunk;
    function CullVisibleChunks(const Frustum: TTerrainFrustum; out VisibleIndices: TIntegerArray): Integer; overload;
    function CullVisibleChunks(const Frustum: TTerrainFrustum; OutBuffer: PInteger; MaxOut: Integer): Integer; overload;
    function GetStats: TTerrainCacheStats;

    property MapWidth: Integer read FMapWidth;
    property MapHeight: Integer read FMapHeight;
    property ChunkSize: Integer read FChunkSize;
    property ChunksX: Integer read FChunksX;
    property ChunksZ: Integer read FChunksZ;
    property TotalChunks: Integer read FTotalChunks;
    property TileScaleX: Single read FTileScaleX;
    property TileScaleZ: Single read FTileScaleZ;
    property DirtyChunkCount: Integer read FDirtyChunkCount;
    property PendingQueueCount: Integer read FDirtyQueueCount;
    property BuiltChunkCount: Integer read FBuiltChunkCount;
    property PendingGpuUploads: Integer read FPendingGpuUploads;
    property TotalRebuilds: Int64 read FTotalRebuilds;
    property LastFrameRebuilds: Integer read FLastFrameRebuilds;
    property LastFrameRebuildMs: Double read FLastFrameRebuildMs;
  end;

  {============================================================================
    Self-Test & Live Benchmark Report
   ============================================================================}
  TFastFowTerrainSelfTestReport = record
    AllPassed: Boolean;
    TestsPassed: Integer;
    TestsTotal: Integer;
    BenchMapSize: Integer;
    BenchUnitCount: Integer;
    BenchFrames: Integer;
    BenchAvgFrameMs: Double;
    BenchMinFrameMs: Double;
    BenchMaxFrameMs: Double;
    BenchAvgDirtyPercent: Double;
    BenchPassedTargetMs: Boolean;
    TerrainChunksTotal: Integer;
    TerrainAvgChunkRebuildMs: Double;
    TerrainBudgetedFrameMs: Double;
    Summary: string;
  end;

{ Dirty rectangle helpers }
function DirtyRectEmpty: TDirtyRect;
procedure DirtyRectReset(var R: TDirtyRect);
procedure DirtyRectExpandPoint(var R: TDirtyRect; X, Y: Integer);
procedure DirtyRectExpandRect(var R: TDirtyRect; MinX, MinY, MaxX, MaxY: Integer);
procedure DirtyRectUnion(var Dst: TDirtyRect; const Src: TDirtyRect);
function DirtyRectWidth(const R: TDirtyRect): Integer;
function DirtyRectHeight(const R: TDirtyRect): Integer;
function DirtyRectArea(const R: TDirtyRect): Integer;

{ Frustum & AABB culling helpers }
function NormalizePlane(A, B, C, D: Single): TTerrainPlane;
function ExtractFrustumFromViewProj(const M: TTerrainMatrix4f): TTerrainFrustum;
function MakeOrthoBoxFrustum(MinX, MaxX, MinY, MaxY, MinZ, MaxZ: Single): TTerrainFrustum;
function AABBIntersectsFrustum(const Box: TTerrainAABB; const Frustum: TTerrainFrustum): Boolean;

{ Live benchmark & self-test suite }
function RunFastFowTerrainSelfTest(out Report: TFastFowTerrainSelfTestReport): Boolean; overload;
function RunFastFowTerrainSelfTest: Boolean; overload;

implementation

type
  TGLBindTextureProc = procedure(Target: Cardinal; Texture: Cardinal); stdcall;
  TGLPixelStoreiProc = procedure(PName: Cardinal; Param: Integer); stdcall;
  TGLTexParameteriProc = procedure(Target: Cardinal; PName: Cardinal; Param: Integer); stdcall;
  TGLTexImage2DProc = procedure(
    Target: Cardinal;
    Level: Integer;
    InternalFormat: Integer;
    Width: Integer;
    Height: Integer;
    Border: Integer;
    Format: Cardinal;
    TexType: Cardinal;
    Pixels: Pointer
  ); stdcall;
  TGLTexSubImage2DProc = procedure(
    Target: Cardinal;
    Level: Integer;
    XOffset: Integer;
    YOffset: Integer;
    Width: Integer;
    Height: Integer;
    Format: Cardinal;
    TexType: Cardinal;
    Pixels: Pointer
  ); stdcall;

  PInt64Local = ^Int64;
  PCardinalLocal = ^Cardinal;

const
  CIRCLE_SPAN_TABLE_SIZE = ((FOW_MAX_CACHED_RADIUS + 1) * (FOW_MAX_CACHED_RADIUS + 2)) div 2;

var
  { Precomputed exact integer circle half-widths for radii 0..64 }
  GCircleSpansReady: Boolean = False;
  GCircleSpanOffsets: array[0..FOW_MAX_CACHED_RADIUS] of Integer;
  GCircleSpanDX: array[0..CIRCLE_SPAN_TABLE_SIZE - 1] of Byte;

  { Dynamically loaded opengl32.dll entry points (zero hard import) }
  GGLAttempted: Boolean = False;
  GGLLibHandle: HMODULE = 0;
  GglBindTexture: TGLBindTextureProc = nil;
  GglPixelStorei: TGLPixelStoreiProc = nil;
  GglTexParameteri: TGLTexParameteriProc = nil;
  GglTexImage2D: TGLTexImage2DProc = nil;
  GglTexSubImage2D: TGLTexSubImage2DProc = nil;

{------------------------------------------------------------------------------
  Internal Helpers
 ------------------------------------------------------------------------------}

function QueryQpcFrequency: Int64;
begin
  Result := 0;
  if (not QueryPerformanceFrequency(Result)) or (Result <= 0) then
    Result := 10000000;
end;

function QueryQpcNow: Int64;
begin
  Result := 0;
  QueryPerformanceCounter(Result);
end;

function QpcTicksToMs(DeltaTicks, Freq: Int64): Double;
var
  DT, F: Double;
begin
  if Freq <= 0 then
    Result := 0.0
  else
  begin
    DT := DeltaTicks;
    F := Freq;
    Result := (DT * 1000.0) / F;
  end;
end;

function ClampInt(Value, MinVal, MaxVal: Integer): Integer;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function FormatFloatDot(const Fmt: string; Value: Double): string;
begin
  Result := StringReplace(Format(Fmt, [Value]), ',', '.', [rfReplaceAll]);
end;

procedure EnsureCircleSpansInitialized;
var
  R, DY, DX, R2, Off: Integer;
begin
  if GCircleSpansReady then
    Exit;

  Off := 0;
  for R := 0 to FOW_MAX_CACHED_RADIUS do
  begin
    GCircleSpanOffsets[R] := Off;
    R2 := R * R;
    for DY := 0 to R do
    begin
      DX := Trunc(Sqrt(R2 - DY * DY + 0.0));
      while ((DX + 1) * (DX + 1) + DY * DY) <= R2 do
        Inc(DX);
      while (DX > 0) and ((DX * DX + DY * DY) > R2) do
        Dec(DX);
      GCircleSpanDX[Off + DY] := Byte(DX);
    end;
    Inc(Off, R + 1);
  end;
  GCircleSpansReady := True;
end;

function ComputeCircleHalfWidth(Radius, AbsDY: Integer): Integer;
var
  R2, DY2, DX: Integer;
begin
  if AbsDY > Radius then
  begin
    Result := -1;
    Exit;
  end;
  if Radius <= FOW_MAX_CACHED_RADIUS then
  begin
    Result := Integer(GCircleSpanDX[GCircleSpanOffsets[Radius] + AbsDY]);
    Exit;
  end;
  R2 := Radius * Radius;
  DY2 := AbsDY * AbsDY;
  DX := Trunc(Sqrt(R2 - DY2 + 0.0));
  while ((DX + 1) * (DX + 1) + DY2) <= R2 do
    Inc(DX);
  while (DX > 0) and ((DX * DX + DY2) > R2) do
    Dec(DX);
  Result := DX;
end;

function EnsureOpenGLLoaded: Boolean;
begin
  if not GGLAttempted then
  begin
    GGLAttempted := True;
    GGLLibHandle := GetModuleHandleA('opengl32.dll');
    if GGLLibHandle = 0 then
      GGLLibHandle := LoadLibraryA('opengl32.dll');
    if GGLLibHandle <> 0 then
    begin
      @GglBindTexture := GetProcAddress(GGLLibHandle, 'glBindTexture');
      @GglPixelStorei := GetProcAddress(GGLLibHandle, 'glPixelStorei');
      @GglTexParameteri := GetProcAddress(GGLLibHandle, 'glTexParameteri');
      @GglTexImage2D := GetProcAddress(GGLLibHandle, 'glTexImage2D');
      @GglTexSubImage2D := GetProcAddress(GGLLibHandle, 'glTexSubImage2D');
    end;
  end;
  Result := Assigned(GglBindTexture) and Assigned(GglPixelStorei) and
            Assigned(GglTexParameteri) and Assigned(GglTexImage2D) and
            Assigned(GglTexSubImage2D);
end;

function PackRGBA8(R, G, B, A: Byte): Cardinal;
begin
  Result := Cardinal(R) or
            (Cardinal(G) shl 8) or
            (Cardinal(B) shl 16) or
            (Cardinal(A) shl 24);
end;

{------------------------------------------------------------------------------
  Dirty Rectangle Helpers
 ------------------------------------------------------------------------------}

function DirtyRectEmpty: TDirtyRect;
begin
  Result.MinX := 0;
  Result.MinY := 0;
  Result.MaxX := -1;
  Result.MaxY := -1;
  Result.Valid := False;
end;

procedure DirtyRectReset(var R: TDirtyRect);
begin
  R.MinX := 0;
  R.MinY := 0;
  R.MaxX := -1;
  R.MaxY := -1;
  R.Valid := False;
end;

procedure DirtyRectExpandPoint(var R: TDirtyRect; X, Y: Integer);
begin
  if not R.Valid then
  begin
    R.MinX := X;
    R.MinY := Y;
    R.MaxX := X;
    R.MaxY := Y;
    R.Valid := True;
  end
  else
  begin
    if X < R.MinX then R.MinX := X;
    if Y < R.MinY then R.MinY := Y;
    if X > R.MaxX then R.MaxX := X;
    if Y > R.MaxY then R.MaxY := Y;
  end;
end;

procedure DirtyRectExpandRect(var R: TDirtyRect; MinX, MinY, MaxX, MaxY: Integer);
begin
  if (MinX > MaxX) or (MinY > MaxY) then
    Exit;
  if not R.Valid then
  begin
    R.MinX := MinX;
    R.MinY := MinY;
    R.MaxX := MaxX;
    R.MaxY := MaxY;
    R.Valid := True;
  end
  else
  begin
    if MinX < R.MinX then R.MinX := MinX;
    if MinY < R.MinY then R.MinY := MinY;
    if MaxX > R.MaxX then R.MaxX := MaxX;
    if MaxY > R.MaxY then R.MaxY := MaxY;
  end;
end;

procedure DirtyRectUnion(var Dst: TDirtyRect; const Src: TDirtyRect);
begin
  if not Src.Valid then
    Exit;
  DirtyRectExpandRect(Dst, Src.MinX, Src.MinY, Src.MaxX, Src.MaxY);
end;

function DirtyRectWidth(const R: TDirtyRect): Integer;
begin
  if R.Valid and (R.MaxX >= R.MinX) then
    Result := R.MaxX - R.MinX + 1
  else
    Result := 0;
end;

function DirtyRectHeight(const R: TDirtyRect): Integer;
begin
  if R.Valid and (R.MaxY >= R.MinY) then
    Result := R.MaxY - R.MinY + 1
  else
    Result := 0;
end;

function DirtyRectArea(const R: TDirtyRect): Integer;
begin
  Result := DirtyRectWidth(R) * DirtyRectHeight(R);
end;

{------------------------------------------------------------------------------
  Frustum & AABB Culling Helpers
 ------------------------------------------------------------------------------}

function NormalizePlane(A, B, C, D: Single): TTerrainPlane;
var
  Len, InvLen: Single;
begin
  Len := Sqrt(A * A + B * B + C * C);
  if Len > 1.0e-7 then
  begin
    InvLen := 1.0 / Len;
    Result.A := A * InvLen;
    Result.B := B * InvLen;
    Result.C := C * InvLen;
    Result.D := D * InvLen;
  end
  else
  begin
    Result.A := 0.0;
    Result.B := 1.0;
    Result.C := 0.0;
    Result.D := 0.0;
  end;
end;

function ExtractFrustumFromViewProj(const M: TTerrainMatrix4f): TTerrainFrustum;
begin
  { Gribb-Hartmann extraction from column-major OpenGL ViewProj matrix M[col*4 + row]:
    Row0 = (M[0], M[4], M[8],  M[12])
    Row1 = (M[1], M[5], M[9],  M[13])
    Row2 = (M[2], M[6], M[10], M[14])
    Row3 = (M[3], M[7], M[11], M[15]) }
  { 0: Left   = Row3 + Row0 }
  Result.Planes[0] := NormalizePlane(M[3] + M[0], M[7] + M[4], M[11] + M[8],  M[15] + M[12]);
  { 1: Right  = Row3 - Row0 }
  Result.Planes[1] := NormalizePlane(M[3] - M[0], M[7] - M[4], M[11] - M[8],  M[15] - M[12]);
  { 2: Bottom = Row3 + Row1 }
  Result.Planes[2] := NormalizePlane(M[3] + M[1], M[7] + M[5], M[11] + M[9],  M[15] + M[13]);
  { 3: Top    = Row3 - Row1 }
  Result.Planes[3] := NormalizePlane(M[3] - M[1], M[7] - M[5], M[11] - M[9],  M[15] - M[13]);
  { 4: Near   = Row3 + Row2 }
  Result.Planes[4] := NormalizePlane(M[3] + M[2], M[7] + M[6], M[11] + M[10], M[15] + M[14]);
  { 5: Far    = Row3 - Row2 }
  Result.Planes[5] := NormalizePlane(M[3] - M[2], M[7] - M[6], M[11] - M[10], M[15] - M[14]);
end;

function MakeOrthoBoxFrustum(MinX, MaxX, MinY, MaxY, MinZ, MaxZ: Single): TTerrainFrustum;
begin
  { Inside condition: A*x + B*y + C*z + D >= 0 }
  Result.Planes[0] := NormalizePlane( 1.0,  0.0,  0.0, -MinX); { x >= MinX }
  Result.Planes[1] := NormalizePlane(-1.0,  0.0,  0.0,  MaxX); { x <= MaxX }
  Result.Planes[2] := NormalizePlane( 0.0,  1.0,  0.0, -MinY); { y >= MinY }
  Result.Planes[3] := NormalizePlane( 0.0, -1.0,  0.0,  MaxY); { y <= MaxY }
  Result.Planes[4] := NormalizePlane( 0.0,  0.0,  1.0, -MinZ); { z >= MinZ }
  Result.Planes[5] := NormalizePlane( 0.0,  0.0, -1.0,  MaxZ); { z <= MaxZ }
end;

function AABBIntersectsFrustum(const Box: TTerrainAABB; const Frustum: TTerrainFrustum): Boolean;
var
  I: Integer;
  PX, PY, PZ: Single;
  Pl: TTerrainPlane;
begin
  { Fast positive-vertex (p-vertex) plane test: if the corner furthest in
    the plane-normal direction is behind the plane, the whole box is outside }
  for I := 0 to 5 do
  begin
    Pl := Frustum.Planes[I];
    if Pl.A >= 0.0 then PX := Box.MaxX else PX := Box.MinX;
    if Pl.B >= 0.0 then PY := Box.MaxY else PY := Box.MinY;
    if Pl.C >= 0.0 then PZ := Box.MaxZ else PZ := Box.MinZ;
    if (Pl.A * PX + Pl.B * PY + Pl.C * PZ + Pl.D) < 0.0 then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

{------------------------------------------------------------------------------
  TFastFowGrid Implementation
 ------------------------------------------------------------------------------}

constructor TFastFowGrid.Create(AWidth, AHeight: Integer; ASmoothFade: Boolean);
begin
  inherited Create;
  EnsureCircleSpansInitialized;
  FQpcFreq := QueryQpcFrequency;
  FSmoothFadeEnabled := ASmoothFade;
  FFadeInSpeed := FOW_DEFAULT_FADE_IN_SPEED;
  FFadeOutSpeed := FOW_DEFAULT_FADE_OUT_SPEED;
  FWorldOriginX := 0.0;
  FWorldOriginZ := 0.0;
  FWorldWidth := 1.0;
  FWorldHeight := 1.0;
  FWidth := 0;
  FHeight := 0;
  FCellCount := 0;
  FActiveFadingTiles := 0;
  FLastStepMs := 0.0;
  FTotalUploads := 0;
  FTotalBytesUploaded := 0;
  FTotalBytesSaved := 0;
  FNeedsFullUpload := True;
  DirtyRectReset(FDirtyRect);
  DirtyRectReset(FActiveVisionRect);
  DirtyRectReset(FFadePendingRect);
  Resize(AWidth, AHeight);
end;

destructor TFastFowGrid.Destroy;
begin
  FTargetGrid := nil;
  FTextureData := nil;
  FFadeFrac := nil;
  FUploadScratch := nil;
  inherited Destroy;
end;

procedure TFastFowGrid.Resize(AWidth, AHeight: Integer);
begin
  if AWidth < 1 then AWidth := 1;
  if AHeight < 1 then AHeight := 1;

  FWidth := AWidth;
  FHeight := AHeight;
  FCellCount := FWidth * FHeight;

  SetLength(FTargetGrid, FCellCount);
  SetLength(FTextureData, FCellCount);
  SetLength(FFadeFrac, FCellCount);
  SetLength(FUploadScratch, FCellCount);

  FWorldWidth := FWidth;
  FWorldHeight := FHeight;

  ResetToShroud;
end;

procedure TFastFowGrid.SetWorldBounds(AOriginX, AOriginZ, AWorldWidth, AWorldHeight: Single);
begin
  FWorldOriginX := AOriginX;
  FWorldOriginZ := AOriginZ;
  if AWorldWidth > 1.0e-5 then
    FWorldWidth := AWorldWidth
  else
    FWorldWidth := FWidth;
  if AWorldHeight > 1.0e-5 then
    FWorldHeight := AWorldHeight
  else
    FWorldHeight := FHeight;
end;

procedure TFastFowGrid.WorldToTile(WorldX, WorldZ: Single; out TileX, TileY: Integer);
var
  NX, NZ: Single;
begin
  NX := (WorldX - FWorldOriginX) / FWorldWidth;
  NZ := (WorldZ - FWorldOriginZ) / FWorldHeight;
  TileX := ClampInt(Floor(NX * FWidth), 0, FWidth - 1);
  TileY := ClampInt(Floor(NZ * FHeight), 0, FHeight - 1);
end;

procedure TFastFowGrid.ResetToShroud;
begin
  if FCellCount > 0 then
  begin
    FillChar(FTargetGrid[0], FCellCount, FOW_STATE_SHROUD);
    FillChar(FTextureData[0], FCellCount, FOW_STATE_SHROUD);
    FillChar(FFadeFrac[0], FCellCount, 0);
  end;
  FActiveFadingTiles := 0;
  DirtyRectReset(FActiveVisionRect);
  DirtyRectReset(FFadePendingRect);
  MarkFullDirty;
  FNeedsFullUpload := True;
end;

procedure TFastFowGrid.RevealAll(AsExploredOnly: Boolean);
var
  Val: Byte;
begin
  if FCellCount = 0 then
    Exit;

  if AsExploredOnly then
    Val := FOW_STATE_EXPLORED
  else
    Val := FOW_STATE_VISIBLE;

  FillChar(FTargetGrid[0], FCellCount, Val);
  if not AsExploredOnly then
    DirtyRectExpandRect(FActiveVisionRect, 0, 0, FWidth - 1, FHeight - 1)
  else
    DirtyRectReset(FActiveVisionRect);

  if not FSmoothFadeEnabled then
  begin
    FillChar(FTextureData[0], FCellCount, Val);
    FillChar(FFadeFrac[0], FCellCount, 0);
    DirtyRectReset(FFadePendingRect);
    FActiveFadingTiles := 0;
    MarkFullDirty;
  end
  else
    DirtyRectExpandRect(FFadePendingRect, 0, 0, FWidth - 1, FHeight - 1);
end;

procedure TFastFowGrid.ClearActiveVisionToExplored;
const
  {$IFDEF CPUX86_64}
  MASK_EXPLORED_64 = Int64($8080808080808080);
  {$ELSE}
  MASK_EXPLORED_32 = Cardinal($80808080);
  {$ENDIF}
var
  Y, X, MinX, MaxX, MinY, MaxY, RowOff, SpanLen: Integer;
  RowDirtyMinX, RowDirtyMaxX: Integer;
  PTgt, PDisp, PFrac: PByte;
  {$IFDEF CPUX86_64}
  PQ: PInt64Local;
  {$ELSE}
  PD: PCardinalLocal;
  {$ENDIF}
begin
  if (FCellCount = 0) or (not FActiveVisionRect.Valid) then
    Exit;

  MinX := FActiveVisionRect.MinX;
  MaxX := FActiveVisionRect.MaxX;
  MinY := FActiveVisionRect.MinY;
  MaxY := FActiveVisionRect.MaxY;

  if not FSmoothFadeEnabled then
  begin
    for Y := MinY to MaxY do
    begin
      RowOff := Y * FWidth + MinX;
      PTgt := @FTargetGrid[RowOff];
      PDisp := @FTextureData[RowOff];
      PFrac := @FFadeFrac[RowOff];
      RowDirtyMinX := FWidth;
      RowDirtyMaxX := -1;
      for X := MinX to MaxX do
      begin
        if PTgt^ > FOW_STATE_EXPLORED then
        begin
          PTgt^ := FOW_STATE_EXPLORED;
          if PDisp^ <> FOW_STATE_EXPLORED then
          begin
            PDisp^ := FOW_STATE_EXPLORED;
            PFrac^ := 0;
            if X < RowDirtyMinX then RowDirtyMinX := X;
            if X > RowDirtyMaxX then RowDirtyMaxX := X;
          end;
        end;
        Inc(PTgt);
        Inc(PDisp);
        Inc(PFrac);
      end;
      if RowDirtyMaxX >= RowDirtyMinX then
        DirtyRectExpandRect(FDirtyRect, RowDirtyMinX, Y, RowDirtyMaxX, Y);
    end;
  end
  else
  begin
    { Branchless SWAR demotion: 0 & $80 = 0, 128 & $80 = 128, 255 & $80 = 128 }
    SpanLen := MaxX - MinX + 1;
    for Y := MinY to MaxY do
    begin
      PTgt := @FTargetGrid[Y * FWidth + MinX];
      X := SpanLen;
      {$IFDEF CPUX86_64}
      PQ := PInt64Local(PTgt);
      while X >= 8 do
      begin
        PQ^ := PQ^ and MASK_EXPLORED_64;
        Inc(PQ);
        Dec(X, 8);
      end;
      PTgt := PByte(PQ);
      {$ELSE}
      PD := PCardinalLocal(PTgt);
      while X >= 4 do
      begin
        PD^ := PD^ and MASK_EXPLORED_32;
        Inc(PD);
        Dec(X, 4);
      end;
      PTgt := PByte(PD);
      {$ENDIF}
      while X > 0 do
      begin
        PTgt^ := PTgt^ and FOW_STATE_EXPLORED;
        Inc(PTgt);
        Dec(X);
      end;
    end;
    DirtyRectUnion(FFadePendingRect, FActiveVisionRect);
  end;

  DirtyRectReset(FActiveVisionRect);
end;

procedure FillBytesVisible(P: PByte; Len: Integer);
var
  PEnd: PByte;
begin
  {$IFDEF CPUX86_64}
  if Len >= 8 then
  begin
    PEnd := P;
    Inc(PEnd, Len - 8);
    while PtrUInt(P) < PtrUInt(PEnd) do
    begin
      PInt64Local(P)^ := -1;
      Inc(P, 8);
    end;
    PInt64Local(PEnd)^ := -1;
    Exit;
  end;
  {$ENDIF}
  if Len >= 4 then
  begin
    PEnd := P;
    Inc(PEnd, Len - 4);
    while PtrUInt(P) < PtrUInt(PEnd) do
    begin
      PCardinalLocal(P)^ := $FFFFFFFF;
      Inc(P, 4);
    end;
    PCardinalLocal(PEnd)^ := $FFFFFFFF;
    Exit;
  end;
  while Len > 0 do
  begin
    P^ := FOW_STATE_VISIBLE;
    Inc(P);
    Dec(Len);
  end;
end;

procedure TFastFowGrid.RevealCircle(CenterX, CenterY, Radius: Integer);
var
  MinY, MaxY, Y, DY, DX, X0, X1, X, RowOff, SpanLen, SpanBase: Integer;
  RowUp, RowDown: Integer;
  StampMinX, StampMaxX, StampMinY, StampMaxY: Integer;
  RowDirtyMinX, RowDirtyMaxX: Integer;
  PTgt, PDisp, PFrac, BasePtr: PByte;
begin
  if (FCellCount = 0) or (Radius < 0) then
    Exit;

  { Fast unclipped interior path for smooth-fade mode (95%+ of RTS units) }
  if FSmoothFadeEnabled and (Radius <= FOW_MAX_CACHED_RADIUS) and
     (CenterX >= Radius) and (CenterX + Radius < FWidth) and
     (CenterY >= Radius) and (CenterY + Radius < FHeight) then
  begin
    SpanBase := GCircleSpanOffsets[Radius];
    BasePtr := @FTargetGrid[0];
    RowUp := CenterY * FWidth;
    PTgt := BasePtr;
    Inc(PTgt, RowUp + CenterX - Radius);
    FillBytesVisible(PTgt, Radius * 2 + 1);
    RowDown := RowUp;
    for DY := 1 to Radius do
    begin
      Dec(RowUp, FWidth);
      Inc(RowDown, FWidth);
      DX := Integer(GCircleSpanDX[SpanBase + DY]);
      SpanLen := DX * 2 + 1;
      X0 := CenterX - DX;
      PTgt := BasePtr;
      Inc(PTgt, RowUp + X0);
      FillBytesVisible(PTgt, SpanLen);
      PTgt := BasePtr;
      Inc(PTgt, RowDown + X0);
      FillBytesVisible(PTgt, SpanLen);
    end;
    DirtyRectExpandRect(FActiveVisionRect, CenterX - Radius, CenterY - Radius,
                        CenterX + Radius, CenterY + Radius);
    DirtyRectExpandRect(FFadePendingRect, CenterX - Radius, CenterY - Radius,
                        CenterX + Radius, CenterY + Radius);
    Exit;
  end;

  MinY := CenterY - Radius;
  if MinY < 0 then MinY := 0;
  MaxY := CenterY + Radius;
  if MaxY >= FHeight then MaxY := FHeight - 1;
  if MinY > MaxY then
    Exit;

  StampMinX := FWidth;
  StampMaxX := -1;
  StampMinY := FHeight;
  StampMaxY := -1;

  if not FSmoothFadeEnabled then
  begin
    for Y := MinY to MaxY do
    begin
      DY := Y - CenterY;
      if DY < 0 then DY := -DY;
      DX := ComputeCircleHalfWidth(Radius, DY);
      if DX < 0 then Continue;

      X0 := CenterX - DX;
      if X0 < 0 then X0 := 0;
      X1 := CenterX + DX;
      if X1 >= FWidth then X1 := FWidth - 1;
      if X0 > X1 then Continue;

      if X0 < StampMinX then StampMinX := X0;
      if X1 > StampMaxX then StampMaxX := X1;
      if Y < StampMinY then StampMinY := Y;
      if Y > StampMaxY then StampMaxY := Y;

      RowOff := Y * FWidth + X0;
      PTgt := @FTargetGrid[RowOff];
      PDisp := @FTextureData[RowOff];
      PFrac := @FFadeFrac[RowOff];
      RowDirtyMinX := FWidth;
      RowDirtyMaxX := -1;
      for X := X0 to X1 do
      begin
        PTgt^ := FOW_STATE_VISIBLE;
        if PDisp^ <> FOW_STATE_VISIBLE then
        begin
          PDisp^ := FOW_STATE_VISIBLE;
          PFrac^ := 0;
          if X < RowDirtyMinX then RowDirtyMinX := X;
          if X > RowDirtyMaxX then RowDirtyMaxX := X;
        end;
        Inc(PTgt);
        Inc(PDisp);
        Inc(PFrac);
      end;
      if RowDirtyMaxX >= RowDirtyMinX then
        DirtyRectExpandRect(FDirtyRect, RowDirtyMinX, Y, RowDirtyMaxX, Y);
    end;
    if StampMaxX >= StampMinX then
      DirtyRectExpandRect(FActiveVisionRect, StampMinX, StampMinY, StampMaxX, StampMaxY);
  end
  else
  begin
    for Y := MinY to MaxY do
    begin
      DY := Y - CenterY;
      if DY < 0 then DY := -DY;
      DX := ComputeCircleHalfWidth(Radius, DY);
      if DX < 0 then Continue;

      X0 := CenterX - DX;
      if X0 < 0 then X0 := 0;
      X1 := CenterX + DX;
      if X1 >= FWidth then X1 := FWidth - 1;
      if X0 > X1 then Continue;

      SpanLen := X1 - X0 + 1;
      FillChar(FTargetGrid[Y * FWidth + X0], SpanLen, FOW_STATE_VISIBLE);

      if X0 < StampMinX then StampMinX := X0;
      if X1 > StampMaxX then StampMaxX := X1;
      if Y < StampMinY then StampMinY := Y;
      if Y > StampMaxY then StampMaxY := Y;
    end;
    if StampMaxX >= StampMinX then
    begin
      DirtyRectExpandRect(FActiveVisionRect, StampMinX, StampMinY, StampMaxX, StampMaxY);
      DirtyRectExpandRect(FFadePendingRect, StampMinX, StampMinY, StampMaxX, StampMaxY);
    end;
  end;
end;

procedure TFastFowGrid.RevealCircleWorld(WorldX, WorldZ, WorldRadius: Single);
var
  CX, CY, R: Integer;
  ScaleX, ScaleZ, AvgScale: Single;
begin
  if (FCellCount = 0) or (WorldRadius < 0.0) then
    Exit;
  WorldToTile(WorldX, WorldZ, CX, CY);
  ScaleX := (FWidth * 1.0) / FWorldWidth;
  ScaleZ := (FHeight * 1.0) / FWorldHeight;
  AvgScale := 0.5 * (ScaleX + ScaleZ);
  R := Round(WorldRadius * AvgScale);
  if R < 0 then R := 0;
  RevealCircle(CX, CY, R);
end;

procedure TFastFowGrid.RevealRect(MinX, MinY, MaxX, MaxY: Integer);
var
  Y, X, RowOff, SpanLen: Integer;
  RowDirtyMinX, RowDirtyMaxX: Integer;
  PTgt, PDisp, PFrac: PByte;
begin
  if FCellCount = 0 then
    Exit;

  if MinX < 0 then MinX := 0;
  if MinY < 0 then MinY := 0;
  if MaxX >= FWidth then MaxX := FWidth - 1;
  if MaxY >= FHeight then MaxY := FHeight - 1;
  if (MinX > MaxX) or (MinY > MaxY) then
    Exit;

  DirtyRectExpandRect(FActiveVisionRect, MinX, MinY, MaxX, MaxY);

  if not FSmoothFadeEnabled then
  begin
    for Y := MinY to MaxY do
    begin
      RowOff := Y * FWidth + MinX;
      PTgt := @FTargetGrid[RowOff];
      PDisp := @FTextureData[RowOff];
      PFrac := @FFadeFrac[RowOff];
      RowDirtyMinX := FWidth;
      RowDirtyMaxX := -1;
      for X := MinX to MaxX do
      begin
        PTgt^ := FOW_STATE_VISIBLE;
        if PDisp^ <> FOW_STATE_VISIBLE then
        begin
          PDisp^ := FOW_STATE_VISIBLE;
          PFrac^ := 0;
          if X < RowDirtyMinX then RowDirtyMinX := X;
          if X > RowDirtyMaxX then RowDirtyMaxX := X;
        end;
        Inc(PTgt);
        Inc(PDisp);
        Inc(PFrac);
      end;
      if RowDirtyMaxX >= RowDirtyMinX then
        DirtyRectExpandRect(FDirtyRect, RowDirtyMinX, Y, RowDirtyMaxX, Y);
    end;
  end
  else
  begin
    SpanLen := MaxX - MinX + 1;
    for Y := MinY to MaxY do
      FillChar(FTargetGrid[Y * FWidth + MinX], SpanLen, FOW_STATE_VISIBLE);
    DirtyRectExpandRect(FFadePendingRect, MinX, MinY, MaxX, MaxY);
  end;
end;

procedure TFastFowGrid.RevealUnitsBatch(const Units: array of TFowUnitStamp; Count: Integer);
var
  N, I: Integer;
begin
  N := Length(Units);
  if (Count >= 0) and (Count < N) then
    N := Count;
  for I := 0 to N - 1 do
    RevealCircle(Units[I].TileX, Units[I].TileY, Units[I].Radius);
end;

procedure TFastFowGrid.SetTileTarget(X, Y: Integer; State: Byte);
var
  Idx: Integer;
begin
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then
    Exit;
  Idx := Y * FWidth + X;
  FTargetGrid[Idx] := State;
  if State > FOW_STATE_EXPLORED then
    DirtyRectExpandPoint(FActiveVisionRect, X, Y);

  if not FSmoothFadeEnabled then
  begin
    if FTextureData[Idx] <> State then
    begin
      FTextureData[Idx] := State;
      FFadeFrac[Idx] := 0;
      DirtyRectExpandPoint(FDirtyRect, X, Y);
    end;
  end
  else
  begin
    if (FTextureData[Idx] <> State) or (FFadeFrac[Idx] <> 0) then
      DirtyRectExpandPoint(FFadePendingRect, X, Y);
  end;
end;

function TFastFowGrid.StepSmoothFade(DeltaSec: Single): Integer;
var
  T0, T1: Int64;
  StepIn, StepOut: Integer;
  MinX, MaxX, MinY, MaxY, Y, X, SubEnd, RowOff: Integer;
  RowDirtyMinX, RowDirtyMaxX: Integer;
  RowPendMinX, RowPendMaxX: Integer;
  NextPending: TDirtyRect;
  PTgt, PDisp, PFrac: PByte;
  CurFix, TargetFix: Integer;
  NewByte: Byte;
  ChangedTiles, StillFading: Integer;
begin
  Result := 0;
  if (FCellCount = 0) or (not FFadePendingRect.Valid) or (DeltaSec <= 0.0) then
  begin
    if not FFadePendingRect.Valid then
      FActiveFadingTiles := 0;
    FLastStepMs := 0.0;
    Exit;
  end;

  T0 := QueryQpcNow;

  if FFadeInSpeed <= 0.0 then
    StepIn := FOW_STATE_VISIBLE shl 8
  else
  begin
    StepIn := Round((DeltaSec * 1.0) * (FFadeInSpeed * 1.0) * 256.0);
    if StepIn < 1 then StepIn := 1;
    if StepIn > (FOW_STATE_VISIBLE shl 8) then StepIn := FOW_STATE_VISIBLE shl 8;
  end;

  if FFadeOutSpeed <= 0.0 then
    StepOut := FOW_STATE_VISIBLE shl 8
  else
  begin
    StepOut := Round((DeltaSec * 1.0) * (FFadeOutSpeed * 1.0) * 256.0);
    if StepOut < 1 then StepOut := 1;
    if StepOut > (FOW_STATE_VISIBLE shl 8) then StepOut := FOW_STATE_VISIBLE shl 8;
  end;

  MinX := FFadePendingRect.MinX;
  MaxX := FFadePendingRect.MaxX;
  MinY := FFadePendingRect.MinY;
  MaxY := FFadePendingRect.MaxY;

  DirtyRectReset(NextPending);
  ChangedTiles := 0;
  StillFading := 0;

  for Y := MinY to MaxY do
  begin
    RowOff := Y * FWidth + MinX;
    PTgt := @FTargetGrid[RowOff];
    PDisp := @FTextureData[RowOff];
    PFrac := @FFadeFrac[RowOff];
    RowDirtyMinX := FWidth;
    RowDirtyMaxX := -1;
    RowPendMinX := FWidth;
    RowPendMaxX := -1;

    X := MinX;
    while X <= MaxX do
    begin
      {$IFDEF CPUX86_64}
      { 8-pixel SWAR fast skip when already converged (Target == Display and Frac == 0) }
      while (X + 7 <= MaxX) and
            (PInt64Local(PTgt)^ = PInt64Local(PDisp)^) and
            (PInt64Local(PFrac)^ = 0) do
      begin
        Inc(X, 8);
        Inc(PTgt, 8);
        Inc(PDisp, 8);
        Inc(PFrac, 8);
      end;
      if X > MaxX then
        Break;
      SubEnd := X + 7;
      {$ELSE}
      { 4-pixel SWAR fast skip on Win32 }
      while (X + 3 <= MaxX) and
            (PCardinalLocal(PTgt)^ = PCardinalLocal(PDisp)^) and
            (PCardinalLocal(PFrac)^ = 0) do
      begin
        Inc(X, 4);
        Inc(PTgt, 4);
        Inc(PDisp, 4);
        Inc(PFrac, 4);
      end;
      if X > MaxX then
        Break;
      SubEnd := X + 3;
      {$ENDIF}
      if SubEnd > MaxX then
        SubEnd := MaxX;

      while X <= SubEnd do
      begin
        if (PTgt^ <> PDisp^) or (PFrac^ <> 0) then
        begin
          TargetFix := Integer(PTgt^) shl 8;
          CurFix := (Integer(PDisp^) shl 8) or Integer(PFrac^);
          if CurFix < TargetFix then
          begin
            Inc(CurFix, StepIn);
            if CurFix > TargetFix then
              CurFix := TargetFix;
          end
          else
          begin
            Dec(CurFix, StepOut);
            if CurFix < TargetFix then
              CurFix := TargetFix;
          end;

          NewByte := Byte(CurFix shr 8);
          PFrac^ := Byte(CurFix and $FF);

          if CurFix <> TargetFix then
          begin
            Inc(StillFading);
            if RowPendMaxX < 0 then RowPendMinX := X;
            RowPendMaxX := X;
          end;

          if NewByte <> PDisp^ then
          begin
            PDisp^ := NewByte;
            Inc(ChangedTiles);
            if RowDirtyMaxX < 0 then RowDirtyMinX := X;
            RowDirtyMaxX := X;
          end;
        end;

        Inc(X);
        Inc(PTgt);
        Inc(PDisp);
        Inc(PFrac);
      end;
    end;

    if RowDirtyMaxX >= 0 then
      DirtyRectExpandRect(FDirtyRect, RowDirtyMinX, Y, RowDirtyMaxX, Y);
    if RowPendMaxX >= 0 then
      DirtyRectExpandRect(NextPending, RowPendMinX, Y, RowPendMaxX, Y);
  end;

  FFadePendingRect := NextPending;
  FActiveFadingTiles := StillFading;

  T1 := QueryQpcNow;
  FLastStepMs := QpcTicksToMs(T1 - T0, FQpcFreq);
  Result := ChangedTiles;
end;

procedure TFastFowGrid.SnapDisplayToTarget;
var
  MinX, MaxX, MinY, MaxY, Y, X, RowOff: Integer;
  RowDirtyMinX, RowDirtyMaxX: Integer;
  PTgt, PDisp, PFrac: PByte;
begin
  if (FCellCount = 0) or (not FFadePendingRect.Valid) then
    Exit;

  MinX := FFadePendingRect.MinX;
  MaxX := FFadePendingRect.MaxX;
  MinY := FFadePendingRect.MinY;
  MaxY := FFadePendingRect.MaxY;

  for Y := MinY to MaxY do
  begin
    RowOff := Y * FWidth + MinX;
    PTgt := @FTargetGrid[RowOff];
    PDisp := @FTextureData[RowOff];
    PFrac := @FFadeFrac[RowOff];
    RowDirtyMinX := FWidth;
    RowDirtyMaxX := -1;
    for X := MinX to MaxX do
    begin
      if PDisp^ <> PTgt^ then
      begin
        PDisp^ := PTgt^;
        if X < RowDirtyMinX then RowDirtyMinX := X;
        if X > RowDirtyMaxX then RowDirtyMaxX := X;
      end;
      PFrac^ := 0;
      Inc(PTgt);
      Inc(PDisp);
      Inc(PFrac);
    end;
    if RowDirtyMaxX >= RowDirtyMinX then
      DirtyRectExpandRect(FDirtyRect, RowDirtyMinX, Y, RowDirtyMaxX, Y);
  end;

  DirtyRectReset(FFadePendingRect);
  FActiveFadingTiles := 0;
end;

procedure TFastFowGrid.ClearDirtyRect;
begin
  DirtyRectReset(FDirtyRect);
end;

procedure TFastFowGrid.MarkFullDirty;
begin
  if FCellCount > 0 then
    DirtyRectExpandRect(FDirtyRect, 0, 0, FWidth - 1, FHeight - 1);
end;

function TFastFowGrid.PackDirtySubRect(out SubWidth, SubHeight: Integer): PByte;
var
  Y, RowIdx: Integer;
begin
  if (FCellCount = 0) or (not FDirtyRect.Valid) then
  begin
    SubWidth := 0;
    SubHeight := 0;
    Result := nil;
    Exit;
  end;

  SubWidth := FDirtyRect.MaxX - FDirtyRect.MinX + 1;
  SubHeight := FDirtyRect.MaxY - FDirtyRect.MinY + 1;

  if (SubWidth = FWidth) and (FDirtyRect.MinX = 0) then
  begin
    { Contiguous full-width slice: zero copy! }
    Result := @FTextureData[FDirtyRect.MinY * FWidth];
    Exit;
  end;

  RowIdx := 0;
  for Y := FDirtyRect.MinY to FDirtyRect.MaxY do
  begin
    Move(FTextureData[Y * FWidth + FDirtyRect.MinX],
         FUploadScratch[RowIdx * SubWidth],
         SubWidth);
    Inc(RowIdx);
  end;
  Result := @FUploadScratch[0];
end;

function TFastFowGrid.InitializeGLTexture(TextureId: Cardinal; UseRedFormat: Boolean): Boolean;
var
  InternalFmt: Integer;
  FormatEnum: Cardinal;
begin
  Result := False;
  if (FCellCount = 0) or (TextureId = 0) then
    Exit;
  if not EnsureOpenGLLoaded then
    Exit;

  if UseRedFormat then
  begin
    InternalFmt := FFT_GL_R8;
    FormatEnum := FFT_GL_RED;
  end
  else
  begin
    InternalFmt := FFT_GL_LUMINANCE8;
    FormatEnum := FFT_GL_LUMINANCE;
  end;

  GglBindTexture(FFT_GL_TEXTURE_2D, TextureId);
  GglTexParameteri(FFT_GL_TEXTURE_2D, FFT_GL_TEXTURE_MIN_FILTER, FFT_GL_LINEAR);
  GglTexParameteri(FFT_GL_TEXTURE_2D, FFT_GL_TEXTURE_MAG_FILTER, FFT_GL_LINEAR);
  GglTexParameteri(FFT_GL_TEXTURE_2D, FFT_GL_TEXTURE_WRAP_S, FFT_GL_CLAMP_TO_EDGE);
  GglTexParameteri(FFT_GL_TEXTURE_2D, FFT_GL_TEXTURE_WRAP_T, FFT_GL_CLAMP_TO_EDGE);
  GglPixelStorei(FFT_GL_UNPACK_ALIGNMENT, 1);
  GglPixelStorei(FFT_GL_UNPACK_ROW_LENGTH, 0);
  GglTexImage2D(FFT_GL_TEXTURE_2D, 0, InternalFmt, FWidth, FHeight, 0,
                FormatEnum, FFT_GL_UNSIGNED_BYTE, @FTextureData[0]);

  FNeedsFullUpload := False;
  Inc(FTotalUploads);
  Inc(FTotalBytesUploaded, FCellCount);
  ClearDirtyRect;
  Result := True;
end;

function TFastFowGrid.UploadDirtyToGLTexture(
  TextureId: Cardinal;
  UseRedFormat: Boolean;
  UseRowLength: Boolean;
  CustomUploader: TFowUploadCallback;
  UserData: Pointer
): Boolean;
var
  SubW, SubH, SubBytes: Integer;
  FormatEnum: Cardinal;
  Pixels: PByte;
begin
  Result := False;
  if (FCellCount = 0) or (not FDirtyRect.Valid) then
    Exit;

  SubW := DirtyRectWidth(FDirtyRect);
  SubH := DirtyRectHeight(FDirtyRect);
  if (SubW <= 0) or (SubH <= 0) then
    Exit;

  SubBytes := SubW * SubH;

  if Assigned(CustomUploader) then
  begin
    if UseRowLength then
    begin
      Pixels := @FTextureData[FDirtyRect.MinY * FWidth + FDirtyRect.MinX];
      CustomUploader(TextureId, FDirtyRect.MinX, FDirtyRect.MinY, SubW, SubH,
                     Pixels, FWidth, UseRedFormat, UserData);
    end
    else
    begin
      Pixels := PackDirtySubRect(SubW, SubH);
      CustomUploader(TextureId, FDirtyRect.MinX, FDirtyRect.MinY, SubW, SubH,
                     Pixels, 0, UseRedFormat, UserData);
    end;

    Inc(FTotalUploads);
    Inc(FTotalBytesUploaded, SubBytes);
    if FCellCount > SubBytes then
      Inc(FTotalBytesSaved, FCellCount - SubBytes);
    FNeedsFullUpload := False;
    ClearDirtyRect;
    Result := True;
    Exit;
  end;

  if (TextureId = 0) or (not EnsureOpenGLLoaded) then
    Exit;

  if FNeedsFullUpload then
  begin
    Result := InitializeGLTexture(TextureId, UseRedFormat);
    Exit;
  end;

  if UseRedFormat then
    FormatEnum := FFT_GL_RED
  else
    FormatEnum := FFT_GL_LUMINANCE;

  GglBindTexture(FFT_GL_TEXTURE_2D, TextureId);
  GglPixelStorei(FFT_GL_UNPACK_ALIGNMENT, 1);

  if UseRowLength then
  begin
    GglPixelStorei(FFT_GL_UNPACK_ROW_LENGTH, FWidth);
    GglTexSubImage2D(FFT_GL_TEXTURE_2D, 0,
                     FDirtyRect.MinX, FDirtyRect.MinY, SubW, SubH,
                     FormatEnum, FFT_GL_UNSIGNED_BYTE,
                     @FTextureData[FDirtyRect.MinY * FWidth + FDirtyRect.MinX]);
    GglPixelStorei(FFT_GL_UNPACK_ROW_LENGTH, 0);
  end
  else
  begin
    Pixels := PackDirtySubRect(SubW, SubH);
    GglPixelStorei(FFT_GL_UNPACK_ROW_LENGTH, 0);
    GglTexSubImage2D(FFT_GL_TEXTURE_2D, 0,
                     FDirtyRect.MinX, FDirtyRect.MinY, SubW, SubH,
                     FormatEnum, FFT_GL_UNSIGNED_BYTE, Pixels);
  end;

  Inc(FTotalUploads);
  Inc(FTotalBytesUploaded, SubBytes);
  if FCellCount > SubBytes then
    Inc(FTotalBytesSaved, FCellCount - SubBytes);
  ClearDirtyRect;
  Result := True;
end;

function TFastFowGrid.GetTargetVisibility(X, Y: Integer): Byte;
begin
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then
    Result := FOW_STATE_SHROUD
  else
    Result := FTargetGrid[Y * FWidth + X];
end;

function TFastFowGrid.GetDisplayVisibility(X, Y: Integer): Byte;
begin
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then
    Result := FOW_STATE_SHROUD
  else
    Result := FTextureData[Y * FWidth + X];
end;

function TFastFowGrid.IsTileVisible(X, Y: Integer): Boolean;
begin
  Result := GetTargetVisibility(X, Y) >= FOW_STATE_VISIBLE;
end;

function TFastFowGrid.IsTileExplored(X, Y: Integer): Boolean;
begin
  Result := GetTargetVisibility(X, Y) >= FOW_STATE_EXPLORED;
end;

function TFastFowGrid.SampleDisplayBilinear(NormU, NormV: Single): Single;
var
  FX, FY, Tx, Ty: Single;
  X0, Y0, X1, Y1: Integer;
  V00, V10, V01, V11, Top, Bot: Single;
begin
  if FCellCount = 0 then
  begin
    Result := 0.0;
    Exit;
  end;
  if NormU < 0.0 then NormU := 0.0
  else if NormU > 1.0 then NormU := 1.0;
  if NormV < 0.0 then NormV := 0.0
  else if NormV > 1.0 then NormV := 1.0;

  FX := NormU * (FWidth - 1);
  FY := NormV * (FHeight - 1);
  X0 := Floor(FX);
  Y0 := Floor(FY);
  X1 := X0 + 1;
  Y1 := Y0 + 1;
  if X1 >= FWidth then X1 := FWidth - 1;
  if Y1 >= FHeight then Y1 := FHeight - 1;
  Tx := FX - X0;
  Ty := FY - Y0;

  V00 := FTextureData[Y0 * FWidth + X0] * (1.0 / 255.0);
  V10 := FTextureData[Y0 * FWidth + X1] * (1.0 / 255.0);
  V01 := FTextureData[Y1 * FWidth + X0] * (1.0 / 255.0);
  V11 := FTextureData[Y1 * FWidth + X1] * (1.0 / 255.0);

  Top := V00 + (V10 - V00) * Tx;
  Bot := V01 + (V11 - V01) * Tx;
  Result := Top + (Bot - Top) * Ty;
end;

function TFastFowGrid.GetStats: TFowStats;
begin
  Result.Width := FWidth;
  Result.Height := FHeight;
  Result.TotalTiles := FCellCount;
  Result.DirtyRect := FDirtyRect;
  Result.DirtyWidth := DirtyRectWidth(FDirtyRect);
  Result.DirtyHeight := DirtyRectHeight(FDirtyRect);
  Result.DirtyAreaTiles := Result.DirtyWidth * Result.DirtyHeight;
  if FCellCount > 0 then
    Result.DirtyPercent := (Result.DirtyAreaTiles * 100.0) / FCellCount
  else
    Result.DirtyPercent := 0.0;
  Result.ActiveFadingTiles := FActiveFadingTiles;
  Result.LastStepMs := FLastStepMs;
  Result.TotalUploads := FTotalUploads;
  Result.TotalBytesUploaded := FTotalBytesUploaded;
  Result.TotalBytesSaved := FTotalBytesSaved;
end;

function TFastFowGrid.GetTextureDataPtr: PByte;
begin
  if FCellCount > 0 then
    Result := @FTextureData[0]
  else
    Result := nil;
end;

function TFastFowGrid.GetTargetDataPtr: PByte;
begin
  if FCellCount > 0 then
    Result := @FTargetGrid[0]
  else
    Result := nil;
end;

function TFastFowGrid.GetHasDirtyRect: Boolean;
begin
  Result := FDirtyRect.Valid;
end;

function TFastFowGrid.GetHasPendingFade: Boolean;
begin
  Result := FFadePendingRect.Valid;
end;

procedure TFastFowGrid.SetFadeInSpeed(Value: Single);
begin
  if Value < 0.0 then Value := 0.0;
  FFadeInSpeed := Value;
end;

procedure TFastFowGrid.SetFadeOutSpeed(Value: Single);
begin
  if Value < 0.0 then Value := 0.0;
  FFadeOutSpeed := Value;
end;

{------------------------------------------------------------------------------
  TTerrainChunkCache Implementation
 ------------------------------------------------------------------------------}

constructor TTerrainChunkCache.Create(
  AMapWidth, AMapHeight: Integer;
  AChunkSize: Integer;
  ATileScaleX, ATileScaleZ: Single
);
begin
  inherited Create;
  FQpcFreq := QueryQpcFrequency;
  FOriginX := 0.0;
  FOriginZ := 0.0;
  FHasFocusPoint := False;
  FFocusWorldX := 0.0;
  FFocusWorldZ := 0.0;
  FTotalRebuilds := 0;
  FLastFrameRebuilds := 0;
  FLastVisibleChunks := 0;
  FLastFrameRebuildMs := 0.0;
  FPeakChunkRebuildMs := 0.0;
  Resize(AMapWidth, AMapHeight, AChunkSize, ATileScaleX, ATileScaleZ);
end;

destructor TTerrainChunkCache.Destroy;
begin
  FHeightGrid := nil;
  FMaterialGrid := nil;
  FSplatGrid := nil;
  FChunks := nil;
  FDirtyQueue := nil;
  inherited Destroy;
end;

procedure TTerrainChunkCache.Resize(
  AMapWidth, AMapHeight: Integer;
  AChunkSize: Integer;
  ATileScaleX, ATileScaleZ: Single
);
begin
  FMapWidth := ClampInt(AMapWidth, 1, TERRAIN_MAX_MAP_SIZE);
  FMapHeight := ClampInt(AMapHeight, 1, TERRAIN_MAX_MAP_SIZE);
  FChunkSize := ClampInt(AChunkSize, TERRAIN_MIN_CHUNK_SIZE, TERRAIN_MAX_CHUNK_SIZE);

  if ATileScaleX > 1.0e-5 then FTileScaleX := ATileScaleX else FTileScaleX := 1.0;
  if ATileScaleZ > 1.0e-5 then FTileScaleZ := ATileScaleZ else FTileScaleZ := 1.0;

  FChunksX := (FMapWidth + FChunkSize - 1) div FChunkSize;
  FChunksZ := (FMapHeight + FChunkSize - 1) div FChunkSize;
  FTotalChunks := FChunksX * FChunksZ;
  FHeightStride := FMapWidth + 1;
  FHeightCount := FHeightStride * (FMapHeight + 1);
  FTileCount := FMapWidth * FMapHeight;

  AllocateBuffers;
end;

procedure TTerrainChunkCache.AllocateBuffers;
var
  CX, CZ, Idx, SX, SZ, TX, TZ, VertsX, VertsZ, VCount, ICount: Integer;
  IX, IZ, OutIdx: Integer;
  I00, I10, I01, I11: Word;
  Ch: PTerrainChunk;
begin
  SetLength(FHeightGrid, FHeightCount);
  SetLength(FMaterialGrid, FTileCount);
  SetLength(FSplatGrid, FTileCount);
  if FHeightCount > 0 then
    FillChar(FHeightGrid[0], FHeightCount * SizeOf(Single), 0);
  if FTileCount > 0 then
  begin
    FillChar(FMaterialGrid[0], FTileCount, 0);
    FillChar(FSplatGrid[0], FTileCount * SizeOf(Cardinal), 0);
  end;

  SetLength(FChunks, FTotalChunks);
  SetLength(FDirtyQueue, FTotalChunks);
  FDirtyQueueCount := 0;
  FDirtyChunkCount := 0;
  FBuiltChunkCount := 0;
  FPendingGpuUploads := 0;
  FTotalRebuilds := 0;
  FLastFrameRebuilds := 0;
  FLastVisibleChunks := 0;
  FLastFrameRebuildMs := 0.0;
  FPeakChunkRebuildMs := 0.0;
  FTotalVerticesAllocated := 0;
  FTotalIndicesAllocated := 0;

  for CZ := 0 to FChunksZ - 1 do
  begin
    SZ := CZ * FChunkSize;
    TZ := FMapHeight - SZ;
    if TZ > FChunkSize then TZ := FChunkSize;
    VertsZ := TZ + 1;

    for CX := 0 to FChunksX - 1 do
    begin
      SX := CX * FChunkSize;
      TX := FMapWidth - SX;
      if TX > FChunkSize then TX := FChunkSize;
      VertsX := TX + 1;

      Idx := CZ * FChunksX + CX;
      Ch := @FChunks[Idx];
      Ch^.ChunkIndex := Idx;
      Ch^.ChunkX := CX;
      Ch^.ChunkZ := CZ;
      Ch^.StartTileX := SX;
      Ch^.StartTileZ := SZ;
      Ch^.TileCountX := TX;
      Ch^.TileCountZ := TZ;

      Ch^.Bounds.MinX := FOriginX + SX * FTileScaleX;
      Ch^.Bounds.MaxX := FOriginX + (SX + TX) * FTileScaleX;
      Ch^.Bounds.MinY := 0.0;
      Ch^.Bounds.MaxY := 0.0;
      Ch^.Bounds.MinZ := FOriginZ + SZ * FTileScaleZ;
      Ch^.Bounds.MaxZ := FOriginZ + (SZ + TZ) * FTileScaleZ;

      Ch^.Dirty := False;
      Ch^.Queued := False;
      Ch^.Priority := tdpNormal;
      Ch^.MeshBuilt := False;
      Ch^.GpuNeedsUpload := False;
      Ch^.Revision := 0;
      Ch^.VboHandle := 0;
      Ch^.LastRebuildMs := 0.0;

      VCount := VertsX * VertsZ;
      ICount := TX * TZ * 6;
      Ch^.VertexCount := VCount;
      Ch^.IndexCount := ICount;
      Ch^.TriangleCount := TX * TZ * 2;

      SetLength(Ch^.Vertices, VCount);
      SetLength(Ch^.Indices, ICount);
      Inc(FTotalVerticesAllocated, VCount);
      Inc(FTotalIndicesAllocated, ICount);

      { Precompute static 16-bit indexed triangle topology once per chunk }
      OutIdx := 0;
      for IZ := 0 to TZ - 1 do
      begin
        for IX := 0 to TX - 1 do
        begin
          I00 := Word(IZ * VertsX + IX);
          I10 := Word(I00 + 1);
          I01 := Word(I00 + VertsX);
          I11 := Word(I01 + 1);

          Ch^.Indices[OutIdx]     := I00;
          Ch^.Indices[OutIdx + 1] := I01;
          Ch^.Indices[OutIdx + 2] := I10;
          Ch^.Indices[OutIdx + 3] := I10;
          Ch^.Indices[OutIdx + 4] := I01;
          Ch^.Indices[OutIdx + 5] := I11;
          Inc(OutIdx, 6);
        end;
      end;

      EnqueueChunkInternal(Idx, tdpNormal);
    end;
  end;

  FMemoryBytesAllocated :=
    Int64(FHeightCount) * SizeOf(Single) +
    Int64(FTileCount) * (SizeOf(Byte) + SizeOf(Cardinal)) +
    FTotalVerticesAllocated * SizeOf(TTerrainVertex) +
    FTotalIndicesAllocated * SizeOf(Word) +
    Int64(FTotalChunks) * (SizeOf(TTerrainChunk) + SizeOf(Integer));
end;

procedure TTerrainChunkCache.SetWorldOrigin(AOriginX, AOriginZ: Single);
begin
  FOriginX := AOriginX;
  FOriginZ := AOriginZ;
  MarkAllDirty(tdpNormal);
end;

procedure TTerrainChunkCache.SetCameraFocus(WorldX, WorldZ: Single);
begin
  FHasFocusPoint := True;
  FFocusWorldX := WorldX;
  FFocusWorldZ := WorldZ;
end;

procedure TTerrainChunkCache.ClearCameraFocus;
begin
  FHasFocusPoint := False;
end;

procedure TTerrainChunkCache.EnqueueChunkInternal(ChunkIdx: Integer; Priority: TTerrainDirtyPriority);
var
  Ch: PTerrainChunk;
begin
  if (ChunkIdx < 0) or (ChunkIdx >= FTotalChunks) then
    Exit;
  Ch := @FChunks[ChunkIdx];
  if not Ch^.Dirty then
  begin
    Ch^.Dirty := True;
    Ch^.Priority := Priority;
    Inc(FDirtyChunkCount);
  end
  else
  begin
    if Ord(Priority) > Ord(Ch^.Priority) then
      Ch^.Priority := Priority;
  end;

  if not Ch^.Queued then
  begin
    Ch^.Queued := True;
    FDirtyQueue[FDirtyQueueCount] := ChunkIdx;
    Inc(FDirtyQueueCount);
  end;
end;

procedure TTerrainChunkCache.MarkVertexRangeDirtyInternal(
  MinVX, MinVZ, MaxVX, MaxVZ: Integer;
  Priority: TTerrainDirtyPriority
);
var
  A_X, B_X, A_Z, B_Z: Integer;
  FirstCX, LastCX, FirstCZ, LastCZ, CX, CZ: Integer;
begin
  { Expand by 1 vertex for central-difference normal neighbors }
  A_X := MinVX - 1;
  if A_X < 0 then A_X := 0;
  B_X := MaxVX + 1;
  if B_X > FMapWidth then B_X := FMapWidth;

  A_Z := MinVZ - 1;
  if A_Z < 0 then A_Z := 0;
  B_Z := MaxVZ + 1;
  if B_Z > FMapHeight then B_Z := FMapHeight;

  if (A_X > B_X) or (A_Z > B_Z) then
    Exit;

  { Chunk C owns vertices [C*S .. min(MapW, (C+1)*S)];
    intersects [A..B] iff C*S <= B and (C+1)*S >= A }
  if A_X > 0 then
    FirstCX := (A_X - 1) div FChunkSize
  else
    FirstCX := 0;
  LastCX := B_X div FChunkSize;
  if LastCX >= FChunksX then LastCX := FChunksX - 1;

  if A_Z > 0 then
    FirstCZ := (A_Z - 1) div FChunkSize
  else
    FirstCZ := 0;
  LastCZ := B_Z div FChunkSize;
  if LastCZ >= FChunksZ then LastCZ := FChunksZ - 1;

  for CZ := FirstCZ to LastCZ do
    for CX := FirstCX to LastCX do
      EnqueueChunkInternal(CZ * FChunksX + CX, Priority);
end;

function TTerrainChunkCache.GetVertexHeight(VX, VZ: Integer): Single;
begin
  if (VX < 0) or (VX > FMapWidth) or (VZ < 0) or (VZ > FMapHeight) then
    Result := 0.0
  else
    Result := FHeightGrid[VZ * FHeightStride + VX];
end;

procedure TTerrainChunkCache.SetVertexHeight(
  VX, VZ: Integer;
  Height: Single;
  Priority: TTerrainDirtyPriority
);
begin
  if (VX < 0) or (VX > FMapWidth) or (VZ < 0) or (VZ > FMapHeight) then
    Exit;
  FHeightGrid[VZ * FHeightStride + VX] := Height;
  MarkVertexRangeDirtyInternal(VX, VZ, VX, VZ, Priority);
end;

procedure TTerrainChunkCache.FillHeightsFromFunc(
  HeightFn: TTerrainHeightFunc;
  UserData: Pointer;
  MarkDirty: Boolean
);
var
  VZ, VX, RowOff: Integer;
begin
  if not Assigned(HeightFn) then
    Exit;
  for VZ := 0 to FMapHeight do
  begin
    RowOff := VZ * FHeightStride;
    for VX := 0 to FMapWidth do
      FHeightGrid[RowOff + VX] := HeightFn(VX, VZ, UserData);
  end;
  if MarkDirty then
    MarkAllDirty(tdpNormal);
end;

procedure TTerrainChunkCache.SetTileMaterial(
  TileX, TileZ: Integer;
  PrimaryMat, SecondaryMat, BlendFactor: Byte;
  Priority: TTerrainDirtyPriority
);
var
  Idx: Integer;
begin
  if (TileX < 0) or (TileX >= FMapWidth) or (TileZ < 0) or (TileZ >= FMapHeight) then
    Exit;
  Idx := TileZ * FMapWidth + TileX;
  FMaterialGrid[Idx] := PrimaryMat;
  FSplatGrid[Idx] := Cardinal(PrimaryMat) or
                     (Cardinal(SecondaryMat) shl 8) or
                     (Cardinal(BlendFactor) shl 16);
  MarkTileDirty(TileX, TileZ, Priority);
end;

function TTerrainChunkCache.GetTileMaterial(TileX, TileZ: Integer): Byte;
begin
  if (TileX < 0) or (TileX >= FMapWidth) or (TileZ < 0) or (TileZ >= FMapHeight) then
    Result := 0
  else
    Result := FMaterialGrid[TileZ * FMapWidth + TileX];
end;

function TTerrainChunkCache.ApplyCraterDeformation(
  CenterTileX, CenterTileZ, RadiusTiles, Depth: Single;
  Priority: TTerrainDirtyPriority
): Integer;
var
  MinVX, MaxVX, MinVZ, MaxVZ, VX, VZ, RowOff: Integer;
  DX, DZ, Dist2, R2, T, Falloff: Single;
  PrevDirty: Integer;
begin
  Result := 0;
  if (RadiusTiles <= 0.0) or (Abs(Depth) <= 1.0e-6) then
    Exit;

  MinVX := ClampInt(Floor(CenterTileX - RadiusTiles), 0, FMapWidth);
  MaxVX := ClampInt(Ceil(CenterTileX + RadiusTiles), 0, FMapWidth);
  MinVZ := ClampInt(Floor(CenterTileZ - RadiusTiles), 0, FMapHeight);
  MaxVZ := ClampInt(Ceil(CenterTileZ + RadiusTiles), 0, FMapHeight);
  R2 := RadiusTiles * RadiusTiles;
  PrevDirty := FDirtyChunkCount;

  for VZ := MinVZ to MaxVZ do
  begin
    DZ := VZ - CenterTileZ;
    RowOff := VZ * FHeightStride;
    for VX := MinVX to MaxVX do
    begin
      DX := VX - CenterTileX;
      Dist2 := DX * DX + DZ * DZ;
      if Dist2 < R2 then
      begin
        { Smooth parabolic-cubic crater profile: 1 at center, 0 with zero slope at rim }
        T := 1.0 - (Dist2 / R2);
        Falloff := T * T;
        FHeightGrid[RowOff + VX] := FHeightGrid[RowOff + VX] - Depth * Falloff;
      end;
    end;
  end;

  MarkVertexRangeDirtyInternal(MinVX, MinVZ, MaxVX, MaxVZ, Priority);
  Result := FDirtyChunkCount - PrevDirty;
end;

function TTerrainChunkCache.ApplyFlattenRect(
  MinTileX, MinTileZ, MaxTileX, MaxTileZ: Integer;
  TargetHeight: Single;
  Priority: TTerrainDirtyPriority
): Integer;
var
  MinVX, MaxVX, MinVZ, MaxVZ, VX, VZ, RowOff: Integer;
  PrevDirty: Integer;
begin
  Result := 0;
  MinVX := ClampInt(MinTileX, 0, FMapWidth);
  MaxVX := ClampInt(MaxTileX + 1, 0, FMapWidth);
  MinVZ := ClampInt(MinTileZ, 0, FMapHeight);
  MaxVZ := ClampInt(MaxTileZ + 1, 0, FMapHeight);
  if (MinVX > MaxVX) or (MinVZ > MaxVZ) then
    Exit;

  PrevDirty := FDirtyChunkCount;
  for VZ := MinVZ to MaxVZ do
  begin
    RowOff := VZ * FHeightStride;
    for VX := MinVX to MaxVX do
      FHeightGrid[RowOff + VX] := TargetHeight;
  end;

  MarkVertexRangeDirtyInternal(MinVX, MinVZ, MaxVX, MaxVZ, Priority);
  Result := FDirtyChunkCount - PrevDirty;
end;

procedure TTerrainChunkCache.MarkTileDirty(TileX, TileZ: Integer; Priority: TTerrainDirtyPriority);
begin
  if (TileX < 0) or (TileX >= FMapWidth) or (TileZ < 0) or (TileZ >= FMapHeight) then
    Exit;
  EnqueueChunkInternal((TileZ div FChunkSize) * FChunksX + (TileX div FChunkSize), Priority);
end;

procedure TTerrainChunkCache.MarkTileRectDirty(
  MinTileX, MinTileZ, MaxTileX, MaxTileZ: Integer;
  Priority: TTerrainDirtyPriority
);
var
  CX0, CX1, CZ0, CZ1, CX, CZ: Integer;
begin
  if MinTileX < 0 then MinTileX := 0;
  if MinTileZ < 0 then MinTileZ := 0;
  if MaxTileX >= FMapWidth then MaxTileX := FMapWidth - 1;
  if MaxTileZ >= FMapHeight then MaxTileZ := FMapHeight - 1;
  if (MinTileX > MaxTileX) or (MinTileZ > MaxTileZ) then
    Exit;

  CX0 := MinTileX div FChunkSize;
  CX1 := MaxTileX div FChunkSize;
  CZ0 := MinTileZ div FChunkSize;
  CZ1 := MaxTileZ div FChunkSize;
  for CZ := CZ0 to CZ1 do
    for CX := CX0 to CX1 do
      EnqueueChunkInternal(CZ * FChunksX + CX, Priority);
end;

procedure TTerrainChunkCache.MarkChunkDirty(ChunkX, ChunkZ: Integer; Priority: TTerrainDirtyPriority);
begin
  if (ChunkX < 0) or (ChunkX >= FChunksX) or (ChunkZ < 0) or (ChunkZ >= FChunksZ) then
    Exit;
  EnqueueChunkInternal(ChunkZ * FChunksX + ChunkX, Priority);
end;

procedure TTerrainChunkCache.MarkAllDirty(Priority: TTerrainDirtyPriority);
var
  I: Integer;
begin
  for I := 0 to FTotalChunks - 1 do
    EnqueueChunkInternal(I, Priority);
end;

function TTerrainChunkCache.SelectNextQueueSlot: Integer;
var
  I, BestSlot, BestPrio, CurPrio, Idx: Integer;
  BestDist2, Dist2, CX, CZ, DX, DZ: Single;
  Ch: PTerrainChunk;
begin
  if FDirtyQueueCount <= 0 then
  begin
    Result := -1;
    Exit;
  end;

  BestSlot := 0;
  Idx := FDirtyQueue[0];
  Ch := @FChunks[Idx];
  BestPrio := Ord(Ch^.Priority);
  BestDist2 := 0.0;
  if FHasFocusPoint then
  begin
    CX := 0.5 * (Ch^.Bounds.MinX + Ch^.Bounds.MaxX);
    CZ := 0.5 * (Ch^.Bounds.MinZ + Ch^.Bounds.MaxZ);
    DX := CX - FFocusWorldX;
    DZ := CZ - FFocusWorldZ;
    BestDist2 := DX * DX + DZ * DZ;
  end;

  for I := 1 to FDirtyQueueCount - 1 do
  begin
    Idx := FDirtyQueue[I];
    Ch := @FChunks[Idx];
    CurPrio := Ord(Ch^.Priority);
    if CurPrio > BestPrio then
    begin
      BestSlot := I;
      BestPrio := CurPrio;
      if FHasFocusPoint then
      begin
        CX := 0.5 * (Ch^.Bounds.MinX + Ch^.Bounds.MaxX);
        CZ := 0.5 * (Ch^.Bounds.MinZ + Ch^.Bounds.MaxZ);
        DX := CX - FFocusWorldX;
        DZ := CZ - FFocusWorldZ;
        BestDist2 := DX * DX + DZ * DZ;
      end;
    end
    else if (CurPrio = BestPrio) and FHasFocusPoint then
    begin
      CX := 0.5 * (Ch^.Bounds.MinX + Ch^.Bounds.MaxX);
      CZ := 0.5 * (Ch^.Bounds.MinZ + Ch^.Bounds.MaxZ);
      DX := CX - FFocusWorldX;
      DZ := CZ - FFocusWorldZ;
      Dist2 := DX * DX + DZ * DZ;
      if Dist2 < BestDist2 then
      begin
        BestSlot := I;
        BestDist2 := Dist2;
      end;
    end;
  end;

  Result := BestSlot;
end;

procedure TTerrainChunkCache.RemoveQueueSlot(Slot: Integer);
var
  TailCount: Integer;
begin
  if (Slot < 0) or (Slot >= FDirtyQueueCount) then
    Exit;
  TailCount := FDirtyQueueCount - 1 - Slot;
  if TailCount > 0 then
    Move(FDirtyQueue[Slot + 1], FDirtyQueue[Slot], TailCount * SizeOf(Integer));
  Dec(FDirtyQueueCount);
end;

procedure TTerrainChunkCache.RebuildChunkInternal(ChunkIdx: Integer);
var
  T0, T1: Int64;
  Ch: PTerrainChunk;
  LX, LZ, GX, GZ, GXPrev, GXNext, GZPrev, GZNext: Integer;
  TileX, TileZ, VIdx, VertsX: Integer;
  H, HL, HR, HD, HU, MinY, MaxY: Single;
  DXSpan, DZSpan, NX, NY, NZ, InvLen: Single;
  InvMapW, InvMapH: Single;
  ShadeByte: Byte;
  V: PTerrainVertex;
  ElapsedMs: Double;
begin
  T0 := QueryQpcNow;

  Ch := @FChunks[ChunkIdx];
  VertsX := Ch^.TileCountX + 1;
  InvMapW := 1.0 / FMapWidth;
  InvMapH := 1.0 / FMapHeight;

  MinY := 1.0e30;
  MaxY := -1.0e30;

  VIdx := 0;
  for LZ := 0 to Ch^.TileCountZ do
  begin
    GZ := Ch^.StartTileZ + LZ;
    GZPrev := GZ - 1;
    if GZPrev < 0 then GZPrev := 0;
    GZNext := GZ + 1;
    if GZNext > FMapHeight then GZNext := FMapHeight;
    DZSpan := (GZNext - GZPrev) * FTileScaleZ;

    TileZ := GZ;
    if TileZ >= FMapHeight then TileZ := FMapHeight - 1;

    for LX := 0 to Ch^.TileCountX do
    begin
      GX := Ch^.StartTileX + LX;
      GXPrev := GX - 1;
      if GXPrev < 0 then GXPrev := 0;
      GXNext := GX + 1;
      if GXNext > FMapWidth then GXNext := FMapWidth;
      DXSpan := (GXNext - GXPrev) * FTileScaleX;

      H := FHeightGrid[GZ * FHeightStride + GX];
      if H < MinY then MinY := H;
      if H > MaxY then MaxY := H;

      HL := FHeightGrid[GZ * FHeightStride + GXPrev];
      HR := FHeightGrid[GZ * FHeightStride + GXNext];
      HD := FHeightGrid[GZPrev * FHeightStride + GX];
      HU := FHeightGrid[GZNext * FHeightStride + GX];

      NX := (HL - HR) / DXSpan;
      NY := 1.0;
      NZ := (HD - HU) / DZSpan;
      InvLen := 1.0 / Sqrt(NX * NX + NY * NY + NZ * NZ);
      NX := NX * InvLen;
      NY := NY * InvLen;
      NZ := NZ * InvLen;

      TileX := GX;
      if TileX >= FMapWidth then TileX := FMapWidth - 1;

      { Subtle slope-based AO tint packed into RGBA8 }
      ShadeByte := Byte(ClampInt(Round(192.0 + 63.0 * NY), 160, 255));

      V := @Ch^.Vertices[VIdx];
      V^.PosX := FOriginX + GX * FTileScaleX;
      V^.PosY := H;
      V^.PosZ := FOriginZ + GZ * FTileScaleZ;
      V^.NormX := NX;
      V^.NormY := NY;
      V^.NormZ := NZ;
      V^.U := GX * InvMapW;
      V^.V := GZ * InvMapH;
      V^.TileU := GX;
      V^.TileV := GZ;
      V^.MaterialSplat := FSplatGrid[TileZ * FMapWidth + TileX];
      V^.ColorRGBA := PackRGBA8(ShadeByte, ShadeByte, ShadeByte, 255);

      Inc(VIdx);
    end;
  end;

  Ch^.Bounds.MinX := FOriginX + Ch^.StartTileX * FTileScaleX;
  Ch^.Bounds.MaxX := FOriginX + (Ch^.StartTileX + Ch^.TileCountX) * FTileScaleX;
  Ch^.Bounds.MinY := MinY;
  Ch^.Bounds.MaxY := MaxY;
  Ch^.Bounds.MinZ := FOriginZ + Ch^.StartTileZ * FTileScaleZ;
  Ch^.Bounds.MaxZ := FOriginZ + (Ch^.StartTileZ + Ch^.TileCountZ) * FTileScaleZ;

  if Ch^.Dirty then
  begin
    Ch^.Dirty := False;
    if FDirtyChunkCount > 0 then
      Dec(FDirtyChunkCount);
  end;
  Ch^.Queued := False;
  Ch^.Priority := tdpLow;

  if not Ch^.MeshBuilt then
  begin
    Ch^.MeshBuilt := True;
    Inc(FBuiltChunkCount);
  end;

  if not Ch^.GpuNeedsUpload then
  begin
    Ch^.GpuNeedsUpload := True;
    Inc(FPendingGpuUploads);
  end;

  Inc(Ch^.Revision);
  Inc(FTotalRebuilds);

  T1 := QueryQpcNow;
  ElapsedMs := QpcTicksToMs(T1 - T0, FQpcFreq);
  Ch^.LastRebuildMs := ElapsedMs;
  if ElapsedMs > FPeakChunkRebuildMs then
    FPeakChunkRebuildMs := ElapsedMs;

  { Suppress unused local warning if VertsX is purely informational }
  if VertsX < 0 then
    Ch^.VertexCount := 0;
end;

function TTerrainChunkCache.ProcessRebuildQueue(
  MaxChunksPerFrame: Integer;
  MaxBudgetMs: Double
): Integer;
var
  FrameT0, NowTicks: Int64;
  Slot, ChunkIdx: Integer;
  Rebuilt: Integer;
begin
  Result := 0;
  FLastFrameRebuilds := 0;
  FLastFrameRebuildMs := 0.0;

  if (MaxChunksPerFrame <= 0) or (FDirtyQueueCount <= 0) then
    Exit;

  FrameT0 := QueryQpcNow;
  Rebuilt := 0;

  while (Rebuilt < MaxChunksPerFrame) and (FDirtyQueueCount > 0) do
  begin
    Slot := SelectNextQueueSlot;
    if Slot < 0 then
      Break;
    ChunkIdx := FDirtyQueue[Slot];
    RemoveQueueSlot(Slot);

    if FChunks[ChunkIdx].Dirty then
    begin
      RebuildChunkInternal(ChunkIdx);
      Inc(Rebuilt);
    end
    else
      FChunks[ChunkIdx].Queued := False;

    if (MaxBudgetMs > 0.0) and (Rebuilt >= 1) and (FDirtyQueueCount > 0) then
    begin
      NowTicks := QueryQpcNow;
      if QpcTicksToMs(NowTicks - FrameT0, FQpcFreq) >= MaxBudgetMs then
        Break;
    end;
  end;

  FLastFrameRebuilds := Rebuilt;
  FLastFrameRebuildMs := QpcTicksToMs(QueryQpcNow - FrameT0, FQpcFreq);
  Result := Rebuilt;
end;

procedure TTerrainChunkCache.RebuildChunkImmediate(ChunkIndex: Integer);
var
  I: Integer;
begin
  if (ChunkIndex < 0) or (ChunkIndex >= FTotalChunks) then
    Exit;
  if FChunks[ChunkIndex].Queued then
  begin
    for I := 0 to FDirtyQueueCount - 1 do
      if FDirtyQueue[I] = ChunkIndex then
      begin
        RemoveQueueSlot(I);
        Break;
      end;
  end;
  RebuildChunkInternal(ChunkIndex);
end;

function TTerrainChunkCache.FlushAllDirtyChunks: Integer;
begin
  Result := ProcessRebuildQueue(FTotalChunks, 0.0);
end;

function TTerrainChunkCache.FlushGpuUploads(
  MaxUploadsPerFrame: Integer;
  Callback: TTerrainChunkUploadCallback;
  UserData: Pointer
): Integer;
var
  I, Uploaded: Integer;
begin
  Result := 0;
  if (MaxUploadsPerFrame <= 0) or (FPendingGpuUploads <= 0) then
    Exit;

  Uploaded := 0;
  for I := 0 to FTotalChunks - 1 do
  begin
    if FChunks[I].GpuNeedsUpload then
    begin
      if Assigned(Callback) then
        Callback(I, FChunks[I], UserData);
      FChunks[I].GpuNeedsUpload := False;
      if FPendingGpuUploads > 0 then
        Dec(FPendingGpuUploads);
      Inc(Uploaded);
      if Uploaded >= MaxUploadsPerFrame then
        Break;
    end;
  end;
  Result := Uploaded;
end;

function TTerrainChunkCache.GetChunkIndex(ChunkX, ChunkZ: Integer): Integer;
begin
  if (ChunkX < 0) or (ChunkX >= FChunksX) or (ChunkZ < 0) or (ChunkZ >= FChunksZ) then
    Result := -1
  else
    Result := ChunkZ * FChunksX + ChunkX;
end;

function TTerrainChunkCache.GetChunkPtr(ChunkIndex: Integer): PTerrainChunk;
begin
  if (ChunkIndex < 0) or (ChunkIndex >= FTotalChunks) then
    Result := nil
  else
    Result := @FChunks[ChunkIndex];
end;

function TTerrainChunkCache.CullVisibleChunks(
  const Frustum: TTerrainFrustum;
  out VisibleIndices: TIntegerArray
): Integer;
var
  I, Count: Integer;
begin
  SetLength(VisibleIndices, FTotalChunks);
  Count := 0;
  for I := 0 to FTotalChunks - 1 do
  begin
    if AABBIntersectsFrustum(FChunks[I].Bounds, Frustum) then
    begin
      VisibleIndices[Count] := I;
      Inc(Count);
    end;
  end;
  SetLength(VisibleIndices, Count);
  FLastVisibleChunks := Count;
  Result := Count;
end;

function TTerrainChunkCache.CullVisibleChunks(
  const Frustum: TTerrainFrustum;
  OutBuffer: PInteger;
  MaxOut: Integer
): Integer;
var
  I, Count: Integer;
  Dst: PInteger;
begin
  Count := 0;
  Dst := OutBuffer;
  for I := 0 to FTotalChunks - 1 do
  begin
    if AABBIntersectsFrustum(FChunks[I].Bounds, Frustum) then
    begin
      if (Dst <> nil) and (Count < MaxOut) then
      begin
        Dst^ := I;
        Inc(Dst);
      end;
      Inc(Count);
    end;
  end;
  FLastVisibleChunks := Count;
  Result := Count;
end;

function TTerrainChunkCache.GetStats: TTerrainCacheStats;
begin
  Result.MapWidth := FMapWidth;
  Result.MapHeight := FMapHeight;
  Result.ChunkSize := FChunkSize;
  Result.ChunksX := FChunksX;
  Result.ChunksZ := FChunksZ;
  Result.TotalChunks := FTotalChunks;
  Result.DirtyChunkCount := FDirtyChunkCount;
  Result.PendingQueueCount := FDirtyQueueCount;
  Result.BuiltChunkCount := FBuiltChunkCount;
  Result.PendingGpuUploads := FPendingGpuUploads;
  Result.TotalRebuilds := FTotalRebuilds;
  Result.LastFrameRebuilds := FLastFrameRebuilds;
  Result.LastVisibleChunks := FLastVisibleChunks;
  Result.LastFrameRebuildMs := FLastFrameRebuildMs;
  Result.PeakChunkRebuildMs := FPeakChunkRebuildMs;
  Result.TotalVerticesAllocated := FTotalVerticesAllocated;
  Result.TotalIndicesAllocated := FTotalIndicesAllocated;
  Result.MemoryBytesAllocated := FMemoryBytesAllocated;
end;

{------------------------------------------------------------------------------
  Self-Test & Live Benchmark Suite
 ------------------------------------------------------------------------------}

type
  TMockUploadCapture = record
    CallCount: Integer;
    LastX, LastY, LastW, LastH, LastRowLen: Integer;
    FirstPixelByte: Byte;
    UseRed: Boolean;
  end;
  PMockUploadCapture = ^TMockUploadCapture;

procedure MockFowUploader(
  TextureId: Cardinal;
  XOffset, YOffset, SubWidth, SubHeight: Integer;
  Pixels: PByte;
  RowLength: Integer;
  UseRedFormat: Boolean;
  UserData: Pointer
);
var
  Cap: PMockUploadCapture;
begin
  if TextureId = 0 then
    Exit;
  Cap := PMockUploadCapture(UserData);
  if Cap <> nil then
  begin
    Inc(Cap^.CallCount);
    Cap^.LastX := XOffset;
    Cap^.LastY := YOffset;
    Cap^.LastW := SubWidth;
    Cap^.LastH := SubHeight;
    Cap^.LastRowLen := RowLength;
    Cap^.UseRed := UseRedFormat;
    if Pixels <> nil then
      Cap^.FirstPixelByte := Pixels^
    else
      Cap^.FirstPixelByte := 0;
  end;
end;

type
  TBenchUnit = record
    X, Y: Single;
    VX, VY: Single;
    Radius: Integer;
  end;

function NextLcg(var State: Cardinal): Cardinal;
begin
  State := State * 1664525 + 1013904223;
  Result := State;
end;

function RunFastFowTerrainSelfTest(out Report: TFastFowTerrainSelfTestReport): Boolean;
const
  BENCH_MAP = 256;
  BENCH_UNITS = 500;
  BENCH_WARMUP = 10;
  BENCH_FRAMES = 120;
  BENCH_TARGET_MS = 0.5;
var
  Fow: TFastFowGrid;
  Terrain: TTerrainChunkCache;
  TerrainSmall: TTerrainChunkCache;
  PassCount, TotalCount: Integer;
  Lines: string;
  DR: TDirtyRect;
  MidVal, MidFadeOut: Byte;
  StepI, IdleChanged, I, F, SubW, SubH, Y, X: Integer;
  PackPtr: PByte;
  PackOk: Boolean;
  MockCap: TMockUploadCapture;
  Units: array of TBenchUnit;
  Seed: Cardinal;
  Freq, T0, T1: Int64;
  FrameMs, SumMs, MinMs, MaxMs, DirtySumPct: Double;
  ChunkPtr: PTerrainChunk;
  RebuiltNow, TotalBudgetRebuilt, VisCount: Integer;
  VisIndices: TIntegerArray;
  Frustum: TTerrainFrustum;
  OrthoM: TTerrainMatrix4f;
  NormLen, TerrainSumMs: Double;
  VIdx: Integer;
  NormalsOk: Boolean;
  Stats: TFowStats;

  procedure RecordTest(const Name: string; Passed: Boolean; const Detail: string);
  begin
    Inc(TotalCount);
    if Passed then
    begin
      Inc(PassCount);
      Lines := Lines + '[PASS] ' + Name + ': ' + Detail + #13#10;
    end
    else
      Lines := Lines + '[FAIL] ' + Name + ': ' + Detail + #13#10;
  end;

begin
  Report.AllPassed := False;
  Report.TestsPassed := 0;
  Report.TestsTotal := 0;
  Report.BenchMapSize := BENCH_MAP;
  Report.BenchUnitCount := BENCH_UNITS;
  Report.BenchFrames := BENCH_FRAMES;
  Report.BenchAvgFrameMs := 0.0;
  Report.BenchMinFrameMs := 0.0;
  Report.BenchMaxFrameMs := 0.0;
  Report.BenchAvgDirtyPercent := 0.0;
  Report.BenchPassedTargetMs := False;
  Report.TerrainChunksTotal := 0;
  Report.TerrainAvgChunkRebuildMs := 0.0;
  Report.TerrainBudgetedFrameMs := 0.0;
  Report.Summary := '';

  PassCount := 0;
  TotalCount := 0;
  Lines := '=== XFastFowTerrain Self-Test (' + FAST_FOW_TERRAIN_ARCH + ', v' + FAST_FOW_TERRAIN_VERSION + ') ===' + #13#10;
  Freq := QueryQpcFrequency;

  {--------------------------------------------------------------------------
    Part 1: TFastFowGrid Verification
   --------------------------------------------------------------------------}
  Fow := TFastFowGrid.Create(256, 256, False);
  try
    { Test 1: Shroud init & clean dirty rect }
    Fow.ClearDirtyRect;
    RecordTest(
      'FoW Init & Shroud State',
      (Fow.Width = 256) and (Fow.Height = 256) and
      (Fow.GetTargetVisibility(0, 0) = FOW_STATE_SHROUD) and
      (Fow.GetDisplayVisibility(128, 128) = FOW_STATE_SHROUD) and
      (not Fow.HasDirtyRect),
      '256x256 initialized to shroud=0, dirty rect cleared'
    );

    { Test 2: Immediate circle vision stamping & exact tight dirty rect }
    Fow.RevealCircle(100, 120, 8);
    DR := Fow.DirtyRect;
    RecordTest(
      'FoW Circle Stamp & Exact DirtyRect',
      (Fow.GetDisplayVisibility(100, 120) = FOW_STATE_VISIBLE) and
      (Fow.GetDisplayVisibility(108, 120) = FOW_STATE_VISIBLE) and
      (Fow.GetDisplayVisibility(100, 128) = FOW_STATE_VISIBLE) and
      (Fow.GetDisplayVisibility(109, 120) = FOW_STATE_SHROUD) and
      (Fow.GetDisplayVisibility(107, 127) = FOW_STATE_SHROUD) and
      DR.Valid and (DR.MinX = 92) and (DR.MinY = 112) and (DR.MaxX = 108) and (DR.MaxY = 128),
      Format('DirtyRect=[%d..%d, %d..%d] (%d tiles)',
             [DR.MinX, DR.MaxX, DR.MinY, DR.MaxY, DirtyRectArea(DR)])
    );

    { Test 3: Edge clamping + ClearActiveVisionToExplored }
    Fow.ClearDirtyRect;
    Fow.RevealCircle(2, 3, 6);
    DR := Fow.DirtyRect;
    Fow.ClearActiveVisionToExplored;
    RecordTest(
      'FoW Edge Clamp & Active->Explored',
      DR.Valid and (DR.MinX = 0) and (DR.MinY = 0) and (DR.MaxX = 8) and (DR.MaxY = 9) and
      (Fow.GetDisplayVisibility(100, 120) = FOW_STATE_EXPLORED) and
      (Fow.GetDisplayVisibility(2, 3) = FOW_STATE_EXPLORED) and
      (Fow.GetDisplayVisibility(200, 200) = FOW_STATE_SHROUD),
      'Corner stamp clamped to [0..8,0..9], active vision demoted to 128, shroud preserved at 0'
    );

    { Test 4: Smooth temporal fade convergence & tight dirty rect }
    Fow.ResetToShroud;
    Fow.ClearDirtyRect;
    Fow.SmoothFadeEnabled := True;
    Fow.FadeInSpeed := 512.0;
    Fow.FadeOutSpeed := 256.0;
    Fow.RevealCircle(50, 50, 5);
    Fow.StepSmoothFade(0.10); { +51.2 byte-units -> ~51 }
    MidVal := Fow.GetDisplayVisibility(50, 50);
    DR := Fow.DirtyRect;
    for StepI := 1 to 25 do
      Fow.StepSmoothFade(0.05);
    Fow.ClearDirtyRect;
    IdleChanged := Fow.StepSmoothFade(0.05); { Already converged -> 0 changes! }
    Fow.ClearActiveVisionToExplored;
    Fow.StepSmoothFade(0.15); { -38.4 byte-units -> ~217 }
    MidFadeOut := Fow.GetDisplayVisibility(50, 50);
    for StepI := 1 to 30 do
      Fow.StepSmoothFade(0.05);
    RecordTest(
      'FoW Smooth Temporal Fade Convergence',
      (MidVal > 20) and (MidVal < 200) and
      DR.Valid and (DR.MinX = 45) and (DR.MaxX = 55) and (DR.MinY = 45) and (DR.MaxY = 55) and
      (MidFadeOut > FOW_STATE_EXPLORED) and (MidFadeOut < FOW_STATE_VISIBLE) and
      (Fow.GetDisplayVisibility(50, 50) = FOW_STATE_EXPLORED) and
      (not Fow.HasPendingFade) and (IdleChanged = 0),
      Format('FadeIn mid=%d -> 255, FadeOut mid=%d -> 128, exact convergence & O(1) idle',
             [MidVal, MidFadeOut])
    );

    { Test 5: Sub-rect staging pack & mock glTexSubImage2D upload callback }
    Fow.ClearDirtyRect;
    Fow.SmoothFadeEnabled := False;
    Fow.RevealCircle(200, 180, 4);
    DR := Fow.DirtyRect;
    PackPtr := Fow.PackDirtySubRect(SubW, SubH);
    PackOk := (PackPtr <> nil) and (SubW = 9) and (SubH = 9);
    if PackOk then
    begin
      for Y := 0 to SubH - 1 do
        for X := 0 to SubW - 1 do
        begin
          if PByte(PtrUInt(PackPtr) + PtrUInt(Y * SubW + X))^ <>
             Fow.GetDisplayVisibility(DR.MinX + X, DR.MinY + Y) then
          begin
            PackOk := False;
            Break;
          end;
        end;
    end;
    MockCap.CallCount := 0;
    MockCap.LastX := -1;
    MockCap.LastY := -1;
    MockCap.LastW := 0;
    MockCap.LastH := 0;
    MockCap.LastRowLen := -1;
    MockCap.FirstPixelByte := 0;
    MockCap.UseRed := False;
    Fow.UploadDirtyToGLTexture(42, True, False, @MockFowUploader, @MockCap);
    RecordTest(
      'FoW Sub-Rect Pack & GL Upload Callback',
      PackOk and (MockCap.CallCount = 1) and
      (MockCap.LastX = 196) and (MockCap.LastY = 176) and
      (MockCap.LastW = 9) and (MockCap.LastH = 9) and
      (MockCap.LastRowLen = 0) and MockCap.UseRed and (not Fow.HasDirtyRect),
      Format('Packed %dx%d sub-rect byte-exact; uploaded 81 B vs 65536 B full map',
             [SubW, SubH])
    );

    { Test 6: Live Benchmark - 256x256 FoW with 500 moving units (< 0.5 ms/frame target) }
    Fow.ResetToShroud;
    Fow.ClearDirtyRect;
    Fow.SmoothFadeEnabled := True;
    Fow.FadeInSpeed := 512.0;
    Fow.FadeOutSpeed := 256.0;

    SetLength(Units, BENCH_UNITS);
    Seed := $C055AC33;
    for I := 0 to BENCH_UNITS - 1 do
    begin
      Units[I].X := Integer(NextLcg(Seed) mod 236) + 10.0;
      Units[I].Y := Integer(NextLcg(Seed) mod 236) + 10.0;
      Units[I].VX := ((Integer(NextLcg(Seed) mod 201) - 100) / 100.0) * 0.75;
      Units[I].VY := ((Integer(NextLcg(Seed) mod 201) - 100) / 100.0) * 0.75;
      Units[I].Radius := 5 + Integer(NextLcg(Seed) mod 5); { radius 5..9 }
    end;

    { Warm-up frames }
    for F := 1 to BENCH_WARMUP do
    begin
      Fow.ClearActiveVisionToExplored;
      for I := 0 to BENCH_UNITS - 1 do
      begin
        Units[I].X := Units[I].X + Units[I].VX;
        Units[I].Y := Units[I].Y + Units[I].VY;
        if (Units[I].X < 8.0) or (Units[I].X > 247.0) then Units[I].VX := -Units[I].VX;
        if (Units[I].Y < 8.0) or (Units[I].Y > 247.0) then Units[I].VY := -Units[I].VY;
        Fow.RevealCircle(Round(Units[I].X), Round(Units[I].Y), Units[I].Radius);
      end;
      Fow.StepSmoothFade(1.0 / 60.0);
      Fow.ClearDirtyRect;
    end;

    SumMs := 0.0;
    MinMs := 1.0e9;
    MaxMs := 0.0;
    DirtySumPct := 0.0;

    for F := 1 to BENCH_FRAMES do
    begin
      for I := 0 to BENCH_UNITS - 1 do
      begin
        Units[I].X := Units[I].X + Units[I].VX;
        Units[I].Y := Units[I].Y + Units[I].VY;
        if (Units[I].X < 8.0) or (Units[I].X > 247.0) then Units[I].VX := -Units[I].VX;
        if (Units[I].Y < 8.0) or (Units[I].Y > 247.0) then Units[I].VY := -Units[I].VY;
      end;

      T0 := QueryQpcNow;
      Fow.ClearActiveVisionToExplored;
      for I := 0 to BENCH_UNITS - 1 do
        Fow.RevealCircle(Round(Units[I].X), Round(Units[I].Y), Units[I].Radius);
      Fow.StepSmoothFade(1.0 / 60.0);
      Fow.PackDirtySubRect(SubW, SubH);
      T1 := QueryQpcNow;

      FrameMs := QpcTicksToMs(T1 - T0, Freq);
      Stats := Fow.GetStats;
      DirtySumPct := DirtySumPct + Stats.DirtyPercent;
      Fow.ClearDirtyRect;

      SumMs := SumMs + FrameMs;
      if FrameMs < MinMs then MinMs := FrameMs;
      if FrameMs > MaxMs then MaxMs := FrameMs;
    end;

    Report.BenchAvgFrameMs := SumMs / BENCH_FRAMES;
    Report.BenchMinFrameMs := MinMs;
    Report.BenchMaxFrameMs := MaxMs;
    Report.BenchAvgDirtyPercent := DirtySumPct / BENCH_FRAMES;
    Report.BenchPassedTargetMs := Report.BenchAvgFrameMs < BENCH_TARGET_MS;

    RecordTest(
      'FoW 256x256 / 500-Unit Live Benchmark',
      Report.BenchPassedTargetMs,
      'avg=' + FormatFloatDot('%.4f', Report.BenchAvgFrameMs) + ' ms/frame ' +
      '(min=' + FormatFloatDot('%.4f', Report.BenchMinFrameMs) +
      ', max=' + FormatFloatDot('%.4f', Report.BenchMaxFrameMs) +
      ', target < 0.5000 ms, avg dirty=' + FormatFloatDot('%.1f', Report.BenchAvgDirtyPercent) + '%)'
    );
  finally
    Fow.Free;
  end;

  {--------------------------------------------------------------------------
    Part 2: TTerrainChunkCache Verification
   --------------------------------------------------------------------------}
  Terrain := TTerrainChunkCache.Create(512, 512, 16, 1.0, 1.0);
  try
    Report.TerrainChunksTotal := Terrain.TotalChunks;

    { Initial full build to establish clean baseline }
    Terrain.FlushAllDirtyChunks;

    { Test 7: 512x512 partitioning + 4-chunk corner border dirty propagation }
    Terrain.SetVertexHeight(16, 16, 4.5, tdpNormal);
    RecordTest(
      'Terrain 512x512 Partition & Border Halo Dirtying',
      (Terrain.ChunksX = 32) and (Terrain.ChunksZ = 32) and (Terrain.TotalChunks = 1024) and
      (Terrain.DirtyChunkCount = 4) and
      Terrain.GetChunkPtr(Terrain.GetChunkIndex(0, 0))^.Dirty and
      Terrain.GetChunkPtr(Terrain.GetChunkIndex(1, 0))^.Dirty and
      Terrain.GetChunkPtr(Terrain.GetChunkIndex(0, 1))^.Dirty and
      Terrain.GetChunkPtr(Terrain.GetChunkIndex(1, 1))^.Dirty and
      (not Terrain.GetChunkPtr(Terrain.GetChunkIndex(2, 2))^.Dirty),
      '32x32=1024 chunks; border vertex (16,16) dirtied exact 4 neighbor chunks'
    );

    { Clean those 4 chunks, then test crater deformation + budgeted queue }
    Terrain.FlushAllDirtyChunks;
    Terrain.ApplyCraterDeformation(128.0, 128.0, 10.0, 6.0, tdpHigh);

    { Dirty 36 additional chunks across map so total dirty = 40 }
    for I := 0 to 35 do
      Terrain.MarkChunkDirty(I mod 32, 20 + (I div 32), tdpNormal);

    { Test 8: Strict frame budget (MaxChunksPerFrame = 4) & normal/AABB accuracy }
    RebuiltNow := Terrain.ProcessRebuildQueue(4, 0.0);
    Report.TerrainBudgetedFrameMs := Terrain.LastFrameRebuildMs;
    TotalBudgetRebuilt := RebuiltNow;
    TerrainSumMs := Terrain.LastFrameRebuildMs;
    StepI := 1;
    while (Terrain.PendingQueueCount > 0) and (StepI < 30) do
    begin
      Inc(TotalBudgetRebuilt, Terrain.ProcessRebuildQueue(4, 0.0));
      TerrainSumMs := TerrainSumMs + Terrain.LastFrameRebuildMs;
      Inc(StepI);
    end;
    if TotalBudgetRebuilt > 0 then
      Report.TerrainAvgChunkRebuildMs := TerrainSumMs / TotalBudgetRebuilt;

    ChunkPtr := Terrain.GetChunkPtr(Terrain.GetChunkIndex(8, 8)); { contains (128,128) crater }
    NormalsOk := (ChunkPtr <> nil) and (ChunkPtr^.VertexCount = 289) and
                 (ChunkPtr^.IndexCount = 1536) and (ChunkPtr^.TriangleCount = 512) and
                 (ChunkPtr^.Bounds.MinY <= -5.9) and (ChunkPtr^.Bounds.MaxY >= -0.01);
    if NormalsOk then
    begin
      for VIdx := 0 to ChunkPtr^.VertexCount - 1 do
      begin
        NormLen := Sqrt(
          ChunkPtr^.Vertices[VIdx].NormX * ChunkPtr^.Vertices[VIdx].NormX +
          ChunkPtr^.Vertices[VIdx].NormY * ChunkPtr^.Vertices[VIdx].NormY +
          ChunkPtr^.Vertices[VIdx].NormZ * ChunkPtr^.Vertices[VIdx].NormZ
        );
        if Abs(NormLen - 1.0) > 1.0e-3 then
        begin
          NormalsOk := False;
          Break;
        end;
      end;
    end;

    RecordTest(
      'Terrain Budgeted Rebuild Queue & Crater AABB/Normals',
      (RebuiltNow = 4) and (TotalBudgetRebuilt = 40) and
      (Terrain.PendingQueueCount = 0) and (Terrain.DirtyChunkCount = 0) and NormalsOk,
      Format('Frame1=%d/4, drained %d chunks (%s ms/chunk, %s ms/4-chunk frame), 289 verts / 512 tris / unit normals',
             [RebuiltNow, TotalBudgetRebuilt,
              FormatFloatDot('%.4f', Report.TerrainAvgChunkRebuildMs),
              FormatFloatDot('%.4f', Report.TerrainBudgetedFrameMs)])
    );

    { Test 9: Priority scheduling + frustum culling (OrthoBox + ViewProj matrix) }
    Terrain.MarkChunkDirty(0, 0, tdpLow);
    Terrain.MarkChunkDirty(15, 15, tdpHigh);
    Terrain.ProcessRebuildQueue(1, 0.0);
    { High-priority chunk (15,15) must have been rebuilt while (0,0) remains dirty }
    Frustum := MakeOrthoBoxFrustum(0.0, 63.9, -100.0, 100.0, 0.0, 63.9);
    VisCount := Terrain.CullVisibleChunks(Frustum, VisIndices);

    { Also validate Gribb-Hartmann matrix extraction on an ortho box covering [0..32, -10..10, 0..32] }
    for I := 0 to 15 do OrthoM[I] := 0.0;
    { Ortho(0, 32, -10, 10, 0, 32) in column-major OpenGL:
      sx=2/32, tx=-1; sy=2/20, ty=0; sz=-2/32, tz=-1 (z in [0..32] mapped to [-1..1] via +2/32,-1) }
    OrthoM[0]  := 2.0 / 32.0;  OrthoM[12] := -1.0;
    OrthoM[5]  := 2.0 / 20.0;  OrthoM[13] :=  0.0;
    OrthoM[10] := 2.0 / 32.0;  OrthoM[14] := -1.0;
    OrthoM[15] := 1.0;
    Frustum := ExtractFrustumFromViewProj(OrthoM);

    RecordTest(
      'Terrain Priority Queue & Frustum Culling',
      (not Terrain.GetChunkPtr(Terrain.GetChunkIndex(15, 15))^.Dirty) and
      Terrain.GetChunkPtr(Terrain.GetChunkIndex(0, 0))^.Dirty and
      (VisCount = 16) and (Length(VisIndices) = 16) and
      AABBIntersectsFrustum(Terrain.GetChunkPtr(Terrain.GetChunkIndex(0, 0))^.Bounds, Frustum) and
      (not AABBIntersectsFrustum(Terrain.GetChunkPtr(Terrain.GetChunkIndex(20, 20))^.Bounds, Frustum)),
      Format('tdpHigh preempted tdpLow; frustum kept %d/1024 chunks (98.4%% culled)', [VisCount])
    );
  finally
    Terrain.Free;
  end;

  { Test 10: Non-multiple-of-16 map dimensions (50x35) }
  TerrainSmall := TTerrainChunkCache.Create(50, 35, 16, 2.0, 2.0);
  try
    TerrainSmall.ApplyFlattenRect(45, 30, 49, 34, 3.0, tdpNormal);
    RebuiltNow := TerrainSmall.FlushAllDirtyChunks;
    ChunkPtr := TerrainSmall.GetChunkPtr(TerrainSmall.GetChunkIndex(3, 2));
    RecordTest(
      'Terrain Non-Multiple-of-16 Edge Chunks',
      (TerrainSmall.ChunksX = 4) and (TerrainSmall.ChunksZ = 3) and
      (TerrainSmall.TotalChunks = 12) and (RebuiltNow = 12) and
      (ChunkPtr <> nil) and (ChunkPtr^.TileCountX = 2) and (ChunkPtr^.TileCountZ = 3) and
      (ChunkPtr^.VertexCount = 12) and (ChunkPtr^.TriangleCount = 12) and
      (Abs(ChunkPtr^.Bounds.MaxY - 3.0) < 1.0e-4),
      '50x35 map -> 4x3 chunks; corner edge chunk is 2x3 tiles (12 verts, 12 tris)'
    );
  finally
    TerrainSmall.Free;
  end;

  Report.TestsPassed := PassCount;
  Report.TestsTotal := TotalCount;
  Report.AllPassed := (PassCount = TotalCount) and (TotalCount > 0);
  Lines := Lines + Format('Result: %d/%d tests passed.', [PassCount, TotalCount]) + #13#10;
  Report.Summary := Lines;
  Result := Report.AllPassed;
end;

function RunFastFowTerrainSelfTest: Boolean;
var
  Rep: TFastFowTerrainSelfTestReport;
begin
  Result := RunFastFowTerrainSelfTest(Rep);
end;

end.
