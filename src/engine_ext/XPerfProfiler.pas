unit XPerfProfiler;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}

{******************************************************************************
 * XPerfProfiler - Hierarchical Frame Profiler & Telemetry HUD Formatter
 *
 * Cross-compiler production module for Cossacks 3 (Act 2 Engine Modernization):
 *   - Compiles with 0 errors & 0 warnings under BOTH:
 *       * Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
 *       * Borland Delphi 7.1 (DCC32.EXE, i386-win32)
 *   - Ultra-low-overhead QueryPerformanceCounter (QPC) hierarchical zone timer
 *     with ZERO heap allocations on the per-frame / per-zone hot path
 *   - Standard Cossacks 3 zones (Render, Terrain, Units, Shadows, Pathfind,
 *     ScriptVM, AI, Network, Audio, UI, Present) + custom named zones & counters
 *   - Fixed-capacity 1024-frame ring buffer computing exact AvgFPS, MinFPS,
 *     MaxFPS, P50/P95/P99 (1% low FPS), P99.9 (0.1% low FPS), and per-zone
 *     moving averages, self vs inclusive timings, and spike peaks
 *   - Chrome Trace Event Format (chrome://tracing & Perfetto UI) JSON exporter
 *     with locale-invariant decimal formatting and full RFC 8259 string escaping
 *   - Monospace text HUD overlay formatter + compact 1-line status bar
 *   - Deterministic & live-QPC self-test suite with real JSON export validation
 ******************************************************************************}

interface

uses
  Windows, SysUtils, Classes;

const
  PERF_PROFILER_VERSION       = '1.0.0';
  PERF_DEFAULT_FRAME_HISTORY  = 1024;
  PERF_DEFAULT_TRACE_CAPACITY = 65536;
  PERF_MAX_ZONES              = 128;
  PERF_MAX_COUNTERS           = 32;
  PERF_MAX_STACK_DEPTH        = 32;
  PERF_DEFAULT_BUDGET_MS      = 1000.0 / 60.0;
  PERF_DEFAULT_SPIKE_MULT     = 2.0;
  PERF_ZONE_FRAME_ID          = -1;
  PERF_ZONE_INVALID           = -2;

  {$IFDEF CPUX86_64}
  PERF_PROFILER_ARCH          = 'x86_64';
  {$ELSE}
  PERF_PROFILER_ARCH          = 'i386';
  {$ENDIF}

  { Standard Cossacks 3 engine zones }
  PERF_ZONE_RENDER            = 0;
  PERF_ZONE_TERRAIN           = 1;
  PERF_ZONE_UNITS             = 2;
  PERF_ZONE_SHADOWS           = 3;
  PERF_ZONE_PATHFIND          = 4;
  PERF_ZONE_SCRIPTVM          = 5;
  PERF_ZONE_AI                = 6;
  PERF_ZONE_NETWORK           = 7;
  PERF_ZONE_AUDIO             = 8;
  PERF_ZONE_UI                = 9;
  PERF_ZONE_PRESENT           = 10;
  PERF_STANDARD_ZONE_COUNT    = 11;

type
  TPerfFrameStats = record
    TotalFrames: Int64;
    SampleCount: Integer;
    FrameCapacity: Integer;
    LastFrameMs: Double;
    AvgFrameMs: Double;
    MinFrameMs: Double;
    MaxFrameMs: Double;
    P50Ms: Double;
    P95Ms: Double;
    P99Ms: Double;
    P999Ms: Double;
    AvgFPS: Double;
    MinFPS: Double;
    MaxFPS: Double;
    OnePercentLowFPS: Double;
    PointOnePercentLowFPS: Double;
    BudgetMs: Double;
    OverBudgetFrames: Int64;
    SpikeFrames: Int64;
    TraceEventsStored: Integer;
    TraceCapacity: Integer;
    TraceEventsTotal: Int64;
    MismatchCount: Int64;
    AutoClosedZonesCount: Int64;
    StackOverflowCount: Int64;
  end;

  TPerfZoneStats = record
    ZoneId: Integer;
    Name: string;
    Category: string;
    ParentZoneId: Integer;
    Depth: Integer;
    Active: Boolean;
    LastInclusiveMs: Double;
    LastSelfMs: Double;
    AvgInclusiveMs: Double;
    AvgSelfMs: Double;
    PeakInclusiveMs: Double;
    PeakSelfMs: Double;
    AllTimePeakInclusiveMs: Double;
    AllTimePeakSelfMs: Double;
    PercentOfFrame: Double;
    SelfPercentOfFrame: Double;
    LastCallCount: Integer;
    AvgCallCount: Double;
    TotalCalls: Int64;
    SpikeCount: Int64;
  end;

  TPerfZoneStatsArray = array of TPerfZoneStats;

  TPerfCounterStats = record
    CounterId: Integer;
    Name: string;
    Active: Boolean;
    LastValue: Double;
    MinValue: Double;
    MaxValue: Double;
    AvgValue: Double;
    SampleCount: Int64;
  end;

  TPerfStackEntry = record
    ZoneId: Integer;
    ParentZoneId: Integer;
    StartTick: Int64;
    ChildTicks: Int64;
    TraceSlot: Integer;
    TraceSeq: Int64;
  end;

  { Zero-managed-field POD trace event for allocation-free ring recording }
  TPerfTraceEvent = record
    Seq: Int64;
    StartTick: Int64;
    DurationTicks: Int64;
    SelfTicks: Int64;
    FrameIndex: Int64;
    ThreadId: DWORD;
    ZoneId: SmallInt;
    Depth: Byte;
    EventKind: Byte;     { 0 = Complete ('X'), 1 = Instant ('i'), 2 = Counter ('C') }
    Completed: Byte;     { 0 = In-flight, 1 = Complete }
    CounterValue: Double;
  end;

  TPerfShortName = string[63];

  TPerfZoneSlot = record
    Used: Boolean;
    Name: TPerfShortName;
    Category: TPerfShortName;
    ParentZoneId: Integer;
    Depth: Integer;
    HasSamples: Boolean;
    FrameInclusiveTicks: Int64;
    FrameSelfTicks: Int64;
    FrameCallCount: Integer;
    ActiveDepth: Integer;
    LastInclusiveTicks: Int64;
    LastSelfTicks: Int64;
    LastCallCount: Integer;
    RollingIncSum: Int64;
    RollingSelfSum: Int64;
    RollingCallSum: Int64;
    AllTimePeakIncTicks: Int64;
    AllTimePeakSelfTicks: Int64;
    TotalCalls: Int64;
    SpikeCount: Int64;
  end;

  TPerfCounterSlot = record
    Used: Boolean;
    HasSamples: Boolean;
    Name: TPerfShortName;
    LastValue: Double;
    MinValue: Double;
    MaxValue: Double;
    SumValue: Double;
    SampleCount: Int64;
  end;

  TPerfProfiler = class
  private
    FLock: TRTLCriticalSection;
    FEnabled: Boolean;
    FTraceCaptureEnabled: Boolean;
    FManualClockMode: Boolean;
    FManualTick: Int64;
    FFrequency: Int64;
    FProcessId: DWORD;
    FMainThreadId: DWORD;
    FProcessName: string;
    FMainThreadName: string;
    FFrameBudgetMs: Double;
    FSpikeMultiplier: Double;

    FFrameCapacity: Integer;
    FFrameWritePos: Integer;
    FFrameSampleCount: Integer;
    FTotalFrames: Int64;
    FOverBudgetFrames: Int64;
    FSpikeFrames: Int64;
    FLastFrameTicks: Int64;
    FFrameTicksSum: Int64;
    FFrameTicks: array of Int64;
    FSortScratch: array of Double;

    FInFrame: Boolean;
    FFrameStartTick: Int64;
    FFrameTraceSlot: Integer;
    FFrameTraceSeq: Int64;

    FRegisteredZoneCount: Integer;
    FZones: array of TPerfZoneSlot;
    FZoneIncHistory: array of Int64;
    FZoneSelfHistory: array of Int64;
    FZoneCallHistory: array of Integer;

    FRegisteredCounterCount: Integer;
    FCounters: array of TPerfCounterSlot;

    FStackDepth: Integer;
    FStack: array[0..PERF_MAX_STACK_DEPTH - 1] of TPerfStackEntry;
    FMismatchCount: Int64;
    FAutoClosedZonesCount: Int64;
    FStackOverflowCount: Int64;

    FTraceCapacity: Integer;
    FTraceWritePos: Integer;
    FTraceCount: Integer;
    FTraceNextSeq: Int64;
    FTraceEvents: array of TPerfTraceEvent;

    procedure RegisterStandardZones;
    function ReadTicks: Int64;
    function TicksToMs(Ticks: Int64): Double;
    function TicksToUs(Ticks: Int64): Double;
    function ReserveTraceSlot(AZoneId: SmallInt; AStartTick: Int64;
      ADepth, AEventKind: Byte; AThreadId: DWORD;
      out ASeq: Int64): Integer;
    procedure CloseStackIndex(StackIdx: Integer; EndTick: Int64);
    procedure RecordFrameTimeCounterEvent(ATick: Int64; AFrameMs: Double);
    procedure SortScratchAscending(Count: Integer);
    function ComputePercentileFromScratch(Count: Integer; P: Double): Double;
    function BuildZoneStatsInternal(ZoneId: Integer; AvgFrameMs: Double): TPerfZoneStats;
    procedure AppendZoneHierarchyToHud(var Lines: string;
      const AllZones: TPerfZoneStatsArray; var Emitted: array of Boolean;
      ParentId, IndentLevel, MaxZones: Integer; var EmittedCount: Integer;
      ShowAsciiBars: Boolean);
  public
    constructor Create(AFrameCapacity: Integer = PERF_DEFAULT_FRAME_HISTORY;
      ATraceCapacity: Integer = PERF_DEFAULT_TRACE_CAPACITY);
    destructor Destroy; override;

    { Lifecycle & clock configuration }
    procedure Reset;
    procedure SetManualClockMode(AEnabled: Boolean; AFrequencyHz: Int64 = 10000000);
    procedure SetManualTick(ATick: Int64);
    procedure AdvanceManualTicks(ADeltaTicks: Int64);
    procedure AdvanceManualMs(AMs: Double);
    function NowTicks: Int64;

    { Zone & counter registration }
    function RegisterCustomZone(const AName: string;
      const ACategory: string = 'custom'): Integer;
    function FindZoneByName(const AName: string): Integer;
    function GetZoneName(ZoneId: Integer): string;
    function GetZoneCategory(ZoneId: Integer): string;
    function GetRegisteredZoneCount: Integer;

    function RegisterCounter(const AName: string): Integer;
    function FindCounterByName(const AName: string): Integer;

    { Hot-path zero-allocation frame & zone instrumentation }
    procedure BeginFrame;
    procedure EndFrame;
    procedure BeginZone(ZoneId: Integer);
    procedure EndZone(ZoneId: Integer);
    procedure BeginZoneNamed(const AName: string);
    procedure EndZoneNamed(const AName: string);
    procedure RecordCounter(CounterId: Integer; Value: Double);
    procedure RecordInstantZone(ZoneId: Integer);
    procedure RecordExternalZoneSpan(ZoneId: Integer; StartTick, DurationTicks: Int64;
      ThreadId: DWORD = 0);

    { Telemetry queries }
    function GetFrameStats: TPerfFrameStats;
    function GetZoneStats(ZoneId: Integer; out Stats: TPerfZoneStats): Boolean;
    function GetAllZoneStats(IncludeUnused: Boolean = False): TPerfZoneStatsArray;
    function GetCounterStats(CounterId: Integer; out Stats: TPerfCounterStats): Boolean;

    { HUD overlay formatting }
    function FormatHudOverlay: string; overload;
    function FormatHudOverlay(MaxZones: Integer;
      ShowAsciiBars: Boolean = True): string; overload;
    function FormatCompactHudLine: string;

    { Chrome Trace Event Format (chrome://tracing / Perfetto) JSON export }
    function ExportChromeTrace(const FileName: string): Boolean;
    function ExportChromeTraceToStream(Stream: TStream): Boolean;
    function ExportChromeTraceToString: string;

    { Properties }
    property Enabled: Boolean read FEnabled write FEnabled;
    property TraceCaptureEnabled: Boolean read FTraceCaptureEnabled write FTraceCaptureEnabled;
    property FrameBudgetMs: Double read FFrameBudgetMs write FFrameBudgetMs;
    property SpikeMultiplier: Double read FSpikeMultiplier write FSpikeMultiplier;
    property ProcessName: string read FProcessName write FProcessName;
    property MainThreadName: string read FMainThreadName write FMainThreadName;
    property QpcFrequency: Int64 read FFrequency;
    property FrameCapacity: Integer read FFrameCapacity;
    property TraceCapacity: Integer read FTraceCapacity;
  end;

{ Global singleton profiler API (zero startup cost via lazy instantiation) }
function GlobalPerfProfiler: TPerfProfiler;
procedure BeginFrame;
procedure EndFrame;
procedure BeginZone(ZoneId: Integer);
procedure EndZone(ZoneId: Integer);
function RegisterCustomZone(const AName: string;
  const ACategory: string = 'custom'): Integer;
procedure RecordPerfCounter(CounterId: Integer; Value: Double);
function GetPerfFrameStats: TPerfFrameStats;
function GetPerfZoneStats(ZoneId: Integer; out Stats: TPerfZoneStats): Boolean;
function FormatHudOverlay: string;
function FormatCompactHudLine: string;
function ExportChromeTrace(const FileName: string): Boolean;

{ Built-in deterministic + live-QPC self-test & Chrome Trace validation }
function RunPerfProfilerSelfTest(const TraceOutputPath: string;
  out Report: string): Boolean; overload;
function RunPerfProfilerSelfTest(out Report: string): Boolean; overload;

implementation

const
  EVENT_KIND_COMPLETE = 0;
  EVENT_KIND_INSTANT  = 1;
  EVENT_KIND_COUNTER  = 2;
  FRAME_TIME_COUNTER_ID = -100;
  JSON_WRITER_CHUNK_SIZE = 65536;

type
  TJsonStreamWriter = class
  private
    FStream: TStream;
    FBuf: array[0..JSON_WRITER_CHUNK_SIZE - 1] of AnsiChar;
    FBufLen: Integer;
  public
    constructor Create(AStream: TStream);
    destructor Destroy; override;
    procedure Flush;
    procedure WriteRaw(const S: string);
    procedure WriteChar(Ch: AnsiChar);
    procedure WriteJsonString(const S: string);
  end;

var
  GPerfProfiler: TPerfProfiler = nil;

{------------------------------------------------------------------------------
  Internal Low-Level & Locale-Invariant Formatting Helpers
------------------------------------------------------------------------------}

function QueryPerfFrequencySafe: Int64;
begin
  Result := 0;
  if (not QueryPerformanceFrequency(Result)) or (Result <= 0) then
    Result := 1000;
end;

function QueryPerfCounterSafe: Int64;
begin
  Result := 0;
  if not QueryPerformanceCounter(Result) then
  begin
{$IFDEF FPC}
    Result := Int64(GetTickCount64);
{$ELSE}
    Result := Int64(GetTickCount);
{$ENDIF}
  end;
end;

function MakeShortName(const S: string): TPerfShortName;
var
  Len: Integer;
begin
  Len := Length(S);
  if Len > 63 then
    Len := 63;
  Result := TPerfShortName(Copy(S, 1, Len));
end;

function FormatFixed(Value: Double; Decimals: Integer): string;
const
  Pow10Int: array[0..6] of Int64 = (
    1, 10, 100, 1000, 10000, 100000, 1000000
  );
  Pow10Flt: array[0..6] of Double = (
    1.0, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 1000000.0
  );
var
  ScaleInt, Scaled, WholePart, FracPart: Int64;
  Neg: Boolean;
  FracStr: string;
  PadLen: Integer;
begin
  if Decimals < 0 then
    Decimals := 0
  else if Decimals > 6 then
    Decimals := 6;

  { Guard NaN / Infinity / extreme values cleanly without Math unit dependency }
  if (Value <> Value) or (Value > 1.0e12) or (Value < -1.0e12) then
  begin
    if Decimals = 0 then
      Result := '0'
    else
      Result := '0.' + StringOfChar('0', Decimals);
    Exit;
  end;

  Neg := Value < 0.0;
  if Neg then
    Value := -Value;

  ScaleInt := Pow10Int[Decimals];
  Scaled := Trunc(Value * Pow10Flt[Decimals] + 0.5);
  WholePart := Scaled div ScaleInt;
  FracPart := Scaled mod ScaleInt;

  if Decimals = 0 then
    Result := IntToStr(WholePart)
  else
  begin
    FracStr := IntToStr(FracPart);
    PadLen := Decimals - Length(FracStr);
    if PadLen > 0 then
      FracStr := StringOfChar('0', PadLen) + FracStr;
    Result := IntToStr(WholePart) + '.' + FracStr;
  end;

  if Neg and (Scaled > 0) then
    Result := '-' + Result;
end;

function PadLeft(const S: string; Width: Integer): string;
var
  Pad: Integer;
begin
  Pad := Width - Length(S);
  if Pad > 0 then
    Result := StringOfChar(' ', Pad) + S
  else
    Result := S;
end;

function PadRight(const S: string; Width: Integer): string;
var
  Pad: Integer;
begin
  Pad := Width - Length(S);
  if Pad > 0 then
    Result := S + StringOfChar(' ', Pad)
  else
    Result := S;
end;

function TruncateRight(const S: string; MaxLen: Integer): string;
begin
  if Length(S) <= MaxLen then
    Result := S
  else if MaxLen <= 2 then
    Result := Copy(S, 1, MaxLen)
  else
    Result := Copy(S, 1, MaxLen - 2) + '..';
end;

function BuildAsciiBar(Percent: Double; Width: Integer): string;
var
  Filled: Integer;
begin
  if Width < 2 then
    Width := 2;
  if Percent < 0.0 then
    Percent := 0.0
  else if Percent > 100.0 then
    Percent := 100.0;
  Filled := Trunc((Percent / 100.0) * Width + 0.5);
  if Filled > Width then
    Filled := Width;
  Result := '[' + StringOfChar('#', Filled) + StringOfChar('-', Width - Filled) + ']';
end;

function FormatHex4(V: Integer): string;
const
  HexDigits: array[0..15] of AnsiChar = '0123456789abcdef';
begin
  SetLength(Result, 4);
  Result[1] := HexDigits[(V shr 12) and $F];
  Result[2] := HexDigits[(V shr 8) and $F];
  Result[3] := HexDigits[(V shr 4) and $F];
  Result[4] := HexDigits[V and $F];
end;

{------------------------------------------------------------------------------
  TJsonStreamWriter
------------------------------------------------------------------------------}

constructor TJsonStreamWriter.Create(AStream: TStream);
begin
  inherited Create;
  FStream := AStream;
  FBufLen := 0;
end;

destructor TJsonStreamWriter.Destroy;
begin
  Flush;
  inherited Destroy;
end;

procedure TJsonStreamWriter.Flush;
begin
  if (FBufLen > 0) and (FStream <> nil) then
  begin
    FStream.WriteBuffer(FBuf[0], FBufLen);
    FBufLen := 0;
  end;
end;

procedure TJsonStreamWriter.WriteChar(Ch: AnsiChar);
begin
  if FBufLen >= JSON_WRITER_CHUNK_SIZE then
    Flush;
  FBuf[FBufLen] := Ch;
  Inc(FBufLen);
end;

procedure TJsonStreamWriter.WriteRaw(const S: string);
var
  Len, Offset, CopyLen: Integer;
begin
  Len := Length(S);
  if Len = 0 then
    Exit;
  Offset := 1;
  while Len > 0 do
  begin
    if FBufLen >= JSON_WRITER_CHUNK_SIZE then
      Flush;
    CopyLen := JSON_WRITER_CHUNK_SIZE - FBufLen;
    if CopyLen > Len then
      CopyLen := Len;
    Move(S[Offset], FBuf[FBufLen], CopyLen);
    Inc(FBufLen, CopyLen);
    Inc(Offset, CopyLen);
    Dec(Len, CopyLen);
  end;
end;

procedure TJsonStreamWriter.WriteJsonString(const S: string);
var
  I, Len: Integer;
  Ch: AnsiChar;
begin
  WriteChar('"');
  Len := Length(S);
  for I := 1 to Len do
  begin
    Ch := AnsiChar(S[I]);
    case Ch of
      '"':  WriteRaw('\"');
      '\':  WriteRaw('\\');
      #8:   WriteRaw('\b');
      #12:  WriteRaw('\f');
      #10:  WriteRaw('\n');
      #13:  WriteRaw('\r');
      #9:   WriteRaw('\t');
    else
      if Ord(Ch) < 32 then
        WriteRaw('\u' + FormatHex4(Ord(Ch)))
      else
        WriteChar(Ch);
    end;
  end;
  WriteChar('"');
end;

{------------------------------------------------------------------------------
  TPerfProfiler
------------------------------------------------------------------------------}

constructor TPerfProfiler.Create(AFrameCapacity: Integer; ATraceCapacity: Integer);
begin
  inherited Create;
  InitializeCriticalSection(FLock);

  if AFrameCapacity < 16 then
    AFrameCapacity := 16
  else if AFrameCapacity > 16384 then
    AFrameCapacity := 16384;

  if ATraceCapacity < 256 then
    ATraceCapacity := 256
  else if ATraceCapacity > 1048576 then
    ATraceCapacity := 1048576;

  FEnabled := True;
  FTraceCaptureEnabled := True;
  FManualClockMode := False;
  FManualTick := 0;
  FFrequency := QueryPerfFrequencySafe;
  FProcessId := GetCurrentProcessId;
  FMainThreadId := GetCurrentThreadId;
  FProcessName := 'Cossacks 3';
  FMainThreadName := 'MainThread';
  FFrameBudgetMs := PERF_DEFAULT_BUDGET_MS;
  FSpikeMultiplier := PERF_DEFAULT_SPIKE_MULT;

  FFrameCapacity := AFrameCapacity;
  FTraceCapacity := ATraceCapacity;

  { Pre-allocate all ring buffers and scratch arrays once (zero hot-path allocs) }
  SetLength(FFrameTicks, FFrameCapacity);
  SetLength(FSortScratch, FFrameCapacity);
  SetLength(FZones, PERF_MAX_ZONES);
  SetLength(FCounters, PERF_MAX_COUNTERS);
  SetLength(FZoneIncHistory, PERF_MAX_ZONES * FFrameCapacity);
  SetLength(FZoneSelfHistory, PERF_MAX_ZONES * FFrameCapacity);
  SetLength(FZoneCallHistory, PERF_MAX_ZONES * FFrameCapacity);
  SetLength(FTraceEvents, FTraceCapacity);

  FRegisteredZoneCount := 0;
  FRegisteredCounterCount := 0;
  FillChar(FZones[0], PERF_MAX_ZONES * SizeOf(TPerfZoneSlot), 0);
  FillChar(FCounters[0], PERF_MAX_COUNTERS * SizeOf(TPerfCounterSlot), 0);
  FillChar(FStack[0], SizeOf(FStack), 0);

  RegisterStandardZones;
  Reset;
end;

destructor TPerfProfiler.Destroy;
begin
  DeleteCriticalSection(FLock);
  inherited Destroy;
end;

procedure TPerfProfiler.RegisterStandardZones;
const
  StdNames: array[0..PERF_STANDARD_ZONE_COUNT - 1] of string = (
    'Render',
    'Terrain',
    'Units',
    'Shadows',
    'Pathfind',
    'ScriptVM',
    'AI',
    'Network',
    'Audio',
    'UI',
    'Present'
  );
  StdCats: array[0..PERF_STANDARD_ZONE_COUNT - 1] of string = (
    'render',
    'render',
    'render',
    'render',
    'sim',
    'sim',
    'sim',
    'net',
    'audio',
    'ui',
    'render'
  );
var
  I: Integer;
begin
  for I := 0 to PERF_STANDARD_ZONE_COUNT - 1 do
  begin
    FZones[I].Used := True;
    FZones[I].Name := MakeShortName(StdNames[I]);
    FZones[I].Category := MakeShortName(StdCats[I]);
    FZones[I].ParentZoneId := -1;
    FZones[I].Depth := 0;
  end;
  FRegisteredZoneCount := PERF_STANDARD_ZONE_COUNT;
end;

procedure TPerfProfiler.Reset;
var
  I: Integer;
begin
  EnterCriticalSection(FLock);
  try
    FFrameWritePos := 0;
    FFrameSampleCount := 0;
    FTotalFrames := 0;
    FOverBudgetFrames := 0;
    FSpikeFrames := 0;
    FLastFrameTicks := 0;
    FFrameTicksSum := 0;

    if FFrameCapacity > 0 then
    begin
      FillChar(FFrameTicks[0], FFrameCapacity * SizeOf(Int64), 0);
      FillChar(FZoneIncHistory[0], PERF_MAX_ZONES * FFrameCapacity * SizeOf(Int64), 0);
      FillChar(FZoneSelfHistory[0], PERF_MAX_ZONES * FFrameCapacity * SizeOf(Int64), 0);
      FillChar(FZoneCallHistory[0], PERF_MAX_ZONES * FFrameCapacity * SizeOf(Integer), 0);
    end;

    FInFrame := False;
    FFrameStartTick := 0;
    FFrameTraceSlot := -1;
    FFrameTraceSeq := 0;

    FStackDepth := 0;
    FMismatchCount := 0;
    FAutoClosedZonesCount := 0;
    FStackOverflowCount := 0;

    for I := 0 to PERF_MAX_ZONES - 1 do
    begin
      FZones[I].ParentZoneId := -1;
      FZones[I].Depth := 0;
      FZones[I].HasSamples := False;
      FZones[I].FrameInclusiveTicks := 0;
      FZones[I].FrameSelfTicks := 0;
      FZones[I].FrameCallCount := 0;
      FZones[I].ActiveDepth := 0;
      FZones[I].LastInclusiveTicks := 0;
      FZones[I].LastSelfTicks := 0;
      FZones[I].LastCallCount := 0;
      FZones[I].RollingIncSum := 0;
      FZones[I].RollingSelfSum := 0;
      FZones[I].RollingCallSum := 0;
      FZones[I].AllTimePeakIncTicks := 0;
      FZones[I].AllTimePeakSelfTicks := 0;
      FZones[I].TotalCalls := 0;
      FZones[I].SpikeCount := 0;
    end;

    for I := 0 to PERF_MAX_COUNTERS - 1 do
    begin
      FCounters[I].HasSamples := False;
      FCounters[I].LastValue := 0.0;
      FCounters[I].MinValue := 0.0;
      FCounters[I].MaxValue := 0.0;
      FCounters[I].SumValue := 0.0;
      FCounters[I].SampleCount := 0;
    end;

    FTraceWritePos := 0;
    FTraceCount := 0;
    FTraceNextSeq := 1;
    if FTraceCapacity > 0 then
      FillChar(FTraceEvents[0], FTraceCapacity * SizeOf(TPerfTraceEvent), 0);
  finally
    LeaveCriticalSection(FLock);
  end;
end;

procedure TPerfProfiler.SetManualClockMode(AEnabled: Boolean; AFrequencyHz: Int64);
begin
  FManualClockMode := AEnabled;
  if AEnabled then
  begin
    if AFrequencyHz <= 0 then
      AFrequencyHz := 10000000;
    FFrequency := AFrequencyHz;
    FManualTick := 0;
  end
  else
    FFrequency := QueryPerfFrequencySafe;
end;

procedure TPerfProfiler.SetManualTick(ATick: Int64);
begin
  FManualTick := ATick;
end;

procedure TPerfProfiler.AdvanceManualTicks(ADeltaTicks: Int64);
begin
  Inc(FManualTick, ADeltaTicks);
end;

procedure TPerfProfiler.AdvanceManualMs(AMs: Double);
var
  DeltaTicks: Int64;
begin
  DeltaTicks := Round((AMs * FFrequency) / 1000.0);
  Inc(FManualTick, DeltaTicks);
end;

function TPerfProfiler.ReadTicks: Int64;
begin
  if FManualClockMode then
    Result := FManualTick
  else
    Result := QueryPerfCounterSafe;
end;

function TPerfProfiler.NowTicks: Int64;
begin
  Result := ReadTicks;
end;

function TPerfProfiler.TicksToMs(Ticks: Int64): Double;
begin
  if FFrequency <= 0 then
    Result := 0.0
  else
    Result := (Ticks * 1000.0) / FFrequency;
end;

function TPerfProfiler.TicksToUs(Ticks: Int64): Double;
begin
  if FFrequency <= 0 then
    Result := 0.0
  else
    Result := (Ticks * 1000000.0) / FFrequency;
end;

function TPerfProfiler.FindZoneByName(const AName: string): Integer;
var
  I: Integer;
begin
  Result := PERF_ZONE_INVALID;
  for I := 0 to FRegisteredZoneCount - 1 do
  begin
    if FZones[I].Used and (AnsiCompareText(string(FZones[I].Name), AName) = 0) then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TPerfProfiler.RegisterCustomZone(const AName: string;
  const ACategory: string): Integer;
var
  Existing: Integer;
  CatText: string;
begin
  EnterCriticalSection(FLock);
  try
    Existing := FindZoneByName(AName);
    if Existing >= 0 then
    begin
      Result := Existing;
      Exit;
    end;

    if FRegisteredZoneCount >= PERF_MAX_ZONES then
    begin
      Result := PERF_ZONE_INVALID;
      Exit;
    end;

    Result := FRegisteredZoneCount;
    Inc(FRegisteredZoneCount);

    CatText := ACategory;
    if CatText = '' then
      CatText := 'custom';

    FZones[Result].Used := True;
    FZones[Result].Name := MakeShortName(AName);
    FZones[Result].Category := MakeShortName(CatText);
    FZones[Result].ParentZoneId := -1;
    FZones[Result].Depth := 0;
    FZones[Result].HasSamples := False;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TPerfProfiler.GetZoneName(ZoneId: Integer): string;
begin
  if ZoneId = PERF_ZONE_FRAME_ID then
    Result := 'Frame'
  else if (ZoneId >= 0) and (ZoneId < FRegisteredZoneCount) and FZones[ZoneId].Used then
    Result := string(FZones[ZoneId].Name)
  else
    Result := 'UnknownZone';
end;

function TPerfProfiler.GetZoneCategory(ZoneId: Integer): string;
begin
  if ZoneId = PERF_ZONE_FRAME_ID then
    Result := 'frame'
  else if (ZoneId >= 0) and (ZoneId < FRegisteredZoneCount) and FZones[ZoneId].Used then
    Result := string(FZones[ZoneId].Category)
  else
    Result := 'unknown';
end;

function TPerfProfiler.GetRegisteredZoneCount: Integer;
begin
  Result := FRegisteredZoneCount;
end;

function TPerfProfiler.FindCounterByName(const AName: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FRegisteredCounterCount - 1 do
  begin
    if FCounters[I].Used and (AnsiCompareText(string(FCounters[I].Name), AName) = 0) then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TPerfProfiler.RegisterCounter(const AName: string): Integer;
var
  Existing: Integer;
begin
  EnterCriticalSection(FLock);
  try
    Existing := FindCounterByName(AName);
    if Existing >= 0 then
    begin
      Result := Existing;
      Exit;
    end;
    if FRegisteredCounterCount >= PERF_MAX_COUNTERS then
    begin
      Result := -1;
      Exit;
    end;
    Result := FRegisteredCounterCount;
    Inc(FRegisteredCounterCount);
    FCounters[Result].Used := True;
    FCounters[Result].HasSamples := False;
    FCounters[Result].Name := MakeShortName(AName);
    FCounters[Result].LastValue := 0.0;
    FCounters[Result].MinValue := 0.0;
    FCounters[Result].MaxValue := 0.0;
    FCounters[Result].SumValue := 0.0;
    FCounters[Result].SampleCount := 0;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TPerfProfiler.ReserveTraceSlot(AZoneId: SmallInt; AStartTick: Int64;
  ADepth, AEventKind: Byte; AThreadId: DWORD; out ASeq: Int64): Integer;
var
  Slot: Integer;
begin
  ASeq := 0;
  if (not FTraceCaptureEnabled) or (FTraceCapacity <= 0) then
  begin
    Result := -1;
    Exit;
  end;

  Slot := FTraceWritePos;
  Inc(FTraceWritePos);
  if FTraceWritePos >= FTraceCapacity then
    FTraceWritePos := 0;
  if FTraceCount < FTraceCapacity then
    Inc(FTraceCount);

  ASeq := FTraceNextSeq;
  Inc(FTraceNextSeq);

  FTraceEvents[Slot].Seq := ASeq;
  FTraceEvents[Slot].StartTick := AStartTick;
  FTraceEvents[Slot].DurationTicks := 0;
  FTraceEvents[Slot].SelfTicks := 0;
  FTraceEvents[Slot].FrameIndex := FTotalFrames + 1;
  FTraceEvents[Slot].ThreadId := AThreadId;
  FTraceEvents[Slot].ZoneId := AZoneId;
  FTraceEvents[Slot].Depth := ADepth;
  FTraceEvents[Slot].EventKind := AEventKind;
  FTraceEvents[Slot].Completed := 0;
  FTraceEvents[Slot].CounterValue := 0.0;

  Result := Slot;
end;

procedure TPerfProfiler.RecordFrameTimeCounterEvent(ATick: Int64; AFrameMs: Double);
var
  Slot: Integer;
  Seq: Int64;
begin
  Slot := ReserveTraceSlot(FRAME_TIME_COUNTER_ID, ATick, 0, EVENT_KIND_COUNTER,
    FMainThreadId, Seq);
  if Slot >= 0 then
  begin
    FTraceEvents[Slot].FrameIndex := FTotalFrames;
    FTraceEvents[Slot].CounterValue := AFrameMs;
    FTraceEvents[Slot].Completed := 1;
  end;
end;

procedure TPerfProfiler.BeginFrame;
var
  I: Integer;
begin
  if not FEnabled then
    Exit;

  if FInFrame then
    EndFrame;

  { Zero per-frame accumulators for registered zones (O(RegisteredZones), 0 allocs) }
  for I := 0 to FRegisteredZoneCount - 1 do
  begin
    FZones[I].FrameInclusiveTicks := 0;
    FZones[I].FrameSelfTicks := 0;
    FZones[I].FrameCallCount := 0;
    FZones[I].ActiveDepth := 0;
  end;

  FStackDepth := 0;
  FInFrame := True;
  FFrameStartTick := ReadTicks;
  FFrameTraceSlot := ReserveTraceSlot(PERF_ZONE_FRAME_ID, FFrameStartTick, 0,
    EVENT_KIND_COMPLETE, FMainThreadId, FFrameTraceSeq);
end;

procedure TPerfProfiler.CloseStackIndex(StackIdx: Integer; EndTick: Int64);
var
  ZoneId: Integer;
  Elapsed, SelfT: Int64;
  TraceSlot: Integer;
  TraceSeq: Int64;
begin
  ZoneId := FStack[StackIdx].ZoneId;
  Elapsed := EndTick - FStack[StackIdx].StartTick;
  if Elapsed < 0 then
    Elapsed := 0;

  SelfT := Elapsed - FStack[StackIdx].ChildTicks;
  if SelfT < 0 then
    SelfT := 0;

  if FZones[ZoneId].ActiveDepth > 0 then
    Dec(FZones[ZoneId].ActiveDepth);

  { Only accumulate inclusive ticks when outermost recursion of ZoneId exits }
  if FZones[ZoneId].ActiveDepth = 0 then
    FZones[ZoneId].FrameInclusiveTicks := FZones[ZoneId].FrameInclusiveTicks + Elapsed;

  FZones[ZoneId].FrameSelfTicks := FZones[ZoneId].FrameSelfTicks + SelfT;

  { Charge parent zone's ChildTicks so parent Self time excludes children }
  if StackIdx > 0 then
    FStack[StackIdx - 1].ChildTicks := FStack[StackIdx - 1].ChildTicks + Elapsed;

  TraceSlot := FStack[StackIdx].TraceSlot;
  TraceSeq := FStack[StackIdx].TraceSeq;
  if (TraceSlot >= 0) and (TraceSlot < FTraceCapacity) and
     (FTraceEvents[TraceSlot].Seq = TraceSeq) then
  begin
    FTraceEvents[TraceSlot].DurationTicks := Elapsed;
    FTraceEvents[TraceSlot].SelfTicks := SelfT;
    FTraceEvents[TraceSlot].Completed := 1;
  end;
end;

procedure TPerfProfiler.BeginZone(ZoneId: Integer);
var
  NowT: Int64;
  ParentId: Integer;
  Slot: Integer;
  Seq: Int64;
  Depth: Byte;
begin
  if not FEnabled then
    Exit;

  if (ZoneId < 0) or (ZoneId >= FRegisteredZoneCount) or (not FZones[ZoneId].Used) then
    Exit;

  if FStackDepth >= PERF_MAX_STACK_DEPTH then
  begin
    Inc(FStackOverflowCount);
    Exit;
  end;

  NowT := ReadTicks;
  if FStackDepth > 0 then
    ParentId := FStack[FStackDepth - 1].ZoneId
  else
    ParentId := -1;

  Depth := Byte(FStackDepth);
  Slot := ReserveTraceSlot(SmallInt(ZoneId), NowT, Depth, EVENT_KIND_COMPLETE,
    FMainThreadId, Seq);

  FStack[FStackDepth].ZoneId := ZoneId;
  FStack[FStackDepth].ParentZoneId := ParentId;
  FStack[FStackDepth].StartTick := NowT;
  FStack[FStackDepth].ChildTicks := 0;
  FStack[FStackDepth].TraceSlot := Slot;
  FStack[FStackDepth].TraceSeq := Seq;
  Inc(FStackDepth);

  Inc(FZones[ZoneId].ActiveDepth);
  Inc(FZones[ZoneId].FrameCallCount);
  FZones[ZoneId].TotalCalls := FZones[ZoneId].TotalCalls + 1;
  if FZones[ZoneId].ActiveDepth = 1 then
  begin
    FZones[ZoneId].ParentZoneId := ParentId;
    FZones[ZoneId].Depth := Integer(Depth);
  end;
  FZones[ZoneId].HasSamples := True;
end;

procedure TPerfProfiler.EndZone(ZoneId: Integer);
var
  NowT: Int64;
  MatchIdx, I: Integer;
begin
  if not FEnabled then
    Exit;

  if FStackDepth <= 0 then
  begin
    Inc(FMismatchCount);
    Exit;
  end;

  NowT := ReadTicks;

  { Fast path: properly nested LIFO exit }
  if FStack[FStackDepth - 1].ZoneId = ZoneId then
  begin
    Dec(FStackDepth);
    CloseStackIndex(FStackDepth, NowT);
    Exit;
  end;

  { Recovery path: search downward for matching ZoneId }
  MatchIdx := -1;
  for I := FStackDepth - 2 downto 0 do
  begin
    if FStack[I].ZoneId = ZoneId then
    begin
      MatchIdx := I;
      Break;
    end;
  end;

  if MatchIdx < 0 then
  begin
    Inc(FMismatchCount);
    Exit;
  end;

  { Unwind leaked inner zones above MatchIdx safely }
  while FStackDepth - 1 > MatchIdx do
  begin
    Dec(FStackDepth);
    Inc(FMismatchCount);
    CloseStackIndex(FStackDepth, NowT);
  end;
  Dec(FStackDepth);
  CloseStackIndex(FStackDepth, NowT);
end;

procedure TPerfProfiler.BeginZoneNamed(const AName: string);
var
  ZoneId: Integer;
begin
  if not FEnabled then
    Exit;
  ZoneId := FindZoneByName(AName);
  if ZoneId < 0 then
    ZoneId := RegisterCustomZone(AName, 'custom');
  if ZoneId >= 0 then
    BeginZone(ZoneId);
end;

procedure TPerfProfiler.EndZoneNamed(const AName: string);
var
  ZoneId: Integer;
begin
  if not FEnabled then
    Exit;
  ZoneId := FindZoneByName(AName);
  if ZoneId >= 0 then
    EndZone(ZoneId);
end;

procedure TPerfProfiler.RecordCounter(CounterId: Integer; Value: Double);
var
  NowT: Int64;
  Slot: Integer;
  Seq: Int64;
begin
  if not FEnabled then
    Exit;
  if (CounterId < 0) or (CounterId >= FRegisteredCounterCount) or
     (not FCounters[CounterId].Used) then
    Exit;

  FCounters[CounterId].LastValue := Value;
  if not FCounters[CounterId].HasSamples then
  begin
    FCounters[CounterId].HasSamples := True;
    FCounters[CounterId].MinValue := Value;
    FCounters[CounterId].MaxValue := Value;
  end
  else
  begin
    if Value < FCounters[CounterId].MinValue then
      FCounters[CounterId].MinValue := Value;
    if Value > FCounters[CounterId].MaxValue then
      FCounters[CounterId].MaxValue := Value;
  end;
  FCounters[CounterId].SumValue := FCounters[CounterId].SumValue + Value;
  Inc(FCounters[CounterId].SampleCount);

  if FTraceCaptureEnabled then
  begin
    NowT := ReadTicks;
    Slot := ReserveTraceSlot(SmallInt(CounterId), NowT, 0, EVENT_KIND_COUNTER,
      FMainThreadId, Seq);
    if Slot >= 0 then
    begin
      FTraceEvents[Slot].CounterValue := Value;
      FTraceEvents[Slot].Completed := 1;
    end;
  end;
end;

procedure TPerfProfiler.RecordInstantZone(ZoneId: Integer);
var
  NowT: Int64;
  Slot: Integer;
  Seq: Int64;
begin
  if not FEnabled then
    Exit;
  if (ZoneId < 0) or (ZoneId >= FRegisteredZoneCount) or (not FZones[ZoneId].Used) then
    Exit;
  if not FTraceCaptureEnabled then
    Exit;

  NowT := ReadTicks;
  Slot := ReserveTraceSlot(SmallInt(ZoneId), NowT, Byte(FStackDepth),
    EVENT_KIND_INSTANT, FMainThreadId, Seq);
  if Slot >= 0 then
    FTraceEvents[Slot].Completed := 1;
end;

procedure TPerfProfiler.RecordExternalZoneSpan(ZoneId: Integer;
  StartTick, DurationTicks: Int64; ThreadId: DWORD);
var
  Slot: Integer;
  Seq: Int64;
begin
  if not FEnabled then
    Exit;
  if (ZoneId < 0) or (ZoneId >= FRegisteredZoneCount) or (not FZones[ZoneId].Used) then
    Exit;
  if DurationTicks < 0 then
    DurationTicks := 0;
  if ThreadId = 0 then
    ThreadId := GetCurrentThreadId;

  EnterCriticalSection(FLock);
  try
    if FTraceCaptureEnabled then
    begin
      Slot := ReserveTraceSlot(SmallInt(ZoneId), StartTick, 0, EVENT_KIND_COMPLETE,
        ThreadId, Seq);
      if Slot >= 0 then
      begin
        FTraceEvents[Slot].DurationTicks := DurationTicks;
        FTraceEvents[Slot].SelfTicks := DurationTicks;
        FTraceEvents[Slot].Completed := 1;
      end;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

procedure TPerfProfiler.EndFrame;
var
  EndTick, FrameTicks, OldFrameTicks: Int64;
  FrameMs, PrevAvgMs, ZoneAvgTicks: Double;
  I, WritePos, HistIdx: Integer;
  IncT, SelfT: Int64;
  CallC: Integer;
begin
  if (not FEnabled) or (not FInFrame) then
    Exit;

  EndTick := ReadTicks;

  { Auto-close any unclosed zones so profiling stays resilient }
  while FStackDepth > 0 do
  begin
    Dec(FStackDepth);
    Inc(FAutoClosedZonesCount);
    CloseStackIndex(FStackDepth, EndTick);
  end;

  FrameTicks := EndTick - FFrameStartTick;
  if FrameTicks < 0 then
    FrameTicks := 0;

  { Complete root Frame trace event }
  if (FFrameTraceSlot >= 0) and (FFrameTraceSlot < FTraceCapacity) and
     (FTraceEvents[FFrameTraceSlot].Seq = FFrameTraceSeq) then
  begin
    FTraceEvents[FFrameTraceSlot].DurationTicks := FrameTicks;
    FTraceEvents[FFrameTraceSlot].SelfTicks := FrameTicks;
    FTraceEvents[FFrameTraceSlot].Completed := 1;
  end;

  FrameMs := TicksToMs(FrameTicks);
  if FFrameSampleCount > 0 then
    PrevAvgMs := TicksToMs(FFrameTicksSum) / FFrameSampleCount
  else
    PrevAvgMs := FFrameBudgetMs;

  if (FFrameBudgetMs > 0.0) and (FrameMs > FFrameBudgetMs) then
    Inc(FOverBudgetFrames);

  if (FFrameSampleCount >= 8) and (FSpikeMultiplier > 1.0) and
     (PrevAvgMs > 0.0) and (FrameMs > PrevAvgMs * FSpikeMultiplier) then
    Inc(FSpikeFrames);

  WritePos := FFrameWritePos;
  if FFrameSampleCount >= FFrameCapacity then
  begin
    OldFrameTicks := FFrameTicks[WritePos];
    Dec(FFrameTicksSum, OldFrameTicks);
  end
  else
    Inc(FFrameSampleCount);

  FFrameTicks[WritePos] := FrameTicks;
  Inc(FFrameTicksSum, FrameTicks);
  FLastFrameTicks := FrameTicks;
  Inc(FTotalFrames);

  { Commit per-zone rolling ring buffers with O(1) exact Int64 sum updates }
  for I := 0 to FRegisteredZoneCount - 1 do
  begin
    HistIdx := I * FFrameCapacity + WritePos;
    IncT := FZones[I].FrameInclusiveTicks;
    SelfT := FZones[I].FrameSelfTicks;
    CallC := FZones[I].FrameCallCount;

    if FTotalFrames > FFrameCapacity then
    begin
      FZones[I].RollingIncSum := FZones[I].RollingIncSum - FZoneIncHistory[HistIdx];
      FZones[I].RollingSelfSum := FZones[I].RollingSelfSum - FZoneSelfHistory[HistIdx];
      FZones[I].RollingCallSum := FZones[I].RollingCallSum - FZoneCallHistory[HistIdx];
    end;

    { Detect per-zone spike before folding into running sum }
    if (FFrameSampleCount >= 8) and (IncT > 0) and (FZones[I].RollingIncSum > 0) then
    begin
      ZoneAvgTicks := FZones[I].RollingIncSum / FFrameSampleCount;
      if (FSpikeMultiplier > 1.0) and (IncT > ZoneAvgTicks * FSpikeMultiplier) then
        FZones[I].SpikeCount := FZones[I].SpikeCount + 1;
    end;

    FZoneIncHistory[HistIdx] := IncT;
    FZoneSelfHistory[HistIdx] := SelfT;
    FZoneCallHistory[HistIdx] := CallC;

    FZones[I].RollingIncSum := FZones[I].RollingIncSum + IncT;
    FZones[I].RollingSelfSum := FZones[I].RollingSelfSum + SelfT;
    FZones[I].RollingCallSum := FZones[I].RollingCallSum + CallC;

    FZones[I].LastInclusiveTicks := IncT;
    FZones[I].LastSelfTicks := SelfT;
    FZones[I].LastCallCount := CallC;

    if IncT > FZones[I].AllTimePeakIncTicks then
      FZones[I].AllTimePeakIncTicks := IncT;
    if SelfT > FZones[I].AllTimePeakSelfTicks then
      FZones[I].AllTimePeakSelfTicks := SelfT;
  end;

  Inc(FFrameWritePos);
  if FFrameWritePos >= FFrameCapacity then
    FFrameWritePos := 0;

  if FTraceCaptureEnabled then
    RecordFrameTimeCounterEvent(EndTick, FrameMs);

  FInFrame := False;
end;

procedure TPerfProfiler.SortScratchAscending(Count: Integer);
var
  StartIdx, EndIdx, Root, Child, SwapIdx: Integer;
  Tmp: Double;
begin
  { Iterative HeapSort: O(N log N) worst-case, zero recursion, zero allocation }
  if Count <= 1 then
    Exit;

  StartIdx := (Count - 2) div 2;
  while StartIdx >= 0 do
  begin
    Root := StartIdx;
    while (Root * 2 + 1) < Count do
    begin
      Child := Root * 2 + 1;
      SwapIdx := Root;
      if FSortScratch[SwapIdx] < FSortScratch[Child] then
        SwapIdx := Child;
      if (Child + 1 < Count) and (FSortScratch[SwapIdx] < FSortScratch[Child + 1]) then
        SwapIdx := Child + 1;
      if SwapIdx = Root then
        Break;
      Tmp := FSortScratch[Root];
      FSortScratch[Root] := FSortScratch[SwapIdx];
      FSortScratch[SwapIdx] := Tmp;
      Root := SwapIdx;
    end;
    Dec(StartIdx);
  end;

  EndIdx := Count - 1;
  while EndIdx > 0 do
  begin
    Tmp := FSortScratch[EndIdx];
    FSortScratch[EndIdx] := FSortScratch[0];
    FSortScratch[0] := Tmp;
    Dec(EndIdx);

    Root := 0;
    while (Root * 2 + 1) <= EndIdx do
    begin
      Child := Root * 2 + 1;
      SwapIdx := Root;
      if FSortScratch[SwapIdx] < FSortScratch[Child] then
        SwapIdx := Child;
      if (Child + 1 <= EndIdx) and (FSortScratch[SwapIdx] < FSortScratch[Child + 1]) then
        SwapIdx := Child + 1;
      if SwapIdx = Root then
        Break;
      Tmp := FSortScratch[Root];
      FSortScratch[Root] := FSortScratch[SwapIdx];
      FSortScratch[SwapIdx] := Tmp;
      Root := SwapIdx;
    end;
  end;
end;

function TPerfProfiler.ComputePercentileFromScratch(Count: Integer; P: Double): Double;
var
  Pos, Frac: Double;
  LoIdx, HiIdx: Integer;
begin
  if Count <= 0 then
  begin
    Result := 0.0;
    Exit;
  end;
  if Count = 1 then
  begin
    Result := FSortScratch[0];
    Exit;
  end;

  if P < 0.0 then
    P := 0.0
  else if P > 1.0 then
    P := 1.0;

  Pos := P * (Count - 1);
  LoIdx := Trunc(Pos);
  if LoIdx < 0 then
    LoIdx := 0
  else if LoIdx >= Count then
    LoIdx := Count - 1;

  HiIdx := LoIdx + 1;
  if HiIdx >= Count then
    HiIdx := Count - 1;

  Frac := Pos - LoIdx;
  Result := FSortScratch[LoIdx] + (FSortScratch[HiIdx] - FSortScratch[LoIdx]) * Frac;
end;

function TPerfProfiler.GetFrameStats: TPerfFrameStats;
var
  I, N: Integer;
begin
  Result.TotalFrames := FTotalFrames;
  Result.SampleCount := FFrameSampleCount;
  Result.FrameCapacity := FFrameCapacity;
  Result.LastFrameMs := TicksToMs(FLastFrameTicks);
  Result.AvgFrameMs := 0.0;
  Result.MinFrameMs := 0.0;
  Result.MaxFrameMs := 0.0;
  Result.P50Ms := 0.0;
  Result.P95Ms := 0.0;
  Result.P99Ms := 0.0;
  Result.P999Ms := 0.0;
  Result.AvgFPS := 0.0;
  Result.MinFPS := 0.0;
  Result.MaxFPS := 0.0;
  Result.OnePercentLowFPS := 0.0;
  Result.PointOnePercentLowFPS := 0.0;
  Result.BudgetMs := FFrameBudgetMs;
  Result.OverBudgetFrames := FOverBudgetFrames;
  Result.SpikeFrames := FSpikeFrames;
  Result.TraceEventsStored := FTraceCount;
  Result.TraceCapacity := FTraceCapacity;
  Result.TraceEventsTotal := FTraceNextSeq - 1;
  Result.MismatchCount := FMismatchCount;
  Result.AutoClosedZonesCount := FAutoClosedZonesCount;
  Result.StackOverflowCount := FStackOverflowCount;

  N := FFrameSampleCount;
  if N <= 0 then
    Exit;

  for I := 0 to N - 1 do
    FSortScratch[I] := TicksToMs(FFrameTicks[I]);

  SortScratchAscending(N);

  Result.AvgFrameMs := TicksToMs(FFrameTicksSum) / N;
  Result.MinFrameMs := FSortScratch[0];
  Result.MaxFrameMs := FSortScratch[N - 1];
  Result.P50Ms := ComputePercentileFromScratch(N, 0.50);
  Result.P95Ms := ComputePercentileFromScratch(N, 0.95);
  Result.P99Ms := ComputePercentileFromScratch(N, 0.99);
  Result.P999Ms := ComputePercentileFromScratch(N, 0.999);

  if Result.AvgFrameMs > 0.000001 then
    Result.AvgFPS := 1000.0 / Result.AvgFrameMs;
  if Result.MaxFrameMs > 0.000001 then
    Result.MinFPS := 1000.0 / Result.MaxFrameMs;
  if Result.MinFrameMs > 0.000001 then
    Result.MaxFPS := 1000.0 / Result.MinFrameMs;
  if Result.P99Ms > 0.000001 then
    Result.OnePercentLowFPS := 1000.0 / Result.P99Ms;
  if Result.P999Ms > 0.000001 then
    Result.PointOnePercentLowFPS := 1000.0 / Result.P999Ms;
end;

function TPerfProfiler.BuildZoneStatsInternal(ZoneId: Integer;
  AvgFrameMs: Double): TPerfZoneStats;
var
  I, N, BaseIdx: Integer;
  PeakIncTicks, PeakSelfTicks, Val: Int64;
begin
  Result.ZoneId := ZoneId;
  Result.Name := string(FZones[ZoneId].Name);
  Result.Category := string(FZones[ZoneId].Category);
  Result.ParentZoneId := FZones[ZoneId].ParentZoneId;
  Result.Depth := FZones[ZoneId].Depth;
  Result.Active := FZones[ZoneId].HasSamples;
  Result.LastInclusiveMs := TicksToMs(FZones[ZoneId].LastInclusiveTicks);
  Result.LastSelfMs := TicksToMs(FZones[ZoneId].LastSelfTicks);
  Result.AvgInclusiveMs := 0.0;
  Result.AvgSelfMs := 0.0;
  Result.PeakInclusiveMs := 0.0;
  Result.PeakSelfMs := 0.0;
  Result.AllTimePeakInclusiveMs := TicksToMs(FZones[ZoneId].AllTimePeakIncTicks);
  Result.AllTimePeakSelfMs := TicksToMs(FZones[ZoneId].AllTimePeakSelfTicks);
  Result.PercentOfFrame := 0.0;
  Result.SelfPercentOfFrame := 0.0;
  Result.LastCallCount := FZones[ZoneId].LastCallCount;
  Result.AvgCallCount := 0.0;
  Result.TotalCalls := FZones[ZoneId].TotalCalls;
  Result.SpikeCount := FZones[ZoneId].SpikeCount;

  N := FFrameSampleCount;
  if N <= 0 then
    Exit;

  Result.AvgInclusiveMs := TicksToMs(FZones[ZoneId].RollingIncSum) / N;
  Result.AvgSelfMs := TicksToMs(FZones[ZoneId].RollingSelfSum) / N;
  Result.AvgCallCount := FZones[ZoneId].RollingCallSum / N;

  BaseIdx := ZoneId * FFrameCapacity;
  PeakIncTicks := 0;
  PeakSelfTicks := 0;
  for I := 0 to N - 1 do
  begin
    Val := FZoneIncHistory[BaseIdx + I];
    if Val > PeakIncTicks then
      PeakIncTicks := Val;
    Val := FZoneSelfHistory[BaseIdx + I];
    if Val > PeakSelfTicks then
      PeakSelfTicks := Val;
  end;

  Result.PeakInclusiveMs := TicksToMs(PeakIncTicks);
  Result.PeakSelfMs := TicksToMs(PeakSelfTicks);

  if AvgFrameMs > 0.000001 then
  begin
    Result.PercentOfFrame := (Result.AvgInclusiveMs / AvgFrameMs) * 100.0;
    Result.SelfPercentOfFrame := (Result.AvgSelfMs / AvgFrameMs) * 100.0;
  end;
end;

function TPerfProfiler.GetZoneStats(ZoneId: Integer; out Stats: TPerfZoneStats): Boolean;
var
  AvgFrameMs: Double;
begin
  Result := False;
  Stats.ZoneId := PERF_ZONE_INVALID;
  Stats.Name := '';
  Stats.Category := '';
  Stats.ParentZoneId := -1;
  Stats.Depth := 0;
  Stats.Active := False;
  Stats.LastInclusiveMs := 0.0;
  Stats.LastSelfMs := 0.0;
  Stats.AvgInclusiveMs := 0.0;
  Stats.AvgSelfMs := 0.0;
  Stats.PeakInclusiveMs := 0.0;
  Stats.PeakSelfMs := 0.0;
  Stats.AllTimePeakInclusiveMs := 0.0;
  Stats.AllTimePeakSelfMs := 0.0;
  Stats.PercentOfFrame := 0.0;
  Stats.SelfPercentOfFrame := 0.0;
  Stats.LastCallCount := 0;
  Stats.AvgCallCount := 0.0;
  Stats.TotalCalls := 0;
  Stats.SpikeCount := 0;

  if (ZoneId < 0) or (ZoneId >= FRegisteredZoneCount) or (not FZones[ZoneId].Used) then
    Exit;

  if FFrameSampleCount > 0 then
    AvgFrameMs := TicksToMs(FFrameTicksSum) / FFrameSampleCount
  else
    AvgFrameMs := 0.0;

  Stats := BuildZoneStatsInternal(ZoneId, AvgFrameMs);
  Result := True;
end;

function TPerfProfiler.GetAllZoneStats(IncludeUnused: Boolean): TPerfZoneStatsArray;
var
  I, OutCount: Integer;
  AvgFrameMs: Double;
begin
  if FFrameSampleCount > 0 then
    AvgFrameMs := TicksToMs(FFrameTicksSum) / FFrameSampleCount
  else
    AvgFrameMs := 0.0;

  Result := nil;
  SetLength(Result, FRegisteredZoneCount);
  OutCount := 0;
  for I := 0 to FRegisteredZoneCount - 1 do
  begin
    if FZones[I].Used and (IncludeUnused or FZones[I].HasSamples) then
    begin
      Result[OutCount] := BuildZoneStatsInternal(I, AvgFrameMs);
      Inc(OutCount);
    end;
  end;
  SetLength(Result, OutCount);
end;

function TPerfProfiler.GetCounterStats(CounterId: Integer;
  out Stats: TPerfCounterStats): Boolean;
begin
  Result := False;
  Stats.CounterId := -1;
  Stats.Name := '';
  Stats.Active := False;
  Stats.LastValue := 0.0;
  Stats.MinValue := 0.0;
  Stats.MaxValue := 0.0;
  Stats.AvgValue := 0.0;
  Stats.SampleCount := 0;

  if (CounterId < 0) or (CounterId >= FRegisteredCounterCount) or
     (not FCounters[CounterId].Used) then
    Exit;

  Stats.CounterId := CounterId;
  Stats.Name := string(FCounters[CounterId].Name);
  Stats.Active := FCounters[CounterId].HasSamples;
  Stats.LastValue := FCounters[CounterId].LastValue;
  Stats.MinValue := FCounters[CounterId].MinValue;
  Stats.MaxValue := FCounters[CounterId].MaxValue;
  Stats.SampleCount := FCounters[CounterId].SampleCount;
  if FCounters[CounterId].SampleCount > 0 then
    Stats.AvgValue := FCounters[CounterId].SumValue / FCounters[CounterId].SampleCount;
  Result := True;
end;

procedure TPerfProfiler.AppendZoneHierarchyToHud(var Lines: string;
  const AllZones: TPerfZoneStatsArray; var Emitted: array of Boolean;
  ParentId, IndentLevel, MaxZones: Integer; var EmittedCount: Integer;
  ShowAsciiBars: Boolean);
var
  Children: array of Integer;
  ChildCount, I, J, TmpIdx, ZIdx: Integer;
  DisplayName, Line: string;
begin
  if (EmittedCount >= MaxZones) or (IndentLevel > 8) then
    Exit;

  SetLength(Children, Length(AllZones));
  ChildCount := 0;
  for I := 0 to Length(AllZones) - 1 do
  begin
    if (not Emitted[I]) and (AllZones[I].ParentZoneId = ParentId) then
    begin
      Children[ChildCount] := I;
      Inc(ChildCount);
    end;
  end;

  { Sort siblings descending by AvgInclusiveMs }
  for I := 0 to ChildCount - 2 do
  begin
    for J := I + 1 to ChildCount - 1 do
    begin
      if AllZones[Children[J]].AvgInclusiveMs > AllZones[Children[I]].AvgInclusiveMs then
      begin
        TmpIdx := Children[I];
        Children[I] := Children[J];
        Children[J] := TmpIdx;
      end;
    end;
  end;

  for I := 0 to ChildCount - 1 do
  begin
    if EmittedCount >= MaxZones then
      Exit;
    ZIdx := Children[I];
    Emitted[ZIdx] := True;
    Inc(EmittedCount);

    DisplayName := StringOfChar(' ', IndentLevel * 2) + AllZones[ZIdx].Name;
    DisplayName := PadRight(TruncateRight(DisplayName, 20), 20);

    Line := DisplayName + ' ' +
      PadLeft(FormatFixed(AllZones[ZIdx].AvgInclusiveMs, 2), 7) + ' ' +
      PadLeft(FormatFixed(AllZones[ZIdx].AvgSelfMs, 2), 8) + ' ' +
      PadLeft(FormatFixed(AllZones[ZIdx].PeakInclusiveMs, 2), 8) + ' ' +
      PadLeft(FormatFixed(AllZones[ZIdx].PercentOfFrame, 1) + '%', 6) + ' ' +
      PadLeft(FormatFixed(AllZones[ZIdx].AvgCallCount, 1), 6);

    if ShowAsciiBars then
      Line := Line + '  ' + BuildAsciiBar(AllZones[ZIdx].PercentOfFrame, 16);

    Lines := Lines + Line + sLineBreak;

    AppendZoneHierarchyToHud(Lines, AllZones, Emitted, AllZones[ZIdx].ZoneId,
      IndentLevel + 1, MaxZones, EmittedCount, ShowAsciiBars);
  end;
end;

function TPerfProfiler.FormatHudOverlay: string;
begin
  Result := FormatHudOverlay(24, True);
end;

function TPerfProfiler.FormatHudOverlay(MaxZones: Integer;
  ShowAsciiBars: Boolean): string;
var
  FS: TPerfFrameStats;
  AllZones: TPerfZoneStatsArray;
  Emitted: array of Boolean;
  EmittedCount, I: Integer;
  CounterLine, Line: string;
begin
  if MaxZones < 1 then
    MaxZones := 1;

  FS := GetFrameStats;
  Result :=
    '=== COSSACKS 3 PERF PROFILER (' + PERF_PROFILER_ARCH + ') ===' + sLineBreak +
    'FPS : ' + PadLeft(FormatFixed(FS.AvgFPS, 1), 6) + ' avg | ' +
      '1% low: ' + PadLeft(FormatFixed(FS.OnePercentLowFPS, 1), 6) + ' | ' +
      '0.1% low: ' + PadLeft(FormatFixed(FS.PointOnePercentLowFPS, 1), 6) + ' | ' +
      'min: ' + PadLeft(FormatFixed(FS.MinFPS, 1), 6) + ' | ' +
      'max: ' + PadLeft(FormatFixed(FS.MaxFPS, 1), 6) + sLineBreak +
    'MS  : ' + PadLeft(FormatFixed(FS.AvgFrameMs, 2), 6) + ' avg | ' +
      'last: ' + PadLeft(FormatFixed(FS.LastFrameMs, 2), 6) + ' | ' +
      'p99: ' + PadLeft(FormatFixed(FS.P99Ms, 2), 6) + ' | ' +
      'p99.9: ' + PadLeft(FormatFixed(FS.P999Ms, 2), 6) + ' | ' +
      'max: ' + PadLeft(FormatFixed(FS.MaxFrameMs, 2), 6) + sLineBreak +
    'FRM : ' + IntToStr(FS.SampleCount) + '/' + IntToStr(FS.FrameCapacity) +
      ' (total ' + IntToStr(FS.TotalFrames) + ') | ' +
      'budget: ' + FormatFixed(FS.BudgetMs, 2) + 'ms | ' +
      'spikes: ' + IntToStr(FS.SpikeFrames) + ' | ' +
      'trace: ' + IntToStr(FS.TraceEventsStored) + '/' + IntToStr(FS.TraceCapacity) +
      sLineBreak;

  CounterLine := '';
  for I := 0 to FRegisteredCounterCount - 1 do
  begin
    if FCounters[I].Used and FCounters[I].HasSamples then
    begin
      if CounterLine <> '' then
        CounterLine := CounterLine + ' | ';
      CounterLine := CounterLine + string(FCounters[I].Name) + ': ' +
        FormatFixed(FCounters[I].LastValue, 1);
    end;
  end;
  if CounterLine <> '' then
    Result := Result + 'CNT : ' + CounterLine + sLineBreak;

  if ShowAsciiBars then
    Result := Result +
      '---------------------------------------------------------------------------' + sLineBreak +
      'ZONE                  AVG ms  SELF ms  PEAK ms   %FRM  CALLS  LOAD' + sLineBreak
  else
    Result := Result +
      '---------------------------------------------------------' + sLineBreak +
      'ZONE                  AVG ms  SELF ms  PEAK ms   %FRM  CALLS' + sLineBreak;

  AllZones := GetAllZoneStats(False);
  if Length(AllZones) = 0 then
  begin
    Result := Result + '(no active zones recorded)' + sLineBreak;
    Exit;
  end;

  SetLength(Emitted, Length(AllZones));
  for I := 0 to Length(Emitted) - 1 do
    Emitted[I] := False;

  EmittedCount := 0;
  AppendZoneHierarchyToHud(Result, AllZones, Emitted, -1, 0, MaxZones,
    EmittedCount, ShowAsciiBars);

  { Append any remaining zones (e.g. non-root orphans) }
  for I := 0 to Length(AllZones) - 1 do
  begin
    if EmittedCount >= MaxZones then
      Break;
    if not Emitted[I] then
    begin
      Emitted[I] := True;
      Inc(EmittedCount);
      Line := PadRight(TruncateRight(AllZones[I].Name, 20), 20) + ' ' +
        PadLeft(FormatFixed(AllZones[I].AvgInclusiveMs, 2), 7) + ' ' +
        PadLeft(FormatFixed(AllZones[I].AvgSelfMs, 2), 8) + ' ' +
        PadLeft(FormatFixed(AllZones[I].PeakInclusiveMs, 2), 8) + ' ' +
        PadLeft(FormatFixed(AllZones[I].PercentOfFrame, 1) + '%', 6) + ' ' +
        PadLeft(FormatFixed(AllZones[I].AvgCallCount, 1), 6);
      if ShowAsciiBars then
        Line := Line + '  ' + BuildAsciiBar(AllZones[I].PercentOfFrame, 16);
      Result := Result + Line + sLineBreak;
    end;
  end;
end;

function TPerfProfiler.FormatCompactHudLine: string;
var
  FS: TPerfFrameStats;
  AllZones: TPerfZoneStatsArray;
  I, BestIdx: Integer;
begin
  FS := GetFrameStats;
  Result := 'FPS: ' + FormatFixed(FS.AvgFPS, 1) +
    ' (1%: ' + FormatFixed(FS.OnePercentLowFPS, 1) +
    ' / 0.1%: ' + FormatFixed(FS.PointOnePercentLowFPS, 1) + ')' +
    ' | Frame: ' + FormatFixed(FS.AvgFrameMs, 2) + 'ms' +
    ' (p99: ' + FormatFixed(FS.P99Ms, 2) + 'ms)';

  AllZones := GetAllZoneStats(False);
  BestIdx := -1;
  for I := 0 to Length(AllZones) - 1 do
  begin
    if (BestIdx < 0) or (AllZones[I].AvgSelfMs > AllZones[BestIdx].AvgSelfMs) then
      BestIdx := I;
  end;
  if BestIdx >= 0 then
    Result := Result + ' | Hot: ' + AllZones[BestIdx].Name + ' ' +
      FormatFixed(AllZones[BestIdx].AvgSelfMs, 2) + 'ms';
end;

function TPerfProfiler.ExportChromeTraceToStream(Stream: TStream): Boolean;
var
  Writer: TJsonStreamWriter;
  FS: TPerfFrameStats;
  StartIdx, I, Idx, ExportedCount: Integer;
  OriginTick: Int64;
  HasOrigin: Boolean;
  Ev: TPerfTraceEvent;
  TsUs, DurUs, SelfUs, EvFps: Double;
  EvName, EvCat: string;
begin
  Result := False;
  if Stream = nil then
    Exit;

  EnterCriticalSection(FLock);
  try
    FS := GetFrameStats;

    { Determine chronological start index in ring buffer }
    if FTraceCount < FTraceCapacity then
      StartIdx := 0
    else
      StartIdx := FTraceWritePos;

    { Find earliest StartTick so Perfetto timeline begins cleanly at ts = 0.000 }
    HasOrigin := False;
    OriginTick := 0;
    for I := 0 to FTraceCount - 1 do
    begin
      Idx := StartIdx + I;
      if Idx >= FTraceCapacity then
        Dec(Idx, FTraceCapacity);
      if FTraceEvents[Idx].Completed = 1 then
      begin
        if (not HasOrigin) or (FTraceEvents[Idx].StartTick < OriginTick) then
        begin
          OriginTick := FTraceEvents[Idx].StartTick;
          HasOrigin := True;
        end;
      end;
    end;

    Writer := TJsonStreamWriter.Create(Stream);
    try
      Writer.WriteRaw('{"traceEvents":[' + sLineBreak);
      ExportedCount := 0;

      { Process & main thread metadata events for Perfetto track labels }
      Writer.WriteRaw('{"name":"process_name","ph":"M","pid":' +
        IntToStr(FProcessId) + ',"tid":0,"args":{"name":');
      Writer.WriteJsonString(FProcessName);
      Writer.WriteRaw('}}');

      Writer.WriteRaw(',' + sLineBreak + '{"name":"thread_name","ph":"M","pid":' +
        IntToStr(FProcessId) + ',"tid":' + IntToStr(FMainThreadId) +
        ',"args":{"name":');
      Writer.WriteJsonString(FMainThreadName);
      Writer.WriteRaw('}}');

      for I := 0 to FTraceCount - 1 do
      begin
        Idx := StartIdx + I;
        if Idx >= FTraceCapacity then
          Dec(Idx, FTraceCapacity);
        Ev := FTraceEvents[Idx];
        if Ev.Completed <> 1 then
          Continue;

        TsUs := TicksToUs(Ev.StartTick - OriginTick);
        if TsUs < 0.0 then
          TsUs := 0.0;

        case Ev.EventKind of
          EVENT_KIND_COMPLETE:
            begin
              DurUs := TicksToUs(Ev.DurationTicks);
              if DurUs < 0.0 then
                DurUs := 0.0;
              SelfUs := TicksToUs(Ev.SelfTicks);
              if SelfUs < 0.0 then
                SelfUs := 0.0;

              EvName := GetZoneName(Ev.ZoneId);
              EvCat := GetZoneCategory(Ev.ZoneId);

              Writer.WriteRaw(',' + sLineBreak + '{"name":');
              Writer.WriteJsonString(EvName);
              Writer.WriteRaw(',"cat":');
              Writer.WriteJsonString(EvCat);
              Writer.WriteRaw(',"ph":"X","ts":' + FormatFixed(TsUs, 3) +
                ',"dur":' + FormatFixed(DurUs, 3) +
                ',"pid":' + IntToStr(FProcessId) +
                ',"tid":' + IntToStr(Ev.ThreadId) +
                ',"args":{"frame":' + IntToStr(Ev.FrameIndex) +
                ',"depth":' + IntToStr(Ev.Depth) +
                ',"self_us":' + FormatFixed(SelfUs, 3) + '}}');
              Inc(ExportedCount);
            end;

          EVENT_KIND_INSTANT:
            begin
              EvName := GetZoneName(Ev.ZoneId);
              EvCat := GetZoneCategory(Ev.ZoneId);
              Writer.WriteRaw(',' + sLineBreak + '{"name":');
              Writer.WriteJsonString(EvName);
              Writer.WriteRaw(',"cat":');
              Writer.WriteJsonString(EvCat);
              Writer.WriteRaw(',"ph":"i","s":"t","ts":' + FormatFixed(TsUs, 3) +
                ',"pid":' + IntToStr(FProcessId) +
                ',"tid":' + IntToStr(Ev.ThreadId) +
                ',"args":{"frame":' + IntToStr(Ev.FrameIndex) + '}}');
              Inc(ExportedCount);
            end;

          EVENT_KIND_COUNTER:
            begin
              if Ev.ZoneId = FRAME_TIME_COUNTER_ID then
              begin
                if Ev.CounterValue > 0.000001 then
                  EvFps := 1000.0 / Ev.CounterValue
                else
                  EvFps := 0.0;
                Writer.WriteRaw(',' + sLineBreak +
                  '{"name":"FrameTime","cat":"telemetry","ph":"C","ts":' +
                  FormatFixed(TsUs, 3) +
                  ',"pid":' + IntToStr(FProcessId) +
                  ',"tid":' + IntToStr(Ev.ThreadId) +
                  ',"args":{"frame_ms":' + FormatFixed(Ev.CounterValue, 3) +
                  ',"fps":' + FormatFixed(EvFps, 2) + '}}');
                Inc(ExportedCount);
              end
              else if (Ev.ZoneId >= 0) and (Ev.ZoneId < FRegisteredCounterCount) and
                      FCounters[Ev.ZoneId].Used then
              begin
                Writer.WriteRaw(',' + sLineBreak + '{"name":');
                Writer.WriteJsonString(string(FCounters[Ev.ZoneId].Name));
                Writer.WriteRaw(',"cat":"counter","ph":"C","ts":' +
                  FormatFixed(TsUs, 3) +
                  ',"pid":' + IntToStr(FProcessId) +
                  ',"tid":' + IntToStr(Ev.ThreadId) +
                  ',"args":{"value":' + FormatFixed(Ev.CounterValue, 3) + '}}');
                Inc(ExportedCount);
              end;
            end;
        end;
      end;

      Writer.WriteRaw(sLineBreak + '],' + sLineBreak +
        '"displayTimeUnit":"ms",' + sLineBreak +
        '"metadata":{' +
        '"profiler":"Cossacks 3 XPerfProfiler",' +
        '"version":"' + PERF_PROFILER_VERSION + '",' +
        '"arch":"' + PERF_PROFILER_ARCH + '",' +
        '"qpcFrequencyHz":' + IntToStr(FFrequency) + ',' +
        '"framesCaptured":' + IntToStr(FS.TotalFrames) + ',' +
        '"windowFrames":' + IntToStr(FS.SampleCount) + ',' +
        '"eventsExported":' + IntToStr(ExportedCount) + ',' +
        '"avgFps":' + FormatFixed(FS.AvgFPS, 2) + ',' +
        '"onePercentLowFps":' + FormatFixed(FS.OnePercentLowFPS, 2) + ',' +
        '"pointOnePercentLowFps":' + FormatFixed(FS.PointOnePercentLowFPS, 2) + ',' +
        '"p99Ms":' + FormatFixed(FS.P99Ms, 3) + ',' +
        '"p999Ms":' + FormatFixed(FS.P999Ms, 3) +
        '}}' + sLineBreak);
      Writer.Flush;
      Result := True;
    finally
      Writer.Free;
    end;
  finally
    LeaveCriticalSection(FLock);
  end;
end;

function TPerfProfiler.ExportChromeTrace(const FileName: string): Boolean;
var
  FS: TFileStream;
  DirPath: string;
begin
  Result := False;
  if FileName = '' then
    Exit;

  DirPath := ExtractFilePath(FileName);
  if (DirPath <> '') and (not DirectoryExists(DirPath)) then
    ForceDirectories(DirPath);

  try
    FS := TFileStream.Create(FileName, fmCreate);
    try
      Result := ExportChromeTraceToStream(FS);
    finally
      FS.Free;
    end;
  except
    Result := False;
  end;
end;

function TPerfProfiler.ExportChromeTraceToString: string;
var
  MS: TMemoryStream;
begin
  Result := '';
  MS := TMemoryStream.Create;
  try
    if ExportChromeTraceToStream(MS) and (MS.Size > 0) then
    begin
      SetLength(Result, MS.Size);
      MS.Position := 0;
      MS.ReadBuffer(Result[1], MS.Size);
    end;
  finally
    MS.Free;
  end;
end;

{------------------------------------------------------------------------------
  Global Singleton API
------------------------------------------------------------------------------}

function GlobalPerfProfiler: TPerfProfiler;
begin
  if GPerfProfiler = nil then
    GPerfProfiler := TPerfProfiler.Create;
  Result := GPerfProfiler;
end;

procedure BeginFrame;
begin
  GlobalPerfProfiler.BeginFrame;
end;

procedure EndFrame;
begin
  GlobalPerfProfiler.EndFrame;
end;

procedure BeginZone(ZoneId: Integer);
begin
  GlobalPerfProfiler.BeginZone(ZoneId);
end;

procedure EndZone(ZoneId: Integer);
begin
  GlobalPerfProfiler.EndZone(ZoneId);
end;

function RegisterCustomZone(const AName: string; const ACategory: string): Integer;
begin
  Result := GlobalPerfProfiler.RegisterCustomZone(AName, ACategory);
end;

procedure RecordPerfCounter(CounterId: Integer; Value: Double);
begin
  GlobalPerfProfiler.RecordCounter(CounterId, Value);
end;

function GetPerfFrameStats: TPerfFrameStats;
begin
  Result := GlobalPerfProfiler.GetFrameStats;
end;

function GetPerfZoneStats(ZoneId: Integer; out Stats: TPerfZoneStats): Boolean;
begin
  Result := GlobalPerfProfiler.GetZoneStats(ZoneId, Stats);
end;

function FormatHudOverlay: string;
begin
  Result := GlobalPerfProfiler.FormatHudOverlay;
end;

function FormatCompactHudLine: string;
begin
  Result := GlobalPerfProfiler.FormatCompactHudLine;
end;

function ExportChromeTrace(const FileName: string): Boolean;
begin
  Result := GlobalPerfProfiler.ExportChromeTrace(FileName);
end;

{------------------------------------------------------------------------------
  Built-In Self-Test & Chrome Trace JSON Structural Validator
------------------------------------------------------------------------------}

function ValidateJsonStructure(const JsonText: string; out ErrMsg: string): Boolean;
var
  I, Len, BraceDepth, BracketDepth: Integer;
  InString, Escaped: Boolean;
  Ch: AnsiChar;
begin
  Result := False;
  ErrMsg := '';
  Len := Length(JsonText);
  if Len < 2 then
  begin
    ErrMsg := 'JSON output is empty or too short';
    Exit;
  end;

  BraceDepth := 0;
  BracketDepth := 0;
  InString := False;
  Escaped := False;

  for I := 1 to Len do
  begin
    Ch := AnsiChar(JsonText[I]);
    if InString then
    begin
      if Escaped then
        Escaped := False
      else if Ch = '\' then
        Escaped := True
      else if Ch = '"' then
        InString := False
      else if Ord(Ch) < 32 then
      begin
        ErrMsg := 'Unescaped control character in JSON string at byte ' + IntToStr(I);
        Exit;
      end;
    end
    else
    begin
      case Ch of
        '"': InString := True;
        '{': Inc(BraceDepth);
        '}':
          begin
            Dec(BraceDepth);
            if BraceDepth < 0 then
            begin
              ErrMsg := 'Unmatched "}" at byte ' + IntToStr(I);
              Exit;
            end;
          end;
        '[': Inc(BracketDepth);
        ']':
          begin
            Dec(BracketDepth);
            if BracketDepth < 0 then
            begin
              ErrMsg := 'Unmatched "]" at byte ' + IntToStr(I);
              Exit;
            end;
          end;
      end;
    end;
  end;

  if InString then
  begin
    ErrMsg := 'Unterminated JSON string';
    Exit;
  end;
  if BraceDepth <> 0 then
  begin
    ErrMsg := 'Unbalanced braces: depth=' + IntToStr(BraceDepth);
    Exit;
  end;
  if BracketDepth <> 0 then
  begin
    ErrMsg := 'Unbalanced brackets: depth=' + IntToStr(BracketDepth);
    Exit;
  end;
  Result := True;
end;

function ApproxEqual(A, B, Tol: Double): Boolean;
begin
  Result := Abs(A - B) <= Tol;
end;

function RunPerfProfilerSelfTest(out Report: string): Boolean;
begin
  Result := RunPerfProfilerSelfTest('', Report);
end;

function RunPerfProfilerSelfTest(const TraceOutputPath: string;
  out Report: string): Boolean;
var
  P: TPerfProfiler;
  FS: TPerfFrameStats;
  ZS: TPerfZoneStats;
  CS: TPerfCounterStats;
  CustomFogZone, EscapedZone, UnitsCounter: Integer;
  I, PassCount, FailCount: Integer;
  FrameMs, ExpectedAvgMs, ExpectedP99, ExpectedP999: Double;
  HudText, CompactText, JsonText, JsonErr: string;
  ActualTracePath: string;
  TempBuf: array[0..MAX_PATH] of AnsiChar;
  TempDirLen: DWORD;
  FileStream: TFileStream;
  BenchStart, BenchEnd: Int64;
  NsPerPair: Double;
  DeleteTempAfter, GotStats, JsonOk: Boolean;

  procedure Check(Cond: Boolean; const LabelText: string);
  begin
    if Cond then
    begin
      Inc(PassCount);
      Report := Report + '  [PASS] ' + LabelText + sLineBreak;
    end
    else
    begin
      Inc(FailCount);
      Report := Report + '  [FAIL] ' + LabelText + sLineBreak;
    end;
  end;

begin
  PassCount := 0;
  FailCount := 0;
  Report := '=== XPerfProfiler Self-Test (' + PERF_PROFILER_ARCH + ') ===' + sLineBreak;

  P := TPerfProfiler.Create(PERF_DEFAULT_FRAME_HISTORY, PERF_DEFAULT_TRACE_CAPACITY);
  try
    { 1. Standard zones + custom zones + counters registration }
    Check(P.GetRegisteredZoneCount = PERF_STANDARD_ZONE_COUNT,
      'Standard Cossacks 3 zone count = 11');
    Check(P.GetZoneName(PERF_ZONE_RENDER) = 'Render', 'Zone 0 = Render');
    Check(P.GetZoneName(PERF_ZONE_PATHFIND) = 'Pathfind', 'Zone 4 = Pathfind');
    Check(P.GetZoneName(PERF_ZONE_SCRIPTVM) = 'ScriptVM', 'Zone 5 = ScriptVM');
    Check(P.GetZoneName(PERF_ZONE_PRESENT) = 'Present', 'Zone 10 = Present');

    CustomFogZone := P.RegisterCustomZone('CustomFogOfWar', 'render');
    EscapedZone := P.RegisterCustomZone('Battle "10k" \ Stress', 'custom');
    UnitsCounter := P.RegisterCounter('ActiveUnits');
    Check(CustomFogZone = PERF_STANDARD_ZONE_COUNT, 'CustomFogOfWar registered at ID 11');
    Check(P.RegisterCustomZone('CustomFogOfWar', 'render') = CustomFogZone,
      'Duplicate custom zone registration is idempotent');
    Check(EscapedZone = PERF_STANDARD_ZONE_COUNT + 1, 'Escaped custom zone registered');
    Check(UnitsCounter = 0, 'ActiveUnits counter registered');

    { 2. Deterministic synthetic clock: 1200 frames to test 1024-frame ring wrap-around }
    P.SetManualClockMode(True, 10000000);
    P.Reset;

    { First 176 frames: 50ms startup spikes (MUST be evicted after 1200 frames) }
    for I := 1 to 176 do
    begin
      P.BeginFrame;
      P.BeginZone(PERF_ZONE_RENDER);
      P.AdvanceManualMs(50.0);
      P.EndZone(PERF_ZONE_RENDER);
      P.EndFrame;
    end;

    { Next 1024 frames: exact known distribution
      - 1000 frames @ 10.0 ms
      -   13 frames @ 16.0 ms
      -    9 frames @ 20.0 ms
      -    1 frame  @ 30.0 ms
      -    1 frame  @ 40.0 ms }
    for I := 1 to 1024 do
    begin
      if I <= 1000 then
        FrameMs := 10.0
      else if I <= 1013 then
        FrameMs := 16.0
      else if I <= 1022 then
        FrameMs := 20.0
      else if I = 1023 then
        FrameMs := 30.0
      else
        FrameMs := 40.0;

      P.BeginFrame;

      { Nested Render hierarchy: 4.0ms total (Terrain 1.5 + Units 1.5 + Shadows 0.5 + Self 0.5) }
      P.BeginZone(PERF_ZONE_RENDER);
        P.AdvanceManualMs(0.5);
        P.BeginZone(PERF_ZONE_TERRAIN);
          P.AdvanceManualMs(1.5);
        P.EndZone(PERF_ZONE_TERRAIN);
        P.BeginZone(PERF_ZONE_UNITS);
          P.AdvanceManualMs(1.5);
        P.EndZone(PERF_ZONE_UNITS);
        P.BeginZone(PERF_ZONE_SHADOWS);
          P.AdvanceManualMs(0.5);
        P.EndZone(PERF_ZONE_SHADOWS);
      P.EndZone(PERF_ZONE_RENDER);

      { AI + nested recursive ScriptVM (1.0ms AI self + 1.0ms ScriptVM total via 2 recursive calls) }
      P.BeginZone(PERF_ZONE_AI);
        P.AdvanceManualMs(1.0);
        P.BeginZone(PERF_ZONE_SCRIPTVM);
          P.AdvanceManualMs(0.4);
          P.BeginZone(PERF_ZONE_SCRIPTVM);
            P.AdvanceManualMs(0.6);
          P.EndZone(PERF_ZONE_SCRIPTVM);
        P.EndZone(PERF_ZONE_SCRIPTVM);
      P.EndZone(PERF_ZONE_AI);

      { Pathfind absorbs any extra spike time above 10ms }
      P.BeginZone(PERF_ZONE_PATHFIND);
        P.AdvanceManualMs(2.0 + (FrameMs - 10.0));
      P.EndZone(PERF_ZONE_PATHFIND);

      { Remaining standard + custom zones total 2.0ms }
      P.BeginZone(PERF_ZONE_NETWORK);
        P.AdvanceManualMs(0.2);
      P.EndZone(PERF_ZONE_NETWORK);
      P.BeginZone(PERF_ZONE_AUDIO);
        P.AdvanceManualMs(0.3);
      P.EndZone(PERF_ZONE_AUDIO);
      P.BeginZone(PERF_ZONE_UI);
        P.AdvanceManualMs(0.5);
      P.EndZone(PERF_ZONE_UI);
      P.BeginZone(CustomFogZone);
        P.AdvanceManualMs(0.4);
      P.EndZone(CustomFogZone);
      P.BeginZone(EscapedZone);
        P.AdvanceManualMs(0.1);
      P.EndZone(EscapedZone);
      P.BeginZone(PERF_ZONE_PRESENT);
        P.AdvanceManualMs(0.5);
      P.EndZone(PERF_ZONE_PRESENT);

      if (I mod 64) = 0 then
        P.RecordCounter(UnitsCounter, 10000.0);

      P.EndFrame;
    end;

    { Inject one worker-thread external span (e.g. XPathfindMT worker) }
    P.RecordExternalZoneSpan(PERF_ZONE_PATHFIND, P.NowTicks - 25000, 12000, 99999);

    FS := P.GetFrameStats;
    ExpectedAvgMs := (1000 * 10.0 + 13 * 16.0 + 9 * 20.0 + 30.0 + 40.0) / 1024.0;
    ExpectedP99 := 16.0 + 0.77 * (20.0 - 16.0);    { 19.08 ms }
    ExpectedP999 := 20.0 + 0.977 * (30.0 - 20.0);  { 29.77 ms }

    Check(FS.TotalFrames = 1200, 'TotalFrames = 1200');
    Check(FS.SampleCount = 1024, 'Ring buffer SampleCount = 1024');
    Check(ApproxEqual(FS.MinFrameMs, 10.0, 0.01),
      'MinFrameMs = 10.00ms (got ' + FormatFixed(FS.MinFrameMs, 3) + ')');
    Check(ApproxEqual(FS.MaxFrameMs, 40.0, 0.01),
      'MaxFrameMs = 40.00ms, evicted 50ms frames (got ' + FormatFixed(FS.MaxFrameMs, 3) + ')');
    Check(ApproxEqual(FS.AvgFrameMs, ExpectedAvgMs, 0.01),
      'AvgFrameMs matches exact mean (got ' + FormatFixed(FS.AvgFrameMs, 3) + ')');
    Check(ApproxEqual(FS.AvgFPS, 1000.0 / ExpectedAvgMs, 0.05),
      'AvgFPS matches 1000/AvgFrameMs (got ' + FormatFixed(FS.AvgFPS, 2) + ')');
    Check(ApproxEqual(FS.MinFPS, 25.0, 0.05),
      'MinFPS = 25.0 (got ' + FormatFixed(FS.MinFPS, 2) + ')');
    Check(ApproxEqual(FS.MaxFPS, 100.0, 0.05),
      'MaxFPS = 100.0 (got ' + FormatFixed(FS.MaxFPS, 2) + ')');
    Check(ApproxEqual(FS.P99Ms, ExpectedP99, 0.02),
      'P99Ms = 19.08ms (got ' + FormatFixed(FS.P99Ms, 3) + ')');
    Check(ApproxEqual(FS.P999Ms, ExpectedP999, 0.02),
      'P999Ms = 29.77ms (got ' + FormatFixed(FS.P999Ms, 3) + ')');
    Check(ApproxEqual(FS.OnePercentLowFPS, 1000.0 / ExpectedP99, 0.1),
      '1% low FPS matches 1000/P99Ms (got ' + FormatFixed(FS.OnePercentLowFPS, 2) + ')');
    Check(ApproxEqual(FS.PointOnePercentLowFPS, 1000.0 / ExpectedP999, 0.1),
      '0.1% low FPS matches 1000/P999Ms (got ' + FormatFixed(FS.PointOnePercentLowFPS, 2) + ')');

    { 3. Verify hierarchical Inclusive vs Self time & recursion safety }
    GotStats := P.GetZoneStats(PERF_ZONE_RENDER, ZS);
    Check(GotStats and
          ApproxEqual(ZS.AvgInclusiveMs, 4.0, 0.01) and
          ApproxEqual(ZS.AvgSelfMs, 0.5, 0.01),
      'Render inclusive=4.00ms, self=0.50ms (got ' +
      FormatFixed(ZS.AvgInclusiveMs, 2) + '/' + FormatFixed(ZS.AvgSelfMs, 2) + ')');

    GotStats := P.GetZoneStats(PERF_ZONE_SCRIPTVM, ZS);
    Check(GotStats and
          ApproxEqual(ZS.AvgInclusiveMs, 1.0, 0.01) and
          ApproxEqual(ZS.AvgSelfMs, 1.0, 0.01) and
          ApproxEqual(ZS.AvgCallCount, 2.0, 0.01),
      'Recursive ScriptVM no double-count: inc=1.00ms, self=1.00ms, calls=2.0');

    GotStats := P.GetZoneStats(PERF_ZONE_PATHFIND, ZS);
    Check(GotStats and
          ApproxEqual(ZS.PeakInclusiveMs, 32.0, 0.01) and
          (ZS.SpikeCount > 0),
      'Pathfind rolling spike peak=32.00ms & SpikeCount>0 (got peak=' +
      FormatFixed(ZS.PeakInclusiveMs, 2) + ', spikes=' + IntToStr(ZS.SpikeCount) + ')');

    GotStats := P.GetCounterStats(UnitsCounter, CS);
    Check(GotStats and
          ApproxEqual(CS.LastValue, 10000.0, 0.01) and (CS.SampleCount = 16),
      'ActiveUnits counter tracked 16 samples @ 10000');

    { 4. Verify HUD overlay formatting }
    HudText := P.FormatHudOverlay;
    CompactText := P.FormatCompactHudLine;
    Check((Pos('COSSACKS 3 PERF PROFILER', HudText) > 0) and
          (Pos('1% low:', HudText) > 0) and
          (Pos('0.1% low:', HudText) > 0) and
          (Pos('Render', HudText) > 0) and
          (Pos('Pathfind', HudText) > 0) and
          (Pos('CustomFogOfWar', HudText) > 0),
      'FormatHudOverlay contains header, 1%/0.1% low, standard & custom zones');
    Check((Pos('FPS:', CompactText) > 0) and (Pos('Hot:', CompactText) > 0),
      'FormatCompactHudLine formatted cleanly');

    { 5. Real Chrome Trace JSON file export + structural validation }
    DeleteTempAfter := False;
    if TraceOutputPath <> '' then
      ActualTracePath := TraceOutputPath
    else
    begin
      TempDirLen := GetTempPathA(MAX_PATH, TempBuf);
      if TempDirLen > 0 then
        ActualTracePath := string(PAnsiChar(@TempBuf[0])) + 'xperfprofiler_selftest.json'
      else
        ActualTracePath := 'xperfprofiler_selftest.json';
      DeleteTempAfter := True;
    end;

    Check(P.ExportChromeTrace(ActualTracePath),
      'ExportChromeTrace wrote file: ' + ActualTracePath);

    JsonText := '';
    if FileExists(ActualTracePath) then
    begin
      FileStream := TFileStream.Create(ActualTracePath, fmOpenRead or fmShareDenyNone);
      try
        if FileStream.Size > 0 then
        begin
          SetLength(JsonText, FileStream.Size);
          FileStream.ReadBuffer(JsonText[1], FileStream.Size);
        end;
      finally
        FileStream.Free;
      end;
    end;

    JsonOk := ValidateJsonStructure(JsonText, JsonErr);
    Check(JsonOk,
      'Chrome Trace JSON syntax & balance valid' +
      ' (' + IntToStr(Length(JsonText)) + ' bytes' +
      Copy(': ' + JsonErr, 1, Ord(JsonErr <> '') * (Length(JsonErr) + 2)) + ')');

    Check((Pos('"traceEvents":[', JsonText) > 0) and
          (Pos('"ph":"M"', JsonText) > 0) and
          (Pos('"ph":"X"', JsonText) > 0) and
          (Pos('"ph":"C"', JsonText) > 0) and
          (Pos('"displayTimeUnit":"ms"', JsonText) > 0) and
          (Pos('"Battle \"10k\" \\ Stress"', JsonText) > 0) and
          (Pos('"tid":99999', JsonText) > 0),
      'Chrome Trace JSON contains M/X/C events, escaped custom zone, and worker tid');

    if DeleteTempAfter and FileExists(ActualTracePath) then
      DeleteFile(ActualTracePath);

    { 6. Resilience test: mismatched EndZone & leaked zone auto-closed by EndFrame }
    P.BeginFrame;
    P.BeginZone(PERF_ZONE_RENDER);
    P.BeginZone(PERF_ZONE_TERRAIN);
    P.EndZone(PERF_ZONE_RENDER);  { Intentionally mismatched: auto-unwinds Terrain }
    P.BeginZone(PERF_ZONE_UI);    { Intentionally leaked: auto-closed by EndFrame }
    P.EndFrame;
    FS := P.GetFrameStats;
    Check((FS.MismatchCount = 1) and (FS.AutoClosedZonesCount = 1),
      'Resilience: mismatched EndZone & leaked zone recovered cleanly');

    { 7. Live QPC overhead benchmark (real hardware QueryPerformanceCounter) }
    P.SetManualClockMode(False);
    P.Reset;
    P.TraceCaptureEnabled := True;

    BenchStart := P.NowTicks;
    P.BeginFrame;
    for I := 1 to 25000 do
    begin
      P.BeginZone(PERF_ZONE_UNITS);
      P.EndZone(PERF_ZONE_UNITS);
    end;
    P.EndFrame;
    BenchEnd := P.NowTicks;

    if P.QpcFrequency > 0 then
      NsPerPair := ((BenchEnd - BenchStart) * 1000000000.0) / (P.QpcFrequency * 25000.0)
    else
      NsPerPair := 0.0;

    FS := P.GetFrameStats;
    Check((FS.TotalFrames = 1) and (FS.LastFrameMs >= 0.0) and (P.QpcFrequency > 0),
      'Live QPC benchmark: 25,000 Begin/EndZone pairs = ' +
      FormatFixed(NsPerPair, 1) + ' ns/pair (QPC=' + IntToStr(P.QpcFrequency) + ' Hz)');
  finally
    P.Free;
  end;

  Result := (FailCount = 0);
  Report := Report +
    'Summary: ' + IntToStr(PassCount) + ' passed, ' + IntToStr(FailCount) + ' failed.' +
    sLineBreak;
end;

initialization

finalization
  FreeAndNil(GPerfProfiler);

end.
