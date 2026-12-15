unit XPathfindMT;

{===============================================================================
  Cossacks 3 Engine Extension: Multi-Threaded Deterministic Pathfinding Engine
  File: src/engine_ext/XPathfindMT.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, Win32)

  Design Highlights:
    1. Immutable read-only grid snapshots (TPathGridSnapshot) aligned with
       Cossacks 3 TXWorld / TXCollisionMask layers (Terrain, Water, Sky) and
       cell priorities -> zero lock contention across worker threads.
    2. Win32/Win64 worker pool (TPathWorkerPool) using TThread + per-worker
       WinAPI CreateEvent / WaitForMultipleObjects + lock-free atomic job
       claiming (InterlockedIncrement) + TCriticalSection for async queue.
       Auto-sizes to Max(1, LogicalCPUCount - 1) and reads
       [Performance] PathfindThreads=0 from INI.
    3. Pre-allocated per-worker scratch buffers (TPathWorkerScratch) with
       generation-stamped Open/Closed arrays: O(1) clear per query, zero heap
       allocations during A*/JPS search.
    4. Fast Binary-Heap Octile A* (O(log N) decrease-key via HeapPos[]) and
       iterative Jump Point Search (JPS, strict no-corner-cutting) with strict
       total-order tie-breaking (FScore, HScore, CellIdx) and deterministic
       RequestId output sorting for multiplayer/replay determinism.
    5. Built-in self-test suite (RunPathfindMTSelfTest) and 512x512 / 1,000-path
       multi-core benchmark (RunPathfindMTBenchmark).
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
  Windows, SysUtils, Classes, SyncObjs, IniFiles;

const
  { Passability layer bitmask flags matching TXCollisionLayerOption }
  PATH_LAYER_NONE    = $00;
  PATH_LAYER_TERRAIN = $01; { cloTerrain }
  PATH_LAYER_WATER   = $02; { cloWater }
  PATH_LAYER_SKY     = $04; { cloSky }
  PATH_LAYER_BRIDGE  = $08; { passable bridge / road override }
  PATH_LAYER_ALL     = $0F;

  { Scaled integer octile costs (10 cardinal, 14 diagonal) }
  PATH_COST_STRAIGHT = 10;
  PATH_COST_DIAGONAL = 14;
  PATH_COST_INFINITE = $3FFFFFFF;

  { Pool limits and INI defaults }
  MAX_PATHFIND_WORKERS = 64;
  DEFAULT_PATHFIND_INI_SECTION = 'Performance';
  DEFAULT_PATHFIND_INI_KEY     = 'PathfindThreads';

type
  TPathAlgorithm = (paAStar, paJPS);

  { Mirrors TXCollisionTestPriorityOption in src/game/XCollisionMask.pas }
  TPathPriorityCompare = (
    ppcAlways,
    ppcNever,
    ppcLess,
    ppcLequal,
    ppcEqual,
    ppcGequal,
    ppcGreater,
    ppcNotEqual
  );

  { Mirrors TXRotationDirection in src/game/XPathTypes.pas }
  TPathDirection = (
    pdNorth,
    pdEast,
    pdSouth,
    pdWest,
    pdNorthEast,
    pdSouthEast,
    pdSouthWest,
    pdNorthWest,
    pdNone
  );

  TPathCellCoord = packed record
    X: SmallInt;
    Y: SmallInt;
  end;
  PPathCellCoord = ^TPathCellCoord;
  TPathCellCoordArray = array of TPathCellCoord;

  TPathConfig = record
    ThreadCount: Integer;             { 0 = auto (Max(1, CPUCount - 1)) }
    DefaultAlgorithm: TPathAlgorithm;
    AllowDiagonalCornerCut: Boolean;  { False = strict no-corner-cutting }
    MaxNodesPerQuery: Integer;        { 0 = unlimited }
  end;

  TPathRequest = record
    RequestId: LongWord;              { Deterministic sort key }
    UnitHandle: Integer;              { Optional TXGameObject handle }
    StartX: SmallInt;
    StartY: SmallInt;
    GoalX: SmallInt;
    GoalY: SmallInt;
    LayerMask: Byte;                  { Required passability layer bit(s) }
    UnitPriority: Byte;               { Mirrors TXCollisionInterface.Priority }
    PriorityCmp: TPathPriorityCompare;
    Algorithm: TPathAlgorithm;
    MaxCost: LongInt;                 { 0 = unlimited }
    MaxNodes: LongInt;                { 0 = unlimited }
    ExpandJPSCells: Boolean;          { Expand jump segments to every cell }
    SmoothPath: Boolean;              { Deterministic LOS string-pulling }
  end;
  PPathRequest = ^TPathRequest;
  TPathRequestArray = array of TPathRequest;

  TPathResult = record
    RequestId: LongWord;
    UnitHandle: Integer;
    Found: Boolean;
    TotalCost: LongInt;
    NodesExpanded: LongInt;
    PathLength: Integer;
    Points: TPathCellCoordArray;
    AlgorithmUsed: TPathAlgorithm;
  end;
  PPathResult = ^TPathResult;
  TPathResultArray = array of TPathResult;

  TPathBatchChecksum = record
    Lo: LongWord;
    Hi: LongWord;
  end;

  TPathBenchmarkStats = record
    GridWidth: Integer;
    GridHeight: Integer;
    PathCount: Integer;
    LogicalCPUs: Integer;
    WorkerThreads: Integer;
    Algorithm: TPathAlgorithm;
    SingleThreadMs: Double;
    MultiThreadMs: Double;
    Speedup: Double;
    SinglePathsPerSec: Double;
    MultiPathsPerSec: Double;
    FoundCount: Integer;
    TotalNodesExpanded: Int64;
    TotalPathCost: Int64;
    ChecksumSingle: TPathBatchChecksum;
    ChecksumMulti: TPathBatchChecksum;
    DeterministicMatch: Boolean;
    SelfTestPassed: Boolean;
  end;

  {---------------------------------------------------------------------------
    TPathGridSnapshot
    Immutable read-only terrain/passability grid published once per tick (or
    when map collision changes) and shared lock-free across all workers.
  ---------------------------------------------------------------------------}
  TPathGridSnapshot = class(TObject)
  private
    FWidth: Integer;
    FHeight: Integer;
    FCellCount: Integer;
    FCellSize: Word;
    FBlockSize: Integer;
    FVersion: LongWord;
    FSealed: Boolean;
    FHasTerrainWeights: Boolean;
    FPassMask: array of Byte;
    FPriority: array of Byte;
    FCostWeight: array of Byte;
    function GetPassMaskData: PByte;
    function GetPriorityData: PByte;
    function GetCostWeightData: PByte;
  public
    constructor Create(AWidth, AHeight: Integer; ACellSize: Word = 1; ABlockSize: Integer = 16);
    destructor Destroy; override;

    procedure Clear(DefaultPassMask: Byte = PATH_LAYER_TERRAIN; DefaultPriority: Byte = 0);
    procedure SetCell(X, Y: Integer; PassMask: Byte; Priority: Byte = 0; ExtraCost: Byte = 0);
    procedure SetRect(X0, Y0, X1, Y1: Integer; PassMask: Byte; Priority: Byte = 0; ExtraCost: Byte = 0);
    procedure ClearLayerRect(X0, Y0, X1, Y1: Integer; RemoveMask: Byte);
    procedure AddLayerRect(X0, Y0, X1, Y1: Integer; AddMask: Byte);
    procedure FillFromPriorityGrid(const Priorities: array of Byte; BlockedThreshold: Byte = 2);
    procedure Seal(AVersion: LongWord);
    function CloneMutable: TPathGridSnapshot;

    function IsPassable(X, Y: Integer; LayerMask: Byte; UnitPriority: Byte;
      PriorityCmp: TPathPriorityCompare): Boolean;
    function IsPassableIdx(Idx: Integer; LayerMask: Byte; UnitPriority: Byte;
      PriorityCmp: TPathPriorityCompare): Boolean;
    function GetPassMask(X, Y: Integer): Byte;

    { Coordinate conversion matching TXWorld.WorldToPosition / PositionToWorld }
    function CellToWorldX(CellX: Integer): Single;
    function CellToWorldZ(CellY: Integer): Single;
    function WorldToCell(WorldX, WorldZ: Single): TPathCellCoord;

    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property CellCount: Integer read FCellCount;
    property CellSize: Word read FCellSize;
    property BlockSize: Integer read FBlockSize;
    property Version: LongWord read FVersion;
    property Sealed: Boolean read FSealed;
    property HasTerrainWeights: Boolean read FHasTerrainWeights;
    property PassMaskData: PByte read GetPassMaskData;
    property PriorityData: PByte read GetPriorityData;
    property CostWeightData: PByte read GetCostWeightData;
  end;

  {---------------------------------------------------------------------------
    TPathWorkerScratch
    Per-worker pre-allocated scratch workspace.
    Uses generation-stamped OpenStamp/ClosedStamp arrays for O(1) reset per
    query and zero heap allocations during search.
  ---------------------------------------------------------------------------}
  TPathHeapNode = record
    CellIdx: LongInt;
    FScore: LongInt;
    HScore: LongInt;
  end;

  TPathWorkerScratch = class(TObject)
  private
    FCapacity: Integer;
    FGScore: array of LongInt;
    FParent: array of LongInt;
    FOpenStamp: array of LongWord;
    FClosedStamp: array of LongWord;
    FHeapPos: array of LongInt;
    FHeap: array of TPathHeapNode;
    FHeapCount: LongInt;
    FCurrentGen: LongWord;
    FTempPath: array of TPathCellCoord;
    FTempRaw: array of TPathCellCoord;
    FTempCap: Integer;
    FGenWraps: LongWord;
    FQueriesSolved: LongWord;

    { Cached query context to keep inner loops branch-light }
    FSnap: TPathGridSnapshot;
    FGridW: Integer;
    FGridH: Integer;
    FPassPtr: PByte;
    FPrioPtr: PByte;
    FWeightPtr: PByte;
    FLayerMask: Byte;
    FUnitPriority: Byte;
    FPriorityCmp: TPathPriorityCompare;
    FGoalX: Integer;
    FGoalY: Integer;

    procedure EnsureTempCapacity(Needed: Integer);
    procedure HeapSiftUp(Pos: LongInt);
    procedure HeapSiftDown(Pos: LongInt);
    procedure HeapPushOrDecrease(CellIdx, FScore, HScore: LongInt);
    function HeapPop(out CellIdx, FScore, HScore: LongInt): Boolean;

    function CellPassable(X, Y: Integer): Boolean; {$IFDEF FPC}inline;{$ENDIF}
    function CellPassableFast(Idx: Integer): Boolean; {$IFDEF FPC}inline;{$ENDIF}
    function LineOfSightClear(X0, Y0, X1, Y1: Integer): Boolean;

    function JumpH(StartX, StartY, DirX: Integer; out OutX, OutY: Integer): Boolean;
    function JumpV(StartX, StartY, DirY: Integer; out OutX, OutY: Integer): Boolean;
    function JumpD(StartX, StartY, DirX, DirY: Integer; out OutX, OutY: Integer): Boolean;

    procedure ReconstructPath(StartIdx, GoalIdx: Integer; ExpandSegments, DoSmooth: Boolean;
      var Res: TPathResult);

    function SolveAStar(const Req: TPathRequest; var Res: TPathResult): Boolean;
    function SolveJPS(const Req: TPathRequest; var Res: TPathResult): Boolean;
  public
    constructor Create(InitialCapacity: Integer = 0);
    destructor Destroy; override;

    procedure EnsureCapacity(CellCount: Integer);
    procedure BeginQuery;
    function SolvePath(Snapshot: TPathGridSnapshot; const Req: TPathRequest;
      out Res: TPathResult): Boolean;

    property Capacity: Integer read FCapacity;
    property CurrentGeneration: LongWord read FCurrentGen;
    property GenerationWraps: LongWord read FGenWraps;
    property QueriesSolved: LongWord read FQueriesSolved;
  end;

  TPathWorkerPool = class;

  TPathWorkerThread = class(TThread)
  private
    FPool: TPathWorkerPool;
    FWorkerIndex: Integer;
    FWakeEvent: THandle;
    FScratch: TPathWorkerScratch;
  protected
    procedure Execute; override;
  public
    constructor Create(APool: TPathWorkerPool; AWorkerIndex, InitialGridCells: Integer);
    destructor Destroy; override;
    property Scratch: TPathWorkerScratch read FScratch;
    property WakeEvent: THandle read FWakeEvent;
  end;

  {---------------------------------------------------------------------------
    TPathWorkerPool
    Win32/Win64 multi-threaded pathfinding worker pool.
    - Lock-free atomic work stealing across immutable grid snapshot.
    - Deterministic RequestId sorting on batch completion and async flush.
  ---------------------------------------------------------------------------}
  TPathWorkerPool = class(TObject)
  private
    FWorkerCount: Integer;
    FWorkers: array of TPathWorkerThread;
    FStopEvent: THandle;
    FBatchDoneEvent: THandle;
    FQueueLock: TCriticalSection;
    FDispatchLock: TCriticalSection;

    { Active batch state (read-only for workers during batch execution) }
    FActiveSnapshot: TPathGridSnapshot;
    FActiveRequests: PPathRequest;
    FActiveResults: PPathResult;
    FActiveBatchCount: LongInt;
    FNextJobIndex: LongInt;
    FActiveWorkers: LongInt;

    { Async queue state (guarded by FQueueLock) }
    FCurrentSnapshot: TPathGridSnapshot;
    FOwnsSnapshot: Boolean;
    FPendingQueue: TPathRequestArray;
    FPendingCount: Integer;
    FCompletedQueue: TPathResultArray;
    FCompletedCount: Integer;

    procedure WakeWorkersForBatch(Count: Integer);
  public
    constructor Create(AWorkerCount: Integer = 0; InitialGridCells: Integer = 0);
    class function CreateFromIni(const IniFileName: string; InitialGridCells: Integer = 0): TPathWorkerPool;
    destructor Destroy; override;

    procedure PreallocateScratch(CellCount: Integer);

    { Synchronous deterministic batch solve: returns Results sorted by RequestId }
    procedure SolveBatch(Snapshot: TPathGridSnapshot; const Requests: TPathRequestArray;
      out Results: TPathResultArray);

    { Asynchronous tick-batched queue API (guarded by TCriticalSection) }
    procedure SetSnapshot(Snapshot: TPathGridSnapshot; TakeOwnership: Boolean = False);
    procedure EnqueueRequest(const Req: TPathRequest);
    procedure DispatchQueuedBatch;
    procedure FlushCompleted(out Results: TPathResultArray);
    function PendingCount: Integer;

    property WorkerCount: Integer read FWorkerCount;
  end;

{ Configuration & System Helpers }
function GetLogicalCPUCount: Integer;
function GetRecommendedPathfindThreads(ConfiguredThreads: Integer = 0): Integer;
function DefaultPathConfig: TPathConfig;
function LoadPathfindConfigFromIni(const IniFileName: string): TPathConfig;

{ Request / Result / Determinism Helpers }
function MakePathRequest(ARequestId: LongWord; AStartX, AStartY, AGoalX, AGoalY: SmallInt;
  AAlgorithm: TPathAlgorithm = paJPS; ALayerMask: Byte = PATH_LAYER_TERRAIN): TPathRequest;
procedure SortPathResultsByRequestId(var Results: TPathResultArray);
function ComputeBatchChecksum(const Results: TPathResultArray): TPathBatchChecksum;
function ChecksumsEqual(const A, B: TPathBatchChecksum): Boolean;
function ChecksumToHex(const C: TPathBatchChecksum): string;

{ Map Generator, Self-Test & Multi-Core Benchmark }
function BuildTestBattleMap(Width, Height: Integer; Seed: LongWord = $C055AC33): TPathGridSnapshot;
procedure GenerateBenchmarkRequests(Snapshot: TPathGridSnapshot; Count: Integer;
  Algorithm: TPathAlgorithm; Seed: LongWord; out Requests: TPathRequestArray);
function RunPathfindMTSelfTest(out FailureReason: string): Boolean;
function RunPathfindMTBenchmark(WorkerThreads: Integer = 0;
  Algorithm: TPathAlgorithm = paJPS; GridSize: Integer = 512;
  PathCount: Integer = 1000; Seed: LongWord = $C055AC33): TPathBenchmarkStats;
function FormatBenchmarkReport(const Stats: TPathBenchmarkStats): string;

implementation

const
  { Fixed 8-directional neighbor table (deterministic expansion order) }
  DIR_DX: array[0..7] of SmallInt = ( 0,  1,  0, -1,  1,  1, -1, -1);
  DIR_DY: array[0..7] of SmallInt = (-1,  0,  1,  0, -1,  1,  1, -1);
  DIR_COST: array[0..7] of LongInt = (
    PATH_COST_STRAIGHT, PATH_COST_STRAIGHT, PATH_COST_STRAIGHT, PATH_COST_STRAIGHT,
    PATH_COST_DIAGONAL, PATH_COST_DIAGONAL, PATH_COST_DIAGONAL, PATH_COST_DIAGONAL
  );

{===============================================================================
  Internal Utilities
===============================================================================}

function ClampInt(Value, MinVal, MaxVal: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  if Value < MinVal then Result := MinVal
  else if Value > MaxVal then Result := MaxVal
  else Result := Value;
end;

function SignInt(Value: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  if Value > 0 then Result := 1
  else if Value < 0 then Result := -1
  else Result := 0;
end;

function OctileHeuristic(X1, Y1, X2, Y2: Integer): LongInt; {$IFDEF FPC}inline;{$ENDIF}
var
  DX, DY: LongInt;
begin
  DX := X1 - X2;
  if DX < 0 then DX := -DX;
  DY := Y1 - Y2;
  if DY < 0 then DY := -DY;
  if DX > DY then
    Result := PATH_COST_STRAIGHT * DX + (PATH_COST_DIAGONAL - PATH_COST_STRAIGHT) * DY
  else
    Result := PATH_COST_STRAIGHT * DY + (PATH_COST_DIAGONAL - PATH_COST_STRAIGHT) * DX;
end;

function XorShift32(var State: LongWord): LongWord;
begin
  if State = 0 then State := $9E3779B9;
  State := State xor (State shl 13);
  State := State xor (State shr 17);
  State := State xor (State shl 5);
  Result := State;
end;

function QueryHighResTicks: Int64;
begin
  if not QueryPerformanceCounter(Result) then
    Result := 0;
end;

function ElapsedMsBetween(StartTicks, EndTicks: Int64): Double;
var
  Freq: Int64;
begin
  if QueryPerformanceFrequency(Freq) and (Freq > 0) and (EndTicks >= StartTicks) then
    Result := ((EndTicks - StartTicks) * 1000.0) / Freq
  else
    Result := 0.001;
end;

function ComparePriority(CellPrio, UnitPrio: Byte; Cmp: TPathPriorityCompare): Boolean;
begin
  case Cmp of
    ppcAlways:   Result := True;
    ppcNever:    Result := False;
    ppcLess:     Result := CellPrio < UnitPrio;
    ppcLequal:   Result := CellPrio <= UnitPrio;
    ppcEqual:    Result := CellPrio = UnitPrio;
    ppcGequal:   Result := CellPrio >= UnitPrio;
    ppcGreater:  Result := CellPrio > UnitPrio;
    ppcNotEqual: Result := CellPrio <> UnitPrio;
  else
    Result := True;
  end;
end;

function HeapNodeLess(const A, B: TPathHeapNode): Boolean; {$IFDEF FPC}inline;{$ENDIF}
begin
  if A.FScore <> B.FScore then
    Result := A.FScore < B.FScore
  else if A.HScore <> B.HScore then
    Result := A.HScore < B.HScore
  else
    Result := A.CellIdx < B.CellIdx; { Strict total order: replay-deterministic }
end;

procedure MixHash32(var H: LongWord; Value: LongWord);
begin
  H := H xor Value;
  H := H * $01000193; { FNV-1a 32-bit prime }
end;

procedure MixHash32Alt(var H: LongWord; Value: LongWord);
begin
  H := H + Value + (H shl 6) + (H shr 2);
  H := H xor (Value * $85EBCA6B);
end;

{===============================================================================
  Configuration & System Helpers
===============================================================================}

function GetLogicalCPUCount: Integer;
var
  SysInfo: TSystemInfo;
begin
  FillChar(SysInfo, SizeOf(SysInfo), 0);
  GetSystemInfo(SysInfo);
  Result := Integer(SysInfo.dwNumberOfProcessors);
  if Result < 1 then Result := 1;
end;

function GetRecommendedPathfindThreads(ConfiguredThreads: Integer): Integer;
var
  CPUCount: Integer;
begin
  if ConfiguredThreads > 0 then
    Result := ClampInt(ConfiguredThreads, 1, MAX_PATHFIND_WORKERS)
  else
  begin
    CPUCount := GetLogicalCPUCount;
    if CPUCount > 1 then
      Result := ClampInt(CPUCount - 1, 1, MAX_PATHFIND_WORKERS)
    else
      Result := 1;
  end;
end;

function DefaultPathConfig: TPathConfig;
begin
  Result.ThreadCount := 0;
  Result.DefaultAlgorithm := paJPS;
  Result.AllowDiagonalCornerCut := False;
  Result.MaxNodesPerQuery := 0;
end;

function LoadPathfindConfigFromIni(const IniFileName: string): TPathConfig;
var
  Ini: TIniFile;
  AlgStr: string;
begin
  Result := DefaultPathConfig;
  if (IniFileName = '') or (not FileExists(IniFileName)) then
    Exit;

  Ini := TIniFile.Create(IniFileName);
  try
    Result.ThreadCount := Ini.ReadInteger(
      DEFAULT_PATHFIND_INI_SECTION, DEFAULT_PATHFIND_INI_KEY, 0);
    Result.MaxNodesPerQuery := Ini.ReadInteger(
      DEFAULT_PATHFIND_INI_SECTION, 'PathfindMaxNodes', 0);
    AlgStr := UpperCase(Trim(Ini.ReadString(
      DEFAULT_PATHFIND_INI_SECTION, 'PathfindAlgorithm', 'JPS')));
    if AlgStr = 'ASTAR' then
      Result.DefaultAlgorithm := paAStar
    else
      Result.DefaultAlgorithm := paJPS;
  finally
    Ini.Free;
  end;
end;

{===============================================================================
  Request / Result / Determinism Helpers
===============================================================================}

function MakePathRequest(ARequestId: LongWord; AStartX, AStartY, AGoalX, AGoalY: SmallInt;
  AAlgorithm: TPathAlgorithm; ALayerMask: Byte): TPathRequest;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.RequestId := ARequestId;
  Result.UnitHandle := Integer(ARequestId);
  Result.StartX := AStartX;
  Result.StartY := AStartY;
  Result.GoalX := AGoalX;
  Result.GoalY := AGoalY;
  Result.LayerMask := ALayerMask;
  Result.UnitPriority := 1;
  Result.PriorityCmp := ppcAlways;
  Result.Algorithm := AAlgorithm;
  Result.MaxCost := 0;
  Result.MaxNodes := 0;
  Result.ExpandJPSCells := False;
  Result.SmoothPath := False;
end;

procedure QuickSortResults(var Arr: TPathResultArray; Lo, Hi: Integer);
var
  I, J: Integer;
  Pivot: LongWord;
  Temp: TPathResult;
begin
  while Lo < Hi do
  begin
    I := Lo;
    J := Hi;
    Pivot := Arr[(Lo + Hi) shr 1].RequestId;
    repeat
      while Arr[I].RequestId < Pivot do Inc(I);
      while Arr[J].RequestId > Pivot do Dec(J);
      if I <= J then
      begin
        if I <> J then
        begin
          Temp := Arr[I];
          Arr[I] := Arr[J];
          Arr[J] := Temp;
        end;
        Inc(I);
        Dec(J);
      end;
    until I > J;

    { Tail-call optimize the larger partition to bound stack depth O(log N) }
    if (J - Lo) < (Hi - I) then
    begin
      if Lo < J then QuickSortResults(Arr, Lo, J);
      Lo := I;
    end
    else
    begin
      if I < Hi then QuickSortResults(Arr, I, Hi);
      Hi := J;
    end;
  end;
end;

procedure SortPathResultsByRequestId(var Results: TPathResultArray);
var
  I, N: Integer;
  AlreadySorted: Boolean;
begin
  N := Length(Results);
  if N <= 1 then Exit;

  AlreadySorted := True;
  for I := 1 to N - 1 do
  begin
    if Results[I - 1].RequestId > Results[I].RequestId then
    begin
      AlreadySorted := False;
      Break;
    end;
  end;

  if not AlreadySorted then
    QuickSortResults(Results, 0, N - 1);
end;

function ComputeBatchChecksum(const Results: TPathResultArray): TPathBatchChecksum;
var
  I, J: Integer;
  H1, H2, PackedPt: LongWord;
begin
  H1 := $811C9DC5;
  H2 := $9E3779B9;
  for I := 0 to High(Results) do
  begin
    MixHash32(H1, Results[I].RequestId);
    MixHash32Alt(H2, Results[I].RequestId);
    MixHash32(H1, LongWord(Ord(Results[I].Found)));
    MixHash32Alt(H2, LongWord(Results[I].TotalCost));
    MixHash32(H1, LongWord(Results[I].TotalCost));
    MixHash32Alt(H2, LongWord(Results[I].PathLength));
    MixHash32(H1, LongWord(Results[I].NodesExpanded));
    for J := 0 to Results[I].PathLength - 1 do
    begin
      PackedPt := (LongWord(Word(Results[I].Points[J].Y)) shl 16) or
                  LongWord(Word(Results[I].Points[J].X));
      MixHash32(H1, PackedPt);
      MixHash32Alt(H2, PackedPt);
    end;
  end;
  Result.Lo := H1;
  Result.Hi := H2;
end;

function ChecksumsEqual(const A, B: TPathBatchChecksum): Boolean;
begin
  Result := (A.Lo = B.Lo) and (A.Hi = B.Hi);
end;

function ChecksumToHex(const C: TPathBatchChecksum): string;
begin
  Result := IntToHex(C.Hi, 8) + IntToHex(C.Lo, 8);
end;

{===============================================================================
  TPathGridSnapshot
===============================================================================}

constructor TPathGridSnapshot.Create(AWidth, AHeight: Integer; ACellSize: Word;
  ABlockSize: Integer);
begin
  inherited Create;
  if AWidth < 1 then AWidth := 1;
  if AHeight < 1 then AHeight := 1;
  if ACellSize < 1 then ACellSize := 1;
  if ABlockSize < 1 then ABlockSize := 16;

  FWidth := AWidth;
  FHeight := AHeight;
  FCellCount := FWidth * FHeight;
  FCellSize := ACellSize;
  FBlockSize := ABlockSize;
  FVersion := 0;
  FSealed := False;
  FHasTerrainWeights := False;

  SetLength(FPassMask, FCellCount);
  SetLength(FPriority, FCellCount);
  SetLength(FCostWeight, FCellCount);
  Clear(PATH_LAYER_TERRAIN, 0);
end;

destructor TPathGridSnapshot.Destroy;
begin
  FPassMask := nil;
  FPriority := nil;
  FCostWeight := nil;
  inherited Destroy;
end;

function TPathGridSnapshot.GetPassMaskData: PByte;
begin
  if FCellCount > 0 then Result := @FPassMask[0] else Result := nil;
end;

function TPathGridSnapshot.GetPriorityData: PByte;
begin
  if FCellCount > 0 then Result := @FPriority[0] else Result := nil;
end;

function TPathGridSnapshot.GetCostWeightData: PByte;
begin
  if FCellCount > 0 then Result := @FCostWeight[0] else Result := nil;
end;

procedure TPathGridSnapshot.Clear(DefaultPassMask: Byte; DefaultPriority: Byte);
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  if FCellCount > 0 then
  begin
    FillChar(FPassMask[0], FCellCount, DefaultPassMask);
    FillChar(FPriority[0], FCellCount, DefaultPriority);
    FillChar(FCostWeight[0], FCellCount, 0);
  end;
  FHasTerrainWeights := False;
end;

procedure TPathGridSnapshot.SetCell(X, Y: Integer; PassMask, Priority, ExtraCost: Byte);
var
  Idx: Integer;
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then Exit;
  Idx := Y * FWidth + X;
  FPassMask[Idx] := PassMask;
  FPriority[Idx] := Priority;
  FCostWeight[Idx] := ExtraCost;
  if ExtraCost <> 0 then
    FHasTerrainWeights := True;
end;

procedure TPathGridSnapshot.SetRect(X0, Y0, X1, Y1: Integer; PassMask, Priority, ExtraCost: Byte);
var
  X, Y, RowBase: Integer;
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  X0 := ClampInt(X0, 0, FWidth - 1);
  X1 := ClampInt(X1, 0, FWidth - 1);
  Y0 := ClampInt(Y0, 0, FHeight - 1);
  Y1 := ClampInt(Y1, 0, FHeight - 1);
  if (X0 > X1) or (Y0 > Y1) then Exit;

  for Y := Y0 to Y1 do
  begin
    RowBase := Y * FWidth;
    for X := X0 to X1 do
    begin
      FPassMask[RowBase + X] := PassMask;
      FPriority[RowBase + X] := Priority;
      FCostWeight[RowBase + X] := ExtraCost;
    end;
  end;
  if ExtraCost <> 0 then
    FHasTerrainWeights := True;
end;

procedure TPathGridSnapshot.ClearLayerRect(X0, Y0, X1, Y1: Integer; RemoveMask: Byte);
var
  X, Y, RowBase: Integer;
  KeepMask: Byte;
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  X0 := ClampInt(X0, 0, FWidth - 1);
  X1 := ClampInt(X1, 0, FWidth - 1);
  Y0 := ClampInt(Y0, 0, FHeight - 1);
  Y1 := ClampInt(Y1, 0, FHeight - 1);
  if (X0 > X1) or (Y0 > Y1) then Exit;

  KeepMask := Byte(not RemoveMask);
  for Y := Y0 to Y1 do
  begin
    RowBase := Y * FWidth;
    for X := X0 to X1 do
      FPassMask[RowBase + X] := FPassMask[RowBase + X] and KeepMask;
  end;
end;

procedure TPathGridSnapshot.AddLayerRect(X0, Y0, X1, Y1: Integer; AddMask: Byte);
var
  X, Y, RowBase: Integer;
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  X0 := ClampInt(X0, 0, FWidth - 1);
  X1 := ClampInt(X1, 0, FWidth - 1);
  Y0 := ClampInt(Y0, 0, FHeight - 1);
  Y1 := ClampInt(Y1, 0, FHeight - 1);
  if (X0 > X1) or (Y0 > Y1) then Exit;

  for Y := Y0 to Y1 do
  begin
    RowBase := Y * FWidth;
    for X := X0 to X1 do
      FPassMask[RowBase + X] := FPassMask[RowBase + X] or AddMask;
  end;
end;

procedure TPathGridSnapshot.FillFromPriorityGrid(const Priorities: array of Byte;
  BlockedThreshold: Byte);
var
  I, N: Integer;
  P: Byte;
begin
  if FSealed then
    raise Exception.Create('TPathGridSnapshot is sealed and read-only.');
  N := Length(Priorities);
  if N > FCellCount then N := FCellCount;
  for I := 0 to N - 1 do
  begin
    P := Priorities[I];
    FPriority[I] := P;
    if P >= BlockedThreshold then
      FPassMask[I] := PATH_LAYER_SKY
    else
      FPassMask[I] := PATH_LAYER_TERRAIN or PATH_LAYER_SKY;
    FCostWeight[I] := 0;
  end;
  FHasTerrainWeights := False;
end;

procedure TPathGridSnapshot.Seal(AVersion: LongWord);
begin
  FVersion := AVersion;
  FSealed := True;
end;

function TPathGridSnapshot.CloneMutable: TPathGridSnapshot;
begin
  Result := TPathGridSnapshot.Create(FWidth, FHeight, FCellSize, FBlockSize);
  if FCellCount > 0 then
  begin
    Move(FPassMask[0], Result.FPassMask[0], FCellCount);
    Move(FPriority[0], Result.FPriority[0], FCellCount);
    Move(FCostWeight[0], Result.FCostWeight[0], FCellCount);
  end;
  Result.FHasTerrainWeights := FHasTerrainWeights;
  Result.FVersion := FVersion;
  Result.FSealed := False;
end;

function TPathGridSnapshot.IsPassable(X, Y: Integer; LayerMask: Byte; UnitPriority: Byte;
  PriorityCmp: TPathPriorityCompare): Boolean;
begin
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then
    Result := False
  else
    Result := IsPassableIdx(Y * FWidth + X, LayerMask, UnitPriority, PriorityCmp);
end;

function TPathGridSnapshot.IsPassableIdx(Idx: Integer; LayerMask: Byte; UnitPriority: Byte;
  PriorityCmp: TPathPriorityCompare): Boolean;
begin
  if (FPassMask[Idx] and LayerMask) = 0 then
    Result := False
  else if PriorityCmp = ppcAlways then
    Result := True
  else
    Result := ComparePriority(FPriority[Idx], UnitPriority, PriorityCmp);
end;

function TPathGridSnapshot.GetPassMask(X, Y: Integer): Byte;
begin
  if (X < 0) or (X >= FWidth) or (Y < 0) or (Y >= FHeight) then
    Result := PATH_LAYER_NONE
  else
    Result := FPassMask[Y * FWidth + X];
end;

function TPathGridSnapshot.CellToWorldX(CellX: Integer): Single;
begin
  { Mirrors TXWorld.WorldToPosition: Cell.X * 0.5 - Width div 4 + 0.25 }
  Result := CellX * 0.5 - (FWidth div 4) + 0.25;
end;

function TPathGridSnapshot.CellToWorldZ(CellY: Integer): Single;
begin
  { Mirrors TXWorld.WorldToPosition: Cell.Y * 0.5 - Height div 4 + 0.25 }
  Result := CellY * 0.5 - (FHeight div 4) + 0.25;
end;

function TPathGridSnapshot.WorldToCell(WorldX, WorldZ: Single): TPathCellCoord;
var
  CX, CY: Integer;
begin
  CX := Trunc((WorldX + (FWidth div 4) - 0.25) * 2.0 + 0.5);
  CY := Trunc((WorldZ + (FHeight div 4) - 0.25) * 2.0 + 0.5);
  Result.X := SmallInt(ClampInt(CX, 0, FWidth - 1));
  Result.Y := SmallInt(ClampInt(CY, 0, FHeight - 1));
end;

{===============================================================================
  TPathWorkerScratch
===============================================================================}

constructor TPathWorkerScratch.Create(InitialCapacity: Integer);
begin
  inherited Create;
  FCapacity := 0;
  FHeapCount := 0;
  FCurrentGen := 0;
  FTempCap := 0;
  FGenWraps := 0;
  FQueriesSolved := 0;
  if InitialCapacity > 0 then
    EnsureCapacity(InitialCapacity);
end;

destructor TPathWorkerScratch.Destroy;
begin
  FGScore := nil;
  FParent := nil;
  FOpenStamp := nil;
  FClosedStamp := nil;
  FHeapPos := nil;
  FHeap := nil;
  FTempPath := nil;
  FTempRaw := nil;
  inherited Destroy;
end;

procedure TPathWorkerScratch.EnsureCapacity(CellCount: Integer);
begin
  if CellCount <= FCapacity then Exit;
  FCapacity := CellCount;
  SetLength(FGScore, FCapacity);
  SetLength(FParent, FCapacity);
  SetLength(FOpenStamp, FCapacity);
  SetLength(FClosedStamp, FCapacity);
  SetLength(FHeapPos, FCapacity);
  SetLength(FHeap, FCapacity);
  FillChar(FOpenStamp[0], FCapacity * SizeOf(LongWord), 0);
  FillChar(FClosedStamp[0], FCapacity * SizeOf(LongWord), 0);
  FCurrentGen := 0;
  EnsureTempCapacity(4096);
end;

procedure TPathWorkerScratch.EnsureTempCapacity(Needed: Integer);
var
  NewCap: Integer;
begin
  if Needed <= FTempCap then Exit;
  NewCap := FTempCap;
  if NewCap < 1024 then NewCap := 1024;
  while NewCap < Needed do NewCap := NewCap * 2;
  FTempCap := NewCap;
  SetLength(FTempPath, FTempCap);
  SetLength(FTempRaw, FTempCap);
end;

procedure TPathWorkerScratch.BeginQuery;
begin
  { O(1) generation-stamped clear: zero per-query FillChar! }
  Inc(FCurrentGen);
  if FCurrentGen = 0 then
  begin
    if FCapacity > 0 then
    begin
      FillChar(FOpenStamp[0], FCapacity * SizeOf(LongWord), 0);
      FillChar(FClosedStamp[0], FCapacity * SizeOf(LongWord), 0);
    end;
    FCurrentGen := 1;
    Inc(FGenWraps);
  end;
  FHeapCount := 0;
  Inc(FQueriesSolved);
end;

procedure TPathWorkerScratch.HeapSiftUp(Pos: LongInt);
var
  Node: TPathHeapNode;
  ParentPos: LongInt;
begin
  Node := FHeap[Pos];
  while Pos > 0 do
  begin
    ParentPos := (Pos - 1) shr 1;
    if HeapNodeLess(Node, FHeap[ParentPos]) then
    begin
      FHeap[Pos] := FHeap[ParentPos];
      FHeapPos[FHeap[Pos].CellIdx] := Pos;
      Pos := ParentPos;
    end
    else
      Break;
  end;
  FHeap[Pos] := Node;
  FHeapPos[Node.CellIdx] := Pos;
end;

procedure TPathWorkerScratch.HeapSiftDown(Pos: LongInt);
var
  Node: TPathHeapNode;
  Left, Right, Smallest: LongInt;
begin
  Node := FHeap[Pos];
  while True do
  begin
    Left := (Pos shl 1) + 1;
    if Left >= FHeapCount then Break;
    Right := Left + 1;
    Smallest := Left;
    if (Right < FHeapCount) and HeapNodeLess(FHeap[Right], FHeap[Left]) then
      Smallest := Right;
    if HeapNodeLess(FHeap[Smallest], Node) then
    begin
      FHeap[Pos] := FHeap[Smallest];
      FHeapPos[FHeap[Pos].CellIdx] := Pos;
      Pos := Smallest;
    end
    else
      Break;
  end;
  FHeap[Pos] := Node;
  FHeapPos[Node.CellIdx] := Pos;
end;

procedure TPathWorkerScratch.HeapPushOrDecrease(CellIdx, FScore, HScore: LongInt);
var
  Pos: LongInt;
begin
  if (FOpenStamp[CellIdx] = FCurrentGen) and (FHeapPos[CellIdx] >= 0) then
  begin
    { Already in open heap: O(log N) decrease-key in place }
    Pos := FHeapPos[CellIdx];
    FHeap[Pos].FScore := FScore;
    FHeap[Pos].HScore := HScore;
    HeapSiftUp(Pos);
  end
  else
  begin
    Pos := FHeapCount;
    Inc(FHeapCount);
    FHeap[Pos].CellIdx := CellIdx;
    FHeap[Pos].FScore := FScore;
    FHeap[Pos].HScore := HScore;
    FHeapPos[CellIdx] := Pos;
    FOpenStamp[CellIdx] := FCurrentGen;
    HeapSiftUp(Pos);
  end;
end;

function TPathWorkerScratch.HeapPop(out CellIdx, FScore, HScore: LongInt): Boolean;
begin
  if FHeapCount <= 0 then
  begin
    Result := False;
    Exit;
  end;
  CellIdx := FHeap[0].CellIdx;
  FScore := FHeap[0].FScore;
  HScore := FHeap[0].HScore;
  FHeapPos[CellIdx] := -1;
  Dec(FHeapCount);
  if FHeapCount > 0 then
  begin
    FHeap[0] := FHeap[FHeapCount];
    FHeapPos[FHeap[0].CellIdx] := 0;
    HeapSiftDown(0);
  end;
  Result := True;
end;

function TPathWorkerScratch.CellPassableFast(Idx: Integer): Boolean;
var
  MaskByte, PrioByte: Byte;
begin
  MaskByte := PByte(PAnsiChar(FPassPtr) + Idx)^;
  if (MaskByte and FLayerMask) = 0 then
  begin
    Result := False;
    Exit;
  end;
  if FPriorityCmp = ppcAlways then
    Result := True
  else
  begin
    PrioByte := PByte(PAnsiChar(FPrioPtr) + Idx)^;
    Result := ComparePriority(PrioByte, FUnitPriority, FPriorityCmp);
  end;
end;

function TPathWorkerScratch.CellPassable(X, Y: Integer): Boolean;
begin
  if (X < 0) or (X >= FGridW) or (Y < 0) or (Y >= FGridH) then
    Result := False
  else
    Result := CellPassableFast(Y * FGridW + X);
end;

function TPathWorkerScratch.LineOfSightClear(X0, Y0, X1, Y1: Integer): Boolean;
var
  DX, DY, SX, SY, Err, E2, PrevX, PrevY: Integer;
begin
  { Deterministic supercover Bresenham check respecting strict no-corner-cutting }
  DX := Abs(X1 - X0);
  DY := Abs(Y1 - Y0);
  if X0 < X1 then SX := 1 else SX := -1;
  if Y0 < Y1 then SY := 1 else SY := -1;
  Err := DX - DY;

  while True do
  begin
    if not CellPassable(X0, Y0) then
    begin
      Result := False;
      Exit;
    end;
    if (X0 = X1) and (Y0 = Y1) then
    begin
      Result := True;
      Exit;
    end;
    PrevX := X0;
    PrevY := Y0;
    E2 := Err * 2;
    if E2 > -DY then
    begin
      Err := Err - DY;
      X0 := X0 + SX;
    end;
    if E2 < DX then
    begin
      Err := Err + DX;
      Y0 := Y0 + SY;
    end;
    { If we stepped diagonally, verify both adjacent cardinal cells are passable }
    if (X0 <> PrevX) and (Y0 <> PrevY) then
    begin
      if (not CellPassable(X0, PrevY)) or (not CellPassable(PrevX, Y0)) then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
end;

function TPathWorkerScratch.JumpH(StartX, StartY, DirX: Integer;
  out OutX, OutY: Integer): Boolean;
var
  X, RowBase, UpBase, DnBase, W, GX, GY: Integer;
  HasUp, HasDn: Boolean;
  PassBase: PAnsiChar;
  Mask: Byte;
begin
  X := StartX;
  W := FGridW;
  GX := FGoalX;
  GY := FGoalY;
  RowBase := StartY * W;
  HasUp := StartY > 0;
  HasDn := StartY + 1 < FGridH;
  UpBase := RowBase - W;
  DnBase := RowBase + W;

  if FPriorityCmp = ppcAlways then
  begin
    PassBase := PAnsiChar(FPassPtr);
    Mask := FLayerMask;
    while True do
    begin
      X := X + DirX;
      if (X < 0) or (X >= W) or ((Byte((PassBase + RowBase + X)^) and Mask) = 0) then
      begin
        Result := False;
        Exit;
      end;
      if (X = GX) and (StartY = GY) then
      begin
        OutX := X;
        OutY := StartY;
        Result := True;
        Exit;
      end;
      if HasUp and
         ((Byte((PassBase + UpBase + X - DirX)^) and Mask) = 0) and
         ((Byte((PassBase + UpBase + X)^) and Mask) <> 0) then
      begin
        OutX := X;
        OutY := StartY;
        Result := True;
        Exit;
      end;
      if HasDn and
         ((Byte((PassBase + DnBase + X - DirX)^) and Mask) = 0) and
         ((Byte((PassBase + DnBase + X)^) and Mask) <> 0) then
      begin
        OutX := X;
        OutY := StartY;
        Result := True;
        Exit;
      end;
    end;
  end;

  while True do
  begin
    X := X + DirX;
    if (X < 0) or (X >= W) or (not CellPassableFast(RowBase + X)) then
    begin
      Result := False;
      Exit;
    end;
    if (X = GX) and (StartY = GY) then
    begin
      OutX := X;
      OutY := StartY;
      Result := True;
      Exit;
    end;
    if HasUp and (not CellPassableFast(UpBase + X - DirX)) and CellPassableFast(UpBase + X) then
    begin
      OutX := X;
      OutY := StartY;
      Result := True;
      Exit;
    end;
    if HasDn and (not CellPassableFast(DnBase + X - DirX)) and CellPassableFast(DnBase + X) then
    begin
      OutX := X;
      OutY := StartY;
      Result := True;
      Exit;
    end;
  end;
end;

function TPathWorkerScratch.JumpV(StartX, StartY, DirY: Integer;
  out OutX, OutY: Integer): Boolean;
var
  Y, RowBase, PrevRowBase, W, H, GX, GY: Integer;
  HasLeft, HasRight: Boolean;
  PassBase: PAnsiChar;
  Mask: Byte;
begin
  Y := StartY;
  W := FGridW;
  H := FGridH;
  GX := FGoalX;
  GY := FGoalY;
  HasLeft := StartX > 0;
  HasRight := StartX + 1 < W;

  if FPriorityCmp = ppcAlways then
  begin
    PassBase := PAnsiChar(FPassPtr);
    Mask := FLayerMask;
    while True do
    begin
      PrevRowBase := Y * W;
      Y := Y + DirY;
      if (Y < 0) or (Y >= H) then
      begin
        Result := False;
        Exit;
      end;
      RowBase := Y * W;
      if (Byte((PassBase + RowBase + StartX)^) and Mask) = 0 then
      begin
        Result := False;
        Exit;
      end;
      if (StartX = GX) and (Y = GY) then
      begin
        OutX := StartX;
        OutY := Y;
        Result := True;
        Exit;
      end;
      if HasLeft and
         ((Byte((PassBase + PrevRowBase + StartX - 1)^) and Mask) = 0) and
         ((Byte((PassBase + RowBase + StartX - 1)^) and Mask) <> 0) then
      begin
        OutX := StartX;
        OutY := Y;
        Result := True;
        Exit;
      end;
      if HasRight and
         ((Byte((PassBase + PrevRowBase + StartX + 1)^) and Mask) = 0) and
         ((Byte((PassBase + RowBase + StartX + 1)^) and Mask) <> 0) then
      begin
        OutX := StartX;
        OutY := Y;
        Result := True;
        Exit;
      end;
    end;
  end;

  while True do
  begin
    PrevRowBase := Y * W;
    Y := Y + DirY;
    if (Y < 0) or (Y >= H) then
    begin
      Result := False;
      Exit;
    end;
    RowBase := Y * W;
    if not CellPassableFast(RowBase + StartX) then
    begin
      Result := False;
      Exit;
    end;
    if (StartX = GX) and (Y = GY) then
    begin
      OutX := StartX;
      OutY := Y;
      Result := True;
      Exit;
    end;
    if HasLeft and (not CellPassableFast(PrevRowBase + StartX - 1)) and
       CellPassableFast(RowBase + StartX - 1) then
    begin
      OutX := StartX;
      OutY := Y;
      Result := True;
      Exit;
    end;
    if HasRight and (not CellPassableFast(PrevRowBase + StartX + 1)) and
       CellPassableFast(RowBase + StartX + 1) then
    begin
      OutX := StartX;
      OutY := Y;
      Result := True;
      Exit;
    end;
  end;
end;

function TPathWorkerScratch.JumpD(StartX, StartY, DirX, DirY: Integer;
  out OutX, OutY: Integer): Boolean;
var
  X, Y, NX, NY, DummyX, DummyY: Integer;
begin
  X := StartX;
  Y := StartY;
  while True do
  begin
    NX := X + DirX;
    NY := Y + DirY;
    if (NX < 0) or (NX >= FGridW) or (NY < 0) or (NY >= FGridH) then
    begin
      Result := False;
      Exit;
    end;
    { Strict no-corner-cutting: both orthogonal intermediate cells must be passable }
    if (not CellPassableFast(Y * FGridW + NX)) or
       (not CellPassableFast(NY * FGridW + X)) or
       (not CellPassableFast(NY * FGridW + NX)) then
    begin
      Result := False;
      Exit;
    end;
    X := NX;
    Y := NY;
    if (X = FGoalX) and (Y = FGoalY) then
    begin
      OutX := X;
      OutY := Y;
      Result := True;
      Exit;
    end;
    if JumpH(X, Y, DirX, DummyX, DummyY) or JumpV(X, Y, DirY, DummyX, DummyY) then
    begin
      OutX := X;
      OutY := Y;
      Result := True;
      Exit;
    end;
  end;
end;

procedure TPathWorkerScratch.ReconstructPath(StartIdx, GoalIdx: Integer;
  ExpandSegments, DoSmooth: Boolean; var Res: TPathResult);
var
  CurIdx, RawCount, I, OutCount, StepX, StepY, CX, CY, TX, TY: Integer;
  Anchor, Look: Integer;
begin
  { Trace parent pointers from GoalIdx back to StartIdx into FTempPath }
  RawCount := 0;
  CurIdx := GoalIdx;
  while CurIdx >= 0 do
  begin
    if RawCount >= FTempCap then
      EnsureTempCapacity(RawCount + 256);
    FTempPath[RawCount].X := SmallInt(CurIdx mod FGridW);
    FTempPath[RawCount].Y := SmallInt(CurIdx div FGridW);
    Inc(RawCount);
    if CurIdx = StartIdx then Break;
    CurIdx := FParent[CurIdx];
  end;

  if not ExpandSegments then
  begin
    if not DoSmooth or (RawCount <= 2) then
    begin
      SetLength(Res.Points, RawCount);
      for I := 0 to RawCount - 1 do
        Res.Points[I] := FTempPath[RawCount - 1 - I];
      Res.PathLength := RawCount;
      Exit;
    end;

    { Copy reversed waypoints into pre-allocated FTempRaw and run LOS string-pulling }
    EnsureTempCapacity(RawCount);
    for I := 0 to RawCount - 1 do
      FTempRaw[I] := FTempPath[RawCount - 1 - I];

    OutCount := 0;
    Anchor := 0;
    FTempPath[OutCount] := FTempRaw[0];
    Inc(OutCount);
    while Anchor < RawCount - 1 do
    begin
      Look := RawCount - 1;
      while (Look > Anchor + 1) and
            (not LineOfSightClear(FTempRaw[Anchor].X, FTempRaw[Anchor].Y,
                                  FTempRaw[Look].X, FTempRaw[Look].Y)) do
        Dec(Look);
      if OutCount >= FTempCap then EnsureTempCapacity(OutCount + 128);
      FTempPath[OutCount] := FTempRaw[Look];
      Inc(OutCount);
      Anchor := Look;
    end;

    SetLength(Res.Points, OutCount);
    for I := 0 to OutCount - 1 do
      Res.Points[I] := FTempPath[I];
    Res.PathLength := OutCount;
    Exit;
  end;

  { Expand straight/diagonal JPS jump segments into cell-by-cell steps }
  EnsureTempCapacity(RawCount);
  for I := 0 to RawCount - 1 do
    FTempRaw[I] := FTempPath[RawCount - 1 - I];

  OutCount := 0;
  CX := FTempRaw[0].X;
  CY := FTempRaw[0].Y;
  EnsureTempCapacity(RawCount * 4);
  FTempPath[OutCount] := FTempRaw[0];
  Inc(OutCount);

  for I := 1 to RawCount - 1 do
  begin
    TX := FTempRaw[I].X;
    TY := FTempRaw[I].Y;
    StepX := SignInt(TX - CX);
    StepY := SignInt(TY - CY);
    while (CX <> TX) or (CY <> TY) do
    begin
      Inc(CX, StepX);
      Inc(CY, StepY);
      if OutCount >= FTempCap then EnsureTempCapacity(OutCount * 2);
      FTempPath[OutCount].X := SmallInt(CX);
      FTempPath[OutCount].Y := SmallInt(CY);
      Inc(OutCount);
    end;
  end;

  SetLength(Res.Points, OutCount);
  for I := 0 to OutCount - 1 do
    Res.Points[I] := FTempPath[I];
  Res.PathLength := OutCount;
end;

function TPathWorkerScratch.SolveAStar(const Req: TPathRequest;
  var Res: TPathResult): Boolean;
var
  StartIdx, GoalIdx, CurIdx, CurF, CurH, CurG: LongInt;
  CurX, CurY, NX, NY, NIdx, Dir: Integer;
  TentativeG, ExtraCost, HVal: LongInt;
  MaxCost, MaxNodes, Expanded: LongInt;
  UseWeights: Boolean;
begin
  Result := False;
  StartIdx := Integer(Req.StartY) * FGridW + Integer(Req.StartX);
  GoalIdx := Integer(Req.GoalY) * FGridW + Integer(Req.GoalX);
  MaxCost := Req.MaxCost;
  MaxNodes := Req.MaxNodes;
  UseWeights := FSnap.HasTerrainWeights;
  Expanded := 0;

  FGScore[StartIdx] := 0;
  FParent[StartIdx] := -1;
  HVal := OctileHeuristic(Req.StartX, Req.StartY, FGoalX, FGoalY);
  HeapPushOrDecrease(StartIdx, HVal, HVal);

  while HeapPop(CurIdx, CurF, CurH) do
  begin
    if FClosedStamp[CurIdx] = FCurrentGen then
      Continue;
    FClosedStamp[CurIdx] := FCurrentGen;
    Inc(Expanded);

    if CurIdx = GoalIdx then
    begin
      Res.Found := True;
      Res.TotalCost := FGScore[GoalIdx];
      Res.NodesExpanded := Expanded;
      ReconstructPath(StartIdx, GoalIdx, False, Req.SmoothPath, Res);
      Result := True;
      Exit;
    end;

    if (MaxNodes > 0) and (Expanded >= MaxNodes) then
      Break;

    CurG := FGScore[CurIdx];
    if (MaxCost > 0) and (CurG > MaxCost) then
      Continue;

    CurX := CurIdx mod FGridW;
    CurY := CurIdx div FGridW;

    for Dir := 0 to 7 do
    begin
      NX := CurX + DIR_DX[Dir];
      NY := CurY + DIR_DY[Dir];
      if (NX < 0) or (NX >= FGridW) or (NY < 0) or (NY >= FGridH) then
        Continue;

      NIdx := NY * FGridW + NX;
      if FClosedStamp[NIdx] = FCurrentGen then
        Continue;
      if not CellPassableFast(NIdx) then
        Continue;

      { Strict no-corner-cutting on diagonal steps (Dir >= 4) }
      if Dir >= 4 then
      begin
        if (not CellPassableFast(CurY * FGridW + NX)) or
           (not CellPassableFast(NY * FGridW + CurX)) then
          Continue;
      end;

      if UseWeights then
        ExtraCost := PByte(PAnsiChar(FWeightPtr) + NIdx)^
      else
        ExtraCost := 0;

      TentativeG := CurG + DIR_COST[Dir] + ExtraCost;
      if (MaxCost > 0) and (TentativeG > MaxCost) then
        Continue;

      if (FOpenStamp[NIdx] <> FCurrentGen) or (TentativeG < FGScore[NIdx]) then
      begin
        FGScore[NIdx] := TentativeG;
        FParent[NIdx] := CurIdx;
        HVal := OctileHeuristic(NX, NY, FGoalX, FGoalY);
        HeapPushOrDecrease(NIdx, TentativeG + HVal, HVal);
      end;
    end;
  end;

  Res.Found := False;
  Res.TotalCost := 0;
  Res.NodesExpanded := Expanded;
  Res.PathLength := 0;
  Res.Points := nil;
end;

function TPathWorkerScratch.SolveJPS(const Req: TPathRequest;
  var Res: TPathResult): Boolean;
var
  StartIdx, GoalIdx, CurIdx, CurF, CurH, CurG, PIdx: LongInt;
  CurX, CurY, PX, PY, DirX, DirY: Integer;
  JumpX, JumpY, JIdx: Integer;
  TentativeG, HVal, MaxCost, MaxNodes, Expanded: LongInt;

  procedure TryPushJump(JX, JY: Integer);
  begin
    JIdx := JY * FGridW + JX;
    if FClosedStamp[JIdx] = FCurrentGen then Exit;
    TentativeG := CurG + OctileHeuristic(CurX, CurY, JX, JY);
    if (MaxCost > 0) and (TentativeG > MaxCost) then Exit;
    if (FOpenStamp[JIdx] <> FCurrentGen) or (TentativeG < FGScore[JIdx]) then
    begin
      FGScore[JIdx] := TentativeG;
      FParent[JIdx] := CurIdx;
      HVal := OctileHeuristic(JX, JY, FGoalX, FGoalY);
      HeapPushOrDecrease(JIdx, TentativeG + HVal, HVal);
    end;
  end;

  procedure ProbeDir(DX, DY: Integer);
  begin
    if (DX <> 0) and (DY <> 0) then
    begin
      if JumpD(CurX, CurY, DX, DY, JumpX, JumpY) then
        TryPushJump(JumpX, JumpY);
    end
    else if DX <> 0 then
    begin
      if JumpH(CurX, CurY, DX, JumpX, JumpY) then
        TryPushJump(JumpX, JumpY);
    end
    else if DY <> 0 then
    begin
      if JumpV(CurX, CurY, DY, JumpX, JumpY) then
        TryPushJump(JumpX, JumpY);
    end;
  end;

begin
  Result := False;
  StartIdx := Integer(Req.StartY) * FGridW + Integer(Req.StartX);
  GoalIdx := Integer(Req.GoalY) * FGridW + Integer(Req.GoalX);
  MaxCost := Req.MaxCost;
  MaxNodes := Req.MaxNodes;
  Expanded := 0;

  FGScore[StartIdx] := 0;
  FParent[StartIdx] := -1;
  HVal := OctileHeuristic(Req.StartX, Req.StartY, FGoalX, FGoalY);
  HeapPushOrDecrease(StartIdx, HVal, HVal);

  while HeapPop(CurIdx, CurF, CurH) do
  begin
    if FClosedStamp[CurIdx] = FCurrentGen then
      Continue;
    FClosedStamp[CurIdx] := FCurrentGen;
    Inc(Expanded);

    if CurIdx = GoalIdx then
    begin
      Res.Found := True;
      Res.TotalCost := FGScore[GoalIdx];
      Res.NodesExpanded := Expanded;
      ReconstructPath(StartIdx, GoalIdx, Req.ExpandJPSCells, Req.SmoothPath, Res);
      Result := True;
      Exit;
    end;

    if (MaxNodes > 0) and (Expanded >= MaxNodes) then
      Break;

    CurG := FGScore[CurIdx];
    if (MaxCost > 0) and (CurG > MaxCost) then
      Continue;

    CurX := CurIdx mod FGridW;
    CurY := CurIdx div FGridW;
    PIdx := FParent[CurIdx];

    if PIdx < 0 then
    begin
      { Start node: probe all 8 directions in fixed deterministic order }
      ProbeDir( 0, -1);
      ProbeDir( 1,  0);
      ProbeDir( 0,  1);
      ProbeDir(-1,  0);
      ProbeDir( 1, -1);
      ProbeDir( 1,  1);
      ProbeDir(-1,  1);
      ProbeDir(-1, -1);
    end
    else
    begin
      PX := PIdx mod FGridW;
      PY := PIdx div FGridW;
      DirX := SignInt(CurX - PX);
      DirY := SignInt(CurY - PY);

      if (DirX <> 0) and (DirY <> 0) then
      begin
        { Diagonal arrival under strict no-corner-cutting: natural neighbors only }
        ProbeDir(DirX, 0);
        ProbeDir(0, DirY);
        ProbeDir(DirX, DirY);
      end
      else if DirX <> 0 then
      begin
        { Horizontal arrival }
        ProbeDir(DirX, 0);
        if (CurY > 0) and (not CellPassable(CurX - DirX, CurY - 1)) and
           CellPassable(CurX, CurY - 1) then
        begin
          ProbeDir(0, -1);
          ProbeDir(DirX, -1);
        end;
        if (CurY + 1 < FGridH) and (not CellPassable(CurX - DirX, CurY + 1)) and
           CellPassable(CurX, CurY + 1) then
        begin
          ProbeDir(0, 1);
          ProbeDir(DirX, 1);
        end;
      end
      else
      begin
        { Vertical arrival }
        ProbeDir(0, DirY);
        if (CurX > 0) and (not CellPassable(CurX - 1, CurY - DirY)) and
           CellPassable(CurX - 1, CurY) then
        begin
          ProbeDir(-1, 0);
          ProbeDir(-1, DirY);
        end;
        if (CurX + 1 < FGridW) and (not CellPassable(CurX + 1, CurY - DirY)) and
           CellPassable(CurX + 1, CurY) then
        begin
          ProbeDir(1, 0);
          ProbeDir(1, DirY);
        end;
      end;
    end;
  end;

  Res.Found := False;
  Res.TotalCost := 0;
  Res.NodesExpanded := Expanded;
  Res.PathLength := 0;
  Res.Points := nil;
end;

function TPathWorkerScratch.SolvePath(Snapshot: TPathGridSnapshot;
  const Req: TPathRequest; out Res: TPathResult): Boolean;
begin
  Res.RequestId := Req.RequestId;
  Res.UnitHandle := Req.UnitHandle;
  Res.Found := False;
  Res.TotalCost := 0;
  Res.NodesExpanded := 0;
  Res.PathLength := 0;
  Res.Points := nil;
  Res.AlgorithmUsed := Req.Algorithm;

  if (Snapshot = nil) or (Snapshot.CellCount <= 0) then
  begin
    Result := False;
    Exit;
  end;

  EnsureCapacity(Snapshot.CellCount);
  BeginQuery;

  FSnap := Snapshot;
  FGridW := Snapshot.Width;
  FGridH := Snapshot.Height;
  FPassPtr := Snapshot.PassMaskData;
  FPrioPtr := Snapshot.PriorityData;
  FWeightPtr := Snapshot.CostWeightData;
  FLayerMask := Req.LayerMask;
  FUnitPriority := Req.UnitPriority;
  FPriorityCmp := Req.PriorityCmp;
  FGoalX := Req.GoalX;
  FGoalY := Req.GoalY;

  { Validate start and goal bounds & passability }
  if (not CellPassable(Req.StartX, Req.StartY)) or
     (not CellPassable(Req.GoalX, Req.GoalY)) then
  begin
    Result := False;
    Exit;
  end;

  { Trivial start == goal }
  if (Req.StartX = Req.GoalX) and (Req.StartY = Req.GoalY) then
  begin
    Res.Found := True;
    Res.TotalCost := 0;
    Res.NodesExpanded := 1;
    Res.PathLength := 1;
    SetLength(Res.Points, 1);
    Res.Points[0].X := Req.StartX;
    Res.Points[0].Y := Req.StartY;
    Result := True;
    Exit;
  end;

  { JPS requires uniform terrain costs; automatically fall back to A* if weighted }
  if (Req.Algorithm = paJPS) and (not Snapshot.HasTerrainWeights) then
  begin
    Res.AlgorithmUsed := paJPS;
    Result := SolveJPS(Req, Res);
  end
  else
  begin
    Res.AlgorithmUsed := paAStar;
    Result := SolveAStar(Req, Res);
  end;
end;

{===============================================================================
  TPathWorkerThread
===============================================================================}

constructor TPathWorkerThread.Create(APool: TPathWorkerPool;
  AWorkerIndex, InitialGridCells: Integer);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FPool := APool;
  FWorkerIndex := AWorkerIndex;
  { Auto-reset wake event: guarantees exactly one wakeup per dispatched batch }
  FWakeEvent := CreateEvent(nil, False, False, nil);
  FScratch := TPathWorkerScratch.Create(InitialGridCells);
  {$IFDEF FPC}
  Start;
  {$ELSE}
  Resume;
  {$ENDIF}
end;

destructor TPathWorkerThread.Destroy;
begin
  if FWakeEvent <> 0 then
  begin
    CloseHandle(FWakeEvent);
    FWakeEvent := 0;
  end;
  FScratch.Free;
  FScratch := nil;
  inherited Destroy;
end;

procedure TPathWorkerThread.Execute;
var
  WaitHandles: array[0..1] of THandle;
  WaitRes: DWORD;
  JobIdx: LongInt;
  ReqPtr: PPathRequest;
  ResPtr: PPathResult;
begin
  WaitHandles[0] := FPool.FStopEvent;
  WaitHandles[1] := FWakeEvent;

  while not Terminated do
  begin
    WaitRes := WaitForMultipleObjects(2, PWOHandleArray(@WaitHandles[0]), False, INFINITE);
    if WaitRes = WAIT_OBJECT_0 then
      Break; { StopEvent signaled }
    if WaitRes <> (WAIT_OBJECT_0 + 1) then
      Break; { Unexpected wait error }

    { Lock-free atomic work stealing until batch is exhausted }
    while True do
    begin
      JobIdx := InterlockedIncrement(FPool.FNextJobIndex) - 1;
      if JobIdx >= FPool.FActiveBatchCount then
        Break;

      ReqPtr := PPathRequest(PAnsiChar(FPool.FActiveRequests) + JobIdx * SizeOf(TPathRequest));
      ResPtr := PPathResult(PAnsiChar(FPool.FActiveResults) + JobIdx * SizeOf(TPathResult));
      FScratch.SolvePath(FPool.FActiveSnapshot, ReqPtr^, ResPtr^);
    end;

    { Last worker exiting the batch signals completion }
    if InterlockedDecrement(FPool.FActiveWorkers) = 0 then
      SetEvent(FPool.FBatchDoneEvent);
  end;
end;

{===============================================================================
  TPathWorkerPool
===============================================================================}

constructor TPathWorkerPool.Create(AWorkerCount, InitialGridCells: Integer);
var
  I: Integer;
begin
  inherited Create;
  FWorkerCount := GetRecommendedPathfindThreads(AWorkerCount);
  FStopEvent := CreateEvent(nil, True, False, nil);
  FBatchDoneEvent := CreateEvent(nil, True, True, nil);
  FQueueLock := TCriticalSection.Create;
  FDispatchLock := TCriticalSection.Create;
  FCurrentSnapshot := nil;
  FOwnsSnapshot := False;
  FPendingCount := 0;
  FCompletedCount := 0;

  SetLength(FWorkers, FWorkerCount);
  for I := 0 to FWorkerCount - 1 do
    FWorkers[I] := TPathWorkerThread.Create(Self, I, InitialGridCells);
end;

class function TPathWorkerPool.CreateFromIni(const IniFileName: string;
  InitialGridCells: Integer): TPathWorkerPool;
var
  Cfg: TPathConfig;
begin
  Cfg := LoadPathfindConfigFromIni(IniFileName);
  Result := TPathWorkerPool.Create(Cfg.ThreadCount, InitialGridCells);
end;

destructor TPathWorkerPool.Destroy;
var
  I: Integer;
begin
  if FStopEvent <> 0 then
    SetEvent(FStopEvent);

  for I := 0 to High(FWorkers) do
  begin
    if FWorkers[I] <> nil then
    begin
      FWorkers[I].Terminate;
      FWorkers[I].WaitFor;
      FWorkers[I].Free;
      FWorkers[I] := nil;
    end;
  end;
  FWorkers := nil;

  if FOwnsSnapshot and (FCurrentSnapshot <> nil) then
    FCurrentSnapshot.Free;
  FCurrentSnapshot := nil;

  FPendingQueue := nil;
  FCompletedQueue := nil;

  FDispatchLock.Free;
  FQueueLock.Free;

  if FBatchDoneEvent <> 0 then
  begin
    CloseHandle(FBatchDoneEvent);
    FBatchDoneEvent := 0;
  end;
  if FStopEvent <> 0 then
  begin
    CloseHandle(FStopEvent);
    FStopEvent := 0;
  end;
  inherited Destroy;
end;

procedure TPathWorkerPool.PreallocateScratch(CellCount: Integer);
var
  I: Integer;
begin
  FDispatchLock.Enter;
  try
    for I := 0 to FWorkerCount - 1 do
      FWorkers[I].Scratch.EnsureCapacity(CellCount);
  finally
    FDispatchLock.Leave;
  end;
end;

procedure TPathWorkerPool.WakeWorkersForBatch(Count: Integer);
var
  I, NumToWake: Integer;
begin
  NumToWake := FWorkerCount;
  if Count < NumToWake then NumToWake := Count;
  if NumToWake < 1 then Exit;

  FNextJobIndex := 0;
  FActiveWorkers := NumToWake;
  ResetEvent(FBatchDoneEvent);

  for I := 0 to NumToWake - 1 do
    SetEvent(FWorkers[I].WakeEvent);

  WaitForSingleObject(FBatchDoneEvent, INFINITE);
end;

procedure TPathWorkerPool.SolveBatch(Snapshot: TPathGridSnapshot;
  const Requests: TPathRequestArray; out Results: TPathResultArray);
var
  Count: Integer;
begin
  Count := Length(Requests);
  SetLength(Results, Count);
  if (Count = 0) or (Snapshot = nil) then Exit;

  FDispatchLock.Enter;
  try
    FActiveSnapshot := Snapshot;
    FActiveRequests := @Requests[0];
    FActiveResults := @Results[0];
    FActiveBatchCount := Count;

    WakeWorkersForBatch(Count);

    FActiveSnapshot := nil;
    FActiveRequests := nil;
    FActiveResults := nil;
    FActiveBatchCount := 0;
  finally
    FDispatchLock.Leave;
  end;

  { Guarantee deterministic replay-safe ordering strictly by RequestId }
  SortPathResultsByRequestId(Results);
end;

procedure TPathWorkerPool.SetSnapshot(Snapshot: TPathGridSnapshot;
  TakeOwnership: Boolean);
begin
  FQueueLock.Enter;
  try
    if FOwnsSnapshot and (FCurrentSnapshot <> nil) and (FCurrentSnapshot <> Snapshot) then
      FCurrentSnapshot.Free;
    FCurrentSnapshot := Snapshot;
    FOwnsSnapshot := TakeOwnership;
  finally
    FQueueLock.Leave;
  end;
end;

procedure TPathWorkerPool.EnqueueRequest(const Req: TPathRequest);
var
  NewCap: Integer;
begin
  FQueueLock.Enter;
  try
    if FPendingCount >= Length(FPendingQueue) then
    begin
      NewCap := Length(FPendingQueue) * 2;
      if NewCap < 64 then NewCap := 64;
      SetLength(FPendingQueue, NewCap);
    end;
    FPendingQueue[FPendingCount] := Req;
    Inc(FPendingCount);
  finally
    FQueueLock.Leave;
  end;
end;

procedure TPathWorkerPool.DispatchQueuedBatch;
var
  Snap: TPathGridSnapshot;
  BatchReqs: TPathRequestArray;
  BatchRes: TPathResultArray;
  I, N, NeededCap: Integer;
begin
  FQueueLock.Enter;
  try
    Snap := FCurrentSnapshot;
    N := FPendingCount;
    if (N = 0) or (Snap = nil) then Exit;
    SetLength(BatchReqs, N);
    for I := 0 to N - 1 do
      BatchReqs[I] := FPendingQueue[I];
    FPendingCount := 0;
  finally
    FQueueLock.Leave;
  end;

  SolveBatch(Snap, BatchReqs, BatchRes);

  FQueueLock.Enter;
  try
    NeededCap := FCompletedCount + N;
    if NeededCap > Length(FCompletedQueue) then
      SetLength(FCompletedQueue, NeededCap);
    for I := 0 to N - 1 do
      FCompletedQueue[FCompletedCount + I] := BatchRes[I];
    Inc(FCompletedCount, N);
  finally
    FQueueLock.Leave;
  end;
end;

procedure TPathWorkerPool.FlushCompleted(out Results: TPathResultArray);
var
  I, N: Integer;
begin
  FQueueLock.Enter;
  try
    N := FCompletedCount;
    SetLength(Results, N);
    for I := 0 to N - 1 do
      Results[I] := FCompletedQueue[I];
    FCompletedCount := 0;
  finally
    FQueueLock.Leave;
  end;
  SortPathResultsByRequestId(Results);
end;

function TPathWorkerPool.PendingCount: Integer;
begin
  FQueueLock.Enter;
  try
    Result := FPendingCount;
  finally
    FQueueLock.Leave;
  end;
end;

{===============================================================================
  Deterministic Battle Map Generator, Self-Test & Multi-Core Benchmark
===============================================================================}

function BuildTestBattleMap(Width, Height: Integer; Seed: LongWord): TPathGridSnapshot;
var
  State: LongWord;
  X, Y, I, RX, RY, RW, RH, RiverX, BridgeIdx, BridgeY, WallX, WallY, GatePos: Integer;
begin
  State := Seed;
  Result := TPathGridSnapshot.Create(Width, Height, 1, 16);
  Result.Clear(PATH_LAYER_TERRAIN or PATH_LAYER_SKY, 0);

  { 1. Winding river splitting the battlefield (water-passable only) }
  for Y := 0 to Height - 1 do
  begin
    RiverX := (Width div 2) + Round(Sin(Y * 0.025) * (Width * 0.08));
    for X := RiverX - 5 to RiverX + 5 do
    begin
      if (X >= 0) and (X < Width) then
        Result.SetCell(X, Y, PATH_LAYER_WATER or PATH_LAYER_SKY, 4, 0);
    end;
  end;

  { 2. Four fortified stone bridges across the river }
  for BridgeIdx := 1 to 4 do
  begin
    BridgeY := (Height * BridgeIdx) div 5;
    RiverX := (Width div 2) + Round(Sin(BridgeY * 0.025) * (Width * 0.08));
    Result.SetRect(RiverX - 7, BridgeY - 3, RiverX + 7, BridgeY + 3,
      PATH_LAYER_TERRAIN or PATH_LAYER_BRIDGE or PATH_LAYER_SKY, 0, 0);
  end;

  { 3. Two fortified bastion walls with narrow choke gates }
  for I := 0 to 1 do
  begin
    if I = 0 then WallX := Width div 4 else WallX := (Width * 3) div 4;
    Result.SetRect(WallX - 1, Height div 6, WallX + 1, (Height * 5) div 6,
      PATH_LAYER_SKY, 5, 0);
    { Carve 3 gates in each bastion line }
    for GatePos := 1 to 3 do
    begin
      WallY := (Height div 6) + (((Height * 4) div 6) * GatePos) div 4;
      Result.SetRect(WallX - 2, WallY - 3, WallX + 2, WallY + 3,
        PATH_LAYER_TERRAIN or PATH_LAYER_SKY, 0, 0);
    end;
  end;

  { 4. Scattered forests, rock outcrops, and village building footprints }
  for I := 0 to (Width * Height) div 900 do
  begin
    RX := Integer(XorShift32(State) mod LongWord(Width - 16)) + 4;
    RY := Integer(XorShift32(State) mod LongWord(Height - 16)) + 4;
    RW := Integer(XorShift32(State) mod 11) + 4;
    RH := Integer(XorShift32(State) mod 11) + 4;
    { Keep bridge corridors clear }
    if Abs(RX - (Width div 2)) < 24 then Continue;
    Result.SetRect(RX, RY, RX + RW, RY + RH, PATH_LAYER_SKY, 3, 0);
  end;

  { 5. Small rocky scatter obstacles }
  for I := 0 to (Width * Height) div 350 do
  begin
    RX := Integer(XorShift32(State) mod LongWord(Width - 4)) + 2;
    RY := Integer(XorShift32(State) mod LongWord(Height - 4)) + 2;
    if (Result.IsPassable(RX, RY, PATH_LAYER_TERRAIN, 1, ppcAlways)) and
       ((Result.GetPassMask(RX, RY) and PATH_LAYER_BRIDGE) = 0) then
      Result.SetCell(RX, RY, PATH_LAYER_SKY, 3, 0);
  end;

  Result.Seal(1);
end;

procedure GenerateBenchmarkRequests(Snapshot: TPathGridSnapshot; Count: Integer;
  Algorithm: TPathAlgorithm; Seed: LongWord; out Requests: TPathRequestArray);
var
  State: LongWord;
  I, SX, SY, GX, GY, Attempts, W, H: Integer;
begin
  State := Seed;
  W := Snapshot.Width;
  H := Snapshot.Height;
  SetLength(Requests, Count);

  for I := 0 to Count - 1 do
  begin
    { Pick a guaranteed passable start cell }
    Attempts := 0;
    repeat
      if (I mod 2) = 0 then
        SX := Integer(XorShift32(State) mod LongWord(W div 2 - 12)) + 4
      else
        SX := Integer(XorShift32(State) mod LongWord(W - 8)) + 4;
      SY := Integer(XorShift32(State) mod LongWord(H - 8)) + 4;
      Inc(Attempts);
    until Snapshot.IsPassable(SX, SY, PATH_LAYER_TERRAIN, 1, ppcAlways) or (Attempts > 64);

    { Pick a guaranteed passable goal cell (70% cross-river marches, 30% tactical) }
    Attempts := 0;
    repeat
      if (I mod 10) < 7 then
      begin
        if SX < (W div 2) then
          GX := (W div 2) + 12 + Integer(XorShift32(State) mod LongWord(W div 2 - 16))
        else
          GX := 4 + Integer(XorShift32(State) mod LongWord(W div 2 - 16));
      end
      else
        GX := Integer(XorShift32(State) mod LongWord(W - 8)) + 4;
      GY := Integer(XorShift32(State) mod LongWord(H - 8)) + 4;
      Inc(Attempts);
    until Snapshot.IsPassable(GX, GY, PATH_LAYER_TERRAIN, 1, ppcAlways) or (Attempts > 64);

    Requests[I] := MakePathRequest(LongWord(I + 1), SmallInt(SX), SmallInt(SY),
      SmallInt(GX), SmallInt(GY), Algorithm, PATH_LAYER_TERRAIN);
  end;
end;

function ValidateExpandedPath(Snapshot: TPathGridSnapshot; const Req: TPathRequest;
  const Res: TPathResult; out ErrMsg: string): Boolean;
var
  I, DX, DY, SumCost: Integer;
begin
  Result := False;
  if not Res.Found then
  begin
    Result := True;
    Exit;
  end;
  if Res.PathLength < 1 then
  begin
    ErrMsg := 'Found=True but PathLength < 1';
    Exit;
  end;
  if (Res.Points[0].X <> Req.StartX) or (Res.Points[0].Y <> Req.StartY) then
  begin
    ErrMsg := 'Path start coordinate mismatch';
    Exit;
  end;
  if (Res.Points[Res.PathLength - 1].X <> Req.GoalX) or
     (Res.Points[Res.PathLength - 1].Y <> Req.GoalY) then
  begin
    ErrMsg := 'Path goal coordinate mismatch';
    Exit;
  end;

  SumCost := 0;
  for I := 0 to Res.PathLength - 1 do
  begin
    if not Snapshot.IsPassable(Res.Points[I].X, Res.Points[I].Y,
      Req.LayerMask, Req.UnitPriority, Req.PriorityCmp) then
    begin
      ErrMsg := Format('Path step %d (%d,%d) is impassable',
        [I, Res.Points[I].X, Res.Points[I].Y]);
      Exit;
    end;
    if I > 0 then
    begin
      DX := Abs(Res.Points[I].X - Res.Points[I - 1].X);
      DY := Abs(Res.Points[I].Y - Res.Points[I - 1].Y);
      if (DX > 1) or (DY > 1) or ((DX = 0) and (DY = 0)) then
      begin
        ErrMsg := Format('Non-adjacent step at index %d', [I]);
        Exit;
      end;
      if (DX = 1) and (DY = 1) then
      begin
        if (not Snapshot.IsPassable(Res.Points[I].X, Res.Points[I - 1].Y,
              Req.LayerMask, Req.UnitPriority, Req.PriorityCmp)) or
           (not Snapshot.IsPassable(Res.Points[I - 1].X, Res.Points[I].Y,
              Req.LayerMask, Req.UnitPriority, Req.PriorityCmp)) then
        begin
          ErrMsg := Format('Corner-cut detected at step %d', [I]);
          Exit;
        end;
        Inc(SumCost, PATH_COST_DIAGONAL);
      end
      else
        Inc(SumCost, PATH_COST_STRAIGHT);
    end;
  end;

  if SumCost <> Res.TotalCost then
  begin
    ErrMsg := Format('Cost mismatch: summed=%d vs reported=%d', [SumCost, Res.TotalCost]);
    Exit;
  end;
  Result := True;
end;

function RunPathfindMTSelfTest(out FailureReason: string): Boolean;
var
  Snap: TPathGridSnapshot;
  Scratch: TPathWorkerScratch;
  Pool1, PoolN: TPathWorkerPool;
  ReqsAStar, ReqsJPS, ShuffledReqs: TPathRequestArray;
  ResAStar, ResJPS, Res1, ResN, AsyncRes: TPathResultArray;
  Req: TPathRequest;
  ResA, ResB: TPathResult;
  I, J: Integer;
  State: LongWord;
  TmpReq: TPathRequest;
  ErrStr: string;
begin
  Result := False;
  FailureReason := '';
  Snap := BuildTestBattleMap(128, 128, $12345678);
  Scratch := TPathWorkerScratch.Create(Snap.CellCount);
  try
    { 1. Cross-verify JPS optimal cost == Binary-Heap A* optimal cost on 64 queries }
    GenerateBenchmarkRequests(Snap, 64, paAStar, $ABCDEF01, ReqsAStar);
    SetLength(ReqsJPS, Length(ReqsAStar));
    for I := 0 to High(ReqsAStar) do
    begin
      ReqsJPS[I] := ReqsAStar[I];
      ReqsJPS[I].Algorithm := paJPS;
      ReqsJPS[I].ExpandJPSCells := True;

      Scratch.SolvePath(Snap, ReqsAStar[I], ResA);
      Scratch.SolvePath(Snap, ReqsJPS[I], ResB);

      if ResA.Found <> ResB.Found then
      begin
        FailureReason := Format('Query %d: Found mismatch (A*=%d, JPS=%d)',
          [I, Ord(ResA.Found), Ord(ResB.Found)]);
        Exit;
      end;
      if ResA.Found and (ResA.TotalCost <> ResB.TotalCost) then
      begin
        FailureReason := Format('Query %d: Optimal cost mismatch (A*=%d, JPS=%d)',
          [I, ResA.TotalCost, ResB.TotalCost]);
        Exit;
      end;
      if not ValidateExpandedPath(Snap, ReqsAStar[I], ResA, ErrStr) then
      begin
        FailureReason := Format('A* query %d invalid: %s', [I, ErrStr]);
        Exit;
      end;
      if not ValidateExpandedPath(Snap, ReqsJPS[I], ResB, ErrStr) then
      begin
        FailureReason := Format('JPS query %d invalid: %s', [I, ErrStr]);
        Exit;
      end;
    end;

    { 2. Verify layer isolation (Sky passes over walls/water; Water stays in river) }
    Req := MakePathRequest(9001, 10, 10, 118, 118, paJPS, PATH_LAYER_SKY);
    if not Scratch.SolvePath(Snap, Req, ResA) or (not ResA.Found) then
    begin
      FailureReason := 'Sky layer failed to traverse battlefield';
      Exit;
    end;
    if ResA.TotalCost <> OctileHeuristic(10, 10, 118, 118) then
    begin
      FailureReason := 'Sky layer did not find direct octile-optimal path';
      Exit;
    end;

    { 3. Verify 1-thread vs N-thread determinism with shuffled RequestIds }
    SetLength(ShuffledReqs, Length(ReqsJPS));
    for I := 0 to High(ReqsJPS) do
      ShuffledReqs[I] := ReqsJPS[I];
    State := $CAFEBABE;
    for I := High(ShuffledReqs) downto 1 do
    begin
      J := Integer(XorShift32(State) mod LongWord(I + 1));
      TmpReq := ShuffledReqs[I];
      ShuffledReqs[I] := ShuffledReqs[J];
      ShuffledReqs[J] := TmpReq;
    end;

    Pool1 := TPathWorkerPool.Create(1, Snap.CellCount);
    PoolN := TPathWorkerPool.Create(GetRecommendedPathfindThreads(0), Snap.CellCount);
    try
      Pool1.SolveBatch(Snap, ReqsJPS, Res1);
      PoolN.SolveBatch(Snap, ShuffledReqs, ResN);

      if not ChecksumsEqual(ComputeBatchChecksum(Res1), ComputeBatchChecksum(ResN)) then
      begin
        FailureReason := 'Determinism failure: 1-thread vs N-thread checksum mismatch';
        Exit;
      end;

      { Verify strict RequestId ascending sort }
      for I := 1 to High(ResN) do
        if ResN[I - 1].RequestId >= ResN[I].RequestId then
        begin
          FailureReason := 'Results not strictly sorted by RequestId';
          Exit;
        end;

      { 4. Verify async queue API (EnqueueRequest -> DispatchQueuedBatch -> FlushCompleted) }
      PoolN.SetSnapshot(Snap, False);
      for I := 0 to 15 do
        PoolN.EnqueueRequest(ShuffledReqs[I]);
      PoolN.DispatchQueuedBatch;
      PoolN.FlushCompleted(AsyncRes);
      if Length(AsyncRes) <> 16 then
      begin
        FailureReason := Format('Async flush returned %d items (expected 16)', [Length(AsyncRes)]);
        Exit;
      end;
      for I := 1 to High(AsyncRes) do
        if AsyncRes[I - 1].RequestId >= AsyncRes[I].RequestId then
        begin
          FailureReason := 'Async flushed results not sorted by RequestId';
          Exit;
        end;

      { Ensure A* batch also matches 1T vs NT }
      Pool1.SolveBatch(Snap, ReqsAStar, ResAStar);
      PoolN.SolveBatch(Snap, ReqsAStar, ResJPS);
      if not ChecksumsEqual(ComputeBatchChecksum(ResAStar), ComputeBatchChecksum(ResJPS)) then
      begin
        FailureReason := 'A* determinism failure: 1T vs NT mismatch';
        Exit;
      end;
    finally
      PoolN.Free;
      Pool1.Free;
    end;

    Result := True;
  finally
    Scratch.Free;
    Snap.Free;
  end;
end;

function RunPathfindMTBenchmark(WorkerThreads: Integer; Algorithm: TPathAlgorithm;
  GridSize, PathCount: Integer; Seed: LongWord): TPathBenchmarkStats;
var
  Snap: TPathGridSnapshot;
  Reqs, ShuffledReqs: TPathRequestArray;
  Res1, ResN: TPathResultArray;
  Pool1, PoolN: TPathWorkerPool;
  T0, T1: Int64;
  I, J: Integer;
  State: LongWord;
  TmpReq: TPathRequest;
  FailMsg: string;
begin
  FillChar(Result, SizeOf(Result), 0);
  if GridSize < 64 then GridSize := 64;
  if PathCount < 1 then PathCount := 100;

  Result.GridWidth := GridSize;
  Result.GridHeight := GridSize;
  Result.PathCount := PathCount;
  Result.LogicalCPUs := GetLogicalCPUCount;
  Result.WorkerThreads := GetRecommendedPathfindThreads(WorkerThreads);
  Result.Algorithm := Algorithm;
  Result.SelfTestPassed := RunPathfindMTSelfTest(FailMsg);

  Snap := BuildTestBattleMap(GridSize, GridSize, Seed);
  try
    GenerateBenchmarkRequests(Snap, PathCount, Algorithm, Seed xor $5A5A5A5A, Reqs);

    { Build a deterministically shuffled copy for N-thread run to verify RequestId sorting }
    SetLength(ShuffledReqs, PathCount);
    for I := 0 to PathCount - 1 do
      ShuffledReqs[I] := Reqs[I];
    State := Seed xor $DEADBEEF;
    for I := PathCount - 1 downto 1 do
    begin
      J := Integer(XorShift32(State) mod LongWord(I + 1));
      TmpReq := ShuffledReqs[I];
      ShuffledReqs[I] := ShuffledReqs[J];
      ShuffledReqs[J] := TmpReq;
    end;

    Pool1 := TPathWorkerPool.Create(1, Snap.CellCount);
    PoolN := TPathWorkerPool.Create(Result.WorkerThreads, Snap.CellCount);
    try
      { Pre-allocate scratch buffers before timing (steady-state zero-alloc pathfinding) }
      Pool1.PreallocateScratch(Snap.CellCount);
      PoolN.PreallocateScratch(Snap.CellCount);

      { 1-thread baseline measurement }
      T0 := QueryHighResTicks;
      Pool1.SolveBatch(Snap, Reqs, Res1);
      T1 := QueryHighResTicks;
      Result.SingleThreadMs := ElapsedMsBetween(T0, T1);
      if Result.SingleThreadMs < 0.001 then Result.SingleThreadMs := 0.001;

      { N-thread parallel measurement }
      T0 := QueryHighResTicks;
      PoolN.SolveBatch(Snap, ShuffledReqs, ResN);
      T1 := QueryHighResTicks;
      Result.MultiThreadMs := ElapsedMsBetween(T0, T1);
      if Result.MultiThreadMs < 0.001 then Result.MultiThreadMs := 0.001;

      Result.Speedup := Result.SingleThreadMs / Result.MultiThreadMs;
      Result.SinglePathsPerSec := (PathCount * 1000.0) / Result.SingleThreadMs;
      Result.MultiPathsPerSec := (PathCount * 1000.0) / Result.MultiThreadMs;

      Result.ChecksumSingle := ComputeBatchChecksum(Res1);
      Result.ChecksumMulti := ComputeBatchChecksum(ResN);
      Result.DeterministicMatch := ChecksumsEqual(Result.ChecksumSingle, Result.ChecksumMulti);

      for I := 0 to PathCount - 1 do
      begin
        if ResN[I].Found then Inc(Result.FoundCount);
        Result.TotalNodesExpanded := Result.TotalNodesExpanded + ResN[I].NodesExpanded;
        Result.TotalPathCost := Result.TotalPathCost + ResN[I].TotalCost;
      end;
    finally
      PoolN.Free;
      Pool1.Free;
    end;
  finally
    Snap.Free;
  end;
end;

function FormatBenchmarkReport(const Stats: TPathBenchmarkStats): string;
var
  AlgName: string;
begin
  if Stats.Algorithm = paJPS then AlgName := 'JPS (Jump Point Search)'
  else AlgName := 'Binary-Heap A*';

  Result :=
    Format('=== Cossacks 3 MT Pathfinding Benchmark (%s) ==='#13#10, [AlgName]) +
    Format('Map Grid           : %dx%d (%d cells)'#13#10,
      [Stats.GridWidth, Stats.GridHeight, Stats.GridWidth * Stats.GridHeight]) +
    Format('Simultaneous Paths : %d (Found: %d)'#13#10, [Stats.PathCount, Stats.FoundCount]) +
    Format('Host Logical CPUs  : %d | Worker Pool Threads: %d'#13#10,
      [Stats.LogicalCPUs, Stats.WorkerThreads]) +
    Format('1-Thread Elapsed   : %.2f ms (%.0f paths/sec)'#13#10,
      [Stats.SingleThreadMs, Stats.SinglePathsPerSec]) +
    Format('%d-Thread Elapsed  : %.2f ms (%.0f paths/sec)'#13#10,
      [Stats.WorkerThreads, Stats.MultiThreadMs, Stats.MultiPathsPerSec]) +
    Format('Multi-Core Speedup : %.2fx'#13#10, [Stats.Speedup]) +
    Format('Total Nodes Exp.   : %d | Total Path Cost: %d'#13#10,
      [Stats.TotalNodesExpanded, Stats.TotalPathCost]) +
    Format('Checksum (1T / NT) : %s / %s'#13#10,
      [ChecksumToHex(Stats.ChecksumSingle), ChecksumToHex(Stats.ChecksumMulti)]) +
    Format('Deterministic Match: %s | Self-Test: %s'#13#10,
      [BoolToStr(Stats.DeterministicMatch, True), BoolToStr(Stats.SelfTestPassed, True)]);
end;

end.
