unit XReplayScrubber;

{===============================================================================
  Cossacks 3 Engine Extension: Bi-Directional Replay Scrubber & Keyframe Store
  File: src/engine_ext/XReplayScrubber.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Design Highlights:
    1. Pure-Pascal FastLZ-RLE Snapshot Compression & IEEE 802.3 CRC32:
       - Zero external DLL dependencies; 100% deterministic across Win32/Win64.
       - 16K-entry hash-table LZ77 (64 KiB sliding window) + 4-byte-accelerated
         RLE encoding for sparse/zero-padded RTS world snapshots.
       - Automatic raw-store fallback for incompressible payloads so data never
         expands beyond the 24-byte C3KF header.
       - Dual CRC32 integrity verification (PayloadCRC32 + RawCRC32) with strict
         bounds checking against corrupted or truncated buffers.
    2. Compressed Keyframe Snapshot Store (TKeyframeStore):
       - Periodic world snapshots (default every 15s / 450 ticks @ 30 Hz),
         configurable via [Replay] INI section (KeyframeIntervalSec=15,
         MaxKeyframeMemoryMB=512 on Win64 / 128 on Win32).
       - O(log K) binary search (FindNearestPreceding / FindNearestPrecedingByTime).
       - Smart alternating thinning eviction under memory cap: preserves pinned
         Tick 0 anchor and latest keyframe while progressively thinning interior
         keyframes (15s -> 30s -> 60s -> ...) so an entire 2-hour match stays
         rewindable from start to finish without wiping early history.
    3. Replay Frame Index & Metadata (TReplayFrameIndex):
       - O(log N) TimeToTick, TickToTime, and TickToPackageCursor lookup, with
         one-pass BuildFromPacketTimes matching TXRecordManager.FRecordPackages.
    4. Bi-Directional Scrubber Controller (TReplayScrubber):
       - Instant rewind & arbitrary seek: SeekToTick, SeekToTimeSec,
         SeekToFraction, RewindSeconds, FastForwardSeconds, StepTicks (+/-1!).
       - Smart forward seek: jumps to a closer cached keyframe when available,
         otherwise fast-forwards directly with optional keyframe capture.
       - Headless turbo catch-up loop (OnSimStep(Tick, RenderEnabled=False)).
       - Variable playback speeds (0.25x, 0.5x, 1x, 2x, 4x, 8x, 16x, 32x) +
         Pause/Resume + fractional frame accumulator.
       - Timeline bookmarks / battle markers (BattleStart, AgeUp, Wonder,
         Capture, Desync, Victory, Custom) with next/prev & filtered jumps.
    5. Built-In Self-Test & 30-Minute Replay Benchmark (RunReplayScrubberSelfTest):
       - Simulates a 30-minute deterministic match (54,000 ticks @ 30 Hz),
         verifies byte-exact state equality across backward/forward/1-tick
         seeks, tests compression, CRC32 tamper detection, INI round-trip,
         smart thinning eviction, variable speeds, bookmarks, and measures live
         QPC seek/compression latency.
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
  Windows, SysUtils, Classes, IniFiles;

const
  cReplayScrubberVersion          = '1.0.0';

  {$IFDEF CPUX86_64}
  cReplayScrubberArch             = 'x86_64';
  cDefaultMaxKeyframeMemoryMB     = 512;
  cHardMaxKeyframeMemoryMB        = 16384; { 16 GiB }
  {$ELSE}
  cReplayScrubberArch             = 'i386';
  cDefaultMaxKeyframeMemoryMB     = 128;
  cHardMaxKeyframeMemoryMB        = 1024;  { 1 GiB }
  {$ENDIF}

  cDefaultKeyframeIntervalSec     = 15.0;  { 450 ticks @ 30 Hz }
  cDefaultReplayTickRateHz        = 30.0;
  cMinReplaySpeed                 = 0.25;
  cMaxReplaySpeed                 = 32.0;
  cReplayIniSection               = 'Replay';

  { Compressed snapshot wire header constants }
  cKeyframeMagic                  = $464B3343; { 'C3KF' little-endian }
  cKeyframeCodecVer               = 1;
  cKeyframeCodecRaw               = 0;
  cKeyframeCodecLzRle             = 1;
  cKeyframeHeaderSize             = 24;

  { Standard discrete playback speed presets }
  cReplaySpeedPresetCount         = 8;
  cReplaySpeedPresets: array[0..cReplaySpeedPresetCount - 1] of Double = (
    0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0, 32.0
  );

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(PtrUInt)}
  PtrUInt = Cardinal;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = LongInt;
      {$IFEND}
      {$IF not Declared(QWord)}
  QWord = Int64;
      {$IFEND}
    {$ELSE}
  PtrUInt = Cardinal;
  PtrInt = LongInt;
  QWord = Int64;
    {$ENDIF}
  {$ENDIF}

  TReplayByteArray = array of Byte;
  PReplayByteArray = ^TReplayByteArray;

  { 24-byte packed header prepended to every compressed keyframe snapshot }
  TKeyframeCompressionHeader = packed record
    Magic: LongWord;          { 'C3KF' ($464B3343) }
    Version: Word;            { cKeyframeCodecVer (1) }
    Codec: Word;              { 0 = Raw/Store, 1 = FastLZ-RLE }
    RawSize: LongWord;        { Uncompressed byte length }
    CompressedSize: LongWord; { Payload byte length (excluding 24-byte header) }
    RawCRC32: LongWord;       { IEEE 802.3 CRC32 of uncompressed payload }
    PayloadCRC32: LongWord;   { IEEE 802.3 CRC32 of compressed payload }
  end;

  { Configuration for TKeyframeStore & TReplayScrubber ([Replay] INI section) }
  TReplayScrubberConfig = record
    Enabled: Boolean;
    KeyframeIntervalSec: Double;
    TickRateHz: Double;
    MaxKeyframeMemoryMB: Integer;
    EnableCompression: Boolean;
    VerifyCRCOnRestore: Boolean;
    AutoCaptureKeyframes: Boolean;
    CaptureDuringFastForward: Boolean;
    MaxCatchUpTicksPerSeek: Int64; { 0 = unlimited }
    MinSpeed: Double;
    MaxSpeed: Double;
  end;

  { Metadata describing a stored keyframe (without copying its payload) }
  TKeyframeMetadata = record
    Tick: Int64;
    TimeSec: Double;
    PackageCursor: Integer;
    AnimationSeed: Integer;
    StateHash: QWord;         { 64-bit FNV-1a state hash for MP desync detection / hot-resync }
    RawSize: Integer;
    CompressedSize: Integer;
    RawCRC32: LongWord;
    Codec: Word;
    Pinned: Boolean;
    DynamicOnly: Boolean;     { True = dynamic-only replay snapshot (fast restore) }
    ThinningLevel: Byte;
  end;

  { Background compression lifecycle state for a keyframe slot }
  TKeyframeStorageState = (
    kfsCompressed,
    kfsPending,
    kfsCompressing
  );

  { Internal keyframe storage record }
  TReplayKeyframe = record
    Meta: TKeyframeMetadata;
    Data: TReplayByteArray;
    PendingStream: TMemoryStream;
    State: TKeyframeStorageState;
    JobId: Int64;
  end;
  PReplayKeyframe = ^TReplayKeyframe;
  TReplayKeyframeArray = array of TReplayKeyframe;

  { Telemetry snapshot for TKeyframeStore }
  TKeyframeStoreStats = record
    KeyframeCount: Integer;
    PinnedCount: Integer;
    TotalRawBytes: Int64;
    TotalCompressedBytes: Int64;
    PeakCompressedBytes: Int64;
    MaxMemoryBytes: Int64;
    CompressionRatio: Double;
    SpaceSavedPercent: Double;
    EvictedByThinning: Int64;
    RejectedOversized: Int64;
    MaxThinningLevel: Integer;
    CRCFailures: Int64;
    CompressCalls: Int64;
    DecompressCalls: Int64;
    TotalCompressMs: Double;
    TotalDecompressMs: Double;
    FirstTick: Int64;
    LastTick: Int64;
  end;

  { Replay frame timestamp / package cursor index entry }
  TReplayFrameIndexEntry = record
    Tick: Int64;
    TimeSec: Double;
    PackageCursor: Integer;
    PackageCount: Integer;
    StreamOffset: Int64;
  end;
  TReplayFrameIndexArray = array of TReplayFrameIndexEntry;

  { Replay file & match metadata }
  TReplayMetadata = record
    ReplayTitle: string;
    MapName: string;
    EngineVersion: string;
    ScriptChecksum: string;
    PlayerNames: string;       { Comma-separated list }
    DurationSec: Double;
    TotalTicks: Int64;
    TickRateHz: Double;
    TotalPackages: Integer;
    ReplayFileSize: Int64;
    InitialSeed: Integer;
  end;

  { Timeline bookmark / battle marker types }
  TReplayMarkerKind = (
    rmkCustom,
    rmkBattleStart,
    rmkAgeUp,
    rmkWonder,
    rmkCapture,
    rmkDesync,
    rmkVictory
  );

  TReplayBookmark = record
    Id: Integer;
    Tick: Int64;
    TimeSec: Double;
    Kind: TReplayMarkerKind;
    PlayerId: Integer;
    Title: string;
    Notes: string;
    WorldX: Single;
    WorldY: Single;
  end;
  TReplayBookmarkArray = array of TReplayBookmark;

  { Playback & seek state enumerations }
  TReplayPlaybackState = (
    rpsStopped,
    rpsPlaying,
    rpsPaused,
    rpsSeeking,
    rpsFinished
  );

  TReplaySeekDirection = (
    rsdNone,
    rsdForward,
    rsdBackward
  );

  { Detailed result returned by every Seek / Rewind / FastForward / Step call }
  TReplaySeekResult = record
    Success: Boolean;
    Cancelled: Boolean;
    ErrorMessage: string;
    FromTick: Int64;
    TargetTick: Int64;
    FinalTick: Int64;
    Direction: TReplaySeekDirection;
    UsedKeyframe: Boolean;
    KeyframeTick: Int64;
    CatchUpTicks: Int64;
    DecompressMs: Double;
    RestoreMs: Double;
    CatchUpMs: Double;
    TotalSeekMs: Double;
  end;

  { Cumulative telemetry for TReplayScrubber }
  TReplayScrubberStats = record
    TotalSeeks: Int64;
    ForwardSeeks: Int64;
    BackwardSeeks: Int64;
    FailedSeeks: Int64;
    TotalCatchUpTicks: Int64;
    TotalSimTicksDriven: Int64;
    TotalSeekMs: Double;
    AvgSeekMs: Double;
    MaxSeekMs: Double;
    AvgForwardSeekMs: Double;
    MaxForwardSeekMs: Double;
    AvgBackwardSeekMs: Double;
    MaxBackwardSeekMs: Double;
    BookmarkCount: Integer;
    KeyframeStats: TKeyframeStoreStats;
  end;

  { Object method callbacks (for OOP integration with TXProject / TXRecordManager) }
  TReplayCaptureSnapshotEvent = function(
    Sender: TObject;
    Tick: Int64;
    out Snapshot: TReplayByteArray;
    out PackageCursor: Integer;
    out AnimationSeed: Integer;
    out StateHash: LongWord
  ): Boolean of object;

  TReplayRestoreSnapshotEvent = function(
    Sender: TObject;
    Tick: Int64;
    const Snapshot: TReplayByteArray;
    PackageCursor: Integer;
    AnimationSeed: Integer
  ): Boolean of object;

  TReplaySimStepEvent = procedure(
    Sender: TObject;
    Tick: Int64;
    RenderEnabled: Boolean
  ) of object;

  TReplaySeekProgressEvent = procedure(
    Sender: TObject;
    CurrentTick: Int64;
    TargetTick: Int64;
    Progress01: Double;
    var Cancel: Boolean
  ) of object;

  { Standalone procedural callbacks (optional alternative to method pointers) }
  TReplayCaptureSnapshotProc = function(
    UserData: Pointer;
    Tick: Int64;
    out Snapshot: TReplayByteArray;
    out PackageCursor: Integer;
    out AnimationSeed: Integer;
    out StateHash: LongWord
  ): Boolean;

  TReplayRestoreSnapshotProc = function(
    UserData: Pointer;
    Tick: Int64;
    const Snapshot: TReplayByteArray;
    PackageCursor: Integer;
    AnimationSeed: Integer
  ): Boolean;

  TReplaySimStepProc = procedure(
    UserData: Pointer;
    Tick: Int64;
    RenderEnabled: Boolean
  );

  {=============================================================================
    TKeyframeStore - Thread-Safe Compressed Keyframe Store with Async Worker
  =============================================================================}
  TKeyframeStore = class(TObject)
  private
    FLock: TRTLCriticalSection;
    FWorker: TThread;
    FWorkEvent: THandle;
    FIdleEvent: THandle;
    FShutdown: Boolean;
    FNextJobId: Int64;

    FItems: TReplayKeyframeArray;
    FCount: Integer;
    FCapacity: Integer;
    FMaxMemoryBytes: Int64;
    FEnableCompression: Boolean;
    FVerifyCRCOnRestore: Boolean;

    FTotalRawBytes: Int64;
    FTotalCompressedBytes: Int64;
    FPeakCompressedBytes: Int64;
    FEvictedByThinning: Int64;
    FRejectedOversized: Int64;
    FMaxThinningLevel: Integer;
    FCRCFailures: Int64;
    FCompressCalls: Int64;
    FDecompressCalls: Int64;
    FTotalCompressMs: Double;
    FTotalDecompressMs: Double;

    procedure EnsureCapacityLocked(Needed: Integer);
    procedure ReleaseItemStreamLocked(var Item: TReplayKeyframe);
    procedure RemoveAtIndexLocked(Index: Integer);
    function InsertOrReplaceItemLocked(const Item: TReplayKeyframe): Integer;
    function ThinOneKeyframeLocked: Boolean;
    procedure EnforceMemoryBudgetLocked;
    function FindExactTickLocked(Tick: Int64; out Index: Integer): Boolean;
    procedure EnsureWorkerStartedLocked;
    procedure StopWorker;
    procedure WorkerRunLoop;

    function GetCount: Integer;
    function GetTotalCompressedBytes: Int64;
    function GetTotalRawBytes: Int64;
  public
    constructor Create(AMaxMemoryBytes: Int64 = 0);
    destructor Destroy; override;

    procedure Clear(KeepPinned: Boolean = False);
    procedure Configure(const Config: TReplayScrubberConfig);
    procedure SetMaxMemoryBytes(NewMaxBytes: Int64);

    function AddKeyframeBuffer(
      Tick: Int64;
      TimeSec: Double;
      RawPtr: Pointer;
      RawSize: Integer;
      PackageCursor: Integer = 0;
      AnimationSeed: Integer = 0;
      StateHash: QWord = 0;
      Pinned: Boolean = False;
      DynamicOnly: Boolean = False
    ): Boolean;

    function AddKeyframe(
      Tick: Int64;
      TimeSec: Double;
      const RawSnapshot: TReplayByteArray;
      PackageCursor: Integer = 0;
      AnimationSeed: Integer = 0;
      StateHash: QWord = 0;
      Pinned: Boolean = False;
      DynamicOnly: Boolean = False
    ): Boolean;

    function AddKeyframeStream(
      Tick: Int64;
      TimeSec: Double;
      Source: TStream;
      PackageCursor: Integer = 0;
      AnimationSeed: Integer = 0;
      StateHash: QWord = 0;
      Pinned: Boolean = False;
      DynamicOnly: Boolean = False
    ): Boolean;

    { Non-blocking async capture: copies Source and compresses on background worker }
    function AddKeyframeStreamAsync(
      Tick: Int64;
      TimeSec: Double;
      Source: TStream;
      PackageCursor: Integer = 0;
      AnimationSeed: Integer = 0;
      StateHash: QWord = 0;
      Pinned: Boolean = False;
      DynamicOnly: Boolean = False
    ): Boolean;

    { Zero-copy O(1) async capture: takes ownership of OwnedStream (sets to nil on success) }
    function AddKeyframeOwnedStreamAsync(
      Tick: Int64;
      TimeSec: Double;
      var OwnedStream: TMemoryStream;
      PackageCursor: Integer = 0;
      AnimationSeed: Integer = 0;
      StateHash: QWord = 0;
      Pinned: Boolean = False;
      DynamicOnly: Boolean = False
    ): Boolean;

    function GetPendingCompressionCount: Integer;
    function FlushAsyncCompression(TimeoutMs: DWORD = INFINITE): Boolean;

    { O(log K) binary searches (thread-safe) }
    function FindNearestPreceding(TargetTick: Int64; out Index: Integer): Boolean;
    function FindNearestPrecedingByTime(TargetSec: Double; out Index: Integer): Boolean;
    function FindExactTick(Tick: Int64; out Index: Integer): Boolean;

    function GetMetadata(Index: Integer; out Meta: TKeyframeMetadata): Boolean;
    function ExtractKeyframe(
      Index: Integer;
      out RawSnapshot: TReplayByteArray;
      out Meta: TKeyframeMetadata
    ): Boolean;
    function ExtractKeyframeToStream(
      Index: Integer;
      Dest: TStream;
      out Meta: TKeyframeMetadata
    ): Boolean;

    function SetPinned(Tick: Int64; Pinned: Boolean): Boolean;
    function GetStats: TKeyframeStoreStats;

    property Count: Integer read GetCount;
    property MaxMemoryBytes: Int64 read FMaxMemoryBytes write SetMaxMemoryBytes;
    property EnableCompression: Boolean read FEnableCompression write FEnableCompression;
    property VerifyCRCOnRestore: Boolean read FVerifyCRCOnRestore write FVerifyCRCOnRestore;
    property TotalCompressedBytes: Int64 read GetTotalCompressedBytes;
    property TotalRawBytes: Int64 read GetTotalRawBytes;
  end;

  {=============================================================================
    TReplayFrameIndex - O(log N) Timestamp <-> Tick <-> PackageCursor Index
  =============================================================================}
  TReplayFrameIndex = class(TObject)
  private
    FEntries: TReplayFrameIndexArray;
    FCount: Integer;
    FCapacity: Integer;
    FMetadata: TReplayMetadata;
    FContiguousZeroBased: Boolean;

    procedure EnsureCapacity(Needed: Integer);
    procedure RefreshDurationMetadata;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    procedure AddFrame(
      Tick: Int64;
      TimeSec: Double;
      PackageCursor: Integer = 0;
      PackageCount: Integer = 0;
      StreamOffset: Int64 = 0
    );

    { Builds frame index directly from TXRecordManager.FRecordPackages timestamps }
    procedure BuildFromPacketTimes(
      const PacketTimes: array of Double;
      TickRateHz: Double = cDefaultReplayTickRateHz;
      DurationSecOverride: Double = 0.0
    );
    procedure BuildFromFixedTickRate(
      TotalTicks: Int64;
      TickRateHz: Double = cDefaultReplayTickRateHz
    );

    { O(log N) lookups }
    function TimeToTick(TimeSec: Double): Int64;
    function TickToTime(Tick: Int64): Double;
    function TickToPackageCursor(Tick: Int64): Integer;
    function FindEntryByTick(Tick: Int64; out Entry: TReplayFrameIndexEntry): Boolean;
    function GetEntry(Index: Integer; out Entry: TReplayFrameIndexEntry): Boolean;

    property Count: Integer read FCount;
    property Metadata: TReplayMetadata read FMetadata write FMetadata;
  end;

  {=============================================================================
    TReplayScrubber - Bi-Directional Replay Scrubber & Speed Controller
  =============================================================================}
  TReplayScrubber = class(TObject)
  private
    FConfig: TReplayScrubberConfig;
    FKeyframes: TKeyframeStore;
    FFrameIndex: TReplayFrameIndex;
    FBookmarks: TReplayBookmarkArray;
    FBookmarkCount: Integer;
    FNextBookmarkId: Integer;

    FPlaybackState: TReplayPlaybackState;
    FCurrentTick: Int64;
    FTotalTicks: Int64;
    FLastKeyframeTick: Int64;
    FPlaybackSpeed: Double;
    FFrameAccumulator: Double;

    { Method callbacks }
    FOnCaptureSnapshot: TReplayCaptureSnapshotEvent;
    FOnRestoreSnapshot: TReplayRestoreSnapshotEvent;
    FOnSimStep: TReplaySimStepEvent;
    FOnSeekProgress: TReplaySeekProgressEvent;

    { Optional standalone procedural callbacks }
    FCaptureProc: TReplayCaptureSnapshotProc;
    FRestoreProc: TReplayRestoreSnapshotProc;
    FSimStepProc: TReplaySimStepProc;
    FCallbackUserData: Pointer;

    { Telemetry }
    FTotalSeeks: Int64;
    FForwardSeeks: Int64;
    FBackwardSeeks: Int64;
    FFailedSeeks: Int64;
    FTotalCatchUpTicks: Int64;
    FTotalSimTicksDriven: Int64;
    FTotalSeekMs: Double;
    FTotalForwardSeekMs: Double;
    FTotalBackwardSeekMs: Double;
    FMaxSeekMs: Double;
    FMaxForwardSeekMs: Double;
    FMaxBackwardSeekMs: Double;

    function GetKeyframeIntervalTicks: Int64;
    function InvokeCapture(
      Tick: Int64;
      out Snapshot: TReplayByteArray;
      out PackageCursor: Integer;
      out AnimationSeed: Integer;
      out StateHash: LongWord
    ): Boolean;
    function InvokeRestore(
      Tick: Int64;
      const Snapshot: TReplayByteArray;
      PackageCursor: Integer;
      AnimationSeed: Integer
    ): Boolean;
    procedure InvokeSimStep(Tick: Int64; RenderEnabled: Boolean);
    function HasSimCallback: Boolean;
    function HasCaptureCallback: Boolean;
    function HasRestoreCallback: Boolean;
    function ClampTick(Tick: Int64): Int64;
    procedure RecordSeekTelemetry(const Res: TReplaySeekResult);
    procedure MaybeAutoCaptureKeyframe(ForcePinIfZero: Boolean);
    function GetCurrentTimeSec: Double;
    function GetDurationSec: Double;
    function GetProgressFraction: Double;
    function GetSpeedPresetIndex: Integer;
  public
    constructor Create; overload;
    constructor Create(const AConfig: TReplayScrubberConfig); overload;
    destructor Destroy; override;

    procedure Reset(ATotalTicks: Int64 = 0);
    procedure Configure(const AConfig: TReplayScrubberConfig);
    procedure SetTotalTicks(ATotalTicks: Int64);
    procedure SetCurrentTickDirect(ATick: Int64);

    { Playback controls }
    procedure Play;
    procedure Pause;
    procedure Resume;
    procedure TogglePause;
    procedure Stop;

    procedure SetPlaybackSpeed(Speed: Double);
    procedure SetSpeedPresetIndex(PresetIndex: Integer);
    function StepSpeedUp: Double;
    function StepSpeedDown: Double;

    { Fractional frame accumulator; returns number of simulation ticks executed }
    function Update(RealDeltaSec: Double): Integer;

    { Manual keyframe capture (call at Tick 0 with Pinned=True on replay start) }
    function CaptureKeyframeNow(Pinned: Boolean = False): Boolean;

    { Bi-directional seek & step operations }
    function SeekToTick(TargetTick: Int64): TReplaySeekResult;
    function SeekToTimeSec(TargetSec: Double): TReplaySeekResult;
    function SeekToFraction(Fraction01: Double): TReplaySeekResult;
    function RewindSeconds(DeltaSec: Double): TReplaySeekResult;
    function FastForwardSeconds(DeltaSec: Double): TReplaySeekResult;
    function StepTicks(DeltaTicks: Int64; PauseOnStep: Boolean = True): TReplaySeekResult;

    { Timeline bookmarks / battle markers }
    function AddBookmark(
      Tick: Int64;
      Kind: TReplayMarkerKind;
      const Title: string;
      PlayerId: Integer = -1;
      const Notes: string = '';
      WorldX: Single = 0.0;
      WorldY: Single = 0.0
    ): Integer;
    function RemoveBookmark(Id: Integer): Boolean;
    procedure ClearBookmarks;
    function FindNextBookmark(
      FromTick: Int64;
      FilterKind: TReplayMarkerKind;
      UseFilter: Boolean;
      out Bookmark: TReplayBookmark
    ): Boolean;
    function FindPrevBookmark(
      FromTick: Int64;
      FilterKind: TReplayMarkerKind;
      UseFilter: Boolean;
      out Bookmark: TReplayBookmark
    ): Boolean;
    function JumpToNextBookmark(out SeekRes: TReplaySeekResult): Boolean;
    function JumpToPrevBookmark(out SeekRes: TReplaySeekResult): Boolean;
    function JumpToNextBookmarkOfKind(
      Kind: TReplayMarkerKind;
      out SeekRes: TReplaySeekResult
    ): Boolean;
    function JumpToPrevBookmarkOfKind(
      Kind: TReplayMarkerKind;
      out SeekRes: TReplaySeekResult
    ): Boolean;
    function GetBookmarks: TReplayBookmarkArray;

    { Standalone procedural callback binding }
    procedure SetProceduralCallbacks(
      ACaptureProc: TReplayCaptureSnapshotProc;
      ARestoreProc: TReplayRestoreSnapshotProc;
      ASimStepProc: TReplaySimStepProc;
      AUserData: Pointer
    );

    function GetStats: TReplayScrubberStats;
    function FormatStatusLine: string;

    property Config: TReplayScrubberConfig read FConfig;
    property Keyframes: TKeyframeStore read FKeyframes;
    property FrameIndex: TReplayFrameIndex read FFrameIndex;
    property PlaybackState: TReplayPlaybackState read FPlaybackState;
    property CurrentTick: Int64 read FCurrentTick;
    property TotalTicks: Int64 read FTotalTicks write SetTotalTicks;
    property CurrentTimeSec: Double read GetCurrentTimeSec;
    property DurationSec: Double read GetDurationSec;
    property ProgressFraction: Double read GetProgressFraction;
    property PlaybackSpeed: Double read FPlaybackSpeed write SetPlaybackSpeed;
    property SpeedPresetIndex: Integer read GetSpeedPresetIndex;
    property FrameAccumulator: Double read FFrameAccumulator;
    property BookmarkCount: Integer read FBookmarkCount;
    property KeyframeIntervalTicks: Int64 read GetKeyframeIntervalTicks;

    property OnCaptureSnapshot: TReplayCaptureSnapshotEvent
      read FOnCaptureSnapshot write FOnCaptureSnapshot;
    property OnRestoreSnapshot: TReplayRestoreSnapshotEvent
      read FOnRestoreSnapshot write FOnRestoreSnapshot;
    property OnSimStep: TReplaySimStepEvent
      read FOnSimStep write FOnSimStep;
    property OnSeekProgress: TReplaySeekProgressEvent
      read FOnSeekProgress write FOnSeekProgress;
  end;

{ Pure-Pascal IEEE 802.3 CRC32, 64-bit FNV-1a StateHash & FastLZ-RLE Snapshot Compression API }
function ComputeSnapshotCRC32(const Data; Size: Integer): LongWord;
function ComputeSnapshotHash64(const Data; Size: Integer): QWord;
function CompressSnapshotBuffer(
  RawPtr: Pointer;
  RawSize: Integer;
  out Compressed: TReplayByteArray;
  UseCompression: Boolean = True
): Boolean;
function CompressSnapshot(
  const RawData: TReplayByteArray;
  out Compressed: TReplayByteArray;
  UseCompression: Boolean = True
): Boolean;
function DecompressSnapshot(
  const Compressed: TReplayByteArray;
  out RawData: TReplayByteArray;
  VerifyCRC: Boolean = True
): Boolean;
function VerifyCompressedSnapshot(
  const Compressed: TReplayByteArray;
  out Header: TKeyframeCompressionHeader
): Boolean;

{ INI Configuration Helpers ([Replay]) }
function DefaultReplayScrubberConfig: TReplayScrubberConfig;
function LoadReplayScrubberConfigFromIni(
  const FileName: string;
  const Section: string = cReplayIniSection
): TReplayScrubberConfig;
function SaveReplayScrubberConfigToIni(
  const FileName: string;
  const Config: TReplayScrubberConfig;
  const Section: string = cReplayIniSection
): Boolean;

{ Formatting & Marker Name Helpers }
function ReplayMarkerKindToStr(Kind: TReplayMarkerKind): string;
function ReplayPlaybackStateToStr(State: TReplayPlaybackState): string;
function FormatReplayTime(Seconds: Double): string;

{ Built-In Self-Test & 30-Minute Replay Benchmark }
function RunReplayScrubberSelfTest(out Report: string): Boolean;

implementation

type
  PLongWord = ^LongWord;
  PByteArrayLocal = ^TByteArrayLocal;
  TByteArrayLocal = array[0..MaxInt - 1] of Byte;

const
  cHashBits = 14;
  cHashSize = 1 shl cHashBits;   { 16,384 buckets -> 64 KiB table }
  cHashMask = cHashSize - 1;
  cMaxLzOffset = 65535;
  cMinMatchLen = 4;

  {$IFDEF FPC}
  cSnapshotFNV1a64Offset: QWord = QWord($CBF29CE484222325);
  cSnapshotFNV1a64Prime: QWord  = QWord($00000100000001B3);
  {$ELSE}
  { Exact 64-bit two's-complement bit pattern of $CBF29CE484222325 for Delphi 7 }
  cSnapshotFNV1a64Offset: Int64 = -3750763034362895579;
  cSnapshotFNV1a64Prime: Int64  = $00000100000001B3;
  {$ENDIF}

var
  gCRC32Table: array[0..255] of LongWord;
  gCRC32Init: Boolean = False;
  gQPCFreq: Int64 = 0;
  gQPCInit: Boolean = False;

{===============================================================================
  Internal Helpers: QPC High-Resolution Timer & Math/Formatting
===============================================================================}

procedure EnsureQPCInit;
begin
  if not gQPCInit then
  begin
    if not QueryPerformanceFrequency(gQPCFreq) or (gQPCFreq <= 0) then
      gQPCFreq := 1000;
    gQPCInit := True;
  end;
end;

function QueryNowTicks: Int64;
var
  T: Int64;
begin
  EnsureQPCInit;
  if QueryPerformanceCounter(T) then
    Result := T
  else
  {$IFDEF FPC}
    Result := Int64(GetTickCount64);
  {$ELSE}
    Result := Int64(GetTickCount);
  {$ENDIF}
end;

procedure ClearSeekResult(out R: TReplaySeekResult);
begin
  R.Success := False;
  R.Cancelled := False;
  R.ErrorMessage := '';
  R.FromTick := 0;
  R.TargetTick := 0;
  R.FinalTick := 0;
  R.Direction := rsdNone;
  R.UsedKeyframe := False;
  R.KeyframeTick := -1;
  R.CatchUpTicks := 0;
  R.DecompressMs := 0.0;
  R.RestoreMs := 0.0;
  R.CatchUpMs := 0.0;
  R.TotalSeekMs := 0.0;
end;

procedure ClearBookmark(out B: TReplayBookmark);
begin
  B.Id := 0;
  B.Tick := 0;
  B.TimeSec := 0.0;
  B.Kind := rmkCustom;
  B.PlayerId := -1;
  B.Title := '';
  B.Notes := '';
  B.WorldX := 0.0;
  B.WorldY := 0.0;
end;

function IntToFloat(V: Int64): Double; {$IFDEF FPC}inline;{$ENDIF}
begin
  Result := V;
end;

function TicksToMs(DeltaTicks: Int64): Double;
begin
  EnsureQPCInit;
  if (DeltaTicks <= 0) or (gQPCFreq <= 0) then
    Result := 0.0
  else
    Result := (IntToFloat(DeltaTicks) * 1000.0) / IntToFloat(gQPCFreq);
end;

function ClampDouble(V, Lo, Hi: Double): Double;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

function ClampInt(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

function FormatFloatDot(const Fmt: string; Value: Double): string;
var
  I: Integer;
begin
  Result := Format(Fmt, [Value]);
  for I := 1 to Length(Result) do
    if Result[I] = ',' then
      Result[I] := '.';
end;

{===============================================================================
  IEEE 802.3 CRC32 (Polynomial $EDB88320)
===============================================================================}

procedure EnsureCRC32Table;
var
  I, J: Integer;
  C: LongWord;
begin
  if gCRC32Init then
    Exit;
  for I := 0 to 255 do
  begin
    C := LongWord(I);
    for J := 0 to 7 do
    begin
      if (C and 1) <> 0 then
        C := (C shr 1) xor LongWord($EDB88320)
      else
        C := C shr 1;
    end;
    gCRC32Table[I] := C;
  end;
  gCRC32Init := True;
end;

function ComputeSnapshotCRC32(const Data; Size: Integer): LongWord;
var
  P: PByteArrayLocal;
  I: Integer;
  C: LongWord;
begin
  if Size <= 0 then
  begin
    Result := 0;
    Exit;
  end;
  EnsureCRC32Table;
  P := PByteArrayLocal(@Data);
  C := LongWord($FFFFFFFF);
  for I := 0 to Size - 1 do
    C := gCRC32Table[(C xor LongWord(P^[I])) and $FF] xor (C shr 8);
  Result := C xor LongWord($FFFFFFFF);
end;

function ComputeSnapshotHash64(const Data; Size: Integer): QWord;
var
  P: PByteArrayLocal;
  I: Integer;
  H: QWord;
begin
  H := cSnapshotFNV1a64Offset;
  if Size > 0 then
  begin
    P := PByteArrayLocal(@Data);
    for I := 0 to Size - 1 do
      H := (H xor QWord(P^[I])) * cSnapshotFNV1a64Prime;
  end;
  Result := H;
end;

{===============================================================================
  Pure-Pascal FastLZ-RLE Snapshot Compressor / Decompressor
===============================================================================}

function EmitRawSnapshot(
  RawPtr: Pointer;
  RawSize: Integer;
  RawCRC: LongWord;
  out Compressed: TReplayByteArray
): Boolean;
var
  Hdr: TKeyframeCompressionHeader;
begin
  SetLength(Compressed, cKeyframeHeaderSize + RawSize);
  Hdr.Magic := cKeyframeMagic;
  Hdr.Version := cKeyframeCodecVer;
  Hdr.Codec := cKeyframeCodecRaw;
  Hdr.RawSize := LongWord(RawSize);
  Hdr.CompressedSize := LongWord(RawSize);
  Hdr.RawCRC32 := RawCRC;
  Hdr.PayloadCRC32 := RawCRC;
  Move(Hdr, Compressed[0], cKeyframeHeaderSize);
  if (RawSize > 0) and (RawPtr <> nil) then
    Move(RawPtr^, Compressed[cKeyframeHeaderSize], RawSize);
  Result := True;
end;

function CompressSnapshotBuffer(
  RawPtr: Pointer;
  RawSize: Integer;
  out Compressed: TReplayByteArray;
  UseCompression: Boolean
): Boolean;
var
  Src: PByteArrayLocal;
  Scratch: TReplayByteArray;
  OutBuf: PByteArrayLocal;
  HashTab: array[0..cHashSize - 1] of Integer;
  RawCRC: LongWord;
  PayloadCRC: LongWord;
  Hdr: TKeyframeCompressionHeader;
  OutPos: Integer;
  OutLimit: Integer;
  Pos: Integer;
  Limit: Integer;
  LitStart: Integer;
  Aborted: Boolean;
  V0: Byte;
  V32: LongWord;
  RunEnd: Integer;
  RunLen: Integer;
  Seq: LongWord;
  H: LongWord;
  Cand: Integer;
  MatchLen: Integer;
  MaxMatch: Integer;
  Offset: Integer;
  Rem: Integer;

  procedure EmitVarLen(TagBase: Byte; PrefixMax: Integer; TotalLen: Integer; MinLen: Integer);
  var
    Extra: Integer;
  begin
    Extra := TotalLen - MinLen;
    if Extra < PrefixMax then
    begin
      if OutPos >= OutLimit then
      begin
        Aborted := True;
        Exit;
      end;
      OutBuf^[OutPos] := Byte(TagBase or Byte(Extra));
      Inc(OutPos);
    end
    else
    begin
      if OutPos >= OutLimit then
      begin
        Aborted := True;
        Exit;
      end;
      OutBuf^[OutPos] := Byte(TagBase or Byte(PrefixMax));
      Inc(OutPos);
      Rem := Extra - PrefixMax;
      while Rem >= 255 do
      begin
        if OutPos >= OutLimit then
        begin
          Aborted := True;
          Exit;
        end;
        OutBuf^[OutPos] := 255;
        Inc(OutPos);
        Dec(Rem, 255);
      end;
      if OutPos >= OutLimit then
      begin
        Aborted := True;
        Exit;
      end;
      OutBuf^[OutPos] := Byte(Rem);
      Inc(OutPos);
    end;
  end;

  procedure FlushLiterals(StartIdx, EndIdx: Integer);
  var
    LitLen: Integer;
  begin
    LitLen := EndIdx - StartIdx;
    if LitLen <= 0 then
      Exit;
    EmitVarLen($00, 63, LitLen, 1);
    if Aborted then
      Exit;
    if OutPos + LitLen >= OutLimit then
    begin
      Aborted := True;
      Exit;
    end;
    Move(Src^[StartIdx], OutBuf^[OutPos], LitLen);
    Inc(OutPos, LitLen);
  end;

begin
  SetLength(Compressed, 0);
  if RawSize < 0 then
  begin
    Result := False;
    Exit;
  end;
  if RawSize = 0 then
  begin
    Result := EmitRawSnapshot(nil, 0, 0, Compressed);
    Exit;
  end;
  if RawPtr = nil then
  begin
    Result := False;
    Exit;
  end;

  RawCRC := ComputeSnapshotCRC32(RawPtr^, RawSize);

  if (not UseCompression) or (RawSize < 16) then
  begin
    Result := EmitRawSnapshot(RawPtr, RawSize, RawCRC, Compressed);
    Exit;
  end;

  Src := PByteArrayLocal(RawPtr);
  { Scratch capped at RawSize: any payload >= RawSize falls back to Raw/Store }
  OutLimit := RawSize;
  SetLength(Scratch, RawSize + 32);
  OutBuf := PByteArrayLocal(@Scratch[0]);

  FillChar(HashTab[0], SizeOf(HashTab), $FF); { Initialize all entries to -1 }

  OutPos := 0;
  Pos := 0;
  LitStart := 0;
  Limit := RawSize - 4;
  Aborted := False;

  while (Pos <= Limit) and (not Aborted) do
  begin
    { 1. Fast RLE check: 4+ identical consecutive bytes }
    V0 := Src^[Pos];
    if (Src^[Pos + 1] = V0) and (Src^[Pos + 2] = V0) and (Src^[Pos + 3] = V0) then
    begin
      RunEnd := Pos + 4;
      V32 := LongWord(V0) * LongWord($01010101);
      while (RunEnd + 4 <= RawSize) and (PLongWord(@Src^[RunEnd])^ = V32) do
        Inc(RunEnd, 4);
      while (RunEnd < RawSize) and (Src^[RunEnd] = V0) do
        Inc(RunEnd);

      FlushLiterals(LitStart, Pos);
      if Aborted then
        Break;

      RunLen := RunEnd - Pos;
      EmitVarLen($40, 63, RunLen, cMinMatchLen);
      if Aborted or (OutPos >= OutLimit) then
      begin
        Aborted := True;
        Break;
      end;
      OutBuf^[OutPos] := V0;
      Inc(OutPos);

      Pos := RunEnd;
      LitStart := Pos;
      Continue;
    end;

    { 2. Fast 4-byte hash-table LZ77 match lookup }
    Seq := PLongWord(@Src^[Pos])^;
    H := ((Seq * LongWord($9E3779B1)) shr (32 - cHashBits)) and cHashMask;
    Cand := HashTab[H];
    HashTab[H] := Pos;

    if (Cand >= 0) and (Pos - Cand <= cMaxLzOffset) and (PLongWord(@Src^[Cand])^ = Seq) then
    begin
      MaxMatch := RawSize - Pos;
      MatchLen := 4;
      while (MatchLen + 4 <= MaxMatch) and
            (PLongWord(@Src^[Cand + MatchLen])^ = PLongWord(@Src^[Pos + MatchLen])^) do
        Inc(MatchLen, 4);
      while (MatchLen < MaxMatch) and (Src^[Cand + MatchLen] = Src^[Pos + MatchLen]) do
        Inc(MatchLen);

      FlushLiterals(LitStart, Pos);
      if Aborted then
        Break;

      Offset := Pos - Cand;
      EmitVarLen($80, 127, MatchLen, cMinMatchLen);
      if Aborted or (OutPos + 2 > OutLimit) then
      begin
        Aborted := True;
        Break;
      end;
      OutBuf^[OutPos] := Byte(Offset and $FF);
      OutBuf^[OutPos + 1] := Byte((Offset shr 8) and $FF);
      Inc(OutPos, 2);

      Inc(Pos, MatchLen);
      LitStart := Pos;

      { Populate hash near end of match for better chain density }
      if (Pos - 2 <= Limit) and (Pos >= 2) then
      begin
        Seq := PLongWord(@Src^[Pos - 2])^;
        H := ((Seq * LongWord($9E3779B1)) shr (32 - cHashBits)) and cHashMask;
        HashTab[H] := Pos - 2;
      end;
    end
    else
      Inc(Pos);
  end;

  if not Aborted then
    FlushLiterals(LitStart, RawSize);

  if (not Aborted) and (OutPos < RawSize) then
  begin
    PayloadCRC := ComputeSnapshotCRC32(Scratch[0], OutPos);
    SetLength(Compressed, cKeyframeHeaderSize + OutPos);
    Hdr.Magic := cKeyframeMagic;
    Hdr.Version := cKeyframeCodecVer;
    Hdr.Codec := cKeyframeCodecLzRle;
    Hdr.RawSize := LongWord(RawSize);
    Hdr.CompressedSize := LongWord(OutPos);
    Hdr.RawCRC32 := RawCRC;
    Hdr.PayloadCRC32 := PayloadCRC;
    Move(Hdr, Compressed[0], cKeyframeHeaderSize);
    if OutPos > 0 then
      Move(Scratch[0], Compressed[cKeyframeHeaderSize], OutPos);
    Result := True;
  end
  else
    Result := EmitRawSnapshot(RawPtr, RawSize, RawCRC, Compressed);
end;

function CompressSnapshot(
  const RawData: TReplayByteArray;
  out Compressed: TReplayByteArray;
  UseCompression: Boolean
): Boolean;
begin
  if Length(RawData) = 0 then
    Result := CompressSnapshotBuffer(nil, 0, Compressed, UseCompression)
  else
    Result := CompressSnapshotBuffer(@RawData[0], Length(RawData), Compressed, UseCompression);
end;

function VerifyCompressedSnapshot(
  const Compressed: TReplayByteArray;
  out Header: TKeyframeCompressionHeader
): Boolean;
var
  TotalLen: Integer;
  PayloadLen: Integer;
  CalcCRC: LongWord;
begin
  FillChar(Header, SizeOf(Header), 0);
  Result := False;
  TotalLen := Length(Compressed);
  if TotalLen < cKeyframeHeaderSize then
    Exit;

  Move(Compressed[0], Header, cKeyframeHeaderSize);
  if (Header.Magic <> cKeyframeMagic) or (Header.Version <> cKeyframeCodecVer) then
    Exit;
  if (Header.Codec <> cKeyframeCodecRaw) and (Header.Codec <> cKeyframeCodecLzRle) then
    Exit;

  PayloadLen := TotalLen - cKeyframeHeaderSize;
  if LongWord(PayloadLen) <> Header.CompressedSize then
    Exit;

  if PayloadLen > 0 then
    CalcCRC := ComputeSnapshotCRC32(Compressed[cKeyframeHeaderSize], PayloadLen)
  else
    CalcCRC := 0;

  if CalcCRC <> Header.PayloadCRC32 then
    Exit;

  Result := True;
end;

function DecompressSnapshot(
  const Compressed: TReplayByteArray;
  out RawData: TReplayByteArray;
  VerifyCRC: Boolean
): Boolean;
var
  Hdr: TKeyframeCompressionHeader;
  InBuf: PByteArrayLocal;
  OutBuf: PByteArrayLocal;
  InPos: Integer;
  InEnd: Integer;
  OutPos: Integer;
  RawSize: Integer;
  Tag: Byte;
  Base: Integer;
  TokenLen: Integer;
  ExtByte: Byte;
  FillVal: Byte;
  Offset: Integer;
  SrcIdx: Integer;
  K: Integer;
  CalcRawCRC: LongWord;
begin
  SetLength(RawData, 0);
  Result := False;

  if Length(Compressed) < cKeyframeHeaderSize then
    Exit;

  if VerifyCRC then
  begin
    if not VerifyCompressedSnapshot(Compressed, Hdr) then
      Exit;
  end
  else
  begin
    Move(Compressed[0], Hdr, cKeyframeHeaderSize);
    if (Hdr.Magic <> cKeyframeMagic) or (Hdr.Version <> cKeyframeCodecVer) then
      Exit;
    if LongWord(Length(Compressed) - cKeyframeHeaderSize) <> Hdr.CompressedSize then
      Exit;
  end;

  { Guard against absurd sizes > 1 GiB on 32-bit / corrupt headers }
  if Hdr.RawSize > LongWord($40000000) then
    Exit;

  RawSize := Integer(Hdr.RawSize);
  if RawSize = 0 then
  begin
    Result := (not VerifyCRC) or (Hdr.RawCRC32 = 0);
    Exit;
  end;

  SetLength(RawData, RawSize);
  OutBuf := PByteArrayLocal(@RawData[0]);

  if Hdr.Codec = cKeyframeCodecRaw then
  begin
    if Hdr.CompressedSize <> Hdr.RawSize then
    begin
      SetLength(RawData, 0);
      Exit;
    end;
    Move(Compressed[cKeyframeHeaderSize], RawData[0], RawSize);
  end
  else if Hdr.Codec = cKeyframeCodecLzRle then
  begin
    InBuf := PByteArrayLocal(@Compressed[0]);
    InPos := cKeyframeHeaderSize;
    InEnd := Length(Compressed);
    OutPos := 0;

    while InPos < InEnd do
    begin
      Tag := InBuf^[InPos];
      Inc(InPos);

      if (Tag and $C0) = $00 then
      begin
        { Literal run }
        Base := Integer(Tag and $3F);
        TokenLen := Base + 1;
        if Base = 63 then
        begin
          repeat
            if InPos >= InEnd then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            ExtByte := InBuf^[InPos];
            Inc(InPos);
            if Integer(ExtByte) > RawSize - OutPos - TokenLen then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            Inc(TokenLen, Integer(ExtByte));
          until ExtByte < 255;
        end;

        if (InPos + TokenLen > InEnd) or (OutPos + TokenLen > RawSize) then
        begin
          SetLength(RawData, 0);
          Exit;
        end;
        Move(InBuf^[InPos], OutBuf^[OutPos], TokenLen);
        Inc(InPos, TokenLen);
        Inc(OutPos, TokenLen);
      end
      else if (Tag and $C0) = $40 then
      begin
        { RLE byte run }
        Base := Integer(Tag and $3F);
        TokenLen := Base + cMinMatchLen;
        if Base = 63 then
        begin
          repeat
            if InPos >= InEnd then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            ExtByte := InBuf^[InPos];
            Inc(InPos);
            if Integer(ExtByte) > RawSize - OutPos - TokenLen then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            Inc(TokenLen, Integer(ExtByte));
          until ExtByte < 255;
        end;

        if (InPos >= InEnd) or (OutPos + TokenLen > RawSize) then
        begin
          SetLength(RawData, 0);
          Exit;
        end;
        FillVal := InBuf^[InPos];
        Inc(InPos);
        FillChar(OutBuf^[OutPos], TokenLen, FillVal);
        Inc(OutPos, TokenLen);
      end
      else
      begin
        { LZ77 match }
        Base := Integer(Tag and $7F);
        TokenLen := Base + cMinMatchLen;
        if Base = 127 then
        begin
          repeat
            if InPos >= InEnd then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            ExtByte := InBuf^[InPos];
            Inc(InPos);
            if Integer(ExtByte) > RawSize - OutPos - TokenLen then
            begin
              SetLength(RawData, 0);
              Exit;
            end;
            Inc(TokenLen, Integer(ExtByte));
          until ExtByte < 255;
        end;

        if InPos + 2 > InEnd then
        begin
          SetLength(RawData, 0);
          Exit;
        end;
        Offset := Integer(InBuf^[InPos]) or (Integer(InBuf^[InPos + 1]) shl 8);
        Inc(InPos, 2);

        if (Offset <= 0) or (Offset > OutPos) or (OutPos + TokenLen > RawSize) then
        begin
          SetLength(RawData, 0);
          Exit;
        end;

        SrcIdx := OutPos - Offset;
        if Offset >= TokenLen then
          Move(OutBuf^[SrcIdx], OutBuf^[OutPos], TokenLen)
        else
        begin
          for K := 0 to TokenLen - 1 do
            OutBuf^[OutPos + K] := OutBuf^[SrcIdx + K];
        end;
        Inc(OutPos, TokenLen);
      end;
    end;

    if OutPos <> RawSize then
    begin
      SetLength(RawData, 0);
      Exit;
    end;
  end
  else
  begin
    SetLength(RawData, 0);
    Exit;
  end;

  if VerifyCRC then
  begin
    CalcRawCRC := ComputeSnapshotCRC32(RawData[0], RawSize);
    if CalcRawCRC <> Hdr.RawCRC32 then
    begin
      SetLength(RawData, 0);
      Exit;
    end;
  end;

  Result := True;
end;

{===============================================================================
  INI Configuration & Formatting Helpers
===============================================================================}

function DefaultReplayScrubberConfig: TReplayScrubberConfig;
begin
  Result.Enabled := True;
  Result.KeyframeIntervalSec := cDefaultKeyframeIntervalSec;
  Result.TickRateHz := cDefaultReplayTickRateHz;
  Result.MaxKeyframeMemoryMB := cDefaultMaxKeyframeMemoryMB;
  Result.EnableCompression := True;
  Result.VerifyCRCOnRestore := True;
  Result.AutoCaptureKeyframes := True;
  Result.CaptureDuringFastForward := True;
  Result.MaxCatchUpTicksPerSeek := 0;
  Result.MinSpeed := cMinReplaySpeed;
  Result.MaxSpeed := cMaxReplaySpeed;
end;

function LoadReplayScrubberConfigFromIni(
  const FileName: string;
  const Section: string
): TReplayScrubberConfig;
var
  Ini: TIniFile;
  RawFloatStr: string;
  ValFloat: Double;
  Code: Integer;
begin
  Result := DefaultReplayScrubberConfig;
  if (FileName = '') or (not FileExists(FileName)) then
    Exit;

  Ini := TIniFile.Create(FileName);
  try
    Result.Enabled := Ini.ReadBool(Section, 'Enabled', Result.Enabled);

    RawFloatStr := Trim(Ini.ReadString(Section, 'KeyframeIntervalSec', ''));
    if RawFloatStr <> '' then
    begin
      Val(RawFloatStr, ValFloat, Code);
      if (Code = 0) and (ValFloat >= 0.5) and (ValFloat <= 3600.0) then
        Result.KeyframeIntervalSec := ValFloat;
    end;

    RawFloatStr := Trim(Ini.ReadString(Section, 'TickRateHz', ''));
    if RawFloatStr <> '' then
    begin
      Val(RawFloatStr, ValFloat, Code);
      if (Code = 0) and (ValFloat >= 1.0) and (ValFloat <= 240.0) then
        Result.TickRateHz := ValFloat;
    end;

    Result.MaxKeyframeMemoryMB := ClampInt(
      Ini.ReadInteger(Section, 'MaxKeyframeMemoryMB', Result.MaxKeyframeMemoryMB),
      1,
      cHardMaxKeyframeMemoryMB
    );
    Result.EnableCompression := Ini.ReadBool(Section, 'EnableCompression', Result.EnableCompression);
    Result.VerifyCRCOnRestore := Ini.ReadBool(Section, 'VerifyCRCOnRestore', Result.VerifyCRCOnRestore);
    Result.AutoCaptureKeyframes := Ini.ReadBool(Section, 'AutoCaptureKeyframes', Result.AutoCaptureKeyframes);
    Result.CaptureDuringFastForward := Ini.ReadBool(
      Section, 'CaptureDuringFastForward', Result.CaptureDuringFastForward
    );
    Result.MaxCatchUpTicksPerSeek := Ini.ReadInteger(
      Section, 'MaxCatchUpTicksPerSeek', Integer(Result.MaxCatchUpTicksPerSeek)
    );
    if Result.MaxCatchUpTicksPerSeek < 0 then
      Result.MaxCatchUpTicksPerSeek := 0;

    RawFloatStr := Trim(Ini.ReadString(Section, 'MinSpeed', ''));
    if RawFloatStr <> '' then
    begin
      Val(RawFloatStr, ValFloat, Code);
      if (Code = 0) and (ValFloat >= 0.05) and (ValFloat <= 1.0) then
        Result.MinSpeed := ValFloat;
    end;

    RawFloatStr := Trim(Ini.ReadString(Section, 'MaxSpeed', ''));
    if RawFloatStr <> '' then
    begin
      Val(RawFloatStr, ValFloat, Code);
      if (Code = 0) and (ValFloat >= 1.0) and (ValFloat <= 128.0) then
        Result.MaxSpeed := ValFloat;
    end;
  finally
    Ini.Free;
  end;
end;

function SaveReplayScrubberConfigToIni(
  const FileName: string;
  const Config: TReplayScrubberConfig;
  const Section: string
): Boolean;
var
  Ini: TIniFile;
begin
  Result := False;
  if FileName = '' then
    Exit;
  Ini := TIniFile.Create(FileName);
  try
    Ini.WriteBool(Section, 'Enabled', Config.Enabled);
    Ini.WriteString(Section, 'KeyframeIntervalSec', FormatFloatDot('%.2f', Config.KeyframeIntervalSec));
    Ini.WriteString(Section, 'TickRateHz', FormatFloatDot('%.2f', Config.TickRateHz));
    Ini.WriteInteger(Section, 'MaxKeyframeMemoryMB', Config.MaxKeyframeMemoryMB);
    Ini.WriteBool(Section, 'EnableCompression', Config.EnableCompression);
    Ini.WriteBool(Section, 'VerifyCRCOnRestore', Config.VerifyCRCOnRestore);
    Ini.WriteBool(Section, 'AutoCaptureKeyframes', Config.AutoCaptureKeyframes);
    Ini.WriteBool(Section, 'CaptureDuringFastForward', Config.CaptureDuringFastForward);
    Ini.WriteInteger(Section, 'MaxCatchUpTicksPerSeek', Integer(Config.MaxCatchUpTicksPerSeek));
    Ini.WriteString(Section, 'MinSpeed', FormatFloatDot('%.2f', Config.MinSpeed));
    Ini.WriteString(Section, 'MaxSpeed', FormatFloatDot('%.2f', Config.MaxSpeed));
    Result := True;
  finally
    Ini.Free;
  end;
end;

function ReplayMarkerKindToStr(Kind: TReplayMarkerKind): string;
begin
  case Kind of
    rmkCustom:      Result := 'Custom';
    rmkBattleStart: Result := 'BattleStart';
    rmkAgeUp:       Result := 'AgeUp';
    rmkWonder:      Result := 'Wonder';
    rmkCapture:     Result := 'Capture';
    rmkDesync:      Result := 'Desync';
    rmkVictory:     Result := 'Victory';
  else
    Result := 'Unknown';
  end;
end;

function ReplayPlaybackStateToStr(State: TReplayPlaybackState): string;
begin
  case State of
    rpsStopped:  Result := 'STOP';
    rpsPlaying:  Result := 'PLAY';
    rpsPaused:   Result := 'PAUSE';
    rpsSeeking:  Result := 'SEEK';
    rpsFinished: Result := 'END';
  else
    Result := 'UNK';
  end;
end;

function FormatReplayTime(Seconds: Double): string;
var
  TotalSec: Int64;
  Hrs, Mins, Secs: Int64;
begin
  if Seconds < 0.0 then
    Seconds := 0.0;
  TotalSec := Trunc(Seconds + 0.0001);
  Hrs := TotalSec div 3600;
  Mins := (TotalSec mod 3600) div 60;
  Secs := TotalSec mod 60;
  if Hrs > 0 then
    Result := Format('%d:%.2d:%.2d', [Hrs, Mins, Secs])
  else
    Result := Format('%.2d:%.2d', [Mins, Secs]);
end;

{===============================================================================
  TKeyframeStore Implementation (Thread-Safe + Background Compression Worker)
===============================================================================}

type
  TKeyframeCompressWorker = class(TThread)
  private
    FStore: TKeyframeStore;
  protected
    procedure Execute; override;
  public
    constructor Create(AStore: TKeyframeStore);
  end;

constructor TKeyframeCompressWorker.Create(AStore: TKeyframeStore);
begin
  FStore := AStore;
  inherited Create(False);
  FreeOnTerminate := False;
  Priority := tpLower;
end;

procedure TKeyframeCompressWorker.Execute;
begin
  if FStore <> nil then
    FStore.WorkerRunLoop;
end;

constructor TKeyframeStore.Create(AMaxMemoryBytes: Int64);
begin
  inherited Create;
  EnsureCRC32Table;
  EnsureQPCInit;
  InitializeCriticalSection(FLock);
  FWorker := nil;
  FWorkEvent := CreateEvent(nil, False, False, nil);
  FIdleEvent := CreateEvent(nil, True, True, nil);
  FShutdown := False;
  FNextJobId := 1;
  FCount := 0;
  FCapacity := 0;
  if AMaxMemoryBytes > 0 then
    FMaxMemoryBytes := AMaxMemoryBytes
  else
    FMaxMemoryBytes := Int64(cDefaultMaxKeyframeMemoryMB) * 1024 * 1024;
  FEnableCompression := True;
  FVerifyCRCOnRestore := True;
  FTotalRawBytes := 0;
  FTotalCompressedBytes := 0;
  FPeakCompressedBytes := 0;
  FEvictedByThinning := 0;
  FRejectedOversized := 0;
  FMaxThinningLevel := 0;
  FCRCFailures := 0;
  FCompressCalls := 0;
  FDecompressCalls := 0;
  FTotalCompressMs := 0.0;
  FTotalDecompressMs := 0.0;
end;

destructor TKeyframeStore.Destroy;
begin
  StopWorker;
  Clear(False);
  if FWorkEvent <> 0 then
  begin
    CloseHandle(FWorkEvent);
    FWorkEvent := 0;
  end;
  if FIdleEvent <> 0 then
  begin
    CloseHandle(FIdleEvent);
    FIdleEvent := 0;
  end;
  DeleteCriticalSection(FLock);
  inherited Destroy;
end;

procedure TKeyframeStore.EnsureWorkerStartedLocked;
begin
  if (FWorker = nil) and (not FShutdown) then
    FWorker := TKeyframeCompressWorker.Create(Self);
end;

procedure TKeyframeStore.StopWorker;
var
  WorkerRef: TThread;
begin
  EnterCriticalSection(FLock);
  FShutdown := True;
  WorkerRef := FWorker;
  FWorker := nil;
  LeaveCriticalSection(FLock);

  if WorkerRef <> nil then
  begin
    WorkerRef.Terminate;
    if FWorkEvent <> 0 then
      SetEvent(FWorkEvent);
    WorkerRef.WaitFor;
    WorkerRef.Free;
  end;
end;

procedure TKeyframeStore.WorkerRunLoop;
var
  I, FoundIdx: Integer;
  JobId: Int64;
  RawStream: TMemoryStream;
  RawSize: Integer;
  RawPtr: Pointer;
  DoComp, NeedHash, CompOk: Boolean;
  Hash64: QWord;
  Comp: TReplayByteArray;
  Hdr: TKeyframeCompressionHeader;
  T0, T1: Int64;
  ElapsedMs: Double;
  OldCompSize: Integer;
begin
  while True do
  begin
    FoundIdx := -1;
    JobId := 0;
    RawStream := nil;
    RawSize := 0;
    DoComp := True;
    NeedHash := False;

    EnterCriticalSection(FLock);
    try
      if FShutdown then
        Break;
      for I := 0 to FCount - 1 do
      begin
        if FItems[I].State = kfsPending then
        begin
          FoundIdx := I;
          FItems[I].State := kfsCompressing;
          JobId := FItems[I].JobId;
          RawStream := FItems[I].PendingStream;
          RawSize := FItems[I].Meta.RawSize;
          DoComp := FEnableCompression;
          NeedHash := (FItems[I].Meta.StateHash = 0);
          Break;
        end;
      end;
      if FoundIdx < 0 then
      begin
        if FIdleEvent <> 0 then
          SetEvent(FIdleEvent);
      end;
    finally
      LeaveCriticalSection(FLock);
    end;

    if FoundIdx < 0 then
    begin
      if FWorkEvent <> 0 then
        WaitForSingleObject(FWorkEvent, 250)
      else
        Sleep(10);
      Continue;
    end;

    { Perform hashing + FastLZ-RLE compression entirely OUTSIDE FLock }
    SetLength(Comp, 0);
    Hash64 := 0;
    CompOk := False;
    T0 := QueryNowTicks;
    try
      if (RawStream <> nil) and (RawSize > 0) then
        RawPtr := RawStream.Memory
      else
        RawPtr := nil;
      if NeedHash then
      begin
        if (RawPtr <> nil) and (RawSize > 0) then
          Hash64 := ComputeSnapshotHash64(RawPtr^, RawSize)
        else
          Hash64 := cSnapshotFNV1a64Offset;
      end;
      CompOk := CompressSnapshotBuffer(RawPtr, RawSize, Comp, DoComp);
      if (not CompOk) and (RawSize >= 0) then
      begin
        if (RawPtr <> nil) and (RawSize > 0) then
          CompOk := EmitRawSnapshot(RawPtr, RawSize, ComputeSnapshotCRC32(RawPtr^, RawSize), Comp)
        else
          CompOk := EmitRawSnapshot(nil, 0, 0, Comp);
      end;
    except
      CompOk := False;
    end;
    T1 := QueryNowTicks;
    ElapsedMs := TicksToMs(T1 - T0);

    { Commit compressed buffer in-place without shifting indices }
    EnterCriticalSection(FLock);
    try
      FoundIdx := -1;
      for I := 0 to FCount - 1 do
      begin
        if FItems[I].JobId = JobId then
        begin
          FoundIdx := I;
          Break;
        end;
      end;
      if (FoundIdx >= 0) and CompOk and (Length(Comp) >= cKeyframeHeaderSize) then
      begin
        Move(Comp[0], Hdr, cKeyframeHeaderSize);
        OldCompSize := FItems[FoundIdx].Meta.CompressedSize;
        Dec(FTotalCompressedBytes, OldCompSize);
        FItems[FoundIdx].Data := Comp;
        FItems[FoundIdx].Meta.CompressedSize := Length(Comp);
        FItems[FoundIdx].Meta.RawCRC32 := Hdr.RawCRC32;
        FItems[FoundIdx].Meta.Codec := Hdr.Codec;
        if NeedHash then
          FItems[FoundIdx].Meta.StateHash := Hash64;
        FItems[FoundIdx].PendingStream := nil;
        FItems[FoundIdx].State := kfsCompressed;
        Inc(FTotalCompressedBytes, FItems[FoundIdx].Meta.CompressedSize);
        if FTotalCompressedBytes > FPeakCompressedBytes then
          FPeakCompressedBytes := FTotalCompressedBytes;
        Inc(FCompressCalls);
        FTotalCompressMs := FTotalCompressMs + ElapsedMs;
      end
      else if FoundIdx >= 0 then
      begin
        { Compression failed unexpectedly; mark slot as empty compressed so it won't dangle }
        FItems[FoundIdx].PendingStream := nil;
        FItems[FoundIdx].State := kfsCompressed;
      end;
    finally
      LeaveCriticalSection(FLock);
    end;

    { Worker always owns freeing RawStream once claimed as kfsCompressing }
    FreeAndNil(RawStream);
  end;

  EnterCriticalSection(FLock);
  try
    if FIdleEvent <> 0 then
      SetEvent(FIdleEvent);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetCount: Integer;
begin
  EnterCriticalSection(FLock);
  try
    Result := FCount;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetTotalCompressedBytes: Int64;
begin
  EnterCriticalSection(FLock);
  try
    Result := FTotalCompressedBytes;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetTotalRawBytes: Int64;
begin
  EnterCriticalSection(FLock);
  try
    Result := FTotalRawBytes;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetPendingCompressionCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  EnterCriticalSection(FLock);
  try
    for I := 0 to FCount - 1 do
      if FItems[I].State <> kfsCompressed then
        Inc(Result);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.FlushAsyncCompression(TimeoutMs: DWORD): Boolean;
begin
  if FIdleEvent = 0 then
  begin
    Result := True;
    Exit;
  end;
  Result := WaitForSingleObject(FIdleEvent, TimeoutMs) = WAIT_OBJECT_0;
end;

procedure TKeyframeStore.EnsureCapacityLocked(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= FCapacity then
    Exit;
  NewCap := FCapacity;
  if NewCap < 32 then
    NewCap := 32;
  while NewCap < Needed do
    NewCap := NewCap * 2;
  SetLength(FItems, NewCap);
  FCapacity := NewCap;
end;

procedure TKeyframeStore.ReleaseItemStreamLocked(var Item: TReplayKeyframe);
begin
  if Item.State = kfsPending then
    FreeAndNil(Item.PendingStream)
  else
    { If kfsCompressing, worker owns RawStream and will free it on completion }
    Item.PendingStream := nil;
  Item.State := kfsCompressed;
  Item.JobId := 0;
end;

procedure TKeyframeStore.Clear(KeepPinned: Boolean);
var
  I, WriteIdx: Integer;
begin
  EnterCriticalSection(FLock);
  try
    if not KeepPinned then
    begin
      for I := 0 to FCount - 1 do
      begin
        ReleaseItemStreamLocked(FItems[I]);
        SetLength(FItems[I].Data, 0);
      end;
      FCount := 0;
      FTotalRawBytes := 0;
      FTotalCompressedBytes := 0;
      Exit;
    end;

    WriteIdx := 0;
    FTotalRawBytes := 0;
    FTotalCompressedBytes := 0;
    for I := 0 to FCount - 1 do
    begin
      if FItems[I].Meta.Pinned then
      begin
        if WriteIdx <> I then
          FItems[WriteIdx] := FItems[I];
        Inc(FTotalRawBytes, FItems[WriteIdx].Meta.RawSize);
        Inc(FTotalCompressedBytes, FItems[WriteIdx].Meta.CompressedSize);
        Inc(WriteIdx);
      end
      else
      begin
        ReleaseItemStreamLocked(FItems[I]);
        SetLength(FItems[I].Data, 0);
      end;
    end;
    for I := WriteIdx to FCount - 1 do
    begin
      FItems[I].PendingStream := nil;
      FItems[I].State := kfsCompressed;
      FItems[I].JobId := 0;
      SetLength(FItems[I].Data, 0);
    end;
    FCount := WriteIdx;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

procedure TKeyframeStore.Configure(const Config: TReplayScrubberConfig);
begin
  EnterCriticalSection(FLock);
  try
    FEnableCompression := Config.EnableCompression;
    FVerifyCRCOnRestore := Config.VerifyCRCOnRestore;
    FMaxMemoryBytes := Int64(Config.MaxKeyframeMemoryMB) * 1024 * 1024;
    if FMaxMemoryBytes < 4096 then
      FMaxMemoryBytes := 4096;
    EnforceMemoryBudgetLocked;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

procedure TKeyframeStore.SetMaxMemoryBytes(NewMaxBytes: Int64);
begin
  EnterCriticalSection(FLock);
  try
    if NewMaxBytes < 4096 then
      NewMaxBytes := 4096;
    FMaxMemoryBytes := NewMaxBytes;
    EnforceMemoryBudgetLocked;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

procedure TKeyframeStore.RemoveAtIndexLocked(Index: Integer);
var
  I: Integer;
begin
  if (Index < 0) or (Index >= FCount) then
    Exit;
  Dec(FTotalRawBytes, FItems[Index].Meta.RawSize);
  Dec(FTotalCompressedBytes, FItems[Index].Meta.CompressedSize);
  ReleaseItemStreamLocked(FItems[Index]);
  SetLength(FItems[Index].Data, 0);
  for I := Index to FCount - 2 do
    FItems[I] := FItems[I + 1];
  FItems[FCount - 1].PendingStream := nil;
  FItems[FCount - 1].State := kfsCompressed;
  FItems[FCount - 1].JobId := 0;
  SetLength(FItems[FCount - 1].Data, 0);
  Dec(FCount);
end;

function TKeyframeStore.InsertOrReplaceItemLocked(const Item: TReplayKeyframe): Integer;
var
  Lo, Hi, Mid, InsertPos, I: Integer;
begin
  { Binary search by Tick }
  Lo := 0;
  Hi := FCount - 1;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    if FItems[Mid].Meta.Tick = Item.Meta.Tick then
    begin
      Dec(FTotalRawBytes, FItems[Mid].Meta.RawSize);
      Dec(FTotalCompressedBytes, FItems[Mid].Meta.CompressedSize);
      ReleaseItemStreamLocked(FItems[Mid]);
      FItems[Mid] := Item;
      Inc(FTotalRawBytes, Item.Meta.RawSize);
      Inc(FTotalCompressedBytes, Item.Meta.CompressedSize);
      Result := Mid;
      Exit;
    end
    else if FItems[Mid].Meta.Tick < Item.Meta.Tick then
      Lo := Mid + 1
    else
      Hi := Mid - 1;
  end;

  InsertPos := Lo;
  EnsureCapacityLocked(FCount + 1);
  for I := FCount downto InsertPos + 1 do
    FItems[I] := FItems[I - 1];
  FItems[InsertPos] := Item;
  Inc(FCount);
  Inc(FTotalRawBytes, Item.Meta.RawSize);
  Inc(FTotalCompressedBytes, Item.Meta.CompressedSize);
  Result := InsertPos;
end;

function TKeyframeStore.ThinOneKeyframeLocked: Boolean;
var
  I: Integer;
  MinLevel: Integer;
  LastProtectedIdx: Integer;
  KeeperIdx: Integer;
  VictimIdx: Integer;
  BestGap: Int64;
  Gap: Int64;
begin
  { Smart alternating thinning:
    - Never evict pinned keyframes (e.g., Tick 0 anchor) or actively compressing items.
    - Protect the latest keyframe (index FCount - 1) so immediate rewind stays instant.
    - Find the lowest ThinningLevel among interior unpinned keyframes, then locate
      the oldest adjacent pair at that level: promote the first to Level+1 and
      evict the second (alternating thinning: 15s -> 30s -> 60s -> 120s across the
      match while keeping recent keyframes dense and preserving full-match coverage!).
    - If no adjacent same-level pair exists, evict the interior unpinned keyframe
      with the smallest tick gap to its neighbors so timeline coverage stays uniform. }
  Result := False;
  if FCount <= 2 then
    Exit;

  LastProtectedIdx := FCount - 1;
  MinLevel := 256;
  for I := 0 to LastProtectedIdx - 1 do
  begin
    if (not FItems[I].Meta.Pinned) and (FItems[I].State <> kfsCompressing) and
       (Integer(FItems[I].Meta.ThinningLevel) < MinLevel) then
      MinLevel := Integer(FItems[I].Meta.ThinningLevel);
  end;

  if MinLevel = 256 then
    Exit; { All remaining interior keyframes are pinned or compressing }

  { Pass 1: Find oldest pair of unpinned keyframes at MinLevel -> keep first, evict second }
  KeeperIdx := -1;
  VictimIdx := -1;
  for I := 0 to LastProtectedIdx - 1 do
  begin
    if (not FItems[I].Meta.Pinned) and (FItems[I].State <> kfsCompressing) and
       (Integer(FItems[I].Meta.ThinningLevel) = MinLevel) then
    begin
      if KeeperIdx < 0 then
        KeeperIdx := I
      else
      begin
        VictimIdx := I;
        Break;
      end;
    end;
  end;

  if (KeeperIdx >= 0) and (VictimIdx >= 0) then
  begin
    if FItems[KeeperIdx].Meta.ThinningLevel < 255 then
      Inc(FItems[KeeperIdx].Meta.ThinningLevel);
    if Integer(FItems[KeeperIdx].Meta.ThinningLevel) > FMaxThinningLevel then
      FMaxThinningLevel := Integer(FItems[KeeperIdx].Meta.ThinningLevel);
    RemoveAtIndexLocked(VictimIdx);
    Inc(FEvictedByThinning);
    Result := True;
    Exit;
  end;

  { Pass 2: Only one unpinned keyframe left at MinLevel; pick interior unpinned with
    smallest neighbor tick span (Next.Tick - Prev.Tick) to maximize uniform coverage }
  BestGap := High(Int64);
  VictimIdx := -1;
  for I := 1 to LastProtectedIdx - 1 do
  begin
    if (not FItems[I].Meta.Pinned) and (FItems[I].State <> kfsCompressing) then
    begin
      Gap := FItems[I + 1].Meta.Tick - FItems[I - 1].Meta.Tick;
      if Gap < BestGap then
      begin
        BestGap := Gap;
        VictimIdx := I;
      end;
    end;
  end;

  { Fallback if index 0 is unpinned and no 1..LastProtectedIdx-1 candidate existed }
  if (VictimIdx < 0) and (not FItems[0].Meta.Pinned) and (FItems[0].State <> kfsCompressing) then
    VictimIdx := 0;

  if VictimIdx >= 0 then
  begin
    RemoveAtIndexLocked(VictimIdx);
    Inc(FEvictedByThinning);
    Result := True;
  end;
end;

procedure TKeyframeStore.EnforceMemoryBudgetLocked;
begin
  while (FTotalCompressedBytes > FMaxMemoryBytes) and (FCount > 2) do
  begin
    if not ThinOneKeyframeLocked then
      Break;
  end;
end;

function TKeyframeStore.AddKeyframeBuffer(
  Tick: Int64;
  TimeSec: Double;
  RawPtr: Pointer;
  RawSize: Integer;
  PackageCursor: Integer;
  AnimationSeed: Integer;
  StateHash: QWord;
  Pinned: Boolean;
  DynamicOnly: Boolean
): Boolean;
var
  T0, T1: Int64;
  Comp: TReplayByteArray;
  Hdr: TKeyframeCompressionHeader;
  Item: TReplayKeyframe;
  UseComp: Boolean;
  Hash64: QWord;
  ElapsedMs: Double;
begin
  Result := False;
  if (RawSize < 0) or ((RawSize > 0) and (RawPtr = nil)) then
    Exit;

  EnterCriticalSection(FLock);
  UseComp := FEnableCompression;
  LeaveCriticalSection(FLock);

  if StateHash = 0 then
  begin
    if (RawSize > 0) and (RawPtr <> nil) then
      Hash64 := ComputeSnapshotHash64(RawPtr^, RawSize)
    else
      Hash64 := cSnapshotFNV1a64Offset;
  end
  else
    Hash64 := StateHash;

  T0 := QueryNowTicks;
  if not CompressSnapshotBuffer(RawPtr, RawSize, Comp, UseComp) then
    Exit;
  T1 := QueryNowTicks;
  ElapsedMs := TicksToMs(T1 - T0);

  Move(Comp[0], Hdr, cKeyframeHeaderSize);

  FillChar(Item.Meta, SizeOf(Item.Meta), 0);
  Item.Meta.Tick := Tick;
  Item.Meta.TimeSec := TimeSec;
  Item.Meta.PackageCursor := PackageCursor;
  Item.Meta.AnimationSeed := AnimationSeed;
  Item.Meta.StateHash := Hash64;
  Item.Meta.RawSize := RawSize;
  Item.Meta.CompressedSize := Length(Comp);
  Item.Meta.RawCRC32 := Hdr.RawCRC32;
  Item.Meta.Codec := Hdr.Codec;
  Item.Meta.Pinned := Pinned;
  Item.Meta.DynamicOnly := DynamicOnly;
  Item.Meta.ThinningLevel := 0;
  Item.Data := Comp;
  Item.PendingStream := nil;
  Item.State := kfsCompressed;
  Item.JobId := 0;

  EnterCriticalSection(FLock);
  try
    Inc(FCompressCalls);
    FTotalCompressMs := FTotalCompressMs + ElapsedMs;
    if (not Pinned) and (Int64(Length(Comp)) > FMaxMemoryBytes) then
    begin
      Inc(FRejectedOversized);
      Exit;
    end;
    InsertOrReplaceItemLocked(Item);
    EnforceMemoryBudgetLocked;
    if FTotalCompressedBytes > FPeakCompressedBytes then
      FPeakCompressedBytes := FTotalCompressedBytes;
    Result := True;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.AddKeyframe(
  Tick: Int64;
  TimeSec: Double;
  const RawSnapshot: TReplayByteArray;
  PackageCursor: Integer;
  AnimationSeed: Integer;
  StateHash: QWord;
  Pinned: Boolean;
  DynamicOnly: Boolean
): Boolean;
begin
  if Length(RawSnapshot) = 0 then
    Result := AddKeyframeBuffer(Tick, TimeSec, nil, 0, PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly)
  else
    Result := AddKeyframeBuffer(
      Tick, TimeSec, @RawSnapshot[0], Length(RawSnapshot),
      PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly
    );
end;

function TKeyframeStore.AddKeyframeStream(
  Tick: Int64;
  TimeSec: Double;
  Source: TStream;
  PackageCursor: Integer;
  AnimationSeed: Integer;
  StateHash: QWord;
  Pinned: Boolean;
  DynamicOnly: Boolean
): Boolean;
var
  Buf: TReplayByteArray;
  Sz: Int64;
  SavedPos: Int64;
begin
  Result := False;
  if Source = nil then
    Exit;

  SavedPos := Source.Position;
  try
    Source.Position := 0;
    Sz := Source.Size;
    if (Sz < 0) or (Sz > Int64($40000000)) then
      Exit;
    if Sz = 0 then
      Result := AddKeyframeBuffer(Tick, TimeSec, nil, 0, PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly)
    else if Source is TCustomMemoryStream then
      Result := AddKeyframeBuffer(
        Tick, TimeSec, TCustomMemoryStream(Source).Memory, Integer(Sz),
        PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly
      )
    else
    begin
      SetLength(Buf, Integer(Sz));
      if Source.Read(Buf[0], Integer(Sz)) <> Integer(Sz) then
        Exit;
      Result := AddKeyframeBuffer(
        Tick, TimeSec, @Buf[0], Integer(Sz),
        PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly
      );
    end;
  finally
    Source.Position := SavedPos;
  end;
end;

function TKeyframeStore.AddKeyframeOwnedStreamAsync(
  Tick: Int64;
  TimeSec: Double;
  var OwnedStream: TMemoryStream;
  PackageCursor: Integer;
  AnimationSeed: Integer;
  StateHash: QWord;
  Pinned: Boolean;
  DynamicOnly: Boolean
): Boolean;
var
  Sz: Int64;
  WorstCompSize: Integer;
  Item: TReplayKeyframe;
begin
  Result := False;
  if OwnedStream = nil then
    Exit;

  Sz := OwnedStream.Size;
  if (Sz < 0) or (Sz > Int64($40000000)) then
    Exit;

  WorstCompSize := Integer(Sz) + cKeyframeHeaderSize;

  EnterCriticalSection(FLock);
  try
    if FShutdown then
      Exit;
    if (not Pinned) and (Int64(WorstCompSize) > FMaxMemoryBytes) then
    begin
      Inc(FRejectedOversized);
      Exit;
    end;

    FillChar(Item.Meta, SizeOf(Item.Meta), 0);
    Item.Meta.Tick := Tick;
    Item.Meta.TimeSec := TimeSec;
    Item.Meta.PackageCursor := PackageCursor;
    Item.Meta.AnimationSeed := AnimationSeed;
    Item.Meta.StateHash := StateHash;
    Item.Meta.RawSize := Integer(Sz);
    Item.Meta.CompressedSize := WorstCompSize;
    Item.Meta.RawCRC32 := 0;
    Item.Meta.Codec := cKeyframeCodecRaw;
    Item.Meta.Pinned := Pinned;
    Item.Meta.DynamicOnly := DynamicOnly;
    Item.Meta.ThinningLevel := 0;
    SetLength(Item.Data, 0);
    Item.PendingStream := OwnedStream;
    Item.State := kfsPending;
    Item.JobId := FNextJobId;
    Inc(FNextJobId);

    { Transfer ownership in O(1) — caller no longer frees OwnedStream }
    OwnedStream := nil;

    InsertOrReplaceItemLocked(Item);
    EnforceMemoryBudgetLocked;
    if FTotalCompressedBytes > FPeakCompressedBytes then
      FPeakCompressedBytes := FTotalCompressedBytes;

    if FIdleEvent <> 0 then
      ResetEvent(FIdleEvent);
    EnsureWorkerStartedLocked;
    if FWorkEvent <> 0 then
      SetEvent(FWorkEvent);

    Result := True;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.AddKeyframeStreamAsync(
  Tick: Int64;
  TimeSec: Double;
  Source: TStream;
  PackageCursor: Integer;
  AnimationSeed: Integer;
  StateHash: QWord;
  Pinned: Boolean;
  DynamicOnly: Boolean
): Boolean;
var
  OwnedCopy: TMemoryStream;
  Sz, SavedPos: Int64;
begin
  Result := False;
  if Source = nil then
    Exit;

  SavedPos := Source.Position;
  OwnedCopy := TMemoryStream.Create;
  try
    try
      Source.Position := 0;
      Sz := Source.Size;
      if (Sz < 0) or (Sz > Int64($40000000)) then
        Exit;
      if Sz > 0 then
      begin
        OwnedCopy.SetSize(Sz);
        if Source is TCustomMemoryStream then
          Move(TCustomMemoryStream(Source).Memory^, OwnedCopy.Memory^, Integer(Sz))
        else if Source.Read(OwnedCopy.Memory^, Integer(Sz)) <> Integer(Sz) then
          Exit;
        OwnedCopy.Position := 0;
      end;
      Result := AddKeyframeOwnedStreamAsync(
        Tick, TimeSec, OwnedCopy, PackageCursor, AnimationSeed, StateHash, Pinned, DynamicOnly
      );
    finally
      Source.Position := SavedPos;
    end;
  finally
    OwnedCopy.Free;
  end;
end;

function TKeyframeStore.FindNearestPreceding(TargetTick: Int64; out Index: Integer): Boolean;
var
  Lo, Hi, Mid, Best: Integer;
begin
  Index := -1;
  Result := False;
  EnterCriticalSection(FLock);
  try
    if FCount = 0 then
      Exit;

    Lo := 0;
    Hi := FCount - 1;
    Best := -1;
    while Lo <= Hi do
    begin
      Mid := Lo + ((Hi - Lo) shr 1);
      if FItems[Mid].Meta.Tick <= TargetTick then
      begin
        Best := Mid;
        Lo := Mid + 1;
      end
      else
        Hi := Mid - 1;
    end;

    if Best >= 0 then
    begin
      Index := Best;
      Result := True;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.FindNearestPrecedingByTime(TargetSec: Double; out Index: Integer): Boolean;
var
  Lo, Hi, Mid, Best: Integer;
begin
  Index := -1;
  Result := False;
  EnterCriticalSection(FLock);
  try
    if FCount = 0 then
      Exit;

    Lo := 0;
    Hi := FCount - 1;
    Best := -1;
    while Lo <= Hi do
    begin
      Mid := Lo + ((Hi - Lo) shr 1);
      if FItems[Mid].Meta.TimeSec <= TargetSec + 1e-6 then
      begin
        Best := Mid;
        Lo := Mid + 1;
      end
      else
        Hi := Mid - 1;
    end;

    if Best >= 0 then
    begin
      Index := Best;
      Result := True;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.FindExactTickLocked(Tick: Int64; out Index: Integer): Boolean;
var
  Lo, Hi, Mid: Integer;
begin
  Index := -1;
  Result := False;
  Lo := 0;
  Hi := FCount - 1;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    if FItems[Mid].Meta.Tick = Tick then
    begin
      Index := Mid;
      Result := True;
      Exit;
    end
    else if FItems[Mid].Meta.Tick < Tick then
      Lo := Mid + 1
    else
      Hi := Mid - 1;
  end;
end;

function TKeyframeStore.FindExactTick(Tick: Int64; out Index: Integer): Boolean;
begin
  EnterCriticalSection(FLock);
  try
    Result := FindExactTickLocked(Tick, Index);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetMetadata(Index: Integer; out Meta: TKeyframeMetadata): Boolean;
begin
  FillChar(Meta, SizeOf(Meta), 0);
  EnterCriticalSection(FLock);
  try
    if (Index < 0) or (Index >= FCount) then
    begin
      Result := False;
      Exit;
    end;
    Meta := FItems[Index].Meta;
    Result := True;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.ExtractKeyframe(
  Index: Integer;
  out RawSnapshot: TReplayByteArray;
  out Meta: TKeyframeMetadata
): Boolean;
var
  T0, T1: Int64;
  CompRef: TReplayByteArray;
  VerifyCRC: Boolean;
  RawSize: Integer;
  FromPending: Boolean;
  ElapsedMs: Double;
begin
  SetLength(RawSnapshot, 0);
  FillChar(Meta, SizeOf(Meta), 0);
  Result := False;
  FromPending := False;
  VerifyCRC := True;
  SetLength(CompRef, 0);

  EnterCriticalSection(FLock);
  try
    if (Index < 0) or (Index >= FCount) then
      Exit;

    Meta := FItems[Index].Meta;
    if FItems[Index].State <> kfsCompressed then
    begin
      { Keyframe is still pending/compressing on worker: read raw buffer directly! }
      RawSize := FItems[Index].Meta.RawSize;
      if RawSize > 0 then
      begin
        if (FItems[Index].PendingStream = nil) or (FItems[Index].PendingStream.Memory = nil) then
          Exit;
        SetLength(RawSnapshot, RawSize);
        Move(FItems[Index].PendingStream.Memory^, RawSnapshot[0], RawSize);
      end;
      FromPending := True;
    end
    else
    begin
      { Ref-counted dynamic array handle copy — safe to decompress outside FLock }
      CompRef := FItems[Index].Data;
      VerifyCRC := FVerifyCRCOnRestore;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;

  if FromPending then
  begin
    if (Meta.StateHash = 0) and (Length(RawSnapshot) > 0) then
      Meta.StateHash := ComputeSnapshotHash64(RawSnapshot[0], Length(RawSnapshot));
    Result := True;
    Exit;
  end;

  T0 := QueryNowTicks;
  Result := DecompressSnapshot(CompRef, RawSnapshot, VerifyCRC);
  T1 := QueryNowTicks;
  ElapsedMs := TicksToMs(T1 - T0);

  EnterCriticalSection(FLock);
  try
    Inc(FDecompressCalls);
    FTotalDecompressMs := FTotalDecompressMs + ElapsedMs;
    if not Result then
      Inc(FCRCFailures);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.ExtractKeyframeToStream(
  Index: Integer;
  Dest: TStream;
  out Meta: TKeyframeMetadata
): Boolean;
var
  Raw: TReplayByteArray;
begin
  Result := False;
  FillChar(Meta, SizeOf(Meta), 0);
  if Dest = nil then
    Exit;
  if not ExtractKeyframe(Index, Raw, Meta) then
    Exit;
  if Length(Raw) > 0 then
    Dest.WriteBuffer(Raw[0], Length(Raw));
  Result := True;
end;

function TKeyframeStore.SetPinned(Tick: Int64; Pinned: Boolean): Boolean;
var
  Idx: Integer;
begin
  EnterCriticalSection(FLock);
  try
    if not FindExactTickLocked(Tick, Idx) then
    begin
      Result := False;
      Exit;
    end;
    FItems[Idx].Meta.Pinned := Pinned;
    Result := True;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TKeyframeStore.GetStats: TKeyframeStoreStats;
var
  I, PinCnt: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  EnterCriticalSection(FLock);
  try
    PinCnt := 0;
    for I := 0 to FCount - 1 do
      if FItems[I].Meta.Pinned then
        Inc(PinCnt);

    Result.KeyframeCount := FCount;
    Result.PinnedCount := PinCnt;
    Result.TotalRawBytes := FTotalRawBytes;
    Result.TotalCompressedBytes := FTotalCompressedBytes;
    Result.PeakCompressedBytes := FPeakCompressedBytes;
    Result.MaxMemoryBytes := FMaxMemoryBytes;
    if FTotalCompressedBytes > 0 then
      Result.CompressionRatio := IntToFloat(FTotalRawBytes) / IntToFloat(FTotalCompressedBytes)
    else
      Result.CompressionRatio := 1.0;
    if FTotalRawBytes > 0 then
      Result.SpaceSavedPercent :=
        (1.0 - (IntToFloat(FTotalCompressedBytes) / IntToFloat(FTotalRawBytes))) * 100.0
    else
      Result.SpaceSavedPercent := 0.0;
    Result.EvictedByThinning := FEvictedByThinning;
    Result.RejectedOversized := FRejectedOversized;
    Result.MaxThinningLevel := FMaxThinningLevel;
    Result.CRCFailures := FCRCFailures;
    Result.CompressCalls := FCompressCalls;
    Result.DecompressCalls := FDecompressCalls;
    Result.TotalCompressMs := FTotalCompressMs;
    Result.TotalDecompressMs := FTotalDecompressMs;
    if FCount > 0 then
    begin
      Result.FirstTick := FItems[0].Meta.Tick;
      Result.LastTick := FItems[FCount - 1].Meta.Tick;
    end
    else
    begin
      Result.FirstTick := -1;
      Result.LastTick := -1;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

{===============================================================================
  TReplayFrameIndex Implementation
===============================================================================}

constructor TReplayFrameIndex.Create;
begin
  inherited Create;
  FCount := 0;
  FCapacity := 0;
  FContiguousZeroBased := True;
  FMetadata.TickRateHz := cDefaultReplayTickRateHz;
end;

destructor TReplayFrameIndex.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TReplayFrameIndex.EnsureCapacity(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= FCapacity then
    Exit;
  NewCap := FCapacity;
  if NewCap < 1024 then
    NewCap := 1024;
  while NewCap < Needed do
    NewCap := NewCap * 2;
  SetLength(FEntries, NewCap);
  FCapacity := NewCap;
end;

procedure TReplayFrameIndex.RefreshDurationMetadata;
begin
  if FCount > 0 then
  begin
    FMetadata.TotalTicks := FEntries[FCount - 1].Tick;
    FMetadata.DurationSec := FEntries[FCount - 1].TimeSec;
  end
  else
  begin
    FMetadata.TotalTicks := 0;
    FMetadata.DurationSec := 0.0;
  end;
end;

procedure TReplayFrameIndex.Clear;
begin
  FCount := 0;
  FCapacity := 0;
  SetLength(FEntries, 0);
  FContiguousZeroBased := True;
  FMetadata.TotalTicks := 0;
  FMetadata.DurationSec := 0.0;
  FMetadata.TotalPackages := 0;
end;

procedure TReplayFrameIndex.AddFrame(
  Tick: Int64;
  TimeSec: Double;
  PackageCursor: Integer;
  PackageCount: Integer;
  StreamOffset: Int64
);
begin
  EnsureCapacity(FCount + 1);
  if Tick <> Int64(FCount) then
    FContiguousZeroBased := False;
  FEntries[FCount].Tick := Tick;
  FEntries[FCount].TimeSec := TimeSec;
  FEntries[FCount].PackageCursor := PackageCursor;
  FEntries[FCount].PackageCount := PackageCount;
  FEntries[FCount].StreamOffset := StreamOffset;
  Inc(FCount);
  RefreshDurationMetadata;
end;

procedure TReplayFrameIndex.BuildFromPacketTimes(
  const PacketTimes: array of Double;
  TickRateHz: Double;
  DurationSecOverride: Double
);
var
  PktCount: Integer;
  MaxTime: Double;
  TotalT: Int64;
  T: Int64;
  TickTime: Double;
  CurPkt: Integer;
  StartPkt: Integer;
begin
  Clear;
  if TickRateHz <= 0.0 then
    TickRateHz := cDefaultReplayTickRateHz;
  FMetadata.TickRateHz := TickRateHz;

  PktCount := Length(PacketTimes);
  FMetadata.TotalPackages := PktCount;

  MaxTime := DurationSecOverride;
  if (PktCount > 0) and (PacketTimes[PktCount - 1] > MaxTime) then
    MaxTime := PacketTimes[PktCount - 1];
  if MaxTime < 0.0 then
    MaxTime := 0.0;

  TotalT := Round(MaxTime * TickRateHz);
  EnsureCapacity(Integer(TotalT) + 1);

  CurPkt := 0;
  T := 0;
  while T <= TotalT do
  begin
    TickTime := IntToFloat(T) / TickRateHz;
    StartPkt := CurPkt;
    while (CurPkt < PktCount) and (PacketTimes[CurPkt] <= TickTime + 1e-6) do
      Inc(CurPkt);
    AddFrame(T, TickTime, StartPkt, CurPkt - StartPkt, 0);
    Inc(T);
  end;
  FMetadata.DurationSec := MaxTime;
end;

procedure TReplayFrameIndex.BuildFromFixedTickRate(TotalTicks: Int64; TickRateHz: Double);
var
  T: Int64;
begin
  Clear;
  if TickRateHz <= 0.0 then
    TickRateHz := cDefaultReplayTickRateHz;
  if TotalTicks < 0 then
    TotalTicks := 0;
  FMetadata.TickRateHz := TickRateHz;
  EnsureCapacity(Integer(TotalTicks) + 1);
  T := 0;
  while T <= TotalTicks do
  begin
    AddFrame(T, IntToFloat(T) / TickRateHz, 0, 0, 0);
    Inc(T);
  end;
end;

function TReplayFrameIndex.TimeToTick(TimeSec: Double): Int64;
var
  Lo, Hi, Mid, Best: Integer;
begin
  if FCount = 0 then
  begin
    if (TimeSec <= 0.0) or (FMetadata.TickRateHz <= 0.0) then
      Result := 0
    else
      Result := Round(TimeSec * FMetadata.TickRateHz);
    Exit;
  end;

  if TimeSec <= FEntries[0].TimeSec then
  begin
    Result := FEntries[0].Tick;
    Exit;
  end;
  if TimeSec >= FEntries[FCount - 1].TimeSec then
  begin
    Result := FEntries[FCount - 1].Tick;
    Exit;
  end;

  { O(log N) binary search for nearest timestamp }
  Lo := 0;
  Hi := FCount - 1;
  Best := 0;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    if FEntries[Mid].TimeSec <= TimeSec then
    begin
      Best := Mid;
      Lo := Mid + 1;
    end
    else
      Hi := Mid - 1;
  end;

  { Pick closer of Best and Best + 1 }
  if (Best + 1 < FCount) and
     (Abs(FEntries[Best + 1].TimeSec - TimeSec) < Abs(TimeSec - FEntries[Best].TimeSec)) then
    Result := FEntries[Best + 1].Tick
  else
    Result := FEntries[Best].Tick;
end;

function TReplayFrameIndex.FindEntryByTick(
  Tick: Int64;
  out Entry: TReplayFrameIndexEntry
): Boolean;
var
  Lo, Hi, Mid, Best: Integer;
begin
  FillChar(Entry, SizeOf(Entry), 0);
  Result := False;
  if FCount = 0 then
    Exit;

  if FContiguousZeroBased and (Tick >= 0) and (Tick < Int64(FCount)) then
  begin
    Entry := FEntries[Integer(Tick)];
    Result := True;
    Exit;
  end;

  Lo := 0;
  Hi := FCount - 1;
  Best := -1;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    if FEntries[Mid].Tick = Tick then
    begin
      Entry := FEntries[Mid];
      Result := True;
      Exit;
    end
    else if FEntries[Mid].Tick < Tick then
    begin
      Best := Mid;
      Lo := Mid + 1;
    end
    else
      Hi := Mid - 1;
  end;

  if Best >= 0 then
  begin
    Entry := FEntries[Best];
    Result := True;
  end;
end;

function TReplayFrameIndex.TickToTime(Tick: Int64): Double;
var
  Entry: TReplayFrameIndexEntry;
begin
  if FindEntryByTick(Tick, Entry) and (Entry.Tick = Tick) then
  begin
    Result := Entry.TimeSec;
    Exit;
  end;
  if FMetadata.TickRateHz > 0.0 then
    Result := IntToFloat(Tick) / FMetadata.TickRateHz
  else
    Result := IntToFloat(Tick) / cDefaultReplayTickRateHz;
end;

function TReplayFrameIndex.TickToPackageCursor(Tick: Int64): Integer;
var
  Entry: TReplayFrameIndexEntry;
begin
  if FindEntryByTick(Tick, Entry) then
    Result := Entry.PackageCursor
  else
    Result := 0;
end;

function TReplayFrameIndex.GetEntry(
  Index: Integer;
  out Entry: TReplayFrameIndexEntry
): Boolean;
begin
  FillChar(Entry, SizeOf(Entry), 0);
  if (Index < 0) or (Index >= FCount) then
  begin
    Result := False;
    Exit;
  end;
  Entry := FEntries[Index];
  Result := True;
end;

{===============================================================================
  TReplayScrubber Implementation
===============================================================================}

constructor TReplayScrubber.Create;
begin
  Create(DefaultReplayScrubberConfig);
end;

constructor TReplayScrubber.Create(const AConfig: TReplayScrubberConfig);
begin
  inherited Create;
  FConfig := AConfig;
  FKeyframes := TKeyframeStore.Create(Int64(FConfig.MaxKeyframeMemoryMB) * 1024 * 1024);
  FKeyframes.Configure(FConfig);
  FFrameIndex := TReplayFrameIndex.Create;
  FBookmarkCount := 0;
  FNextBookmarkId := 1;
  FPlaybackState := rpsStopped;
  FCurrentTick := 0;
  FTotalTicks := 0;
  FLastKeyframeTick := -1;
  FPlaybackSpeed := 1.0;
  FFrameAccumulator := 0.0;
  FTotalSeeks := 0;
  FForwardSeeks := 0;
  FBackwardSeeks := 0;
  FFailedSeeks := 0;
  FTotalCatchUpTicks := 0;
  FTotalSimTicksDriven := 0;
  FTotalSeekMs := 0.0;
  FTotalForwardSeekMs := 0.0;
  FTotalBackwardSeekMs := 0.0;
  FMaxSeekMs := 0.0;
  FMaxForwardSeekMs := 0.0;
  FMaxBackwardSeekMs := 0.0;
end;

destructor TReplayScrubber.Destroy;
begin
  FKeyframes.Free;
  FFrameIndex.Free;
  inherited Destroy;
end;

procedure TReplayScrubber.Reset(ATotalTicks: Int64);
begin
  FKeyframes.Clear(False);
  ClearBookmarks;
  FPlaybackState := rpsStopped;
  FCurrentTick := 0;
  if ATotalTicks < 0 then
    ATotalTicks := 0;
  FTotalTicks := ATotalTicks;
  FLastKeyframeTick := -1;
  FPlaybackSpeed := 1.0;
  FFrameAccumulator := 0.0;
  FTotalSeeks := 0;
  FForwardSeeks := 0;
  FBackwardSeeks := 0;
  FFailedSeeks := 0;
  FTotalCatchUpTicks := 0;
  FTotalSimTicksDriven := 0;
  FTotalSeekMs := 0.0;
  FTotalForwardSeekMs := 0.0;
  FTotalBackwardSeekMs := 0.0;
  FMaxSeekMs := 0.0;
  FMaxForwardSeekMs := 0.0;
  FMaxBackwardSeekMs := 0.0;
end;

procedure TReplayScrubber.Configure(const AConfig: TReplayScrubberConfig);
begin
  FConfig := AConfig;
  if FConfig.TickRateHz <= 0.0 then
    FConfig.TickRateHz := cDefaultReplayTickRateHz;
  if FConfig.KeyframeIntervalSec < 0.5 then
    FConfig.KeyframeIntervalSec := 0.5;
  FKeyframes.Configure(FConfig);
  FPlaybackSpeed := ClampDouble(FPlaybackSpeed, FConfig.MinSpeed, FConfig.MaxSpeed);
end;

procedure TReplayScrubber.SetTotalTicks(ATotalTicks: Int64);
begin
  if ATotalTicks < 0 then
    ATotalTicks := 0;
  FTotalTicks := ATotalTicks;
  if (FTotalTicks > 0) and (FCurrentTick > FTotalTicks) then
    FCurrentTick := FTotalTicks;
end;

procedure TReplayScrubber.SetCurrentTickDirect(ATick: Int64);
begin
  FCurrentTick := ClampTick(ATick);
  FFrameAccumulator := 0.0;
end;

function TReplayScrubber.GetKeyframeIntervalTicks: Int64;
begin
  Result := Round(FConfig.KeyframeIntervalSec * FConfig.TickRateHz);
  if Result < 1 then
    Result := 1;
end;

function TReplayScrubber.HasSimCallback: Boolean;
begin
  Result := Assigned(FOnSimStep) or Assigned(FSimStepProc);
end;

function TReplayScrubber.HasCaptureCallback: Boolean;
begin
  Result := Assigned(FOnCaptureSnapshot) or Assigned(FCaptureProc);
end;

function TReplayScrubber.HasRestoreCallback: Boolean;
begin
  Result := Assigned(FOnRestoreSnapshot) or Assigned(FRestoreProc);
end;

function TReplayScrubber.InvokeCapture(
  Tick: Int64;
  out Snapshot: TReplayByteArray;
  out PackageCursor: Integer;
  out AnimationSeed: Integer;
  out StateHash: LongWord
): Boolean;
begin
  SetLength(Snapshot, 0);
  PackageCursor := 0;
  AnimationSeed := 0;
  StateHash := 0;
  if Assigned(FOnCaptureSnapshot) then
    Result := FOnCaptureSnapshot(Self, Tick, Snapshot, PackageCursor, AnimationSeed, StateHash)
  else if Assigned(FCaptureProc) then
    Result := FCaptureProc(FCallbackUserData, Tick, Snapshot, PackageCursor, AnimationSeed, StateHash)
  else
    Result := False;
end;

function TReplayScrubber.InvokeRestore(
  Tick: Int64;
  const Snapshot: TReplayByteArray;
  PackageCursor: Integer;
  AnimationSeed: Integer
): Boolean;
begin
  if Assigned(FOnRestoreSnapshot) then
    Result := FOnRestoreSnapshot(Self, Tick, Snapshot, PackageCursor, AnimationSeed)
  else if Assigned(FRestoreProc) then
    Result := FRestoreProc(FCallbackUserData, Tick, Snapshot, PackageCursor, AnimationSeed)
  else
    Result := False;
end;

procedure TReplayScrubber.InvokeSimStep(Tick: Int64; RenderEnabled: Boolean);
begin
  if Assigned(FOnSimStep) then
    FOnSimStep(Self, Tick, RenderEnabled)
  else if Assigned(FSimStepProc) then
    FSimStepProc(FCallbackUserData, Tick, RenderEnabled);
  Inc(FTotalSimTicksDriven);
end;

function TReplayScrubber.ClampTick(Tick: Int64): Int64;
begin
  if Tick < 0 then
    Result := 0
  else if (FTotalTicks > 0) and (Tick > FTotalTicks) then
    Result := FTotalTicks
  else
    Result := Tick;
end;

function TReplayScrubber.GetCurrentTimeSec: Double;
begin
  if FFrameIndex.Count > 0 then
    Result := FFrameIndex.TickToTime(FCurrentTick)
  else
    Result := IntToFloat(FCurrentTick) / FConfig.TickRateHz;
end;

function TReplayScrubber.GetDurationSec: Double;
begin
  if FFrameIndex.Count > 0 then
    Result := FFrameIndex.Metadata.DurationSec
  else
    Result := IntToFloat(FTotalTicks) / FConfig.TickRateHz;
end;

function TReplayScrubber.GetProgressFraction: Double;
begin
  if FTotalTicks <= 0 then
    Result := 0.0
  else
    Result := ClampDouble(IntToFloat(FCurrentTick) / IntToFloat(FTotalTicks), 0.0, 1.0);
end;

function TReplayScrubber.GetSpeedPresetIndex: Integer;
var
  I, BestIdx: Integer;
  BestDiff, Diff: Double;
begin
  BestIdx := 2; { 1.0x }
  BestDiff := 1e9;
  for I := 0 to cReplaySpeedPresetCount - 1 do
  begin
    Diff := Abs(cReplaySpeedPresets[I] - FPlaybackSpeed);
    if Diff < BestDiff then
    begin
      BestDiff := Diff;
      BestIdx := I;
    end;
  end;
  Result := BestIdx;
end;

procedure TReplayScrubber.Play;
begin
  if (FTotalTicks > 0) and (FCurrentTick >= FTotalTicks) then
    FPlaybackState := rpsFinished
  else
    FPlaybackState := rpsPlaying;
end;

procedure TReplayScrubber.Pause;
begin
  if FPlaybackState = rpsPlaying then
    FPlaybackState := rpsPaused;
end;

procedure TReplayScrubber.Resume;
begin
  if FPlaybackState = rpsPaused then
    Play;
end;

procedure TReplayScrubber.TogglePause;
begin
  if FPlaybackState = rpsPlaying then
    Pause
  else if (FPlaybackState = rpsPaused) or (FPlaybackState = rpsStopped) then
    Play;
end;

procedure TReplayScrubber.Stop;
begin
  FPlaybackState := rpsStopped;
  FFrameAccumulator := 0.0;
end;

procedure TReplayScrubber.SetPlaybackSpeed(Speed: Double);
begin
  FPlaybackSpeed := ClampDouble(Speed, FConfig.MinSpeed, FConfig.MaxSpeed);
end;

procedure TReplayScrubber.SetSpeedPresetIndex(PresetIndex: Integer);
begin
  PresetIndex := ClampInt(PresetIndex, 0, cReplaySpeedPresetCount - 1);
  SetPlaybackSpeed(cReplaySpeedPresets[PresetIndex]);
end;

function TReplayScrubber.StepSpeedUp: Double;
var
  I: Integer;
begin
  for I := 0 to cReplaySpeedPresetCount - 1 do
  begin
    if cReplaySpeedPresets[I] > FPlaybackSpeed + 1e-6 then
    begin
      SetPlaybackSpeed(cReplaySpeedPresets[I]);
      Result := FPlaybackSpeed;
      Exit;
    end;
  end;
  SetPlaybackSpeed(cReplaySpeedPresets[cReplaySpeedPresetCount - 1]);
  Result := FPlaybackSpeed;
end;

function TReplayScrubber.StepSpeedDown: Double;
var
  I: Integer;
begin
  for I := cReplaySpeedPresetCount - 1 downto 0 do
  begin
    if cReplaySpeedPresets[I] < FPlaybackSpeed - 1e-6 then
    begin
      SetPlaybackSpeed(cReplaySpeedPresets[I]);
      Result := FPlaybackSpeed;
      Exit;
    end;
  end;
  SetPlaybackSpeed(cReplaySpeedPresets[0]);
  Result := FPlaybackSpeed;
end;

function TReplayScrubber.CaptureKeyframeNow(Pinned: Boolean): Boolean;
var
  Snapshot: TReplayByteArray;
  PkgCursor: Integer;
  AnimSeed: Integer;
  StateHash: LongWord;
  TimeSec: Double;
begin
  Result := False;
  if not HasCaptureCallback then
    Exit;
  if not InvokeCapture(FCurrentTick, Snapshot, PkgCursor, AnimSeed, StateHash) then
    Exit;

  TimeSec := GetCurrentTimeSec;
  Result := FKeyframes.AddKeyframe(
    FCurrentTick,
    TimeSec,
    Snapshot,
    PkgCursor,
    AnimSeed,
    StateHash,
    Pinned or (FCurrentTick = 0)
  );
  if Result then
    FLastKeyframeTick := FCurrentTick;
end;

procedure TReplayScrubber.MaybeAutoCaptureKeyframe(ForcePinIfZero: Boolean);
var
  IntervalTicks: Int64;
  Idx: Integer;
begin
  if (not FConfig.Enabled) or (not FConfig.AutoCaptureKeyframes) then
    Exit;
  if not HasCaptureCallback then
    Exit;

  if (FCurrentTick = 0) and (not FKeyframes.FindExactTick(0, Idx)) then
  begin
    CaptureKeyframeNow(True);
    Exit;
  end;

  IntervalTicks := GetKeyframeIntervalTicks;
  if (FLastKeyframeTick < 0) or (FCurrentTick - FLastKeyframeTick >= IntervalTicks) then
  begin
    if not FKeyframes.FindExactTick(FCurrentTick, Idx) then
      CaptureKeyframeNow(ForcePinIfZero and (FCurrentTick = 0));
  end;
end;

function TReplayScrubber.Update(RealDeltaSec: Double): Integer;
var
  TicksToRun: Integer;
  StepIdx: Integer;
  RenderThisTick: Boolean;
begin
  Result := 0;
  if (FPlaybackState <> rpsPlaying) or (RealDeltaSec <= 0.0) then
    Exit;

  if (FTotalTicks > 0) and (FCurrentTick >= FTotalTicks) then
  begin
    FPlaybackState := rpsFinished;
    FFrameAccumulator := 0.0;
    Exit;
  end;

  { Ensure initial tick 0 anchor keyframe is captured before advancing }
  if (FCurrentTick = 0) and (FKeyframes.Count = 0) then
    MaybeAutoCaptureKeyframe(True);

  FFrameAccumulator := FFrameAccumulator + (RealDeltaSec * FPlaybackSpeed * FConfig.TickRateHz);
  TicksToRun := Trunc(FFrameAccumulator);
  if TicksToRun <= 0 then
    Exit;

  FFrameAccumulator := FFrameAccumulator - (TicksToRun * 1.0);

  if (FTotalTicks > 0) and (FCurrentTick + Int64(TicksToRun) > FTotalTicks) then
    TicksToRun := Integer(FTotalTicks - FCurrentTick);

  for StepIdx := 1 to TicksToRun do
  begin
    Inc(FCurrentTick);
    RenderThisTick := (StepIdx = TicksToRun);
    InvokeSimStep(FCurrentTick, RenderThisTick);
    Inc(Result);
    MaybeAutoCaptureKeyframe(False);
  end;

  if (FTotalTicks > 0) and (FCurrentTick >= FTotalTicks) then
  begin
    FPlaybackState := rpsFinished;
    FFrameAccumulator := 0.0;
  end;
end;

procedure TReplayScrubber.RecordSeekTelemetry(const Res: TReplaySeekResult);
begin
  Inc(FTotalSeeks);
  if not Res.Success then
    Inc(FFailedSeeks);

  Inc(FTotalCatchUpTicks, Res.CatchUpTicks);
  FTotalSeekMs := FTotalSeekMs + Res.TotalSeekMs;
  if Res.TotalSeekMs > FMaxSeekMs then
    FMaxSeekMs := Res.TotalSeekMs;

  if Res.Direction = rsdForward then
  begin
    Inc(FForwardSeeks);
    FTotalForwardSeekMs := FTotalForwardSeekMs + Res.TotalSeekMs;
    if Res.TotalSeekMs > FMaxForwardSeekMs then
      FMaxForwardSeekMs := Res.TotalSeekMs;
  end
  else if Res.Direction = rsdBackward then
  begin
    Inc(FBackwardSeeks);
    FTotalBackwardSeekMs := FTotalBackwardSeekMs + Res.TotalSeekMs;
    if Res.TotalSeekMs > FMaxBackwardSeekMs then
      FMaxBackwardSeekMs := Res.TotalSeekMs;
  end;
end;

function TReplayScrubber.SeekToTick(TargetTick: Int64): TReplaySeekResult;
var
  TStart, T0, T1: Int64;
  PrevState: TReplayPlaybackState;
  KfIdx: Integer;
  KfMeta: TKeyframeMetadata;
  RawSnap: TReplayByteArray;
  UseKf: Boolean;
  SimStartTick: Int64;
  StepsNeeded: Int64;
  T: Int64;
  CancelFlag: Boolean;
  ProgressStepMask: Int64;
  IntervalTicks: Int64;
begin
  ClearSeekResult(Result);
  TStart := QueryNowTicks;

  TargetTick := ClampTick(TargetTick);
  Result.FromTick := FCurrentTick;
  Result.TargetTick := TargetTick;
  Result.FinalTick := FCurrentTick;
  Result.KeyframeTick := -1;

  if TargetTick = FCurrentTick then
  begin
    Result.Success := True;
    Result.Direction := rsdNone;
    Result.TotalSeekMs := TicksToMs(QueryNowTicks - TStart);
    RecordSeekTelemetry(Result);
    Exit;
  end;

  if TargetTick > FCurrentTick then
    Result.Direction := rsdForward
  else
    Result.Direction := rsdBackward;

  PrevState := FPlaybackState;
  FPlaybackState := rpsSeeking;
  try
    UseKf := False;
    KfIdx := -1;

    if Result.Direction = rsdBackward then
    begin
      if not HasRestoreCallback then
      begin
        Result.ErrorMessage := 'OnRestoreSnapshot callback is not assigned';
        Exit;
      end;
      if not FKeyframes.FindNearestPreceding(TargetTick, KfIdx) then
      begin
        Result.ErrorMessage := Format('No keyframe found at or before tick %d', [TargetTick]);
        Exit;
      end;
      UseKf := True;
    end
    else
    begin
      { Forward seek: use keyframe if one exists strictly ahead of FCurrentTick and <= TargetTick }
      if HasRestoreCallback and FKeyframes.FindNearestPreceding(TargetTick, KfIdx) then
      begin
        if FKeyframes.GetMetadata(KfIdx, KfMeta) and (KfMeta.Tick > FCurrentTick) then
          UseKf := True;
      end;
    end;

    if UseKf then
    begin
      T0 := QueryNowTicks;
      if not FKeyframes.ExtractKeyframe(KfIdx, RawSnap, KfMeta) then
      begin
        Result.ErrorMessage := Format('Failed to decompress/verify keyframe at index %d', [KfIdx]);
        Exit;
      end;
      T1 := QueryNowTicks;
      Result.DecompressMs := TicksToMs(T1 - T0);

      T0 := QueryNowTicks;
      if not InvokeRestore(KfMeta.Tick, RawSnap, KfMeta.PackageCursor, KfMeta.AnimationSeed) then
      begin
        Result.ErrorMessage := Format('OnRestoreSnapshot returned False at tick %d', [KfMeta.Tick]);
        Exit;
      end;
      T1 := QueryNowTicks;
      Result.RestoreMs := TicksToMs(T1 - T0);

      Result.UsedKeyframe := True;
      Result.KeyframeTick := KfMeta.Tick;
      FCurrentTick := KfMeta.Tick;
      FLastKeyframeTick := KfMeta.Tick;
    end;

    SimStartTick := FCurrentTick;
    StepsNeeded := TargetTick - SimStartTick;

    if (StepsNeeded > 0) and (FConfig.MaxCatchUpTicksPerSeek > 0) and
       (StepsNeeded > FConfig.MaxCatchUpTicksPerSeek) then
    begin
      Result.ErrorMessage := Format(
        'Catch-up ticks (%d) exceeded MaxCatchUpTicksPerSeek (%d)',
        [StepsNeeded, FConfig.MaxCatchUpTicksPerSeek]
      );
      Result.FinalTick := FCurrentTick;
      Exit;
    end;

    if (StepsNeeded > 0) and (not HasSimCallback) then
    begin
      Result.ErrorMessage := 'OnSimStep callback is not assigned for catch-up ticks';
      Result.FinalTick := FCurrentTick;
      Exit;
    end;

    { Drive headless turbo catch-up ticks up to TargetTick }
    T0 := QueryNowTicks;
    CancelFlag := False;
    ProgressStepMask := 63;
    IntervalTicks := GetKeyframeIntervalTicks;

    T := SimStartTick + 1;
    while T <= TargetTick do
    begin
      FCurrentTick := T;
      InvokeSimStep(T, False);
      Inc(Result.CatchUpTicks);

      { Populate keyframe cache while fast-forwarding into previously unvisited regions }
      if (Result.Direction = rsdForward) and FConfig.AutoCaptureKeyframes and
         FConfig.CaptureDuringFastForward and HasCaptureCallback and
         ((FLastKeyframeTick < 0) or (FCurrentTick - FLastKeyframeTick >= IntervalTicks)) then
      begin
        MaybeAutoCaptureKeyframe(False);
      end;

      if Assigned(FOnSeekProgress) and (((T - SimStartTick) and ProgressStepMask) = 0) then
      begin
        FOnSeekProgress(
          Self,
          FCurrentTick,
          TargetTick,
          IntToFloat(T - SimStartTick) / IntToFloat(StepsNeeded),
          CancelFlag
        );
        if CancelFlag then
        begin
          Result.Cancelled := True;
          Break;
        end;
      end;
      Inc(T);
    end;
    T1 := QueryNowTicks;
    Result.CatchUpMs := TicksToMs(T1 - T0);

    if Assigned(FOnSeekProgress) and (not Result.Cancelled) then
      FOnSeekProgress(Self, FCurrentTick, TargetTick, 1.0, CancelFlag);

    FFrameAccumulator := 0.0;
    Result.FinalTick := FCurrentTick;
    Result.Success := not Result.Cancelled;
  finally
    if (FTotalTicks > 0) and (FCurrentTick >= FTotalTicks) then
      FPlaybackState := rpsFinished
    else if PrevState = rpsFinished then
      FPlaybackState := rpsPaused
    else
      FPlaybackState := PrevState;

    Result.TotalSeekMs := TicksToMs(QueryNowTicks - TStart);
    RecordSeekTelemetry(Result);
  end;
end;

function TReplayScrubber.SeekToTimeSec(TargetSec: Double): TReplaySeekResult;
var
  TargetTick: Int64;
begin
  if TargetSec < 0.0 then
    TargetSec := 0.0;
  if FFrameIndex.Count > 0 then
    TargetTick := FFrameIndex.TimeToTick(TargetSec)
  else
    TargetTick := Round(TargetSec * FConfig.TickRateHz);
  Result := SeekToTick(TargetTick);
end;

function TReplayScrubber.SeekToFraction(Fraction01: Double): TReplaySeekResult;
var
  TargetTick: Int64;
begin
  Fraction01 := ClampDouble(Fraction01, 0.0, 1.0);
  TargetTick := Round(IntToFloat(FTotalTicks) * Fraction01);
  Result := SeekToTick(TargetTick);
end;

function TReplayScrubber.RewindSeconds(DeltaSec: Double): TReplaySeekResult;
var
  TargetSec: Double;
begin
  TargetSec := GetCurrentTimeSec - Abs(DeltaSec);
  if TargetSec < 0.0 then
    TargetSec := 0.0;
  Result := SeekToTimeSec(TargetSec);
end;

function TReplayScrubber.FastForwardSeconds(DeltaSec: Double): TReplaySeekResult;
var
  TargetSec: Double;
begin
  TargetSec := GetCurrentTimeSec + Abs(DeltaSec);
  Result := SeekToTimeSec(TargetSec);
end;

function TReplayScrubber.StepTicks(DeltaTicks: Int64; PauseOnStep: Boolean): TReplaySeekResult;
begin
  if PauseOnStep and (FPlaybackState = rpsPlaying) then
    Pause;
  Result := SeekToTick(FCurrentTick + DeltaTicks);
end;

function TReplayScrubber.AddBookmark(
  Tick: Int64;
  Kind: TReplayMarkerKind;
  const Title: string;
  PlayerId: Integer;
  const Notes: string;
  WorldX: Single;
  WorldY: Single
): Integer;
var
  Bm: TReplayBookmark;
  InsertPos, I: Integer;
begin
  Tick := ClampTick(Tick);
  Bm.Id := FNextBookmarkId;
  Inc(FNextBookmarkId);
  Bm.Tick := Tick;
  if FFrameIndex.Count > 0 then
    Bm.TimeSec := FFrameIndex.TickToTime(Tick)
  else
    Bm.TimeSec := IntToFloat(Tick) / FConfig.TickRateHz;
  Bm.Kind := Kind;
  Bm.PlayerId := PlayerId;
  Bm.Title := Title;
  Bm.Notes := Notes;
  Bm.WorldX := WorldX;
  Bm.WorldY := WorldY;

  { Keep bookmarks sorted ascending by Tick }
  InsertPos := FBookmarkCount;
  for I := 0 to FBookmarkCount - 1 do
  begin
    if FBookmarks[I].Tick > Tick then
    begin
      InsertPos := I;
      Break;
    end;
  end;

  if FBookmarkCount >= Length(FBookmarks) then
  begin
    if Length(FBookmarks) = 0 then
      SetLength(FBookmarks, 16)
    else
      SetLength(FBookmarks, Length(FBookmarks) * 2);
  end;

  for I := FBookmarkCount downto InsertPos + 1 do
    FBookmarks[I] := FBookmarks[I - 1];
  FBookmarks[InsertPos] := Bm;
  Inc(FBookmarkCount);
  Result := Bm.Id;
end;

function TReplayScrubber.RemoveBookmark(Id: Integer): Boolean;
var
  I, J: Integer;
begin
  Result := False;
  for I := 0 to FBookmarkCount - 1 do
  begin
    if FBookmarks[I].Id = Id then
    begin
      for J := I to FBookmarkCount - 2 do
        FBookmarks[J] := FBookmarks[J + 1];
      Dec(FBookmarkCount);
      Result := True;
      Exit;
    end;
  end;
end;

procedure TReplayScrubber.ClearBookmarks;
begin
  FBookmarkCount := 0;
  SetLength(FBookmarks, 0);
end;

function TReplayScrubber.FindNextBookmark(
  FromTick: Int64;
  FilterKind: TReplayMarkerKind;
  UseFilter: Boolean;
  out Bookmark: TReplayBookmark
): Boolean;
var
  I: Integer;
begin
  ClearBookmark(Bookmark);
  Result := False;
  for I := 0 to FBookmarkCount - 1 do
  begin
    if (FBookmarks[I].Tick > FromTick) and
       ((not UseFilter) or (FBookmarks[I].Kind = FilterKind)) then
    begin
      Bookmark := FBookmarks[I];
      Result := True;
      Exit;
    end;
  end;
end;

function TReplayScrubber.FindPrevBookmark(
  FromTick: Int64;
  FilterKind: TReplayMarkerKind;
  UseFilter: Boolean;
  out Bookmark: TReplayBookmark
): Boolean;
var
  I: Integer;
begin
  ClearBookmark(Bookmark);
  Result := False;
  for I := FBookmarkCount - 1 downto 0 do
  begin
    if (FBookmarks[I].Tick < FromTick) and
       ((not UseFilter) or (FBookmarks[I].Kind = FilterKind)) then
    begin
      Bookmark := FBookmarks[I];
      Result := True;
      Exit;
    end;
  end;
end;

function TReplayScrubber.JumpToNextBookmark(out SeekRes: TReplaySeekResult): Boolean;
var
  Bm: TReplayBookmark;
begin
  ClearSeekResult(SeekRes);
  if not FindNextBookmark(FCurrentTick, rmkCustom, False, Bm) then
  begin
    Result := False;
    Exit;
  end;
  SeekRes := SeekToTick(Bm.Tick);
  Result := SeekRes.Success;
end;

function TReplayScrubber.JumpToPrevBookmark(out SeekRes: TReplaySeekResult): Boolean;
var
  Bm: TReplayBookmark;
begin
  ClearSeekResult(SeekRes);
  if not FindPrevBookmark(FCurrentTick, rmkCustom, False, Bm) then
  begin
    Result := False;
    Exit;
  end;
  SeekRes := SeekToTick(Bm.Tick);
  Result := SeekRes.Success;
end;

function TReplayScrubber.JumpToNextBookmarkOfKind(
  Kind: TReplayMarkerKind;
  out SeekRes: TReplaySeekResult
): Boolean;
var
  Bm: TReplayBookmark;
begin
  ClearSeekResult(SeekRes);
  if not FindNextBookmark(FCurrentTick, Kind, True, Bm) then
  begin
    Result := False;
    Exit;
  end;
  SeekRes := SeekToTick(Bm.Tick);
  Result := SeekRes.Success;
end;

function TReplayScrubber.JumpToPrevBookmarkOfKind(
  Kind: TReplayMarkerKind;
  out SeekRes: TReplaySeekResult
): Boolean;
var
  Bm: TReplayBookmark;
begin
  ClearSeekResult(SeekRes);
  if not FindPrevBookmark(FCurrentTick, Kind, True, Bm) then
  begin
    Result := False;
    Exit;
  end;
  SeekRes := SeekToTick(Bm.Tick);
  Result := SeekRes.Success;
end;

function TReplayScrubber.GetBookmarks: TReplayBookmarkArray;
var
  I: Integer;
begin
  Result := nil;
  SetLength(Result, FBookmarkCount);
  for I := 0 to FBookmarkCount - 1 do
    Result[I] := FBookmarks[I];
end;

procedure TReplayScrubber.SetProceduralCallbacks(
  ACaptureProc: TReplayCaptureSnapshotProc;
  ARestoreProc: TReplayRestoreSnapshotProc;
  ASimStepProc: TReplaySimStepProc;
  AUserData: Pointer
);
begin
  FCaptureProc := ACaptureProc;
  FRestoreProc := ARestoreProc;
  FSimStepProc := ASimStepProc;
  FCallbackUserData := AUserData;
end;

function TReplayScrubber.GetStats: TReplayScrubberStats;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.TotalSeeks := FTotalSeeks;
  Result.ForwardSeeks := FForwardSeeks;
  Result.BackwardSeeks := FBackwardSeeks;
  Result.FailedSeeks := FFailedSeeks;
  Result.TotalCatchUpTicks := FTotalCatchUpTicks;
  Result.TotalSimTicksDriven := FTotalSimTicksDriven;
  Result.TotalSeekMs := FTotalSeekMs;
  if FTotalSeeks > 0 then
    Result.AvgSeekMs := FTotalSeekMs / IntToFloat(FTotalSeeks)
  else
    Result.AvgSeekMs := 0.0;
  Result.MaxSeekMs := FMaxSeekMs;
  if FForwardSeeks > 0 then
    Result.AvgForwardSeekMs := FTotalForwardSeekMs / IntToFloat(FForwardSeeks)
  else
    Result.AvgForwardSeekMs := 0.0;
  Result.MaxForwardSeekMs := FMaxForwardSeekMs;
  if FBackwardSeeks > 0 then
    Result.AvgBackwardSeekMs := FTotalBackwardSeekMs / IntToFloat(FBackwardSeeks)
  else
    Result.AvgBackwardSeekMs := 0.0;
  Result.MaxBackwardSeekMs := FMaxBackwardSeekMs;
  Result.BookmarkCount := FBookmarkCount;
  Result.KeyframeStats := FKeyframes.GetStats;
end;

function TReplayScrubber.FormatStatusLine: string;
var
  KfStats: TKeyframeStoreStats;
  UsedMB, MaxMB: Double;
begin
  KfStats := FKeyframes.GetStats;
  UsedMB := IntToFloat(KfStats.TotalCompressedBytes) / (1024.0 * 1024.0);
  MaxMB := IntToFloat(KfStats.MaxMemoryBytes) / (1024.0 * 1024.0);
  Result := Format(
    '[%s %sx] %s / %s | Tick %d/%d | KF: %d (%s / %s MB, %sx) | Markers: %d',
    [
      ReplayPlaybackStateToStr(FPlaybackState),
      FormatFloatDot('%.2f', FPlaybackSpeed),
      FormatReplayTime(GetCurrentTimeSec),
      FormatReplayTime(GetDurationSec),
      FCurrentTick,
      FTotalTicks,
      KfStats.KeyframeCount,
      FormatFloatDot('%.2f', UsedMB),
      FormatFloatDot('%.0f', MaxMB),
      FormatFloatDot('%.2f', KfStats.CompressionRatio),
      FBookmarkCount
    ]
  );
end;

{===============================================================================
  Built-In Self-Test & 30-Minute Replay Benchmark
===============================================================================}

type
  { Realistic ~64 KiB deterministic RTS world state for 30-minute benchmark }
  TDemoUnitRec = packed record
    UnitId: Integer;
    Owner: Byte;
    UnitType: Byte;
    StateTag: Byte;
    Flags: Byte;
    PosX: Integer;     { Fixed-point 1/256 }
    PosY: Integer;
    HP: SmallInt;
    MaxHP: SmallInt;
    TargetId: Integer;
    AnimFrame: Word;
    Cooldown: Word;
  end; { 24 bytes }

  TDemoBuildingRec = packed record
    BuildingId: Integer;
    Owner: Byte;
    Kind: Byte;
    ProgressPct: Byte;
    QueueCount: Byte;
    HP: Integer;
    PosX: Integer;
    PosY: Integer;
  end; { 20 bytes }

  TDemoPlayerRec = packed record
    Resources: array[0..5] of Integer; { Food, Wood, Stone, Gold, Iron, Coal }
    PopUsed: Integer;
    PopCap: Integer;
    Age: Integer;
    Kills: Integer;
    Losses: Integer;
    Reserved: array[0..4] of Integer;
  end; { 64 bytes }

  TDemoWorldState = packed record
    Tick: Int64;
    RngSeed: LongWord;
    PackageCursor: Integer;
    ActiveUnitCount: Integer;
    ActiveBuildingCount: Integer;
    Players: array[0..7] of TDemoPlayerRec;          { 512 bytes }
    Units: array[0..1023] of TDemoUnitRec;           { 24,576 bytes }
    Buildings: array[0..255] of TDemoBuildingRec;    { 5,120 bytes }
    FogGrid: array[0..32767] of Byte;                { 32,768 bytes (sparse/RLE-rich) }
    OrderLogRing: array[0..511] of Integer;          { 2,048 bytes }
  end; { ~65,044 bytes (~63.5 KiB) }

  PDemoWorldHost = ^TDemoWorldHost;
  TDemoWorldHost = record
    World: TDemoWorldState;
    RenderedSteps: Integer;
    HeadlessSteps: Integer;
  end;

function XorShift32(var Seed: LongWord): LongWord;
begin
  Seed := Seed xor (Seed shl 13);
  Seed := Seed xor (Seed shr 17);
  Seed := Seed xor (Seed shl 5);
  Result := Seed;
end;

procedure InitDemoWorld(out W: TDemoWorldState);
var
  I, P: Integer;
begin
  FillChar(W, SizeOf(W), 0);
  W.Tick := 0;
  W.RngSeed := LongWord($C055AC33);
  W.PackageCursor := 0;
  W.ActiveUnitCount := 512;
  W.ActiveBuildingCount := 64;

  for P := 0 to 7 do
  begin
    W.Players[P].Resources[0] := 5000;
    W.Players[P].Resources[1] := 5000;
    W.Players[P].Resources[2] := 3000;
    W.Players[P].Resources[3] := 2000;
    W.Players[P].Resources[4] := 1000;
    W.Players[P].Resources[5] := 1000;
    W.Players[P].PopUsed := 64;
    W.Players[P].PopCap := 200;
    W.Players[P].Age := 1;
  end;

  for I := 0 to W.ActiveUnitCount - 1 do
  begin
    W.Units[I].UnitId := I + 1;
    W.Units[I].Owner := Byte(I and 7);
    W.Units[I].UnitType := Byte((I mod 12) + 1);
    W.Units[I].StateTag := 1;
    W.Units[I].PosX := (I mod 64) * 512;
    W.Units[I].PosY := (I div 64) * 512;
    W.Units[I].HP := 120;
    W.Units[I].MaxHP := 120;
    W.Units[I].TargetId := -1;
  end;

  for I := 0 to W.ActiveBuildingCount - 1 do
  begin
    W.Buildings[I].BuildingId := 10000 + I;
    W.Buildings[I].Owner := Byte(I and 7);
    W.Buildings[I].Kind := Byte((I mod 8) + 1);
    W.Buildings[I].ProgressPct := 100;
    W.Buildings[I].HP := 2500;
    W.Buildings[I].PosX := (I mod 16) * 2048;
    W.Buildings[I].PosY := (I div 16) * 2048;
  end;
end;

procedure StepDemoWorld(var W: TDemoWorldState; NextTick: Int64);
var
  K, Idx, P, R, FogIdx: Integer;
  Rnd: LongWord;
begin
  W.Tick := NextTick;

  { Update a deterministic slice of 16 active units per tick (fast & realistic) }
  for K := 0 to 15 do
  begin
    Idx := Integer((NextTick * 16 + K) mod Int64(W.ActiveUnitCount));
    Rnd := XorShift32(W.RngSeed);
    Inc(W.Units[Idx].PosX, Integer(Rnd and 31) - 15);
    Inc(W.Units[Idx].PosY, Integer((Rnd shr 5) and 31) - 15);
    W.Units[Idx].AnimFrame := Word((W.Units[Idx].AnimFrame + 1) and $3F);
    if (Rnd and $FF) = 0 then
    begin
      if W.Units[Idx].HP > 10 then
        Dec(W.Units[Idx].HP, 5)
      else
        W.Units[Idx].HP := W.Units[Idx].MaxHP;
    end;
  end;

  { Periodic economy tick every 30 ticks (1 second) }
  if (NextTick mod 30) = 0 then
  begin
    Inc(W.PackageCursor);
    for P := 0 to 7 do
    begin
      for R := 0 to 5 do
        Inc(W.Players[P].Resources[R], 15 + P + R);
      if NextTick = 18000 then
        W.Players[P].Age := 2;
    end;
    { Reveal small fog-of-war patch }
    FogIdx := Integer((NextTick * 7) and 32767);
    W.FogGrid[FogIdx] := Byte((W.FogGrid[FogIdx] + 1) and $0F);
    W.OrderLogRing[Integer((NextTick div 30) and 511)] := Integer(W.RngSeed);
  end;

  { Periodic building progress }
  if (NextTick mod 15) = 0 then
  begin
    Idx := Integer((NextTick div 15) mod Int64(W.ActiveBuildingCount));
    W.Buildings[Idx].QueueCount := Byte((W.Buildings[Idx].QueueCount + 1) and 7);
  end;
end;

function DemoWorldHash(const W: TDemoWorldState): LongWord;
begin
  Result := ComputeSnapshotCRC32(W, SizeOf(W));
end;

function DemoCaptureProc(
  UserData: Pointer;
  Tick: Int64;
  out Snapshot: TReplayByteArray;
  out PackageCursor: Integer;
  out AnimationSeed: Integer;
  out StateHash: LongWord
): Boolean;
var
  Host: PDemoWorldHost;
begin
  Host := PDemoWorldHost(UserData);
  SetLength(Snapshot, SizeOf(TDemoWorldState));
  Move(Host^.World, Snapshot[0], SizeOf(TDemoWorldState));
  PackageCursor := Host^.World.PackageCursor;
  AnimationSeed := Integer(Host^.World.RngSeed);
  StateHash := DemoWorldHash(Host^.World);
  Result := (Host^.World.Tick = Tick);
end;

function DemoRestoreProc(
  UserData: Pointer;
  Tick: Int64;
  const Snapshot: TReplayByteArray;
  PackageCursor: Integer;
  AnimationSeed: Integer
): Boolean;
var
  Host: PDemoWorldHost;
begin
  Host := PDemoWorldHost(UserData);
  if Length(Snapshot) <> SizeOf(TDemoWorldState) then
  begin
    Result := False;
    Exit;
  end;
  Move(Snapshot[0], Host^.World, SizeOf(TDemoWorldState));
  Result :=
    (Host^.World.Tick = Tick) and
    (Host^.World.PackageCursor = PackageCursor) and
    (Integer(Host^.World.RngSeed) = AnimationSeed);
end;

procedure DemoSimStepProc(
  UserData: Pointer;
  Tick: Int64;
  RenderEnabled: Boolean
);
var
  Host: PDemoWorldHost;
begin
  Host := PDemoWorldHost(UserData);
  StepDemoWorld(Host^.World, Tick);
  if RenderEnabled then
    Inc(Host^.RenderedSteps)
  else
    Inc(Host^.HeadlessSteps);
end;

procedure SortDoubles(var Arr: array of Double; Count: Integer);
var
  I, J: Integer;
  Key: Double;
begin
  for I := 1 to Count - 1 do
  begin
    Key := Arr[I];
    J := I - 1;
    while (J >= 0) and (Arr[J] > Key) do
    begin
      Arr[J + 1] := Arr[J];
      Dec(J);
    end;
    Arr[J + 1] := Key;
  end;
end;

function RunReplayScrubberSelfTest(out Report: string): Boolean;
const
  cSimTotalTicks = 54000; { 30 minutes @ 30 Hz }
  cRandBenchCount = 50;
var
  Lines: TStringList;
  AllPassed: Boolean;

  procedure Check(Cond: Boolean; const TestName, Detail: string);
  begin
    if Cond then
      Lines.Add(Format('[PASS] %s - %s', [TestName, Detail]))
    else
    begin
      Lines.Add(Format('[FAIL] %s - %s', [TestName, Detail]));
      AllPassed := False;
    end;
  end;

var
  { Test 1 & 2: CRC32 + Codec }
  CrcVecStr: AnsiString;
  CrcVal: LongWord;
  RawBuf, CompBuf, DecBuf: TReplayByteArray;
  CorruptBuf: TReplayByteArray;
  Hdr: TKeyframeCompressionHeader;
  I: Integer;
  Prng: LongWord;
  CodecMatch: Boolean;

  { Test 3: INI round-trip }
  CfgWrite, CfgRead: TReplayScrubberConfig;
  TempDirBuf: array[0..MAX_PATH] of Char;
  TempIniPath: string;
  TempLen: DWORD;

  { Test 4: Frame index }
  FrameIdx: TReplayFrameIndex;
  PktTimes: array of Double;

  { Test 5: 30-minute match & scrubber }
  Host: TDemoWorldHost;
  Scrubber: TReplayScrubber;
  RefHashes: array of LongWord;
  NeedRefHash: array of Boolean;
  BwdStartTicks, BwdTargetTicks: array[0..cRandBenchCount - 1] of Int64;
  FwdStartTicks, FwdTargetTicks: array[0..cRandBenchCount - 1] of Int64;
  T: Integer;
  SeekRes: TReplaySeekResult;
  Bm: TReplayBookmark;
  TicksRan, RenderedBefore, HeadlessBefore: Integer;
  FwdTimes, BwdTimes: array[0..cRandBenchCount - 1] of Double;
  TargetTick: Int64;
  FwdAvg, FwdP95, FwdMax, BwdAvg, BwdP95, BwdMax: Double;
  SumVal: Double;
  BenchStateOk: Boolean;
  Stats: TReplayScrubberStats;
  CompMBs, DecompMBs: Double;

  { Test 6: Smart thinning under tight budget }
  ThinStore: TKeyframeStore;
  ThinStats: TKeyframeStoreStats;
  ThinMeta: TKeyframeMetadata;
  ThinOk: Boolean;
  IdxFound: Integer;
  HasEarly, HasMid, HasLate, HasTick0, HasLast: Boolean;
  OneCompSize: Integer;
  BudgetBytes: Int64;

  { Test 7: Async background compression + 64-bit StateHash + DynamicOnly }
  AsyncStore: TKeyframeStore;
  OwnedMS, OutMS: TMemoryStream;
  AsyncMeta1, AsyncMeta2: TKeyframeMetadata;
  ExpectedHash64: QWord;
  AsyncOk: Boolean;
begin
  AllPassed := True;
  Lines := TStringList.Create;
  try
    Lines.Add(Format('=== XReplayScrubber Self-Test & 30-Min Benchmark (v%s, %s) ===',
      [cReplayScrubberVersion, cReplayScrubberArch]));

    {---------------------------------------------------------------------------
      1. IEEE 802.3 CRC32 Known-Answer Vector ('123456789' -> $CBF43926)
    ---------------------------------------------------------------------------}
    CrcVecStr := '123456789';
    CrcVal := ComputeSnapshotCRC32(CrcVecStr[1], Length(CrcVecStr));
    Check(
      CrcVal = LongWord($CBF43926),
      'CRC32 Known-Answer Vector',
      Format('Got $%.8x (expected $CBF43926)', [CrcVal])
    );

    {---------------------------------------------------------------------------
      2. Pure-Pascal FastLZ-RLE Compression, Raw Fallback & Corruption Detection
    ---------------------------------------------------------------------------}
    { 2a. Empty buffer }
    SetLength(RawBuf, 0);
    CodecMatch := CompressSnapshot(RawBuf, CompBuf, True) and
                  DecompressSnapshot(CompBuf, DecBuf, True) and
                  (Length(DecBuf) = 0) and
                  (Length(CompBuf) = cKeyframeHeaderSize);
    Check(
      CodecMatch,
      'Codec Empty Buffer',
      Format('Compressed=%d B (24-byte C3KF header)', [Length(CompBuf)])
    );

    { 2b. RLE-heavy 64 KiB zero-padded + repeating pattern buffer }
    SetLength(RawBuf, 65536);
    FillChar(RawBuf[0], 65536, 0);
    for I := 0 to 1023 do
    begin
      RawBuf[I * 4] := Byte(I and $FF);
      RawBuf[I * 4 + 1] := Byte((I shr 2) and $FF);
      RawBuf[I * 4 + 2] := $AA;
      RawBuf[I * 4 + 3] := $55;
    end;
    { Overlapping repeat test (Offset=3, Len=120) }
    for I := 0 to 119 do
      RawBuf[50000 + I] := Byte((I mod 3) + 1);
    CodecMatch := CompressSnapshot(RawBuf, CompBuf, True) and
                  DecompressSnapshot(CompBuf, DecBuf, True) and
                  (Length(DecBuf) = Length(RawBuf)) and
                  CompareMem(@RawBuf[0], @DecBuf[0], Length(RawBuf));
    Check(
      CodecMatch and (Length(CompBuf) < Length(RawBuf) div 4),
      'Codec RLE+LZ77 + Overlap Round-Trip',
      Format('65536 B -> %d B (%sx)', [Length(CompBuf), FormatFloatDot('%.2f', 65536.0 / (Length(CompBuf) * 1.0))])
    );

    { 2c. Incompressible PRNG buffer -> automatic Raw fallback }
    SetLength(RawBuf, 4096);
    Prng := LongWord($12345678);
    for I := 0 to High(RawBuf) do
      RawBuf[I] := Byte(XorShift32(Prng) and $FF);
    CodecMatch := CompressSnapshot(RawBuf, CompBuf, True) and
                  VerifyCompressedSnapshot(CompBuf, Hdr) and
                  (Hdr.Codec = cKeyframeCodecRaw) and
                  (Length(CompBuf) = 4096 + cKeyframeHeaderSize) and
                  DecompressSnapshot(CompBuf, DecBuf, True) and
                  CompareMem(@RawBuf[0], @DecBuf[0], Length(RawBuf));
    Check(
      CodecMatch,
      'Codec Incompressible Raw Fallback',
      Format('4096 B -> %d B (Codec=%d)', [Length(CompBuf), Hdr.Codec])
    );

    { 2d. CRC32 tamper detection (payload flip & header flip) }
    CorruptBuf := Copy(CompBuf, 0, Length(CompBuf));
    CorruptBuf[cKeyframeHeaderSize + 17] := CorruptBuf[cKeyframeHeaderSize + 17] xor $01;
    CodecMatch := not DecompressSnapshot(CorruptBuf, DecBuf, True);
    CorruptBuf := Copy(CompBuf, 0, Length(CompBuf));
    CorruptBuf[0] := CorruptBuf[0] xor $FF;
    CodecMatch := CodecMatch and (not DecompressSnapshot(CorruptBuf, DecBuf, True));
    Check(CodecMatch, 'Codec CRC32 Tamper Detection', 'Payload & header bit-flips rejected');

    {---------------------------------------------------------------------------
      3. [Replay] INI Config Save & Load Round-Trip
    ---------------------------------------------------------------------------}
    TempLen := GetTempPath(MAX_PATH, TempDirBuf);
    if TempLen > 0 then
      TempIniPath := IncludeTrailingPathDelimiter(string(TempDirBuf)) + 'c3_replay_scrubber_test.ini'
    else
      TempIniPath := 'c3_replay_scrubber_test.ini';

    CfgWrite := DefaultReplayScrubberConfig;
    CfgWrite.KeyframeIntervalSec := 12.5;
    CfgWrite.MaxKeyframeMemoryMB := 256;
    CfgWrite.TickRateHz := 30.0;
    CfgWrite.CaptureDuringFastForward := False;
    SaveReplayScrubberConfigToIni(TempIniPath, CfgWrite);
    CfgRead := LoadReplayScrubberConfigFromIni(TempIniPath);
    if FileExists(TempIniPath) then
      SysUtils.DeleteFile(TempIniPath);
    Check(
      (Abs(CfgRead.KeyframeIntervalSec - 12.5) < 0.01) and
      (CfgRead.MaxKeyframeMemoryMB = 256) and
      (Abs(CfgRead.TickRateHz - 30.0) < 0.01) and
      (not CfgRead.CaptureDuringFastForward),
      'INI [Replay] Config Round-Trip',
      Format('Interval=%ss, MaxMB=%d, TickHz=%s',
        [FormatFloatDot('%.1f', CfgRead.KeyframeIntervalSec),
         CfgRead.MaxKeyframeMemoryMB,
         FormatFloatDot('%.1f', CfgRead.TickRateHz)])
    );

    {---------------------------------------------------------------------------
      4. Replay Frame Index (TReplayFrameIndex) O(log N) Mapping
    ---------------------------------------------------------------------------}
    FrameIdx := TReplayFrameIndex.Create;
    try
      SetLength(PktTimes, 1800);
      for I := 0 to 1799 do
        PktTimes[I] := (I + 1) * 1.0; { 1 packet per second over 30 minutes }
      FrameIdx.BuildFromPacketTimes(PktTimes, 30.0, 1800.0);
      Check(
        (FrameIdx.Count = cSimTotalTicks + 1) and
        (FrameIdx.TimeToTick(0.0) = 0) and
        (FrameIdx.TimeToTick(900.0) = 27000) and
        (FrameIdx.TimeToTick(1800.0) = 54000) and
        (Abs(FrameIdx.TickToTime(27000) - 900.0) < 0.001) and
        (FrameIdx.TickToPackageCursor(300) = 9),
        'ReplayFrameIndex O(log N) Time/Tick/Cursor',
        Format('Entries=%d, TimeToTick(900s)=%d, Cursor(300)=%d',
          [FrameIdx.Count, FrameIdx.TimeToTick(900.0), FrameIdx.TickToPackageCursor(300)])
      );
    finally
      FrameIdx.Free;
    end;

    {---------------------------------------------------------------------------
      5. 30-Minute Match Simulation (54,000 ticks @ 30 Hz) + Bi-Directional Seek
    ---------------------------------------------------------------------------}
    InitDemoWorld(Host.World);
    Host.RenderedSteps := 0;
    Host.HeadlessSteps := 0;

    Scrubber := TReplayScrubber.Create(DefaultReplayScrubberConfig);
    try
      Scrubber.Reset(cSimTotalTicks);
      Scrubber.FrameIndex.BuildFromFixedTickRate(cSimTotalTicks, 30.0);
      Scrubber.SetProceduralCallbacks(@DemoCaptureProc, @DemoRestoreProc, @DemoSimStepProc, @Host);

      { Pre-generate 100 random benchmark target ticks so we capture full 64 KiB CRC32 ground-truth hashes }
      SetLength(RefHashes, cSimTotalTicks + 1);
      SetLength(NeedRefHash, cSimTotalTicks + 1);
      FillChar(NeedRefHash[0], Length(NeedRefHash), 0);

      NeedRefHash[0] := True;
      NeedRefHash[449] := True;
      NeedRefHash[450] := True;
      NeedRefHash[1000] := True;
      NeedRefHash[1001] := True;
      NeedRefHash[1033] := True;
      NeedRefHash[4500] := True;
      NeedRefHash[18000] := True;
      NeedRefHash[31500] := True;
      NeedRefHash[42000] := True;
      NeedRefHash[44700] := True;
      NeedRefHash[53700] := True;
      NeedRefHash[cSimTotalTicks] := True;

      Prng := LongWord($A51BEEF1);
      for I := 0 to cRandBenchCount - 1 do
      begin
        BwdStartTicks[I] := 30000 + Int64(XorShift32(Prng) mod 24000);
        BwdTargetTicks[I] := Int64(XorShift32(Prng) mod LongWord(BwdStartTicks[I]));
        NeedRefHash[Integer(BwdTargetTicks[I])] := True;
      end;
      for I := 0 to cRandBenchCount - 1 do
      begin
        FwdStartTicks[I] := Int64(XorShift32(Prng) mod 24000);
        FwdTargetTicks[I] := FwdStartTicks[I] + 1 +
          Int64(XorShift32(Prng) mod LongWord(cSimTotalTicks - FwdStartTicks[I]));
        NeedRefHash[Integer(FwdTargetTicks[I])] := True;
      end;

      { Capture pinned Tick 0 anchor }
      RefHashes[0] := DemoWorldHash(Host.World);
      Check(Scrubber.CaptureKeyframeNow(True), 'Capture Tick 0 Anchor', 'Pinned=True');

      { Drive full 30-minute match (54,000 ticks) recording ground-truth hashes }
      Scrubber.Play;
      Scrubber.SetPlaybackSpeed(1.0);
      for T := 1 to cSimTotalTicks do
      begin
        TicksRan := Scrubber.Update(1.0 / 30.0);
        if TicksRan <> 1 then
        begin
          while Scrubber.CurrentTick < Int64(T) do
            Scrubber.Update(0.001);
        end;
        if NeedRefHash[T] then
          RefHashes[T] := DemoWorldHash(Host.World);
      end;

      Check(
        (Scrubber.CurrentTick = cSimTotalTicks) and
        (Scrubber.PlaybackState = rpsFinished) and
        (Scrubber.Keyframes.Count = 121),
        '30-Min Forward Playback & 15s Keyframes',
        Format('EndTick=%d, Keyframes=%d (expected 121), State=%s',
          [Scrubber.CurrentTick, Scrubber.Keyframes.Count,
           ReplayPlaybackStateToStr(Scrubber.PlaybackState)])
      );

      { Add Timeline Bookmarks / Battle Markers }
      Scrubber.AddBookmark(4500, rmkBattleStart, 'First Skirmish', 0, 'Cavalry raid', 120.0, 240.0);
      Scrubber.AddBookmark(18000, rmkAgeUp, '18th Century Reached', 0, 'Player 1', 50.0, 60.0);
      Scrubber.AddBookmark(31500, rmkBattleStart, 'Central Bridge Battle', 1, '2000 units', 512.0, 512.0);
      Scrubber.AddBookmark(42000, rmkWonder, 'Cathedral Completed', 2, 'Wonder timer', 800.0, 300.0);
      Scrubber.AddBookmark(48000, rmkDesync, 'Sync Warning Check', -1, 'Audit point', 0.0, 0.0);
      Scrubber.AddBookmark(53500, rmkVictory, 'Match Decisive Push', 0, 'GG', 900.0, 900.0);

      { 5a. Backward seek -10s (54000 -> 53700) }
      SeekRes := Scrubber.RewindSeconds(10.0);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 53700) and
        (SeekRes.Direction = rsdBackward) and SeekRes.UsedKeyframe and
        (DemoWorldHash(Host.World) = RefHashes[53700]),
        'Backward Seek -10s (54000 -> 53700)',
        Format('Hash=$%.8x EXACT, KF=%d, CatchUp=%d ticks, %s ms',
          [RefHashes[53700], SeekRes.KeyframeTick, SeekRes.CatchUpTicks,
           FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5b. Backward seek -5m (53700 -> 44700) }
      SeekRes := Scrubber.RewindSeconds(300.0);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 44700) and
        (DemoWorldHash(Host.World) = RefHashes[44700]),
        'Backward Seek -5m (53700 -> 44700)',
        Format('Hash=$%.8x EXACT, KF=%d, CatchUp=%d ticks, %s ms',
          [RefHashes[44700], SeekRes.KeyframeTick, SeekRes.CatchUpTicks,
           FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5c. Backward seek to Tick 0 (44700 -> 0) }
      SeekRes := Scrubber.SeekToTick(0);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 0) and
        (SeekRes.CatchUpTicks = 0) and
        (DemoWorldHash(Host.World) = RefHashes[0]),
        'Backward Seek to Tick 0',
        Format('Hash=$%.8x EXACT, CatchUp=0, %s ms',
          [RefHashes[0], FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5d. Forward seek +10m (0 -> 18000) using cached keyframe }
      SeekRes := Scrubber.FastForwardSeconds(600.0);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 18000) and
        (SeekRes.Direction = rsdForward) and SeekRes.UsedKeyframe and
        (DemoWorldHash(Host.World) = RefHashes[18000]),
        'Forward Seek +10m (0 -> 18000)',
        Format('Hash=$%.8x EXACT, KF=%d, CatchUp=%d, %s ms',
          [RefHashes[18000], SeekRes.KeyframeTick, SeekRes.CatchUpTicks,
           FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5e. Forward seek to end (18000 -> 54000) }
      SeekRes := Scrubber.SeekToTick(cSimTotalTicks);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = cSimTotalTicks) and
        (DemoWorldHash(Host.World) = RefHashes[cSimTotalTicks]),
        'Forward Seek to End (18000 -> 54000)',
        Format('Hash=$%.8x EXACT, %s ms',
          [RefHashes[cSimTotalTicks], FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5f. Single-tick step back (-1) across keyframe boundary (450 -> 449) & forward (+1) }
      SeekRes := Scrubber.SeekToTick(450);
      Check(
        SeekRes.Success and (DemoWorldHash(Host.World) = RefHashes[450]),
        'Seek to Keyframe Boundary (Tick 450)',
        Format('Hash=$%.8x EXACT', [RefHashes[450]])
      );
      SeekRes := Scrubber.StepTicks(-1);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 449) and
        (SeekRes.KeyframeTick = 0) and (SeekRes.CatchUpTicks = 449) and
        (DemoWorldHash(Host.World) = RefHashes[449]),
        'Single-Tick Step Back (-1: 450 -> 449)',
        Format('Hash=$%.8x EXACT, KF=0, CatchUp=449, %s ms',
          [RefHashes[449], FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );
      SeekRes := Scrubber.StepTicks(+1);
      Check(
        SeekRes.Success and (SeekRes.FinalTick = 450) and
        (DemoWorldHash(Host.World) = RefHashes[450]),
        'Single-Tick Step Forward (+1: 449 -> 450)',
        Format('Hash=$%.8x EXACT, %s ms',
          [RefHashes[450], FormatFloatDot('%.3f', SeekRes.TotalSeekMs)])
      );

      { 5g. Bookmark navigation (next, prev, filtered kind) }
      Scrubber.SeekToTick(0);
      Check(
        Scrubber.JumpToNextBookmark(SeekRes) and (SeekRes.FinalTick = 4500) and
        (DemoWorldHash(Host.World) = RefHashes[4500]) and
        Scrubber.JumpToNextBookmarkOfKind(rmkWonder, SeekRes) and (SeekRes.FinalTick = 42000) and
        (DemoWorldHash(Host.World) = RefHashes[42000]) and
        Scrubber.JumpToPrevBookmarkOfKind(rmkBattleStart, SeekRes) and (SeekRes.FinalTick = 31500) and
        (DemoWorldHash(Host.World) = RefHashes[31500]) and
        Scrubber.FindPrevBookmark(31500, rmkAgeUp, True, Bm) and (Bm.Tick = 18000),
        'Timeline Bookmarks Navigation',
        'Next(4500) -> NextKind[Wonder](42000) -> PrevKind[BattleStart](31500) EXACT'
      );

      { 5h. Variable speeds (0.25x..32x), Pause/Resume, Fractional Accumulator }
      Scrubber.SeekToTick(1000);
      Scrubber.Play;
      Scrubber.SetPlaybackSpeed(0.25);
      Check(
        (Scrubber.Update(1.0 / 30.0) = 0) and
        (Scrubber.Update(1.0 / 30.0) = 0) and
        (Scrubber.Update(1.0 / 30.0) = 0) and
        (Scrubber.Update(1.0 / 30.0) = 1) and
        (Scrubber.CurrentTick = 1001) and
        (DemoWorldHash(Host.World) = RefHashes[1001]),
        'Fractional Speed 0.25x Accumulator',
        '4 frames @ 1/30s -> 0,0,0,1 ticks (Tick=1001 EXACT)'
      );

      Scrubber.Pause;
      Check(
        (Scrubber.PlaybackState = rpsPaused) and (Scrubber.Update(1.0) = 0) and
        (Scrubber.CurrentTick = 1001),
        'Pause Halts Advancement',
        'Update(1.0s) while paused = 0 ticks'
      );

      Scrubber.Resume;
      Scrubber.SetPlaybackSpeed(32.0);
      RenderedBefore := Host.RenderedSteps;
      HeadlessBefore := Host.HeadlessSteps;
      TicksRan := Scrubber.Update(1.0 / 30.0);
      Check(
        (TicksRan = 32) and (Scrubber.CurrentTick = 1033) and
        (Host.RenderedSteps - RenderedBefore = 1) and
        (Host.HeadlessSteps - HeadlessBefore = 31) and
        (DemoWorldHash(Host.World) = RefHashes[1033]),
        'Turbo Speed 32x + Headless Intermediate Ticks',
        Format('32 ticks in 1 frame (31 headless + 1 rendered), Tick=1033 EXACT', [])
      );

      { 5i. Random Latency Benchmark: 50 backward + 50 forward seeks across 30-min match }
      BenchStateOk := True;

      { 50 random backward seeks }
      for I := 0 to cRandBenchCount - 1 do
      begin
        Scrubber.SeekToTick(BwdStartTicks[I]);
        TargetTick := BwdTargetTicks[I];
        SeekRes := Scrubber.SeekToTick(TargetTick);
        BwdTimes[I] := SeekRes.TotalSeekMs;
        if (not SeekRes.Success) or (SeekRes.FinalTick <> TargetTick) or
           (DemoWorldHash(Host.World) <> RefHashes[Integer(TargetTick)]) then
          BenchStateOk := False;
      end;

      { 50 random forward seeks }
      for I := 0 to cRandBenchCount - 1 do
      begin
        Scrubber.SeekToTick(FwdStartTicks[I]);
        TargetTick := FwdTargetTicks[I];
        SeekRes := Scrubber.SeekToTick(TargetTick);
        FwdTimes[I] := SeekRes.TotalSeekMs;
        if (not SeekRes.Success) or (SeekRes.FinalTick <> TargetTick) or
           (DemoWorldHash(Host.World) <> RefHashes[Integer(TargetTick)]) then
          BenchStateOk := False;
      end;

      SortDoubles(BwdTimes, cRandBenchCount);
      SortDoubles(FwdTimes, cRandBenchCount);

      SumVal := 0.0;
      for I := 0 to cRandBenchCount - 1 do
        SumVal := SumVal + BwdTimes[I];
      BwdAvg := SumVal / IntToFloat(cRandBenchCount);
      BwdP95 := BwdTimes[(cRandBenchCount * 95) div 100];
      BwdMax := BwdTimes[cRandBenchCount - 1];

      SumVal := 0.0;
      for I := 0 to cRandBenchCount - 1 do
        SumVal := SumVal + FwdTimes[I];
      FwdAvg := SumVal / IntToFloat(cRandBenchCount);
      FwdP95 := FwdTimes[(cRandBenchCount * 95) div 100];
      FwdMax := FwdTimes[cRandBenchCount - 1];

      Check(
        BenchStateOk,
        '100 Random Bi-Directional Seeks (50 Bwd + 50 Fwd)',
        Format('100/100 exact state hashes! Bwd avg=%s ms (p95=%s, max=%s) | Fwd avg=%s ms (p95=%s, max=%s)',
          [FormatFloatDot('%.3f', BwdAvg), FormatFloatDot('%.3f', BwdP95), FormatFloatDot('%.3f', BwdMax),
           FormatFloatDot('%.3f', FwdAvg), FormatFloatDot('%.3f', FwdP95), FormatFloatDot('%.3f', FwdMax)])
      );

      Stats := Scrubber.GetStats;
      if Stats.KeyframeStats.TotalCompressMs > 0.0 then
        CompMBs := (IntToFloat(Stats.KeyframeStats.TotalRawBytes) / (1024.0 * 1024.0)) /
                   (Stats.KeyframeStats.TotalCompressMs / 1000.0)
      else
        CompMBs := 0.0;
      if Stats.KeyframeStats.TotalDecompressMs > 0.0 then
        DecompMBs := ((IntToFloat(SizeOf(TDemoWorldState)) * IntToFloat(Stats.KeyframeStats.DecompressCalls)) /
                      (1024.0 * 1024.0)) / (Stats.KeyframeStats.TotalDecompressMs / 1000.0)
      else
        DecompMBs := 0.0;

      Lines.Add('--- 30-Minute Benchmark Telemetry ---');
      Lines.Add(Format('  World Snapshot Size : %d bytes (%s KiB)',
        [SizeOf(TDemoWorldState), FormatFloatDot('%.2f', IntToFloat(SizeOf(TDemoWorldState)) / 1024.0)]));
      Lines.Add(Format('  Keyframes Stored    : %d (every 15s / 450 ticks)',
        [Stats.KeyframeStats.KeyframeCount]));
      Lines.Add(Format('  Raw vs Compressed   : %s MiB -> %s MiB (Ratio: %sx, Saved: %s%%)',
        [FormatFloatDot('%.2f', IntToFloat(Stats.KeyframeStats.TotalRawBytes) / (1024.0 * 1024.0)),
         FormatFloatDot('%.2f', IntToFloat(Stats.KeyframeStats.TotalCompressedBytes) / (1024.0 * 1024.0)),
         FormatFloatDot('%.2f', Stats.KeyframeStats.CompressionRatio),
         FormatFloatDot('%.1f', Stats.KeyframeStats.SpaceSavedPercent)]));
      Lines.Add(Format('  Codec Throughput    : Compress=%s MB/s, Decompress=%s MB/s',
        [FormatFloatDot('%.1f', CompMBs), FormatFloatDot('%.1f', DecompMBs)]));
      Lines.Add(Format('  Status HUD Sample   : %s', [Scrubber.FormatStatusLine]));
    finally
      Scrubber.Free;
    end;

    {---------------------------------------------------------------------------
      6. Smart Alternating Thinning Eviction Under Tight Memory Cap (2-Hr Sim)
    ---------------------------------------------------------------------------}
    InitDemoWorld(Host.World);
    SetLength(RawBuf, SizeOf(TDemoWorldState));
    Move(Host.World, RawBuf[0], SizeOf(TDemoWorldState));
    CompressSnapshot(RawBuf, CompBuf, True);
    OneCompSize := Length(CompBuf);
    BudgetBytes := Int64(OneCompSize) * 18; { Allow ~18 keyframes out of 120 }

    ThinStore := TKeyframeStore.Create(BudgetBytes);
    try
      for I := 0 to 119 do
      begin
        if I > 0 then
          StepDemoWorld(Host.World, Int64(I) * 1800); { 120 keyframes covering 2 hours (60s apart) }
        Move(Host.World, RawBuf[0], SizeOf(TDemoWorldState));
        ThinStore.AddKeyframe(
          Int64(I) * 1800,
          I * 60.0,
          RawBuf,
          Host.World.PackageCursor,
          Integer(Host.World.RngSeed),
          DemoWorldHash(Host.World),
          (I = 0) { Pin Tick 0 }
        );
      end;

      ThinStats := ThinStore.GetStats;
      HasTick0 := ThinStore.FindExactTick(0, IdxFound);
      HasLast := ThinStore.FindExactTick(Int64(119) * 1800, IdxFound);
      HasEarly := False;
      HasMid := False;
      HasLate := False;
      ThinOk := True;

      for I := 0 to ThinStore.Count - 1 do
      begin
        if not ThinStore.ExtractKeyframe(I, DecBuf, ThinMeta) then
          ThinOk := False;
        if (ThinMeta.Tick > 0) and (ThinMeta.Tick < 72000) then
          HasEarly := True;
        if (ThinMeta.Tick >= 72000) and (ThinMeta.Tick < 144000) then
          HasMid := True;
        if (ThinMeta.Tick >= 144000) and (ThinMeta.Tick < Int64(119) * 1800) then
          HasLate := True;
      end;

      Check(
        ThinOk and
        (ThinStats.TotalCompressedBytes <= ThinStats.MaxMemoryBytes) and
        (ThinStats.EvictedByThinning >= 90) and
        HasTick0 and HasLast and HasEarly and HasMid and HasLate,
        'Smart Thinning Eviction (2-Hour Match Under Cap)',
        Format('Kept %d/120 KF (%d/%d B), Evicted=%d, MaxThinLvl=%d, Coverage=[Tick0+Early+Mid+Late+End]',
          [ThinStats.KeyframeCount, ThinStats.TotalCompressedBytes, ThinStats.MaxMemoryBytes,
           ThinStats.EvictedByThinning, ThinStats.MaxThinningLevel])
      );
    finally
      ThinStore.Free;
    end;

    {---------------------------------------------------------------------------
      7. Async Background Compression + 64-bit FNV-1a StateHash + DynamicOnly
    ---------------------------------------------------------------------------}
    AsyncStore := TKeyframeStore.Create(Int64(64) * 1024 * 1024);
    OutMS := TMemoryStream.Create;
    try
      SetLength(RawBuf, 65536);
      FillChar(RawBuf[0], Length(RawBuf), 0);
      for I := 0 to 2047 do
        RawBuf[I * 8] := Byte((I * 37) and $FF);
      ExpectedHash64 := ComputeSnapshotHash64(RawBuf[0], Length(RawBuf));

      OwnedMS := TMemoryStream.Create;
      OwnedMS.WriteBuffer(RawBuf[0], Length(RawBuf));
      OwnedMS.Position := 0;

      AsyncOk := AsyncStore.AddKeyframeOwnedStreamAsync(
        900, 30.0, OwnedMS, 42, 777, 0, False, True
      );
      AsyncOk := AsyncOk and (OwnedMS = nil) and (AsyncStore.Count = 1);
      if OwnedMS <> nil then
        FreeAndNil(OwnedMS);

      { Immediate read BEFORE/DURING background compression }
      OutMS.Clear;
      AsyncOk := AsyncOk and
                 AsyncStore.FindNearestPrecedingByTime(35.0, IdxFound) and
                 AsyncStore.ExtractKeyframeToStream(IdxFound, OutMS, AsyncMeta1) and
                 (OutMS.Size = Length(RawBuf)) and
                 CompareMem(OutMS.Memory, @RawBuf[0], Length(RawBuf)) and
                 AsyncMeta1.DynamicOnly and
                 (AsyncMeta1.StateHash = ExpectedHash64);

      { Wait for worker thread to finish compression, then verify compressed read }
      AsyncOk := AsyncOk and AsyncStore.FlushAsyncCompression(5000);
      OutMS.Clear;
      AsyncOk := AsyncOk and
                 (AsyncStore.GetPendingCompressionCount = 0) and
                 AsyncStore.ExtractKeyframeToStream(IdxFound, OutMS, AsyncMeta2) and
                 (OutMS.Size = Length(RawBuf)) and
                 CompareMem(OutMS.Memory, @RawBuf[0], Length(RawBuf)) and
                 AsyncMeta2.DynamicOnly and
                 (AsyncMeta2.StateHash = ExpectedHash64) and
                 (AsyncMeta2.CompressedSize < AsyncMeta2.RawSize);

      Check(
        AsyncOk,
        'Async Background Compression + FNV1a-64 StateHash + DynamicOnly',
        Format('Raw=%d B -> Comp=%d B, DynamicOnly=%d, Hash=$%s',
          [AsyncMeta2.RawSize, AsyncMeta2.CompressedSize,
           Ord(AsyncMeta2.DynamicOnly), IntToHex(Int64(AsyncMeta2.StateHash), 16)])
      );
    finally
      OutMS.Free;
      AsyncStore.Free;
    end;

    if AllPassed then
      Lines.Add('=== ALL REPLAY SCRUBBER SELF-TESTS PASSED ===')
    else
      Lines.Add('=== SOME REPLAY SCRUBBER SELF-TESTS FAILED ===');

    Report := Lines.Text;
    Result := AllPassed;
  finally
    Lines.Free;
  end;
end;

end.
