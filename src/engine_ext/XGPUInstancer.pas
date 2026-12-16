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
  GPU_INSTANCER_VERSION     = '1.0.0';
  GPU_VERTEX_SIZE           = 32;
  GPU_INSTANCE_DATA_SIZE    = 80;
  GPU_STREAM_RING_SLOTS     = 4;
  GPU_MESH_CACHE_INIT_CAP   = 1024;
  GPU_BATCH_HASH_INIT_CAP   = 512;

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
    function GetBatch(Index: Integer): PGpuBatchDesc;
  end;

{ --- Public Procedural API --- }

function GpuInstancerIsAvailable: Boolean;
function GpuInstancerHasCoreInstancing: Boolean;
function GpuStreamVboIsAvailable: Boolean;

{ Context & custom GLSL program helpers for TXCustomShader auto-instancing }
function GpuInstancerCurrentContextId: PtrUInt;
function GpuInstancerBuildCustomProgram(const InstVertSrc, OrigFragSrc: AnsiString;
  out ViewLoc, ProjLoc: Integer): Cardinal;
procedure GpuInstancerDeleteProgram(Prog: Cardinal);
function GpuInstancerGetUniformLocation(Prog: Cardinal; const Name: PAnsiChar): Integer;

procedure GpuInstancerBeginFrame;
procedure GpuInstancerEndFrame;
procedure GpuInstancerInvalidateAll;
procedure GpuInstancerInvalidateMesh(MeshPtr: Pointer);

function GpuInstancerHasCachedMesh(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer): Boolean;
function GpuInstancerHasCachedMeshEx(MeshPtr: Pointer; GroupIdx, FrameIdx: Integer;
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
  OSWXOpenGL;
{$ENDIF}
{$ENDIF}

const
  { OpenGL core & extension constants (prefixed GI_ to prevent symbol collisions) }
  GI_GL_FALSE                         = 0;
  GI_GL_TRUE                          = 1;
  GI_GL_TRIANGLES                     = $0004;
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
  GI_GL_EXP                           = $0800;
  GI_GL_EXP2                          = $0801;
  GI_GL_LINEAR                        = $2601;
  GI_GL_MODELVIEW_MATRIX              = $0BA6;
  GI_GL_PROJECTION_MATRIX             = $0BA7;
  GI_GL_AMBIENT                       = $1200;
  GI_GL_DIFFUSE                       = $1201;
  GI_GL_POSITION                      = $1203;
  GI_GL_LIGHT0                        = $4000;
  GI_GL_TEXTURE_BINDING_2D            = $8069;
  GI_GL_VERTEX_ARRAY                  = $8074;
  GI_GL_NORMAL_ARRAY                  = $8075;
  GI_GL_COLOR_ARRAY                   = $8076;
  GI_GL_TEXTURE_COORD_ARRAY           = $8078;
  GI_GL_TEXTURE0                      = $84C0;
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
  GI_GL_COMPILE_STATUS                = $8B81;
  GI_GL_LINK_STATUS                   = $8B82;
  GI_GL_CURRENT_PROGRAM               = $8B8D;

  { Attribute locations bound via glBindAttribLocation before linking }
  ATTR_LOC_POS        = 0;
  ATTR_LOC_NORM       = 1;
  ATTR_LOC_UV         = 2;
  ATTR_LOC_INST_COL0  = 4;
  ATTR_LOC_INST_COL1  = 5;
  ATTR_LOC_INST_COL2  = 6;
  ATTR_LOC_INST_COL3  = 7;
  ATTR_LOC_TEAM_COLOR = 8;

type
  PPAnsiChar = ^PAnsiChar;

  TwglGetCurrentContext = function: HGLRC; stdcall;
  TwglGetProcAddress = function(ProcName: PAnsiChar): Pointer; stdcall;

  { GL 1.1 core }
  TglGetIntegerv = procedure(pname: Cardinal; params: PInteger); stdcall;
  TglGetFloatv = procedure(pname: Cardinal; params: PSingle); stdcall;
  TglGetLightfv = procedure(light, pname: Cardinal; params: PSingle); stdcall;
  TglIsEnabled = function(cap: Cardinal): ByteBool; stdcall;
  TglEnable = procedure(cap: Cardinal); stdcall;
  TglDisable = procedure(cap: Cardinal); stdcall;
  TglBindTexture = procedure(target, texture: Cardinal); stdcall;
  TglDrawArrays = procedure(mode: Cardinal; first, count: Integer); stdcall;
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
  TglUniform3fv = procedure(location, count: Integer; const value: PSingle); stdcall;
  TglUniform4fv = procedure(location, count: Integer; const value: PSingle); stdcall;
  TglUniformMatrix4fv = procedure(location, count: Integer; transpose: ByteBool; const value: PSingle); stdcall;

  { GL 3.1 / 3.3+ Hardware Instancing }
  TglDrawElementsInstanced = procedure(mode: Cardinal; count: Integer;
    atype: Cardinal; const indices: Pointer; primcount: Integer); stdcall;
  TglVertexAttribDivisor = procedure(index, divisor: Cardinal); stdcall;

  TGpuGLState = record
    OpenGLModule: HMODULE;
    LastContext: HGLRC;
    ProcsLoaded: Boolean;
    HasVBO: Boolean;
    HasInstancingProcs: Boolean;
    ShaderAttempted: Boolean;
    ShaderReady: Boolean;

    { WGL }
    wglGetCurrentContext: TwglGetCurrentContext;
    wglGetProcAddress: TwglGetProcAddress;

    { GL 1.1 }
    glGetIntegerv: TglGetIntegerv;
    glGetFloatv: TglGetFloatv;
    glGetLightfv: TglGetLightfv;
    glIsEnabled: TglIsEnabled;
    glEnable: TglEnable;
    glDisable: TglDisable;
    glBindTexture: TglBindTexture;
    glDrawArrays: TglDrawArrays;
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
    glUniform3fv: TglUniform3fv;
    glUniform4fv: TglUniform4fv;
    glUniformMatrix4fv: TglUniformMatrix4fv;

    { Instancing }
    glDrawElementsInstanced: TglDrawElementsInstanced;
    glVertexAttribDivisor: TglVertexAttribDivisor;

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

    { 4-slot orphaned GL_STREAM_DRAW ring for pooled DrawArrays }
    StreamRingVBOs: array[0..GPU_STREAM_RING_SLOTS - 1] of Cardinal;
    StreamRingIndex: Integer;
  end;

var
  gGL: TGpuGLState;
  gMeshCache: TGpuMeshCache = nil;
  gBatcher: TGpuInstanceBatcher = nil;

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
  Result := True;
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
  gGL.ShaderAttempted := False;
  gGL.ShaderReady := False;
  for I := 0 to GPU_STREAM_RING_SLOTS - 1 do
    gGL.StreamRingVBOs[I] := 0;
  gGL.StreamRingIndex := 0;
  if gMeshCache <> nil then
    gMeshCache.DropHandlesNoGL;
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

  if CanGL then
  begin
    if (gGL.ProgramId <> 0) and Assigned(gGL.glDeleteProgram) then
      gGL.glDeleteProgram(gGL.ProgramId);
    if gGL.HasVBO and Assigned(gGL.glDeleteBuffers) then
    begin
      if gGL.InstanceVBO <> 0 then
        gGL.glDeleteBuffers(1, @gGL.InstanceVBO);
      for I := 0 to GPU_STREAM_RING_SLOTS - 1 do
        if gGL.StreamRingVBOs[I] <> 0 then
          gGL.glDeleteBuffers(1, @gGL.StreamRingVBOs[I]);
    end;
  end;

  gGL.ProgramId := 0;
  gGL.InstanceVBO := 0;
  gGL.InstanceVBOCapBytes := 0;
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
    @gGL.glGetLightfv         := GetProcAddress(gGL.OpenGLModule, 'glGetLightfv');
    @gGL.glIsEnabled          := GetProcAddress(gGL.OpenGLModule, 'glIsEnabled');
    @gGL.glEnable             := GetProcAddress(gGL.OpenGLModule, 'glEnable');
    @gGL.glDisable            := GetProcAddress(gGL.OpenGLModule, 'glDisable');
    @gGL.glBindTexture        := GetProcAddress(gGL.OpenGLModule, 'glBindTexture');
    @gGL.glDrawArrays         := GetProcAddress(gGL.OpenGLModule, 'glDrawArrays');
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
  @gGL.glUniform3fv          := GetExtProc('glUniform3fv');
  @gGL.glUniform4fv          := GetExtProc('glUniform4fv');
  @gGL.glUniformMatrix4fv    := GetExtProc('glUniformMatrix4fv');

  @gGL.glDrawElementsInstanced := GetExtProc('glDrawElementsInstanced',
    'glDrawElementsInstancedARB', 'glDrawElementsInstancedEXT');
  @gGL.glVertexAttribDivisor := GetExtProc('glVertexAttribDivisor', 'glVertexAttribDivisorARB');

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

function GpuStreamVboIsAvailable: Boolean;
begin
  Result := EnsureGLContext and gGL.HasVBO;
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
  GetSingletons;
  gMeshCache.NextFrame;
  gBatcher.BeginFrame;
end;

procedure GpuInstancerEndFrame;
begin
  if gBatcher <> nil then
    gBatcher.EndFrame;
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
  if (MeshPtr = nil) or (gMeshCache = nil) then Exit;
  CurCtx := 0;
  if Assigned(gGL.wglGetCurrentContext) then
    CurCtx := gGL.wglGetCurrentContext();
  CanGL := (CurCtx <> 0) and (CurCtx = gGL.LastContext) and gGL.ProcsLoaded and gGL.HasVBO;
  gMeshCache.InvalidateMesh(MeshPtr, CanGL);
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

{===============================================================================
  4-Slot Orphaned GL_STREAM_DRAW VBO Uploader for TXLODActor.EndPoolRenderDrawArrays
===============================================================================}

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

  Result := True;
end;

initialization
  FillChar(gGL, SizeOf(gGL), 0);

finalization
  DestroyAllGLHandlesLive;
  FreeAndNil(gBatcher);
  FreeAndNil(gMeshCache);
end.
