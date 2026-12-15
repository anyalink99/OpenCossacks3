unit XFastBoot;

{===============================================================================
  Cossacks 3 Engine Extension: Instant Startup, Persistent Index Cache &
  Parallel Background Asset Preloader (FastBoot)
  File: src/engine_ext/XFastBoot.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Dependencies:
    - Standard RTL only (Windows, SysUtils, Classes, SyncObjs, IniFiles)
      with zero LCL/VCL or external DLL imports.

  Design Highlights:
    1. [FastBoot] INI Configuration (TFastBootConfig):
       Enabled, SkipHelloScreen, ParallelPakScan, PreloadThreads (0 = auto,
       clamped to 1..8), UsePersistentIndexCache, CacheFilePath,
       WarmupCriticalAssets, plus byte caps and critical asset glob patterns.
    2. Persistent Binary Virtual File & .pak Index Cache (TBootIndexCache):
       - Serializes normalized virtual file entries (loose data/ trees, mod
         override folders, and Cossacks 3 PACK/PACZ .pak archives including
         16-byte XOR table decryption) into a single compact binary file with
         magic 'C3BC', format version, and IEEE 802.3 CRC32 integrity check.
       - Flat contiguous string pool + packed entry table -> loads 50,000+
         entries in < 10 ms with zero per-entry heap allocations and O(1)
         open-addressing hash lookup.
       - Validates every .pak archive (mtime + filesize) and watched directory
         (mtime + new .pak detection) on warm load, automatically invalidating
         stale entries when any archive or mod folder changes.
       - Supports multi-threaded parallel .pak header scanning on cold start.
    3. Parallel Background Asset Preloader (TParallelAssetPreloader):
       - Multi-threaded TThread worker pool with lock-free atomic work claiming
         (InterlockedIncrement) and per-worker .pak file handle caching.
       - Pre-reads critical startup assets (UI textures, fonts, cursors,
         .script files, shaders) concurrently while Window/OpenGL/Audio init
         runs on the main thread, ready to drain directly into XAssetCache.
    4. Startup Phase Telemetry (TBootTimingReport & TBootTelemetryTracker):
       - High-resolution QueryPerformanceCounter instrumentation for
         WindowMs, OpenGLMs, PakIndexMs, ScriptCompileMs, AudioMs, and
         TotalToMenuMs.
    5. Built-in Live Verification & Benchmark Suite (RunFastBootSelfTest):
       - Verifies 50,000-entry binary cache save/load speed, real .pak + mod
         priority indexing, stale-mtime/size invalidation, CRC32 corruption
         rejection, and live parallel vs sequential preload benchmark over a
         synthetic 500-file tree.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, Classes, SyncObjs, IniFiles;

const
  cFastBootVersion               = '1.0.0';
  cFastBootIniSection            = 'FastBoot';
  cFastBootDefaultCachePath      = '.local\boot_index_cache.bin';
  cFastBootMaxThreads            = 8;

  cFastBootCacheMagic0           = AnsiChar('C');
  cFastBootCacheMagic1           = AnsiChar('3');
  cFastBootCacheMagic2           = AnsiChar('B');
  cFastBootCacheMagic3           = AnsiChar('C');
  cFastBootCacheFormatVersion    = LongWord(1);

  cFastBootDefaultMaxPreloadBytes       : Int64 = Int64(128) * 1024 * 1024; { 128 MiB }
  cFastBootDefaultMaxSinglePreloadBytes : Int64 = Int64(16) * 1024 * 1024;  { 16 MiB }
  cFastBootDefaultCriticalPatterns      =
    'data\gui\*,data\fonts\*,data\cursors\*,data\shaders\*,data\scripts\*.script,*.fnt,*.cur,*.glsl,*.vert,*.frag';

  { Virtual index entry bit flags }
  cBootEntryFlagEncrypted   = LongWord($00000001);
  cBootEntryFlagCompressed  = LongWord($00000002);
  cBootEntryFlagLooseFile   = LongWord($00000004);
  cBootEntryFlagModOverride = LongWord($00000008);
  cBootEntryFlagInvalidated = LongWord($80000000);

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(PtrUInt)}
  PtrUInt = Cardinal;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = LongInt;
      {$IFEND}
    {$ELSE}
  PtrUInt = Cardinal;
  PtrInt = LongInt;
    {$ENDIF}
  {$ENDIF}

  TBootIndexArray = array of Integer;

  { [FastBoot] configuration record }
  TFastBootConfig = record
    Enabled: Boolean;
    SkipHelloScreen: Boolean;
    ParallelPakScan: Boolean;
    PreloadThreads: Integer;           { 0 = auto (logical CPU count, max 8) }
    UsePersistentIndexCache: Boolean;
    CacheFilePath: AnsiString;
    WarmupCriticalAssets: Boolean;
    MaxPreloadBytes: Int64;
    MaxSinglePreloadBytes: Int64;
    CriticalAssetPatterns: AnsiString;
  end;

  { Kind of indexed VFS source }
  TBootSourceKind = (
    bskLooseDir   = 0,  { Loose root directory such as data\ }
    bskPakArchive = 1,  { Cossacks 3 PACK/PACZ .pak archive }
    bskModDir     = 2,  { Mod override directory }
    bskWatchedDir = 3   { Directory watched for mtime / newly dropped .pak files }
  );

  { Binary cache load & validation status }
  TBootCacheLoadStatus = (
    bclsOk,
    bclsNotFound,
    bclsIoError,
    bclsBadMagic,
    bclsUnsupportedVersion,
    bclsCorruptCrc,
    bclsTruncated,
    bclsStaleSources
  );

  { On-disk binary header (44 bytes, packed) }
  TBootIndexFileHeader = packed record
    Magic: array[0..3] of AnsiChar;
    Version: LongWord;
    Flags: LongWord;
    PayloadSize: LongWord;
    PayloadCRC32: LongWord;
    SourceCount: LongWord;
    EntryCount: LongWord;
    StringPoolSize: LongWord;
    BuildTimestampUtc: Int64;
    Reserved: LongWord;
  end;

  { On-disk source descriptor (32 bytes, packed) }
  TBootIndexSourceRec = packed record
    PathOffset: LongWord;
    PathLen: LongWord;
    Kind: Byte;
    Encrypted: Byte;
    Reserved: Word;
    Priority: LongInt;
    FileSize: Int64;
    LastWriteTime: Int64;
  end;
  PBootIndexSourceRec = ^TBootIndexSourceRec;

  { On-disk virtual file entry descriptor (44 bytes, packed) }
  TBootIndexEntryRec = packed record
    VirtualPathOffset: LongWord;
    VirtualPathLen: LongWord;
    PathHash: LongWord;
    SourceIndex: LongInt;
    DataOffset: Int64;
    DataSize: Int64;
    Flags: LongWord;
    LastWriteTime: Int64;
  end;
  PBootIndexEntryRec = ^TBootIndexEntryRec;

  { Materialized source metadata view }
  TBootSourceInfo = record
    Index: Integer;
    SourcePath: AnsiString;
    Kind: TBootSourceKind;
    Encrypted: Boolean;
    Priority: LongInt;
    FileSize: Int64;
    LastWriteTime: Int64;
    Stale: Boolean;
  end;

  { Materialized virtual file entry view }
  TBootEntryInfo = record
    Index: Integer;
    VirtualPath: AnsiString;
    PathHash: LongWord;
    SourceIndex: Integer;
    SourcePath: AnsiString;
    SourceKind: TBootSourceKind;
    DataOffset: Int64;
    DataSize: Int64;
    Flags: LongWord;
    LastWriteTime: Int64;
  end;

  { Source validation diagnostic summary }
  TBootValidationSummary = record
    TotalSources: Integer;
    StaleSources: Integer;
    MissingSources: Integer;
    ChangedPakCount: Integer;
    NewPakFilesDetected: Integer;
    InvalidatedEntries: Integer;
    ValidationMs: Double;
  end;

  { Cold-scan statistics }
  TBootScanStats = record
    PakFilesScanned: Integer;
    DirectoriesScanned: Integer;
    EntriesIndexed: Integer;
    ScanMs: Double;
    UsedParallelScan: Boolean;
    WorkerThreads: Integer;
  end;

  { Persistent Binary Directory & .pak Index Cache }
  TBootIndexCache = class(TObject)
  private
    FSources: array of TBootIndexSourceRec;
    FSourceCount: Integer;
    FSourceStale: array of Boolean;

    FEntries: array of TBootIndexEntryRec;
    FEntryCount: Integer;
    FActiveEntryCount: Integer;

    FStringPool: array of Byte;
    FStringPoolSize: Integer;

    { Open-addressing hash table mapping normalized virtual path -> entry index (-1 = empty) }
    FHashSlots: array of LongInt;
    FHashMask: LongWord;
    FHashDirty: Boolean;

    FLastLoadMs: Double;
    FLastSaveMs: Double;
    FLastLoadStatus: TBootCacheLoadStatus;
    FLastValidation: TBootValidationSummary;

    function AppendStringToPool(const S: AnsiString; out Offset, Len: LongWord): Boolean;
    function ExtractPoolString(Offset, Len: LongWord): AnsiString;
    function PoolEqualsBytes(Offset, Len: LongWord; Data: PAnsiChar; DataLen: Integer): Boolean;
    procedure EnsureSourceCapacity(Needed: Integer);
    procedure EnsureEntryCapacity(Needed: Integer);
    procedure EnsureStringPoolCapacity(Needed: Integer);
    procedure InsertIntoHashSlot(EntryIdx: Integer);
    function HasNewPakInDirectory(const DirPath: AnsiString): Boolean;
    procedure ScanDirectoryRecursiveInternal(const DirPath, BaseDir, VirtualPrefix: AnsiString;
      SourceKind: TBootSourceKind; Priority: LongInt; var DirsScanned: Integer);
  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    procedure Reserve(ExpectedSources, ExpectedEntries, ExpectedStringBytes: Integer);

    { Direct index construction }
    function AddSource(const SourcePath: AnsiString; Kind: TBootSourceKind;
      Priority: LongInt; FileSize, LastWriteTime: Int64; Encrypted: Byte = 0): Integer;
    function AddEntry(const VirtualPath: AnsiString; SourceIndex: Integer;
      DataOffset, DataSize: Int64; Flags: LongWord; LastWriteTime: Int64): Integer;
    procedure RebuildHashIndex;

    { Filesystem & Cossacks 3 .pak scanning }
    function ScanDirectoryTree(const RootDir, VirtualPrefix: AnsiString;
      SourceKind: TBootSourceKind; Priority: LongInt): Integer;
    function ScanPakFile(const PakPath: AnsiString; Priority: LongInt = 0): Integer;
    function ScanGameRoot(const GameRootDir: AnsiString;
      const ModDirs: array of AnsiString;
      ParallelPakScan: Boolean = True; ThreadCount: Integer = 0): TBootScanStats;

    { Persistent binary serialization ('C3BC' + version + CRC32) }
    function SaveToFile(const CachePath: AnsiString): Boolean;
    function LoadFromFile(const CachePath: AnsiString;
      ValidateStamps: Boolean = True;
      ValidateLooseFiles: Boolean = False): TBootCacheLoadStatus;

    { Stale-entry detection & granular invalidation }
    function ValidateSources(ValidateLooseFiles: Boolean = False): TBootValidationSummary;
    function InvalidateSource(SourceIndex: Integer): Integer;

    { O(1) lookup & query helpers }
    function FindEntryIndex(const VirtualPath: AnsiString): Integer;
    function Contains(const VirtualPath: AnsiString): Boolean;
    function TryGetEntry(const VirtualPath: AnsiString; out Info: TBootEntryInfo): Boolean;
    function GetEntryInfo(EntryIndex: Integer; out Info: TBootEntryInfo): Boolean;
    function GetEntryPath(EntryIndex: Integer): AnsiString;
    function GetSourceInfo(SourceIndex: Integer; out Info: TBootSourceInfo): Boolean;
    function ResolveDiskPath(EntryIndex: Integer): AnsiString;
    function CollectMatchingEntries(const PatternsCSV: AnsiString;
      MaxTotalBytes, MaxSingleFileBytes: Int64; out Indices: TBootIndexArray): Integer;

    property SourceCount: Integer read FSourceCount;
    property EntryCount: Integer read FEntryCount;
    property ActiveEntryCount: Integer read FActiveEntryCount;
    property LastLoadMs: Double read FLastLoadMs;
    property LastSaveMs: Double read FLastSaveMs;
    property LastLoadStatus: TBootCacheLoadStatus read FLastLoadStatus;
    property LastValidation: TBootValidationSummary read FLastValidation;
  end;

  { Single preload request (loose file or .pak slice) }
  TPreloadTask = record
    VirtualPath: AnsiString;
    DiskPath: AnsiString;
    DataOffset: Int64;
    DataSize: Int64;
    Flags: LongWord;
    SourceTimestamp: Int64;
  end;
  TPreloadTaskArray = array of TPreloadTask;

  { Preloaded in-memory asset buffer (ready to feed XAssetCache.Put) }
  TPreloadedAsset = record
    VirtualPath: AnsiString;
    DiskPath: AnsiString;
    Data: Pointer;
    Size: Int64;
    SourceTimestamp: Int64;
    Flags: LongWord;
    Success: Boolean;
    ErrorCode: LongWord;
    LoadTimeUs: Double;
  end;
  TPreloadedAssetArray = array of TPreloadedAsset;

  { Preload batch telemetry }
  TPreloadStats = record
    RequestedCount: Integer;
    LoadedCount: Integer;
    FailedCount: Integer;
    SkippedCount: Integer;
    TotalBytesLoaded: Int64;
    WorkerThreads: Integer;
    WallTimeMs: Double;
    SumWorkerTimeMs: Double;
    ThroughputMBPerSec: Double;
  end;

  { Callback to feed preloaded buffers into XAssetCache or custom VFS consumer }
  TFastBootAssetSink = procedure(const VirtualPath: AnsiString; Data: Pointer;
    Size: Int64; SourceTimestamp: Int64; UserData: Pointer);

  TParallelAssetPreloader = class;

  { Worker thread claiming preload tasks via atomic InterlockedIncrement }
  TPreloadWorkerThread = class(TThread)
  private
    FOwner: TParallelAssetPreloader;
  protected
    procedure Execute; override;
  public
    constructor Create(AOwner: TParallelAssetPreloader);
  end;

  { Multi-threaded background startup asset preloader }
  TParallelAssetPreloader = class(TObject)
  private
    FThreadCount: Integer;
    FTasks: TPreloadTaskArray;
    FResults: TPreloadedAssetArray;
    FWorkers: array of TPreloadWorkerThread;
    FNextTaskIndex: LongInt;
    FActiveWorkers: LongInt;
    FCancelFlag: LongInt;
    FRunning: Boolean;
    FDoneEvent: THandle;
    FStartTick: Int64;
    FEndTick: Int64;
    FStats: TPreloadStats;
    FLookupLock: TCriticalSection;

    procedure FreeResultBuffers;
    procedure FreeWorkers;
    procedure FinalizeStats(UsedThreads: Integer);
    function ExecuteSingleTask(const Task: TPreloadTask; var OutAsset: TPreloadedAsset;
      var CachedPakPath: AnsiString; var CachedPakHandle: THandle): Boolean;
  public
    constructor Create(ThreadCount: Integer = 0);
    destructor Destroy; override;

    procedure Clear;
    function StartAsync(const Tasks: TPreloadTaskArray): Boolean;
    function StartFromIndexAsync(IndexCache: TBootIndexCache;
      const PatternsCSV: AnsiString;
      MaxTotalBytes: Int64 = 134217728;
      MaxSingleBytes: Int64 = 16777216): Integer;
    function PreloadSync(const Tasks: TPreloadTaskArray): TPreloadStats;
    function PreloadSequential(const Tasks: TPreloadTaskArray): TPreloadStats;
    function WaitForCompletion(TimeoutMs: Cardinal = INFINITE): Boolean;
    procedure Cancel;
    function IsRunning: Boolean;

    function GetStats: TPreloadStats;
    function GetResultCount: Integer;
    function GetResult(Index: Integer; out Asset: TPreloadedAsset): Boolean;
    function TryFindAsset(const VirtualPath: AnsiString; out Asset: TPreloadedAsset): Boolean;
    function DrainToSink(Sink: TFastBootAssetSink; UserData: Pointer = nil;
      FreeBuffersAfterDrain: Boolean = True): Integer;

    property ThreadCount: Integer read FThreadCount;
  end;

  { Startup phase identifiers }
  TBootPhase = (
    bpWindow,
    bpOpenGL,
    bpPakIndex,
    bpScriptCompile,
    bpAudio,
    bpCacheLoad,
    bpPreloadWait
  );

  { Per-phase startup timing telemetry }
  TBootTimingReport = record
    WindowMs: Double;
    OpenGLMs: Double;
    PakIndexMs: Double;
    ScriptCompileMs: Double;
    AudioMs: Double;
    TotalToMenuMs: Double;
    CacheLoadMs: Double;
    PreloadWaitMs: Double;
    PreloadWorkerWallMs: Double;
    PreloadFilesLoaded: Integer;
    PreloadBytesLoaded: Int64;
    IndexedEntries: Integer;
    UsedWarmCache: Boolean;
    SkippedHelloScreen: Boolean;
  end;

  { High-resolution QPC startup phase profiler }
  TBootTelemetryTracker = class(TObject)
  private
    FBootStartTick: Int64;
    FMenuReadyTick: Int64;
    FPhaseStartTicks: array[TBootPhase] of Int64;
    FPhaseAccumMs: array[TBootPhase] of Double;
    FPhaseActive: array[TBootPhase] of Boolean;
    FIndexedEntries: Integer;
    FPreloadFilesLoaded: Integer;
    FPreloadBytesLoaded: Int64;
    FPreloadWorkerWallMs: Double;
    FUsedWarmCache: Boolean;
    FSkippedHelloScreen: Boolean;
  public
    constructor Create;
    procedure Reset;
    procedure BeginBoot;
    procedure BeginPhase(Phase: TBootPhase);
    procedure EndPhase(Phase: TBootPhase);
    procedure RecordPhaseMs(Phase: TBootPhase; ElapsedMs: Double);
    procedure MarkMenuReady;
    procedure SetBootMetadata(IndexedEntries, PreloadFiles: Integer;
      PreloadBytes: Int64; PreloadWallMs: Double;
      UsedWarmCache, SkippedHelloScreen: Boolean);
    function GetReport: TBootTimingReport;
  end;

  { Unified FastBoot startup orchestrator }
  TFastBootManager = class(TObject)
  private
    FConfig: TFastBootConfig;
    FIndexCache: TBootIndexCache;
    FPreloader: TParallelAssetPreloader;
    FTelemetry: TBootTelemetryTracker;
    FUsedWarmCache: Boolean;
  public
    constructor Create; overload;
    constructor Create(const Config: TFastBootConfig); overload;
    destructor Destroy; override;

    procedure ApplyConfig(const Config: TFastBootConfig);
    function GetConfig: TFastBootConfig;
    function ShouldSkipHelloScreen: Boolean;

    function InitializeIndex(const GameRootDir: AnsiString;
      const ModDirs: array of AnsiString): Boolean;
    function StartCriticalAssetWarmupAsync: Integer;
    function FinishWarmupAndDrain(Sink: TFastBootAssetSink;
      UserData: Pointer = nil): Integer;
    function GetTimingReport: TBootTimingReport;

    property IndexCache: TBootIndexCache read FIndexCache;
    property Preloader: TParallelAssetPreloader read FPreloader;
    property Telemetry: TBootTelemetryTracker read FTelemetry;
    property UsedWarmCache: Boolean read FUsedWarmCache;
  end;

  { Live self-test & benchmark report }
  TFastBootSelfTestReport = record
    Passed: Boolean;
    TestsPassed: Integer;
    TestsFailed: Integer;
    FailureMessage: AnsiString;
    EntryCount50k: Integer;
    Cache50kSaveMs: Double;
    Cache50kLoadMs: Double;
    Cache50kSizeBytes: Int64;
    BenchFileCount: Integer;
    BenchTotalBytes: Int64;
    BenchThreads: Integer;
    BenchSequentialMs: Double;
    BenchParallelMs: Double;
    BenchSpeedup: Double;
    BenchSequentialMBps: Double;
    BenchParallelMBps: Double;
    BenchAsyncOverlapMs: Double;
    StaleInvalidationVerified: Boolean;
    CrcCorruptionRejected: Boolean;
    SummaryText: AnsiString;
  end;

{ Configuration & INI helpers }
function DefaultFastBootConfig: TFastBootConfig;
function GetLogicalCPUCount: Integer;
function ResolvePreloadThreadCount(ConfiguredThreads: Integer): Integer;
function LoadFastBootConfigFromIni(const IniPath: AnsiString;
  const Section: AnsiString = cFastBootIniSection): TFastBootConfig;
procedure SaveFastBootConfigToIni(const IniPath: AnsiString;
  const Config: TFastBootConfig;
  const Section: AnsiString = cFastBootIniSection);

{ Path normalization, hashing, glob matching, CRC32 & PAK XOR helpers }
function NormalizeBootVirtualPath(const Path: AnsiString): AnsiString;
function HashBootBytes(Data: PAnsiChar; Len: Integer): LongWord;
function HashBootPath(const NormalizedPath: AnsiString): LongWord;
function ComputeBootCRC32(Data: Pointer; Size: LongWord; Seed: LongWord = 0): LongWord;
procedure FastBootXorPakBuffer(var Buffer; Offset, Count: Int64);
function MatchBootWildcard(const Text, Pattern: AnsiString): Boolean;
function MatchBootPatternList(const NormalizedPath, PatternsCSV: AnsiString): Boolean;

{ Formatting & synthetic .pak archive builder }
function FormatBootTimingReport(const Report: TBootTimingReport): AnsiString;
function WriteSyntheticPakFile(const PakPath: AnsiString;
  const VirtualPaths: array of AnsiString;
  const Payloads: array of AnsiString;
  Encrypted: Boolean): Boolean;

{ Global FastBoot singleton lifecycle }
function GlobalFastBoot: TFastBootManager;
function InitGlobalFastBoot(const Config: TFastBootConfig): TFastBootManager; overload;
function InitGlobalFastBoot(const IniPath: AnsiString): TFastBootManager; overload;
procedure ShutdownGlobalFastBoot;

{ Live verification & 500-file parallel-vs-sequential benchmark }
function RunFastBootSelfTest(const TempWorkDir: AnsiString;
  out Report: TFastBootSelfTestReport): Boolean;

implementation

type
  { Cossacks 3 PACK/PACZ binary headers (exact match with OSWPak.pas) }
  TC3PakHeader = packed record
    Signature: array[0..3] of AnsiChar;
    Encrypted: LongInt;
    TableOffset: Int64;
    EntryCount: Int64;
  end;

  TC3PakFileHeader = packed record
    Offset: Int64;
    Size: Int64;
    NameLength: LongInt;
    Flags: LongInt;
  end;

  { Per-pak result record for parallel cold scanning }
  TPakScanEntryTemp = record
    VirtualPath: AnsiString;
    DataOffset: Int64;
    DataSize: Int64;
    Flags: LongWord;
  end;

  TPakScanJob = record
    PakPath: AnsiString;
    Priority: LongInt;
    FileSize: Int64;
    LastWriteTime: Int64;
    Encrypted: Byte;
    Success: Boolean;
    Entries: array of TPakScanEntryTemp;
  end;
  PPakScanJobArray = ^TPakScanJobArray;
  TPakScanJobArray = array of TPakScanJob;

  TPakScanWorker = class(TThread)
  private
    FJobs: PPakScanJobArray;
    FJobCount: Integer;
    FNextJobIdx: PLongInt;
  protected
    procedure Execute; override;
  public
    constructor Create(AJobs: PPakScanJobArray; AJobCount: Integer; ANextJobIdx: PLongInt);
  end;

const
  { Exact 16-byte XOR key used by Cossacks 3 OSWPak.pas }
  cC3PakXorKey: array[0..15] of Byte = (
    $98, $83, $84, $8E, $82, $9F, $83, $92,
    $9E, $83, $82, $9A, $8F, $84, $9F, $89
  );

  cFnv1aOffsetBasis = LongWord($811C9DC5);
  cFnv1aPrime       = LongWord($01000193);

  cInvalidSetFilePointer = DWORD($FFFFFFFF);
  cFileWriteAttributes   = DWORD($00000100);

var
  GCRC32Table: array[0..7, 0..255] of LongWord;
  GCRC32Initialized: Boolean = False;
  GGlobalFastBoot: TFastBootManager = nil;

{===============================================================================
  Internal Low-Level Helpers (Timer, CRC32, File Attributes, Win32 I/O)
===============================================================================}

function QpcNow: Int64;
begin
  if not QueryPerformanceCounter(Result) then
    Result := 0;
end;

function QpcElapsedMs(StartTick, EndTick: Int64): Double;
var
  Freq: Int64;
  DeltaF, FreqF: Double;
begin
  Result := 0.0;
  if (EndTick > StartTick) and QueryPerformanceFrequency(Freq) and (Freq > 0) then
  begin
    DeltaF := EndTick - StartTick;
    FreqF := Freq;
    Result := (DeltaF * 1000.0) / FreqF;
  end;
end;

function QpcElapsedUs(StartTick, EndTick: Int64): Double;
var
  Freq: Int64;
  DeltaF, FreqF: Double;
begin
  Result := 0.0;
  if (EndTick > StartTick) and QueryPerformanceFrequency(Freq) and (Freq > 0) then
  begin
    DeltaF := EndTick - StartTick;
    FreqF := Freq;
    Result := (DeltaF * 1000000.0) / FreqF;
  end;
end;

procedure InitCRC32Table;
var
  I, J, K: LongWord;
  C: LongWord;
begin
  if GCRC32Initialized then
    Exit;
  for I := 0 to 255 do
  begin
    C := I;
    for J := 0 to 7 do
    begin
      if (C and 1) <> 0 then
        C := (C shr 1) xor LongWord($EDB88320)
      else
        C := C shr 1;
    end;
    GCRC32Table[0, I] := C;
  end;
  for I := 0 to 255 do
  begin
    C := GCRC32Table[0, I];
    for K := 1 to 7 do
    begin
      C := GCRC32Table[0, C and $FF] xor (C shr 8);
      GCRC32Table[K, I] := C;
    end;
  end;
  GCRC32Initialized := True;
end;

function ComputeBootCRC32(Data: Pointer; Size: LongWord; Seed: LongWord): LongWord;
type
  PLongWordLocal = ^LongWord;
var
  P: PByte;
  Rem, Lo4, Hi4: LongWord;
  C: LongWord;
begin
  if not GCRC32Initialized then
    InitCRC32Table;
  C := Seed xor LongWord($FFFFFFFF);
  if (Data <> nil) and (Size > 0) then
  begin
    P := PByte(Data);
    Rem := Size;
    while Rem >= 8 do
    begin
      Lo4 := C xor PLongWordLocal(P)^;
      Hi4 := PLongWordLocal(PtrUInt(P) + 4)^;
      C := GCRC32Table[7, Lo4 and $FF] xor
           GCRC32Table[6, (Lo4 shr 8) and $FF] xor
           GCRC32Table[5, (Lo4 shr 16) and $FF] xor
           GCRC32Table[4, Lo4 shr 24] xor
           GCRC32Table[3, Hi4 and $FF] xor
           GCRC32Table[2, (Hi4 shr 8) and $FF] xor
           GCRC32Table[1, (Hi4 shr 16) and $FF] xor
           GCRC32Table[0, Hi4 shr 24];
      Inc(P, 8);
      Dec(Rem, 8);
    end;
    while Rem > 0 do
    begin
      C := (C shr 8) xor GCRC32Table[0, (C xor LongWord(P^)) and $FF];
      Inc(P);
      Dec(Rem);
    end;
  end;
  Result := C xor LongWord($FFFFFFFF);
end;

procedure FastBootXorPakBuffer(var Buffer; Offset, Count: Int64);
var
  P: PByte;
  Remaining: Int64;
  CurOffset: Int64;
begin
  if Count <= 0 then
    Exit;
  P := @Buffer;
  Remaining := Count;
  CurOffset := Offset;
  while Remaining > 0 do
  begin
    P^ := P^ xor cC3PakXorKey[LongWord(CurOffset) and 15];
    Inc(P);
    Inc(CurOffset);
    Dec(Remaining);
  end;
end;

function FileTimeToInt64(const FT: TFileTime): Int64;
begin
  Result := (Int64(FT.dwHighDateTime) shl 32) or Int64(FT.dwLowDateTime);
end;

function GetUtcNowFileTimeInt64: Int64;
var
  FT: TFileTime;
begin
  GetSystemTimeAsFileTime(FT);
  Result := FileTimeToInt64(FT);
end;

function QueryFileStamp(const Path: AnsiString; out FileSize, LastWriteTime: Int64;
  out IsDirectory: Boolean): Boolean;
var
  AttrData: TWin32FileAttributeData;
  CleanPath: AnsiString;
begin
  Result := False;
  FileSize := 0;
  LastWriteTime := 0;
  IsDirectory := False;
  if Path = '' then
    Exit;

  CleanPath := Path;
  while (Length(CleanPath) > 3) and
        ((CleanPath[Length(CleanPath)] = '\') or (CleanPath[Length(CleanPath)] = '/')) do
    Delete(CleanPath, Length(CleanPath), 1);

  if GetFileAttributesExA(PAnsiChar(CleanPath), GetFileExInfoStandard, @AttrData) then
  begin
    IsDirectory := (AttrData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0;
    LastWriteTime := FileTimeToInt64(AttrData.ftLastWriteTime);
    if IsDirectory then
      FileSize := 0
    else
      FileSize := (Int64(AttrData.nFileSizeHigh) shl 32) or Int64(AttrData.nFileSizeLow);
    Result := True;
  end;
end;

function WinSeek64(Handle: THandle; Offset: Int64): Boolean;
var
  LoPart: LongInt;
  HiPart: LongInt;
  Res: DWORD;
begin
  LoPart := LongInt(Offset and $FFFFFFFF);
  HiPart := LongInt(Offset shr 32);
  Res := SetFilePointer(Handle, LoPart, @HiPart, FILE_BEGIN);
  Result := (Res <> cInvalidSetFilePointer) or (GetLastError = NO_ERROR);
end;

function WinReadExact(Handle: THandle; Dest: Pointer; Size: Int64): Boolean;
var
  Remaining: Int64;
  Chunk: DWORD;
  BytesRead: DWORD;
  Cur: PByte;
begin
  Result := True;
  if Size <= 0 then
    Exit;
  if Dest = nil then
  begin
    Result := False;
    Exit;
  end;

  Cur := PByte(Dest);
  Remaining := Size;
  while Remaining > 0 do
  begin
    if Remaining > $40000000 then
      Chunk := $40000000
    else
      Chunk := DWORD(Remaining);
    BytesRead := 0;
    if (not ReadFile(Handle, Cur^, Chunk, BytesRead, nil)) or (BytesRead = 0) then
    begin
      Result := False;
      Exit;
    end;
    Inc(Cur, BytesRead);
    Dec(Remaining, BytesRead);
  end;
end;

function WinWriteExact(Handle: THandle; Src: Pointer; Size: Int64): Boolean;
var
  Remaining: Int64;
  Chunk: DWORD;
  BytesWritten: DWORD;
  Cur: PByte;
begin
  Result := True;
  if Size <= 0 then
    Exit;
  if Src = nil then
  begin
    Result := False;
    Exit;
  end;

  Cur := PByte(Src);
  Remaining := Size;
  while Remaining > 0 do
  begin
    if Remaining > $40000000 then
      Chunk := $40000000
    else
      Chunk := DWORD(Remaining);
    BytesWritten := 0;
    if (not WriteFile(Handle, Cur^, Chunk, BytesWritten, nil)) or (BytesWritten <> Chunk) then
    begin
      Result := False;
      Exit;
    end;
    Inc(Cur, BytesWritten);
    Dec(Remaining, BytesWritten);
  end;
end;

function StripTrailingSlash(const Path: AnsiString): AnsiString;
begin
  Result := Path;
  while (Length(Result) > 0) and
        ((Result[Length(Result)] = '\') or (Result[Length(Result)] = '/')) do
  begin
    if (Length(Result) = 3) and (Result[2] = ':') then
      Break;
    Delete(Result, Length(Result), 1);
  end;
end;

function JoinWindowsPath(const BaseDir, RelPath: AnsiString): AnsiString;
var
  A, B: AnsiString;
begin
  A := StripTrailingSlash(BaseDir);
  B := RelPath;
  while (Length(B) > 0) and ((B[1] = '\') or (B[1] = '/')) do
    Delete(B, 1, 1);
  if A = '' then
    Result := B
  else if B = '' then
    Result := A
  else
    Result := A + '\' + B;
end;

function EnsureParentDirExists(const FilePath: AnsiString): Boolean;
var
  Dir: AnsiString;
begin
  Dir := ExtractFileDir(FilePath);
  if Dir = '' then
    Result := True
  else
    Result := ForceDirectories(string(Dir));
end;

function EndsWithPakExt(const Name: AnsiString): Boolean;
var
  L: Integer;
begin
  L := Length(Name);
  if L < 4 then
  begin
    Result := False;
    Exit;
  end;
  Result :=
    (Name[L - 3] = '.') and
    ((Name[L - 2] = 'p') or (Name[L - 2] = 'P')) and
    ((Name[L - 1] = 'a') or (Name[L - 1] = 'A')) and
    ((Name[L] = 'k') or (Name[L] = 'K'));
end;

function NextPowerOfTwo(Value: Integer): Integer;
begin
  Result := 16;
  while (Result < Value) and (Result < $20000000) do
    Result := Result shl 1;
end;

{===============================================================================
  Configuration, CPU Detection & INI Helpers
===============================================================================}

function GetLogicalCPUCount: Integer;
var
  SysInfo: TSystemInfo;
begin
  FillChar(SysInfo, SizeOf(SysInfo), 0);
  GetSystemInfo(SysInfo);
  if SysInfo.dwNumberOfProcessors > 0 then
    Result := Integer(SysInfo.dwNumberOfProcessors)
  else
    Result := 1;
end;

function ResolvePreloadThreadCount(ConfiguredThreads: Integer): Integer;
begin
  if ConfiguredThreads <= 0 then
    Result := GetLogicalCPUCount
  else
    Result := ConfiguredThreads;
  if Result < 1 then
    Result := 1;
  if Result > cFastBootMaxThreads then
    Result := cFastBootMaxThreads;
end;

function DefaultFastBootConfig: TFastBootConfig;
begin
  Result.Enabled := True;
  Result.SkipHelloScreen := True;
  Result.ParallelPakScan := True;
  Result.PreloadThreads := 0; { auto = CPU cores, max 8 }
  Result.UsePersistentIndexCache := True;
  Result.CacheFilePath := cFastBootDefaultCachePath;
  Result.WarmupCriticalAssets := True;
  Result.MaxPreloadBytes := cFastBootDefaultMaxPreloadBytes;
  Result.MaxSinglePreloadBytes := cFastBootDefaultMaxSinglePreloadBytes;
  Result.CriticalAssetPatterns := cFastBootDefaultCriticalPatterns;
end;

function LoadFastBootConfigFromIni(const IniPath: AnsiString;
  const Section: AnsiString): TFastBootConfig;
var
  Ini: TIniFile;
  SecName: string;
  MaxMB, MaxSingleMB: Integer;
begin
  Result := DefaultFastBootConfig;
  if (IniPath = '') or (not FileExists(string(IniPath))) then
    Exit;

  if Section = '' then
    SecName := string(cFastBootIniSection)
  else
    SecName := string(Section);

  Ini := TIniFile.Create(string(IniPath));
  try
    Result.Enabled := Ini.ReadBool(SecName, 'Enabled', Result.Enabled);
    Result.SkipHelloScreen := Ini.ReadBool(SecName, 'SkipHelloScreen', Result.SkipHelloScreen);
    Result.ParallelPakScan := Ini.ReadBool(SecName, 'ParallelPakScan', Result.ParallelPakScan);
    Result.PreloadThreads := Ini.ReadInteger(SecName, 'PreloadThreads', Result.PreloadThreads);
    if Result.PreloadThreads < 0 then
      Result.PreloadThreads := 0
    else if Result.PreloadThreads > cFastBootMaxThreads then
      Result.PreloadThreads := cFastBootMaxThreads;

    Result.UsePersistentIndexCache :=
      Ini.ReadBool(SecName, 'UsePersistentIndexCache', Result.UsePersistentIndexCache);
    Result.CacheFilePath :=
      AnsiString(Ini.ReadString(SecName, 'CacheFilePath', string(Result.CacheFilePath)));
    if Trim(string(Result.CacheFilePath)) = '' then
      Result.CacheFilePath := cFastBootDefaultCachePath;

    Result.WarmupCriticalAssets :=
      Ini.ReadBool(SecName, 'WarmupCriticalAssets', Result.WarmupCriticalAssets);

    MaxMB := Ini.ReadInteger(SecName, 'MaxPreloadMB',
      Integer(Result.MaxPreloadBytes div (1024 * 1024)));
    if MaxMB < 1 then
      MaxMB := 1;
    Result.MaxPreloadBytes := Int64(MaxMB) * 1024 * 1024;

    MaxSingleMB := Ini.ReadInteger(SecName, 'MaxSinglePreloadMB',
      Integer(Result.MaxSinglePreloadBytes div (1024 * 1024)));
    if MaxSingleMB < 1 then
      MaxSingleMB := 1;
    Result.MaxSinglePreloadBytes := Int64(MaxSingleMB) * 1024 * 1024;

    Result.CriticalAssetPatterns :=
      AnsiString(Ini.ReadString(SecName, 'CriticalAssetPatterns',
        string(Result.CriticalAssetPatterns)));
  finally
    Ini.Free;
  end;
end;

procedure SaveFastBootConfigToIni(const IniPath: AnsiString;
  const Config: TFastBootConfig; const Section: AnsiString);
var
  Ini: TIniFile;
  SecName: string;
  MaxMB, MaxSingleMB: Integer;
begin
  if IniPath = '' then
    Exit;
  EnsureParentDirExists(IniPath);

  if Section = '' then
    SecName := string(cFastBootIniSection)
  else
    SecName := string(Section);

  MaxMB := Integer(Config.MaxPreloadBytes div (1024 * 1024));
  if MaxMB < 1 then
    MaxMB := 1;
  MaxSingleMB := Integer(Config.MaxSinglePreloadBytes div (1024 * 1024));
  if MaxSingleMB < 1 then
    MaxSingleMB := 1;

  Ini := TIniFile.Create(string(IniPath));
  try
    Ini.WriteBool(SecName, 'Enabled', Config.Enabled);
    Ini.WriteBool(SecName, 'SkipHelloScreen', Config.SkipHelloScreen);
    Ini.WriteBool(SecName, 'ParallelPakScan', Config.ParallelPakScan);
    Ini.WriteInteger(SecName, 'PreloadThreads', Config.PreloadThreads);
    Ini.WriteBool(SecName, 'UsePersistentIndexCache', Config.UsePersistentIndexCache);
    Ini.WriteString(SecName, 'CacheFilePath', string(Config.CacheFilePath));
    Ini.WriteBool(SecName, 'WarmupCriticalAssets', Config.WarmupCriticalAssets);
    Ini.WriteInteger(SecName, 'MaxPreloadMB', MaxMB);
    Ini.WriteInteger(SecName, 'MaxSinglePreloadMB', MaxSingleMB);
    Ini.WriteString(SecName, 'CriticalAssetPatterns', string(Config.CriticalAssetPatterns));
  finally
    Ini.Free;
  end;
end;

{===============================================================================
  Path Normalization, Hashing & Glob Matching
===============================================================================}

function NormalizeBootVirtualPath(const Path: AnsiString): AnsiString;
var
  I, OutLen, SrcLen: Integer;
  Ch, PrevCh: AnsiChar;
begin
  SrcLen := Length(Path);
  if SrcLen = 0 then
  begin
    Result := '';
    Exit;
  end;

  SetLength(Result, SrcLen);
  OutLen := 0;
  PrevCh := #0;

  for I := 1 to SrcLen do
  begin
    Ch := Path[I];
    if Ch = '/' then
      Ch := '\'
    else if (Ch >= 'A') and (Ch <= 'Z') then
      Ch := AnsiChar(Ord(Ch) + 32);

    if (Ch = '\') and (PrevCh = '\') then
      Continue;

    Inc(OutLen);
    Result[OutLen] := Ch;
    PrevCh := Ch;
  end;
  SetLength(Result, OutLen);

  { Strip leading ".\" or "\" segments }
  while (Length(Result) >= 2) and (Result[1] = '.') and (Result[2] = '\') do
    Delete(Result, 1, 2);
  while (Length(Result) >= 1) and (Result[1] = '\') do
    Delete(Result, 1, 1);
end;

function HashBootBytes(Data: PAnsiChar; Len: Integer): LongWord;
var
  I: Integer;
  H: LongWord;
begin
  H := cFnv1aOffsetBasis;
  if (Data <> nil) and (Len > 0) then
  begin
    for I := 0 to Len - 1 do
    begin
      H := H xor Byte(Data[I]);
      H := H * cFnv1aPrime;
    end;
  end;
  if H = 0 then
    H := 1;
  Result := H;
end;

function HashBootPath(const NormalizedPath: AnsiString): LongWord;
begin
  if Length(NormalizedPath) = 0 then
    Result := 1
  else
    Result := HashBootBytes(PAnsiChar(NormalizedPath), Length(NormalizedPath));
end;

function AsciiLower(Ch: AnsiChar): AnsiChar;
begin
  if (Ch >= 'A') and (Ch <= 'Z') then
    Result := AnsiChar(Ord(Ch) + 32)
  else if Ch = '/' then
    Result := '\'
  else
    Result := Ch;
end;

function MatchBootWildcard(const Text, Pattern: AnsiString): Boolean;
var
  Ti, Pi, StarPi, MatchTi, TLen, PLen: Integer;
  Tc, Pc: AnsiChar;
begin
  TLen := Length(Text);
  PLen := Length(Pattern);
  Ti := 1;
  Pi := 1;
  StarPi := 0;
  MatchTi := 1;

  while Ti <= TLen do
  begin
    if Pi <= PLen then
      Pc := AsciiLower(Pattern[Pi])
    else
      Pc := #0;

    if (Pi <= PLen) and (Pc = '*') then
    begin
      StarPi := Pi;
      MatchTi := Ti;
      Inc(Pi);
    end
    else if (Pi <= PLen) and ((Pc = '?') or (Pc = AsciiLower(Text[Ti]))) then
    begin
      Inc(Ti);
      Inc(Pi);
    end
    else if StarPi > 0 then
    begin
      Pi := StarPi + 1;
      Inc(MatchTi);
      Ti := MatchTi;
    end
    else
    begin
      Tc := Text[Ti];
      if Tc = #0 then ;
      Result := False;
      Exit;
    end;
  end;

  while (Pi <= PLen) and (Pattern[Pi] = '*') do
    Inc(Pi);

  Result := Pi > PLen;
end;

function MatchBootPatternList(const NormalizedPath, PatternsCSV: AnsiString): Boolean;
var
  I, StartIdx, Len: Integer;
  Pat: AnsiString;
begin
  Result := False;
  Len := Length(PatternsCSV);
  if (Len = 0) or (Length(NormalizedPath) = 0) then
    Exit;

  StartIdx := 1;
  for I := 1 to Len + 1 do
  begin
    if (I > Len) or (PatternsCSV[I] = ',') or (PatternsCSV[I] = ';') then
    begin
      if I > StartIdx then
      begin
        Pat := AnsiString(Trim(string(Copy(PatternsCSV, StartIdx, I - StartIdx))));
        if (Pat <> '') and MatchBootWildcard(NormalizedPath, Pat) then
        begin
          Result := True;
          Exit;
        end;
      end;
      StartIdx := I + 1;
    end;
  end;
end;

{===============================================================================
  Cossacks 3 PACK/PACZ Single-Read Table Scanner + Parallel Worker
===============================================================================}

function ScanSinglePakToJob(var Job: TPakScanJob): Boolean;
var
  Handle: THandle;
  Hdr: TC3PakHeader;
  FileSize, TableBytes: Int64;
  IsDir: Boolean;
  TableBuf: array of Byte;
  PosInTable: Int64;
  EntryHdr: TC3PakFileHeader;
  I, Count, NameLen: Integer;
  RawName: AnsiString;
  EntryFlags: LongWord;
begin
  Result := False;
  Job.Success := False;
  Job.Entries := nil;
  Job.FileSize := 0;
  Job.LastWriteTime := 0;
  Job.Encrypted := 0;

  if not QueryFileStamp(Job.PakPath, FileSize, Job.LastWriteTime, IsDir) then
    Exit;
  if IsDir or (FileSize < SizeOf(TC3PakHeader)) then
    Exit;
  Job.FileSize := FileSize;

  Handle := CreateFileA(PAnsiChar(Job.PakPath), GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL or FILE_FLAG_SEQUENTIAL_SCAN, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;

  try
    if not WinReadExact(Handle, @Hdr, SizeOf(Hdr)) then
      Exit;

    if not (((Hdr.Signature[0] = 'P') and (Hdr.Signature[1] = 'A') and
             (Hdr.Signature[2] = 'C') and
             ((Hdr.Signature[3] = 'K') or (Hdr.Signature[3] = 'Z')))) then
      Exit;

    if (Hdr.EntryCount < 0) or (Hdr.EntryCount > 2000000) then
      Exit;
    if (Hdr.TableOffset < SizeOf(TC3PakHeader)) or (Hdr.TableOffset > FileSize) then
      Exit;

    if Hdr.Encrypted > 0 then
      Job.Encrypted := 1
    else
      Job.Encrypted := 0;

    Count := Integer(Hdr.EntryCount);
    SetLength(Job.Entries, Count);
    if Count = 0 then
    begin
      Job.Success := True;
      Result := True;
      Exit;
    end;

    TableBytes := FileSize - Hdr.TableOffset;
    if (TableBytes <= 0) or (TableBytes > Int64(256) * 1024 * 1024) then
      Exit;

    if not WinSeek64(Handle, Hdr.TableOffset) then
      Exit;

    SetLength(TableBuf, Integer(TableBytes));
    if not WinReadExact(Handle, @TableBuf[0], TableBytes) then
      Exit;

    { Decrypt entire header table in one tight pass if encrypted }
    if Hdr.Encrypted > 0 then
      FastBootXorPakBuffer(TableBuf[0], 0, TableBytes);

    PosInTable := 0;
    for I := 0 to Count - 1 do
    begin
      if PosInTable + SizeOf(TC3PakFileHeader) > TableBytes then
      begin
        SetLength(Job.Entries, I);
        Break;
      end;

      Move(TableBuf[Integer(PosInTable)], EntryHdr, SizeOf(TC3PakFileHeader));
      Inc(PosInTable, SizeOf(TC3PakFileHeader));

      NameLen := EntryHdr.NameLength;
      if (NameLen < 0) or (PosInTable + NameLen > TableBytes) then
      begin
        SetLength(Job.Entries, I);
        Break;
      end;

      if NameLen > 0 then
      begin
        SetLength(RawName, NameLen);
        Move(TableBuf[Integer(PosInTable)], RawName[1], NameLen);
        Inc(PosInTable, NameLen);
      end
      else
        RawName := '';

      EntryFlags := LongWord(EntryHdr.Flags);
      if Hdr.Signature[3] = 'Z' then
        EntryFlags := EntryFlags or cBootEntryFlagCompressed;

      Job.Entries[I].VirtualPath := NormalizeBootVirtualPath(RawName);
      Job.Entries[I].DataOffset := EntryHdr.Offset;
      Job.Entries[I].DataSize := EntryHdr.Size;
      Job.Entries[I].Flags := EntryFlags;
    end;

    Job.Success := True;
    Result := True;
  finally
    CloseHandle(Handle);
  end;
end;

constructor TPakScanWorker.Create(AJobs: PPakScanJobArray; AJobCount: Integer;
  ANextJobIdx: PLongInt);
begin
  FJobs := AJobs;
  FJobCount := AJobCount;
  FNextJobIdx := ANextJobIdx;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TPakScanWorker.Execute;
var
  Idx: LongInt;
begin
  while not Terminated do
  begin
    Idx := InterlockedIncrement(FNextJobIdx^) - 1;
    if Idx >= FJobCount then
      Break;
    ScanSinglePakToJob(FJobs^[Idx]);
  end;
end;

{===============================================================================
  TBootIndexCache Implementation
===============================================================================}

constructor TBootIndexCache.Create;
begin
  inherited Create;
  FSourceCount := 0;
  FEntryCount := 0;
  FActiveEntryCount := 0;
  FStringPoolSize := 0;
  FHashMask := 0;
  FHashDirty := False;
  FLastLoadMs := 0.0;
  FLastSaveMs := 0.0;
  FLastLoadStatus := bclsNotFound;
  FillChar(FLastValidation, SizeOf(FLastValidation), 0);
end;

destructor TBootIndexCache.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TBootIndexCache.Clear;
begin
  FSources := nil;
  FSourceStale := nil;
  FSourceCount := 0;
  FEntries := nil;
  FEntryCount := 0;
  FActiveEntryCount := 0;
  FStringPool := nil;
  FStringPoolSize := 0;
  FHashSlots := nil;
  FHashMask := 0;
  FHashDirty := False;
end;

procedure TBootIndexCache.Reserve(ExpectedSources, ExpectedEntries, ExpectedStringBytes: Integer);
begin
  if ExpectedSources > Length(FSources) then
  begin
    SetLength(FSources, ExpectedSources);
    SetLength(FSourceStale, ExpectedSources);
  end;
  if ExpectedEntries > Length(FEntries) then
    SetLength(FEntries, ExpectedEntries);
  if ExpectedStringBytes > Length(FStringPool) then
    SetLength(FStringPool, ExpectedStringBytes);
end;

procedure TBootIndexCache.EnsureSourceCapacity(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= Length(FSources) then
    Exit;
  NewCap := Length(FSources) * 2;
  if NewCap < 32 then
    NewCap := 32;
  while NewCap < Needed do
    NewCap := NewCap * 2;
  SetLength(FSources, NewCap);
  SetLength(FSourceStale, NewCap);
end;

procedure TBootIndexCache.EnsureEntryCapacity(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= Length(FEntries) then
    Exit;
  NewCap := Length(FEntries) * 2;
  if NewCap < 256 then
    NewCap := 256;
  while NewCap < Needed do
    NewCap := NewCap * 2;
  SetLength(FEntries, NewCap);
end;

procedure TBootIndexCache.EnsureStringPoolCapacity(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= Length(FStringPool) then
    Exit;
  NewCap := Length(FStringPool) * 2;
  if NewCap < 4096 then
    NewCap := 4096;
  while NewCap < Needed do
    NewCap := NewCap * 2;
  SetLength(FStringPool, NewCap);
end;

function TBootIndexCache.AppendStringToPool(const S: AnsiString;
  out Offset, Len: LongWord): Boolean;
var
  SLen: Integer;
begin
  SLen := Length(S);
  Offset := LongWord(FStringPoolSize);
  Len := LongWord(SLen);
  if SLen > 0 then
  begin
    EnsureStringPoolCapacity(FStringPoolSize + SLen + 1);
    Move(S[1], FStringPool[FStringPoolSize], SLen);
    FStringPool[FStringPoolSize + SLen] := 0;
    Inc(FStringPoolSize, SLen + 1);
  end;
  Result := True;
end;

function TBootIndexCache.ExtractPoolString(Offset, Len: LongWord): AnsiString;
begin
  Result := '';
  if (Len = 0) or (Int64(Offset) + Int64(Len) > Int64(FStringPoolSize)) then
    Exit;
  SetLength(Result, Integer(Len));
  Move(FStringPool[Integer(Offset)], Result[1], Integer(Len));
end;

function TBootIndexCache.PoolEqualsBytes(Offset, Len: LongWord;
  Data: PAnsiChar; DataLen: Integer): Boolean;
begin
  if Integer(Len) <> DataLen then
  begin
    Result := False;
    Exit;
  end;
  if DataLen = 0 then
  begin
    Result := True;
    Exit;
  end;
  if Int64(Offset) + Int64(Len) > Int64(FStringPoolSize) then
  begin
    Result := False;
    Exit;
  end;
  Result := CompareMem(@FStringPool[Integer(Offset)], Data, DataLen);
end;

function TBootIndexCache.AddSource(const SourcePath: AnsiString;
  Kind: TBootSourceKind; Priority: LongInt; FileSize, LastWriteTime: Int64;
  Encrypted: Byte): Integer;
var
  PathOff, PathLen: LongWord;
  CleanPath: AnsiString;
begin
  CleanPath := StripTrailingSlash(SourcePath);
  EnsureSourceCapacity(FSourceCount + 1);
  AppendStringToPool(CleanPath, PathOff, PathLen);

  Result := FSourceCount;
  FSources[Result].PathOffset := PathOff;
  FSources[Result].PathLen := PathLen;
  FSources[Result].Kind := Byte(Kind);
  FSources[Result].Encrypted := Encrypted;
  FSources[Result].Reserved := 0;
  FSources[Result].Priority := Priority;
  FSources[Result].FileSize := FileSize;
  FSources[Result].LastWriteTime := LastWriteTime;
  FSourceStale[Result] := False;
  Inc(FSourceCount);
end;

function TBootIndexCache.AddEntry(const VirtualPath: AnsiString;
  SourceIndex: Integer; DataOffset, DataSize: Int64; Flags: LongWord;
  LastWriteTime: Int64): Integer;
var
  NormPath: AnsiString;
  PathOff, PathLen: LongWord;
begin
  NormPath := NormalizeBootVirtualPath(VirtualPath);
  EnsureEntryCapacity(FEntryCount + 1);
  AppendStringToPool(NormPath, PathOff, PathLen);

  Result := FEntryCount;
  FEntries[Result].VirtualPathOffset := PathOff;
  FEntries[Result].VirtualPathLen := PathLen;
  FEntries[Result].PathHash := HashBootPath(NormPath);
  FEntries[Result].SourceIndex := SourceIndex;
  FEntries[Result].DataOffset := DataOffset;
  FEntries[Result].DataSize := DataSize;
  FEntries[Result].Flags := Flags;
  FEntries[Result].LastWriteTime := LastWriteTime;
  Inc(FEntryCount);
  if (Flags and cBootEntryFlagInvalidated) = 0 then
    Inc(FActiveEntryCount);
  FHashDirty := True;
end;

procedure TBootIndexCache.InsertIntoHashSlot(EntryIdx: Integer);
var
  Slot: LongWord;
  ExistingIdx: LongInt;
  NewPrio, OldPrio: LongInt;
  NewOff, NewLen, NewHash: LongWord;
  PoolPtr: PAnsiChar;
begin
  if (FEntries[EntryIdx].Flags and cBootEntryFlagInvalidated) <> 0 then
    Exit;

  NewOff := FEntries[EntryIdx].VirtualPathOffset;
  NewLen := FEntries[EntryIdx].VirtualPathLen;
  NewHash := FEntries[EntryIdx].PathHash;
  if FStringPoolSize > 0 then
    PoolPtr := PAnsiChar(@FStringPool[0])
  else
    PoolPtr := nil;

  Slot := NewHash and FHashMask;
  while True do
  begin
    ExistingIdx := FHashSlots[Slot];
    if ExistingIdx < 0 then
    begin
      FHashSlots[Slot] := EntryIdx;
      Exit;
    end;

    if (FEntries[ExistingIdx].PathHash = NewHash) and
       (FEntries[ExistingIdx].VirtualPathLen = NewLen) and
       ((NewLen = 0) or
        ((PoolPtr <> nil) and
         CompareMem(PoolPtr + FEntries[ExistingIdx].VirtualPathOffset,
                    PoolPtr + NewOff, Integer(NewLen)))) then
    begin
      { Collision on same virtual path -> higher source priority wins (mod > loose > pak) }
      if (FEntries[EntryIdx].SourceIndex >= 0) and (FEntries[EntryIdx].SourceIndex < FSourceCount) then
        NewPrio := FSources[FEntries[EntryIdx].SourceIndex].Priority
      else
        NewPrio := 0;

      if (FEntries[ExistingIdx].SourceIndex >= 0) and (FEntries[ExistingIdx].SourceIndex < FSourceCount) then
        OldPrio := FSources[FEntries[ExistingIdx].SourceIndex].Priority
      else
        OldPrio := 0;

      if NewPrio >= OldPrio then
        FHashSlots[Slot] := EntryIdx;
      Exit;
    end;

    Slot := (Slot + 1) and FHashMask;
  end;
end;

procedure TBootIndexCache.RebuildHashIndex;
var
  SlotCount, I: Integer;
  Active: Integer;
  Slot: LongWord;
begin
  Active := 0;
  for I := 0 to FEntryCount - 1 do
    if (FEntries[I].Flags and cBootEntryFlagInvalidated) = 0 then
      Inc(Active);
  FActiveEntryCount := Active;

  if Active = 0 then
  begin
    FHashSlots := nil;
    FHashMask := 0;
    FHashDirty := False;
    Exit;
  end;

  { 2x load factor keeps open-addressing probes near 1.0 }
  SlotCount := NextPowerOfTwo(Active * 2 + 16);
  SetLength(FHashSlots, SlotCount);
  FillChar(FHashSlots[0], SlotCount * SizeOf(LongInt), $FF); { -1 = empty }
  FHashMask := LongWord(SlotCount - 1);

  for I := 0 to FEntryCount - 1 do
  begin
    if (FEntries[I].Flags and cBootEntryFlagInvalidated) = 0 then
    begin
      Slot := FEntries[I].PathHash and FHashMask;
      if FHashSlots[Slot] < 0 then
        FHashSlots[Slot] := I
      else
        InsertIntoHashSlot(I);
    end;
  end;

  FHashDirty := False;
end;

procedure TBootIndexCache.ScanDirectoryRecursiveInternal(const DirPath, BaseDir,
  VirtualPrefix: AnsiString; SourceKind: TBootSourceKind; Priority: LongInt;
  var DirsScanned: Integer);
var
  FindHandle: THandle;
  FindData: TWin32FindDataA;
  SearchMask, EntryName, FullPath, RelPath, VirtPath: AnsiString;
  DirSize, DirMTime, FileSize, FileMTime: Int64;
  IsDir: Boolean;
  SourceIdx: Integer;
  EntryFlags: LongWord;
begin
  if not QueryFileStamp(DirPath, DirSize, DirMTime, IsDir) then
    Exit;
  if not IsDir then
    Exit;

  Inc(DirsScanned);
  SourceIdx := AddSource(DirPath, SourceKind, Priority, 0, DirMTime, 0);

  EntryFlags := cBootEntryFlagLooseFile;
  if SourceKind = bskModDir then
    EntryFlags := EntryFlags or cBootEntryFlagModOverride;

  SearchMask := JoinWindowsPath(DirPath, '*');
  FindHandle := FindFirstFileA(PAnsiChar(SearchMask), FindData);
  if FindHandle = INVALID_HANDLE_VALUE then
    Exit;

  try
    repeat
      EntryName := AnsiString(FindData.cFileName);
      if (EntryName = '.') or (EntryName = '..') then
        Continue;

      FullPath := JoinWindowsPath(DirPath, EntryName);
      if (FindData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
      begin
        ScanDirectoryRecursiveInternal(FullPath, BaseDir, VirtualPrefix,
          SourceKind, Priority, DirsScanned);
      end
      else
      begin
        { Build virtual path relative to BaseDir }
        if (Length(FullPath) > Length(BaseDir)) and
           SameText(Copy(string(FullPath), 1, Length(BaseDir)), string(BaseDir)) then
          RelPath := Copy(FullPath, Length(BaseDir) + 1, Length(FullPath))
        else
          RelPath := EntryName;

        if VirtualPrefix <> '' then
          VirtPath := JoinWindowsPath(VirtualPrefix, RelPath)
        else
          VirtPath := RelPath;

        FileSize := (Int64(FindData.nFileSizeHigh) shl 32) or Int64(FindData.nFileSizeLow);
        FileMTime := FileTimeToInt64(FindData.ftLastWriteTime);
        AddEntry(VirtPath, SourceIdx, 0, FileSize, EntryFlags, FileMTime);
      end;
    until not FindNextFileA(FindHandle, FindData);
  finally
    Windows.FindClose(FindHandle);
  end;
end;

function TBootIndexCache.ScanDirectoryTree(const RootDir, VirtualPrefix: AnsiString;
  SourceKind: TBootSourceKind; Priority: LongInt): Integer;
var
  StartEntries: Integer;
  CleanRoot: AnsiString;
  DirsScanned: Integer;
begin
  StartEntries := FEntryCount;
  DirsScanned := 0;
  CleanRoot := StripTrailingSlash(RootDir);
  if CleanRoot <> '' then
    ScanDirectoryRecursiveInternal(CleanRoot, CleanRoot, VirtualPrefix,
      SourceKind, Priority, DirsScanned);
  Result := FEntryCount - StartEntries;
end;

function TBootIndexCache.ScanPakFile(const PakPath: AnsiString; Priority: LongInt): Integer;
var
  Job: TPakScanJob;
  SourceIdx, I: Integer;
begin
  Result := 0;
  Job.PakPath := PakPath;
  Job.Priority := Priority;
  if not ScanSinglePakToJob(Job) then
    Exit;

  SourceIdx := AddSource(Job.PakPath, bskPakArchive, Priority,
    Job.FileSize, Job.LastWriteTime, Job.Encrypted);

  for I := 0 to High(Job.Entries) do
  begin
    AddEntry(Job.Entries[I].VirtualPath, SourceIdx,
      Job.Entries[I].DataOffset, Job.Entries[I].DataSize,
      Job.Entries[I].Flags, Job.LastWriteTime);
  end;
  Result := Length(Job.Entries);
end;

function TBootIndexCache.ScanGameRoot(const GameRootDir: AnsiString;
  const ModDirs: array of AnsiString; ParallelPakScan: Boolean;
  ThreadCount: Integer): TBootScanStats;
var
  StartTick, EndTick: Int64;
  CleanRoot, SearchMask, EntryName, FullPath, DataDir, ModDir: AnsiString;
  RootSize, RootMTime: Int64;
  IsDir: Boolean;
  FindHandle: THandle;
  FindData: TWin32FindDataA;
  PakPaths: TStringList;
  Jobs: TPakScanJobArray;
  Workers: array of TPakScanWorker;
  NextIdx: LongInt;
  WorkerCount, I, J, SourceIdx, DirsScanned: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  StartTick := QpcNow;
  Clear;

  CleanRoot := StripTrailingSlash(GameRootDir);
  if CleanRoot = '' then
    Exit;

  { Register root directory as watched so newly dropped .pak files are detected }
  if QueryFileStamp(CleanRoot, RootSize, RootMTime, IsDir) and IsDir then
    AddSource(CleanRoot, bskWatchedDir, -100, 0, RootMTime, 0);

  { 1. Discover .pak archives in root (sorted deterministically like OSWApplicationFileIO) }
  PakPaths := TStringList.Create;
  try
    PakPaths.CaseSensitive := False;
    PakPaths.Sorted := True;
    SearchMask := JoinWindowsPath(CleanRoot, '*.pak');
    FindHandle := FindFirstFileA(PAnsiChar(SearchMask), FindData);
    if FindHandle <> INVALID_HANDLE_VALUE then
    begin
      try
        repeat
          if (FindData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) = 0 then
          begin
            EntryName := AnsiString(FindData.cFileName);
            if EndsWithPakExt(EntryName) then
              PakPaths.Add(string(JoinWindowsPath(CleanRoot, EntryName)));
          end;
        until not FindNextFileA(FindHandle, FindData);
      finally
        Windows.FindClose(FindHandle);
      end;
    end;

    { 2. Scan .pak headers (parallel worker pool or sequential) }
    SetLength(Jobs, PakPaths.Count);
    for I := 0 to PakPaths.Count - 1 do
    begin
      Jobs[I].PakPath := AnsiString(PakPaths[I]);
      Jobs[I].Priority := I; { Later alphabetical pak overrides earlier }
      Jobs[I].Success := False;
    end;

    WorkerCount := ResolvePreloadThreadCount(ThreadCount);
    if ParallelPakScan and (Length(Jobs) > 1) and (WorkerCount > 1) then
    begin
      if WorkerCount > Length(Jobs) then
        WorkerCount := Length(Jobs);
      Result.UsedParallelScan := True;
      Result.WorkerThreads := WorkerCount;
      NextIdx := 0;
      SetLength(Workers, WorkerCount);
      for I := 0 to WorkerCount - 1 do
        Workers[I] := TPakScanWorker.Create(@Jobs, Length(Jobs), @NextIdx);
      for I := 0 to WorkerCount - 1 do
      begin
        Workers[I].WaitFor;
        Workers[I].Free;
      end;
      Workers := nil;
    end
    else
    begin
      Result.UsedParallelScan := False;
      Result.WorkerThreads := 1;
      for I := 0 to High(Jobs) do
        ScanSinglePakToJob(Jobs[I]);
    end;

    { Deterministic merge in pak order }
    for I := 0 to High(Jobs) do
    begin
      if Jobs[I].Success then
      begin
        Inc(Result.PakFilesScanned);
        SourceIdx := AddSource(Jobs[I].PakPath, bskPakArchive, Jobs[I].Priority,
          Jobs[I].FileSize, Jobs[I].LastWriteTime, Jobs[I].Encrypted);
        for J := 0 to High(Jobs[I].Entries) do
        begin
          AddEntry(Jobs[I].Entries[J].VirtualPath, SourceIdx,
            Jobs[I].Entries[J].DataOffset, Jobs[I].Entries[J].DataSize,
            Jobs[I].Entries[J].Flags, Jobs[I].LastWriteTime);
        end;
      end;
    end;
  finally
    PakPaths.Free;
  end;

  { 3. Scan loose data\ directory (overrides .pak entries: priority 1000) }
  DirsScanned := 0;
  DataDir := JoinWindowsPath(CleanRoot, 'data');
  if QueryFileStamp(DataDir, RootSize, RootMTime, IsDir) and IsDir then
    ScanDirectoryRecursiveInternal(DataDir, DataDir, 'data', bskLooseDir, 1000, DirsScanned);

  { 4. Scan mod folders in order (highest priority: 2000 + mod index) }
  for I := Low(ModDirs) to High(ModDirs) do
  begin
    ModDir := StripTrailingSlash(ModDirs[I]);
    if (ModDir <> '') and QueryFileStamp(ModDir, RootSize, RootMTime, IsDir) and IsDir then
    begin
      FullPath := JoinWindowsPath(ModDir, 'data');
      if QueryFileStamp(FullPath, RootSize, RootMTime, IsDir) and IsDir then
        ScanDirectoryRecursiveInternal(FullPath, FullPath, 'data',
          bskModDir, 2000 + (I - Low(ModDirs)), DirsScanned)
      else
        ScanDirectoryRecursiveInternal(ModDir, ModDir, '',
          bskModDir, 2000 + (I - Low(ModDirs)), DirsScanned);
    end;
  end;

  RebuildHashIndex;

  EndTick := QpcNow;
  Result.DirectoriesScanned := DirsScanned;
  Result.EntriesIndexed := FEntryCount;
  Result.ScanMs := QpcElapsedMs(StartTick, EndTick);
end;

function TBootIndexCache.SaveToFile(const CachePath: AnsiString): Boolean;
var
  StartTick, EndTick: Int64;
  TmpPath: AnsiString;
  Handle: THandle;
  Hdr: TBootIndexFileHeader;
  SourcesBytes, EntriesBytes, PayloadBytes: LongWord;
  Crc: LongWord;
  Moved: BOOL;
begin
  Result := False;
  if CachePath = '' then
    Exit;

  StartTick := QpcNow;
  EnsureParentDirExists(CachePath);

  SourcesBytes := LongWord(FSourceCount) * LongWord(SizeOf(TBootIndexSourceRec));
  EntriesBytes := LongWord(FEntryCount) * LongWord(SizeOf(TBootIndexEntryRec));
  PayloadBytes := SourcesBytes + EntriesBytes + LongWord(FStringPoolSize);

  { Compute streaming CRC32 over Sources + Entries + StringPool }
  Crc := 0;
  if SourcesBytes > 0 then
    Crc := ComputeBootCRC32(@FSources[0], SourcesBytes, Crc);
  if EntriesBytes > 0 then
    Crc := ComputeBootCRC32(@FEntries[0], EntriesBytes, Crc);
  if FStringPoolSize > 0 then
    Crc := ComputeBootCRC32(@FStringPool[0], LongWord(FStringPoolSize), Crc);

  FillChar(Hdr, SizeOf(Hdr), 0);
  Hdr.Magic[0] := cFastBootCacheMagic0;
  Hdr.Magic[1] := cFastBootCacheMagic1;
  Hdr.Magic[2] := cFastBootCacheMagic2;
  Hdr.Magic[3] := cFastBootCacheMagic3;
  Hdr.Version := cFastBootCacheFormatVersion;
  Hdr.Flags := 1;
  Hdr.PayloadSize := PayloadBytes;
  Hdr.PayloadCRC32 := Crc;
  Hdr.SourceCount := LongWord(FSourceCount);
  Hdr.EntryCount := LongWord(FEntryCount);
  Hdr.StringPoolSize := LongWord(FStringPoolSize);
  Hdr.BuildTimestampUtc := GetUtcNowFileTimeInt64;
  Hdr.Reserved := 0;

  TmpPath := CachePath + '.tmp';
  Handle := CreateFileA(PAnsiChar(TmpPath), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;

  try
    if not WinWriteExact(Handle, @Hdr, SizeOf(Hdr)) then
      Exit;
    if (SourcesBytes > 0) and (not WinWriteExact(Handle, @FSources[0], SourcesBytes)) then
      Exit;
    if (EntriesBytes > 0) and (not WinWriteExact(Handle, @FEntries[0], EntriesBytes)) then
      Exit;
    if (FStringPoolSize > 0) and (not WinWriteExact(Handle, @FStringPool[0], FStringPoolSize)) then
      Exit;
    Result := True;
  finally
    CloseHandle(Handle);
  end;

  if Result then
  begin
    Moved := MoveFileExA(PAnsiChar(TmpPath), PAnsiChar(CachePath),
      MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED);
    if not Moved then
    begin
      DeleteFileA(PAnsiChar(TmpPath));
      Result := False;
    end;
  end
  else
    DeleteFileA(PAnsiChar(TmpPath));

  EndTick := QpcNow;
  FLastSaveMs := QpcElapsedMs(StartTick, EndTick);
end;

function TBootIndexCache.LoadFromFile(const CachePath: AnsiString;
  ValidateStamps: Boolean; ValidateLooseFiles: Boolean): TBootCacheLoadStatus;
var
  StartTick, EndTick: Int64;
  FileSize, LastMTime: Int64;
  IsDir: Boolean;
  Handle: THandle;
  Hdr: TBootIndexFileHeader;
  ExpectedPayload, SourcesBytes, EntriesBytes, ActualCrc: LongWord;
  I: Integer;
  ValSum: TBootValidationSummary;
begin
  StartTick := QpcNow;
  Clear;
  FillChar(FLastValidation, SizeOf(FLastValidation), 0);

  if (CachePath = '') or (not QueryFileStamp(CachePath, FileSize, LastMTime, IsDir)) or IsDir then
  begin
    Result := bclsNotFound;
    FLastLoadStatus := Result;
    Exit;
  end;

  if FileSize < SizeOf(TBootIndexFileHeader) then
  begin
    Result := bclsTruncated;
    FLastLoadStatus := Result;
    Exit;
  end;

  Handle := CreateFileA(PAnsiChar(CachePath), GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL or FILE_FLAG_SEQUENTIAL_SCAN, 0);
  if Handle = INVALID_HANDLE_VALUE then
  begin
    Result := bclsIoError;
    FLastLoadStatus := Result;
    Exit;
  end;

  try
    if not WinReadExact(Handle, @Hdr, SizeOf(Hdr)) then
    begin
      Result := bclsIoError;
      FLastLoadStatus := Result;
      Exit;
    end;

    if (Hdr.Magic[0] <> cFastBootCacheMagic0) or
       (Hdr.Magic[1] <> cFastBootCacheMagic1) or
       (Hdr.Magic[2] <> cFastBootCacheMagic2) or
       (Hdr.Magic[3] <> cFastBootCacheMagic3) then
    begin
      Result := bclsBadMagic;
      FLastLoadStatus := Result;
      Exit;
    end;

    if Hdr.Version <> cFastBootCacheFormatVersion then
    begin
      Result := bclsUnsupportedVersion;
      FLastLoadStatus := Result;
      Exit;
    end;

    if (Hdr.SourceCount > 1000000) or (Hdr.EntryCount > 5000000) or
       (Hdr.StringPoolSize > LongWord(512 * 1024 * 1024)) then
    begin
      Result := bclsTruncated;
      FLastLoadStatus := Result;
      Exit;
    end;

    SourcesBytes := Hdr.SourceCount * LongWord(SizeOf(TBootIndexSourceRec));
    EntriesBytes := Hdr.EntryCount * LongWord(SizeOf(TBootIndexEntryRec));
    ExpectedPayload := SourcesBytes + EntriesBytes + Hdr.StringPoolSize;

    if (ExpectedPayload <> Hdr.PayloadSize) or
       (Int64(SizeOf(TBootIndexFileHeader)) + Int64(ExpectedPayload) <> FileSize) then
    begin
      Result := bclsTruncated;
      FLastLoadStatus := Result;
      Exit;
    end;

    { Zero-copy direct read into packed arrays & flat string pool }
    FSourceCount := Integer(Hdr.SourceCount);
    FEntryCount := Integer(Hdr.EntryCount);
    FStringPoolSize := Integer(Hdr.StringPoolSize);

    SetLength(FSources, FSourceCount);
    SetLength(FSourceStale, FSourceCount);
    for I := 0 to FSourceCount - 1 do
      FSourceStale[I] := False;

    SetLength(FEntries, FEntryCount);
    SetLength(FStringPool, FStringPoolSize);

    if (SourcesBytes > 0) and (not WinReadExact(Handle, @FSources[0], SourcesBytes)) then
    begin
      Clear;
      Result := bclsIoError;
      FLastLoadStatus := Result;
      Exit;
    end;
    if (EntriesBytes > 0) and (not WinReadExact(Handle, @FEntries[0], EntriesBytes)) then
    begin
      Clear;
      Result := bclsIoError;
      FLastLoadStatus := Result;
      Exit;
    end;
    if (FStringPoolSize > 0) and (not WinReadExact(Handle, @FStringPool[0], FStringPoolSize)) then
    begin
      Clear;
      Result := bclsIoError;
      FLastLoadStatus := Result;
      Exit;
    end;

    { Streaming slice-by-4 CRC32 verification over loaded arrays (zero extra copy) }
    ActualCrc := 0;
    if SourcesBytes > 0 then
      ActualCrc := ComputeBootCRC32(@FSources[0], SourcesBytes, ActualCrc);
    if EntriesBytes > 0 then
      ActualCrc := ComputeBootCRC32(@FEntries[0], EntriesBytes, ActualCrc);
    if FStringPoolSize > 0 then
      ActualCrc := ComputeBootCRC32(@FStringPool[0], LongWord(FStringPoolSize), ActualCrc);

    if ActualCrc <> Hdr.PayloadCRC32 then
    begin
      Clear;
      Result := bclsCorruptCrc;
      FLastLoadStatus := Result;
      Exit;
    end;

    { Sanity-check pool offsets }
    for I := 0 to FSourceCount - 1 do
      if Int64(FSources[I].PathOffset) + Int64(FSources[I].PathLen) > Int64(FStringPoolSize) then
      begin
        Clear;
        Result := bclsTruncated;
        FLastLoadStatus := Result;
        Exit;
      end;

    for I := 0 to FEntryCount - 1 do
      if Int64(FEntries[I].VirtualPathOffset) + Int64(FEntries[I].VirtualPathLen) > Int64(FStringPoolSize) then
      begin
        Clear;
        Result := bclsTruncated;
        FLastLoadStatus := Result;
        Exit;
      end;

    RebuildHashIndex;
    Result := bclsOk;
  finally
    CloseHandle(Handle);
  end;

  if (Result = bclsOk) and ValidateStamps then
  begin
    ValSum := ValidateSources(ValidateLooseFiles);
    FLastValidation := ValSum;
    if (ValSum.StaleSources > 0) or (ValSum.InvalidatedEntries > 0) or
       (ValSum.NewPakFilesDetected > 0) then
      Result := bclsStaleSources;
  end;

  EndTick := QpcNow;
  FLastLoadMs := QpcElapsedMs(StartTick, EndTick);
  FLastLoadStatus := Result;
end;

function TBootIndexCache.HasNewPakInDirectory(const DirPath: AnsiString): Boolean;
var
  FindHandle: THandle;
  FindData: TWin32FindDataA;
  SearchMask, EntryName, FullPath: AnsiString;
  I: Integer;
  FoundInIndex: Boolean;
begin
  Result := False;
  SearchMask := JoinWindowsPath(DirPath, '*.pak');
  FindHandle := FindFirstFileA(PAnsiChar(SearchMask), FindData);
  if FindHandle = INVALID_HANDLE_VALUE then
    Exit;
  try
    repeat
      if (FindData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) = 0 then
      begin
        EntryName := AnsiString(FindData.cFileName);
        if EndsWithPakExt(EntryName) then
        begin
          FullPath := StripTrailingSlash(JoinWindowsPath(DirPath, EntryName));
          FoundInIndex := False;
          for I := 0 to FSourceCount - 1 do
          begin
            if TBootSourceKind(FSources[I].Kind) = bskPakArchive then
            begin
              if SameText(string(ExtractPoolString(FSources[I].PathOffset, FSources[I].PathLen)),
                          string(FullPath)) then
              begin
                FoundInIndex := True;
                Break;
              end;
            end;
          end;
          if not FoundInIndex then
          begin
            Result := True;
            Exit;
          end;
        end;
      end;
    until not FindNextFileA(FindHandle, FindData);
  finally
    Windows.FindClose(FindHandle);
  end;
end;

function TBootIndexCache.ValidateSources(ValidateLooseFiles: Boolean): TBootValidationSummary;
var
  StartTick, EndTick: Int64;
  I: Integer;
  SrcPath, DiskPath: AnsiString;
  CurSize, CurMTime: Int64;
  CurIsDir, IsStale, NeedRebuild: Boolean;
  Kind: TBootSourceKind;
  SrcIdx: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  StartTick := QpcNow;
  Result.TotalSources := FSourceCount;
  NeedRebuild := False;

  for I := 0 to FSourceCount - 1 do
  begin
    SrcPath := ExtractPoolString(FSources[I].PathOffset, FSources[I].PathLen);
    Kind := TBootSourceKind(FSources[I].Kind);
    IsStale := False;

    if not QueryFileStamp(SrcPath, CurSize, CurMTime, CurIsDir) then
    begin
      IsStale := True;
      Inc(Result.MissingSources);
    end
    else
    begin
      case Kind of
        bskPakArchive:
          begin
            if CurIsDir or (CurSize <> FSources[I].FileSize) or
               (CurMTime <> FSources[I].LastWriteTime) then
            begin
              IsStale := True;
              Inc(Result.ChangedPakCount);
            end;
          end;
        bskLooseDir, bskModDir:
          begin
            if (not CurIsDir) or (CurMTime <> FSources[I].LastWriteTime) then
              IsStale := True;
          end;
        bskWatchedDir:
          begin
            if (not CurIsDir) or (CurMTime <> FSources[I].LastWriteTime) then
              IsStale := True;
            if CurIsDir and HasNewPakInDirectory(SrcPath) then
            begin
              IsStale := True;
              Inc(Result.NewPakFilesDetected);
            end;
          end;
      end;
    end;

    FSourceStale[I] := IsStale;
    if IsStale then
      Inc(Result.StaleSources);
  end;

  { Invalidate all entries belonging to stale sources }
  if Result.StaleSources > 0 then
  begin
    for I := 0 to FEntryCount - 1 do
    begin
      SrcIdx := FEntries[I].SourceIndex;
      if (SrcIdx >= 0) and (SrcIdx < FSourceCount) and FSourceStale[SrcIdx] then
      begin
        if (FEntries[I].Flags and cBootEntryFlagInvalidated) = 0 then
        begin
          FEntries[I].Flags := FEntries[I].Flags or cBootEntryFlagInvalidated;
          Inc(Result.InvalidatedEntries);
          NeedRebuild := True;
        end;
      end;
    end;
  end;

  { Optional per-file mtime+size check for loose/mod entries }
  if ValidateLooseFiles then
  begin
    for I := 0 to FEntryCount - 1 do
    begin
      if ((FEntries[I].Flags and cBootEntryFlagInvalidated) = 0) and
         ((FEntries[I].Flags and cBootEntryFlagLooseFile) <> 0) then
      begin
        DiskPath := ResolveDiskPath(I);
        if (not QueryFileStamp(DiskPath, CurSize, CurMTime, CurIsDir)) or
           CurIsDir or (CurSize <> FEntries[I].DataSize) or
           (CurMTime <> FEntries[I].LastWriteTime) then
        begin
          FEntries[I].Flags := FEntries[I].Flags or cBootEntryFlagInvalidated;
          Inc(Result.InvalidatedEntries);
          NeedRebuild := True;
        end;
      end;
    end;
  end;

  if NeedRebuild then
    RebuildHashIndex;

  EndTick := QpcNow;
  Result.ValidationMs := QpcElapsedMs(StartTick, EndTick);
  FLastValidation := Result;
end;

function TBootIndexCache.InvalidateSource(SourceIndex: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  if (SourceIndex < 0) or (SourceIndex >= FSourceCount) then
    Exit;
  FSourceStale[SourceIndex] := True;
  for I := 0 to FEntryCount - 1 do
  begin
    if (FEntries[I].SourceIndex = SourceIndex) and
       ((FEntries[I].Flags and cBootEntryFlagInvalidated) = 0) then
    begin
      FEntries[I].Flags := FEntries[I].Flags or cBootEntryFlagInvalidated;
      Inc(Result);
    end;
  end;
  if Result > 0 then
    RebuildHashIndex;
end;

function TBootIndexCache.FindEntryIndex(const VirtualPath: AnsiString): Integer;
var
  Norm: AnsiString;
  Hash, Slot: LongWord;
  Idx, NormLen: Integer;
begin
  Result := -1;
  if FHashDirty then
    RebuildHashIndex;
  if Length(FHashSlots) = 0 then
    Exit;

  Norm := NormalizeBootVirtualPath(VirtualPath);
  NormLen := Length(Norm);
  if NormLen = 0 then
    Exit;

  Hash := HashBootBytes(PAnsiChar(Norm), NormLen);
  Slot := Hash and FHashMask;
  while True do
  begin
    Idx := FHashSlots[Slot];
    if Idx < 0 then
      Exit;
    if (FEntries[Idx].PathHash = Hash) and
       PoolEqualsBytes(FEntries[Idx].VirtualPathOffset, FEntries[Idx].VirtualPathLen,
         PAnsiChar(Norm), NormLen) then
    begin
      if (FEntries[Idx].Flags and cBootEntryFlagInvalidated) = 0 then
        Result := Idx;
      Exit;
    end;
    Slot := (Slot + 1) and FHashMask;
  end;
end;

function TBootIndexCache.Contains(const VirtualPath: AnsiString): Boolean;
begin
  Result := FindEntryIndex(VirtualPath) >= 0;
end;

function TBootIndexCache.GetEntryPath(EntryIndex: Integer): AnsiString;
begin
  if (EntryIndex < 0) or (EntryIndex >= FEntryCount) then
    Result := ''
  else
    Result := ExtractPoolString(FEntries[EntryIndex].VirtualPathOffset,
      FEntries[EntryIndex].VirtualPathLen);
end;

function TBootIndexCache.GetSourceInfo(SourceIndex: Integer;
  out Info: TBootSourceInfo): Boolean;
begin
  Info.Index := -1;
  Info.SourcePath := '';
  Info.Kind := bskLooseDir;
  Info.Encrypted := False;
  Info.Priority := 0;
  Info.FileSize := 0;
  Info.LastWriteTime := 0;
  Info.Stale := False;
  Result := False;

  if (SourceIndex < 0) or (SourceIndex >= FSourceCount) then
    Exit;

  Info.Index := SourceIndex;
  Info.SourcePath := ExtractPoolString(FSources[SourceIndex].PathOffset,
    FSources[SourceIndex].PathLen);
  Info.Kind := TBootSourceKind(FSources[SourceIndex].Kind);
  Info.Encrypted := FSources[SourceIndex].Encrypted <> 0;
  Info.Priority := FSources[SourceIndex].Priority;
  Info.FileSize := FSources[SourceIndex].FileSize;
  Info.LastWriteTime := FSources[SourceIndex].LastWriteTime;
  Info.Stale := FSourceStale[SourceIndex];
  Result := True;
end;

function TBootIndexCache.GetEntryInfo(EntryIndex: Integer;
  out Info: TBootEntryInfo): Boolean;
var
  SrcIdx: Integer;
begin
  Info.Index := -1;
  Info.VirtualPath := '';
  Info.PathHash := 0;
  Info.SourceIndex := -1;
  Info.SourcePath := '';
  Info.SourceKind := bskLooseDir;
  Info.DataOffset := 0;
  Info.DataSize := 0;
  Info.Flags := 0;
  Info.LastWriteTime := 0;
  Result := False;

  if (EntryIndex < 0) or (EntryIndex >= FEntryCount) then
    Exit;

  Info.Index := EntryIndex;
  Info.VirtualPath := ExtractPoolString(FEntries[EntryIndex].VirtualPathOffset,
    FEntries[EntryIndex].VirtualPathLen);
  Info.PathHash := FEntries[EntryIndex].PathHash;
  SrcIdx := FEntries[EntryIndex].SourceIndex;
  Info.SourceIndex := SrcIdx;
  if (SrcIdx >= 0) and (SrcIdx < FSourceCount) then
  begin
    Info.SourcePath := ExtractPoolString(FSources[SrcIdx].PathOffset,
      FSources[SrcIdx].PathLen);
    Info.SourceKind := TBootSourceKind(FSources[SrcIdx].Kind);
  end;
  Info.DataOffset := FEntries[EntryIndex].DataOffset;
  Info.DataSize := FEntries[EntryIndex].DataSize;
  Info.Flags := FEntries[EntryIndex].Flags;
  Info.LastWriteTime := FEntries[EntryIndex].LastWriteTime;
  Result := True;
end;

function TBootIndexCache.TryGetEntry(const VirtualPath: AnsiString;
  out Info: TBootEntryInfo): Boolean;
var
  Idx: Integer;
begin
  Idx := FindEntryIndex(VirtualPath);
  if Idx >= 0 then
    Result := GetEntryInfo(Idx, Info)
  else
  begin
    GetEntryInfo(-1, Info);
    Result := False;
  end;
end;

function TBootIndexCache.ResolveDiskPath(EntryIndex: Integer): AnsiString;
var
  SrcIdx: Integer;
  SrcPath, VPath, FileNameOnly: AnsiString;
  SlashPos: Integer;
begin
  Result := '';
  if (EntryIndex < 0) or (EntryIndex >= FEntryCount) then
    Exit;
  SrcIdx := FEntries[EntryIndex].SourceIndex;
  if (SrcIdx < 0) or (SrcIdx >= FSourceCount) then
    Exit;

  SrcPath := ExtractPoolString(FSources[SrcIdx].PathOffset, FSources[SrcIdx].PathLen);
  if TBootSourceKind(FSources[SrcIdx].Kind) = bskPakArchive then
  begin
    Result := SrcPath;
    Exit;
  end;

  VPath := ExtractPoolString(FEntries[EntryIndex].VirtualPathOffset,
    FEntries[EntryIndex].VirtualPathLen);
  SlashPos := Length(VPath);
  while (SlashPos > 0) and (VPath[SlashPos] <> '\') do
    Dec(SlashPos);
  if SlashPos > 0 then
    FileNameOnly := Copy(VPath, SlashPos + 1, Length(VPath) - SlashPos)
  else
    FileNameOnly := VPath;

  Result := JoinWindowsPath(SrcPath, FileNameOnly);
end;

function TBootIndexCache.CollectMatchingEntries(const PatternsCSV: AnsiString;
  MaxTotalBytes, MaxSingleFileBytes: Int64; out Indices: TBootIndexArray): Integer;
var
  I, Cap, Count, ActiveIdx: Integer;
  TotalBytes, Sz: Int64;
  VPath: AnsiString;
begin
  Indices := nil;
  Result := 0;
  if FHashDirty then
    RebuildHashIndex;
  if (FActiveEntryCount = 0) or (PatternsCSV = '') then
    Exit;

  Cap := 128;
  SetLength(Indices, Cap);
  Count := 0;
  TotalBytes := 0;

  { Iterate over active hash slots so overridden duplicates are never selected twice }
  for I := 0 to High(FHashSlots) do
  begin
    ActiveIdx := FHashSlots[I];
    if ActiveIdx < 0 then
      Continue;
    if (FEntries[ActiveIdx].Flags and cBootEntryFlagInvalidated) <> 0 then
      Continue;

    Sz := FEntries[ActiveIdx].DataSize;
    if (Sz <= 0) or ((MaxSingleFileBytes > 0) and (Sz > MaxSingleFileBytes)) then
      Continue;
    if (MaxTotalBytes > 0) and (TotalBytes + Sz > MaxTotalBytes) then
      Continue;

    VPath := ExtractPoolString(FEntries[ActiveIdx].VirtualPathOffset,
      FEntries[ActiveIdx].VirtualPathLen);
    if MatchBootPatternList(VPath, PatternsCSV) then
    begin
      if Count >= Cap then
      begin
        Cap := Cap * 2;
        SetLength(Indices, Cap);
      end;
      Indices[Count] := ActiveIdx;
      Inc(Count);
      Inc(TotalBytes, Sz);
    end;
  end;

  SetLength(Indices, Count);
  Result := Count;
end;

{===============================================================================
  TPreloadWorkerThread & TParallelAssetPreloader Implementation
===============================================================================}

constructor TPreloadWorkerThread.Create(AOwner: TParallelAssetPreloader);
begin
  FOwner := AOwner;
  FreeOnTerminate := False;
  inherited Create(False);
end;

procedure TPreloadWorkerThread.Execute;
var
  TaskIdx, TaskCount: Integer;
  CachedPakPath: AnsiString;
  CachedPakHandle: THandle;
begin
  CachedPakPath := '';
  CachedPakHandle := INVALID_HANDLE_VALUE;
  TaskCount := Length(FOwner.FTasks);

  try
    while (not Terminated) and (FOwner.FCancelFlag = 0) do
    begin
      TaskIdx := InterlockedIncrement(FOwner.FNextTaskIndex) - 1;
      if TaskIdx >= TaskCount then
        Break;
      FOwner.ExecuteSingleTask(FOwner.FTasks[TaskIdx], FOwner.FResults[TaskIdx],
        CachedPakPath, CachedPakHandle);
    end;
  finally
    if CachedPakHandle <> INVALID_HANDLE_VALUE then
      CloseHandle(CachedPakHandle);
    if InterlockedDecrement(FOwner.FActiveWorkers) = 0 then
    begin
      FOwner.FEndTick := QpcNow;
      if FOwner.FDoneEvent <> 0 then
        SetEvent(FOwner.FDoneEvent);
    end;
  end;
end;

constructor TParallelAssetPreloader.Create(ThreadCount: Integer);
begin
  inherited Create;
  FThreadCount := ResolvePreloadThreadCount(ThreadCount);
  FNextTaskIndex := 0;
  FActiveWorkers := 0;
  FCancelFlag := 0;
  FRunning := False;
  FStartTick := 0;
  FEndTick := 0;
  FDoneEvent := CreateEvent(nil, True, True, nil);
  FLookupLock := TCriticalSection.Create;
  FillChar(FStats, SizeOf(FStats), 0);
end;

destructor TParallelAssetPreloader.Destroy;
begin
  Clear;
  if FDoneEvent <> 0 then
  begin
    CloseHandle(FDoneEvent);
    FDoneEvent := 0;
  end;
  FLookupLock.Free;
  inherited Destroy;
end;

procedure TParallelAssetPreloader.FreeWorkers;
var
  I: Integer;
begin
  for I := 0 to High(FWorkers) do
  begin
    if FWorkers[I] <> nil then
    begin
      FWorkers[I].WaitFor;
      FWorkers[I].Free;
      FWorkers[I] := nil;
    end;
  end;
  FWorkers := nil;
end;

procedure TParallelAssetPreloader.FreeResultBuffers;
var
  I: Integer;
begin
  for I := 0 to High(FResults) do
  begin
    if FResults[I].Data <> nil then
    begin
      FreeMem(FResults[I].Data);
      FResults[I].Data := nil;
    end;
  end;
  FResults := nil;
end;

procedure TParallelAssetPreloader.Clear;
begin
  if FRunning then
  begin
    Cancel;
    WaitForCompletion(INFINITE);
  end;
  FreeWorkers;
  FLookupLock.Enter;
  try
    FreeResultBuffers;
    FTasks := nil;
    FillChar(FStats, SizeOf(FStats), 0);
  finally
    FLookupLock.Leave;
  end;
end;

function TParallelAssetPreloader.ExecuteSingleTask(const Task: TPreloadTask;
  var OutAsset: TPreloadedAsset; var CachedPakPath: AnsiString;
  var CachedPakHandle: THandle): Boolean;
var
  T0, T1: Int64;
  Handle: THandle;
  CloseLocalHandle: Boolean;
  IsPakSlice: Boolean;
  ReadSize: Int64;
  FileSizeHigh: DWORD;
  FileSizeLow: DWORD;
  Buf: Pointer;
begin
  T0 := QpcNow;
  Result := False;

  OutAsset.VirtualPath := Task.VirtualPath;
  OutAsset.DiskPath := Task.DiskPath;
  OutAsset.Data := nil;
  OutAsset.Size := 0;
  OutAsset.SourceTimestamp := Task.SourceTimestamp;
  OutAsset.Flags := Task.Flags;
  OutAsset.Success := False;
  OutAsset.ErrorCode := 0;
  OutAsset.LoadTimeUs := 0.0;

  if Task.DiskPath = '' then
  begin
    OutAsset.ErrorCode := ERROR_PATH_NOT_FOUND;
    Exit;
  end;

  IsPakSlice := (Task.Flags and cBootEntryFlagLooseFile) = 0;
  CloseLocalHandle := False;

  if IsPakSlice then
  begin
    if (CachedPakHandle <> INVALID_HANDLE_VALUE) and
       SameText(string(CachedPakPath), string(Task.DiskPath)) then
    begin
      Handle := CachedPakHandle;
    end
    else
    begin
      if CachedPakHandle <> INVALID_HANDLE_VALUE then
      begin
        CloseHandle(CachedPakHandle);
        CachedPakHandle := INVALID_HANDLE_VALUE;
        CachedPakPath := '';
      end;
      Handle := CreateFileA(PAnsiChar(Task.DiskPath), GENERIC_READ,
        FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING,
        FILE_ATTRIBUTE_NORMAL, 0);
      if Handle <> INVALID_HANDLE_VALUE then
      begin
        CachedPakHandle := Handle;
        CachedPakPath := Task.DiskPath;
      end;
    end;
  end
  else
  begin
    Handle := CreateFileA(PAnsiChar(Task.DiskPath), GENERIC_READ,
      FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING,
      FILE_ATTRIBUTE_NORMAL or FILE_FLAG_SEQUENTIAL_SCAN, 0);
    CloseLocalHandle := Handle <> INVALID_HANDLE_VALUE;
  end;

  if Handle = INVALID_HANDLE_VALUE then
  begin
    OutAsset.ErrorCode := GetLastError;
    Exit;
  end;

  Buf := nil;
  try
    ReadSize := Task.DataSize;
    if (not IsPakSlice) and (ReadSize <= 0) then
    begin
      FileSizeHigh := 0;
      FileSizeLow := GetFileSize(Handle, @FileSizeHigh);
      if (FileSizeLow = INVALID_FILE_SIZE) and (GetLastError <> NO_ERROR) then
      begin
        OutAsset.ErrorCode := GetLastError;
        Exit;
      end;
      ReadSize := (Int64(FileSizeHigh) shl 32) or Int64(FileSizeLow);
    end;

    if ReadSize < 0 then
    begin
      OutAsset.ErrorCode := ERROR_INVALID_DATA;
      Exit;
    end;

    if IsPakSlice and (Task.DataOffset > 0) then
    begin
      if not WinSeek64(Handle, Task.DataOffset) then
      begin
        OutAsset.ErrorCode := GetLastError;
        Exit;
      end;
    end;

    if ReadSize > 0 then
    begin
      GetMem(Buf, Integer(ReadSize));
      if not WinReadExact(Handle, Buf, ReadSize) then
      begin
        OutAsset.ErrorCode := GetLastError;
        FreeMem(Buf);
        Buf := nil;
        Exit;
      end;
      if (Task.Flags and cBootEntryFlagEncrypted) <> 0 then
        FastBootXorPakBuffer(Buf^, 0, ReadSize);
    end;

    OutAsset.Data := Buf;
    OutAsset.Size := ReadSize;
    OutAsset.Success := True;
    Buf := nil;
    Result := True;
  finally
    if Buf <> nil then
      FreeMem(Buf);
    if CloseLocalHandle then
      CloseHandle(Handle);
    T1 := QpcNow;
    OutAsset.LoadTimeUs := QpcElapsedUs(T0, T1);
  end;
end;

procedure TParallelAssetPreloader.FinalizeStats(UsedThreads: Integer);
var
  I: Integer;
begin
  FillChar(FStats, SizeOf(FStats), 0);
  FStats.RequestedCount := Length(FTasks);
  FStats.WorkerThreads := UsedThreads;
  FStats.WallTimeMs := QpcElapsedMs(FStartTick, FEndTick);

  for I := 0 to High(FResults) do
  begin
    if FResults[I].Success then
    begin
      Inc(FStats.LoadedCount);
      Inc(FStats.TotalBytesLoaded, FResults[I].Size);
      FStats.SumWorkerTimeMs := FStats.SumWorkerTimeMs + (FResults[I].LoadTimeUs / 1000.0);
    end
    else if FResults[I].VirtualPath = '' then
      Inc(FStats.SkippedCount)
    else
      Inc(FStats.FailedCount);
  end;

  if (FStats.WallTimeMs > 0.0001) and (FStats.TotalBytesLoaded > 0) then
    FStats.ThroughputMBPerSec :=
      ((FStats.TotalBytesLoaded * 1.0) / (1024.0 * 1024.0)) / (FStats.WallTimeMs / 1000.0)
  else
    FStats.ThroughputMBPerSec := 0.0;
end;

function TParallelAssetPreloader.StartAsync(const Tasks: TPreloadTaskArray): Boolean;
var
  I, ActualThreads: Integer;
begin
  Clear;

  if Length(Tasks) = 0 then
  begin
    FStartTick := QpcNow;
    FEndTick := FStartTick;
    FinalizeStats(0);
    Result := True;
    Exit;
  end;

  SetLength(FTasks, Length(Tasks));
  for I := 0 to High(Tasks) do
    FTasks[I] := Tasks[I];

  SetLength(FResults, Length(Tasks));
  for I := 0 to High(FResults) do
  begin
    FResults[I].VirtualPath := '';
    FResults[I].DiskPath := '';
    FResults[I].Data := nil;
    FResults[I].Size := 0;
    FResults[I].SourceTimestamp := 0;
    FResults[I].Flags := 0;
    FResults[I].Success := False;
    FResults[I].ErrorCode := 0;
    FResults[I].LoadTimeUs := 0.0;
  end;

  ActualThreads := FThreadCount;
  if ActualThreads > Length(FTasks) then
    ActualThreads := Length(FTasks);
  if ActualThreads < 1 then
    ActualThreads := 1;

  FNextTaskIndex := 0;
  FCancelFlag := 0;
  FActiveWorkers := ActualThreads;
  FRunning := True;
  ResetEvent(FDoneEvent);
  FStartTick := QpcNow;
  FEndTick := FStartTick;

  SetLength(FWorkers, ActualThreads);
  for I := 0 to ActualThreads - 1 do
    FWorkers[I] := TPreloadWorkerThread.Create(Self);

  Result := True;
end;

function TParallelAssetPreloader.StartFromIndexAsync(IndexCache: TBootIndexCache;
  const PatternsCSV: AnsiString; MaxTotalBytes, MaxSingleBytes: Int64): Integer;
var
  Indices: TBootIndexArray;
  Tasks: TPreloadTaskArray;
  Info: TBootEntryInfo;
  I, Count: Integer;
begin
  Result := 0;
  if IndexCache = nil then
    Exit;
  Count := IndexCache.CollectMatchingEntries(PatternsCSV, MaxTotalBytes, MaxSingleBytes, Indices);
  if Count = 0 then
    Exit;

  SetLength(Tasks, Count);
  for I := 0 to Count - 1 do
  begin
    IndexCache.GetEntryInfo(Indices[I], Info);
    Tasks[I].VirtualPath := Info.VirtualPath;
    Tasks[I].DiskPath := IndexCache.ResolveDiskPath(Indices[I]);
    Tasks[I].DataOffset := Info.DataOffset;
    Tasks[I].DataSize := Info.DataSize;
    Tasks[I].Flags := Info.Flags;
    Tasks[I].SourceTimestamp := Info.LastWriteTime;
  end;

  if StartAsync(Tasks) then
    Result := Count;
end;

function TParallelAssetPreloader.WaitForCompletion(TimeoutMs: Cardinal): Boolean;
var
  WaitRes: DWORD;
  UsedThreads: Integer;
begin
  if not FRunning then
  begin
    Result := True;
    Exit;
  end;

  WaitRes := WaitForSingleObject(FDoneEvent, TimeoutMs);
  if WaitRes <> WAIT_OBJECT_0 then
  begin
    Result := False;
    Exit;
  end;

  UsedThreads := Length(FWorkers);
  FreeWorkers;
  FRunning := False;
  FinalizeStats(UsedThreads);
  Result := True;
end;

procedure TParallelAssetPreloader.Cancel;
begin
  InterlockedExchange(FCancelFlag, 1);
end;

function TParallelAssetPreloader.IsRunning: Boolean;
begin
  Result := FRunning and (WaitForSingleObject(FDoneEvent, 0) <> WAIT_OBJECT_0);
end;

function TParallelAssetPreloader.PreloadSync(const Tasks: TPreloadTaskArray): TPreloadStats;
begin
  StartAsync(Tasks);
  WaitForCompletion(INFINITE);
  Result := FStats;
end;

function TParallelAssetPreloader.PreloadSequential(const Tasks: TPreloadTaskArray): TPreloadStats;
var
  I: Integer;
  CachedPakPath: AnsiString;
  CachedPakHandle: THandle;
begin
  Clear;
  SetLength(FTasks, Length(Tasks));
  for I := 0 to High(Tasks) do
    FTasks[I] := Tasks[I];

  SetLength(FResults, Length(Tasks));
  CachedPakPath := '';
  CachedPakHandle := INVALID_HANDLE_VALUE;

  FStartTick := QpcNow;
  try
    for I := 0 to High(FTasks) do
      ExecuteSingleTask(FTasks[I], FResults[I], CachedPakPath, CachedPakHandle);
  finally
    if CachedPakHandle <> INVALID_HANDLE_VALUE then
      CloseHandle(CachedPakHandle);
  end;
  FEndTick := QpcNow;
  FinalizeStats(1);
  Result := FStats;
end;

function TParallelAssetPreloader.GetStats: TPreloadStats;
begin
  if FRunning and (WaitForSingleObject(FDoneEvent, 0) = WAIT_OBJECT_0) then
    WaitForCompletion(INFINITE);
  Result := FStats;
end;

function TParallelAssetPreloader.GetResultCount: Integer;
begin
  Result := Length(FResults);
end;

function TParallelAssetPreloader.GetResult(Index: Integer;
  out Asset: TPreloadedAsset): Boolean;
begin
  Asset.VirtualPath := '';
  Asset.DiskPath := '';
  Asset.Data := nil;
  Asset.Size := 0;
  Asset.SourceTimestamp := 0;
  Asset.Flags := 0;
  Asset.Success := False;
  Asset.ErrorCode := 0;
  Asset.LoadTimeUs := 0.0;
  Result := False;

  if FRunning then
    WaitForCompletion(INFINITE);

  if (Index < 0) or (Index >= Length(FResults)) then
    Exit;
  Asset := FResults[Index];
  Result := True;
end;

function TParallelAssetPreloader.TryFindAsset(const VirtualPath: AnsiString;
  out Asset: TPreloadedAsset): Boolean;
var
  Norm: AnsiString;
  I: Integer;
begin
  GetResult(-1, Asset);
  Result := False;
  if FRunning then
    WaitForCompletion(INFINITE);

  Norm := NormalizeBootVirtualPath(VirtualPath);
  for I := 0 to High(FResults) do
  begin
    if FResults[I].Success and
       (NormalizeBootVirtualPath(FResults[I].VirtualPath) = Norm) then
    begin
      Asset := FResults[I];
      Result := True;
      Exit;
    end;
  end;
end;

function TParallelAssetPreloader.DrainToSink(Sink: TFastBootAssetSink;
  UserData: Pointer; FreeBuffersAfterDrain: Boolean): Integer;
var
  I: Integer;
begin
  Result := 0;
  if FRunning then
    WaitForCompletion(INFINITE);
  if not Assigned(Sink) then
    Exit;

  for I := 0 to High(FResults) do
  begin
    if FResults[I].Success then
    begin
      Sink(FResults[I].VirtualPath, FResults[I].Data, FResults[I].Size,
        FResults[I].SourceTimestamp, UserData);
      Inc(Result);
      if FreeBuffersAfterDrain and (FResults[I].Data <> nil) then
      begin
        FreeMem(FResults[I].Data);
        FResults[I].Data := nil;
      end;
    end;
  end;
end;

{===============================================================================
  TBootTelemetryTracker & TFastBootManager Implementation
===============================================================================}

constructor TBootTelemetryTracker.Create;
begin
  inherited Create;
  Reset;
end;

procedure TBootTelemetryTracker.Reset;
var
  P: TBootPhase;
begin
  FBootStartTick := 0;
  FMenuReadyTick := 0;
  for P := Low(TBootPhase) to High(TBootPhase) do
  begin
    FPhaseStartTicks[P] := 0;
    FPhaseAccumMs[P] := 0.0;
    FPhaseActive[P] := False;
  end;
  FIndexedEntries := 0;
  FPreloadFilesLoaded := 0;
  FPreloadBytesLoaded := 0;
  FPreloadWorkerWallMs := 0.0;
  FUsedWarmCache := False;
  FSkippedHelloScreen := False;
end;

procedure TBootTelemetryTracker.BeginBoot;
begin
  Reset;
  FBootStartTick := QpcNow;
end;

procedure TBootTelemetryTracker.BeginPhase(Phase: TBootPhase);
begin
  FPhaseStartTicks[Phase] := QpcNow;
  FPhaseActive[Phase] := True;
end;

procedure TBootTelemetryTracker.EndPhase(Phase: TBootPhase);
var
  NowTick: Int64;
begin
  if not FPhaseActive[Phase] then
    Exit;
  NowTick := QpcNow;
  FPhaseAccumMs[Phase] := FPhaseAccumMs[Phase] + QpcElapsedMs(FPhaseStartTicks[Phase], NowTick);
  FPhaseActive[Phase] := False;
end;

procedure TBootTelemetryTracker.RecordPhaseMs(Phase: TBootPhase; ElapsedMs: Double);
begin
  if ElapsedMs > 0.0 then
    FPhaseAccumMs[Phase] := FPhaseAccumMs[Phase] + ElapsedMs;
end;

procedure TBootTelemetryTracker.MarkMenuReady;
begin
  FMenuReadyTick := QpcNow;
end;

procedure TBootTelemetryTracker.SetBootMetadata(IndexedEntries, PreloadFiles: Integer;
  PreloadBytes: Int64; PreloadWallMs: Double;
  UsedWarmCache, SkippedHelloScreen: Boolean);
begin
  FIndexedEntries := IndexedEntries;
  FPreloadFilesLoaded := PreloadFiles;
  FPreloadBytesLoaded := PreloadBytes;
  FPreloadWorkerWallMs := PreloadWallMs;
  FUsedWarmCache := UsedWarmCache;
  FSkippedHelloScreen := SkippedHelloScreen;
end;

function TBootTelemetryTracker.GetReport: TBootTimingReport;
var
  EndTick: Int64;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.WindowMs := FPhaseAccumMs[bpWindow];
  Result.OpenGLMs := FPhaseAccumMs[bpOpenGL];
  Result.PakIndexMs := FPhaseAccumMs[bpPakIndex];
  Result.ScriptCompileMs := FPhaseAccumMs[bpScriptCompile];
  Result.AudioMs := FPhaseAccumMs[bpAudio];
  Result.CacheLoadMs := FPhaseAccumMs[bpCacheLoad];
  Result.PreloadWaitMs := FPhaseAccumMs[bpPreloadWait];
  Result.PreloadWorkerWallMs := FPreloadWorkerWallMs;
  Result.PreloadFilesLoaded := FPreloadFilesLoaded;
  Result.PreloadBytesLoaded := FPreloadBytesLoaded;
  Result.IndexedEntries := FIndexedEntries;
  Result.UsedWarmCache := FUsedWarmCache;
  Result.SkippedHelloScreen := FSkippedHelloScreen;

  if FBootStartTick > 0 then
  begin
    if FMenuReadyTick > FBootStartTick then
      EndTick := FMenuReadyTick
    else
      EndTick := QpcNow;
    Result.TotalToMenuMs := QpcElapsedMs(FBootStartTick, EndTick);
  end
  else
    Result.TotalToMenuMs :=
      Result.WindowMs + Result.OpenGLMs + Result.PakIndexMs +
      Result.ScriptCompileMs + Result.AudioMs;
end;

function FormatBootTimingReport(const Report: TBootTimingReport): AnsiString;
var
  WarmTag, HelloTag: string;
begin
  if Report.UsedWarmCache then
    WarmTag := 'WARM_CACHE'
  else
    WarmTag := 'COLD_SCAN';
  if Report.SkippedHelloScreen then
    HelloTag := 'SKIPPED'
  else
    HelloTag := 'SHOWN';

  Result := AnsiString(Format(
    'FastBoot Telemetry [%s | HelloScreen=%s]: ' +
    'TotalToMenu=%.2f ms (Window=%.2f, OpenGL=%.2f, PakIndex=%.2f, ' +
    'ScriptCompile=%.2f, Audio=%.2f, CacheLoad=%.2f, PreloadWait=%.2f) | ' +
    'Indexed=%d entries | Preloaded=%d files (%.2f MiB in %.2f ms bg wall)',
    [WarmTag, HelloTag,
     Report.TotalToMenuMs, Report.WindowMs, Report.OpenGLMs, Report.PakIndexMs,
     Report.ScriptCompileMs, Report.AudioMs, Report.CacheLoadMs, Report.PreloadWaitMs,
     Report.IndexedEntries, Report.PreloadFilesLoaded,
     (Report.PreloadBytesLoaded * 1.0) / (1024.0 * 1024.0),
     Report.PreloadWorkerWallMs]));
end;

constructor TFastBootManager.Create;
begin
  Create(DefaultFastBootConfig);
end;

constructor TFastBootManager.Create(const Config: TFastBootConfig);
begin
  inherited Create;
  FConfig := Config;
  FIndexCache := TBootIndexCache.Create;
  FPreloader := TParallelAssetPreloader.Create(Config.PreloadThreads);
  FTelemetry := TBootTelemetryTracker.Create;
  FUsedWarmCache := False;
end;

destructor TFastBootManager.Destroy;
begin
  FPreloader.Free;
  FIndexCache.Free;
  FTelemetry.Free;
  inherited Destroy;
end;

procedure TFastBootManager.ApplyConfig(const Config: TFastBootConfig);
var
  NewThreads: Integer;
begin
  FConfig := Config;
  NewThreads := ResolvePreloadThreadCount(Config.PreloadThreads);
  if (FPreloader = nil) or (FPreloader.ThreadCount <> NewThreads) then
  begin
    FPreloader.Free;
    FPreloader := TParallelAssetPreloader.Create(NewThreads);
  end;
end;

function TFastBootManager.GetConfig: TFastBootConfig;
begin
  Result := FConfig;
end;

function TFastBootManager.ShouldSkipHelloScreen: Boolean;
begin
  Result := FConfig.Enabled and FConfig.SkipHelloScreen;
end;

function TFastBootManager.InitializeIndex(const GameRootDir: AnsiString;
  const ModDirs: array of AnsiString): Boolean;
var
  LoadStatus: TBootCacheLoadStatus;
  ScanStats: TBootScanStats;
begin
  FUsedWarmCache := False;
  FTelemetry.BeginPhase(bpPakIndex);
  try
    if FConfig.Enabled and FConfig.UsePersistentIndexCache and (FConfig.CacheFilePath <> '') then
    begin
      FTelemetry.BeginPhase(bpCacheLoad);
      LoadStatus := FIndexCache.LoadFromFile(FConfig.CacheFilePath, True, False);
      FTelemetry.EndPhase(bpCacheLoad);
      if LoadStatus = bclsOk then
      begin
        FUsedWarmCache := True;
        Result := True;
        Exit;
      end;
    end;

    ScanStats := FIndexCache.ScanGameRoot(GameRootDir, ModDirs,
      FConfig.Enabled and FConfig.ParallelPakScan, FConfig.PreloadThreads);
    if FConfig.Enabled and FConfig.UsePersistentIndexCache and (FConfig.CacheFilePath <> '') then
      FIndexCache.SaveToFile(FConfig.CacheFilePath);

    Result := ScanStats.EntriesIndexed >= 0;
  finally
    FTelemetry.EndPhase(bpPakIndex);
  end;
end;

function TFastBootManager.StartCriticalAssetWarmupAsync: Integer;
begin
  Result := 0;
  if (not FConfig.Enabled) or (not FConfig.WarmupCriticalAssets) then
    Exit;
  Result := FPreloader.StartFromIndexAsync(FIndexCache,
    FConfig.CriticalAssetPatterns, FConfig.MaxPreloadBytes,
    FConfig.MaxSinglePreloadBytes);
end;

function TFastBootManager.FinishWarmupAndDrain(Sink: TFastBootAssetSink;
  UserData: Pointer): Integer;
begin
  FTelemetry.BeginPhase(bpPreloadWait);
  try
    FPreloader.WaitForCompletion(INFINITE);
    if Assigned(Sink) then
      Result := FPreloader.DrainToSink(Sink, UserData, True)
    else
      Result := FPreloader.GetStats.LoadedCount;
  finally
    FTelemetry.EndPhase(bpPreloadWait);
  end;
end;

function TFastBootManager.GetTimingReport: TBootTimingReport;
var
  PStats: TPreloadStats;
begin
  PStats := FPreloader.GetStats;
  FTelemetry.SetBootMetadata(FIndexCache.ActiveEntryCount,
    PStats.LoadedCount, PStats.TotalBytesLoaded, PStats.WallTimeMs,
    FUsedWarmCache, ShouldSkipHelloScreen);
  Result := FTelemetry.GetReport;
end;

{===============================================================================
  Global FastBoot Singleton
===============================================================================}

function GlobalFastBoot: TFastBootManager;
begin
  if GGlobalFastBoot = nil then
    GGlobalFastBoot := TFastBootManager.Create(DefaultFastBootConfig);
  Result := GGlobalFastBoot;
end;

function InitGlobalFastBoot(const Config: TFastBootConfig): TFastBootManager;
begin
  if GGlobalFastBoot = nil then
    GGlobalFastBoot := TFastBootManager.Create(Config)
  else
    GGlobalFastBoot.ApplyConfig(Config);
  Result := GGlobalFastBoot;
end;

function InitGlobalFastBoot(const IniPath: AnsiString): TFastBootManager;
begin
  Result := InitGlobalFastBoot(LoadFastBootConfigFromIni(IniPath));
end;

procedure ShutdownGlobalFastBoot;
begin
  FreeAndNil(GGlobalFastBoot);
end;

{===============================================================================
  Synthetic Cossacks 3 PACK Archive Writer (for Testing & Tooling)
===============================================================================}

function WriteSyntheticPakFile(const PakPath: AnsiString;
  const VirtualPaths: array of AnsiString;
  const Payloads: array of AnsiString;
  Encrypted: Boolean): Boolean;
var
  Count, I, NameLen, PayloadLen: Integer;
  Handle: THandle;
  Hdr: TC3PakHeader;
  Offsets: array of Int64;
  TableBuf: array of Byte;
  TableSize, PosInTable: Integer;
  EntryHdr: TC3PakFileHeader;
  TmpPayload: array of Byte;
  CurOffset: Int64;
begin
  Result := False;
  Count := Length(VirtualPaths);
  if (PakPath = '') or (Count <> Length(Payloads)) then
    Exit;

  EnsureParentDirExists(PakPath);
  Handle := CreateFileA(PAnsiChar(PakPath), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;

  try
    FillChar(Hdr, SizeOf(Hdr), 0);
    Hdr.Signature[0] := 'P';
    Hdr.Signature[1] := 'A';
    Hdr.Signature[2] := 'C';
    Hdr.Signature[3] := 'K';
    if Encrypted then
      Hdr.Encrypted := 1
    else
      Hdr.Encrypted := 0;
    Hdr.EntryCount := Count;
    Hdr.TableOffset := SizeOf(TC3PakHeader);

    if not WinWriteExact(Handle, @Hdr, SizeOf(Hdr)) then
      Exit;

    SetLength(Offsets, Count);
    CurOffset := SizeOf(TC3PakHeader);

    for I := 0 to Count - 1 do
    begin
      Offsets[I] := CurOffset;
      PayloadLen := Length(Payloads[I]);
      if PayloadLen > 0 then
      begin
        if Encrypted then
        begin
          SetLength(TmpPayload, PayloadLen);
          Move(Payloads[I][1], TmpPayload[0], PayloadLen);
          FastBootXorPakBuffer(TmpPayload[0], 0, PayloadLen);
          if not WinWriteExact(Handle, @TmpPayload[0], PayloadLen) then
            Exit;
        end
        else
        begin
          if not WinWriteExact(Handle, @Payloads[I][1], PayloadLen) then
            Exit;
        end;
        Inc(CurOffset, PayloadLen);
      end;
    end;

    Hdr.TableOffset := CurOffset;

    { Build serialized table buffer so encryption matches OSWPak.pas byte-for-byte }
    TableSize := 0;
    for I := 0 to Count - 1 do
      Inc(TableSize, SizeOf(TC3PakFileHeader) + Length(VirtualPaths[I]));

    if TableSize > 0 then
    begin
      SetLength(TableBuf, TableSize);
      PosInTable := 0;
      for I := 0 to Count - 1 do
      begin
        NameLen := Length(VirtualPaths[I]);
        EntryHdr.Offset := Offsets[I];
        EntryHdr.Size := Length(Payloads[I]);
        EntryHdr.NameLength := NameLen;
        if Encrypted then
          EntryHdr.Flags := LongInt(cBootEntryFlagEncrypted)
        else
          EntryHdr.Flags := 0;
        Move(EntryHdr, TableBuf[PosInTable], SizeOf(TC3PakFileHeader));
        Inc(PosInTable, SizeOf(TC3PakFileHeader));
        if NameLen > 0 then
        begin
          Move(VirtualPaths[I][1], TableBuf[PosInTable], NameLen);
          Inc(PosInTable, NameLen);
        end;
      end;

      if Encrypted then
        FastBootXorPakBuffer(TableBuf[0], 0, TableSize);

      if not WinWriteExact(Handle, @TableBuf[0], TableSize) then
        Exit;
    end;

    { Patch final header with TableOffset }
    if not WinSeek64(Handle, 0) then
      Exit;
    if not WinWriteExact(Handle, @Hdr, SizeOf(Hdr)) then
      Exit;

    Result := True;
  finally
    CloseHandle(Handle);
  end;
end;

{===============================================================================
  Live Self-Test & 500-File Benchmark Suite (RunFastBootSelfTest)
===============================================================================}

type
  PSinkVerifyState = ^TSinkVerifyState;
  TSinkVerifyState = record
    Count: Integer;
    TotalBytes: Int64;
    CombinedCrc: LongWord;
  end;

procedure SelfTestAssetSink(const VirtualPath: AnsiString; Data: Pointer;
  Size: Int64; SourceTimestamp: Int64; UserData: Pointer);
var
  State: PSinkVerifyState;
begin
  if (VirtualPath = '') or (SourceTimestamp < 0) then ;
  State := PSinkVerifyState(UserData);
  if State = nil then
    Exit;
  Inc(State^.Count);
  Inc(State^.TotalBytes, Size);
  if (Data <> nil) and (Size > 0) then
    State^.CombinedCrc := State^.CombinedCrc xor ComputeBootCRC32(Data, LongWord(Size), 0);
end;

procedure DeleteDirectoryTreeRecursive(const DirPath: AnsiString);
var
  FindHandle: THandle;
  FindData: TWin32FindDataA;
  SearchMask, Name, FullPath: AnsiString;
begin
  if DirPath = '' then
    Exit;
  SearchMask := JoinWindowsPath(DirPath, '*');
  FindHandle := FindFirstFileA(PAnsiChar(SearchMask), FindData);
  if FindHandle <> INVALID_HANDLE_VALUE then
  begin
    try
      repeat
        Name := AnsiString(FindData.cFileName);
        if (Name = '.') or (Name = '..') then
          Continue;
        FullPath := JoinWindowsPath(DirPath, Name);
        if (FindData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
          DeleteDirectoryTreeRecursive(FullPath)
        else
          DeleteFileA(PAnsiChar(FullPath));
      until not FindNextFileA(FindHandle, FindData);
    finally
      Windows.FindClose(FindHandle);
    end;
  end;
  RemoveDirectoryA(PAnsiChar(DirPath));
end;

function WriteRawTextFile(const FilePath, Content: AnsiString): Boolean;
var
  Handle: THandle;
begin
  Result := False;
  EnsureParentDirExists(FilePath);
  Handle := CreateFileA(PAnsiChar(FilePath), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;
  try
    if Length(Content) > 0 then
      Result := WinWriteExact(Handle, @Content[1], Length(Content))
    else
      Result := True;
  finally
    CloseHandle(Handle);
  end;
end;

function FlipByteInFile(const FilePath: AnsiString; ByteOffset: Int64): Boolean;
var
  Handle: THandle;
  B: Byte;
begin
  Result := False;
  Handle := CreateFileA(PAnsiChar(FilePath), GENERIC_READ or GENERIC_WRITE,
    0, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;
  try
    if not WinSeek64(Handle, ByteOffset) then
      Exit;
    if not WinReadExact(Handle, @B, 1) then
      Exit;
    B := B xor $5A;
    if not WinSeek64(Handle, ByteOffset) then
      Exit;
    Result := WinWriteExact(Handle, @B, 1);
  finally
    CloseHandle(Handle);
  end;
end;

function BumpFileMTime(const FilePath: AnsiString; DeltaTicks100ns: Int64): Boolean;
var
  Handle: THandle;
  FtCreate, FtAccess, FtWrite: TFileTime;
  NewTime: Int64;
begin
  Result := False;
  Handle := CreateFileA(PAnsiChar(FilePath), cFileWriteAttributes or DWORD(GENERIC_READ),
    FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
  if Handle = INVALID_HANDLE_VALUE then
    Exit;
  try
    if not GetFileTime(Handle, @FtCreate, @FtAccess, @FtWrite) then
      Exit;
    NewTime := FileTimeToInt64(FtWrite) + DeltaTicks100ns;
    FtWrite.dwLowDateTime := DWORD(NewTime and $FFFFFFFF);
    FtWrite.dwHighDateTime := DWORD(NewTime shr 32);
    Result := SetFileTime(Handle, @FtCreate, @FtAccess, @FtWrite);
  finally
    CloseHandle(Handle);
  end;
end;

function RunFastBootSelfTest(const TempWorkDir: AnsiString;
  out Report: TFastBootSelfTestReport): Boolean;
const
  cTest50kEntries = 50000;
  cBenchFiles     = 500;
  cBenchFileSize  = 16384; { 16 KiB x 500 = 8 MiB synthetic tree }
var
  WorkDir, IniPath, Cache50kPath, GameRoot, CacheRealPath: AnsiString;
  PakPlainPath, PakEncPath, ModDir, SubDir, FilePath: AnsiString;
  CfgIn, CfgOut: TFastBootConfig;
  Cache50k, Cache50kReload, CacheReal, CacheReload: TBootIndexCache;
  Preloader: TParallelAssetPreloader;
  Mgr: TFastBootManager;
  I, J, SrcIdx, QueuedCount, DrainedCount: Integer;
  LoadStatus: TBootCacheLoadStatus;
  EntryInfo: TBootEntryInfo;
  FileSizeTmp, MTimeTmp: Int64;
  IsDirTmp: Boolean;
  PlainNames, PlainData, EncNames, EncData: array of AnsiString;
  ModDirsArr: array of AnsiString;
  Tasks: TPreloadTaskArray;
  PayloadBuf: AnsiString;
  ExpectedCrcXor, SeqCrcXor, ParCrcXor: LongWord;
  SeqStats, ParStats: TPreloadStats;
  AssetItem: TPreloadedAsset;
  SinkState: TSinkVerifyState;
  TimingRep: TBootTimingReport;
  OverlapStart, OverlapEnd: Int64;
  VPath: AnsiString;

  procedure AssertCond(Cond: Boolean; const Msg: AnsiString);
  begin
    if Cond then
      Inc(Report.TestsPassed)
    else
    begin
      Inc(Report.TestsFailed);
      if Report.FailureMessage = '' then
        Report.FailureMessage := Msg;
    end;
  end;

begin
  { Initialize report cleanly }
  Report.Passed := False;
  Report.TestsPassed := 0;
  Report.TestsFailed := 0;
  Report.FailureMessage := '';
  Report.EntryCount50k := 0;
  Report.Cache50kSaveMs := 0.0;
  Report.Cache50kLoadMs := 0.0;
  Report.Cache50kSizeBytes := 0;
  Report.BenchFileCount := 0;
  Report.BenchTotalBytes := 0;
  Report.BenchThreads := 0;
  Report.BenchSequentialMs := 0.0;
  Report.BenchParallelMs := 0.0;
  Report.BenchSpeedup := 0.0;
  Report.BenchSequentialMBps := 0.0;
  Report.BenchParallelMBps := 0.0;
  Report.BenchAsyncOverlapMs := 0.0;
  Report.StaleInvalidationVerified := False;
  Report.CrcCorruptionRejected := False;
  Report.SummaryText := '';

  WorkDir := StripTrailingSlash(TempWorkDir);
  if WorkDir = '' then
    WorkDir := '.local\fastboot_selftest_tmp';

  DeleteDirectoryTreeRecursive(WorkDir);
  ForceDirectories(string(WorkDir));

  try
    { -----------------------------------------------------------------------
      TEST 1: [FastBoot] INI Config Round-Trip & Thread Resolution
    ----------------------------------------------------------------------- }
    IniPath := JoinWindowsPath(WorkDir, 'fastboot_test.ini');
    CfgIn := DefaultFastBootConfig;
    AssertCond(CfgIn.Enabled and CfgIn.SkipHelloScreen and CfgIn.ParallelPakScan and
               CfgIn.UsePersistentIndexCache and CfgIn.WarmupCriticalAssets and
               (CfgIn.PreloadThreads = 0) and
               (CfgIn.CacheFilePath = cFastBootDefaultCachePath),
               'DefaultFastBootConfig defaults mismatch');
    AssertCond((ResolvePreloadThreadCount(0) >= 1) and
               (ResolvePreloadThreadCount(0) <= cFastBootMaxThreads) and
               (ResolvePreloadThreadCount(99) = cFastBootMaxThreads),
               'ResolvePreloadThreadCount clamp failed');

    CfgIn.SkipHelloScreen := False;
    CfgIn.PreloadThreads := 4;
    CfgIn.CacheFilePath := '.local\custom_cache.bin';
    SaveFastBootConfigToIni(IniPath, CfgIn);
    CfgOut := LoadFastBootConfigFromIni(IniPath);
    AssertCond((CfgOut.Enabled = CfgIn.Enabled) and
               (CfgOut.SkipHelloScreen = False) and
               (CfgOut.PreloadThreads = 4) and
               (CfgOut.CacheFilePath = '.local\custom_cache.bin') and
               (CfgOut.ParallelPakScan = CfgIn.ParallelPakScan) and
               (CfgOut.WarmupCriticalAssets = CfgIn.WarmupCriticalAssets),
               'INI config round-trip mismatch');

    { -----------------------------------------------------------------------
      TEST 2: 50,000-Entry Persistent Binary Index Cache Save/Load Benchmark
    ----------------------------------------------------------------------- }
    Cache50kPath := JoinWindowsPath(WorkDir, 'index_50k.bin');
    Cache50k := TBootIndexCache.Create;
    Cache50kReload := TBootIndexCache.Create;
    try
      Cache50k.Reserve(4, cTest50kEntries, cTest50kEntries * 48);
      SrcIdx := Cache50k.AddSource('synthetic_big.pak', bskPakArchive, 0,
        Int64(512) * 1024 * 1024, Int64(133500000000000000), 1);

      for I := 0 to cTest50kEntries - 1 do
      begin
        VPath := AnsiString(Format('data\assets\grp_%2.2d\item_%5.5d.dds', [I mod 64, I]));
        Cache50k.AddEntry(VPath, SrcIdx, Int64(I) * 4096, 4096,
          cBootEntryFlagEncrypted, Int64(133500000000000000));
      end;
      Cache50k.RebuildHashIndex;

      AssertCond(Cache50k.SaveToFile(Cache50kPath), 'SaveToFile(50k) failed');
      Report.Cache50kSaveMs := Cache50k.LastSaveMs;
      if QueryFileStamp(Cache50kPath, FileSizeTmp, MTimeTmp, IsDirTmp) then
        Report.Cache50kSizeBytes := FileSizeTmp;

      LoadStatus := Cache50kReload.LoadFromFile(Cache50kPath, False, False);
      Report.Cache50kLoadMs := Cache50kReload.LastLoadMs;
      Report.EntryCount50k := Cache50kReload.EntryCount;

      AssertCond(LoadStatus = bclsOk, 'LoadFromFile(50k) did not return bclsOk');
      AssertCond(Cache50kReload.EntryCount = cTest50kEntries, '50k entry count mismatch');
      AssertCond(Cache50kReload.TryGetEntry('data/assets/grp_00/item_00000.dds', EntryInfo) and
                 (EntryInfo.DataOffset = 0) and (EntryInfo.DataSize = 4096),
                 '50k lookup #0 failed');
      AssertCond(Cache50kReload.TryGetEntry('DATA\ASSETS\GRP_15\ITEM_49999.DDS', EntryInfo) and
                 (EntryInfo.DataOffset = Int64(49999) * 4096),
                 '50k lookup #49999 failed');

      { ---------------------------------------------------------------------
        TEST 3: CRC32 Corruption Rejection & Bad Magic Detection
      --------------------------------------------------------------------- }
      AssertCond(FlipByteInFile(Cache50kPath, SizeOf(TBootIndexFileHeader) + 64),
                 'Failed to flip payload byte for CRC test');
      LoadStatus := Cache50kReload.LoadFromFile(Cache50kPath, False, False);
      Report.CrcCorruptionRejected := (LoadStatus = bclsCorruptCrc) and (Cache50kReload.EntryCount = 0);
      AssertCond(Report.CrcCorruptionRejected,
                 'CRC32 corruption was not rejected');

      AssertCond(FlipByteInFile(Cache50kPath, 0), 'Failed to flip magic byte');
      LoadStatus := Cache50kReload.LoadFromFile(Cache50kPath, False, False);
      AssertCond((LoadStatus = bclsBadMagic) and (Cache50kReload.EntryCount = 0),
                 'Corrupt magic header was not rejected');
    finally
      Cache50k.Free;
      Cache50kReload.Free;
    end;

    { -----------------------------------------------------------------------
      TEST 4: Real .pak (Plain + XOR Encrypted) + Mod Override + Stale MTime
    ----------------------------------------------------------------------- }
    GameRoot := JoinWindowsPath(WorkDir, 'game_root');
    ModDir := JoinWindowsPath(WorkDir, 'mod_override');
    ForceDirectories(string(JoinWindowsPath(GameRoot, 'data\gui')));
    ForceDirectories(string(JoinWindowsPath(ModDir, 'data\gui')));

    PakPlainPath := JoinWindowsPath(GameRoot, '01_base.pak');
    PakEncPath := JoinWindowsPath(GameRoot, '02_patch.pak');

    SetLength(PlainNames, 3);
    SetLength(PlainData, 3);
    PlainNames[0] := '.\data\gui\menu.dds';
    PlainData[0] := 'BASE_PAK_MENU_PAYLOAD_12345';
    PlainNames[1] := '.\data\fonts\main.fnt';
    PlainData[1] := 'BASE_PAK_FONT_DATA';
    PlainNames[2] := '.\data\scripts\core.script';
    PlainData[2] := 'procedure BootMain; begin end;';
    AssertCond(WriteSyntheticPakFile(PakPlainPath, PlainNames, PlainData, False),
               'WriteSyntheticPakFile(plain) failed');

    SetLength(EncNames, 2);
    SetLength(EncData, 2);
    EncNames[0] := '.\data\shaders\water.glsl';
    EncData[0] := 'void main() { gl_FragColor = vec4(0.1, 0.3, 0.7, 1.0); }';
    EncNames[1] := '.\data\gui\menu.dds';
    EncData[1] := 'PATCH_ENC_MENU_PAYLOAD';
    AssertCond(WriteSyntheticPakFile(PakEncPath, EncNames, EncData, True),
               'WriteSyntheticPakFile(encrypted) failed');

    { Mod overrides data\gui\menu.dds }
    AssertCond(WriteRawTextFile(JoinWindowsPath(ModDir, 'data\gui\menu.dds'), 'MOD_MENU_OVERRIDE'),
               'Write mod override failed');

    SetLength(ModDirsArr, 1);
    ModDirsArr[0] := ModDir;
    CacheRealPath := JoinWindowsPath(WorkDir, 'game_root_cache.bin');

    CacheReal := TBootIndexCache.Create;
    CacheReload := TBootIndexCache.Create;
    try
      CacheReal.ScanGameRoot(GameRoot, ModDirsArr, True, 4);
      AssertCond(CacheReal.TryGetEntry('data\gui\menu.dds', EntryInfo) and
                 (EntryInfo.SourceKind = bskModDir) and
                 (EntryInfo.DataSize = Length('MOD_MENU_OVERRIDE')),
                 'Mod priority override lookup failed');
      AssertCond(CacheReal.TryGetEntry('data\shaders\water.glsl', EntryInfo) and
                 (EntryInfo.SourceKind = bskPakArchive) and
                 ((EntryInfo.Flags and cBootEntryFlagEncrypted) <> 0),
                 'Encrypted .pak entry indexing failed');

      AssertCond(CacheReal.SaveToFile(CacheRealPath), 'SaveToFile(real) failed');
      LoadStatus := CacheReload.LoadFromFile(CacheRealPath, True, False);
      AssertCond(LoadStatus = bclsOk, 'Warm LoadFromFile(real) expected bclsOk');

      { Mutate encrypted pak mtime -> must detect stale source and invalidate ONLY its entries }
      AssertCond(BumpFileMTime(PakEncPath, Int64(20000000)), 'BumpFileMTime failed');
      LoadStatus := CacheReload.LoadFromFile(CacheRealPath, True, False);
      Report.StaleInvalidationVerified :=
        (LoadStatus = bclsStaleSources) and
        (not CacheReload.Contains('data\shaders\water.glsl')) and
        CacheReload.Contains('data\fonts\main.fnt') and
        CacheReload.Contains('data\gui\menu.dds');
      AssertCond(LoadStatus = bclsStaleSources, 'Stale .pak mtime was not detected');
      AssertCond(not CacheReload.Contains('data\shaders\water.glsl'),
                 'Stale .pak entry was not invalidated');
      AssertCond(CacheReload.Contains('data\fonts\main.fnt'),
                 'Untouched .pak entry should remain valid');
      AssertCond(CacheReload.Contains('data\gui\menu.dds'),
                 'Untouched mod entry should remain valid');
    finally
      CacheReal.Free;
      CacheReload.Free;
    end;

    { -----------------------------------------------------------------------
      TEST 5: Live Parallel vs Sequential Benchmark on Synthetic 500-File Tree
    ----------------------------------------------------------------------- }
    SubDir := JoinWindowsPath(WorkDir, 'bench_500');
    ForceDirectories(string(JoinWindowsPath(SubDir, 'data\gui')));
    ForceDirectories(string(JoinWindowsPath(SubDir, 'data\fonts')));
    ForceDirectories(string(JoinWindowsPath(SubDir, 'data\scripts')));
    ForceDirectories(string(JoinWindowsPath(SubDir, 'data\shaders')));

    SetLength(PayloadBuf, cBenchFileSize);
    SetLength(Tasks, cBenchFiles);
    ExpectedCrcXor := 0;

    for I := 0 to cBenchFiles - 1 do
    begin
      case I mod 4 of
        0: VPath := AnsiString(Format('data\gui\panel_%3.3d.dds', [I]));
        1: VPath := AnsiString(Format('data\fonts\glyph_%3.3d.fnt', [I]));
        2: VPath := AnsiString(Format('data\scripts\unit_%3.3d.script', [I]));
      else
        VPath := AnsiString(Format('data\shaders\pass_%3.3d.glsl', [I]));
      end;

      { Deterministic per-file binary content }
      for J := 1 to cBenchFileSize do
        PayloadBuf[J] := AnsiChar(((I * 31 + J * 17) xor $A5) and $FF);

      FilePath := JoinWindowsPath(SubDir, VPath);
      AssertCond(WriteRawTextFile(FilePath, PayloadBuf), 'Failed writing synthetic benchmark file');
      ExpectedCrcXor := ExpectedCrcXor xor ComputeBootCRC32(@PayloadBuf[1], cBenchFileSize, 0);

      Tasks[I].VirtualPath := VPath;
      Tasks[I].DiskPath := FilePath;
      Tasks[I].DataOffset := 0;
      Tasks[I].DataSize := cBenchFileSize;
      Tasks[I].Flags := cBootEntryFlagLooseFile;
      Tasks[I].SourceTimestamp := Int64(I + 1);
    end;

    Preloader := TParallelAssetPreloader.Create(0);
    try
      { Sequential baseline (1 thread) }
      SeqStats := Preloader.PreloadSequential(Tasks);
      SeqCrcXor := 0;
      for I := 0 to Preloader.GetResultCount - 1 do
      begin
        if Preloader.GetResult(I, AssetItem) and AssetItem.Success and (AssetItem.Data <> nil) then
          SeqCrcXor := SeqCrcXor xor ComputeBootCRC32(AssetItem.Data, LongWord(AssetItem.Size), 0);
      end;
      AssertCond((SeqStats.LoadedCount = cBenchFiles) and (SeqCrcXor = ExpectedCrcXor),
                 'Sequential 500-file preload integrity check failed');

      { Parallel preload (auto CPU cores, max 8) }
      ParStats := Preloader.PreloadSync(Tasks);
      ParCrcXor := 0;
      for I := 0 to Preloader.GetResultCount - 1 do
      begin
        if Preloader.GetResult(I, AssetItem) and AssetItem.Success and (AssetItem.Data <> nil) then
          ParCrcXor := ParCrcXor xor ComputeBootCRC32(AssetItem.Data, LongWord(AssetItem.Size), 0);
      end;
      AssertCond((ParStats.LoadedCount = cBenchFiles) and (ParCrcXor = ExpectedCrcXor),
                 'Parallel 500-file preload integrity check failed');

      Report.BenchFileCount := cBenchFiles;
      Report.BenchTotalBytes := ParStats.TotalBytesLoaded;
      Report.BenchThreads := ParStats.WorkerThreads;
      Report.BenchSequentialMs := SeqStats.WallTimeMs;
      Report.BenchParallelMs := ParStats.WallTimeMs;
      Report.BenchSequentialMBps := SeqStats.ThroughputMBPerSec;
      Report.BenchParallelMBps := ParStats.ThroughputMBPerSec;
      if ParStats.WallTimeMs > 0.001 then
        Report.BenchSpeedup := SeqStats.WallTimeMs / ParStats.WallTimeMs
      else
        Report.BenchSpeedup := 1.0;

      { Verify encrypted .pak direct preload + DrainToSink }
      SetLength(Tasks, 1);
      Tasks[0].VirtualPath := 'data\shaders\water.glsl';
      Tasks[0].DiskPath := PakEncPath;
      if CacheReal = nil then ;
      CacheReal := TBootIndexCache.Create;
      try
        CacheReal.ScanPakFile(PakEncPath, 0);
        CacheReal.RebuildHashIndex;
        AssertCond(CacheReal.TryGetEntry('data\shaders\water.glsl', EntryInfo),
                   'Pak entry lookup for preload failed');
        Tasks[0].DataOffset := EntryInfo.DataOffset;
        Tasks[0].DataSize := EntryInfo.DataSize;
        Tasks[0].Flags := EntryInfo.Flags;
        Tasks[0].SourceTimestamp := EntryInfo.LastWriteTime;
      finally
        CacheReal.Free;
      end;

      ParStats := Preloader.PreloadSync(Tasks);
      AssertCond((ParStats.LoadedCount = 1) and
                 Preloader.TryFindAsset('data\shaders\water.glsl', AssetItem) and
                 (AssetItem.Size = Length(EncData[0])) and
                 CompareMem(AssetItem.Data, @EncData[0][1], Length(EncData[0])),
                 'Encrypted .pak parallel preload decryption mismatch');
    finally
      Preloader.Free;
    end;

    { -----------------------------------------------------------------------
      TEST 6: End-to-End TFastBootManager Async Overlap + Telemetry + Sink
    ----------------------------------------------------------------------- }
    CfgIn := DefaultFastBootConfig;
    CfgIn.CacheFilePath := JoinWindowsPath(WorkDir, 'mgr_cache.bin');
    Mgr := TFastBootManager.Create(CfgIn);
    try
      Mgr.Telemetry.BeginBoot;
      SetLength(ModDirsArr, 0);
      AssertCond(Mgr.InitializeIndex(SubDir, ModDirsArr), 'TFastBootManager cold scan failed');
      AssertCond(not Mgr.UsedWarmCache, 'First boot should be cold scan');
      AssertCond(Mgr.ShouldSkipHelloScreen, 'ShouldSkipHelloScreen should default to True');

      { Kick off async background preload while main thread simulates Window/OpenGL/Audio }
      OverlapStart := QpcNow;
      QueuedCount := Mgr.StartCriticalAssetWarmupAsync;
      AssertCond(QueuedCount = cBenchFiles, 'Manager did not queue all 500 critical assets');

      Mgr.Telemetry.BeginPhase(bpWindow);
      Sleep(5);
      Mgr.Telemetry.EndPhase(bpWindow);

      Mgr.Telemetry.BeginPhase(bpOpenGL);
      Sleep(5);
      Mgr.Telemetry.EndPhase(bpOpenGL);

      Mgr.Telemetry.BeginPhase(bpScriptCompile);
      Sleep(2);
      Mgr.Telemetry.EndPhase(bpScriptCompile);

      Mgr.Telemetry.BeginPhase(bpAudio);
      Sleep(2);
      Mgr.Telemetry.EndPhase(bpAudio);

      FillChar(SinkState, SizeOf(SinkState), 0);
      DrainedCount := Mgr.FinishWarmupAndDrain(SelfTestAssetSink, @SinkState);
      OverlapEnd := QpcNow;
      Report.BenchAsyncOverlapMs := QpcElapsedMs(OverlapStart, OverlapEnd);

      Mgr.Telemetry.MarkMenuReady;
      TimingRep := Mgr.GetTimingReport;

      AssertCond((DrainedCount = cBenchFiles) and
                 (SinkState.Count = cBenchFiles) and
                 (SinkState.CombinedCrc = ExpectedCrcXor),
                 'Async DrainToSink verification failed');
      AssertCond((TimingRep.WindowMs > 0.0) and (TimingRep.OpenGLMs > 0.0) and
                 (TimingRep.ScriptCompileMs > 0.0) and (TimingRep.AudioMs > 0.0) and
                 (TimingRep.TotalToMenuMs > 0.0) and (TimingRep.IndexedEntries = cBenchFiles),
                 'TBootTimingReport telemetry fields incomplete');

      { Second boot -> warm cache hit! }
      Mgr.Telemetry.BeginBoot;
      AssertCond(Mgr.InitializeIndex(SubDir, ModDirsArr) and Mgr.UsedWarmCache,
                 'Second boot did not hit warm persistent cache');
    finally
      Mgr.Free;
    end;

    Report.Passed := (Report.TestsFailed = 0);
    Report.SummaryText := AnsiString(Format(
      'FastBoot SelfTest: %d passed, %d failed | ' +
      '50k Cache: save=%.2f ms, load=%.2f ms (%.2f MiB) | ' +
      '500-File Preload (%.2f MiB, %d threads): seq=%.2f ms (%.1f MiB/s) vs ' +
      'par=%.2f ms (%.1f MiB/s), speedup=%.2fx | AsyncOverlap=%.2f ms | ' +
      'StaleInvalidation=%s | CrcReject=%s',
      [Report.TestsPassed, Report.TestsFailed,
       Report.Cache50kSaveMs, Report.Cache50kLoadMs,
       (Report.Cache50kSizeBytes * 1.0) / (1024.0 * 1024.0),
       (Report.BenchTotalBytes * 1.0) / (1024.0 * 1024.0),
       Report.BenchThreads,
       Report.BenchSequentialMs, Report.BenchSequentialMBps,
       Report.BenchParallelMs, Report.BenchParallelMBps,
       Report.BenchSpeedup, Report.BenchAsyncOverlapMs,
       BoolToStr(Report.StaleInvalidationVerified, True),
       BoolToStr(Report.CrcCorruptionRejected, True)]));
  finally
    DeleteDirectoryTreeRecursive(WorkDir);
  end;

  Result := Report.Passed;
end;

initialization
  InitCRC32Table;

finalization
  ShutdownGlobalFastBoot;

end.
