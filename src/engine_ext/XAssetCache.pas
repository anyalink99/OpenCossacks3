unit XAssetCache;

{===============================================================================
  Cossacks 3 Engine Extension: 64-bit Thread-Safe LRU Asset & VFS Memory Cache
  File: src/engine_ext/XAssetCache.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Design Highlights:
    1. O(1) hash-indexed intrusive doubly-linked LRU cache (TAssetMemoryCache)
       with 64-bit Int64/UInt64 byte-budget accounting (default 1 GiB on Win64,
       128 MiB on Win32; scales cleanly to 2 GiB - 64 GiB RAM budgets).
    2. Separate intrusive LRU chains per priority tier (apLow..apCritical) plus
       a dedicated pinned chain -> strictly O(1) eviction even with thousands
       of pinned UI/cursor/font assets.
    3. Reference-counted immutable payload blocks (TAssetBuffer) powering
       zero-copy TCustomMemoryStream read views (TAssetCacheReadStream):
       readers hold zero cache locks while streaming and remain 100% safe even
       if the backing entry is concurrently evicted, replaced, or cleared.
    4. Thread-safe read/write locking (TMultiReadExclusiveWriteSynchronizer +
       TCriticalSection, or single TCriticalSection mode) with deterministic
       lock hierarchy to guarantee freedom from deadlocks.
    5. Configurable via [AssetCache] INI section (budget, entry cap, auto-pin
       wildcard patterns, initial buckets, lock mode) plus full hit/miss/
       eviction/bytes-saved telemetry (TAssetCacheStats).
    6. Built-in self-test & micro-benchmark suite (RunAssetCacheSelfTest).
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
  cAssetCacheVersion = '1.0.0';

  {$IFDEF CPUX86_64}
  cAssetCacheArch = 'x86_64';
  cDefaultAssetCacheMaxBytes: Int64      = Int64(1024) * 1024 * 1024;       { 1 GiB }
  cDefaultAssetCacheMaxEntryBytes: Int64 = Int64(256) * 1024 * 1024;        { 256 MiB }
  cAssetCacheHardMaxBytes: Int64         = Int64(64) * 1024 * 1024 * 1024;  { 64 GiB }
  {$ELSE}
  cAssetCacheArch = 'i386';
  cDefaultAssetCacheMaxBytes: Int64      = Int64(128) * 1024 * 1024;        { 128 MiB }
  cDefaultAssetCacheMaxEntryBytes: Int64 = Int64(32) * 1024 * 1024;         { 32 MiB }
  cAssetCacheHardMaxBytes: Int64         = Int64(64) * 1024 * 1024 * 1024;  { 64 GiB logical accounting cap }
  {$ENDIF}

  cAssetCacheMinBudgetBytes: Int64 = 1024; { Allow small budgets for targeted tests }
  cDefaultAssetCacheBuckets        = 16384;
  cMinAssetCacheBuckets            = 16;
  cMaxAssetCacheBuckets            = 1048576;
  cDefaultAssetCacheMaxPinnedPct   = 100;

  cAssetCacheIniSection            = 'AssetCache';
  cDefaultAutoPinPatterns          = 'data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt';

type
  { Cross-compiler 64-bit unsigned & pointer-sized aliases }
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(UInt64)}
  UInt64 = Int64;
      {$IFEND}
      {$IF not Declared(PtrUInt)}
  PtrUInt = Cardinal;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = LongInt;
      {$IFEND}
    {$ELSE}
  UInt64 = Int64;
  PtrUInt = Cardinal;
  PtrInt = LongInt;
    {$ENDIF}
  {$ENDIF}

  { Eviction priority tier (lower tiers evict before higher tiers; strict LRU within each tier) }
  TAssetPriority = (
    apLow      = 0,  { Streaming / large one-shot assets }
    apNormal   = 1,  { Standard textures, models, maps, audio }
    apHigh     = 2,  { Frequently reused battle sprites, shaders, scripts }
    apCritical = 3   { Critical UI, cursors, fonts }
  );

  { Thread synchronization backend }
  TAssetCacheLockMode = (
    aclmReadWrite,       { TMultiReadExclusiveWriteSynchronizer + lightweight LRU TCriticalSection }
    aclmCriticalSection  { Single TCriticalSection }
  );

  { Cache configuration (also loadable from [AssetCache] INI section) }
  TAssetCacheConfig = record
    Enabled: Boolean;
    MaxBytes: Int64;
    MaxEntryBytes: Int64;       { 0 = allow any entry <= MaxBytes }
    MaxPinnedPercent: Integer;  { 0..100 (% of MaxBytes allowed for pinned entries) }
    InitialBuckets: Integer;
    CachePakReads: Boolean;
    CacheLooseFiles: Boolean;
    LockMode: TAssetCacheLockMode;
    AutoPinPatterns: AnsiString; { Comma-separated wildcard patterns }
  end;

  { Immutable reference-counted payload block backing zero-copy read streams }
  PAssetBuffer = ^TAssetBuffer;
  TAssetBuffer = record
    Data: Pointer;
    Size: Int64;
    RefCount: LongInt;
  end;

  { Intrusive hash-chained & doubly-linked LRU cache node }
  PAssetCacheEntry = ^TAssetCacheEntry;
  TAssetCacheBucketArray = array of PAssetCacheEntry;
  TAssetCacheEntry = record
    Key: AnsiString;
    OriginalPath: AnsiString;
    KeyHash: LongWord;
    Buffer: PAssetBuffer;
    Priority: TAssetPriority;
    Pinned: Boolean;
    HitCount: UInt64;
    LastAccessTick: UInt64;
    SourceTimestamp: Int64;
    HashNext: PAssetCacheEntry;
    LruPrev: PAssetCacheEntry;
    LruNext: PAssetCacheEntry;
  end;

  { Metadata snapshot for a single cached asset }
  TAssetCacheEntryInfo = record
    Key: AnsiString;
    OriginalPath: AnsiString;
    SizeBytes: Int64;
    Priority: TAssetPriority;
    Pinned: Boolean;
    HitCount: UInt64;
    LastAccessTick: UInt64;
    SourceTimestamp: Int64;
    ActiveReaders: LongInt;
  end;

  { Comprehensive 64-bit cache telemetry snapshot }
  TAssetCacheStats = record
    MaxBytes: Int64;
    MaxEntryBytes: Int64;
    MaxPinnedBytes: Int64;
    UsedBytes: Int64;
    PinnedBytes: Int64;
    PeakUsedBytes: Int64;
    EntryCount: Integer;
    PinnedCount: Integer;
    BucketCount: Integer;
    MaxChainLength: Integer;
    Hits: UInt64;
    Misses: UInt64;
    Insertions: UInt64;
    Updates: UInt64;
    Evictions: UInt64;
    Invalidations: UInt64;
    PinRejections: UInt64;
    OversizedSkips: UInt64;
    BytesSaved: UInt64;
    BytesLoaded: UInt64;
    BytesEvicted: UInt64;
    HitRatePercent: Double;
    UtilizationPercent: Double;
  end;

  { Callback for GetOrLoad VFS integration }
  TAssetStreamLoaderFunc = function(const FilePath: AnsiString; UserData: Pointer): TStream;

  { Zero-copy, read-only TCustomMemoryStream view over a ref-counted TAssetBuffer }
  TAssetCacheReadStream = class(TCustomMemoryStream)
  private
    FBuffer: PAssetBuffer;
    function GetAssetSize: Int64;
  protected
    procedure SetSize(NewSize: Longint); overload; override;
    procedure SetSize(const NewSize: Int64); overload; override;
  public
    constructor Create(ABuffer: PAssetBuffer);
    destructor Destroy; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    property AssetSize: Int64 read GetAssetSize;
  end;

  { Thread-safe O(1) hash-indexed 64-bit LRU Asset & VFS Memory Cache }
  TAssetMemoryCache = class(TObject)
  private
    FRWLock: TMultiReadExclusiveWriteSynchronizer;
    FLRULock: TCriticalSection;
    FLockMode: TAssetCacheLockMode;
    FEnabled: Boolean;
    FCachePakReads: Boolean;
    FCacheLooseFiles: Boolean;

    { 64-bit byte-budget accounting }
    FMaxBytes: Int64;
    FMaxEntryBytes: Int64;
    FMaxPinnedPercent: Integer;
    FUsedBytes: Int64;
    FPinnedBytes: Int64;
    FPeakUsedBytes: Int64;

    { Hash table (power-of-two buckets, intrusive chaining) }
    FBuckets: TAssetCacheBucketArray;
    FBucketMask: LongWord;
    FEntryCount: Integer;
    FPinnedCount: Integer;

    { Separate O(1) intrusive doubly-linked lists per priority + pinned chain }
    FLruHead: array[TAssetPriority] of PAssetCacheEntry;
    FLruTail: array[TAssetPriority] of PAssetCacheEntry;
    FPinnedHead: PAssetCacheEntry;
    FPinnedTail: PAssetCacheEntry;

    { Auto-pin wildcard patterns }
    FAutoPinPatterns: array of AnsiString;
    FAutoPinPatternRaw: AnsiString;

    { Cumulative 64-bit telemetry counters (protected by FLRULock) }
    FHits: UInt64;
    FMisses: UInt64;
    FInsertions: UInt64;
    FUpdates: UInt64;
    FEvictions: UInt64;
    FInvalidations: UInt64;
    FPinRejections: UInt64;
    FOversizedSkips: UInt64;
    FBytesSaved: UInt64;
    FBytesLoaded: UInt64;
    FBytesEvicted: UInt64;

    { Lock helpers }
    procedure AcquireReadLock;
    procedure ReleaseReadLock;
    procedure AcquireWriteLock;
    procedure ReleaseWriteLock;

    { Internal hash & list helpers (caller holds write lock unless noted) }
    function ComputeMaxPinnedBytes: Int64;
    function FindEntryLocked(const NormKey: AnsiString; KeyHash: LongWord): PAssetCacheEntry;
    procedure InsertIntoHashLocked(Entry: PAssetCacheEntry);
    procedure RemoveFromHashLocked(Entry: PAssetCacheEntry);
    procedure RehashIfNeededLocked;
    procedure RehashToLocked(NewBucketCount: Integer);

    procedure LinkToLruHeadLocked(Entry: PAssetCacheEntry);
    procedure UnlinkFromLruLocked(Entry: PAssetCacheEntry);
    procedure TouchEntryLruLocked(Entry: PAssetCacheEntry);
    procedure DestroyEntryLocked(Entry: PAssetCacheEntry);
    function EvictOneVictimLocked: Boolean;
    function EvictForSpaceLocked(NeededBytes: Int64): Boolean;
    function CanAcceptSizeLocked(Size: Int64; Pinned: Boolean; ExistingEntry: PAssetCacheEntry): Boolean;
    function ShouldAutoPinLocked(const NormKey: AnsiString): Boolean;
    procedure ParseAutoPinPatternsLocked(const PatternsCSV: AnsiString);

    function GetEnabled: Boolean;
    procedure SetEnabled(Value: Boolean);
    function GetMaxBytes: Int64;
    function GetUsedBytes: Int64;
    function GetPinnedBytes: Int64;
    function GetEntryCount: Integer;
  public
    constructor Create; overload;
    constructor Create(const Config: TAssetCacheConfig); overload;
    destructor Destroy; override;

    { Configuration }
    procedure ApplyConfig(const Config: TAssetCacheConfig);
    function GetConfig: TAssetCacheConfig;
    procedure SetMaxBytes(NewMaxBytes: Int64);
    procedure SetMaxEntryBytes(NewMaxEntryBytes: Int64);
    procedure SetMaxPinnedPercent(Percent: Integer);
    procedure SetAutoPinPatterns(const PatternsCSV: AnsiString);
    procedure AddAutoPinPattern(const Pattern: AnsiString);
    procedure ClearAutoPinPatterns;
    function ShouldAutoPin(const Path: AnsiString): Boolean;

    { Core cache operations }
    function Put(const Key: AnsiString; const Data; Size: Int64;
      Priority: TAssetPriority = apNormal; Pinned: Boolean = False;
      SourceTimestamp: Int64 = 0): Boolean;
    function PutStream(const Key: AnsiString; Source: TStream;
      Priority: TAssetPriority = apNormal; Pinned: Boolean = False;
      SourceTimestamp: Int64 = 0): Boolean;
    function OpenReadView(const Key: AnsiString): TCustomMemoryStream;
    function TryCopyTo(const Key: AnsiString; Dest: TStream): Boolean;

    { High-level VFS / loader integration }
    function GetOrLoad(const Key: AnsiString; Loader: TAssetStreamLoaderFunc;
      UserData: Pointer = nil; Priority: TAssetPriority = apNormal;
      ForcePin: Boolean = False): TCustomMemoryStream;
    function OpenFileCached(const FileName: AnsiString;
      Priority: TAssetPriority = apNormal;
      ForcePin: Boolean = False): TCustomMemoryStream;

    { Lookup, pinning, priority & eviction control }
    function Contains(const Key: AnsiString): Boolean;
    function TryGetEntryInfo(const Key: AnsiString; out Info: TAssetCacheEntryInfo): Boolean;
    function Pin(const Key: AnsiString): Boolean;
    function Unpin(const Key: AnsiString): Boolean;
    function IsPinned(const Key: AnsiString): Boolean;
    function SetPriority(const Key: AnsiString; Priority: TAssetPriority): Boolean;
    function Invalidate(const Key: AnsiString): Boolean;
    function InvalidatePrefix(const PathPrefix: AnsiString): Integer;
    procedure Clear(KeepPinned: Boolean = False);
    function TrimToBytes(TargetBytes: Int64): Int64;

    { Telemetry }
    function GetStats: TAssetCacheStats;
    procedure ResetTelemetry;

    property Enabled: Boolean read GetEnabled write SetEnabled;
    property MaxBytes: Int64 read GetMaxBytes write SetMaxBytes;
    property UsedBytes: Int64 read GetUsedBytes;
    property PinnedBytes: Int64 read GetPinnedBytes;
    property EntryCount: Integer read GetEntryCount;
    property CachePakReads: Boolean read FCachePakReads write FCachePakReads;
    property CacheLooseFiles: Boolean read FCacheLooseFiles write FCacheLooseFiles;
  end;

{ Configuration & INI helpers }
function DefaultAssetCacheConfig: TAssetCacheConfig;
function LoadAssetCacheConfigFromIni(const IniPath: AnsiString;
  const Section: AnsiString = cAssetCacheIniSection): TAssetCacheConfig;
procedure SaveAssetCacheConfigToIni(const IniPath: AnsiString;
  const Config: TAssetCacheConfig;
  const Section: AnsiString = cAssetCacheIniSection);

{ Key normalization, hashing & wildcard helpers }
function NormalizeAssetCacheKey(const Path: AnsiString): AnsiString;
function HashAssetCacheKey(const NormalizedKey: AnsiString): LongWord;
function MatchAssetWildcard(const Text, Pattern: AnsiString): Boolean;

{ Global singleton lifecycle }
function GlobalAssetCache: TAssetMemoryCache;
function InitGlobalAssetCache(const Config: TAssetCacheConfig): TAssetMemoryCache; overload;
function InitGlobalAssetCache(const IniPath: AnsiString = ''): TAssetMemoryCache; overload;
procedure ShutdownGlobalAssetCache;

{ Formatting & diagnostics }
function FormatAssetCacheBytes(Bytes: Int64): AnsiString;
function FormatAssetCacheUInt64(Value: UInt64): AnsiString;
function FormatAssetCacheStats(const Stats: TAssetCacheStats): AnsiString;
function AssetPriorityToStr(Priority: TAssetPriority): AnsiString;

{ Built-in self-test & micro-benchmark }
function RunAssetCacheSelfTest(out Report: AnsiString): Boolean;

implementation

type
  TGetTickCount64Func = function: UInt64; stdcall;

  PByteBuffer = ^TByteBuffer;
  TByteBuffer = array[0..MaxInt - 1] of Byte;

var
  GGlobalCache: TAssetMemoryCache = nil;
  GGlobalCacheLock: TCriticalSection = nil;
  GGetTickCount64Resolved: Boolean = False;
  GGetTickCount64Func: TGetTickCount64Func = nil;

{------------------------------------------------------------------------------
  Internal low-level helpers: timing, formatting, power-of-two, ref-counted buffer
------------------------------------------------------------------------------}

function GetMonotonicTick64: UInt64;
var
  KernelMod: HMODULE;
begin
  if not GGetTickCount64Resolved then
  begin
    KernelMod := GetModuleHandleA('kernel32.dll');
    if KernelMod <> 0 then
      GGetTickCount64Func := TGetTickCount64Func(GetProcAddress(KernelMod, 'GetTickCount64'));
    GGetTickCount64Resolved := True;
  end;
  if Assigned(GGetTickCount64Func) then
    Result := GGetTickCount64Func()
  else
    Result := UInt64({$IFDEF FPC}SysUtils.GetTickCount64{$ELSE}Windows.GetTickCount{$ENDIF});
end;

function QueryPerfCounter64: Int64;
begin
  Result := 0;
  QueryPerformanceCounter(Result);
end;

function QueryPerfFreq64: Int64;
begin
  Result := 0;
  QueryPerformanceFrequency(Result);
  if Result <= 0 then
    Result := 1;
end;

function NextPowerOfTwo(Value: Integer): Integer;
var
  V: Integer;
begin
  if Value <= cMinAssetCacheBuckets then
  begin
    Result := cMinAssetCacheBuckets;
    Exit;
  end;
  if Value >= cMaxAssetCacheBuckets then
  begin
    Result := cMaxAssetCacheBuckets;
    Exit;
  end;
  V := cMinAssetCacheBuckets;
  while (V < Value) and (V < cMaxAssetCacheBuckets) do
    V := V shl 1;
  Result := V;
end;

function ClampInt64(Value, MinVal, MaxVal: Int64): Int64;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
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

function AssetBufferCreate(const SourceData; Size: Int64): PAssetBuffer;
begin
  Result := nil;
  if Size < 0 then
    Exit;
  {$IFNDEF CPUX86_64}
  if Size > High(LongInt) then
    Exit;
  {$ENDIF}
  New(Result);
  Result^.Size := Size;
  Result^.RefCount := 1;
  Result^.Data := nil;
  if Size > 0 then
  begin
    try
      {$IFDEF CPUX86_64}
      GetMem(Result^.Data, PtrUInt(Size));
      {$ELSE}
      GetMem(Result^.Data, LongInt(Size));
      {$ENDIF}
      Move(SourceData, Result^.Data^, {$IFDEF CPUX86_64}PtrInt(Size){$ELSE}LongInt(Size){$ENDIF});
    except
      if Result^.Data <> nil then
        FreeMem(Result^.Data);
      Dispose(Result);
      Result := nil;
      raise;
    end;
  end;
end;

function AssetBufferCreateFromStream(Source: TStream; Size: Int64): PAssetBuffer;
var
  BytesRead: LongInt;
  Remaining: Int64;
  Chunk: LongInt;
  DestPtr: PByte;
begin
  Result := nil;
  if (Source = nil) or (Size < 0) then
    Exit;
  {$IFNDEF CPUX86_64}
  if Size > High(LongInt) then
    Exit;
  {$ENDIF}
  New(Result);
  Result^.Size := Size;
  Result^.RefCount := 1;
  Result^.Data := nil;
  if Size > 0 then
  begin
    try
      {$IFDEF CPUX86_64}
      GetMem(Result^.Data, PtrUInt(Size));
      {$ELSE}
      GetMem(Result^.Data, LongInt(Size));
      {$ENDIF}
      DestPtr := PByte(Result^.Data);
      Remaining := Size;
      while Remaining > 0 do
      begin
        if Remaining > (16 * 1024 * 1024) then
          Chunk := 16 * 1024 * 1024
        else
          Chunk := LongInt(Remaining);
        BytesRead := Source.Read(DestPtr^, Chunk);
        if BytesRead <= 0 then
          Break;
        Inc(DestPtr, BytesRead);
        Dec(Remaining, BytesRead);
      end;
      if Remaining <> 0 then
      begin
        FreeMem(Result^.Data);
        Dispose(Result);
        Result := nil;
      end;
    except
      if Result^.Data <> nil then
        FreeMem(Result^.Data);
      Dispose(Result);
      Result := nil;
      raise;
    end;
  end;
end;

procedure AssetBufferAddRef(Buffer: PAssetBuffer);
begin
  if Buffer <> nil then
    InterlockedIncrement(Buffer^.RefCount);
end;

procedure AssetBufferRelease(Buffer: PAssetBuffer);
begin
  if Buffer <> nil then
  begin
    if InterlockedDecrement(Buffer^.RefCount) = 0 then
    begin
      if Buffer^.Data <> nil then
        FreeMem(Buffer^.Data);
      Dispose(Buffer);
    end;
  end;
end;

function FormatFixed2(WholePart: Int64; FracHundredths: Integer): AnsiString;
var
  FracStr: AnsiString;
begin
  if FracHundredths < 0 then
    FracHundredths := 0
  else if FracHundredths > 99 then
    FracHundredths := 99;
  if FracHundredths < 10 then
    FracStr := '0' + IntToStr(FracHundredths)
  else
    FracStr := IntToStr(FracHundredths);
  Result := IntToStr(WholePart) + '.' + FracStr;
end;

function FormatDouble2(Value: Double): AnsiString;
var
  Scaled: Int64;
  Neg: Boolean;
begin
  Neg := Value < 0;
  if Neg then
    Value := -Value;
  Scaled := Round(Value * 100.0);
  if Neg then
    Result := '-' + FormatFixed2(Scaled div 100, Integer(Scaled mod 100))
  else
    Result := FormatFixed2(Scaled div 100, Integer(Scaled mod 100));
end;

function FormatAssetCacheUInt64(Value: UInt64): AnsiString;
{$IFDEF FPC}
var
  Digits: array[0..31] of AnsiChar;
  Count, I: Integer;
  V: QWord;
begin
  V := QWord(Value);
  if V = 0 then
  begin
    Result := '0';
    Exit;
  end;
  Count := 0;
  while V > 0 do
  begin
    Digits[Count] := AnsiChar(Ord('0') + (V mod 10));
    V := V div 10;
    Inc(Count);
  end;
  SetLength(Result, Count);
  for I := 0 to Count - 1 do
    Result[I + 1] := Digits[Count - 1 - I];
end;
{$ELSE}
begin
  Result := IntToStr(Int64(Value));
end;
{$ENDIF}

function FormatAssetCacheBytes(Bytes: Int64): AnsiString;
const
  cKiB: Int64 = 1024;
  cMiB: Int64 = 1024 * 1024;
  cGiB: Int64 = Int64(1024) * 1024 * 1024;
  cTiB: Int64 = Int64(1024) * 1024 * 1024 * 1024;
var
  Neg: Boolean;
  AbsVal: Int64;
  Whole: Int64;
  Rem: Int64;
  Hundredths: Integer;
begin
  Neg := Bytes < 0;
  if Neg then
    AbsVal := -Bytes
  else
    AbsVal := Bytes;

  if AbsVal >= cTiB then
  begin
    Whole := AbsVal div cTiB;
    Rem := AbsVal mod cTiB;
    Hundredths := Integer((Rem * 100) div cTiB);
    Result := FormatFixed2(Whole, Hundredths) + ' TiB';
  end
  else if AbsVal >= cGiB then
  begin
    Whole := AbsVal div cGiB;
    Rem := AbsVal mod cGiB;
    Hundredths := Integer((Rem * 100) div cGiB);
    Result := FormatFixed2(Whole, Hundredths) + ' GiB';
  end
  else if AbsVal >= cMiB then
  begin
    Whole := AbsVal div cMiB;
    Rem := AbsVal mod cMiB;
    Hundredths := Integer((Rem * 100) div cMiB);
    Result := FormatFixed2(Whole, Hundredths) + ' MiB';
  end
  else if AbsVal >= cKiB then
  begin
    Whole := AbsVal div cKiB;
    Rem := AbsVal mod cKiB;
    Hundredths := Integer((Rem * 100) div cKiB);
    Result := FormatFixed2(Whole, Hundredths) + ' KiB';
  end
  else
    Result := IntToStr(AbsVal) + ' B';

  if Neg then
    Result := '-' + Result;
end;

function AssetPriorityToStr(Priority: TAssetPriority): AnsiString;
begin
  case Priority of
    apLow:      Result := 'Low';
    apNormal:   Result := 'Normal';
    apHigh:     Result := 'High';
    apCritical: Result := 'Critical';
  else
    Result := 'Unknown';
  end;
end;

function FormatAssetCacheStats(const Stats: TAssetCacheStats): AnsiString;
var
  SB: TStringList;
begin
  SB := TStringList.Create;
  try
    SB.Add('=== Cossacks 3 64-bit Asset Cache Telemetry (' + cAssetCacheArch + ' v' + cAssetCacheVersion + ') ===');
    SB.Add('Budget       : ' + FormatAssetCacheBytes(Stats.UsedBytes) + ' / ' +
      FormatAssetCacheBytes(Stats.MaxBytes) + ' (' + FormatDouble2(Stats.UtilizationPercent) + '%, peak ' +
      FormatAssetCacheBytes(Stats.PeakUsedBytes) + ')');
    SB.Add('Pinned       : ' + FormatAssetCacheBytes(Stats.PinnedBytes) + ' / ' +
      FormatAssetCacheBytes(Stats.MaxPinnedBytes) + ' (' + IntToStr(Stats.PinnedCount) + ' pinned of ' +
      IntToStr(Stats.EntryCount) + ' entries)');
    SB.Add('Entry Cap    : ' + FormatAssetCacheBytes(Stats.MaxEntryBytes) +
      ' | Buckets: ' + IntToStr(Stats.BucketCount) +
      ' (max chain: ' + IntToStr(Stats.MaxChainLength) + ')');
    SB.Add('Requests     : Hits=' + FormatAssetCacheUInt64(Stats.Hits) +
      ', Misses=' + FormatAssetCacheUInt64(Stats.Misses) +
      ' (' + FormatDouble2(Stats.HitRatePercent) + '% hit rate)');
    SB.Add('Traffic      : Saved=' + FormatAssetCacheBytes(Int64(Stats.BytesSaved)) +
      ', Loaded=' + FormatAssetCacheBytes(Int64(Stats.BytesLoaded)) +
      ', Evicted=' + FormatAssetCacheBytes(Int64(Stats.BytesEvicted)));
    SB.Add('Lifecycle    : Inserts=' + FormatAssetCacheUInt64(Stats.Insertions) +
      ', Updates=' + FormatAssetCacheUInt64(Stats.Updates) +
      ', Evictions=' + FormatAssetCacheUInt64(Stats.Evictions) +
      ', Invalidations=' + FormatAssetCacheUInt64(Stats.Invalidations) +
      ', PinRejects=' + FormatAssetCacheUInt64(Stats.PinRejections) +
      ', Oversized=' + FormatAssetCacheUInt64(Stats.OversizedSkips));
    Result := SB.Text;
  finally
    SB.Free;
  end;
end;

{------------------------------------------------------------------------------
  Key normalization, FNV-1a 32-bit hash & wildcard matching
------------------------------------------------------------------------------}

function NormalizeAssetCacheKey(const Path: AnsiString): AnsiString;
var
  StartIdx, EndIdx, I, OutLen: Integer;
  Ch, PrevCh: AnsiChar;
begin
  Result := '';
  EndIdx := Length(Path);
  if EndIdx = 0 then
    Exit;

  StartIdx := 1;
  while (StartIdx <= EndIdx) and (Path[StartIdx] <= ' ') do
    Inc(StartIdx);
  while (EndIdx >= StartIdx) and (Path[EndIdx] <= ' ') do
    Dec(EndIdx);

  if StartIdx > EndIdx then
    Exit;

  { Strip leading .\ or ./ sequences }
  while (StartIdx + 1 <= EndIdx) and (Path[StartIdx] = '.') and
        ((Path[StartIdx + 1] = '\') or (Path[StartIdx + 1] = '/')) do
    Inc(StartIdx, 2);

  if StartIdx > EndIdx then
    Exit;

  SetLength(Result, EndIdx - StartIdx + 1);
  OutLen := 0;
  PrevCh := #0;
  for I := StartIdx to EndIdx do
  begin
    Ch := Path[I];
    if Ch = '/' then
      Ch := '\'
    else if (Ch >= 'A') and (Ch <= 'Z') then
      Ch := AnsiChar(Ord(Ch) + 32);

    { Collapse repeated path separators (preserve UNC \\ only at position 1) }
    if (Ch = '\') and (PrevCh = '\') and (OutLen > 1) then
      Continue;

    Inc(OutLen);
    Result[OutLen] := Ch;
    PrevCh := Ch;
  end;

  if OutLen <> Length(Result) then
    SetLength(Result, OutLen);
end;

function HashAssetCacheKey(const NormalizedKey: AnsiString): LongWord;
const
  cFnvOffsetBasis: LongWord = $811C9DC5;
  cFnvPrime: LongWord       = $01000193;
var
  I, Len: Integer;
  H: LongWord;
begin
  H := cFnvOffsetBasis;
  Len := Length(NormalizedKey);
  for I := 1 to Len do
  begin
    H := H xor Ord(NormalizedKey[I]);
    H := H * cFnvPrime;
  end;
  Result := H;
end;

function MatchAssetWildcard(const Text, Pattern: AnsiString): Boolean;
var
  TI, PI, TLen, PLen, StarPI, MatchTI: Integer;
begin
  TLen := Length(Text);
  PLen := Length(Pattern);
  TI := 1;
  PI := 1;
  StarPI := 0;
  MatchTI := 1;

  while TI <= TLen do
  begin
    if (PI <= PLen) and ((Pattern[PI] = '?') or (Pattern[PI] = Text[TI])) then
    begin
      Inc(TI);
      Inc(PI);
    end
    else if (PI <= PLen) and (Pattern[PI] = '*') then
    begin
      StarPI := PI;
      MatchTI := TI;
      Inc(PI);
    end
    else if StarPI <> 0 then
    begin
      PI := StarPI + 1;
      Inc(MatchTI);
      TI := MatchTI;
    end
    else
    begin
      Result := False;
      Exit;
    end;
  end;

  while (PI <= PLen) and (Pattern[PI] = '*') do
    Inc(PI);

  Result := PI > PLen;
end;

{------------------------------------------------------------------------------
  Configuration & INI helpers
------------------------------------------------------------------------------}

function DefaultAssetCacheConfig: TAssetCacheConfig;
begin
  Result.Enabled := True;
  Result.MaxBytes := cDefaultAssetCacheMaxBytes;
  Result.MaxEntryBytes := cDefaultAssetCacheMaxEntryBytes;
  Result.MaxPinnedPercent := cDefaultAssetCacheMaxPinnedPct;
  Result.InitialBuckets := cDefaultAssetCacheBuckets;
  Result.CachePakReads := True;
  Result.CacheLooseFiles := True;
  Result.LockMode := aclmReadWrite;
  Result.AutoPinPatterns := cDefaultAutoPinPatterns;
end;

function LoadAssetCacheConfigFromIni(const IniPath: AnsiString;
  const Section: AnsiString): TAssetCacheConfig;
var
  Ini: TIniFile;
  DefaultMaxMB, DefaultEntryMB: Integer;
  MaxMB, EntryMB: Integer;
  LockModeStr: AnsiString;
begin
  Result := DefaultAssetCacheConfig;
  if (IniPath = '') or (not FileExists(IniPath)) then
    Exit;

  DefaultMaxMB := Integer(Result.MaxBytes div (1024 * 1024));
  DefaultEntryMB := Integer(Result.MaxEntryBytes div (1024 * 1024));

  Ini := TIniFile.Create(IniPath);
  try
    Result.Enabled := Ini.ReadBool(Section, 'Enabled', Result.Enabled);
    MaxMB := Ini.ReadInteger(Section, 'MaxCacheMB', DefaultMaxMB);
    if MaxMB < 1 then
      MaxMB := 1;
    Result.MaxBytes := ClampInt64(Int64(MaxMB) * 1024 * 1024,
      cAssetCacheMinBudgetBytes, cAssetCacheHardMaxBytes);

    EntryMB := Ini.ReadInteger(Section, 'MaxEntryMB', DefaultEntryMB);
    if EntryMB <= 0 then
      Result.MaxEntryBytes := 0
    else
      Result.MaxEntryBytes := ClampInt64(Int64(EntryMB) * 1024 * 1024,
        1024, Result.MaxBytes);

    Result.MaxPinnedPercent := ClampInt(
      Ini.ReadInteger(Section, 'MaxPinnedPercent', Result.MaxPinnedPercent), 0, 100);
    Result.InitialBuckets := NextPowerOfTwo(
      Ini.ReadInteger(Section, 'InitialBuckets', Result.InitialBuckets));
    Result.CachePakReads := Ini.ReadBool(Section, 'CachePakReads', Result.CachePakReads);
    Result.CacheLooseFiles := Ini.ReadBool(Section, 'CacheLooseFiles', Result.CacheLooseFiles);

    LockModeStr := LowerCase(Trim(Ini.ReadString(Section, 'LockMode', 'RWLock')));
    if (LockModeStr = 'criticalsection') or (LockModeStr = 'cs') or (LockModeStr = 'mutex') then
      Result.LockMode := aclmCriticalSection
    else
      Result.LockMode := aclmReadWrite;

    Result.AutoPinPatterns := Ini.ReadString(Section, 'AutoPinPatterns', Result.AutoPinPatterns);
  finally
    Ini.Free;
  end;
end;

procedure SaveAssetCacheConfigToIni(const IniPath: AnsiString;
  const Config: TAssetCacheConfig; const Section: AnsiString);
var
  Ini: TIniFile;
  MaxMB, EntryMB: Integer;
begin
  if IniPath = '' then
    Exit;

  MaxMB := Integer(Config.MaxBytes div (1024 * 1024));
  if MaxMB < 1 then
    MaxMB := 1;
  if Config.MaxEntryBytes <= 0 then
    EntryMB := 0
  else
  begin
    EntryMB := Integer(Config.MaxEntryBytes div (1024 * 1024));
    if EntryMB < 1 then
      EntryMB := 1;
  end;

  Ini := TIniFile.Create(IniPath);
  try
    Ini.WriteBool(Section, 'Enabled', Config.Enabled);
    Ini.WriteInteger(Section, 'MaxCacheMB', MaxMB);
    Ini.WriteInteger(Section, 'MaxEntryMB', EntryMB);
    Ini.WriteInteger(Section, 'MaxPinnedPercent', ClampInt(Config.MaxPinnedPercent, 0, 100));
    Ini.WriteInteger(Section, 'InitialBuckets', NextPowerOfTwo(Config.InitialBuckets));
    Ini.WriteBool(Section, 'CachePakReads', Config.CachePakReads);
    Ini.WriteBool(Section, 'CacheLooseFiles', Config.CacheLooseFiles);
    if Config.LockMode = aclmCriticalSection then
      Ini.WriteString(Section, 'LockMode', 'CriticalSection')
    else
      Ini.WriteString(Section, 'LockMode', 'RWLock');
    Ini.WriteString(Section, 'AutoPinPatterns', Config.AutoPinPatterns);
  finally
    Ini.Free;
  end;
end;

{------------------------------------------------------------------------------
  TAssetCacheReadStream (Zero-Copy Read-Only TCustomMemoryStream View)
------------------------------------------------------------------------------}

constructor TAssetCacheReadStream.Create(ABuffer: PAssetBuffer);
begin
  inherited Create;
  FBuffer := ABuffer;
  if FBuffer <> nil then
  begin
    AssetBufferAddRef(FBuffer);
    {$IFDEF CPUX86_64}
    SetPointer(FBuffer^.Data, PtrInt(FBuffer^.Size));
    {$ELSE}
    SetPointer(FBuffer^.Data, Longint(FBuffer^.Size));
    {$ENDIF}
  end
  else
    SetPointer(nil, 0);
end;

destructor TAssetCacheReadStream.Destroy;
begin
  SetPointer(nil, 0);
  if FBuffer <> nil then
  begin
    AssetBufferRelease(FBuffer);
    FBuffer := nil;
  end;
  inherited Destroy;
end;

function TAssetCacheReadStream.GetAssetSize: Int64;
begin
  if FBuffer <> nil then
    Result := FBuffer^.Size
  else
    Result := 0;
end;

function TAssetCacheReadStream.Write(const Buffer; Count: Longint): Longint;
begin
  { Strictly read-only zero-copy view; refuse mutation without corrupting shared cache }
  if (@Buffer <> nil) and (Count > 0) then
    Result := 0
  else
    Result := 0;
end;

procedure TAssetCacheReadStream.SetSize(NewSize: Longint);
begin
  { No-op: read-only view }
  if NewSize < 0 then
    Exit;
end;

procedure TAssetCacheReadStream.SetSize(const NewSize: Int64);
begin
  { No-op: read-only view }
  if NewSize < 0 then
    Exit;
end;

{------------------------------------------------------------------------------
  TAssetMemoryCache
------------------------------------------------------------------------------}

constructor TAssetMemoryCache.Create;
begin
  Create(DefaultAssetCacheConfig);
end;

constructor TAssetMemoryCache.Create(const Config: TAssetCacheConfig);
var
  P: TAssetPriority;
  BucketCount: Integer;
begin
  inherited Create;
  FRWLock := TMultiReadExclusiveWriteSynchronizer.Create;
  FLRULock := TCriticalSection.Create;
  FLockMode := Config.LockMode;
  FEnabled := Config.Enabled;
  FCachePakReads := Config.CachePakReads;
  FCacheLooseFiles := Config.CacheLooseFiles;

  FMaxBytes := ClampInt64(Config.MaxBytes, cAssetCacheMinBudgetBytes, cAssetCacheHardMaxBytes);
  if Config.MaxEntryBytes <= 0 then
    FMaxEntryBytes := 0
  else
    FMaxEntryBytes := ClampInt64(Config.MaxEntryBytes, 1, FMaxBytes);
  FMaxPinnedPercent := ClampInt(Config.MaxPinnedPercent, 0, 100);

  FUsedBytes := 0;
  FPinnedBytes := 0;
  FPeakUsedBytes := 0;
  FEntryCount := 0;
  FPinnedCount := 0;

  for P := Low(TAssetPriority) to High(TAssetPriority) do
  begin
    FLruHead[P] := nil;
    FLruTail[P] := nil;
  end;
  FPinnedHead := nil;
  FPinnedTail := nil;

  BucketCount := NextPowerOfTwo(Config.InitialBuckets);
  SetLength(FBuckets, BucketCount);
  FBucketMask := LongWord(BucketCount - 1);

  FHits := 0;
  FMisses := 0;
  FInsertions := 0;
  FUpdates := 0;
  FEvictions := 0;
  FInvalidations := 0;
  FPinRejections := 0;
  FOversizedSkips := 0;
  FBytesSaved := 0;
  FBytesLoaded := 0;
  FBytesEvicted := 0;

  ParseAutoPinPatternsLocked(Config.AutoPinPatterns);
end;

destructor TAssetMemoryCache.Destroy;
begin
  Clear(False);
  FBuckets := nil;
  FAutoPinPatterns := nil;
  FLRULock.Free;
  FRWLock.Free;
  inherited Destroy;
end;

procedure TAssetMemoryCache.AcquireReadLock;
begin
  if FLockMode = aclmReadWrite then
    FRWLock.BeginRead
  else
    FLRULock.Enter;
end;

procedure TAssetMemoryCache.ReleaseReadLock;
begin
  if FLockMode = aclmReadWrite then
    FRWLock.EndRead
  else
    FLRULock.Leave;
end;

procedure TAssetMemoryCache.AcquireWriteLock;
begin
  if FLockMode = aclmReadWrite then
    FRWLock.BeginWrite
  else
    FLRULock.Enter;
end;

procedure TAssetMemoryCache.ReleaseWriteLock;
begin
  if FLockMode = aclmReadWrite then
    FRWLock.EndWrite
  else
    FLRULock.Leave;
end;

function TAssetMemoryCache.ComputeMaxPinnedBytes: Int64;
begin
  if FMaxPinnedPercent >= 100 then
    Result := FMaxBytes
  else if FMaxPinnedPercent <= 0 then
    Result := 0
  else
    Result := (FMaxBytes div 100) * Int64(FMaxPinnedPercent) +
              ((FMaxBytes mod 100) * Int64(FMaxPinnedPercent)) div 100;
end;

function TAssetMemoryCache.FindEntryLocked(const NormKey: AnsiString;
  KeyHash: LongWord): PAssetCacheEntry;
var
  Cur: PAssetCacheEntry;
begin
  Cur := FBuckets[KeyHash and FBucketMask];
  while Cur <> nil do
  begin
    if (Cur^.KeyHash = KeyHash) and (Cur^.Key = NormKey) then
    begin
      Result := Cur;
      Exit;
    end;
    Cur := Cur^.HashNext;
  end;
  Result := nil;
end;

procedure TAssetMemoryCache.InsertIntoHashLocked(Entry: PAssetCacheEntry);
var
  Slot: LongWord;
begin
  Slot := Entry^.KeyHash and FBucketMask;
  Entry^.HashNext := FBuckets[Slot];
  FBuckets[Slot] := Entry;
end;

procedure TAssetMemoryCache.RemoveFromHashLocked(Entry: PAssetCacheEntry);
var
  Slot: LongWord;
  Cur, Prev: PAssetCacheEntry;
begin
  Slot := Entry^.KeyHash and FBucketMask;
  Prev := nil;
  Cur := FBuckets[Slot];
  while Cur <> nil do
  begin
    if Cur = Entry then
    begin
      if Prev = nil then
        FBuckets[Slot] := Cur^.HashNext
      else
        Prev^.HashNext := Cur^.HashNext;
      Entry^.HashNext := nil;
      Exit;
    end;
    Prev := Cur;
    Cur := Cur^.HashNext;
  end;
end;

procedure TAssetMemoryCache.RehashToLocked(NewBucketCount: Integer);
var
  OldBuckets: TAssetCacheBucketArray;
  I: Integer;
  Cur, NextNode: PAssetCacheEntry;
  Slot: LongWord;
begin
  NewBucketCount := NextPowerOfTwo(NewBucketCount);
  if NewBucketCount = Length(FBuckets) then
    Exit;

  OldBuckets := FBuckets;
  FBuckets := nil;
  SetLength(FBuckets, NewBucketCount);
  FBucketMask := LongWord(NewBucketCount - 1);

  for I := 0 to Length(OldBuckets) - 1 do
  begin
    Cur := OldBuckets[I];
    while Cur <> nil do
    begin
      NextNode := Cur^.HashNext;
      Slot := Cur^.KeyHash and FBucketMask;
      Cur^.HashNext := FBuckets[Slot];
      FBuckets[Slot] := Cur;
      Cur := NextNode;
    end;
  end;
end;

procedure TAssetMemoryCache.RehashIfNeededLocked;
var
  CurLen: Integer;
begin
  CurLen := Length(FBuckets);
  if (CurLen < cMaxAssetCacheBuckets) and (FEntryCount > (CurLen * 3) div 4) then
    RehashToLocked(CurLen * 2);
end;

procedure TAssetMemoryCache.LinkToLruHeadLocked(Entry: PAssetCacheEntry);
var
  P: TAssetPriority;
begin
  Entry^.LruPrev := nil;
  if Entry^.Pinned then
  begin
    Entry^.LruNext := FPinnedHead;
    if FPinnedHead <> nil then
      FPinnedHead^.LruPrev := Entry
    else
      FPinnedTail := Entry;
    FPinnedHead := Entry;
  end
  else
  begin
    P := Entry^.Priority;
    Entry^.LruNext := FLruHead[P];
    if FLruHead[P] <> nil then
      FLruHead[P]^.LruPrev := Entry
    else
      FLruTail[P] := Entry;
    FLruHead[P] := Entry;
  end;
end;

procedure TAssetMemoryCache.UnlinkFromLruLocked(Entry: PAssetCacheEntry);
var
  P: TAssetPriority;
begin
  if Entry^.LruPrev <> nil then
    Entry^.LruPrev^.LruNext := Entry^.LruNext
  else if Entry^.Pinned then
    FPinnedHead := Entry^.LruNext
  else
  begin
    P := Entry^.Priority;
    FLruHead[P] := Entry^.LruNext;
  end;

  if Entry^.LruNext <> nil then
    Entry^.LruNext^.LruPrev := Entry^.LruPrev
  else if Entry^.Pinned then
    FPinnedTail := Entry^.LruPrev
  else
  begin
    P := Entry^.Priority;
    FLruTail[P] := Entry^.LruPrev;
  end;

  Entry^.LruPrev := nil;
  Entry^.LruNext := nil;
end;

procedure TAssetMemoryCache.TouchEntryLruLocked(Entry: PAssetCacheEntry);
var
  P: TAssetPriority;
begin
  { Caller holds FLRULock (or WriteLock + FLRULock) }
  if Entry^.Pinned then
    Exit;
  P := Entry^.Priority;
  if FLruHead[P] = Entry then
    Exit;
  UnlinkFromLruLocked(Entry);
  LinkToLruHeadLocked(Entry);
end;

procedure TAssetMemoryCache.DestroyEntryLocked(Entry: PAssetCacheEntry);
begin
  if Entry = nil then
    Exit;
  if Entry^.Buffer <> nil then
  begin
    AssetBufferRelease(Entry^.Buffer);
    Entry^.Buffer := nil;
  end;
  Entry^.Key := '';
  Entry^.OriginalPath := '';
  Dispose(Entry);
end;

function TAssetMemoryCache.EvictOneVictimLocked: Boolean;
var
  P: TAssetPriority;
  Victim: PAssetCacheEntry;
  VictimSize: Int64;
begin
  Result := False;
  Victim := nil;
  { Evict from lowest non-empty unpinned priority tier, strictly LRU (tail) }
  for P := Low(TAssetPriority) to High(TAssetPriority) do
  begin
    if FLruTail[P] <> nil then
    begin
      Victim := FLruTail[P];
      Break;
    end;
  end;

  if Victim = nil then
    Exit;

  VictimSize := Victim^.Buffer^.Size;
  UnlinkFromLruLocked(Victim);
  RemoveFromHashLocked(Victim);
  Dec(FEntryCount);
  Dec(FUsedBytes, VictimSize);
  Inc(FEvictions);
  FBytesEvicted := FBytesEvicted + UInt64(VictimSize);
  DestroyEntryLocked(Victim);
  Result := True;
end;

function TAssetMemoryCache.EvictForSpaceLocked(NeededBytes: Int64): Boolean;
begin
  while (FUsedBytes + NeededBytes > FMaxBytes) do
  begin
    if not EvictOneVictimLocked then
      Break;
  end;
  Result := (FUsedBytes + NeededBytes) <= FMaxBytes;
end;

function TAssetMemoryCache.CanAcceptSizeLocked(Size: Int64; Pinned: Boolean;
  ExistingEntry: PAssetCacheEntry): Boolean;
var
  MaxPinned, NewPinnedBytes, OldPinnedSize: Int64;
begin
  Result := False;
  if Size < 0 then
    Exit;
  if Size > FMaxBytes then
    Exit;
  if (FMaxEntryBytes > 0) and (Size > FMaxEntryBytes) then
    Exit;

  if Pinned then
  begin
    MaxPinned := ComputeMaxPinnedBytes;
    if (ExistingEntry <> nil) and ExistingEntry^.Pinned then
      OldPinnedSize := ExistingEntry^.Buffer^.Size
    else
      OldPinnedSize := 0;
    NewPinnedBytes := FPinnedBytes - OldPinnedSize + Size;
    if (NewPinnedBytes > MaxPinned) or (NewPinnedBytes > FMaxBytes) then
      Exit;
  end;
  Result := True;
end;

procedure TAssetMemoryCache.ParseAutoPinPatternsLocked(const PatternsCSV: AnsiString);
var
  Parts: TStringList;
  I, Count: Integer;
  Pat: AnsiString;
begin
  FAutoPinPatternRaw := PatternsCSV;
  FAutoPinPatterns := nil;
  if Trim(PatternsCSV) = '' then
    Exit;

  Parts := TStringList.Create;
  try
    Parts.CommaText := PatternsCSV;
    SetLength(FAutoPinPatterns, Parts.Count);
    Count := 0;
    for I := 0 to Parts.Count - 1 do
    begin
      Pat := NormalizeAssetCacheKey(Parts[I]);
      if Pat <> '' then
      begin
        FAutoPinPatterns[Count] := Pat;
        Inc(Count);
      end;
    end;
    SetLength(FAutoPinPatterns, Count);
  finally
    Parts.Free;
  end;
end;

function TAssetMemoryCache.ShouldAutoPinLocked(const NormKey: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  if NormKey = '' then
    Exit;
  for I := 0 to Length(FAutoPinPatterns) - 1 do
  begin
    if MatchAssetWildcard(NormKey, FAutoPinPatterns[I]) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function TAssetMemoryCache.GetEnabled: Boolean;
begin
  AcquireReadLock;
  try
    Result := FEnabled;
  finally
    ReleaseReadLock;
  end;
end;

procedure TAssetMemoryCache.SetEnabled(Value: Boolean);
begin
  AcquireWriteLock;
  try
    FEnabled := Value;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.GetMaxBytes: Int64;
begin
  AcquireReadLock;
  try
    Result := FMaxBytes;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.GetUsedBytes: Int64;
begin
  AcquireReadLock;
  try
    Result := FUsedBytes;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.GetPinnedBytes: Int64;
begin
  AcquireReadLock;
  try
    Result := FPinnedBytes;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.GetEntryCount: Integer;
begin
  AcquireReadLock;
  try
    Result := FEntryCount;
  finally
    ReleaseReadLock;
  end;
end;

procedure TAssetMemoryCache.ApplyConfig(const Config: TAssetCacheConfig);
begin
  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      FEnabled := Config.Enabled;
      FCachePakReads := Config.CachePakReads;
      FCacheLooseFiles := Config.CacheLooseFiles;
      FMaxBytes := ClampInt64(Config.MaxBytes, cAssetCacheMinBudgetBytes, cAssetCacheHardMaxBytes);
      if Config.MaxEntryBytes <= 0 then
        FMaxEntryBytes := 0
      else
        FMaxEntryBytes := ClampInt64(Config.MaxEntryBytes, 1, FMaxBytes);
      FMaxPinnedPercent := ClampInt(Config.MaxPinnedPercent, 0, 100);
      ParseAutoPinPatternsLocked(Config.AutoPinPatterns);
      EvictForSpaceLocked(0);
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.GetConfig: TAssetCacheConfig;
begin
  AcquireReadLock;
  try
    Result.Enabled := FEnabled;
    Result.MaxBytes := FMaxBytes;
    Result.MaxEntryBytes := FMaxEntryBytes;
    Result.MaxPinnedPercent := FMaxPinnedPercent;
    Result.InitialBuckets := Length(FBuckets);
    Result.CachePakReads := FCachePakReads;
    Result.CacheLooseFiles := FCacheLooseFiles;
    Result.LockMode := FLockMode;
    Result.AutoPinPatterns := FAutoPinPatternRaw;
  finally
    ReleaseReadLock;
  end;
end;

procedure TAssetMemoryCache.SetMaxBytes(NewMaxBytes: Int64);
begin
  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      FMaxBytes := ClampInt64(NewMaxBytes, cAssetCacheMinBudgetBytes, cAssetCacheHardMaxBytes);
      if (FMaxEntryBytes > 0) and (FMaxEntryBytes > FMaxBytes) then
        FMaxEntryBytes := FMaxBytes;
      EvictForSpaceLocked(0);
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.SetMaxEntryBytes(NewMaxEntryBytes: Int64);
begin
  AcquireWriteLock;
  try
    if NewMaxEntryBytes <= 0 then
      FMaxEntryBytes := 0
    else
      FMaxEntryBytes := ClampInt64(NewMaxEntryBytes, 1, FMaxBytes);
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.SetMaxPinnedPercent(Percent: Integer);
begin
  AcquireWriteLock;
  try
    FMaxPinnedPercent := ClampInt(Percent, 0, 100);
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.SetAutoPinPatterns(const PatternsCSV: AnsiString);
begin
  AcquireWriteLock;
  try
    ParseAutoPinPatternsLocked(PatternsCSV);
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.AddAutoPinPattern(const Pattern: AnsiString);
var
  NormPat: AnsiString;
  NewLen: Integer;
begin
  NormPat := NormalizeAssetCacheKey(Pattern);
  if NormPat = '' then
    Exit;
  AcquireWriteLock;
  try
    NewLen := Length(FAutoPinPatterns) + 1;
    SetLength(FAutoPinPatterns, NewLen);
    FAutoPinPatterns[NewLen - 1] := NormPat;
    if FAutoPinPatternRaw = '' then
      FAutoPinPatternRaw := NormPat
    else
      FAutoPinPatternRaw := FAutoPinPatternRaw + ',' + NormPat;
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.ClearAutoPinPatterns;
begin
  AcquireWriteLock;
  try
    FAutoPinPatterns := nil;
    FAutoPinPatternRaw := '';
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.ShouldAutoPin(const Path: AnsiString): Boolean;
var
  NormKey: AnsiString;
begin
  NormKey := NormalizeAssetCacheKey(Path);
  AcquireReadLock;
  try
    Result := ShouldAutoPinLocked(NormKey);
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.Put(const Key: AnsiString; const Data; Size: Int64;
  Priority: TAssetPriority; Pinned: Boolean; SourceTimestamp: Int64): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  NewBuffer: PAssetBuffer;
  Existing, Entry: PAssetCacheEntry;
  EffectivePin: Boolean;
  DeltaBytes, OldSize: Int64;
  NowTick: UInt64;
begin
  Result := False;
  if Size < 0 then
    Exit;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;

  KeyHash := HashAssetCacheKey(NormKey);
  NowTick := GetMonotonicTick64;

  { Allocate & copy payload outside lock to minimize critical section hold time }
  NewBuffer := AssetBufferCreate(Data, Size);
  if NewBuffer = nil then
    Exit;

  try
    AcquireWriteLock;
    try
      if FLockMode = aclmReadWrite then
        FLRULock.Enter;
      try
        if not FEnabled then
          Exit;

        Existing := FindEntryLocked(NormKey, KeyHash);
        EffectivePin := Pinned or ShouldAutoPinLocked(NormKey);

        if (Size > FMaxBytes) or ((FMaxEntryBytes > 0) and (Size > FMaxEntryBytes)) then
        begin
          Inc(FOversizedSkips);
          Exit;
        end;

        if EffectivePin and (not CanAcceptSizeLocked(Size, True, Existing)) then
        begin
          Inc(FPinRejections);
          { If caller explicitly requested Pin, reject cleanly; if only auto-pin, fall back to unpinned }
          if Pinned then
            Exit;
          EffectivePin := False;
        end;

        if Existing <> nil then
        begin
          OldSize := Existing^.Buffer^.Size;
          DeltaBytes := Size - OldSize;
          if DeltaBytes > 0 then
          begin
            { Temporarily protect Existing from self-eviction if unpinned by unlinking first }
            UnlinkFromLruLocked(Existing);
            if not EvictForSpaceLocked(DeltaBytes) then
            begin
              LinkToLruHeadLocked(Existing);
              Exit;
            end;
          end
          else
            UnlinkFromLruLocked(Existing);

          if Existing^.Pinned then
          begin
            Dec(FPinnedBytes, OldSize);
            Dec(FPinnedCount);
          end;
          Dec(FUsedBytes, OldSize);

          AssetBufferRelease(Existing^.Buffer);
          Existing^.Buffer := NewBuffer;
          NewBuffer := nil; { Ownership transferred }
          Existing^.OriginalPath := Key;
          Existing^.Priority := Priority;
          Existing^.Pinned := EffectivePin;
          Existing^.LastAccessTick := NowTick;
          Existing^.SourceTimestamp := SourceTimestamp;

          Inc(FUsedBytes, Size);
          if EffectivePin then
          begin
            Inc(FPinnedBytes, Size);
            Inc(FPinnedCount);
          end;
          if FUsedBytes > FPeakUsedBytes then
            FPeakUsedBytes := FUsedBytes;

          LinkToLruHeadLocked(Existing);
          Inc(FUpdates);
          FBytesLoaded := FBytesLoaded + UInt64(Size);
          Result := True;
        end
        else
        begin
          if not EvictForSpaceLocked(Size) then
            Exit;

          New(Entry);
          Entry^.Key := NormKey;
          Entry^.OriginalPath := Key;
          Entry^.KeyHash := KeyHash;
          Entry^.Buffer := NewBuffer;
          NewBuffer := nil; { Ownership transferred }
          Entry^.Priority := Priority;
          Entry^.Pinned := EffectivePin;
          Entry^.HitCount := 0;
          Entry^.LastAccessTick := NowTick;
          Entry^.SourceTimestamp := SourceTimestamp;
          Entry^.HashNext := nil;
          Entry^.LruPrev := nil;
          Entry^.LruNext := nil;

          InsertIntoHashLocked(Entry);
          LinkToLruHeadLocked(Entry);
          Inc(FEntryCount);
          Inc(FUsedBytes, Size);
          if EffectivePin then
          begin
            Inc(FPinnedBytes, Size);
            Inc(FPinnedCount);
          end;
          if FUsedBytes > FPeakUsedBytes then
            FPeakUsedBytes := FUsedBytes;

          RehashIfNeededLocked;
          Inc(FInsertions);
          FBytesLoaded := FBytesLoaded + UInt64(Size);
          Result := True;
        end;
      finally
        if FLockMode = aclmReadWrite then
          FLRULock.Leave;
      end;
    finally
      ReleaseWriteLock;
    end;
  finally
    if NewBuffer <> nil then
      AssetBufferRelease(NewBuffer);
  end;
end;

function TAssetMemoryCache.PutStream(const Key: AnsiString; Source: TStream;
  Priority: TAssetPriority; Pinned: Boolean; SourceTimestamp: Int64): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  StreamSize: Int64;
  NewBuffer: PAssetBuffer;
  Existing, Entry: PAssetCacheEntry;
  EffectivePin: Boolean;
  DeltaBytes, OldSize: Int64;
  NowTick: UInt64;
begin
  Result := False;
  if Source = nil then
    Exit;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;

  StreamSize := Source.Size;
  if StreamSize < 0 then
    Exit;

  { Fast pre-check under read lock to avoid reading oversized streams into RAM }
  AcquireReadLock;
  try
    if (not FEnabled) or (StreamSize > FMaxBytes) or
       ((FMaxEntryBytes > 0) and (StreamSize > FMaxEntryBytes)) then
    begin
      if FEnabled and (StreamSize > 0) then
      begin
        if FLockMode = aclmReadWrite then
          FLRULock.Enter;
        try
          Inc(FOversizedSkips);
        finally
          if FLockMode = aclmReadWrite then
            FLRULock.Leave;
        end;
      end;
      Exit;
    end;
  finally
    ReleaseReadLock;
  end;

  Source.Position := 0;
  NewBuffer := AssetBufferCreateFromStream(Source, StreamSize);
  if NewBuffer = nil then
    Exit;

  KeyHash := HashAssetCacheKey(NormKey);
  NowTick := GetMonotonicTick64;

  try
    AcquireWriteLock;
    try
      if FLockMode = aclmReadWrite then
        FLRULock.Enter;
      try
        if not FEnabled then
          Exit;

        Existing := FindEntryLocked(NormKey, KeyHash);
        EffectivePin := Pinned or ShouldAutoPinLocked(NormKey);

        if (StreamSize > FMaxBytes) or ((FMaxEntryBytes > 0) and (StreamSize > FMaxEntryBytes)) then
        begin
          Inc(FOversizedSkips);
          Exit;
        end;

        if EffectivePin and (not CanAcceptSizeLocked(StreamSize, True, Existing)) then
        begin
          Inc(FPinRejections);
          if Pinned then
            Exit;
          EffectivePin := False;
        end;

        if Existing <> nil then
        begin
          OldSize := Existing^.Buffer^.Size;
          DeltaBytes := StreamSize - OldSize;
          UnlinkFromLruLocked(Existing);
          if (DeltaBytes > 0) and (not EvictForSpaceLocked(DeltaBytes)) then
          begin
            LinkToLruHeadLocked(Existing);
            Exit;
          end;

          if Existing^.Pinned then
          begin
            Dec(FPinnedBytes, OldSize);
            Dec(FPinnedCount);
          end;
          Dec(FUsedBytes, OldSize);

          AssetBufferRelease(Existing^.Buffer);
          Existing^.Buffer := NewBuffer;
          NewBuffer := nil;
          Existing^.OriginalPath := Key;
          Existing^.Priority := Priority;
          Existing^.Pinned := EffectivePin;
          Existing^.LastAccessTick := NowTick;
          Existing^.SourceTimestamp := SourceTimestamp;

          Inc(FUsedBytes, StreamSize);
          if EffectivePin then
          begin
            Inc(FPinnedBytes, StreamSize);
            Inc(FPinnedCount);
          end;
          if FUsedBytes > FPeakUsedBytes then
            FPeakUsedBytes := FUsedBytes;

          LinkToLruHeadLocked(Existing);
          Inc(FUpdates);
          FBytesLoaded := FBytesLoaded + UInt64(StreamSize);
          Result := True;
        end
        else
        begin
          if not EvictForSpaceLocked(StreamSize) then
            Exit;

          New(Entry);
          Entry^.Key := NormKey;
          Entry^.OriginalPath := Key;
          Entry^.KeyHash := KeyHash;
          Entry^.Buffer := NewBuffer;
          NewBuffer := nil;
          Entry^.Priority := Priority;
          Entry^.Pinned := EffectivePin;
          Entry^.HitCount := 0;
          Entry^.LastAccessTick := NowTick;
          Entry^.SourceTimestamp := SourceTimestamp;
          Entry^.HashNext := nil;
          Entry^.LruPrev := nil;
          Entry^.LruNext := nil;

          InsertIntoHashLocked(Entry);
          LinkToLruHeadLocked(Entry);
          Inc(FEntryCount);
          Inc(FUsedBytes, StreamSize);
          if EffectivePin then
          begin
            Inc(FPinnedBytes, StreamSize);
            Inc(FPinnedCount);
          end;
          if FUsedBytes > FPeakUsedBytes then
            FPeakUsedBytes := FUsedBytes;

          RehashIfNeededLocked;
          Inc(FInsertions);
          FBytesLoaded := FBytesLoaded + UInt64(StreamSize);
          Result := True;
        end;
      finally
        if FLockMode = aclmReadWrite then
          FLRULock.Leave;
      end;
    finally
      ReleaseWriteLock;
    end;
  finally
    if NewBuffer <> nil then
      AssetBufferRelease(NewBuffer);
  end;
end;

function TAssetMemoryCache.OpenReadView(const Key: AnsiString): TCustomMemoryStream;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
  Buf: PAssetBuffer;
  NowTick: UInt64;
begin
  Result := nil;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;

  KeyHash := HashAssetCacheKey(NormKey);
  Buf := nil;

  AcquireReadLock;
  try
    if not FEnabled then
      Exit;

    Entry := FindEntryLocked(NormKey, KeyHash);
    if Entry <> nil then
    begin
      Buf := Entry^.Buffer;
      AssetBufferAddRef(Buf);
      NowTick := GetMonotonicTick64;

      if FLockMode = aclmReadWrite then
        FLRULock.Enter;
      try
        TouchEntryLruLocked(Entry);
        Inc(Entry^.HitCount);
        Entry^.LastAccessTick := NowTick;
        Inc(FHits);
        FBytesSaved := FBytesSaved + UInt64(Buf^.Size);
      finally
        if FLockMode = aclmReadWrite then
          FLRULock.Leave;
      end;
    end
    else
    begin
      if FLockMode = aclmReadWrite then
        FLRULock.Enter;
      try
        Inc(FMisses);
      finally
        if FLockMode = aclmReadWrite then
          FLRULock.Leave;
      end;
    end;
  finally
    ReleaseReadLock;
  end;

  if Buf <> nil then
  begin
    try
      Result := TAssetCacheReadStream.Create(Buf);
    finally
      { TAssetCacheReadStream.Create called AddRef; release our local transfer ref }
      AssetBufferRelease(Buf);
    end;
  end;
end;

function TAssetMemoryCache.TryCopyTo(const Key: AnsiString; Dest: TStream): Boolean;
var
  View: TCustomMemoryStream;
begin
  Result := False;
  if Dest = nil then
    Exit;
  View := OpenReadView(Key);
  if View = nil then
    Exit;
  try
    if View.Size > 0 then
      Dest.WriteBuffer(View.Memory^, {$IFDEF CPUX86_64}PtrInt(View.Size){$ELSE}LongInt(View.Size){$ENDIF});
    Result := True;
  finally
    View.Free;
  end;
end;

function TAssetMemoryCache.GetOrLoad(const Key: AnsiString;
  Loader: TAssetStreamLoaderFunc; UserData: Pointer;
  Priority: TAssetPriority; ForcePin: Boolean): TCustomMemoryStream;
var
  Loaded: TStream;
  MemCopy: TMemoryStream;
  SavedPos: Int64;
begin
  Result := OpenReadView(Key);
  if Result <> nil then
    Exit;

  if not Assigned(Loader) then
    Exit;

  Loaded := Loader(Key, UserData);
  if Loaded = nil then
    Exit;

  try
    if PutStream(Key, Loaded, Priority, ForcePin, 0) then
    begin
      Loaded.Free;
      Result := OpenReadView(Key);
      if Result <> nil then
        Exit;
      { Edge case: concurrently evicted immediately after PutStream; reload once }
      Loaded := Loader(Key, UserData);
      if Loaded = nil then
        Exit;
    end;

    { Fallback when cache disabled or asset exceeds budget: wrap into TMemoryStream }
    if Loaded is TCustomMemoryStream then
    begin
      Result := TCustomMemoryStream(Loaded);
      Result.Position := 0;
    end
    else
    begin
      MemCopy := TMemoryStream.Create;
      try
        SavedPos := Loaded.Position;
        Loaded.Position := 0;
        if Loaded.Size > 0 then
          MemCopy.CopyFrom(Loaded, Loaded.Size);
        Loaded.Position := SavedPos;
        MemCopy.Position := 0;
        Loaded.Free;
        Result := MemCopy;
      except
        MemCopy.Free;
        Loaded.Free;
        raise;
      end;
    end;
  except
    Loaded.Free;
    raise;
  end;
end;

function TAssetMemoryCache.OpenFileCached(const FileName: AnsiString;
  Priority: TAssetPriority; ForcePin: Boolean): TCustomMemoryStream;
var
  FS: TFileStream;
  MemCopy: TMemoryStream;
  FileAgeVal: Integer;
begin
  Result := OpenReadView(FileName);
  if Result <> nil then
    Exit;

  if (FileName = '') or (not FileExists(FileName)) then
    Exit;

  FileAgeVal := FileAge(FileName);
  FS := TFileStream.Create(FileName, fmOpenRead or fmShareDenyNone);
  try
    if PutStream(FileName, FS, Priority, ForcePin, Int64(FileAgeVal)) then
    begin
      Result := OpenReadView(FileName);
      if Result <> nil then
        Exit;
    end;

    { Fallback if not cached (disabled or oversized) }
    MemCopy := TMemoryStream.Create;
    try
      FS.Position := 0;
      if FS.Size > 0 then
        MemCopy.CopyFrom(FS, FS.Size);
      MemCopy.Position := 0;
      Result := MemCopy;
    except
      MemCopy.Free;
      raise;
    end;
  finally
    FS.Free;
  end;
end;

function TAssetMemoryCache.Contains(const Key: AnsiString): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireReadLock;
  try
    Result := FindEntryLocked(NormKey, KeyHash) <> nil;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.TryGetEntryInfo(const Key: AnsiString;
  out Info: TAssetCacheEntryInfo): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
begin
  Result := False;
  Info.Key := '';
  Info.OriginalPath := '';
  Info.SizeBytes := 0;
  Info.Priority := apNormal;
  Info.Pinned := False;
  Info.HitCount := 0;
  Info.LastAccessTick := 0;
  Info.SourceTimestamp := 0;
  Info.ActiveReaders := 0;

  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireReadLock;
  try
    Entry := FindEntryLocked(NormKey, KeyHash);
    if Entry <> nil then
    begin
      if FLockMode = aclmReadWrite then
        FLRULock.Enter;
      try
        Info.Key := Entry^.Key;
        Info.OriginalPath := Entry^.OriginalPath;
        Info.SizeBytes := Entry^.Buffer^.Size;
        Info.Priority := Entry^.Priority;
        Info.Pinned := Entry^.Pinned;
        Info.HitCount := Entry^.HitCount;
        Info.LastAccessTick := Entry^.LastAccessTick;
        Info.SourceTimestamp := Entry^.SourceTimestamp;
        if Entry^.Buffer^.RefCount > 1 then
          Info.ActiveReaders := Entry^.Buffer^.RefCount - 1
        else
          Info.ActiveReaders := 0;
        Result := True;
      finally
        if FLockMode = aclmReadWrite then
          FLRULock.Leave;
      end;
    end;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.Pin(const Key: AnsiString): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
  MaxPinned, EntrySize: Int64;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      Entry := FindEntryLocked(NormKey, KeyHash);
      if Entry = nil then
        Exit;
      if Entry^.Pinned then
      begin
        Result := True;
        Exit;
      end;
      EntrySize := Entry^.Buffer^.Size;
      MaxPinned := ComputeMaxPinnedBytes;
      if (FPinnedBytes + EntrySize > MaxPinned) or (FPinnedBytes + EntrySize > FMaxBytes) then
      begin
        Inc(FPinRejections);
        Exit;
      end;

      UnlinkFromLruLocked(Entry);
      Entry^.Pinned := True;
      Inc(FPinnedBytes, EntrySize);
      Inc(FPinnedCount);
      LinkToLruHeadLocked(Entry);
      Result := True;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.Unpin(const Key: AnsiString): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
  EntrySize: Int64;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      Entry := FindEntryLocked(NormKey, KeyHash);
      if Entry = nil then
        Exit;
      if not Entry^.Pinned then
      begin
        Result := True;
        Exit;
      end;
      EntrySize := Entry^.Buffer^.Size;
      UnlinkFromLruLocked(Entry);
      Entry^.Pinned := False;
      Dec(FPinnedBytes, EntrySize);
      Dec(FPinnedCount);
      LinkToLruHeadLocked(Entry);
      EvictForSpaceLocked(0);
      Result := True;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.IsPinned(const Key: AnsiString): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireReadLock;
  try
    Entry := FindEntryLocked(NormKey, KeyHash);
    if Entry <> nil then
      Result := Entry^.Pinned;
  finally
    ReleaseReadLock;
  end;
end;

function TAssetMemoryCache.SetPriority(const Key: AnsiString;
  Priority: TAssetPriority): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      Entry := FindEntryLocked(NormKey, KeyHash);
      if Entry = nil then
        Exit;
      if Entry^.Priority <> Priority then
      begin
        if not Entry^.Pinned then
        begin
          UnlinkFromLruLocked(Entry);
          Entry^.Priority := Priority;
          LinkToLruHeadLocked(Entry);
        end
        else
          Entry^.Priority := Priority;
      end;
      Result := True;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.Invalidate(const Key: AnsiString): Boolean;
var
  NormKey: AnsiString;
  KeyHash: LongWord;
  Entry: PAssetCacheEntry;
  EntrySize: Int64;
begin
  Result := False;
  NormKey := NormalizeAssetCacheKey(Key);
  if NormKey = '' then
    Exit;
  KeyHash := HashAssetCacheKey(NormKey);

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      Entry := FindEntryLocked(NormKey, KeyHash);
      if Entry = nil then
        Exit;

      EntrySize := Entry^.Buffer^.Size;
      UnlinkFromLruLocked(Entry);
      RemoveFromHashLocked(Entry);
      Dec(FEntryCount);
      Dec(FUsedBytes, EntrySize);
      if Entry^.Pinned then
      begin
        Dec(FPinnedBytes, EntrySize);
        Dec(FPinnedCount);
      end;
      Inc(FInvalidations);
      DestroyEntryLocked(Entry);
      Result := True;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.InvalidatePrefix(const PathPrefix: AnsiString): Integer;
var
  NormPrefix: AnsiString;
  PrefixLen, I: Integer;
  Cur, NextNode: PAssetCacheEntry;
  EntrySize: Int64;
begin
  Result := 0;
  NormPrefix := NormalizeAssetCacheKey(PathPrefix);
  PrefixLen := Length(NormPrefix);
  if PrefixLen = 0 then
    Exit;

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      for I := 0 to Length(FBuckets) - 1 do
      begin
        Cur := FBuckets[I];
        while Cur <> nil do
        begin
          NextNode := Cur^.HashNext;
          if (Length(Cur^.Key) >= PrefixLen) and
             (Copy(Cur^.Key, 1, PrefixLen) = NormPrefix) then
          begin
            EntrySize := Cur^.Buffer^.Size;
            UnlinkFromLruLocked(Cur);
            RemoveFromHashLocked(Cur);
            Dec(FEntryCount);
            Dec(FUsedBytes, EntrySize);
            if Cur^.Pinned then
            begin
              Dec(FPinnedBytes, EntrySize);
              Dec(FPinnedCount);
            end;
            Inc(FInvalidations);
            Inc(Result);
            DestroyEntryLocked(Cur);
          end;
          Cur := NextNode;
        end;
      end;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

procedure TAssetMemoryCache.Clear(KeepPinned: Boolean);
var
  P: TAssetPriority;
  Cur, NextNode: PAssetCacheEntry;
  EntrySize: Int64;
begin
  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      { Always clear all unpinned priority chains }
      for P := Low(TAssetPriority) to High(TAssetPriority) do
      begin
        Cur := FLruHead[P];
        while Cur <> nil do
        begin
          NextNode := Cur^.LruNext;
          EntrySize := Cur^.Buffer^.Size;
          RemoveFromHashLocked(Cur);
          Dec(FEntryCount);
          Dec(FUsedBytes, EntrySize);
          Inc(FInvalidations);
          DestroyEntryLocked(Cur);
          Cur := NextNode;
        end;
        FLruHead[P] := nil;
        FLruTail[P] := nil;
      end;

      if not KeepPinned then
      begin
        Cur := FPinnedHead;
        while Cur <> nil do
        begin
          NextNode := Cur^.LruNext;
          EntrySize := Cur^.Buffer^.Size;
          RemoveFromHashLocked(Cur);
          Dec(FEntryCount);
          Dec(FUsedBytes, EntrySize);
          Dec(FPinnedBytes, EntrySize);
          Dec(FPinnedCount);
          Inc(FInvalidations);
          DestroyEntryLocked(Cur);
          Cur := NextNode;
        end;
        FPinnedHead := nil;
        FPinnedTail := nil;
      end;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.TrimToBytes(TargetBytes: Int64): Int64;
var
  BeforeUsed: Int64;
begin
  if TargetBytes < 0 then
    TargetBytes := 0;

  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      BeforeUsed := FUsedBytes;
      while FUsedBytes > TargetBytes do
      begin
        if not EvictOneVictimLocked then
          Break;
      end;
      Result := BeforeUsed - FUsedBytes;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

function TAssetMemoryCache.GetStats: TAssetCacheStats;
var
  I, ChainLen, MaxChain: Integer;
  Cur: PAssetCacheEntry;
  TotalReqs: UInt64;
begin
  AcquireReadLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      Result.MaxBytes := FMaxBytes;
      Result.MaxEntryBytes := FMaxEntryBytes;
      Result.MaxPinnedBytes := ComputeMaxPinnedBytes;
      Result.UsedBytes := FUsedBytes;
      Result.PinnedBytes := FPinnedBytes;
      Result.PeakUsedBytes := FPeakUsedBytes;
      Result.EntryCount := FEntryCount;
      Result.PinnedCount := FPinnedCount;
      Result.BucketCount := Length(FBuckets);

      MaxChain := 0;
      for I := 0 to Length(FBuckets) - 1 do
      begin
        ChainLen := 0;
        Cur := FBuckets[I];
        while Cur <> nil do
        begin
          Inc(ChainLen);
          Cur := Cur^.HashNext;
        end;
        if ChainLen > MaxChain then
          MaxChain := ChainLen;
      end;
      Result.MaxChainLength := MaxChain;

      Result.Hits := FHits;
      Result.Misses := FMisses;
      Result.Insertions := FInsertions;
      Result.Updates := FUpdates;
      Result.Evictions := FEvictions;
      Result.Invalidations := FInvalidations;
      Result.PinRejections := FPinRejections;
      Result.OversizedSkips := FOversizedSkips;
      Result.BytesSaved := FBytesSaved;
      Result.BytesLoaded := FBytesLoaded;
      Result.BytesEvicted := FBytesEvicted;

      TotalReqs := FHits + FMisses;
      if TotalReqs > 0 then
        Result.HitRatePercent := ((FHits * 1.0) * 100.0) / (TotalReqs * 1.0)
      else
        Result.HitRatePercent := 0.0;

      if FMaxBytes > 0 then
        Result.UtilizationPercent := ((FUsedBytes * 1.0) * 100.0) / (FMaxBytes * 1.0)
      else
        Result.UtilizationPercent := 0.0;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseReadLock;
  end;
end;

procedure TAssetMemoryCache.ResetTelemetry;
begin
  AcquireWriteLock;
  try
    if FLockMode = aclmReadWrite then
      FLRULock.Enter;
    try
      FHits := 0;
      FMisses := 0;
      FInsertions := 0;
      FUpdates := 0;
      FEvictions := 0;
      FInvalidations := 0;
      FPinRejections := 0;
      FOversizedSkips := 0;
      FBytesSaved := 0;
      FBytesLoaded := 0;
      FBytesEvicted := 0;
      FPeakUsedBytes := FUsedBytes;
    finally
      if FLockMode = aclmReadWrite then
        FLRULock.Leave;
    end;
  finally
    ReleaseWriteLock;
  end;
end;

{------------------------------------------------------------------------------
  Global Singleton Lifecycle
------------------------------------------------------------------------------}

function GlobalAssetCache: TAssetMemoryCache;
begin
  if GGlobalCache <> nil then
  begin
    Result := GGlobalCache;
    Exit;
  end;
  GGlobalCacheLock.Enter;
  try
    if GGlobalCache = nil then
      GGlobalCache := TAssetMemoryCache.Create(DefaultAssetCacheConfig);
    Result := GGlobalCache;
  finally
    GGlobalCacheLock.Leave;
  end;
end;

function InitGlobalAssetCache(const Config: TAssetCacheConfig): TAssetMemoryCache;
begin
  GGlobalCacheLock.Enter;
  try
    if GGlobalCache = nil then
      GGlobalCache := TAssetMemoryCache.Create(Config)
    else
      GGlobalCache.ApplyConfig(Config);
    Result := GGlobalCache;
  finally
    GGlobalCacheLock.Leave;
  end;
end;

function InitGlobalAssetCache(const IniPath: AnsiString): TAssetMemoryCache;
var
  Cfg: TAssetCacheConfig;
begin
  if IniPath <> '' then
    Cfg := LoadAssetCacheConfigFromIni(IniPath)
  else
    Cfg := DefaultAssetCacheConfig;
  Result := InitGlobalAssetCache(Cfg);
end;

procedure ShutdownGlobalAssetCache;
begin
  if GGlobalCacheLock = nil then
    Exit;
  GGlobalCacheLock.Enter;
  try
    if GGlobalCache <> nil then
    begin
      GGlobalCache.Free;
      GGlobalCache := nil;
    end;
  finally
    GGlobalCacheLock.Leave;
  end;
end;

{------------------------------------------------------------------------------
  Built-in Self-Test & Micro-Benchmark Suite
------------------------------------------------------------------------------}

type
  TStressWorkerThread = class(TThread)
  private
    FCache: TAssetMemoryCache;
    FThreadIdx: Integer;
    FIterations: Integer;
    FKeyCount: Integer;
    FIsWriter: Boolean;
    FOpsDone: Integer;
    FErrors: Integer;
    FLastError: AnsiString;
  protected
    procedure Execute; override;
  public
    constructor Create(ACache: TAssetMemoryCache; ThreadIdx, Iterations, KeyCount: Integer;
      IsWriter: Boolean);
    property OpsDone: Integer read FOpsDone;
    property Errors: Integer read FErrors;
    property LastError: AnsiString read FLastError;
  end;

constructor TStressWorkerThread.Create(ACache: TAssetMemoryCache;
  ThreadIdx, Iterations, KeyCount: Integer; IsWriter: Boolean);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FCache := ACache;
  FThreadIdx := ThreadIdx;
  FIterations := Iterations;
  FKeyCount := KeyCount;
  FIsWriter := IsWriter;
  FOpsDone := 0;
  FErrors := 0;
  FLastError := '';
end;

procedure TStressWorkerThread.Execute;
var
  I, KeyId, PayloadSize: Integer;
  Seed: LongWord;
  KeyName: AnsiString;
  Buf: array[0..511] of Byte;
  ReadBuf: array[0..511] of Byte;
  ExpectedTag: Byte;
  View: TCustomMemoryStream;
  BytesRead: LongInt;
begin
  Seed := LongWord(1234567 + FThreadIdx * 7919);
  try
    for I := 1 to FIterations do
    begin
      Seed := Seed * 1664525 + 1013904223;
      KeyId := Integer((Seed shr 16) mod LongWord(FKeyCount));
      KeyName := 'data\stress\asset_' + IntToStr(KeyId) + '.bin';
      ExpectedTag := Byte((KeyId * 37 + 11) and $FF);

      if FIsWriter and ((I mod 3) <> 0) then
      begin
        PayloadSize := 64 + ((KeyId * 13) mod 448);
        FillChar(Buf[0], PayloadSize, ExpectedTag);
        { Store key tag in first and last byte for integrity verification }
        Buf[0] := ExpectedTag;
        Buf[PayloadSize - 1] := ExpectedTag xor $5A;
        if (KeyId mod 16) = 0 then
          FCache.Put(KeyName, Buf[0], PayloadSize, apHigh, True)
        else
          FCache.Put(KeyName, Buf[0], PayloadSize, apNormal, False);

        if (I mod 41) = 0 then
          FCache.Invalidate('data\stress\asset_' + IntToStr((KeyId + 1) mod FKeyCount) + '.bin');
      end
      else
      begin
        View := FCache.OpenReadView(KeyName);
        if View <> nil then
        begin
          try
            if (View.Size < 64) or (View.Size > 512) then
            begin
              Inc(FErrors);
              FLastError := 'Unexpected stream size: ' + IntToStr(View.Size);
              Exit;
            end;
            BytesRead := View.Read(ReadBuf[0], LongInt(View.Size));
            if BytesRead <> LongInt(View.Size) then
            begin
              Inc(FErrors);
              FLastError := 'Short read on zero-copy view';
              Exit;
            end;
            if (ReadBuf[0] <> ExpectedTag) or (ReadBuf[BytesRead - 1] <> (ExpectedTag xor $5A)) then
            begin
              Inc(FErrors);
              FLastError := 'Corrupted payload bytes in concurrent read';
              Exit;
            end;
          finally
            View.Free;
          end;
        end;
      end;
      Inc(FOpsDone);
    end;
  except
    on E: Exception do
    begin
      Inc(FErrors);
      FLastError := E.ClassName + ': ' + E.Message;
    end;
  end;
end;

function SelfTestSampleLoader(const FilePath: AnsiString; UserData: Pointer): TStream;
var
  MS: TMemoryStream;
  Payload: AnsiString;
begin
  if UserData <> nil then
    Inc(PInteger(UserData)^);
  Payload := 'LOADED:' + FilePath;
  MS := TMemoryStream.Create;
  if Length(Payload) > 0 then
    MS.WriteBuffer(Payload[1], Length(Payload));
  MS.Position := 0;
  Result := MS;
end;

type
  TBenchReadThread = class(TThread)
  private
    FCache: TAssetMemoryCache;
    FKeys: array of AnsiString;
    FIterations: Integer;
    FHits: Integer;
  protected
    procedure Execute; override;
  public
    constructor Create(ACache: TAssetMemoryCache; const Keys: array of AnsiString;
      Iterations: Integer);
    property Hits: Integer read FHits;
  end;

constructor TBenchReadThread.Create(ACache: TAssetMemoryCache;
  const Keys: array of AnsiString; Iterations: Integer);
var
  I: Integer;
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FCache := ACache;
  SetLength(FKeys, Length(Keys));
  for I := 0 to Length(Keys) - 1 do
    FKeys[I] := Keys[I];
  FIterations := Iterations;
  FHits := 0;
end;

procedure TBenchReadThread.Execute;
var
  I, KeyCount: Integer;
  View: TCustomMemoryStream;
begin
  KeyCount := Length(FKeys);
  if KeyCount = 0 then
    Exit;
  for I := 0 to FIterations - 1 do
  begin
    View := FCache.OpenReadView(FKeys[I mod KeyCount]);
    if View <> nil then
    begin
      Inc(FHits);
      View.Free;
    end;
  end;
end;

function RunAssetCacheSelfTest(out Report: AnsiString): Boolean;
var
  Log: TStringList;
  PassedCount, FailedCount: Integer;

  procedure Check(Condition: Boolean; const Name, Detail: AnsiString);
  begin
    if Condition then
    begin
      Inc(PassedCount);
      Log.Add('[PASS] ' + Name + ': ' + Detail);
    end
    else
    begin
      Inc(FailedCount);
      Log.Add('[FAIL] ' + Name + ': ' + Detail);
    end;
  end;

  procedure TestZeroCopyAndNormalization;
  var
    Cfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    Payload: array[0..255] of Byte;
    ReadBack: array[0..255] of Byte;
    I: Integer;
    V1, V2: TCustomMemoryStream;
    SamePtr, ReadOnlyOk, SurvivesEvictOk: Boolean;
    LoaderCalls: Integer;
    V3: TCustomMemoryStream;
    LoadedStr: AnsiString;
  begin
    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := 65536;
    Cfg.MaxEntryBytes := 32768;
    Cfg.InitialBuckets := 64;
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      for I := 0 to 255 do
        Payload[I] := Byte((I * 7 + 3) and $FF);

      Check(Cache.Put('Data/Textures//UI\Cursor.DDS', Payload[0], 256, apNormal, False),
        'BasicPut', 'Inserted 256-byte asset with mixed slashes/case');

      V1 := Cache.OpenReadView('.\data\textures\ui\cursor.dds');
      V2 := Cache.OpenReadView('DATA/TEXTURES/UI/CURSOR.DDS');
      try
        SamePtr := (V1 <> nil) and (V2 <> nil) and (V1.Memory = V2.Memory) and (V1.Size = 256);
        Check(SamePtr, 'ZeroCopyAndKeyNormalization',
          'Normalized keys hit identical zero-copy Memory pointer');

        ReadOnlyOk := (V1 <> nil) and (V1.Write(Payload[0], 16) = 0);
        Check(ReadOnlyOk, 'ReadOnlyView', 'TAssetCacheReadStream.Write safely refused mutation');

        { Invalidate entry while V1 & V2 are still open -> ref-counted buffer must survive! }
        Cache.Invalidate('data\textures\ui\cursor.dds');
        SurvivesEvictOk := (not Cache.Contains('data\textures\ui\cursor.dds')) and
                           (V1 <> nil) and (V1.Read(ReadBack[0], 256) = 256) and
                           CompareMem(@Payload[0], @ReadBack[0], 256);
        Check(SurvivesEvictOk, 'RefCountedLifetimeSafety',
          'Open zero-copy stream stayed valid and byte-exact after cache invalidation');
      finally
        V2.Free;
        V1.Free;
      end;

      { GetOrLoad helper test }
      LoaderCalls := 0;
      V3 := Cache.GetOrLoad('data\scripts\ai.script', SelfTestSampleLoader, @LoaderCalls);
      try
        SetLength(LoadedStr, Integer(V3.Size));
        if V3.Size > 0 then
          V3.ReadBuffer(LoadedStr[1], LongInt(V3.Size));
      finally
        V3.Free;
      end;
      V3 := Cache.GetOrLoad('data\scripts\ai.script', SelfTestSampleLoader, @LoaderCalls);
      try
        Check((LoaderCalls = 1) and (V3 <> nil) and (LoadedStr = 'LOADED:data\scripts\ai.script'),
          'GetOrLoadHelper', 'Loader invoked once on miss; second call served from cache');
      finally
        V3.Free;
      end;
    finally
      Cache.Free;
    end;
  end;

  procedure TestLruEvictionOrder;
  var
    Cfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    Block: array[0..399] of Byte;
    View: TCustomMemoryStream;
    Stats: TAssetCacheStats;
  begin
    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := 1200; { Holds exactly 3 x 400-byte assets }
    Cfg.MaxEntryBytes := 1200;
    Cfg.InitialBuckets := 32;
    Cfg.AutoPinPatterns := '';
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      FillChar(Block[0], SizeOf(Block), $AA);
      Cache.Put('asset_a', Block[0], 400);
      Cache.Put('asset_b', Block[0], 400);
      Cache.Put('asset_c', Block[0], 400);

      { Touch A so LRU order becomes: A (MRU), C, B (LRU) }
      View := Cache.OpenReadView('asset_a');
      View.Free;

      { Insert D -> must evict B }
      Cache.Put('asset_d', Block[0], 400);

      Stats := Cache.GetStats;
      Check(Cache.Contains('asset_a') and (not Cache.Contains('asset_b')) and
            Cache.Contains('asset_c') and Cache.Contains('asset_d') and
            (Stats.Evictions = 1) and (Stats.BytesEvicted = 400) and (Stats.UsedBytes = 1200),
        'LruEvictionOrder',
        'Evicted exact LRU victim (asset_b) after touching asset_a; Evictions=1, Used=1200B');

      { Touch C, insert E -> must evict A? Wait: order was D(MRU), A, C(LRU) -> after touching C: C(MRU), D, A(LRU) -> evicts A }
      View := Cache.OpenReadView('asset_c');
      View.Free;
      Cache.Put('asset_e', Block[0], 400);
      Check((not Cache.Contains('asset_a')) and Cache.Contains('asset_c') and
            Cache.Contains('asset_d') and Cache.Contains('asset_e'),
        'LruSecondaryEviction',
        'Second eviction accurately evicted asset_a after asset_c promotion');
    finally
      Cache.Free;
    end;
  end;

  procedure TestPinningPrioritiesAndPrefix;
  var
    Cfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    Block: array[0..255] of Byte;
    I: Integer;
    RemovedCount: Integer;
    Stats: TAssetCacheStats;
  begin
    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := 1024; { 4 x 256-byte entries }
    Cfg.MaxEntryBytes := 512;
    Cfg.InitialBuckets := 32;
    Cfg.AutoPinPatterns := 'data\gui\*,*.cur';
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      FillChar(Block[0], SizeOf(Block), $55);

      { Auto-pin via wildcard pattern }
      Cache.Put('data\gui\hud_panel.dds', Block[0], 256, apCritical, False);
      Cache.Put('cursors\sword.cur', Block[0], 256, apCritical, False);
      Check(Cache.IsPinned('data\gui\hud_panel.dds') and Cache.IsPinned('cursors\sword.cur'),
        'AutoPinWildcards', 'AutoPinPatterns automatically pinned GUI and cursor assets');

      { Flood cache with 20 normal assets -> pinned entries MUST survive! }
      for I := 1 to 20 do
        Cache.Put('data\world\tile_' + IntToStr(I) + '.dds', Block[0], 256, apNormal, False);

      Stats := Cache.GetStats;
      Check(Cache.Contains('data\gui\hud_panel.dds') and Cache.Contains('cursors\sword.cur') and
            (Stats.PinnedCount = 2) and (Stats.PinnedBytes = 512) and (Stats.UsedBytes = 1024),
        'PinnedNeverEvicted',
        'Both pinned assets survived 20x cache churn; Used=1024B, Pinned=512B');

      { Priority test: insert apLow + apHigh in remaining 512B, then insert another apNormal -> apLow must evict first }
      Cache.Clear(True);
      Check((Cache.EntryCount = 2) and Cache.Contains('data\gui\hud_panel.dds'),
        'ClearKeepPinned', 'Clear(KeepPinned=True) preserved pinned entries and cleared unpinned');

      Cache.Put('mods\demo\high.dds', Block[0], 256, apHigh, False);
      Cache.Put('mods\demo\low.dds', Block[0], 256, apLow, False);
      { Even though low.dds was inserted AFTER high.dds, apLow must evict before apHigh }
      Cache.Put('mods\demo\norm.dds', Block[0], 256, apNormal, False);
      Check((not Cache.Contains('mods\demo\low.dds')) and Cache.Contains('mods\demo\high.dds') and
            Cache.Contains('mods\demo\norm.dds'),
        'PriorityTierEviction', 'Lower-priority apLow evicted before newer/older apHigh');

      { Prefix invalidation }
      RemovedCount := Cache.InvalidatePrefix('mods\demo\');
      Check((RemovedCount = 2) and (not Cache.Contains('mods\demo\high.dds')),
        'InvalidatePrefix', 'InvalidatePrefix removed all 2 mod entries cleanly');

      { Unpin + SetPriority allows eviction even under pressure while pinned HUD stays immune }
      Check(Cache.Unpin('cursors\sword.cur') and (not Cache.IsPinned('cursors\sword.cur')) and
            Cache.SetPriority('cursors\sword.cur', apNormal),
        'UnpinAndSetPriority', 'Unpinned cursor asset and lowered priority to Normal cleanly');
      for I := 1 to 6 do
        Cache.Put('data\world\flush_' + IntToStr(I) + '.dds', Block[0], 256, apNormal, False);
      Check((not Cache.Contains('cursors\sword.cur')) and Cache.Contains('data\gui\hud_panel.dds'),
        'UnpinnedEvictedPinnedKept', 'Unpinned cursor evicted while still-pinned HUD remained');

      { TrimToBytes should free all unpinned entries down to pinned floor (256 B) }
      Check((Cache.TrimToBytes(0) = 768) and (Cache.UsedBytes = 256) and
            Cache.Contains('data\gui\hud_panel.dds'),
        'TrimToBytesRespectsPinned', 'TrimToBytes(0) freed 768 B unpinned while preserving 256 B pinned HUD');
    finally
      Cache.Free;
    end;
  end;

  procedure Test64BitAccountingAndIni;
  var
    Cfg, LoadedCfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    OneMiB: array of Byte;
    I: Integer;
    View: TCustomMemoryStream;
    Stats: TAssetCacheStats;
    Budget8GiB, Budget16GiB, FourGiB: Int64;
    IniFile: AnsiString;
    TempPathBuf: array[0..MAX_PATH] of AnsiChar;
    TempLen: DWORD;
  begin
    Budget8GiB := Int64(8) * 1024 * 1024 * 1024;
    Budget16GiB := Int64(16) * 1024 * 1024 * 1024;
    FourGiB := Int64(4) * 1024 * 1024 * 1024;

    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := Budget8GiB;
    Cfg.MaxEntryBytes := Int64(2) * 1024 * 1024 * 1024;
    Cfg.InitialBuckets := 128;
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      Check((Cache.MaxBytes = Budget8GiB) and (FormatAssetCacheBytes(Cache.MaxBytes) = '8.00 GiB'),
        '64BitBudget8GiB', 'Configured 8 GiB budget (' + IntToStr(Cache.MaxBytes) + ' bytes)');

      Cache.SetMaxBytes(Budget16GiB);
      Check((Cache.MaxBytes = Budget16GiB) and (FormatAssetCacheBytes(Cache.MaxBytes) = '16.00 GiB'),
        '64BitBudget16GiB', 'Resized dynamically to 16 GiB budget (' + IntToStr(Cache.MaxBytes) + ' bytes)');

      { Push BytesSaved cleanly past 4 GiB (4,200 x 1 MiB zero-copy hits = 4,404,019,200 bytes > 2^32) }
      SetLength(OneMiB, 1024 * 1024);
      OneMiB[0] := $C3;
      OneMiB[Length(OneMiB) - 1] := $64;
      Cache.Put('data\maps\mega_terrain.bin', OneMiB[0], Length(OneMiB), apNormal, False);
      for I := 1 to 4200 do
      begin
        View := Cache.OpenReadView('data\maps\mega_terrain.bin');
        View.Free;
      end;

      Stats := Cache.GetStats;
      Check((Int64(Stats.BytesSaved) > FourGiB) and (Stats.Hits = 4200),
        '64BitBytesSavedOver4GiB',
        'Cumulative BytesSaved=' + FormatAssetCacheBytes(Int64(Stats.BytesSaved)) +
        ' (' + FormatAssetCacheUInt64(Stats.BytesSaved) + ' B) with zero 32-bit overflow');
    finally
      Cache.Free;
    end;

    { INI round-trip }
    TempLen := GetTempPathA(MAX_PATH, TempPathBuf);
    if TempLen > 0 then
      IniFile := AnsiString(TempPathBuf) + 'cossacks_asset_cache_selftest.ini'
    else
      IniFile := 'cossacks_asset_cache_selftest.ini';

    try
      Cfg := DefaultAssetCacheConfig;
      Cfg.MaxBytes := Int64(4096) * 1024 * 1024; { 4 GiB }
      Cfg.MaxEntryBytes := Int64(512) * 1024 * 1024;
      Cfg.MaxPinnedPercent := 60;
      Cfg.InitialBuckets := 32768;
      Cfg.LockMode := aclmCriticalSection;
      Cfg.AutoPinPatterns := 'data\gui\*,*.fnt';
      SaveAssetCacheConfigToIni(IniFile, Cfg);
      LoadedCfg := LoadAssetCacheConfigFromIni(IniFile);
      Check((LoadedCfg.MaxBytes = Cfg.MaxBytes) and
            (LoadedCfg.MaxEntryBytes = Cfg.MaxEntryBytes) and
            (LoadedCfg.MaxPinnedPercent = 60) and
            (LoadedCfg.InitialBuckets = 32768) and
            (LoadedCfg.LockMode = aclmCriticalSection) and
            (LoadedCfg.AutoPinPatterns = 'data\gui\*,*.fnt'),
        'IniConfigRoundTrip', '[AssetCache] 4 GiB INI config saved & reloaded accurately');
    finally
      if FileExists(IniFile) then
        DeleteFile(IniFile);
    end;
  end;

  procedure TestMultiThreadSafety(LockMode: TAssetCacheLockMode; const ModeTag: AnsiString);
  const
    cNumThreads = 6;
    cItersPerThread = 2500;
    cKeySpace = 96;
  var
    Cfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    Workers: array[0..cNumThreads - 1] of TStressWorkerThread;
    I, TotalOps, TotalErrs: Integer;
    FirstErr: AnsiString;
    Stats: TAssetCacheStats;
    InvariantsOk: Boolean;
  begin
    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := 16384; { Intentionally tight to force heavy concurrent evictions }
    Cfg.MaxEntryBytes := 4096;
    Cfg.InitialBuckets := 64;
    Cfg.LockMode := LockMode;
    Cfg.AutoPinPatterns := '';
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      for I := 0 to cNumThreads - 1 do
        Workers[I] := TStressWorkerThread.Create(Cache, I, cItersPerThread, cKeySpace, (I mod 2) = 0);

      for I := 0 to cNumThreads - 1 do
      begin
        {$IFDEF FPC}
        Workers[I].Start;
        {$ELSE}
        Workers[I].Resume;
        {$ENDIF}
      end;

      TotalOps := 0;
      TotalErrs := 0;
      FirstErr := '';
      for I := 0 to cNumThreads - 1 do
      begin
        Workers[I].WaitFor;
        Inc(TotalOps, Workers[I].OpsDone);
        Inc(TotalErrs, Workers[I].Errors);
        if (FirstErr = '') and (Workers[I].LastError <> '') then
          FirstErr := Workers[I].LastError;
        Workers[I].Free;
      end;

      Stats := Cache.GetStats;
      InvariantsOk := (Stats.UsedBytes >= 0) and (Stats.UsedBytes <= Stats.MaxBytes) and
                      (Stats.PinnedBytes >= 0) and (Stats.PinnedBytes <= Stats.UsedBytes) and
                      (Stats.EntryCount >= Stats.PinnedCount);

      Check((TotalErrs = 0) and InvariantsOk,
        'ThreadSafety_' + ModeTag,
        IntToStr(cNumThreads) + ' threads x ' + IntToStr(cItersPerThread) + ' ops (' +
        IntToStr(TotalOps) + ' total, evictions=' + FormatAssetCacheUInt64(Stats.Evictions) +
        ', hits=' + FormatAssetCacheUInt64(Stats.Hits) + ', errs=' + IntToStr(TotalErrs) +
        ') ' + FirstErr);
    finally
      Cache.Free;
    end;
  end;

  procedure RunMicroBenchmark;
  const
    cAssetCount = 2048;
    cAssetSize  = 4096; { 8 MiB working set }
    cSingleReads = 100000;
    cBenchThreads = 4;
    cReadsPerThread = 25000;
  var
    Cfg: TAssetCacheConfig;
    Cache: TAssetMemoryCache;
    Keys: array of AnsiString;
    Payload: array[0..cAssetSize - 1] of Byte;
    I: Integer;
    Freq, T0, T1: Int64;
    ElapsedSec, OpsPerSec, NsPerOp: Double;
    View: TCustomMemoryStream;
    Threads: array[0..cBenchThreads - 1] of TBenchReadThread;
    TotalMtHits: Integer;
    Stats: TAssetCacheStats;
  begin
    Freq := QueryPerfFreq64;
    Cfg := DefaultAssetCacheConfig;
    Cfg.MaxBytes := Int64(32) * 1024 * 1024;
    Cfg.MaxEntryBytes := Int64(8) * 1024 * 1024;
    Cfg.InitialBuckets := 8192;
    Cfg.AutoPinPatterns := '';
    Cache := TAssetMemoryCache.Create(Cfg);
    try
      SetLength(Keys, cAssetCount);
      FillChar(Payload[0], SizeOf(Payload), $77);

      T0 := QueryPerfCounter64;
      for I := 0 to cAssetCount - 1 do
      begin
        Keys[I] := 'data\bench\tex_' + IntToStr(I) + '.dds';
        Cache.Put(Keys[I], Payload[0], cAssetSize, apNormal, False);
      end;
      T1 := QueryPerfCounter64;
      ElapsedSec := ((T1 - T0) * 1.0) / (Freq * 1.0);
      if ElapsedSec <= 0.0 then ElapsedSec := 0.000001;
      Log.Add('[BENCH] Insert 2048 x 4 KiB (8 MiB): ' +
        FormatDouble2(ElapsedSec * 1000.0) + ' ms (' +
        FormatDouble2(((cAssetCount * 1.0) * cAssetSize) / (1024.0 * 1024.0 * ElapsedSec)) + ' MiB/s)');

      { Single-thread O(1) lookup + zero-copy OpenReadView }
      T0 := QueryPerfCounter64;
      for I := 0 to cSingleReads - 1 do
      begin
        View := Cache.OpenReadView(Keys[I and (cAssetCount - 1)]);
        if View <> nil then
          View.Free;
      end;
      T1 := QueryPerfCounter64;
      ElapsedSec := ((T1 - T0) * 1.0) / (Freq * 1.0);
      if ElapsedSec <= 0.0 then ElapsedSec := 0.000001;
      OpsPerSec := (cSingleReads * 1.0) / ElapsedSec;
      NsPerOp := (ElapsedSec * 1000000000.0) / (cSingleReads * 1.0);
      Log.Add('[BENCH] Single-thread Zero-Copy OpenReadView (' + IntToStr(cSingleReads) + ' ops): ' +
        FormatDouble2(ElapsedSec * 1000.0) + ' ms | ' +
        FormatDouble2(OpsPerSec / 1000.0) + ' k ops/s | ' +
        FormatDouble2(NsPerOp) + ' ns/op');

      { Multi-thread concurrent reads }
      for I := 0 to cBenchThreads - 1 do
        Threads[I] := TBenchReadThread.Create(Cache, Keys, cReadsPerThread);
      T0 := QueryPerfCounter64;
      for I := 0 to cBenchThreads - 1 do
      begin
        {$IFDEF FPC}
        Threads[I].Start;
        {$ELSE}
        Threads[I].Resume;
        {$ENDIF}
      end;
      TotalMtHits := 0;
      for I := 0 to cBenchThreads - 1 do
      begin
        Threads[I].WaitFor;
        Inc(TotalMtHits, Threads[I].Hits);
        Threads[I].Free;
      end;
      T1 := QueryPerfCounter64;
      ElapsedSec := ((T1 - T0) * 1.0) / (Freq * 1.0);
      if ElapsedSec <= 0.0 then ElapsedSec := 0.000001;
      OpsPerSec := (1.0 * TotalMtHits) / ElapsedSec;
      Log.Add('[BENCH] ' + IntToStr(cBenchThreads) + '-Thread Concurrent OpenReadView (' +
        IntToStr(TotalMtHits) + ' hits): ' + FormatDouble2(ElapsedSec * 1000.0) + ' ms | ' +
        FormatDouble2(OpsPerSec / 1000.0) + ' k ops/s');

      Stats := Cache.GetStats;
      Check((Stats.Hits = UInt64(cSingleReads + TotalMtHits)) and (Stats.Misses = 0),
        'BenchmarkTelemetry',
        'Hits=' + FormatAssetCacheUInt64(Stats.Hits) + ', BytesSaved=' +
        FormatAssetCacheBytes(Int64(Stats.BytesSaved)) + ', MaxChain=' +
        IntToStr(Stats.MaxChainLength));
    finally
      Cache.Free;
    end;
  end;

begin
  PassedCount := 0;
  FailedCount := 0;
  Log := TStringList.Create;
  try
    Log.Add('=== XAssetCache Self-Test & Micro-Benchmark (' + cAssetCacheArch + ' v' + cAssetCacheVersion + ') ===');
    TestZeroCopyAndNormalization;
    TestLruEvictionOrder;
    TestPinningPrioritiesAndPrefix;
    Test64BitAccountingAndIni;
    TestMultiThreadSafety(aclmReadWrite, 'RWLock');
    TestMultiThreadSafety(aclmCriticalSection, 'CriticalSection');
    RunMicroBenchmark;

    Result := (FailedCount = 0);
    if Result then
      Log.Add('=== RESULT: ALL ' + IntToStr(PassedCount) + ' CHECKS PASSED ===')
    else
      Log.Add('=== RESULT: ' + IntToStr(FailedCount) + ' FAILED, ' + IntToStr(PassedCount) + ' PASSED ===');

    Report := Log.Text;
  finally
    Log.Free;
  end;
end;

initialization
  GGlobalCacheLock := TCriticalSection.Create;

finalization
  ShutdownGlobalAssetCache;
  FreeAndNil(GGlobalCacheLock);

end.
