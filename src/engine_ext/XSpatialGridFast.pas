unit XSpatialGridFast;

{===============================================================================
  Cossacks 3 Engine Extension: Fast Flat Spatial Grid & AI Budget Scheduler
  File: src/engine_ext/XSpatialGridFast.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Design Highlights:
    1. TFastSpatialGrid (Zero-Allocation Flat Uniform Grid, SoA Layout):
       - Contiguous intrusive singly-linked cell chains (CellHead[], UnitNext[])
         paired with parallel flat unit arrays (UnitId[], UnitPosX[], UnitPosY[],
         UnitTeam[], UnitFlags[]).
       - ZERO heap allocations per tick during Clear, InsertUnit, RebuildFromUnits,
         QueryRadius, QueryRect, and FindNearestEnemy once pre-reserved.
       - O(N) full-army rebuild (~0.2 ms for 20,000 units).
       - Exact circle filtering with IEEE-754 Double squared distance (bit-exact
         for Single coordinates on both Win32 x87 and Win64 SSE2), team bitmask,
         required/excluded flag masks, self-exclusion, and optional deterministic
         ascending UnitId ordering for lockstep multiplayer & replay safety.
       - Expanding Chebyshev-ring FindNearestEnemy with mathematically exact
         ring-wall and per-cell AABB early-out + deterministic UnitId tie-break.
    2. TAIBudgetScheduler (Time-Sliced AI & Formation Governor):
       - Splits heavy 8-player AI, formation, economy, and idle-unit scan work
         across simulation ticks within a strict configurable millisecond budget
         (MaxBudgetMs via QPC) or deterministic work-unit budget (lockstep mode).
       - Supports resumable chunked cursors, priority tiers (Critical..Low),
         round-robin per-player fairness, staggered phase offsets, and starvation
         prevention via deferral aging (MaxDeferTicks) with zero per-tick allocs.
    3. Built-in Verification & 20,000-Unit Battle Benchmark:
       - RunSpatialGridFastSelfTest validates 1,000 random QueryRadius queries,
         1,000 random FindNearestEnemy queries, 200 QueryRect queries, insertion-
         order determinism, TAIBudgetScheduler governance, and runs the live
         20,000-unit rebuild + 5,000 combat targeting query benchmark.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils;

const
  SPATIAL_FAST_VERSION       = '1.1.0';
  SPATIAL_INVALID_INDEX      = -1;
  SPATIAL_MAX_TEAMS          = 32;
  SPATIAL_DEFAULT_CAPACITY   = 24576;
  SPATIAL_DEFAULT_SCRATCH    = 4096;
  SPATIAL_TEAM_MASK_ALL      = LongWord($FFFFFFFF);

  { Reinforced-inspired kindb unit category bitmasks for O(1) cell pruning }
  SPATIAL_KIND_MASK_NONE     = LongWord($00000000);
  SPATIAL_KIND_MASK_ALL      = LongWord($FFFFFFFF);
  SPATIAL_KIND_INFANTRY      = LongWord($00000001);
  SPATIAL_KIND_CAVALRY       = LongWord($00000002);
  SPATIAL_KIND_ARTILLERY     = LongWord($00000004);
  SPATIAL_KIND_PEASANT       = LongWord($00000008);
  SPATIAL_KIND_SHIP          = LongWord($00000010);
  SPATIAL_KIND_BUILDING      = LongWord($00000020);
  SPATIAL_KIND_WALL          = LongWord($00000040);
  SPATIAL_KIND_MINE          = LongWord($00000080);
  SPATIAL_KIND_TOWER         = LongWord($00000100);
  SPATIAL_KIND_PRIEST        = LongWord($00000200);
  SPATIAL_KIND_OFFICER       = LongWord($00000400);
  SPATIAL_KIND_DRUMMER       = LongWord($00000800);
  SPATIAL_KIND_FLAGBEARER    = LongWord($00001000);
  SPATIAL_KIND_HERO          = LongWord($00002000);
  SPATIAL_KIND_RESOURCE      = LongWord($00004000);
  SPATIAL_KIND_OTHER         = LongWord($00008000);

  { Unit classification & state flags for fast cache-local filtering }
  UNIT_FLAG_NONE             = LongWord($00000000);
  UNIT_FLAG_ALIVE            = LongWord($00000001);
  UNIT_FLAG_MILITARY         = LongWord($00000002);
  UNIT_FLAG_BUILDING         = LongWord($00000004);
  UNIT_FLAG_PEASANT          = LongWord($00000008);
  UNIT_FLAG_SHIP             = LongWord($00000010);
  UNIT_FLAG_ARTILLERY        = LongWord($00000020);
  UNIT_FLAG_FLYING           = LongWord($00000040);
  UNIT_FLAG_SELECTABLE       = LongWord($00000080);
  UNIT_FLAG_ATTACKABLE       = LongWord($00000100);
  UNIT_FLAG_IDLE             = LongWord($00000200);
  UNIT_FLAG_FORMATION        = LongWord($00000400);
  UNIT_FLAG_GARRISONED       = LongWord($00000800);

  { AI Scheduler limits and defaults }
  AI_SCHED_MAX_PLAYERS       = 8;
  AI_SCHED_DEFAULT_MAX_TASKS = 512;
  AI_SCHED_DEFAULT_BUDGET_MS = 2.0;
  AI_SCHED_DEFAULT_DEFER_MAX = 15;

  {$IFDEF CPUX86_64}
  SPATIAL_FAST_ARCH          = 'x86_64';
  {$ELSE}
  SPATIAL_FAST_ARCH          = 'i386';
  {$ENDIF}

type
  {$IFNDEF FPC}
  PtrInt = Integer;
  PtrUInt = Cardinal;
  {$ENDIF}

  { Flat pointer array types for zero-overhead indexed access in inner loops }
  TSpatialLongIntBuf  = array[0..$07FFFFFF] of LongInt;
  PSpatialLongIntBuf  = ^TSpatialLongIntBuf;
  TSpatialLongWordBuf = array[0..$07FFFFFF] of LongWord;
  PSpatialLongWordBuf = ^TSpatialLongWordBuf;
  TSpatialSingleBuf   = array[0..$07FFFFFF] of Single;
  PSpatialSingleBuf   = ^TSpatialSingleBuf;
  TSpatialByteBuf     = array[0..$0FFFFFFF] of Byte;
  PSpatialByteBuf     = ^TSpatialByteBuf;
  TSpatialPointerBuf  = array[0..$03FFFFFF] of Pointer;
  PSpatialPointerBuf  = ^TSpatialPointerBuf;

  TSpatialLongIntArray  = array of LongInt;
  TSpatialLongWordArray = array of LongWord;
  TSpatialSingleArray   = array of Single;
  TSpatialByteArray     = array of Byte;
  TSpatialPointerArray  = array of Pointer;

  { Compact fixed-width input record for O(N) bulk grid rebuild }
  TSpatialUnitInput = record
    UnitId: LongInt;
    PosX: Single;
    PosY: Single;
    Team: Byte;
    Reserved1: Byte;
    Reserved2: Word;
    Flags: LongWord;
  end;
  PSpatialUnitInput = ^TSpatialUnitInput;
  TSpatialUnitInputBuf = array[0..$01FFFFFF] of TSpatialUnitInput;
  PSpatialUnitInputBuf = ^TSpatialUnitInputBuf;
  TSpatialUnitInputArray = array of TSpatialUnitInput;

  { Extended input record carrying kindb bitmask, bounding radius, and ObjPtr }
  TSpatialUnitInputEx = record
    UnitId: LongInt;
    PosX: Single;
    PosY: Single;
    BoundRad: Single;
    Team: Byte;
    Reserved1: Byte;
    Reserved2: Word;
    Flags: LongWord;
    KindMask: LongWord;
    ObjPtr: Pointer;
  end;
  PSpatialUnitInputEx = ^TSpatialUnitInputEx;
  TSpatialUnitInputExBuf = array[0..$01FFFFFF] of TSpatialUnitInputEx;
  PSpatialUnitInputExBuf = ^TSpatialUnitInputExBuf;
  TSpatialUnitInputExArray = array of TSpatialUnitInputEx;

  { Filter specification shared by QueryRadius, QueryRect, and FindNearest }
  TSpatialQueryFilter = record
    TeamMask: LongWord;
    RequiredFlags: LongWord;
    ExcludedFlags: LongWord;
    ExcludeUnitId: LongInt;
  end;

  { Result of expanding-ring nearest-unit / nearest-enemy search }
  TSpatialNearestResult = record
    Found: Boolean;
    SlotIndex: LongInt;
    UnitId: LongInt;
    DistSq: Single;
    DistSqExact: Double;
    PosX: Single;
    PosY: Single;
    Team: Byte;
    Flags: LongWord;
    CellsVisited: LongInt;
    UnitsChecked: LongInt;
    KindMask: LongWord;
    ObjPtr: Pointer;
  end;

  { Diagnostic grid occupancy & allocation counters }
  TSpatialGridStats = record
    UnitCount: LongInt;
    UnitCapacity: LongInt;
    GridWidth: LongInt;
    GridHeight: LongInt;
    TotalCells: LongInt;
    OccupiedCells: LongInt;
    MaxUnitsInCell: LongInt;
    AvgUnitsPerOccupiedCell: Double;
    CellSize: Single;
    HeapReallocations: Int64;
    TotalRebuilds: Int64;
    TotalRadiusQueries: Int64;
    TotalNearestQueries: Int64;
  end;

  { 64-bit deterministic checksum (Win32/Win64 safe without UInt64) }
  TSpatialChecksum64 = record
    Lo: LongWord;
    Hi: LongWord;
  end;

  {=============================================================================
    TFastSpatialGrid - Zero-Allocation Flat Uniform Spatial Grid
  =============================================================================}
  TFastSpatialGrid = class(TObject)
  private
    FMinX: Single;
    FMinY: Single;
    FWorldWidth: Single;
    FWorldHeight: Single;
    FCellSize: Single;
    FInvCellSize: Single;
    FGridWidth: LongInt;
    FGridHeight: LongInt;
    FTotalCells: LongInt;

    FUnitCount: LongInt;
    FCapacity: LongInt;
    FMaxUnitBoundRad: Single;

    { Structure-of-Arrays contiguous storage }
    FCellHead: TSpatialLongIntArray;
    FCellTeamMask: TSpatialLongWordArray;
    FCellFlagsOr: TSpatialLongWordArray;
    FCellKindMask: TSpatialLongWordArray;
    FUnitNext: TSpatialLongIntArray;
    FUnitId: TSpatialLongIntArray;
    FUnitPosX: TSpatialSingleArray;
    FUnitPosY: TSpatialSingleArray;
    FUnitTeam: TSpatialByteArray;
    FUnitFlags: TSpatialLongWordArray;
    FUnitKindMask: TSpatialLongWordArray;
    FUnitObjPtr: TSpatialPointerArray;
    FUnitBoundRad: TSpatialSingleArray;
    {$IFDEF FPC}{$IFNDEF LINUX}
    FUnitCellIdx: TSpatialLongIntArray;
    {$ENDIF}{$ENDIF}

    { Reusable scratch buffers for deterministic UnitId / slot sorting }
    FQueryScratch: TSpatialLongIntArray;
    FQueryScratchAux: TSpatialLongIntArray;
    FQueryScratchCap: LongInt;

    { Diagnostic counters }
    FHeapReallocations: Int64;
    FTotalRebuilds: Int64;
    FTotalRadiusQueries: Int64;
    FTotalNearestQueries: Int64;

    procedure EnsureUnitCapacity(RequiredCap: LongInt);
    procedure EnsureScratchCapacity(RequiredCap: LongInt);
    function WorldXToCell(X: Single): LongInt;
    function WorldYToCell(Y: Single): LongInt;
  public
    constructor Create(AMinX, AMinY, AWorldWidth, AWorldHeight, ACellSize: Single;
      AInitialUnitCapacity: LongInt = SPATIAL_DEFAULT_CAPACITY);
    destructor Destroy; override;

    { Pre-allocate SoA arrays once during map load for 0 allocs per tick }
    procedure ReserveUnits(ACapacity: LongInt);
    procedure ReserveQueryScratch(ACapacity: LongInt);
    procedure ResetDiagnostics;

    { O(TotalCells) flat memset reset; zero heap allocations }
    procedure Clear;

    { O(1) unit insertion into flat intrusive cell list }
    function InsertUnit(AUnitId: LongInt; APosX, APosY: Single;
      ATeam: Byte; AFlags: LongWord): LongInt;
    function InsertUnitEx(AUnitId: LongInt; APosX, APosY: Single;
      ATeam: Byte; AFlags, AKindMask: LongWord;
      AObjPtr: Pointer = nil; ABoundRad: Single = 0.0): LongInt;

    { O(N) full-army rebuild from flat TSpatialUnitInput array; zero allocs }
    procedure RebuildFromUnits(const Units: array of TSpatialUnitInput;
      ACount: LongInt); overload;
    procedure RebuildFromUnits(UnitsPtr: PSpatialUnitInput;
      ACount: LongInt); overload;
    procedure RebuildFromUnitsEx(const Units: array of TSpatialUnitInputEx;
      ACount: LongInt); overload;
    procedure RebuildFromUnitsEx(UnitsPtr: PSpatialUnitInputEx;
      ACount: LongInt); overload;

    { Exact circle query with team/flag masks and deterministic UnitId sorting }
    function QueryRadius(CenterX, CenterY, Radius: Single;
      const Filter: TSpatialQueryFilter;
      var OutUnitIds: array of LongInt;
      MaxResults: LongInt;
      SortByUnitId: Boolean = True): LongInt; overload;

    function QueryRadius(CenterX, CenterY, Radius: Single;
      TeamMask, RequiredFlags, ExcludedFlags: LongWord;
      ExcludeUnitId: LongInt;
      var OutUnitIds: array of LongInt;
      MaxResults: LongInt;
      SortByUnitId: Boolean = True): LongInt; overload;

    { Axis-aligned world rectangle query (box selection / region scans) }
    function QueryRect(MinX, MinY, MaxX, MaxY: Single;
      const Filter: TSpatialQueryFilter;
      var OutUnitIds: array of LongInt;
      MaxResults: LongInt;
      SortByUnitId: Boolean = True): LongInt;

    { Expanding-ring exact nearest-unit query with deterministic UnitId tie-break }
    function FindNearest(CenterX, CenterY, MaxRadius: Single;
      const Filter: TSpatialQueryFilter;
      out Res: TSpatialNearestResult): Boolean;

    { Combat targeting convenience wrapper: excludes MyTeam and SelfUnitId }
    function FindNearestEnemy(CenterX, CenterY, MaxRadius: Single;
      MyTeam: Byte;
      RequiredFlags: LongWord;
      ExcludedFlags: LongWord;
      SelfUnitId: LongInt;
      out Res: TSpatialNearestResult;
      ValidTeamsMask: LongWord = SPATIAL_TEAM_MASK_ALL): Boolean;

    { Reinforced kindb spatial queries: O(1) cell bitmask pruning + annulus + early-out }
    function HasAnyInRadius(CenterX, CenterY, Radius: Single;
      const Filter: TSpatialQueryFilter;
      KindMask: LongWord = SPATIAL_KIND_MASK_ALL): Boolean;

    function FindNearestKind(CenterX, CenterY, MinRadius, MaxRadius: Single;
      const Filter: TSpatialQueryFilter;
      KindMask: LongWord;
      out Res: TSpatialNearestResult): Boolean;

    function QueryRadiusKind(CenterX, CenterY, MinRadius, MaxRadius: Single;
      const Filter: TSpatialQueryFilter;
      KindMask: LongWord;
      var OutItems: array of LongInt;
      MaxResults: LongInt;
      ReturnSlots: Boolean = False;
      SortByUnitId: Boolean = True): LongInt;

    function QueryRadiusWithBounds(CenterX, CenterY, Radius: Single;
      const Filter: TSpatialQueryFilter;
      KindMask: LongWord;
      var OutSlots: array of LongInt;
      MaxResults: LongInt;
      SortByUnitId: Boolean = True): LongInt;

    { Direct slot inspection helpers (read-only access to SoA arrays) }
    function GetUnitId(Slot: LongInt): LongInt;
    function GetUnitPosX(Slot: LongInt): Single;
    function GetUnitPosY(Slot: LongInt): Single;
    function GetUnitTeam(Slot: LongInt): Byte;
    function GetUnitFlags(Slot: LongInt): LongWord;
    function GetUnitKindMask(Slot: LongInt): LongWord;
    function GetUnitObjPtr(Slot: LongInt): Pointer;
    function GetUnitBoundRad(Slot: LongInt): Single;
    function GetCellHead(CellX, CellY: LongInt): LongInt;
    function GetCellTeamMask(CellX, CellY: LongInt): LongWord;
    function GetCellFlagsOr(CellX, CellY: LongInt): LongWord;
    function GetCellKindMask(CellX, CellY: LongInt): LongWord;
    function GetUnitNext(Slot: LongInt): LongInt;

    function GetStats: TSpatialGridStats;

    property MinX: Single read FMinX;
    property MinY: Single read FMinY;
    property WorldWidth: Single read FWorldWidth;
    property WorldHeight: Single read FWorldHeight;
    property CellSize: Single read FCellSize;
    property GridWidth: LongInt read FGridWidth;
    property GridHeight: LongInt read FGridHeight;
    property TotalCells: LongInt read FTotalCells;
    property UnitCount: LongInt read FUnitCount;
    property Capacity: LongInt read FCapacity;
    property MaxUnitBoundRad: Single read FMaxUnitBoundRad;
    property HeapReallocations: Int64 read FHeapReallocations;
  end;

  {=============================================================================
    TAIBudgetScheduler - Time-Sliced AI & Formation Tick Governor
  =============================================================================}
  TAITaskPriority = (
    atpLow,       { Idle peasant scan, long-term scouting }
    atpNormal,    { Economy, production, upgrades }
    atpHigh,      { Formation geometry, active army orders }
    atpCritical   { Under-attack defense, urgent combat targeting }
  );

  TAITaskCategory = (
    atcCombat,
    atcFormation,
    atcIdleScan,
    atcEconomy,
    atcCustom
  );

  TAISchedulerBudgetMode = (
    sbWallClockQPC,   { Strict wall-clock millisecond budget via QPC }
    sbWorkUnits,      { Deterministic work-unit cap (lockstep multiplayer safe) }
    sbHybrid          { Enforces BOTH wall-clock ms cap and work-unit cap }
  );

  TAITaskContext = record
    TaskId: LongInt;
    OwnerPlayer: Byte;
    Category: TAITaskCategory;
    Priority: TAITaskPriority;
    CurrentTick: Int64;
    Cursor: LongInt;
    ItemCount: LongInt;
    SliceSize: LongInt;
    BudgetRemainingMs: Double;
    WorkUnitsRemaining: LongInt;
    UserData: PtrInt;
    CompletedPass: Boolean;
    WorkUnitsSpent: LongInt;
  end;

  TAITaskProc   = procedure(var Ctx: TAITaskContext);
  TAITaskMethod = procedure(var Ctx: TAITaskContext) of object;

  TAITaskSlot = record
    Active: Boolean;
    Enabled: Boolean;
    TaskId: LongInt;
    OwnerPlayer: Byte;
    Category: TAITaskCategory;
    BasePriority: TAITaskPriority;
    IntervalTicks: LongInt;      { 0 = one-shot, >0 = periodic repeat }
    NextRunTick: Int64;
    ReadySinceTick: Int64;
    LastRunTick: Int64;
    InProgress: Boolean;         { True when mid-pass across ticks (Cursor > 0) }
    Cursor: LongInt;
    ItemCount: LongInt;
    SliceSize: LongInt;
    EstimatedWorkUnits: LongInt;
    UserData: PtrInt;
    ProcCallback: TAITaskProc;
    MethodCallback: TAITaskMethod;
    TotalRuns: Int64;
    TotalSlices: Int64;
    TotalDeferrals: Int64;
  end;

  TAISchedulerTickStats = record
    TickIndex: Int64;
    TasksCompleted: LongInt;
    SlicesExecuted: LongInt;
    TasksDeferred: LongInt;
    ElapsedMs: Double;
    BudgetMs: Double;
    BudgetExceeded: Boolean;
    WorkUnitsUsed: LongInt;
    WorkUnitsCap: LongInt;
    PerPlayerSlices: array[0..AI_SCHED_MAX_PLAYERS - 1] of LongInt;
    TraceChecksum: TSpatialChecksum64;
  end;

  TAISchedulerStats = record
    ActiveTasks: LongInt;
    MaxTasks: LongInt;
    TotalTicks: Int64;
    TotalTasksCompleted: Int64;
    TotalSlicesExecuted: Int64;
    TotalDeferrals: Int64;
    OverBudgetTicks: Int64;
    AvgTickMs: Double;
    MaxTickMs: Double;
    MaxDeferralAge: Int64;
    LastTick: TAISchedulerTickStats;
  end;

  TAIBudgetScheduler = class(TObject)
  private
    FSlots: array of TAITaskSlot;
    FMaxTasks: LongInt;
    FActiveCount: LongInt;
    FNextTaskId: LongInt;

    FBudgetMode: TAISchedulerBudgetMode;
    FMaxBudgetMs: Double;
    FMaxWorkUnitsPerTick: LongInt;
    FMinSlicesPerTick: LongInt;
    FMaxSlicesPerTick: LongInt;
    FMaxDeferTicks: LongInt;
    FPerPlayerFairness: Boolean;
    FRoundRobinPlayer: Byte;

    { QPC clock state (with deterministic manual clock override for testing) }
    FQpcFreq: Int64;
    FManualClock: Boolean;
    FManualTick: Int64;
    FManualFreq: Int64;

    { Lifetime telemetry }
    FTotalTicks: Int64;
    FTotalTasksCompleted: Int64;
    FTotalSlicesExecuted: Int64;
    FTotalDeferrals: Int64;
    FOverBudgetTicks: Int64;
    FTotalElapsedMs: Double;
    FMaxTickMs: Double;
    FMaxDeferralAge: Int64;
    FLastTickStats: TAISchedulerTickStats;

    { Pre-allocated selection scratch (zero per-tick heap allocations) }
    FSlotRanThisTick: array of Byte;

    function NowQpc: Int64;
    function TicksToMs(DeltaTicks: Int64): Double;
    function FindFreeSlot: LongInt;
    function FindSlotByTaskId(ATaskId: LongInt): LongInt;
    function EffectivePriorityScore(const Slot: TAITaskSlot;
      CurrentTick: Int64; PreferredPlayer: Byte): LongInt;
    function SelectNextCandidate(CurrentTick: Int64;
      PreferredPlayer: Byte; AllowRepeatSameSlot: Boolean): LongInt;
  public
    constructor Create(AMaxBudgetMs: Double = AI_SCHED_DEFAULT_BUDGET_MS;
      AMaxTasks: LongInt = AI_SCHED_DEFAULT_MAX_TASKS);
    destructor Destroy; override;

    { Clock control (manual mode enables deterministic timing tests) }
    procedure SetManualClockMode(AEnabled: Boolean; AFreqHz: Int64 = 10000000);
    procedure SetManualClockTick(ATick: Int64);
    procedure AdvanceManualClockMs(ADeltaMs: Double);

    { Task registration (returns TaskId > 0, or -1 if pool is full) }
    function RegisterTask(AOwnerPlayer: Byte;
      ACategory: TAITaskCategory;
      APriority: TAITaskPriority;
      AIntervalTicks: LongInt;
      AItemCount: LongInt;
      ASliceSize: LongInt;
      AEstimatedWorkUnits: LongInt;
      AProc: TAITaskProc;
      AUserData: PtrInt = 0;
      APhaseOffsetTicks: LongInt = 0): LongInt;

    function RegisterMethodTask(AOwnerPlayer: Byte;
      ACategory: TAITaskCategory;
      APriority: TAITaskPriority;
      AIntervalTicks: LongInt;
      AItemCount: LongInt;
      ASliceSize: LongInt;
      AEstimatedWorkUnits: LongInt;
      AMethod: TAITaskMethod;
      AUserData: PtrInt = 0;
      APhaseOffsetTicks: LongInt = 0): LongInt;

    function UnregisterTask(ATaskId: LongInt): Boolean;
    function SetTaskEnabled(ATaskId: LongInt; AEnabled: Boolean): Boolean;
    function UpdateTaskItemCount(ATaskId: LongInt; AItemCount: LongInt): Boolean;
    procedure ClearAllTasks;
    procedure ResetStats;

    { Execute one simulation tick's governed slice of AI/formation work }
    function ExecuteTick(CurrentTick: Int64): TAISchedulerTickStats;

    function GetStats: TAISchedulerStats;

    property BudgetMode: TAISchedulerBudgetMode read FBudgetMode write FBudgetMode;
    property MaxBudgetMs: Double read FMaxBudgetMs write FMaxBudgetMs;
    property MaxWorkUnitsPerTick: LongInt read FMaxWorkUnitsPerTick write FMaxWorkUnitsPerTick;
    property MinSlicesPerTick: LongInt read FMinSlicesPerTick write FMinSlicesPerTick;
    property MaxSlicesPerTick: LongInt read FMaxSlicesPerTick write FMaxSlicesPerTick;
    property MaxDeferTicks: LongInt read FMaxDeferTicks write FMaxDeferTicks;
    property PerPlayerFairness: Boolean read FPerPlayerFairness write FPerPlayerFairness;
    property ActiveTaskCount: LongInt read FActiveCount;
  end;

  {=============================================================================
    Benchmark & Self-Test Diagnostics
  =============================================================================}
  TSpatialBenchmarkStats = record
    UnitCount: LongInt;
    TeamCount: LongInt;
    WorldSize: Single;
    CellSize: Single;
    GridWidth: LongInt;
    GridHeight: LongInt;
    RebuildIterations: LongInt;
    AvgRebuildMs: Double;
    MinRebuildMs: Double;
    NearestQueryCount: LongInt;
    NearestSearchRadius: Single;
    NearestTotalMs: Double;
    NearestAvgUs: Double;
    NearestFoundCount: LongInt;
    NearestAvgCellsVisited: Double;
    NearestAvgUnitsChecked: Double;
    RadiusQueryCount: LongInt;
    RadiusSearchDist: Single;
    RadiusTotalMs: Double;
    RadiusAvgUs: Double;
    RadiusTotalMatches: Int64;
    CombinedTickMs: Double;
    BruteForceSampleCount: LongInt;
    BruteForceEst5000Ms: Double;
    SpeedupVsBruteForce: Double;
    HeapReallocsDuringBench: Int64;
    SchedulerTicks: LongInt;
    SchedulerBudgetMs: Double;
    SchedulerAvgTickMs: Double;
    SchedulerMaxTickMs: Double;
    SchedulerTotalSlices: Int64;
    ResultChecksum: TSpatialChecksum64;
  end;

{ Helper constructors & deterministic checksum utilities }
function TeamToMask(ATeam: Byte): LongWord;
function EnemyMaskForTeam(ATeam: Byte;
  ValidTeamsMask: LongWord = SPATIAL_TEAM_MASK_ALL): LongWord;
function MakeSpatialFilter(ATeamMask: LongWord = SPATIAL_TEAM_MASK_ALL;
  ARequiredFlags: LongWord = UNIT_FLAG_NONE;
  AExcludedFlags: LongWord = UNIT_FLAG_NONE;
  AExcludeUnitId: LongInt = SPATIAL_INVALID_INDEX): TSpatialQueryFilter;
function ChecksumToHex(const C: TSpatialChecksum64): string;
function ChecksumsEqual(const A, B: TSpatialChecksum64): Boolean;

{ Shared zero-allocation spatial grid singleton pool (freed in finalization) }
function AcquireSharedSpatialGrid(AMinX, AMinY, AWorldWidth, AWorldHeight, ACellSize: Single;
  AInitialUnitCapacity: LongInt = SPATIAL_DEFAULT_CAPACITY): TFastSpatialGrid;
function GetSharedSpatialGrid: TFastSpatialGrid;
procedure ReleaseSharedSpatialGrid;
function IsSharedSpatialGridFresh(ATickStamp: Int64; AWorldTag: PtrUInt): Boolean;
procedure MarkSharedSpatialGridFresh(ATickStamp: Int64; AWorldTag: PtrUInt);
procedure InvalidateSharedSpatialGrid;

{ Live 20,000-unit benchmark & full self-test suite }
function RunSpatialGridFastBenchmark(AUnitCount: LongInt = 20000;
  ANearestQueries: LongInt = 5000;
  ARadiusQueries: LongInt = 1000): TSpatialBenchmarkStats;
function FormatSpatialBenchmarkReport(const Bench: TSpatialBenchmarkStats): string;
function RunSpatialGridFastSelfTest(out Report: string): Boolean;

implementation

{$IFDEF FPC}{$IFNDEF LINUX}
uses
  XBatchRenderer, XPortSettings;
{$ENDIF}{$ENDIF}

const
  SORT_INSERTION_THRESHOLD = 24;
  {$IFDEF FPC}{$IFNDEF LINUX}
  SPATIAL_PARALLEL_REBUILD_MIN = 1024;
  {$ENDIF}{$ENDIF}

{$IFDEF FPC}{$IFNDEF LINUX}
type
  TSpatialMaxRadSlot = record
    MaxRad: Single;
    Pad: array[0..59] of Byte; { 64-byte cache-line isolation per worker }
  end;

  PSpatialRebuildCtx = ^TSpatialRebuildCtx;
  TSpatialRebuildCtx = record
    UnitsBasic: PSpatialUnitInputBuf;
    UnitsEx: PSpatialUnitInputExBuf;
    Count: LongInt;
    GridWidth: LongInt;
    GridHeight: LongInt;
    MinX: Single;
    MinY: Single;
    InvCell: Single;
    pCellHead: PSpatialLongIntBuf;
    pCellTeamMask: PSpatialLongWordBuf;
    pCellFlagsOr: PSpatialLongWordBuf;
    pCellKindMask: PSpatialLongWordBuf;
    pUnitNext: PSpatialLongIntBuf;
    pUnitId: PSpatialLongIntBuf;
    pUnitCellIdx: PSpatialLongIntBuf;
    pPosX: PSpatialSingleBuf;
    pPosY: PSpatialSingleBuf;
    pBoundRad: PSpatialSingleBuf;
    pTeam: PSpatialByteBuf;
    pFlags: PSpatialLongWordBuf;
    pKindMask: PSpatialLongWordBuf;
    pObjPtr: PSpatialPointerBuf;
    WorkerMaxRad: array[0..FRAME_POOL_MAX_WORKERS] of TSpatialMaxRadSlot;
  end;

procedure SpatialPrepBasicWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSpatialRebuildCtx;
  I, CX, CY, GW, GH: LongInt;
  MinXLoc, MinYLoc, InvCell, RelX, RelY: Single;
  Src: PSpatialUnitInput;
  pUnitId, pUnitCellIdx: PSpatialLongIntBuf;
  pPosX, pPosY, pBoundRad: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  pObjPtr: PSpatialPointerBuf;
  T: Byte;
begin
  Ctx := PSpatialRebuildCtx(Context);
  GW := Ctx^.GridWidth;
  GH := Ctx^.GridHeight;
  MinXLoc := Ctx^.MinX;
  MinYLoc := Ctx^.MinY;
  InvCell := Ctx^.InvCell;
  pUnitId := Ctx^.pUnitId;
  pUnitCellIdx := Ctx^.pUnitCellIdx;
  pPosX := Ctx^.pPosX;
  pPosY := Ctx^.pPosY;
  pBoundRad := Ctx^.pBoundRad;
  pTeam := Ctx^.pTeam;
  pFlags := Ctx^.pFlags;
  pKindMask := Ctx^.pKindMask;
  pObjPtr := Ctx^.pObjPtr;

  Src := @Ctx^.UnitsBasic^[StartIdx];
  for I := StartIdx to EndIdx - 1 do
  begin
    RelX := (Src^.PosX - MinXLoc) * InvCell;
    if RelX <= 0.0 then
      CX := 0
    else
    begin
      CX := Trunc(RelX);
      if CX >= GW then
        CX := GW - 1;
    end;

    RelY := (Src^.PosY - MinYLoc) * InvCell;
    if RelY <= 0.0 then
      CY := 0
    else
    begin
      CY := Trunc(RelY);
      if CY >= GH then
        CY := GH - 1;
    end;

    pUnitCellIdx^[I] := CY * GW + CX;

    T := Src^.Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;

    pUnitId^[I] := Src^.UnitId;
    pPosX^[I] := Src^.PosX;
    pPosY^[I] := Src^.PosY;
    pTeam^[I] := T;
    pFlags^[I] := Src^.Flags;
    pKindMask^[I] := SPATIAL_KIND_MASK_ALL;
    pObjPtr^[I] := nil;
    pBoundRad^[I] := 0.0;
    Inc(Src);
  end;
end;

procedure SpatialBinBasicWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSpatialRebuildCtx;
  CellStart, CellCount, I, Cnt, CellIdx: LongInt;
  pCellHead, pUnitNext, pUnitCellIdx: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask, pFlags: PSpatialLongWordBuf;
  pTeam: PSpatialByteBuf;
begin
  Ctx := PSpatialRebuildCtx(Context);
  CellStart := StartIdx;
  CellCount := EndIdx - StartIdx;
  if CellCount <= 0 then
    Exit;

  pCellHead := Ctx^.pCellHead;
  pCellTeamMask := Ctx^.pCellTeamMask;
  pCellFlagsOr := Ctx^.pCellFlagsOr;
  pCellKindMask := Ctx^.pCellKindMask;
  pUnitNext := Ctx^.pUnitNext;
  pUnitCellIdx := Ctx^.pUnitCellIdx;
  pTeam := Ctx^.pTeam;
  pFlags := Ctx^.pFlags;
  Cnt := Ctx^.Count;

  FillChar(pCellHead^[CellStart], CellCount * SizeOf(LongInt), $FF);
  FillChar(pCellTeamMask^[CellStart], CellCount * SizeOf(LongWord), 0);
  FillChar(pCellFlagsOr^[CellStart], CellCount * SizeOf(LongWord), 0);
  FillChar(pCellKindMask^[CellStart], CellCount * SizeOf(LongWord), 0);

  for I := 0 to Cnt - 1 do
  begin
    CellIdx := pUnitCellIdx^[I];
    if LongWord(CellIdx - CellStart) < LongWord(CellCount) then
    begin
      pUnitNext^[I] := pCellHead^[CellIdx];
      pCellHead^[CellIdx] := I;
      pCellTeamMask^[CellIdx] := pCellTeamMask^[CellIdx] or (LongWord(1) shl pTeam^[I]);
      pCellFlagsOr^[CellIdx] := pCellFlagsOr^[CellIdx] or pFlags^[I];
      pCellKindMask^[CellIdx] := SPATIAL_KIND_MASK_ALL;
    end;
  end;
end;

procedure SpatialPrepExWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSpatialRebuildCtx;
  I, CX, CY, GW, GH: LongInt;
  MinXLoc, MinYLoc, InvCell, RelX, RelY, BRad, LocalMaxRad: Single;
  Src: PSpatialUnitInputEx;
  pUnitId, pUnitCellIdx: PSpatialLongIntBuf;
  pPosX, pPosY, pBoundRad: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  pObjPtr: PSpatialPointerBuf;
  T: Byte;
begin
  Ctx := PSpatialRebuildCtx(Context);
  GW := Ctx^.GridWidth;
  GH := Ctx^.GridHeight;
  MinXLoc := Ctx^.MinX;
  MinYLoc := Ctx^.MinY;
  InvCell := Ctx^.InvCell;
  pUnitId := Ctx^.pUnitId;
  pUnitCellIdx := Ctx^.pUnitCellIdx;
  pPosX := Ctx^.pPosX;
  pPosY := Ctx^.pPosY;
  pBoundRad := Ctx^.pBoundRad;
  pTeam := Ctx^.pTeam;
  pFlags := Ctx^.pFlags;
  pKindMask := Ctx^.pKindMask;
  pObjPtr := Ctx^.pObjPtr;
  LocalMaxRad := 0.0;

  Src := @Ctx^.UnitsEx^[StartIdx];
  for I := StartIdx to EndIdx - 1 do
  begin
    RelX := (Src^.PosX - MinXLoc) * InvCell;
    if RelX <= 0.0 then
      CX := 0
    else
    begin
      CX := Trunc(RelX);
      if CX >= GW then
        CX := GW - 1;
    end;

    RelY := (Src^.PosY - MinYLoc) * InvCell;
    if RelY <= 0.0 then
      CY := 0
    else
    begin
      CY := Trunc(RelY);
      if CY >= GH then
        CY := GH - 1;
    end;

    pUnitCellIdx^[I] := CY * GW + CX;

    T := Src^.Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;

    BRad := Src^.BoundRad;
    if BRad < 0.0 then
      BRad := 0.0;
    if BRad > LocalMaxRad then
      LocalMaxRad := BRad;

    pUnitId^[I] := Src^.UnitId;
    pPosX^[I] := Src^.PosX;
    pPosY^[I] := Src^.PosY;
    pTeam^[I] := T;
    pFlags^[I] := Src^.Flags;
    pKindMask^[I] := Src^.KindMask;
    pObjPtr^[I] := Src^.ObjPtr;
    pBoundRad^[I] := BRad;
    Inc(Src);
  end;
  Ctx^.WorkerMaxRad[WorkerIdx].MaxRad := LocalMaxRad;
end;

procedure SpatialBinExWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PSpatialRebuildCtx;
  CellStart, CellCount, I, Cnt, CellIdx: LongInt;
  pCellHead, pUnitNext, pUnitCellIdx: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask, pFlags, pKindMask: PSpatialLongWordBuf;
  pTeam: PSpatialByteBuf;
begin
  Ctx := PSpatialRebuildCtx(Context);
  CellStart := StartIdx;
  CellCount := EndIdx - StartIdx;
  if CellCount <= 0 then
    Exit;

  pCellHead := Ctx^.pCellHead;
  pCellTeamMask := Ctx^.pCellTeamMask;
  pCellFlagsOr := Ctx^.pCellFlagsOr;
  pCellKindMask := Ctx^.pCellKindMask;
  pUnitNext := Ctx^.pUnitNext;
  pUnitCellIdx := Ctx^.pUnitCellIdx;
  pTeam := Ctx^.pTeam;
  pFlags := Ctx^.pFlags;
  pKindMask := Ctx^.pKindMask;
  Cnt := Ctx^.Count;

  FillChar(pCellHead^[CellStart], CellCount * SizeOf(LongInt), $FF);
  FillChar(pCellTeamMask^[CellStart], CellCount * SizeOf(LongWord), 0);
  FillChar(pCellFlagsOr^[CellStart], CellCount * SizeOf(LongWord), 0);
  FillChar(pCellKindMask^[CellStart], CellCount * SizeOf(LongWord), 0);

  for I := 0 to Cnt - 1 do
  begin
    CellIdx := pUnitCellIdx^[I];
    if LongWord(CellIdx - CellStart) < LongWord(CellCount) then
    begin
      pUnitNext^[I] := pCellHead^[CellIdx];
      pCellHead^[CellIdx] := I;
      pCellTeamMask^[CellIdx] := pCellTeamMask^[CellIdx] or (LongWord(1) shl pTeam^[I]);
      pCellFlagsOr^[CellIdx] := pCellFlagsOr^[CellIdx] or pFlags^[I];
      pCellKindMask^[CellIdx] := pCellKindMask^[CellIdx] or pKindMask^[I];
    end;
  end;
end;
{$ENDIF}{$ENDIF}

{===============================================================================
  Internal Utilities (Locale-Invariant Formatting, Deterministic Sorting & RNG)
===============================================================================}

procedure HashInit(out C: TSpatialChecksum64);
begin
  C.Lo := LongWord($811C9DC5);
  C.Hi := LongWord($6A09E667);
end;

procedure HashMixU32(var C: TSpatialChecksum64; Value: LongWord);
var
  L, H: LongWord;
begin
  L := (C.Lo xor Value) * LongWord($9E3779B1);
  L := (L shl 13) or (L shr 19);
  H := (C.Hi xor (L + Value)) * LongWord($85EBCA77);
  H := (H shl 15) or (H shr 17);
  C.Lo := L xor (H shr 11);
  C.Hi := H xor (L shr 7);
end;

procedure HashMixI32(var C: TSpatialChecksum64; Value: LongInt);
begin
  HashMixU32(C, LongWord(Value));
end;

function ChecksumToHex(const C: TSpatialChecksum64): string;
begin
  Result := IntToHex(C.Hi, 8) + IntToHex(C.Lo, 8);
end;

function ChecksumsEqual(const A, B: TSpatialChecksum64): Boolean;
begin
  Result := (A.Lo = B.Lo) and (A.Hi = B.Hi);
end;

function FormatFixed(Value: Double; Decimals: Integer): string;
var
  Neg: Boolean;
  Scale, Scaled, IntPart, FracPart: Int64;
  I: Integer;
  FracStr: string;
begin
  Neg := Value < 0.0;
  if Neg then
    Value := -Value;
  Scale := 1;
  for I := 1 to Decimals do
    Scale := Scale * 10;
  Scaled := Trunc(Value * Scale + 0.5);
  IntPart := Scaled div Scale;
  FracPart := Scaled mod Scale;
  if Decimals <= 0 then
    Result := IntToStr(IntPart)
  else
  begin
    FracStr := IntToStr(FracPart);
    while Length(FracStr) < Decimals do
      FracStr := '0' + FracStr;
    Result := IntToStr(IntPart) + '.' + FracStr;
  end;
  if Neg and (Scaled <> 0) then
    Result := '-' + Result;
end;

function TeamToMask(ATeam: Byte): LongWord;
begin
  if ATeam < SPATIAL_MAX_TEAMS then
    Result := LongWord(1) shl ATeam
  else
    Result := 0;
end;

function EnemyMaskForTeam(ATeam: Byte; ValidTeamsMask: LongWord): LongWord;
begin
  Result := ValidTeamsMask and (not TeamToMask(ATeam));
end;

function MakeSpatialFilter(ATeamMask, ARequiredFlags, AExcludedFlags: LongWord;
  AExcludeUnitId: LongInt): TSpatialQueryFilter;
begin
  Result.TeamMask := ATeamMask;
  Result.RequiredFlags := ARequiredFlags;
  Result.ExcludedFlags := AExcludedFlags;
  Result.ExcludeUnitId := AExcludeUnitId;
end;

{ Deterministic xorshift32 PRNG for self-tests and reproducible benchmarks }
function XorShiftNext(var State: LongWord): LongWord;
begin
  State := State xor (State shl 13);
  State := State xor (State shr 17);
  State := State xor (State shl 5);
  Result := State;
end;

function XorShiftFloat01(var State: LongWord): Single;
var
  Bits: LongWord;
begin
  { 24-bit mantissa precision in [0, 1) }
  Bits := XorShiftNext(State) and LongWord($00FFFFFF);
  Result := Bits * (1.0 / 16777216.0);
end;

{ Zero-allocation iterative Quicksort + Insertion Sort for ascending LongInt IDs }
procedure SortLongIntAscending(Data: PSpatialLongIntBuf; Count: LongInt);
var
  StackLo: array[0..63] of LongInt;
  StackHi: array[0..63] of LongInt;
  Top, Lo, Hi, I, J, Mid: LongInt;
  Pivot, Tmp: LongInt;
  Ordered: Boolean;
begin
  if Count <= 1 then
    Exit;

  { O(N) fast check when already sorted }
  Ordered := True;
  for I := 1 to Count - 1 do
  begin
    if Data^[I - 1] > Data^[I] then
    begin
      Ordered := False;
      Break;
    end;
  end;
  if Ordered then
    Exit;

  Top := 0;
  StackLo[0] := 0;
  StackHi[0] := Count - 1;

  while Top >= 0 do
  begin
    Lo := StackLo[Top];
    Hi := StackHi[Top];
    Dec(Top);

    while (Hi - Lo) > SORT_INSERTION_THRESHOLD do
    begin
      { Median-of-three pivot selection }
      Mid := Lo + ((Hi - Lo) shr 1);
      if Data^[Mid] < Data^[Lo] then
      begin
        Tmp := Data^[Lo]; Data^[Lo] := Data^[Mid]; Data^[Mid] := Tmp;
      end;
      if Data^[Hi] < Data^[Lo] then
      begin
        Tmp := Data^[Lo]; Data^[Lo] := Data^[Hi]; Data^[Hi] := Tmp;
      end;
      if Data^[Hi] < Data^[Mid] then
      begin
        Tmp := Data^[Mid]; Data^[Mid] := Data^[Hi]; Data^[Hi] := Tmp;
      end;

      Pivot := Data^[Mid];
      I := Lo;
      J := Hi;
      while I <= J do
      begin
        while Data^[I] < Pivot do Inc(I);
        while Data^[J] > Pivot do Dec(J);
        if I <= J then
        begin
          Tmp := Data^[I]; Data^[I] := Data^[J]; Data^[J] := Tmp;
          Inc(I);
          Dec(J);
        end;
      end;

      { Push larger partition onto bounded stack, loop on smaller (O(log N) stack) }
      if (J - Lo) < (Hi - I) then
      begin
        if I < Hi then
        begin
          Inc(Top);
          StackLo[Top] := I;
          StackHi[Top] := Hi;
        end;
        Hi := J;
      end
      else
      begin
        if Lo < J then
        begin
          Inc(Top);
          StackLo[Top] := Lo;
          StackHi[Top] := J;
        end;
        Lo := I;
      end;
    end;

    { Insertion sort small partition }
    for I := Lo + 1 to Hi do
    begin
      Tmp := Data^[I];
      J := I - 1;
      while (J >= Lo) and (Data^[J] > Tmp) do
      begin
        Data^[J + 1] := Data^[J];
        Dec(J);
      end;
      Data^[J + 1] := Tmp;
    end;
  end;
end;

{ Zero-allocation iterative Quicksort + Insertion Sort for (Key, Aux) pairs }
procedure SortLongIntPairsAscending(Keys, Aux: PSpatialLongIntBuf; Count: LongInt);
var
  StackLo: array[0..63] of LongInt;
  StackHi: array[0..63] of LongInt;
  Top, Lo, Hi, I, J, Mid: LongInt;
  Pivot, TmpKey, TmpAux: LongInt;
  Ordered: Boolean;
begin
  if Count <= 1 then
    Exit;

  Ordered := True;
  for I := 1 to Count - 1 do
  begin
    if Keys^[I - 1] > Keys^[I] then
    begin
      Ordered := False;
      Break;
    end;
  end;
  if Ordered then
    Exit;

  Top := 0;
  StackLo[0] := 0;
  StackHi[0] := Count - 1;

  while Top >= 0 do
  begin
    Lo := StackLo[Top];
    Hi := StackHi[Top];
    Dec(Top);

    while (Hi - Lo) > SORT_INSERTION_THRESHOLD do
    begin
      Mid := Lo + ((Hi - Lo) shr 1);
      if Keys^[Mid] < Keys^[Lo] then
      begin
        TmpKey := Keys^[Lo]; Keys^[Lo] := Keys^[Mid]; Keys^[Mid] := TmpKey;
        TmpAux := Aux^[Lo];  Aux^[Lo]  := Aux^[Mid];  Aux^[Mid]  := TmpAux;
      end;
      if Keys^[Hi] < Keys^[Lo] then
      begin
        TmpKey := Keys^[Lo]; Keys^[Lo] := Keys^[Hi]; Keys^[Hi] := TmpKey;
        TmpAux := Aux^[Lo];  Aux^[Lo]  := Aux^[Hi];  Aux^[Hi]  := TmpAux;
      end;
      if Keys^[Hi] < Keys^[Mid] then
      begin
        TmpKey := Keys^[Mid]; Keys^[Mid] := Keys^[Hi]; Keys^[Hi] := TmpKey;
        TmpAux := Aux^[Mid];  Aux^[Mid]  := Aux^[Hi];  Aux^[Hi]  := TmpAux;
      end;

      Pivot := Keys^[Mid];
      I := Lo;
      J := Hi;
      while I <= J do
      begin
        while Keys^[I] < Pivot do Inc(I);
        while Keys^[J] > Pivot do Dec(J);
        if I <= J then
        begin
          TmpKey := Keys^[I]; Keys^[I] := Keys^[J]; Keys^[J] := TmpKey;
          TmpAux := Aux^[I];  Aux^[I]  := Aux^[J];  Aux^[J]  := TmpAux;
          Inc(I);
          Dec(J);
        end;
      end;

      if (J - Lo) < (Hi - I) then
      begin
        if I < Hi then
        begin
          Inc(Top);
          StackLo[Top] := I;
          StackHi[Top] := Hi;
        end;
        Hi := J;
      end
      else
      begin
        if Lo < J then
        begin
          Inc(Top);
          StackLo[Top] := Lo;
          StackHi[Top] := J;
        end;
        Lo := I;
      end;
    end;

    for I := Lo + 1 to Hi do
    begin
      TmpKey := Keys^[I];
      TmpAux := Aux^[I];
      J := I - 1;
      while (J >= Lo) and (Keys^[J] > TmpKey) do
      begin
        Keys^[J + 1] := Keys^[J];
        Aux^[J + 1] := Aux^[J];
        Dec(J);
      end;
      Keys^[J + 1] := TmpKey;
      Aux^[J + 1] := TmpAux;
    end;
  end;
end;

function QueryQpcNow: Int64;
begin
  if not QueryPerformanceCounter(Result) then
  begin
    {$IFDEF FPC}
    Result := Int64(GetTickCount64) * 1000;
    {$ELSE}
    Result := Int64(GetTickCount) * 1000;
    {$ENDIF}
  end;
end;

function QueryQpcFreq: Int64;
begin
  if (not QueryPerformanceFrequency(Result)) or (Result <= 0) then
    Result := 1000000;
end;

{===============================================================================
  TFastSpatialGrid Implementation
===============================================================================}

constructor TFastSpatialGrid.Create(AMinX, AMinY, AWorldWidth, AWorldHeight,
  ACellSize: Single; AInitialUnitCapacity: LongInt);
begin
  inherited Create;
  FMinX := AMinX;
  FMinY := AMinY;

  if AWorldWidth <= 1.0 then
    FWorldWidth := 1.0
  else
    FWorldWidth := AWorldWidth;

  if AWorldHeight <= 1.0 then
    FWorldHeight := 1.0
  else
    FWorldHeight := AWorldHeight;

  if ACellSize <= 0.001 then
    FCellSize := 16.0
  else
    FCellSize := ACellSize;

  FInvCellSize := 1.0 / FCellSize;

  FGridWidth := Trunc(FWorldWidth * FInvCellSize);
  if (FGridWidth * FCellSize) < FWorldWidth then
    Inc(FGridWidth);
  if FGridWidth < 1 then
    FGridWidth := 1;

  FGridHeight := Trunc(FWorldHeight * FInvCellSize);
  if (FGridHeight * FCellSize) < FWorldHeight then
    Inc(FGridHeight);
  if FGridHeight < 1 then
    FGridHeight := 1;

  FTotalCells := FGridWidth * FGridHeight;
  SetLength(FCellHead, FTotalCells);
  SetLength(FCellTeamMask, FTotalCells);
  SetLength(FCellFlagsOr, FTotalCells);
  SetLength(FCellKindMask, FTotalCells);

  FCapacity := 0;
  FUnitCount := 0;
  FMaxUnitBoundRad := 0.0;
  FQueryScratchCap := 0;
  FHeapReallocations := 0;
  FTotalRebuilds := 0;
  FTotalRadiusQueries := 0;
  FTotalNearestQueries := 0;

  if AInitialUnitCapacity < 64 then
    AInitialUnitCapacity := 64;

  ReserveUnits(AInitialUnitCapacity);
  ReserveQueryScratch(SPATIAL_DEFAULT_SCRATCH);
  { Initial constructor allocations are not runtime reallocations }
  FHeapReallocations := 0;
  Clear;
end;

destructor TFastSpatialGrid.Destroy;
begin
  FCellHead := nil;
  FCellTeamMask := nil;
  FCellFlagsOr := nil;
  FCellKindMask := nil;
  FUnitNext := nil;
  FUnitId := nil;
  FUnitPosX := nil;
  FUnitPosY := nil;
  FUnitTeam := nil;
  FUnitFlags := nil;
  FUnitKindMask := nil;
  FUnitObjPtr := nil;
  FUnitBoundRad := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FUnitCellIdx := nil;
  {$ENDIF}{$ENDIF}
  FQueryScratch := nil;
  FQueryScratchAux := nil;
  inherited Destroy;
end;

procedure TFastSpatialGrid.EnsureUnitCapacity(RequiredCap: LongInt);
var
  NewCap: LongInt;
begin
  if RequiredCap <= FCapacity then
    Exit;

  NewCap := FCapacity;
  if NewCap < 256 then
    NewCap := 256;
  while NewCap < RequiredCap do
    NewCap := NewCap * 2;

  SetLength(FUnitNext, NewCap);
  SetLength(FUnitId, NewCap);
  SetLength(FUnitPosX, NewCap);
  SetLength(FUnitPosY, NewCap);
  SetLength(FUnitTeam, NewCap);
  SetLength(FUnitFlags, NewCap);
  SetLength(FUnitKindMask, NewCap);
  SetLength(FUnitObjPtr, NewCap);
  SetLength(FUnitBoundRad, NewCap);
  {$IFDEF FPC}{$IFNDEF LINUX}
  SetLength(FUnitCellIdx, NewCap);
  {$ENDIF}{$ENDIF}
  FCapacity := NewCap;
  Inc(FHeapReallocations);
end;

procedure TFastSpatialGrid.EnsureScratchCapacity(RequiredCap: LongInt);
var
  NewCap: LongInt;
begin
  if RequiredCap <= FQueryScratchCap then
    Exit;

  NewCap := FQueryScratchCap;
  if NewCap < 256 then
    NewCap := 256;
  while NewCap < RequiredCap do
    NewCap := NewCap * 2;

  SetLength(FQueryScratch, NewCap);
  SetLength(FQueryScratchAux, NewCap);
  FQueryScratchCap := NewCap;
  Inc(FHeapReallocations);
end;

procedure TFastSpatialGrid.ReserveUnits(ACapacity: LongInt);
begin
  if ACapacity > FCapacity then
    EnsureUnitCapacity(ACapacity);
end;

procedure TFastSpatialGrid.ReserveQueryScratch(ACapacity: LongInt);
begin
  if ACapacity > FQueryScratchCap then
    EnsureScratchCapacity(ACapacity);
end;

procedure TFastSpatialGrid.ResetDiagnostics;
begin
  FHeapReallocations := 0;
  FTotalRebuilds := 0;
  FTotalRadiusQueries := 0;
  FTotalNearestQueries := 0;
end;

function TFastSpatialGrid.WorldXToCell(X: Single): LongInt;
var
  Rel: Single;
begin
  Rel := (X - FMinX) * FInvCellSize;
  if Rel <= 0.0 then
    Result := 0
  else
  begin
    Result := Trunc(Rel);
    if Result >= FGridWidth then
      Result := FGridWidth - 1;
  end;
end;

function TFastSpatialGrid.WorldYToCell(Y: Single): LongInt;
var
  Rel: Single;
begin
  Rel := (Y - FMinY) * FInvCellSize;
  if Rel <= 0.0 then
    Result := 0
  else
  begin
    Result := Trunc(Rel);
    if Result >= FGridHeight then
      Result := FGridHeight - 1;
  end;
end;

procedure TFastSpatialGrid.Clear;
begin
  FUnitCount := 0;
  FMaxUnitBoundRad := 0.0;
  if FTotalCells > 0 then
  begin
    FillChar(FCellHead[0], FTotalCells * SizeOf(LongInt), $FF);
    FillChar(FCellTeamMask[0], FTotalCells * SizeOf(LongWord), 0);
    FillChar(FCellFlagsOr[0], FTotalCells * SizeOf(LongWord), 0);
    FillChar(FCellKindMask[0], FTotalCells * SizeOf(LongWord), 0);
  end;
end;

function TFastSpatialGrid.InsertUnit(AUnitId: LongInt; APosX, APosY: Single;
  ATeam: Byte; AFlags: LongWord): LongInt;
begin
  Result := InsertUnitEx(AUnitId, APosX, APosY, ATeam, AFlags,
    SPATIAL_KIND_MASK_ALL, nil, 0.0);
end;

function TFastSpatialGrid.InsertUnitEx(AUnitId: LongInt; APosX, APosY: Single;
  ATeam: Byte; AFlags, AKindMask: LongWord; AObjPtr: Pointer;
  ABoundRad: Single): LongInt;
var
  Slot, CX, CY, CellIdx: LongInt;
  RelX, RelY: Single;
  ClampedTeam: Byte;
begin
  Slot := FUnitCount;
  if Slot >= FCapacity then
    EnsureUnitCapacity(Slot + 1);

  RelX := (APosX - FMinX) * FInvCellSize;
  if RelX <= 0.0 then
    CX := 0
  else
  begin
    CX := Trunc(RelX);
    if CX >= FGridWidth then
      CX := FGridWidth - 1;
  end;

  RelY := (APosY - FMinY) * FInvCellSize;
  if RelY <= 0.0 then
    CY := 0
  else
  begin
    CY := Trunc(RelY);
    if CY >= FGridHeight then
      CY := FGridHeight - 1;
  end;

  CellIdx := CY * FGridWidth + CX;

  if ATeam >= SPATIAL_MAX_TEAMS then
    ClampedTeam := SPATIAL_MAX_TEAMS - 1
  else
    ClampedTeam := ATeam;

  if ABoundRad < 0.0 then
    ABoundRad := 0.0;
  if ABoundRad > FMaxUnitBoundRad then
    FMaxUnitBoundRad := ABoundRad;

  FUnitId[Slot] := AUnitId;
  FUnitPosX[Slot] := APosX;
  FUnitPosY[Slot] := APosY;
  FUnitTeam[Slot] := ClampedTeam;
  FUnitFlags[Slot] := AFlags;
  FUnitKindMask[Slot] := AKindMask;
  FUnitObjPtr[Slot] := AObjPtr;
  FUnitBoundRad[Slot] := ABoundRad;
  FUnitNext[Slot] := FCellHead[CellIdx];
  FCellHead[CellIdx] := Slot;
  FCellTeamMask[CellIdx] := FCellTeamMask[CellIdx] or (LongWord(1) shl ClampedTeam);
  FCellFlagsOr[CellIdx] := FCellFlagsOr[CellIdx] or AFlags;
  FCellKindMask[CellIdx] := FCellKindMask[CellIdx] or AKindMask;

  Inc(FUnitCount);
  Result := Slot;
end;

procedure TFastSpatialGrid.RebuildFromUnits(
  const Units: array of TSpatialUnitInput; ACount: LongInt);
var
  Avail: LongInt;
begin
  Avail := Length(Units);
  if ACount > Avail then
    ACount := Avail;
  if ACount <= 0 then
  begin
    Clear;
    Inc(FTotalRebuilds);
    Exit;
  end;
  RebuildFromUnits(@Units[0], ACount);
end;

procedure TFastSpatialGrid.RebuildFromUnits(UnitsPtr: PSpatialUnitInput;
  ACount: LongInt);
var
  I, CX, CY, CellIdx, GW, GH: LongInt;
  MinXLoc, MinYLoc, InvCell: Single;
  RelX, RelY: Single;
  Src: PSpatialUnitInput;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY, pBoundRad: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  pObjPtr: PSpatialPointerBuf;
  T: Byte;
  FVal: LongWord;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Ctx: TSpatialRebuildCtx;
  {$ENDIF}{$ENDIF}
begin
  Inc(FTotalRebuilds);
  if (UnitsPtr = nil) or (ACount <= 0) then
  begin
    Clear;
    Exit;
  end;

  if ACount > FCapacity then
    EnsureUnitCapacity(ACount);

  GW := FGridWidth;
  GH := FGridHeight;
  MinXLoc := FMinX;
  MinYLoc := FMinY;
  InvCell := FInvCellSize;

  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];
  pObjPtr := @FUnitObjPtr[0];
  pBoundRad := @FUnitBoundRad[0];

  {$IFDEF FPC}{$IFNDEF LINUX}
  if (ACount >= SPATIAL_PARALLEL_REBUILD_MIN) and gPortSettings.MtSimPool then
  begin
    Ctx.UnitsBasic := PSpatialUnitInputBuf(UnitsPtr);
    Ctx.UnitsEx := nil;
    Ctx.Count := ACount;
    Ctx.GridWidth := GW;
    Ctx.GridHeight := GH;
    Ctx.MinX := MinXLoc;
    Ctx.MinY := MinYLoc;
    Ctx.InvCell := InvCell;
    Ctx.pCellHead := pCellHead;
    Ctx.pCellTeamMask := pCellTeamMask;
    Ctx.pCellFlagsOr := pCellFlagsOr;
    Ctx.pCellKindMask := pCellKindMask;
    Ctx.pUnitNext := pUnitNext;
    Ctx.pUnitId := pUnitId;
    Ctx.pUnitCellIdx := @FUnitCellIdx[0];
    Ctx.pPosX := pPosX;
    Ctx.pPosY := pPosY;
    Ctx.pBoundRad := pBoundRad;
    Ctx.pTeam := pTeam;
    Ctx.pFlags := pFlags;
    Ctx.pKindMask := pKindMask;
    Ctx.pObjPtr := pObjPtr;
    FramePoolParallelFor(ACount, 256, @SpatialPrepBasicWorker, @Ctx);
    FramePoolParallelFor(FTotalCells, 64, @SpatialBinBasicWorker, @Ctx);
    FMaxUnitBoundRad := 0.0;
    FUnitCount := ACount;
    Exit;
  end;
  {$ENDIF}{$ENDIF}

  Clear;
  Src := UnitsPtr;
  for I := 0 to ACount - 1 do
  begin
    RelX := (Src^.PosX - MinXLoc) * InvCell;
    if RelX <= 0.0 then
      CX := 0
    else
    begin
      CX := Trunc(RelX);
      if CX >= GW then
        CX := GW - 1;
    end;

    RelY := (Src^.PosY - MinYLoc) * InvCell;
    if RelY <= 0.0 then
      CY := 0
    else
    begin
      CY := Trunc(RelY);
      if CY >= GH then
        CY := GH - 1;
    end;

    CellIdx := CY * GW + CX;

    T := Src^.Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;

    FVal := Src^.Flags;
    pUnitId^[I] := Src^.UnitId;
    pPosX^[I] := Src^.PosX;
    pPosY^[I] := Src^.PosY;
    pTeam^[I] := T;
    pFlags^[I] := FVal;
    pKindMask^[I] := SPATIAL_KIND_MASK_ALL;
    pObjPtr^[I] := nil;
    pBoundRad^[I] := 0.0;
    pUnitNext^[I] := pCellHead^[CellIdx];
    pCellHead^[CellIdx] := I;
    pCellTeamMask^[CellIdx] := pCellTeamMask^[CellIdx] or (LongWord(1) shl T);
    pCellFlagsOr^[CellIdx] := pCellFlagsOr^[CellIdx] or FVal;
    pCellKindMask^[CellIdx] := SPATIAL_KIND_MASK_ALL;

    Inc(Src);
  end;

  FUnitCount := ACount;
end;

procedure TFastSpatialGrid.RebuildFromUnitsEx(
  const Units: array of TSpatialUnitInputEx; ACount: LongInt);
var
  Avail: LongInt;
begin
  Avail := Length(Units);
  if ACount > Avail then
    ACount := Avail;
  if ACount <= 0 then
  begin
    Clear;
    Inc(FTotalRebuilds);
    Exit;
  end;
  RebuildFromUnitsEx(@Units[0], ACount);
end;

procedure TFastSpatialGrid.RebuildFromUnitsEx(UnitsPtr: PSpatialUnitInputEx;
  ACount: LongInt);
var
  I, CX, CY, CellIdx, GW, GH: LongInt;
  MinXLoc, MinYLoc, InvCell, MaxRad, BRad: Single;
  RelX, RelY: Single;
  Src: PSpatialUnitInputEx;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY, pBoundRad: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  pObjPtr: PSpatialPointerBuf;
  T: Byte;
  FVal, KVal: LongWord;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Ctx: TSpatialRebuildCtx;
  WIdx: Integer;
  {$ENDIF}{$ENDIF}
begin
  Inc(FTotalRebuilds);
  if (UnitsPtr = nil) or (ACount <= 0) then
  begin
    Clear;
    Exit;
  end;

  if ACount > FCapacity then
    EnsureUnitCapacity(ACount);

  GW := FGridWidth;
  GH := FGridHeight;
  MinXLoc := FMinX;
  MinYLoc := FMinY;
  InvCell := FInvCellSize;
  MaxRad := 0.0;

  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];
  pObjPtr := @FUnitObjPtr[0];
  pBoundRad := @FUnitBoundRad[0];

  {$IFDEF FPC}{$IFNDEF LINUX}
  if (ACount >= SPATIAL_PARALLEL_REBUILD_MIN) and gPortSettings.MtSimPool then
  begin
    Ctx.UnitsBasic := nil;
    Ctx.UnitsEx := PSpatialUnitInputExBuf(UnitsPtr);
    Ctx.Count := ACount;
    Ctx.GridWidth := GW;
    Ctx.GridHeight := GH;
    Ctx.MinX := MinXLoc;
    Ctx.MinY := MinYLoc;
    Ctx.InvCell := InvCell;
    Ctx.pCellHead := pCellHead;
    Ctx.pCellTeamMask := pCellTeamMask;
    Ctx.pCellFlagsOr := pCellFlagsOr;
    Ctx.pCellKindMask := pCellKindMask;
    Ctx.pUnitNext := pUnitNext;
    Ctx.pUnitId := pUnitId;
    Ctx.pUnitCellIdx := @FUnitCellIdx[0];
    Ctx.pPosX := pPosX;
    Ctx.pPosY := pPosY;
    Ctx.pBoundRad := pBoundRad;
    Ctx.pTeam := pTeam;
    Ctx.pFlags := pFlags;
    Ctx.pKindMask := pKindMask;
    Ctx.pObjPtr := pObjPtr;
    for WIdx := 0 to FRAME_POOL_MAX_WORKERS do
      Ctx.WorkerMaxRad[WIdx].MaxRad := 0.0;
    FramePoolParallelFor(ACount, 256, @SpatialPrepExWorker, @Ctx);
    FramePoolParallelFor(FTotalCells, 64, @SpatialBinExWorker, @Ctx);
    for WIdx := 0 to FRAME_POOL_MAX_WORKERS do
      if Ctx.WorkerMaxRad[WIdx].MaxRad > MaxRad then
        MaxRad := Ctx.WorkerMaxRad[WIdx].MaxRad;
    FMaxUnitBoundRad := MaxRad;
    FUnitCount := ACount;
    Exit;
  end;
  {$ENDIF}{$ENDIF}

  Clear;
  Src := UnitsPtr;
  for I := 0 to ACount - 1 do
  begin
    RelX := (Src^.PosX - MinXLoc) * InvCell;
    if RelX <= 0.0 then
      CX := 0
    else
    begin
      CX := Trunc(RelX);
      if CX >= GW then
        CX := GW - 1;
    end;

    RelY := (Src^.PosY - MinYLoc) * InvCell;
    if RelY <= 0.0 then
      CY := 0
    else
    begin
      CY := Trunc(RelY);
      if CY >= GH then
        CY := GH - 1;
    end;

    CellIdx := CY * GW + CX;

    T := Src^.Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;

    FVal := Src^.Flags;
    KVal := Src^.KindMask;
    BRad := Src^.BoundRad;
    if BRad < 0.0 then
      BRad := 0.0;
    if BRad > MaxRad then
      MaxRad := BRad;

    pUnitId^[I] := Src^.UnitId;
    pPosX^[I] := Src^.PosX;
    pPosY^[I] := Src^.PosY;
    pTeam^[I] := T;
    pFlags^[I] := FVal;
    pKindMask^[I] := KVal;
    pObjPtr^[I] := Src^.ObjPtr;
    pBoundRad^[I] := BRad;
    pUnitNext^[I] := pCellHead^[CellIdx];
    pCellHead^[CellIdx] := I;
    pCellTeamMask^[CellIdx] := pCellTeamMask^[CellIdx] or (LongWord(1) shl T);
    pCellFlagsOr^[CellIdx] := pCellFlagsOr^[CellIdx] or FVal;
    pCellKindMask^[CellIdx] := pCellKindMask^[CellIdx] or KVal;

    Inc(Src);
  end;

  FMaxUnitBoundRad := MaxRad;
  FUnitCount := ACount;
end;

function TFastSpatialGrid.QueryRadius(CenterX, CenterY, Radius: Single;
  const Filter: TSpatialQueryFilter;
  var OutUnitIds: array of LongInt;
  MaxResults: LongInt;
  SortByUnitId: Boolean): LongInt;
var
  Limit, MinCX, MaxCX, MinCY, MaxCY, CX, CY, RowOff, CellIdx, Slot: LongInt;
  GW: LongInt;
  CenterXD, CenterYD, RadiusSqD, DX, DY: Double;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId, Uid, ScratchCount: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags: PSpatialLongWordBuf;
  OutBuf: PSpatialLongIntBuf;
  ScratchBuf: PSpatialLongIntBuf;
begin
  Inc(FTotalRadiusQueries);
  Result := 0;

  Limit := MaxResults;
  if Limit > Length(OutUnitIds) then
    Limit := Length(OutUnitIds);
  if (Limit <= 0) or (FUnitCount <= 0) or (Radius < 0.0) or (Filter.TeamMask = 0) then
    Exit;

  MinCX := WorldXToCell(CenterX - Radius);
  MaxCX := WorldXToCell(CenterX + Radius);
  MinCY := WorldYToCell(CenterY - Radius);
  MaxCY := WorldYToCell(CenterY + Radius);

  CenterXD := CenterX;
  CenterYD := CenterY;
  RadiusSqD := 1.0 * Radius * Radius;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  GW := FGridWidth;
  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  OutBuf := @OutUnitIds[0];

  if not SortByUnitId then
  begin
    for CY := MinCY to MaxCY do
    begin
      RowOff := CY * GW;
      for CX := MinCX to MaxCX do
      begin
        CellIdx := RowOff + CX;
        if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
          Continue;
        if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
          Continue;
        Slot := pCellHead^[CellIdx];
        while Slot >= 0 do
        begin
          if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
          begin
            FlagsVal := pFlags^[Slot];
            if ((FlagsVal and ReqFlags) = ReqFlags) and
               ((FlagsVal and ExclFlags) = 0) then
            begin
              Uid := pUnitId^[Slot];
              if Uid <> ExclId then
              begin
                DX := pPosX^[Slot] - CenterXD;
                DY := pPosY^[Slot] - CenterYD;
                if (DX * DX + DY * DY) <= RadiusSqD then
                begin
                  OutBuf^[Result] := Uid;
                  Inc(Result);
                  if Result >= Limit then
                    Exit;
                end;
              end;
            end;
          end;
          Slot := pUnitNext^[Slot];
        end;
      end;
    end;
    Exit;
  end;

  { Deterministic UnitId-ordered path: collect all exact matches so truncation
    at Limit is 100% independent of grid traversal or insertion order. }
  ScratchCount := 0;
  if FQueryScratchCap < 1 then
    EnsureScratchCapacity(SPATIAL_DEFAULT_SCRATCH);
  ScratchBuf := @FQueryScratch[0];

  for CY := MinCY to MaxCY do
  begin
    RowOff := CY * GW;
    for CX := MinCX to MaxCX do
    begin
      CellIdx := RowOff + CX;
      if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
        Continue;
      if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
        Continue;
      Slot := pCellHead^[CellIdx];
      while Slot >= 0 do
      begin
        if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
        begin
          FlagsVal := pFlags^[Slot];
          if ((FlagsVal and ReqFlags) = ReqFlags) and
             ((FlagsVal and ExclFlags) = 0) then
          begin
            Uid := pUnitId^[Slot];
            if Uid <> ExclId then
            begin
              DX := pPosX^[Slot] - CenterXD;
              DY := pPosY^[Slot] - CenterYD;
              if (DX * DX + DY * DY) <= RadiusSqD then
              begin
                if ScratchCount >= FQueryScratchCap then
                begin
                  EnsureScratchCapacity(ScratchCount + 1);
                  ScratchBuf := @FQueryScratch[0];
                end;
                ScratchBuf^[ScratchCount] := Uid;
                Inc(ScratchCount);
              end;
            end;
          end;
        end;
        Slot := pUnitNext^[Slot];
      end;
    end;
  end;

  if ScratchCount <= 0 then
    Exit;

  SortLongIntAscending(ScratchBuf, ScratchCount);
  if ScratchCount > Limit then
    Result := Limit
  else
    Result := ScratchCount;
  Move(ScratchBuf^[0], OutBuf^[0], Result * SizeOf(LongInt));
end;

function TFastSpatialGrid.QueryRadius(CenterX, CenterY, Radius: Single;
  TeamMask, RequiredFlags, ExcludedFlags: LongWord;
  ExcludeUnitId: LongInt;
  var OutUnitIds: array of LongInt;
  MaxResults: LongInt;
  SortByUnitId: Boolean): LongInt;
var
  Filter: TSpatialQueryFilter;
begin
  Filter.TeamMask := TeamMask;
  Filter.RequiredFlags := RequiredFlags;
  Filter.ExcludedFlags := ExcludedFlags;
  Filter.ExcludeUnitId := ExcludeUnitId;
  Result := QueryRadius(CenterX, CenterY, Radius, Filter, OutUnitIds,
    MaxResults, SortByUnitId);
end;

function TFastSpatialGrid.QueryRect(MinX, MinY, MaxX, MaxY: Single;
  const Filter: TSpatialQueryFilter;
  var OutUnitIds: array of LongInt;
  MaxResults: LongInt;
  SortByUnitId: Boolean): LongInt;
var
  Limit, MinCX, MaxCX, MinCY, MaxCY, CX, CY, RowOff, CellIdx, Slot: LongInt;
  GW: LongInt;
  Tmp: Single;
  UX, UY: Single;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId, Uid, ScratchCount: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags: PSpatialLongWordBuf;
  OutBuf, ScratchBuf: PSpatialLongIntBuf;
begin
  Result := 0;
  Limit := MaxResults;
  if Limit > Length(OutUnitIds) then
    Limit := Length(OutUnitIds);
  if (Limit <= 0) or (FUnitCount <= 0) or (Filter.TeamMask = 0) then
    Exit;

  if MinX > MaxX then
  begin
    Tmp := MinX; MinX := MaxX; MaxX := Tmp;
  end;
  if MinY > MaxY then
  begin
    Tmp := MinY; MinY := MaxY; MaxY := Tmp;
  end;

  MinCX := WorldXToCell(MinX);
  MaxCX := WorldXToCell(MaxX);
  MinCY := WorldYToCell(MinY);
  MaxCY := WorldYToCell(MaxY);

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  GW := FGridWidth;
  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  OutBuf := @OutUnitIds[0];

  if not SortByUnitId then
  begin
    for CY := MinCY to MaxCY do
    begin
      RowOff := CY * GW;
      for CX := MinCX to MaxCX do
      begin
        CellIdx := RowOff + CX;
        if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
          Continue;
        if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
          Continue;
        Slot := pCellHead^[CellIdx];
        while Slot >= 0 do
        begin
          if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
          begin
            FlagsVal := pFlags^[Slot];
            if ((FlagsVal and ReqFlags) = ReqFlags) and
               ((FlagsVal and ExclFlags) = 0) then
            begin
              Uid := pUnitId^[Slot];
              if Uid <> ExclId then
              begin
                UX := pPosX^[Slot];
                UY := pPosY^[Slot];
                if (UX >= MinX) and (UX <= MaxX) and
                   (UY >= MinY) and (UY <= MaxY) then
                begin
                  OutBuf^[Result] := Uid;
                  Inc(Result);
                  if Result >= Limit then
                    Exit;
                end;
              end;
            end;
          end;
          Slot := pUnitNext^[Slot];
        end;
      end;
    end;
    Exit;
  end;

  ScratchCount := 0;
  if FQueryScratchCap < 1 then
    EnsureScratchCapacity(SPATIAL_DEFAULT_SCRATCH);
  ScratchBuf := @FQueryScratch[0];

  for CY := MinCY to MaxCY do
  begin
    RowOff := CY * GW;
    for CX := MinCX to MaxCX do
    begin
      CellIdx := RowOff + CX;
      if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
        Continue;
      if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
        Continue;
      Slot := pCellHead^[CellIdx];
      while Slot >= 0 do
      begin
        if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
        begin
          FlagsVal := pFlags^[Slot];
          if ((FlagsVal and ReqFlags) = ReqFlags) and
             ((FlagsVal and ExclFlags) = 0) then
          begin
            Uid := pUnitId^[Slot];
            if Uid <> ExclId then
            begin
              UX := pPosX^[Slot];
              UY := pPosY^[Slot];
              if (UX >= MinX) and (UX <= MaxX) and
                 (UY >= MinY) and (UY <= MaxY) then
              begin
                if ScratchCount >= FQueryScratchCap then
                begin
                  EnsureScratchCapacity(ScratchCount + 1);
                  ScratchBuf := @FQueryScratch[0];
                end;
                ScratchBuf^[ScratchCount] := Uid;
                Inc(ScratchCount);
              end;
            end;
          end;
        end;
        Slot := pUnitNext^[Slot];
      end;
    end;
  end;

  if ScratchCount <= 0 then
    Exit;

  SortLongIntAscending(ScratchBuf, ScratchCount);
  if ScratchCount > Limit then
    Result := Limit
  else
    Result := ScratchCount;
  Move(ScratchBuf^[0], OutBuf^[0], Result * SizeOf(LongInt));
end;

function TFastSpatialGrid.FindNearest(CenterX, CenterY, MaxRadius: Single;
  const Filter: TSpatialQueryFilter; out Res: TSpatialNearestResult): Boolean;
var
  OriginCX, OriginCY, MinCX, MaxCX, MinCY, MaxCY: LongInt;
  MaxRing, R, CX, CY, XStart, XEnd, YStart, YEnd, RowOff, CellIdx: LongInt;
  GW, GH, Slot, Uid: LongInt;
  CenterXD, CenterYD, MinXD, MinYD, CellSizeD: Double;
  BestDistSq, DX, DY, DistSq, CellDx, CellDy, CellDxSq, CellDySq, WallDist, MinWallDist: Double;
  HasWall, FoundAny, HasRadiusCap, HasBound: Boolean;
  BestSlot, BestUnitId, CellsVis, UnitsChk: LongInt;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags: PSpatialLongWordBuf;

  procedure ScanCell(ACX, ACY: LongInt);
  var
    CIdx, CSlot, CUid: LongInt;
    CF: LongWord;
    LDX, LDY, LDSq: Double;
  begin
    CIdx := ACY * GW + ACX;
    if (pCellTeamMask^[CIdx] and TeamMask) = 0 then
      Exit;
    if (pCellFlagsOr^[CIdx] and ReqFlags) <> ReqFlags then
      Exit;
    CSlot := pCellHead^[CIdx];
    if CSlot < 0 then
      Exit;

    Inc(CellsVis);
    while CSlot >= 0 do
    begin
      Inc(UnitsChk);
      if (TeamMask and (LongWord(1) shl pTeam^[CSlot])) <> 0 then
      begin
        CF := pFlags^[CSlot];
        if ((CF and ReqFlags) = ReqFlags) and ((CF and ExclFlags) = 0) then
        begin
          CUid := pUnitId^[CSlot];
          if CUid <> ExclId then
          begin
            LDX := pPosX^[CSlot] - CenterXD;
            LDY := pPosY^[CSlot] - CenterYD;
            LDSq := LDX * LDX + LDY * LDY;
            if (not FoundAny) then
            begin
              if (not HasRadiusCap) or (LDSq <= BestDistSq) then
              begin
                FoundAny := True;
                BestDistSq := LDSq;
                BestSlot := CSlot;
                BestUnitId := CUid;
              end;
            end
            else if (LDSq < BestDistSq) or
                    ((LDSq = BestDistSq) and (CUid < BestUnitId)) then
            begin
              BestDistSq := LDSq;
              BestSlot := CSlot;
              BestUnitId := CUid;
            end;
          end;
        end;
      end;
      CSlot := pUnitNext^[CSlot];
    end;
  end;

begin
  Inc(FTotalNearestQueries);

  Res.Found := False;
  Res.SlotIndex := SPATIAL_INVALID_INDEX;
  Res.UnitId := SPATIAL_INVALID_INDEX;
  Res.DistSq := 0.0;
  Res.DistSqExact := 0.0;
  Res.PosX := 0.0;
  Res.PosY := 0.0;
  Res.Team := 0;
  Res.Flags := 0;
  Res.CellsVisited := 0;
  Res.UnitsChecked := 0;
  Res.KindMask := 0;
  Res.ObjPtr := nil;
  Result := False;

  if (FUnitCount <= 0) or (Filter.TeamMask = 0) then
    Exit;

  GW := FGridWidth;
  GH := FGridHeight;
  OriginCX := WorldXToCell(CenterX);
  OriginCY := WorldYToCell(CenterY);

  CenterXD := CenterX;
  CenterYD := CenterY;
  MinXD := FMinX;
  MinYD := FMinY;
  CellSizeD := FCellSize;

  HasRadiusCap := MaxRadius > 0.0;
  if HasRadiusCap then
  begin
    BestDistSq := 1.0 * MaxRadius * MaxRadius;
    MinCX := WorldXToCell(CenterX - MaxRadius);
    MaxCX := WorldXToCell(CenterX + MaxRadius);
    MinCY := WorldYToCell(CenterY - MaxRadius);
    MaxCY := WorldYToCell(CenterY + MaxRadius);
  end
  else
  begin
    BestDistSq := 0.0;
    MinCX := 0;
    MaxCX := GW - 1;
    MinCY := 0;
    MaxCY := GH - 1;
  end;

  MaxRing := OriginCX - MinCX;
  if (MaxCX - OriginCX) > MaxRing then MaxRing := MaxCX - OriginCX;
  if (OriginCY - MinCY) > MaxRing then MaxRing := OriginCY - MinCY;
  if (MaxCY - OriginCY) > MaxRing then MaxRing := MaxCY - OriginCY;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];

  FoundAny := False;
  HasBound := HasRadiusCap;
  BestSlot := SPATIAL_INVALID_INDEX;
  BestUnitId := MaxInt;
  CellsVis := 0;
  UnitsChk := 0;

  { Ring 0: Origin cell }
  ScanCell(OriginCX, OriginCY);
  if FoundAny then
    HasBound := True;

  { Expanding Chebyshev rings r = 1..MaxRing with exact lower-bound early-out }
  for R := 1 to MaxRing do
  begin
    if HasBound then
    begin
      HasWall := False;
      MinWallDist := 0.0;

      if (OriginCX - R) >= MinCX then
      begin
        WallDist := CenterXD - (MinXD + (OriginCX - R + 1) * CellSizeD);
        if WallDist < 0.0 then WallDist := 0.0;
        MinWallDist := WallDist;
        HasWall := True;
      end;
      if (OriginCX + R) <= MaxCX then
      begin
        WallDist := (MinXD + (OriginCX + R) * CellSizeD) - CenterXD;
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;
      if (OriginCY - R) >= MinCY then
      begin
        WallDist := CenterYD - (MinYD + (OriginCY - R + 1) * CellSizeD);
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;
      if (OriginCY + R) <= MaxCY then
      begin
        WallDist := (MinYD + (OriginCY + R) * CellSizeD) - CenterYD;
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;

      if (not HasWall) or ((MinWallDist * MinWallDist) > BestDistSq) then
        Break;
    end;

    XStart := OriginCX - R;
    if XStart < MinCX then XStart := MinCX;
    XEnd := OriginCX + R;
    if XEnd > MaxCX then XEnd := MaxCX;

    { Top edge: CY = OriginCY - R }
    CY := OriginCY - R;
    if CY >= MinCY then
    begin
      CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if (not HasBound) or (CellDySq <= BestDistSq) then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
            Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
            Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then
            Continue;
          if HasBound then
          begin
            if CX < OriginCX then
            begin
              CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else if CX > OriginCX then
            begin
              CellDx := (MinXD + CX * CellSizeD) - CenterXD;
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else
              CellDx := 0.0;
            if (CellDx * CellDx + CellDySq) > BestDistSq then
              Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if not FoundAny then
                  begin
                    if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                    begin
                      FoundAny := True;
                      HasBound := True;
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end
                  else if (DistSq < BestDistSq) or
                          ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                  begin
                    BestDistSq := DistSq;
                    BestSlot := Slot;
                    BestUnitId := Uid;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    { Bottom edge: CY = OriginCY + R }
    CY := OriginCY + R;
    if CY <= MaxCY then
    begin
      CellDy := (MinYD + CY * CellSizeD) - CenterYD;
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if (not HasBound) or (CellDySq <= BestDistSq) then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
            Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
            Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then
            Continue;
          if HasBound then
          begin
            if CX < OriginCX then
            begin
              CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else if CX > OriginCX then
            begin
              CellDx := (MinXD + CX * CellSizeD) - CenterXD;
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else
              CellDx := 0.0;
            if (CellDx * CellDx + CellDySq) > BestDistSq then
              Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if not FoundAny then
                  begin
                    if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                    begin
                      FoundAny := True;
                      HasBound := True;
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end
                  else if (DistSq < BestDistSq) or
                          ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                  begin
                    BestDistSq := DistSq;
                    BestSlot := Slot;
                    BestUnitId := Uid;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    YStart := OriginCY - R + 1;
    if YStart < MinCY then YStart := MinCY;
    YEnd := OriginCY + R - 1;
    if YEnd > MaxCY then YEnd := MaxCY;

    { Left edge: CX = OriginCX - R }
    CX := OriginCX - R;
    if (CX >= MinCX) and (YStart <= YEnd) then
    begin
      CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if (not HasBound) or (CellDxSq <= BestDistSq) then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
            Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
            Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then
            Continue;
          if HasBound then
          begin
            if CY < OriginCY then
            begin
              CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else if CY > OriginCY then
            begin
              CellDy := (MinYD + CY * CellSizeD) - CenterYD;
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else
              CellDy := 0.0;
            if (CellDxSq + CellDy * CellDy) > BestDistSq then
              Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if not FoundAny then
                  begin
                    if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                    begin
                      FoundAny := True;
                      HasBound := True;
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end
                  else if (DistSq < BestDistSq) or
                          ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                  begin
                    BestDistSq := DistSq;
                    BestSlot := Slot;
                    BestUnitId := Uid;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    { Right edge: CX = OriginCX + R }
    CX := OriginCX + R;
    if (CX <= MaxCX) and (YStart <= YEnd) then
    begin
      CellDx := (MinXD + CX * CellSizeD) - CenterXD;
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if (not HasBound) or (CellDxSq <= BestDistSq) then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then
            Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then
            Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then
            Continue;
          if HasBound then
          begin
            if CY < OriginCY then
            begin
              CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else if CY > OriginCY then
            begin
              CellDy := (MinYD + CY * CellSizeD) - CenterYD;
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else
              CellDy := 0.0;
            if (CellDxSq + CellDy * CellDy) > BestDistSq then
              Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if not FoundAny then
                  begin
                    if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                    begin
                      FoundAny := True;
                      HasBound := True;
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end
                  else if (DistSq < BestDistSq) or
                          ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                  begin
                    BestDistSq := DistSq;
                    BestSlot := Slot;
                    BestUnitId := Uid;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;
  end;

  Res.CellsVisited := CellsVis;
  Res.UnitsChecked := UnitsChk;

  if FoundAny and (BestSlot >= 0) then
  begin
    Res.Found := True;
    Res.SlotIndex := BestSlot;
    Res.UnitId := BestUnitId;
    Res.DistSqExact := BestDistSq;
    Res.DistSq := BestDistSq;
    Res.PosX := pPosX^[BestSlot];
    Res.PosY := pPosY^[BestSlot];
    Res.Team := pTeam^[BestSlot];
    Res.Flags := pFlags^[BestSlot];
    Res.KindMask := FUnitKindMask[BestSlot];
    Res.ObjPtr := FUnitObjPtr[BestSlot];
    Result := True;
  end;
end;

function TFastSpatialGrid.FindNearestEnemy(CenterX, CenterY, MaxRadius: Single;
  MyTeam: Byte; RequiredFlags, ExcludedFlags: LongWord; SelfUnitId: LongInt;
  out Res: TSpatialNearestResult; ValidTeamsMask: LongWord): Boolean;
var
  Filter: TSpatialQueryFilter;
begin
  Filter.TeamMask := EnemyMaskForTeam(MyTeam, ValidTeamsMask);
  Filter.RequiredFlags := RequiredFlags;
  Filter.ExcludedFlags := ExcludedFlags;
  Filter.ExcludeUnitId := SelfUnitId;
  Result := FindNearest(CenterX, CenterY, MaxRadius, Filter, Res);
end;

function TFastSpatialGrid.HasAnyInRadius(CenterX, CenterY, Radius: Single;
  const Filter: TSpatialQueryFilter; KindMask: LongWord): Boolean;
var
  OriginCX, OriginCY, MinCX, MaxCX, MinCY, MaxCY: LongInt;
  MaxRing, R, CX, CY, XStart, XEnd, YStart, YEnd, RowOff, CellIdx: LongInt;
  GW, Slot, Uid, ExclId: LongInt;
  CenterXD, CenterYD, MinXD, MinYD, CellSizeD, RadiusSqD: Double;
  DX, DY, CellDx, CellDy, CellDxSq, CellDySq: Double;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;

  function CheckCell(ACX, ACY: LongInt): Boolean;
  var
    CIdx, CSlot, CUid: LongInt;
    CF: LongWord;
    LDX, LDY: Double;
  begin
    Result := False;
    CIdx := ACY * GW + ACX;
    if (pCellTeamMask^[CIdx] and TeamMask) = 0 then
      Exit;
    if (pCellFlagsOr^[CIdx] and ReqFlags) <> ReqFlags then
      Exit;
    if (pCellKindMask^[CIdx] and KindMask) = 0 then
      Exit;
    CSlot := pCellHead^[CIdx];
    while CSlot >= 0 do
    begin
      if (TeamMask and (LongWord(1) shl pTeam^[CSlot])) <> 0 then
      begin
        CF := pFlags^[CSlot];
        if ((CF and ReqFlags) = ReqFlags) and
           ((CF and ExclFlags) = 0) and
           ((pKindMask^[CSlot] and KindMask) <> 0) then
        begin
          CUid := pUnitId^[CSlot];
          if CUid <> ExclId then
          begin
            LDX := pPosX^[CSlot] - CenterXD;
            LDY := pPosY^[CSlot] - CenterYD;
            if (LDX * LDX + LDY * LDY) <= RadiusSqD then
            begin
              Result := True;
              Exit;
            end;
          end;
        end;
      end;
      CSlot := pUnitNext^[CSlot];
    end;
  end;

begin
  Result := False;
  if (FUnitCount <= 0) or (Radius < 0.0) or (Filter.TeamMask = 0) or (KindMask = 0) then
    Exit;

  GW := FGridWidth;
  OriginCX := WorldXToCell(CenterX);
  OriginCY := WorldYToCell(CenterY);
  MinCX := WorldXToCell(CenterX - Radius);
  MaxCX := WorldXToCell(CenterX + Radius);
  MinCY := WorldYToCell(CenterY - Radius);
  MaxCY := WorldYToCell(CenterY + Radius);

  MaxRing := OriginCX - MinCX;
  if (MaxCX - OriginCX) > MaxRing then MaxRing := MaxCX - OriginCX;
  if (OriginCY - MinCY) > MaxRing then MaxRing := OriginCY - MinCY;
  if (MaxCY - OriginCY) > MaxRing then MaxRing := MaxCY - OriginCY;

  CenterXD := CenterX;
  CenterYD := CenterY;
  MinXD := FMinX;
  MinYD := FMinY;
  CellSizeD := FCellSize;
  RadiusSqD := 1.0 * Radius * Radius;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];

  if CheckCell(OriginCX, OriginCY) then
  begin
    Result := True;
    Exit;
  end;

  for R := 1 to MaxRing do
  begin
    XStart := OriginCX - R;
    if XStart < MinCX then XStart := MinCX;
    XEnd := OriginCX + R;
    if XEnd > MaxCX then XEnd := MaxCX;

    CY := OriginCY - R;
    if CY >= MinCY then
    begin
      CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if CellDySq <= RadiusSqD then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          if CX < OriginCX then
          begin
            CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
            if CellDx < 0.0 then CellDx := 0.0;
          end
          else if CX > OriginCX then
          begin
            CellDx := (MinXD + CX * CellSizeD) - CenterXD;
            if CellDx < 0.0 then CellDx := 0.0;
          end
          else
            CellDx := 0.0;
          if (CellDx * CellDx + CellDySq) > RadiusSqD then Continue;

          Slot := pCellHead^[CellIdx];
          while Slot >= 0 do
          begin
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  if (DX * DX + DY * DY) <= RadiusSqD then
                  begin
                    Result := True;
                    Exit;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    CY := OriginCY + R;
    if CY <= MaxCY then
    begin
      CellDy := (MinYD + CY * CellSizeD) - CenterYD;
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if CellDySq <= RadiusSqD then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          if CX < OriginCX then
          begin
            CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
            if CellDx < 0.0 then CellDx := 0.0;
          end
          else if CX > OriginCX then
          begin
            CellDx := (MinXD + CX * CellSizeD) - CenterXD;
            if CellDx < 0.0 then CellDx := 0.0;
          end
          else
            CellDx := 0.0;
          if (CellDx * CellDx + CellDySq) > RadiusSqD then Continue;

          Slot := pCellHead^[CellIdx];
          while Slot >= 0 do
          begin
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  if (DX * DX + DY * DY) <= RadiusSqD then
                  begin
                    Result := True;
                    Exit;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    YStart := OriginCY - R + 1;
    if YStart < MinCY then YStart := MinCY;
    YEnd := OriginCY + R - 1;
    if YEnd > MaxCY then YEnd := MaxCY;

    CX := OriginCX - R;
    if (CX >= MinCX) and (YStart <= YEnd) then
    begin
      CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if CellDxSq <= RadiusSqD then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          if CY < OriginCY then
          begin
            CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
            if CellDy < 0.0 then CellDy := 0.0;
          end
          else if CY > OriginCY then
          begin
            CellDy := (MinYD + CY * CellSizeD) - CenterYD;
            if CellDy < 0.0 then CellDy := 0.0;
          end
          else
            CellDy := 0.0;
          if (CellDxSq + CellDy * CellDy) > RadiusSqD then Continue;

          Slot := pCellHead^[CellIdx];
          while Slot >= 0 do
          begin
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  if (DX * DX + DY * DY) <= RadiusSqD then
                  begin
                    Result := True;
                    Exit;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    CX := OriginCX + R;
    if (CX <= MaxCX) and (YStart <= YEnd) then
    begin
      CellDx := (MinXD + CX * CellSizeD) - CenterXD;
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if CellDxSq <= RadiusSqD then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          if CY < OriginCY then
          begin
            CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
            if CellDy < 0.0 then CellDy := 0.0;
          end
          else if CY > OriginCY then
          begin
            CellDy := (MinYD + CY * CellSizeD) - CenterYD;
            if CellDy < 0.0 then CellDy := 0.0;
          end
          else
            CellDy := 0.0;
          if (CellDxSq + CellDy * CellDy) > RadiusSqD then Continue;

          Slot := pCellHead^[CellIdx];
          while Slot >= 0 do
          begin
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  if (DX * DX + DY * DY) <= RadiusSqD then
                  begin
                    Result := True;
                    Exit;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;
  end;
end;

function TFastSpatialGrid.FindNearestKind(CenterX, CenterY, MinRadius,
  MaxRadius: Single; const Filter: TSpatialQueryFilter; KindMask: LongWord;
  out Res: TSpatialNearestResult): Boolean;
var
  OriginCX, OriginCY, MinCX, MaxCX, MinCY, MaxCY: LongInt;
  MaxRing, R, CX, CY, XStart, XEnd, YStart, YEnd, RowOff, CellIdx: LongInt;
  GW, GH, Slot, Uid: LongInt;
  CenterXD, CenterYD, MinXD, MinYD, CellSizeD: Double;
  BestDistSq, MinRadSq, DX, DY, DistSq: Double;
  CellDx, CellDy, CellDxSq, CellDySq, WallDist, MinWallDist: Double;
  FarDxA, FarDxB, FarDyA, FarDyB: Double;
  HasWall, FoundAny, HasRadiusCap, HasMinCap, HasBound: Boolean;
  BestSlot, BestUnitId, CellsVis, UnitsChk: LongInt;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;

  function CellStrictlyInsideMinHole(ACX, ACY: LongInt): Boolean;
  var
    LX0, LX1, LY0, LY1: Double;
  begin
    if (not HasMinCap) or (ACX <= 0) or (ACX >= GW - 1) or
       (ACY <= 0) or (ACY >= GH - 1) then
    begin
      Result := False;
      Exit;
    end;
    LX0 := Abs(CenterXD - (MinXD + ACX * CellSizeD));
    LX1 := Abs(CenterXD - (MinXD + (ACX + 1) * CellSizeD));
    if LX1 > LX0 then LX0 := LX1;
    LY0 := Abs(CenterYD - (MinYD + ACY * CellSizeD));
    LY1 := Abs(CenterYD - (MinYD + (ACY + 1) * CellSizeD));
    if LY1 > LY0 then LY0 := LY1;
    Result := (LX0 * LX0 + LY0 * LY0) < MinRadSq;
  end;

  procedure ScanCellKind(ACX, ACY: LongInt);
  var
    CIdx, CSlot, CUid: LongInt;
    CF: LongWord;
    LDX, LDY, LDSq: Double;
  begin
    CIdx := ACY * GW + ACX;
    if (pCellTeamMask^[CIdx] and TeamMask) = 0 then Exit;
    if (pCellFlagsOr^[CIdx] and ReqFlags) <> ReqFlags then Exit;
    if (pCellKindMask^[CIdx] and KindMask) = 0 then Exit;
    if CellStrictlyInsideMinHole(ACX, ACY) then Exit;

    CSlot := pCellHead^[CIdx];
    if CSlot < 0 then Exit;

    Inc(CellsVis);
    while CSlot >= 0 do
    begin
      Inc(UnitsChk);
      if (TeamMask and (LongWord(1) shl pTeam^[CSlot])) <> 0 then
      begin
        CF := pFlags^[CSlot];
        if ((CF and ReqFlags) = ReqFlags) and
           ((CF and ExclFlags) = 0) and
           ((pKindMask^[CSlot] and KindMask) <> 0) then
        begin
          CUid := pUnitId^[CSlot];
          if CUid <> ExclId then
          begin
            LDX := pPosX^[CSlot] - CenterXD;
            LDY := pPosY^[CSlot] - CenterYD;
            LDSq := LDX * LDX + LDY * LDY;
            if (not HasMinCap) or (LDSq >= MinRadSq) then
            begin
              if not FoundAny then
              begin
                if (not HasRadiusCap) or (LDSq <= BestDistSq) then
                begin
                  FoundAny := True;
                  HasBound := True;
                  BestDistSq := LDSq;
                  BestSlot := CSlot;
                  BestUnitId := CUid;
                end;
              end
              else if (LDSq < BestDistSq) or
                      ((LDSq = BestDistSq) and (CUid < BestUnitId)) then
              begin
                BestDistSq := LDSq;
                BestSlot := CSlot;
                BestUnitId := CUid;
              end;
            end;
          end;
        end;
      end;
      CSlot := pUnitNext^[CSlot];
    end;
  end;

begin
  Inc(FTotalNearestQueries);

  Res.Found := False;
  Res.SlotIndex := SPATIAL_INVALID_INDEX;
  Res.UnitId := SPATIAL_INVALID_INDEX;
  Res.DistSq := 0.0;
  Res.DistSqExact := 0.0;
  Res.PosX := 0.0;
  Res.PosY := 0.0;
  Res.Team := 0;
  Res.Flags := 0;
  Res.CellsVisited := 0;
  Res.UnitsChecked := 0;
  Res.KindMask := 0;
  Res.ObjPtr := nil;
  Result := False;

  if (FUnitCount <= 0) or (Filter.TeamMask = 0) or (KindMask = 0) then
    Exit;

  HasMinCap := MinRadius > 0.0;
  HasRadiusCap := MaxRadius > 0.0;
  if HasMinCap and HasRadiusCap and (MinRadius > MaxRadius) then
    Exit;

  GW := FGridWidth;
  GH := FGridHeight;
  OriginCX := WorldXToCell(CenterX);
  OriginCY := WorldYToCell(CenterY);

  CenterXD := CenterX;
  CenterYD := CenterY;
  MinXD := FMinX;
  MinYD := FMinY;
  CellSizeD := FCellSize;

  if HasMinCap then
    MinRadSq := 1.0 * MinRadius * MinRadius
  else
    MinRadSq := 0.0;

  if HasRadiusCap then
  begin
    BestDistSq := 1.0 * MaxRadius * MaxRadius;
    MinCX := WorldXToCell(CenterX - MaxRadius);
    MaxCX := WorldXToCell(CenterX + MaxRadius);
    MinCY := WorldYToCell(CenterY - MaxRadius);
    MaxCY := WorldYToCell(CenterY + MaxRadius);
  end
  else
  begin
    BestDistSq := 0.0;
    MinCX := 0;
    MaxCX := GW - 1;
    MinCY := 0;
    MaxCY := GH - 1;
  end;

  MaxRing := OriginCX - MinCX;
  if (MaxCX - OriginCX) > MaxRing then MaxRing := MaxCX - OriginCX;
  if (OriginCY - MinCY) > MaxRing then MaxRing := OriginCY - MinCY;
  if (MaxCY - OriginCY) > MaxRing then MaxRing := MaxCY - OriginCY;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];

  FoundAny := False;
  HasBound := HasRadiusCap;
  BestSlot := SPATIAL_INVALID_INDEX;
  BestUnitId := MaxInt;
  CellsVis := 0;
  UnitsChk := 0;

  ScanCellKind(OriginCX, OriginCY);

  for R := 1 to MaxRing do
  begin
    if HasBound then
    begin
      HasWall := False;
      MinWallDist := 0.0;

      if (OriginCX - R) >= MinCX then
      begin
        WallDist := CenterXD - (MinXD + (OriginCX - R + 1) * CellSizeD);
        if WallDist < 0.0 then WallDist := 0.0;
        MinWallDist := WallDist;
        HasWall := True;
      end;
      if (OriginCX + R) <= MaxCX then
      begin
        WallDist := (MinXD + (OriginCX + R) * CellSizeD) - CenterXD;
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;
      if (OriginCY - R) >= MinCY then
      begin
        WallDist := CenterYD - (MinYD + (OriginCY - R + 1) * CellSizeD);
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;
      if (OriginCY + R) <= MaxCY then
      begin
        WallDist := (MinYD + (OriginCY + R) * CellSizeD) - CenterYD;
        if WallDist < 0.0 then WallDist := 0.0;
        if (not HasWall) or (WallDist < MinWallDist) then
        begin
          MinWallDist := WallDist;
          HasWall := True;
        end;
      end;

      if (not HasWall) or ((MinWallDist * MinWallDist) > BestDistSq) then
        Break;
    end;

    XStart := OriginCX - R;
    if XStart < MinCX then XStart := MinCX;
    XEnd := OriginCX + R;
    if XEnd > MaxCX then XEnd := MaxCX;

    { Top edge }
    CY := OriginCY - R;
    if CY >= MinCY then
    begin
      CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if (not HasBound) or (CellDySq <= BestDistSq) then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then Continue;
          if HasBound then
          begin
            if CX < OriginCX then
            begin
              CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else if CX > OriginCX then
            begin
              CellDx := (MinXD + CX * CellSizeD) - CenterXD;
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else
              CellDx := 0.0;
            if (CellDx * CellDx + CellDySq) > BestDistSq then Continue;
          end;
          if HasMinCap and (CX > 0) and (CX < GW - 1) and (CY > 0) and (CY < GH - 1) then
          begin
            FarDxA := Abs(CenterXD - (MinXD + CX * CellSizeD));
            FarDxB := Abs(CenterXD - (MinXD + (CX + 1) * CellSizeD));
            if FarDxB > FarDxA then FarDxA := FarDxB;
            FarDyA := Abs(CenterYD - (MinYD + CY * CellSizeD));
            FarDyB := Abs(CenterYD - (MinYD + (CY + 1) * CellSizeD));
            if FarDyB > FarDyA then FarDyA := FarDyB;
            if (FarDxA * FarDxA + FarDyA * FarDyA) < MinRadSq then Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if (not HasMinCap) or (DistSq >= MinRadSq) then
                  begin
                    if not FoundAny then
                    begin
                      if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                      begin
                        FoundAny := True;
                        HasBound := True;
                        BestDistSq := DistSq;
                        BestSlot := Slot;
                        BestUnitId := Uid;
                      end;
                    end
                    else if (DistSq < BestDistSq) or
                            ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                    begin
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    { Bottom edge }
    CY := OriginCY + R;
    if CY <= MaxCY then
    begin
      CellDy := (MinYD + CY * CellSizeD) - CenterYD;
      if CellDy < 0.0 then CellDy := 0.0;
      CellDySq := CellDy * CellDy;
      if (not HasBound) or (CellDySq <= BestDistSq) then
      begin
        RowOff := CY * GW;
        for CX := XStart to XEnd do
        begin
          CellIdx := RowOff + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then Continue;
          if HasBound then
          begin
            if CX < OriginCX then
            begin
              CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else if CX > OriginCX then
            begin
              CellDx := (MinXD + CX * CellSizeD) - CenterXD;
              if CellDx < 0.0 then CellDx := 0.0;
            end
            else
              CellDx := 0.0;
            if (CellDx * CellDx + CellDySq) > BestDistSq then Continue;
          end;
          if HasMinCap and (CX > 0) and (CX < GW - 1) and (CY > 0) and (CY < GH - 1) then
          begin
            FarDxA := Abs(CenterXD - (MinXD + CX * CellSizeD));
            FarDxB := Abs(CenterXD - (MinXD + (CX + 1) * CellSizeD));
            if FarDxB > FarDxA then FarDxA := FarDxB;
            FarDyA := Abs(CenterYD - (MinYD + CY * CellSizeD));
            FarDyB := Abs(CenterYD - (MinYD + (CY + 1) * CellSizeD));
            if FarDyB > FarDyA then FarDyA := FarDyB;
            if (FarDxA * FarDxA + FarDyA * FarDyA) < MinRadSq then Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if (not HasMinCap) or (DistSq >= MinRadSq) then
                  begin
                    if not FoundAny then
                    begin
                      if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                      begin
                        FoundAny := True;
                        HasBound := True;
                        BestDistSq := DistSq;
                        BestSlot := Slot;
                        BestUnitId := Uid;
                      end;
                    end
                    else if (DistSq < BestDistSq) or
                            ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                    begin
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    YStart := OriginCY - R + 1;
    if YStart < MinCY then YStart := MinCY;
    YEnd := OriginCY + R - 1;
    if YEnd > MaxCY then YEnd := MaxCY;

    { Left edge }
    CX := OriginCX - R;
    if (CX >= MinCX) and (YStart <= YEnd) then
    begin
      CellDx := CenterXD - (MinXD + (CX + 1) * CellSizeD);
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if (not HasBound) or (CellDxSq <= BestDistSq) then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then Continue;
          if HasBound then
          begin
            if CY < OriginCY then
            begin
              CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else if CY > OriginCY then
            begin
              CellDy := (MinYD + CY * CellSizeD) - CenterYD;
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else
              CellDy := 0.0;
            if (CellDxSq + CellDy * CellDy) > BestDistSq then Continue;
          end;
          if HasMinCap and (CX > 0) and (CX < GW - 1) and (CY > 0) and (CY < GH - 1) then
          begin
            FarDxA := Abs(CenterXD - (MinXD + CX * CellSizeD));
            FarDxB := Abs(CenterXD - (MinXD + (CX + 1) * CellSizeD));
            if FarDxB > FarDxA then FarDxA := FarDxB;
            FarDyA := Abs(CenterYD - (MinYD + CY * CellSizeD));
            FarDyB := Abs(CenterYD - (MinYD + (CY + 1) * CellSizeD));
            if FarDyB > FarDyA then FarDyA := FarDyB;
            if (FarDxA * FarDxA + FarDyA * FarDyA) < MinRadSq then Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if (not HasMinCap) or (DistSq >= MinRadSq) then
                  begin
                    if not FoundAny then
                    begin
                      if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                      begin
                        FoundAny := True;
                        HasBound := True;
                        BestDistSq := DistSq;
                        BestSlot := Slot;
                        BestUnitId := Uid;
                      end;
                    end
                    else if (DistSq < BestDistSq) or
                            ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                    begin
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;

    { Right edge }
    CX := OriginCX + R;
    if (CX <= MaxCX) and (YStart <= YEnd) then
    begin
      CellDx := (MinXD + CX * CellSizeD) - CenterXD;
      if CellDx < 0.0 then CellDx := 0.0;
      CellDxSq := CellDx * CellDx;
      if (not HasBound) or (CellDxSq <= BestDistSq) then
      begin
        for CY := YStart to YEnd do
        begin
          CellIdx := CY * GW + CX;
          if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
          if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
          if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
          Slot := pCellHead^[CellIdx];
          if Slot < 0 then Continue;
          if HasBound then
          begin
            if CY < OriginCY then
            begin
              CellDy := CenterYD - (MinYD + (CY + 1) * CellSizeD);
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else if CY > OriginCY then
            begin
              CellDy := (MinYD + CY * CellSizeD) - CenterYD;
              if CellDy < 0.0 then CellDy := 0.0;
            end
            else
              CellDy := 0.0;
            if (CellDxSq + CellDy * CellDy) > BestDistSq then Continue;
          end;
          if HasMinCap and (CX > 0) and (CX < GW - 1) and (CY > 0) and (CY < GH - 1) then
          begin
            FarDxA := Abs(CenterXD - (MinXD + CX * CellSizeD));
            FarDxB := Abs(CenterXD - (MinXD + (CX + 1) * CellSizeD));
            if FarDxB > FarDxA then FarDxA := FarDxB;
            FarDyA := Abs(CenterYD - (MinYD + CY * CellSizeD));
            FarDyB := Abs(CenterYD - (MinYD + (CY + 1) * CellSizeD));
            if FarDyB > FarDyA then FarDyA := FarDyB;
            if (FarDxA * FarDxA + FarDyA * FarDyA) < MinRadSq then Continue;
          end;

          Inc(CellsVis);
          while Slot >= 0 do
          begin
            Inc(UnitsChk);
            if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
            begin
              FlagsVal := pFlags^[Slot];
              if ((FlagsVal and ReqFlags) = ReqFlags) and
                 ((FlagsVal and ExclFlags) = 0) and
                 ((pKindMask^[Slot] and KindMask) <> 0) then
              begin
                Uid := pUnitId^[Slot];
                if Uid <> ExclId then
                begin
                  DX := pPosX^[Slot] - CenterXD;
                  DY := pPosY^[Slot] - CenterYD;
                  DistSq := DX * DX + DY * DY;
                  if (not HasMinCap) or (DistSq >= MinRadSq) then
                  begin
                    if not FoundAny then
                    begin
                      if (not HasRadiusCap) or (DistSq <= BestDistSq) then
                      begin
                        FoundAny := True;
                        HasBound := True;
                        BestDistSq := DistSq;
                        BestSlot := Slot;
                        BestUnitId := Uid;
                      end;
                    end
                    else if (DistSq < BestDistSq) or
                            ((DistSq = BestDistSq) and (Uid < BestUnitId)) then
                    begin
                      BestDistSq := DistSq;
                      BestSlot := Slot;
                      BestUnitId := Uid;
                    end;
                  end;
                end;
              end;
            end;
            Slot := pUnitNext^[Slot];
          end;
        end;
      end;
    end;
  end;

  Res.CellsVisited := CellsVis;
  Res.UnitsChecked := UnitsChk;

  if FoundAny and (BestSlot >= 0) then
  begin
    Res.Found := True;
    Res.SlotIndex := BestSlot;
    Res.UnitId := BestUnitId;
    Res.DistSqExact := BestDistSq;
    Res.DistSq := BestDistSq;
    Res.PosX := pPosX^[BestSlot];
    Res.PosY := pPosY^[BestSlot];
    Res.Team := pTeam^[BestSlot];
    Res.Flags := pFlags^[BestSlot];
    Res.KindMask := pKindMask^[BestSlot];
    Res.ObjPtr := FUnitObjPtr[BestSlot];
    Result := True;
  end;
end;

function TFastSpatialGrid.QueryRadiusKind(CenterX, CenterY, MinRadius,
  MaxRadius: Single; const Filter: TSpatialQueryFilter; KindMask: LongWord;
  var OutItems: array of LongInt; MaxResults: LongInt; ReturnSlots: Boolean;
  SortByUnitId: Boolean): LongInt;
var
  Limit, MinCX, MaxCX, MinCY, MaxCY, CX, CY, RowOff, CellIdx, Slot: LongInt;
  GW: LongInt;
  CenterXD, CenterYD, MinRadSqD, MaxRadSqD, DX, DY, DSq: Double;
  HasMinCap: Boolean;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId, Uid, ScratchCount: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  OutBuf, ScratchBuf, ScratchAuxBuf: PSpatialLongIntBuf;
begin
  Inc(FTotalRadiusQueries);
  Result := 0;

  Limit := MaxResults;
  if Limit > Length(OutItems) then
    Limit := Length(OutItems);
  if (Limit <= 0) or (FUnitCount <= 0) or (MaxRadius < 0.0) or
     (Filter.TeamMask = 0) or (KindMask = 0) then
    Exit;

  HasMinCap := MinRadius > 0.0;
  if HasMinCap and (MinRadius > MaxRadius) then
    Exit;

  MinCX := WorldXToCell(CenterX - MaxRadius);
  MaxCX := WorldXToCell(CenterX + MaxRadius);
  MinCY := WorldYToCell(CenterY - MaxRadius);
  MaxCY := WorldYToCell(CenterY + MaxRadius);

  CenterXD := CenterX;
  CenterYD := CenterY;
  MaxRadSqD := 1.0 * MaxRadius * MaxRadius;
  if HasMinCap then
    MinRadSqD := 1.0 * MinRadius * MinRadius
  else
    MinRadSqD := 0.0;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  GW := FGridWidth;
  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];
  OutBuf := @OutItems[0];

  if not SortByUnitId then
  begin
    for CY := MinCY to MaxCY do
    begin
      RowOff := CY * GW;
      for CX := MinCX to MaxCX do
      begin
        CellIdx := RowOff + CX;
        if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
        if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
        if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
        Slot := pCellHead^[CellIdx];
        while Slot >= 0 do
        begin
          if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
          begin
            FlagsVal := pFlags^[Slot];
            if ((FlagsVal and ReqFlags) = ReqFlags) and
               ((FlagsVal and ExclFlags) = 0) and
               ((pKindMask^[Slot] and KindMask) <> 0) then
            begin
              Uid := pUnitId^[Slot];
              if Uid <> ExclId then
              begin
                DX := pPosX^[Slot] - CenterXD;
                DY := pPosY^[Slot] - CenterYD;
                DSq := DX * DX + DY * DY;
                if (DSq <= MaxRadSqD) and ((not HasMinCap) or (DSq >= MinRadSqD)) then
                begin
                  if ReturnSlots then
                    OutBuf^[Result] := Slot
                  else
                    OutBuf^[Result] := Uid;
                  Inc(Result);
                  if Result >= Limit then
                    Exit;
                end;
              end;
            end;
          end;
          Slot := pUnitNext^[Slot];
        end;
      end;
    end;
    Exit;
  end;

  ScratchCount := 0;
  if FQueryScratchCap < 1 then
    EnsureScratchCapacity(SPATIAL_DEFAULT_SCRATCH);
  ScratchBuf := @FQueryScratch[0];
  ScratchAuxBuf := @FQueryScratchAux[0];

  for CY := MinCY to MaxCY do
  begin
    RowOff := CY * GW;
    for CX := MinCX to MaxCX do
    begin
      CellIdx := RowOff + CX;
      if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
      if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
      if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
      Slot := pCellHead^[CellIdx];
      while Slot >= 0 do
      begin
        if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
        begin
          FlagsVal := pFlags^[Slot];
          if ((FlagsVal and ReqFlags) = ReqFlags) and
             ((FlagsVal and ExclFlags) = 0) and
             ((pKindMask^[Slot] and KindMask) <> 0) then
          begin
            Uid := pUnitId^[Slot];
            if Uid <> ExclId then
            begin
              DX := pPosX^[Slot] - CenterXD;
              DY := pPosY^[Slot] - CenterYD;
              DSq := DX * DX + DY * DY;
              if (DSq <= MaxRadSqD) and ((not HasMinCap) or (DSq >= MinRadSqD)) then
              begin
                if ScratchCount >= FQueryScratchCap then
                begin
                  EnsureScratchCapacity(ScratchCount + 1);
                  ScratchBuf := @FQueryScratch[0];
                  ScratchAuxBuf := @FQueryScratchAux[0];
                end;
                ScratchBuf^[ScratchCount] := Uid;
                if ReturnSlots then
                  ScratchAuxBuf^[ScratchCount] := Slot;
                Inc(ScratchCount);
              end;
            end;
          end;
        end;
        Slot := pUnitNext^[Slot];
      end;
    end;
  end;

  if ScratchCount <= 0 then
    Exit;

  if ReturnSlots then
  begin
    SortLongIntPairsAscending(ScratchBuf, ScratchAuxBuf, ScratchCount);
    if ScratchCount > Limit then
      Result := Limit
    else
      Result := ScratchCount;
    Move(ScratchAuxBuf^[0], OutBuf^[0], Result * SizeOf(LongInt));
  end
  else
  begin
    SortLongIntAscending(ScratchBuf, ScratchCount);
    if ScratchCount > Limit then
      Result := Limit
    else
      Result := ScratchCount;
    Move(ScratchBuf^[0], OutBuf^[0], Result * SizeOf(LongInt));
  end;
end;

function TFastSpatialGrid.QueryRadiusWithBounds(CenterX, CenterY,
  Radius: Single; const Filter: TSpatialQueryFilter; KindMask: LongWord;
  var OutSlots: array of LongInt; MaxResults: LongInt;
  SortByUnitId: Boolean): LongInt;
var
  Limit, MinCX, MaxCX, MinCY, MaxCY, CX, CY, RowOff, CellIdx, Slot: LongInt;
  GW: LongInt;
  SearchRad: Single;
  CenterXD, CenterYD, RadiusD, EffRad, DX, DY: Double;
  TeamMask, ReqFlags, ExclFlags, FlagsVal: LongWord;
  ExclId, Uid, ScratchCount: LongInt;
  pCellHead, pUnitNext, pUnitId: PSpatialLongIntBuf;
  pCellTeamMask, pCellFlagsOr, pCellKindMask: PSpatialLongWordBuf;
  pPosX, pPosY, pBoundRad: PSpatialSingleBuf;
  pTeam: PSpatialByteBuf;
  pFlags, pKindMask: PSpatialLongWordBuf;
  OutBuf, ScratchBuf, ScratchAuxBuf: PSpatialLongIntBuf;
begin
  Inc(FTotalRadiusQueries);
  Result := 0;

  Limit := MaxResults;
  if Limit > Length(OutSlots) then
    Limit := Length(OutSlots);
  if (Limit <= 0) or (FUnitCount <= 0) or (Radius < 0.0) or
     (Filter.TeamMask = 0) or (KindMask = 0) then
    Exit;

  SearchRad := Radius + FMaxUnitBoundRad;
  MinCX := WorldXToCell(CenterX - SearchRad);
  MaxCX := WorldXToCell(CenterX + SearchRad);
  MinCY := WorldYToCell(CenterY - SearchRad);
  MaxCY := WorldYToCell(CenterY + SearchRad);

  CenterXD := CenterX;
  CenterYD := CenterY;
  RadiusD := Radius;

  TeamMask := Filter.TeamMask;
  ReqFlags := Filter.RequiredFlags;
  ExclFlags := Filter.ExcludedFlags;
  ExclId := Filter.ExcludeUnitId;

  GW := FGridWidth;
  pCellHead := @FCellHead[0];
  pCellTeamMask := @FCellTeamMask[0];
  pCellFlagsOr := @FCellFlagsOr[0];
  pCellKindMask := @FCellKindMask[0];
  pUnitNext := @FUnitNext[0];
  pUnitId := @FUnitId[0];
  pPosX := @FUnitPosX[0];
  pPosY := @FUnitPosY[0];
  pBoundRad := @FUnitBoundRad[0];
  pTeam := @FUnitTeam[0];
  pFlags := @FUnitFlags[0];
  pKindMask := @FUnitKindMask[0];
  OutBuf := @OutSlots[0];

  if not SortByUnitId then
  begin
    for CY := MinCY to MaxCY do
    begin
      RowOff := CY * GW;
      for CX := MinCX to MaxCX do
      begin
        CellIdx := RowOff + CX;
        if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
        if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
        if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
        Slot := pCellHead^[CellIdx];
        while Slot >= 0 do
        begin
          if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
          begin
            FlagsVal := pFlags^[Slot];
            if ((FlagsVal and ReqFlags) = ReqFlags) and
               ((FlagsVal and ExclFlags) = 0) and
               ((pKindMask^[Slot] and KindMask) <> 0) then
            begin
              Uid := pUnitId^[Slot];
              if Uid <> ExclId then
              begin
                DX := pPosX^[Slot] - CenterXD;
                DY := pPosY^[Slot] - CenterYD;
                EffRad := RadiusD + pBoundRad^[Slot];
                if (DX * DX + DY * DY) <= (EffRad * EffRad) then
                begin
                  OutBuf^[Result] := Slot;
                  Inc(Result);
                  if Result >= Limit then
                    Exit;
                end;
              end;
            end;
          end;
          Slot := pUnitNext^[Slot];
        end;
      end;
    end;
    Exit;
  end;

  ScratchCount := 0;
  if FQueryScratchCap < 1 then
    EnsureScratchCapacity(SPATIAL_DEFAULT_SCRATCH);
  ScratchBuf := @FQueryScratch[0];
  ScratchAuxBuf := @FQueryScratchAux[0];

  for CY := MinCY to MaxCY do
  begin
    RowOff := CY * GW;
    for CX := MinCX to MaxCX do
    begin
      CellIdx := RowOff + CX;
      if (pCellTeamMask^[CellIdx] and TeamMask) = 0 then Continue;
      if (pCellFlagsOr^[CellIdx] and ReqFlags) <> ReqFlags then Continue;
      if (pCellKindMask^[CellIdx] and KindMask) = 0 then Continue;
      Slot := pCellHead^[CellIdx];
      while Slot >= 0 do
      begin
        if (TeamMask and (LongWord(1) shl pTeam^[Slot])) <> 0 then
        begin
          FlagsVal := pFlags^[Slot];
          if ((FlagsVal and ReqFlags) = ReqFlags) and
             ((FlagsVal and ExclFlags) = 0) and
             ((pKindMask^[Slot] and KindMask) <> 0) then
          begin
            Uid := pUnitId^[Slot];
            if Uid <> ExclId then
            begin
              DX := pPosX^[Slot] - CenterXD;
              DY := pPosY^[Slot] - CenterYD;
              EffRad := RadiusD + pBoundRad^[Slot];
              if (DX * DX + DY * DY) <= (EffRad * EffRad) then
              begin
                if ScratchCount >= FQueryScratchCap then
                begin
                  EnsureScratchCapacity(ScratchCount + 1);
                  ScratchBuf := @FQueryScratch[0];
                  ScratchAuxBuf := @FQueryScratchAux[0];
                end;
                ScratchBuf^[ScratchCount] := Uid;
                ScratchAuxBuf^[ScratchCount] := Slot;
                Inc(ScratchCount);
              end;
            end;
          end;
        end;
        Slot := pUnitNext^[Slot];
      end;
    end;
  end;

  if ScratchCount <= 0 then
    Exit;

  SortLongIntPairsAscending(ScratchBuf, ScratchAuxBuf, ScratchCount);
  if ScratchCount > Limit then
    Result := Limit
  else
    Result := ScratchCount;
  Move(ScratchAuxBuf^[0], OutBuf^[0], Result * SizeOf(LongInt));
end;

function TFastSpatialGrid.GetUnitId(Slot: LongInt): LongInt;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitId[Slot]
  else
    Result := SPATIAL_INVALID_INDEX;
end;

function TFastSpatialGrid.GetUnitPosX(Slot: LongInt): Single;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitPosX[Slot]
  else
    Result := 0.0;
end;

function TFastSpatialGrid.GetUnitPosY(Slot: LongInt): Single;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitPosY[Slot]
  else
    Result := 0.0;
end;

function TFastSpatialGrid.GetUnitTeam(Slot: LongInt): Byte;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitTeam[Slot]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetUnitFlags(Slot: LongInt): LongWord;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitFlags[Slot]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetUnitKindMask(Slot: LongInt): LongWord;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitKindMask[Slot]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetUnitObjPtr(Slot: LongInt): Pointer;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitObjPtr[Slot]
  else
    Result := nil;
end;

function TFastSpatialGrid.GetUnitBoundRad(Slot: LongInt): Single;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitBoundRad[Slot]
  else
    Result := 0.0;
end;

function TFastSpatialGrid.GetCellHead(CellX, CellY: LongInt): LongInt;
begin
  if (CellX >= 0) and (CellX < FGridWidth) and
     (CellY >= 0) and (CellY < FGridHeight) then
    Result := FCellHead[CellY * FGridWidth + CellX]
  else
    Result := SPATIAL_INVALID_INDEX;
end;

function TFastSpatialGrid.GetCellTeamMask(CellX, CellY: LongInt): LongWord;
begin
  if (CellX >= 0) and (CellX < FGridWidth) and
     (CellY >= 0) and (CellY < FGridHeight) then
    Result := FCellTeamMask[CellY * FGridWidth + CellX]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetCellFlagsOr(CellX, CellY: LongInt): LongWord;
begin
  if (CellX >= 0) and (CellX < FGridWidth) and
     (CellY >= 0) and (CellY < FGridHeight) then
    Result := FCellFlagsOr[CellY * FGridWidth + CellX]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetCellKindMask(CellX, CellY: LongInt): LongWord;
begin
  if (CellX >= 0) and (CellX < FGridWidth) and
     (CellY >= 0) and (CellY < FGridHeight) then
    Result := FCellKindMask[CellY * FGridWidth + CellX]
  else
    Result := 0;
end;

function TFastSpatialGrid.GetUnitNext(Slot: LongInt): LongInt;
begin
  if (Slot >= 0) and (Slot < FUnitCount) then
    Result := FUnitNext[Slot]
  else
    Result := SPATIAL_INVALID_INDEX;
end;

function TFastSpatialGrid.GetStats: TSpatialGridStats;
var
  I, Slot, CellCnt: LongInt;
begin
  Result.UnitCount := FUnitCount;
  Result.UnitCapacity := FCapacity;
  Result.GridWidth := FGridWidth;
  Result.GridHeight := FGridHeight;
  Result.TotalCells := FTotalCells;
  Result.OccupiedCells := 0;
  Result.MaxUnitsInCell := 0;
  Result.AvgUnitsPerOccupiedCell := 0.0;
  Result.CellSize := FCellSize;
  Result.HeapReallocations := FHeapReallocations;
  Result.TotalRebuilds := FTotalRebuilds;
  Result.TotalRadiusQueries := FTotalRadiusQueries;
  Result.TotalNearestQueries := FTotalNearestQueries;

  for I := 0 to FTotalCells - 1 do
  begin
    Slot := FCellHead[I];
    if Slot >= 0 then
    begin
      Inc(Result.OccupiedCells);
      CellCnt := 0;
      while Slot >= 0 do
      begin
        Inc(CellCnt);
        Slot := FUnitNext[Slot];
      end;
      if CellCnt > Result.MaxUnitsInCell then
        Result.MaxUnitsInCell := CellCnt;
    end;
  end;

  if Result.OccupiedCells > 0 then
    Result.AvgUnitsPerOccupiedCell := (1.0 * FUnitCount) / Result.OccupiedCells;
end;

{===============================================================================
  TAIBudgetScheduler Implementation
===============================================================================}

constructor TAIBudgetScheduler.Create(AMaxBudgetMs: Double; AMaxTasks: LongInt);
begin
  inherited Create;
  if AMaxTasks < 16 then
    AMaxTasks := 16;
  FMaxTasks := AMaxTasks;
  SetLength(FSlots, FMaxTasks);
  SetLength(FSlotRanThisTick, FMaxTasks);

  FActiveCount := 0;
  FNextTaskId := 1;
  FBudgetMode := sbWallClockQPC;
  if AMaxBudgetMs <= 0.01 then
    FMaxBudgetMs := AI_SCHED_DEFAULT_BUDGET_MS
  else
    FMaxBudgetMs := AMaxBudgetMs;
  FMaxWorkUnitsPerTick := 0;
  FMinSlicesPerTick := 1;
  FMaxSlicesPerTick := 2048;
  FMaxDeferTicks := AI_SCHED_DEFAULT_DEFER_MAX;
  FPerPlayerFairness := True;
  FRoundRobinPlayer := 0;

  FQpcFreq := QueryQpcFreq;
  FManualClock := False;
  FManualTick := 0;
  FManualFreq := 10000000;

  ClearAllTasks;
  ResetStats;
end;

destructor TAIBudgetScheduler.Destroy;
begin
  FSlots := nil;
  FSlotRanThisTick := nil;
  inherited Destroy;
end;

procedure TAIBudgetScheduler.SetManualClockMode(AEnabled: Boolean; AFreqHz: Int64);
begin
  FManualClock := AEnabled;
  if AFreqHz > 0 then
    FManualFreq := AFreqHz
  else
    FManualFreq := 10000000;
end;

procedure TAIBudgetScheduler.SetManualClockTick(ATick: Int64);
begin
  FManualTick := ATick;
end;

procedure TAIBudgetScheduler.AdvanceManualClockMs(ADeltaMs: Double);
begin
  if ADeltaMs > 0.0 then
    FManualTick := FManualTick + Trunc((ADeltaMs * FManualFreq) / 1000.0 + 0.5);
end;

function TAIBudgetScheduler.NowQpc: Int64;
begin
  if FManualClock then
    Result := FManualTick
  else
    Result := QueryQpcNow;
end;

function TAIBudgetScheduler.TicksToMs(DeltaTicks: Int64): Double;
var
  Freq: Int64;
begin
  if FManualClock then
    Freq := FManualFreq
  else
    Freq := FQpcFreq;
  if Freq <= 0 then
    Result := 0.0
  else
    Result := (DeltaTicks * 1000.0) / Freq;
end;

function TAIBudgetScheduler.FindFreeSlot: LongInt;
var
  I: LongInt;
begin
  Result := SPATIAL_INVALID_INDEX;
  for I := 0 to FMaxTasks - 1 do
  begin
    if not FSlots[I].Active then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TAIBudgetScheduler.FindSlotByTaskId(ATaskId: LongInt): LongInt;
var
  I: LongInt;
begin
  Result := SPATIAL_INVALID_INDEX;
  if ATaskId <= 0 then
    Exit;
  for I := 0 to FMaxTasks - 1 do
  begin
    if FSlots[I].Active and (FSlots[I].TaskId = ATaskId) then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TAIBudgetScheduler.RegisterTask(AOwnerPlayer: Byte;
  ACategory: TAITaskCategory; APriority: TAITaskPriority;
  AIntervalTicks, AItemCount, ASliceSize, AEstimatedWorkUnits: LongInt;
  AProc: TAITaskProc; AUserData: PtrInt; APhaseOffsetTicks: LongInt): LongInt;
var
  Idx: LongInt;
begin
  Result := SPATIAL_INVALID_INDEX;
  if not Assigned(AProc) then
    Exit;
  Idx := FindFreeSlot;
  if Idx < 0 then
    Exit;

  FSlots[Idx].Active := True;
  FSlots[Idx].Enabled := True;
  FSlots[Idx].TaskId := FNextTaskId;
  Inc(FNextTaskId);
  FSlots[Idx].OwnerPlayer := AOwnerPlayer mod AI_SCHED_MAX_PLAYERS;
  FSlots[Idx].Category := ACategory;
  FSlots[Idx].BasePriority := APriority;
  if AIntervalTicks < 0 then
    FSlots[Idx].IntervalTicks := 0
  else
    FSlots[Idx].IntervalTicks := AIntervalTicks;
  if APhaseOffsetTicks < 0 then
    APhaseOffsetTicks := 0;
  FSlots[Idx].NextRunTick := APhaseOffsetTicks;
  FSlots[Idx].ReadySinceTick := -1;
  FSlots[Idx].LastRunTick := -1;
  FSlots[Idx].InProgress := False;
  FSlots[Idx].Cursor := 0;
  if AItemCount < 0 then
    FSlots[Idx].ItemCount := 0
  else
    FSlots[Idx].ItemCount := AItemCount;
  if ASliceSize <= 0 then
    FSlots[Idx].SliceSize := 64
  else
    FSlots[Idx].SliceSize := ASliceSize;
  if AEstimatedWorkUnits <= 0 then
    FSlots[Idx].EstimatedWorkUnits := 1
  else
    FSlots[Idx].EstimatedWorkUnits := AEstimatedWorkUnits;
  FSlots[Idx].UserData := AUserData;
  FSlots[Idx].ProcCallback := AProc;
  FSlots[Idx].MethodCallback := nil;
  FSlots[Idx].TotalRuns := 0;
  FSlots[Idx].TotalSlices := 0;
  FSlots[Idx].TotalDeferrals := 0;

  Inc(FActiveCount);
  Result := FSlots[Idx].TaskId;
end;

function TAIBudgetScheduler.RegisterMethodTask(AOwnerPlayer: Byte;
  ACategory: TAITaskCategory; APriority: TAITaskPriority;
  AIntervalTicks, AItemCount, ASliceSize, AEstimatedWorkUnits: LongInt;
  AMethod: TAITaskMethod; AUserData: PtrInt; APhaseOffsetTicks: LongInt): LongInt;
var
  Idx: LongInt;
begin
  Result := SPATIAL_INVALID_INDEX;
  if not Assigned(AMethod) then
    Exit;
  Idx := FindFreeSlot;
  if Idx < 0 then
    Exit;

  FSlots[Idx].Active := True;
  FSlots[Idx].Enabled := True;
  FSlots[Idx].TaskId := FNextTaskId;
  Inc(FNextTaskId);
  FSlots[Idx].OwnerPlayer := AOwnerPlayer mod AI_SCHED_MAX_PLAYERS;
  FSlots[Idx].Category := ACategory;
  FSlots[Idx].BasePriority := APriority;
  if AIntervalTicks < 0 then
    FSlots[Idx].IntervalTicks := 0
  else
    FSlots[Idx].IntervalTicks := AIntervalTicks;
  if APhaseOffsetTicks < 0 then
    APhaseOffsetTicks := 0;
  FSlots[Idx].NextRunTick := APhaseOffsetTicks;
  FSlots[Idx].ReadySinceTick := -1;
  FSlots[Idx].LastRunTick := -1;
  FSlots[Idx].InProgress := False;
  FSlots[Idx].Cursor := 0;
  if AItemCount < 0 then
    FSlots[Idx].ItemCount := 0
  else
    FSlots[Idx].ItemCount := AItemCount;
  if ASliceSize <= 0 then
    FSlots[Idx].SliceSize := 64
  else
    FSlots[Idx].SliceSize := ASliceSize;
  if AEstimatedWorkUnits <= 0 then
    FSlots[Idx].EstimatedWorkUnits := 1
  else
    FSlots[Idx].EstimatedWorkUnits := AEstimatedWorkUnits;
  FSlots[Idx].UserData := AUserData;
  FSlots[Idx].ProcCallback := nil;
  FSlots[Idx].MethodCallback := AMethod;
  FSlots[Idx].TotalRuns := 0;
  FSlots[Idx].TotalSlices := 0;
  FSlots[Idx].TotalDeferrals := 0;

  Inc(FActiveCount);
  Result := FSlots[Idx].TaskId;
end;

function TAIBudgetScheduler.UnregisterTask(ATaskId: LongInt): Boolean;
var
  Idx: LongInt;
begin
  Idx := FindSlotByTaskId(ATaskId);
  if Idx < 0 then
  begin
    Result := False;
    Exit;
  end;
  FSlots[Idx].Active := False;
  FSlots[Idx].Enabled := False;
  FSlots[Idx].ProcCallback := nil;
  FSlots[Idx].MethodCallback := nil;
  Dec(FActiveCount);
  Result := True;
end;

function TAIBudgetScheduler.SetTaskEnabled(ATaskId: LongInt;
  AEnabled: Boolean): Boolean;
var
  Idx: LongInt;
begin
  Idx := FindSlotByTaskId(ATaskId);
  if Idx < 0 then
  begin
    Result := False;
    Exit;
  end;
  FSlots[Idx].Enabled := AEnabled;
  Result := True;
end;

function TAIBudgetScheduler.UpdateTaskItemCount(ATaskId,
  AItemCount: LongInt): Boolean;
var
  Idx: LongInt;
begin
  Idx := FindSlotByTaskId(ATaskId);
  if Idx < 0 then
  begin
    Result := False;
    Exit;
  end;
  if AItemCount < 0 then
    AItemCount := 0;
  FSlots[Idx].ItemCount := AItemCount;
  Result := True;
end;

procedure TAIBudgetScheduler.ClearAllTasks;
var
  I: LongInt;
begin
  for I := 0 to FMaxTasks - 1 do
  begin
    FSlots[I].Active := False;
    FSlots[I].Enabled := False;
    FSlots[I].TaskId := 0;
    FSlots[I].ProcCallback := nil;
    FSlots[I].MethodCallback := nil;
  end;
  FActiveCount := 0;
end;

procedure TAIBudgetScheduler.ResetStats;
var
  P: Integer;
begin
  FTotalTicks := 0;
  FTotalTasksCompleted := 0;
  FTotalSlicesExecuted := 0;
  FTotalDeferrals := 0;
  FOverBudgetTicks := 0;
  FTotalElapsedMs := 0.0;
  FMaxTickMs := 0.0;
  FMaxDeferralAge := 0;

  FLastTickStats.TickIndex := 0;
  FLastTickStats.TasksCompleted := 0;
  FLastTickStats.SlicesExecuted := 0;
  FLastTickStats.TasksDeferred := 0;
  FLastTickStats.ElapsedMs := 0.0;
  FLastTickStats.BudgetMs := FMaxBudgetMs;
  FLastTickStats.BudgetExceeded := False;
  FLastTickStats.WorkUnitsUsed := 0;
  FLastTickStats.WorkUnitsCap := FMaxWorkUnitsPerTick;
  for P := 0 to AI_SCHED_MAX_PLAYERS - 1 do
    FLastTickStats.PerPlayerSlices[P] := 0;
  HashInit(FLastTickStats.TraceChecksum);
end;

function TAIBudgetScheduler.EffectivePriorityScore(const Slot: TAITaskSlot;
  CurrentTick: Int64; PreferredPlayer: Byte): LongInt;
var
  Age: Int64;
  BaseScore, AgeBonus, PlayerDist: LongInt;
begin
  { Base tier separation: 1000 points per priority level }
  BaseScore := (Ord(Slot.BasePriority) + 1) * 1000;

  { Starvation prevention: overdue tasks escalate steadily and jump above
    atpCritical once Age >= FMaxDeferTicks }
  if Slot.ReadySinceTick >= 0 then
    Age := CurrentTick - Slot.ReadySinceTick
  else
    Age := CurrentTick - Slot.NextRunTick;
  if Age < 0 then
    Age := 0;

  if (FMaxDeferTicks > 0) and (Age >= FMaxDeferTicks) then
    AgeBonus := 10000 + LongInt(Age) * 50
  else
    AgeBonus := LongInt(Age) * 20;

  { Slight bonus for finishing an already-started resumable pass }
  if Slot.InProgress then
    Inc(BaseScore, 50);

  { Round-robin per-player fairness tie-break within same priority band }
  if FPerPlayerFairness then
  begin
    PlayerDist := (LongInt(Slot.OwnerPlayer) - LongInt(PreferredPlayer) + AI_SCHED_MAX_PLAYERS)
      mod AI_SCHED_MAX_PLAYERS;
    Inc(BaseScore, (AI_SCHED_MAX_PLAYERS - PlayerDist) * 4);
  end;

  Result := BaseScore + AgeBonus;
end;

function TAIBudgetScheduler.SelectNextCandidate(CurrentTick: Int64;
  PreferredPlayer: Byte; AllowRepeatSameSlot: Boolean): LongInt;
var
  I, BestIdx, Score, BestScore, BestTaskId: LongInt;
begin
  BestIdx := SPATIAL_INVALID_INDEX;
  BestScore := -1;
  BestTaskId := MaxInt;

  for I := 0 to FMaxTasks - 1 do
  begin
    if (not FSlots[I].Active) or (not FSlots[I].Enabled) then
      Continue;
    if (not FSlots[I].InProgress) and (FSlots[I].NextRunTick > CurrentTick) then
      Continue;
    if (not AllowRepeatSameSlot) and (FSlotRanThisTick[I] <> 0) then
      Continue;

    Score := EffectivePriorityScore(FSlots[I], CurrentTick, PreferredPlayer);
    if (Score > BestScore) or
       ((Score = BestScore) and (FSlots[I].TaskId < BestTaskId)) then
    begin
      BestScore := Score;
      BestTaskId := FSlots[I].TaskId;
      BestIdx := I;
    end;
  end;

  Result := BestIdx;
end;

function TAIBudgetScheduler.ExecuteTick(CurrentTick: Int64): TAISchedulerTickStats;
var
  StartQpc, NowTickQpc: Int64;
  I, CandIdx, SlicesRun, TasksDone, DeferredCnt: LongInt;
  WorkUsed, WorkCap: LongInt;
  ElapsedMs, RemainingMs: Double;
  UseClock, UseWork, BudgetExhausted: Boolean;
  Ctx: TAITaskContext;
  Age: Int64;
  P: Integer;
begin
  Result.TickIndex := CurrentTick;
  Result.TasksCompleted := 0;
  Result.SlicesExecuted := 0;
  Result.TasksDeferred := 0;
  Result.ElapsedMs := 0.0;
  Result.BudgetMs := FMaxBudgetMs;
  Result.BudgetExceeded := False;
  Result.WorkUnitsUsed := 0;
  Result.WorkUnitsCap := FMaxWorkUnitsPerTick;
  for P := 0 to AI_SCHED_MAX_PLAYERS - 1 do
    Result.PerPlayerSlices[P] := 0;
  HashInit(Result.TraceChecksum);

  if FMaxTasks > 0 then
    FillChar(FSlotRanThisTick[0], FMaxTasks, 0);

  { Stamp ReadySinceTick on newly due tasks }
  for I := 0 to FMaxTasks - 1 do
  begin
    if FSlots[I].Active and FSlots[I].Enabled then
    begin
      if (FSlots[I].InProgress or (FSlots[I].NextRunTick <= CurrentTick)) and
         (FSlots[I].ReadySinceTick < 0) then
        FSlots[I].ReadySinceTick := CurrentTick;
    end;
  end;

  UseClock := (FBudgetMode = sbWallClockQPC) or (FBudgetMode = sbHybrid);
  UseWork := ((FBudgetMode = sbWorkUnits) or (FBudgetMode = sbHybrid)) and
             (FMaxWorkUnitsPerTick > 0);
  WorkCap := FMaxWorkUnitsPerTick;

  StartQpc := NowQpc;
  SlicesRun := 0;
  TasksDone := 0;
  WorkUsed := 0;

  while SlicesRun < FMaxSlicesPerTick do
  begin
    NowTickQpc := NowQpc;
    ElapsedMs := TicksToMs(NowTickQpc - StartQpc);
    RemainingMs := FMaxBudgetMs - ElapsedMs;
    if RemainingMs < 0.0 then
      RemainingMs := 0.0;

    if SlicesRun >= FMinSlicesPerTick then
    begin
      BudgetExhausted := False;
      if UseClock and (ElapsedMs >= FMaxBudgetMs) then
        BudgetExhausted := True;
      if UseWork and (WorkUsed >= WorkCap) then
        BudgetExhausted := True;
      if BudgetExhausted then
        Break;
    end;

    { First try tasks that have not yet run a slice this tick for smooth
      round-robin distribution across all 8 players; then allow continuing
      in-progress chunked tasks if budget still remains. }
    CandIdx := SelectNextCandidate(CurrentTick, FRoundRobinPlayer, False);
    if CandIdx < 0 then
      CandIdx := SelectNextCandidate(CurrentTick, FRoundRobinPlayer, True);
    if CandIdx < 0 then
      Break;

    { In work-unit mode, avoid starting a new slice that would exceed cap once
      at least MinSlicesPerTick has executed }
    if UseWork and (SlicesRun >= FMinSlicesPerTick) and
       ((WorkUsed + FSlots[CandIdx].EstimatedWorkUnits) > WorkCap) then
      Break;

    Ctx.TaskId := FSlots[CandIdx].TaskId;
    Ctx.OwnerPlayer := FSlots[CandIdx].OwnerPlayer;
    Ctx.Category := FSlots[CandIdx].Category;
    Ctx.Priority := FSlots[CandIdx].BasePriority;
    Ctx.CurrentTick := CurrentTick;
    Ctx.Cursor := FSlots[CandIdx].Cursor;
    Ctx.ItemCount := FSlots[CandIdx].ItemCount;
    Ctx.SliceSize := FSlots[CandIdx].SliceSize;
    Ctx.BudgetRemainingMs := RemainingMs;
    if UseWork then
      Ctx.WorkUnitsRemaining := WorkCap - WorkUsed
    else
      Ctx.WorkUnitsRemaining := MaxInt;
    Ctx.UserData := FSlots[CandIdx].UserData;
    Ctx.CompletedPass := True;
    Ctx.WorkUnitsSpent := FSlots[CandIdx].EstimatedWorkUnits;

    if Assigned(FSlots[CandIdx].ProcCallback) then
      FSlots[CandIdx].ProcCallback(Ctx)
    else if Assigned(FSlots[CandIdx].MethodCallback) then
      FSlots[CandIdx].MethodCallback(Ctx);

    Inc(SlicesRun);
    Inc(FSlots[CandIdx].TotalSlices);
    FSlots[CandIdx].LastRunTick := CurrentTick;
    FSlotRanThisTick[CandIdx] := 1;
    Inc(Result.PerPlayerSlices[FSlots[CandIdx].OwnerPlayer]);

    if Ctx.WorkUnitsSpent <= 0 then
      Inc(WorkUsed, 1)
    else
      Inc(WorkUsed, Ctx.WorkUnitsSpent);

    HashMixI32(Result.TraceChecksum, Ctx.TaskId);
    HashMixI32(Result.TraceChecksum, Ctx.Cursor);
    if Ctx.CompletedPass then
      HashMixU32(Result.TraceChecksum, 1)
    else
      HashMixU32(Result.TraceChecksum, 0);

    if Ctx.CompletedPass then
    begin
      Inc(TasksDone);
      Inc(FSlots[CandIdx].TotalRuns);
      FSlots[CandIdx].Cursor := 0;
      FSlots[CandIdx].InProgress := False;
      FSlots[CandIdx].ReadySinceTick := -1;

      if FSlots[CandIdx].IntervalTicks > 0 then
        FSlots[CandIdx].NextRunTick := CurrentTick + FSlots[CandIdx].IntervalTicks
      else
      begin
        { One-shot task retires upon completion }
        FSlots[CandIdx].Active := False;
        FSlots[CandIdx].Enabled := False;
        FSlots[CandIdx].ProcCallback := nil;
        FSlots[CandIdx].MethodCallback := nil;
        Dec(FActiveCount);
      end;
    end
    else
    begin
      FSlots[CandIdx].Cursor := Ctx.Cursor;
      FSlots[CandIdx].InProgress := True;
    end;

    FRoundRobinPlayer := (FSlots[CandIdx].OwnerPlayer + 1) mod AI_SCHED_MAX_PLAYERS;
  end;

  { Count remaining ready/deferred tasks and track max deferral age }
  DeferredCnt := 0;
  for I := 0 to FMaxTasks - 1 do
  begin
    if FSlots[I].Active and FSlots[I].Enabled then
    begin
      if FSlots[I].InProgress or (FSlots[I].NextRunTick <= CurrentTick) then
      begin
        Inc(DeferredCnt);
        Inc(FSlots[I].TotalDeferrals);
        if FSlots[I].ReadySinceTick >= 0 then
        begin
          Age := CurrentTick - FSlots[I].ReadySinceTick + 1;
          if Age > FMaxDeferralAge then
            FMaxDeferralAge := Age;
        end;
      end;
    end;
  end;

  NowTickQpc := NowQpc;
  ElapsedMs := TicksToMs(NowTickQpc - StartQpc);

  Result.TasksCompleted := TasksDone;
  Result.SlicesExecuted := SlicesRun;
  Result.TasksDeferred := DeferredCnt;
  Result.ElapsedMs := ElapsedMs;
  Result.WorkUnitsUsed := WorkUsed;
  Result.BudgetExceeded := UseClock and (ElapsedMs > FMaxBudgetMs);

  Inc(FTotalTicks);
  Inc(FTotalTasksCompleted, TasksDone);
  Inc(FTotalSlicesExecuted, SlicesRun);
  Inc(FTotalDeferrals, DeferredCnt);
  if Result.BudgetExceeded then
    Inc(FOverBudgetTicks);
  FTotalElapsedMs := FTotalElapsedMs + ElapsedMs;
  if ElapsedMs > FMaxTickMs then
    FMaxTickMs := ElapsedMs;
  FLastTickStats := Result;
end;

function TAIBudgetScheduler.GetStats: TAISchedulerStats;
begin
  Result.ActiveTasks := FActiveCount;
  Result.MaxTasks := FMaxTasks;
  Result.TotalTicks := FTotalTicks;
  Result.TotalTasksCompleted := FTotalTasksCompleted;
  Result.TotalSlicesExecuted := FTotalSlicesExecuted;
  Result.TotalDeferrals := FTotalDeferrals;
  Result.OverBudgetTicks := FOverBudgetTicks;
  if FTotalTicks > 0 then
    Result.AvgTickMs := FTotalElapsedMs / FTotalTicks
  else
    Result.AvgTickMs := 0.0;
  Result.MaxTickMs := FMaxTickMs;
  Result.MaxDeferralAge := FMaxDeferralAge;
  Result.LastTick := FLastTickStats;
end;

{===============================================================================
  Reference Brute-Force Helpers & Benchmark / Self-Test Drivers
===============================================================================}

procedure GenerateBattlefieldUnits(var Units: TSpatialUnitInputArray;
  AUnitCount: LongInt; AWorldSize: Single; ATeamCount: Integer; ASeed: LongWord);
var
  Rng: LongWord;
  I, TeamIdx, ClusterIdx: LongInt;
  ClusterX: array[0..15] of Single;
  ClusterY: array[0..15] of Single;
  Angle, Dist, UX, UY: Single;
  Flags: LongWord;
begin
  SetLength(Units, AUnitCount);
  Rng := ASeed;
  if ATeamCount < 2 then
    ATeamCount := 2;
  if ATeamCount > 8 then
    ATeamCount := 8;

  { 8 faction bases around the perimeter + 8 central frontline clash hotspots }
  for I := 0 to 7 do
  begin
    Angle := (I / 8.0) * 6.2831853;
    ClusterX[I] := AWorldSize * 0.5 + Cos(Angle) * (AWorldSize * 0.36);
    ClusterY[I] := AWorldSize * 0.5 + Sin(Angle) * (AWorldSize * 0.36);

    ClusterX[8 + I] := AWorldSize * 0.5 + Cos(Angle + 0.18) * (AWorldSize * 0.16);
    ClusterY[8 + I] := AWorldSize * 0.5 + Sin(Angle + 0.18) * (AWorldSize * 0.16);
  end;

  for I := 0 to AUnitCount - 1 do
  begin
    TeamIdx := I mod ATeamCount;

    if (XorShiftNext(Rng) mod 100) < 65 then
    begin
      { Frontline combat formation cluster }
      ClusterIdx := 8 + TeamIdx;
      Dist := XorShiftFloat01(Rng) * 85.0;
      Angle := XorShiftFloat01(Rng) * 6.2831853;
      UX := ClusterX[ClusterIdx] + Cos(Angle) * Dist;
      UY := ClusterY[ClusterIdx] + Sin(Angle) * Dist;
      Flags := UNIT_FLAG_ALIVE or UNIT_FLAG_MILITARY or UNIT_FLAG_ATTACKABLE or
               UNIT_FLAG_SELECTABLE or UNIT_FLAG_FORMATION;
      if (XorShiftNext(Rng) mod 16) = 0 then
        Flags := Flags or UNIT_FLAG_ARTILLERY;
    end
    else if (XorShiftNext(Rng) mod 100) < 85 then
    begin
      { Base economy / reserve cluster }
      ClusterIdx := TeamIdx;
      Dist := XorShiftFloat01(Rng) * 95.0;
      Angle := XorShiftFloat01(Rng) * 6.2831853;
      UX := ClusterX[ClusterIdx] + Cos(Angle) * Dist;
      UY := ClusterY[ClusterIdx] + Sin(Angle) * Dist;
      if (XorShiftNext(Rng) mod 5) = 0 then
        Flags := UNIT_FLAG_ALIVE or XSpatialGridFast.UNIT_FLAG_BUILDING or UNIT_FLAG_ATTACKABLE
      else
        Flags := UNIT_FLAG_ALIVE or UNIT_FLAG_PEASANT or UNIT_FLAG_ATTACKABLE or
                 UNIT_FLAG_SELECTABLE or UNIT_FLAG_IDLE;
    end
    else
    begin
      { Scattered scouts / raiders across entire battlefield }
      UX := XorShiftFloat01(Rng) * AWorldSize;
      UY := XorShiftFloat01(Rng) * AWorldSize;
      Flags := UNIT_FLAG_ALIVE or UNIT_FLAG_MILITARY or UNIT_FLAG_ATTACKABLE or
               UNIT_FLAG_SELECTABLE;
    end;

    if UX < 0.0 then UX := 0.0 else if UX > AWorldSize then UX := AWorldSize;
    if UY < 0.0 then UY := 0.0 else if UY > AWorldSize then UY := AWorldSize;

    Units[I].UnitId := 10000 + I;
    Units[I].PosX := UX;
    Units[I].PosY := UY;
    Units[I].Team := Byte(TeamIdx);
    Units[I].Reserved1 := 0;
    Units[I].Reserved2 := 0;
    Units[I].Flags := Flags;
  end;
end;

function BruteForceQueryRadius(const Units: array of TSpatialUnitInput;
  ACount: LongInt; CenterX, CenterY, Radius: Single;
  const Filter: TSpatialQueryFilter;
  var OutIds: TSpatialLongIntArray; MaxResults: LongInt): LongInt;
var
  I, Matched: LongInt;
  CenterXD, CenterYD, RadiusSqD, DX, DY: Double;
  T: Byte;
begin
  Result := 0;
  if (ACount <= 0) or (Radius < 0.0) or (Filter.TeamMask = 0) or (MaxResults <= 0) then
    Exit;

  SetLength(OutIds, ACount);
  Matched := 0;
  CenterXD := CenterX;
  CenterYD := CenterY;
  RadiusSqD := 1.0 * Radius * Radius;

  for I := 0 to ACount - 1 do
  begin
    T := Units[I].Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;
    if (Filter.TeamMask and (LongWord(1) shl T)) = 0 then
      Continue;
    if ((Units[I].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
       ((Units[I].Flags and Filter.ExcludedFlags) <> 0) then
      Continue;
    if Units[I].UnitId = Filter.ExcludeUnitId then
      Continue;

    DX := Units[I].PosX - CenterXD;
    DY := Units[I].PosY - CenterYD;
    if (DX * DX + DY * DY) <= RadiusSqD then
    begin
      OutIds[Matched] := Units[I].UnitId;
      Inc(Matched);
    end;
  end;

  if Matched > 1 then
    SortLongIntAscending(@OutIds[0], Matched);
  if Matched > MaxResults then
    Matched := MaxResults;
  SetLength(OutIds, Matched);
  Result := Matched;
end;

function BruteForceQueryRect(const Units: array of TSpatialUnitInput;
  ACount: LongInt; MinX, MinY, MaxX, MaxY: Single;
  const Filter: TSpatialQueryFilter;
  var OutIds: TSpatialLongIntArray; MaxResults: LongInt): LongInt;
var
  I, Matched: LongInt;
  Tmp: Single;
  T: Byte;
begin
  Result := 0;
  if (ACount <= 0) or (Filter.TeamMask = 0) or (MaxResults <= 0) then
    Exit;

  if MinX > MaxX then begin Tmp := MinX; MinX := MaxX; MaxX := Tmp; end;
  if MinY > MaxY then begin Tmp := MinY; MinY := MaxY; MaxY := Tmp; end;

  SetLength(OutIds, ACount);
  Matched := 0;
  for I := 0 to ACount - 1 do
  begin
    T := Units[I].Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;
    if (Filter.TeamMask and (LongWord(1) shl T)) = 0 then
      Continue;
    if ((Units[I].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
       ((Units[I].Flags and Filter.ExcludedFlags) <> 0) then
      Continue;
    if Units[I].UnitId = Filter.ExcludeUnitId then
      Continue;
    if (Units[I].PosX >= MinX) and (Units[I].PosX <= MaxX) and
       (Units[I].PosY >= MinY) and (Units[I].PosY <= MaxY) then
    begin
      OutIds[Matched] := Units[I].UnitId;
      Inc(Matched);
    end;
  end;

  if Matched > 1 then
    SortLongIntAscending(@OutIds[0], Matched);
  if Matched > MaxResults then
    Matched := MaxResults;
  SetLength(OutIds, Matched);
  Result := Matched;
end;

function BruteForceFindNearest(const Units: array of TSpatialUnitInput;
  ACount: LongInt; CenterX, CenterY, MaxRadius: Single;
  const Filter: TSpatialQueryFilter;
  out BestUnitId: LongInt; out BestDistSq: Double): Boolean;
var
  I: LongInt;
  CenterXD, CenterYD, MaxRadSqD, DX, DY, DSq: Double;
  HasCap: Boolean;
  T: Byte;
begin
  Result := False;
  BestUnitId := SPATIAL_INVALID_INDEX;
  BestDistSq := 0.0;
  if (ACount <= 0) or (Filter.TeamMask = 0) then
    Exit;

  CenterXD := CenterX;
  CenterYD := CenterY;
  HasCap := MaxRadius > 0.0;
  if HasCap then
    MaxRadSqD := 1.0 * MaxRadius * MaxRadius
  else
    MaxRadSqD := 0.0;

  for I := 0 to ACount - 1 do
  begin
    T := Units[I].Team;
    if T >= SPATIAL_MAX_TEAMS then
      T := SPATIAL_MAX_TEAMS - 1;
    if (Filter.TeamMask and (LongWord(1) shl T)) = 0 then
      Continue;
    if ((Units[I].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
       ((Units[I].Flags and Filter.ExcludedFlags) <> 0) then
      Continue;
    if Units[I].UnitId = Filter.ExcludeUnitId then
      Continue;

    DX := Units[I].PosX - CenterXD;
    DY := Units[I].PosY - CenterYD;
    DSq := DX * DX + DY * DY;
    if HasCap and (DSq > MaxRadSqD) then
      Continue;

    if (not Result) or (DSq < BestDistSq) or
       ((DSq = BestDistSq) and (Units[I].UnitId < BestUnitId)) then
    begin
      Result := True;
      BestDistSq := DSq;
      BestUnitId := Units[I].UnitId;
    end;
  end;
end;

{ Benchmark AI callback simulating chunked formation + idle-scan slices }
type
  PBenchAIShared = ^TBenchAIShared;
  TBenchAIShared = record
    Grid: TFastSpatialGrid;
    Units: PSpatialUnitInputBuf;
    UnitCount: LongInt;
    AccumHash: LongWord;
  end;

procedure BenchAITaskCallback(var Ctx: TAITaskContext);
var
  Shared: PBenchAIShared;
  StartIdx, EndIdx, I: LongInt;
  Nearest: TSpatialNearestResult;
begin
  Shared := PBenchAIShared(Ctx.UserData);
  StartIdx := Ctx.Cursor;
  EndIdx := StartIdx + Ctx.SliceSize;
  if EndIdx > Ctx.ItemCount then
    EndIdx := Ctx.ItemCount;

  { Each slice performs lightweight spatial probes for units belonging to OwnerPlayer }
  for I := StartIdx to EndIdx - 1 do
  begin
    if (I < Shared^.UnitCount) and ((I and 7) = LongInt(Ctx.OwnerPlayer)) then
    begin
      if Shared^.Grid.FindNearestEnemy(
           Shared^.Units^[I].PosX, Shared^.Units^[I].PosY, 36.0,
           Ctx.OwnerPlayer, UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE,
           UNIT_FLAG_NONE, Shared^.Units^[I].UnitId, Nearest) then
        Shared^.AccumHash := Shared^.AccumHash xor LongWord(Nearest.UnitId);
    end;
  end;

  Ctx.Cursor := EndIdx;
  Ctx.CompletedPass := (Ctx.Cursor >= Ctx.ItemCount);
  Ctx.WorkUnitsSpent := EndIdx - StartIdx;
  if Ctx.WorkUnitsSpent < 1 then
    Ctx.WorkUnitsSpent := 1;
end;

function RunSpatialGridFastBenchmark(AUnitCount, ANearestQueries,
  ARadiusQueries: LongInt): TSpatialBenchmarkStats;
var
  Units: TSpatialUnitInputArray;
  Grid: TFastSpatialGrid;
  Sched: TAIBudgetScheduler;
  Shared: TBenchAIShared;
  OutBuf: TSpatialLongIntArray;
  NearestRes: TSpatialNearestResult;
  Filter: TSpatialQueryFilter;
  Freq, T0, T1: Int64;
  Iter, I, Matched, BfSamples, BfUid: LongInt;
  BfDistSq: Double;
  IterMs, TotalRebuildMs, MinRebuildMs, BfMs: Double;
  TotalCellsVis, TotalUnitsChk: Int64;
  PlayerIdx: Byte;
  Prio: TAITaskPriority;
  TickIdx: LongInt;
begin
  if AUnitCount < 100 then AUnitCount := 100;
  if ANearestQueries < 100 then ANearestQueries := 100;
  if ARadiusQueries < 100 then ARadiusQueries := 100;

  Result.UnitCount := AUnitCount;
  Result.TeamCount := 8;
  Result.WorldSize := 1024.0;
  Result.CellSize := 8.0;
  Result.RebuildIterations := 20;
  Result.NearestQueryCount := ANearestQueries;
  Result.NearestSearchRadius := 48.0;
  Result.RadiusQueryCount := ARadiusQueries;
  Result.RadiusSearchDist := 20.0;
  Result.NearestFoundCount := 0;
  Result.RadiusTotalMatches := 0;
  Result.SchedulerTicks := 30;
  Result.SchedulerBudgetMs := 1.5;
  HashInit(Result.ResultChecksum);

  Freq := QueryQpcFreq;
  GenerateBattlefieldUnits(Units, AUnitCount, Result.WorldSize, Result.TeamCount,
    LongWord($C055AC33));

  Grid := TFastSpatialGrid.Create(0.0, 0.0, Result.WorldSize, Result.WorldSize,
    Result.CellSize, AUnitCount);
  Sched := nil;
  try
    Result.GridWidth := Grid.GridWidth;
    Result.GridHeight := Grid.GridHeight;
    Grid.ReserveQueryScratch(4096);
    Grid.ResetDiagnostics;

    { Warmup pass }
    Grid.RebuildFromUnits(@Units[0], AUnitCount);
    Grid.ResetDiagnostics;

    { 1. Benchmark 20,000-unit O(N) rebuilds }
    TotalRebuildMs := 0.0;
    MinRebuildMs := 1.0E12;
    for Iter := 1 to Result.RebuildIterations do
    begin
      T0 := QueryQpcNow;
      Grid.RebuildFromUnits(@Units[0], AUnitCount);
      T1 := QueryQpcNow;
      IterMs := ((T1 - T0) * 1000.0) / Freq;
      TotalRebuildMs := TotalRebuildMs + IterMs;
      if IterMs < MinRebuildMs then
        MinRebuildMs := IterMs;
    end;
    Result.AvgRebuildMs := TotalRebuildMs / Result.RebuildIterations;
    Result.MinRebuildMs := MinRebuildMs;

    { 2. Benchmark 5,000 combat FindNearestEnemy queries }
    TotalCellsVis := 0;
    TotalUnitsChk := 0;
    T0 := QueryQpcNow;
    for I := 0 to ANearestQueries - 1 do
    begin
      if Grid.FindNearestEnemy(
           Units[I mod AUnitCount].PosX,
           Units[I mod AUnitCount].PosY,
           Result.NearestSearchRadius,
           Units[I mod AUnitCount].Team,
           UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE,
           UNIT_FLAG_NONE,
           Units[I mod AUnitCount].UnitId,
           NearestRes) then
      begin
        Inc(Result.NearestFoundCount);
        HashMixI32(Result.ResultChecksum, NearestRes.UnitId);
      end
      else
        HashMixI32(Result.ResultChecksum, -1);
      Inc(TotalCellsVis, NearestRes.CellsVisited);
      Inc(TotalUnitsChk, NearestRes.UnitsChecked);
    end;
    T1 := QueryQpcNow;
    Result.NearestTotalMs := ((T1 - T0) * 1000.0) / Freq;
    Result.NearestAvgUs := (Result.NearestTotalMs * 1000.0) / ANearestQueries;
    Result.NearestAvgCellsVisited := (1.0 * TotalCellsVis) / ANearestQueries;
    Result.NearestAvgUnitsChecked := (1.0 * TotalUnitsChk) / ANearestQueries;

    { 3. Benchmark 1,000 deterministic QueryRadius tactical AoE queries }
    SetLength(OutBuf, 512);
    T0 := QueryQpcNow;
    for I := 0 to ARadiusQueries - 1 do
    begin
      Filter := MakeSpatialFilter(
        EnemyMaskForTeam(Units[(I * 7) mod AUnitCount].Team),
        UNIT_FLAG_ALIVE,
        UNIT_FLAG_NONE,
        Units[(I * 7) mod AUnitCount].UnitId);
      Matched := Grid.QueryRadius(
        Units[(I * 7) mod AUnitCount].PosX,
        Units[(I * 7) mod AUnitCount].PosY,
        Result.RadiusSearchDist,
        Filter,
        OutBuf,
        Length(OutBuf),
        True);
      Inc(Result.RadiusTotalMatches, Matched);
      HashMixI32(Result.ResultChecksum, Matched);
      if Matched > 0 then
        HashMixI32(Result.ResultChecksum, OutBuf[0]);
    end;
    T1 := QueryQpcNow;
    Result.RadiusTotalMs := ((T1 - T0) * 1000.0) / Freq;
    Result.RadiusAvgUs := (Result.RadiusTotalMs * 1000.0) / ARadiusQueries;

    Result.CombinedTickMs := Result.AvgRebuildMs + Result.NearestTotalMs;
    Result.HeapReallocsDuringBench := Grid.HeapReallocations;

    { 4. Measure O(N^2) brute-force baseline on sample to report exact speedup }
    BfSamples := 150;
    if BfSamples > ANearestQueries then
      BfSamples := ANearestQueries;
    Result.BruteForceSampleCount := BfSamples;
    T0 := QueryQpcNow;
    for I := 0 to BfSamples - 1 do
    begin
      Filter := MakeSpatialFilter(
        EnemyMaskForTeam(Units[I mod AUnitCount].Team),
        UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE,
        UNIT_FLAG_NONE,
        Units[I mod AUnitCount].UnitId);
      BruteForceFindNearest(Units, AUnitCount,
        Units[I mod AUnitCount].PosX,
        Units[I mod AUnitCount].PosY,
        Result.NearestSearchRadius,
        Filter, BfUid, BfDistSq);
      if BfUid = -999999 then
        HashMixI32(Result.ResultChecksum, BfUid);
    end;
    T1 := QueryQpcNow;
    BfMs := ((T1 - T0) * 1000.0) / Freq;
    Result.BruteForceEst5000Ms := BfMs * ((1.0 * ANearestQueries) / BfSamples);
    if Result.NearestTotalMs > 0.0001 then
      Result.SpeedupVsBruteForce := Result.BruteForceEst5000Ms / Result.NearestTotalMs
    else
      Result.SpeedupVsBruteForce := 0.0;

    { 5. Benchmark TAIBudgetScheduler governing 8 AI players over 30 ticks }
    Sched := TAIBudgetScheduler.Create(Result.SchedulerBudgetMs, 128);
    Shared.Grid := Grid;
    Shared.Units := @Units[0];
    Shared.UnitCount := AUnitCount;
    Shared.AccumHash := 0;

    for PlayerIdx := 0 to 7 do
    begin
      if (PlayerIdx and 1) = 0 then
        Prio := atpHigh
      else
        Prio := atpNormal;
      Sched.RegisterTask(PlayerIdx, atcFormation, Prio, 4, AUnitCount, 256, 10,
        @BenchAITaskCallback, PtrInt(@Shared), PlayerIdx);
      Sched.RegisterTask(PlayerIdx, atcIdleScan, atpLow, 8, AUnitCount, 512, 8,
        @BenchAITaskCallback, PtrInt(@Shared), (PlayerIdx + 3) mod 8);
    end;

    for TickIdx := 0 to Result.SchedulerTicks - 1 do
      Sched.ExecuteTick(TickIdx);

    Result.SchedulerAvgTickMs := Sched.GetStats.AvgTickMs;
    Result.SchedulerMaxTickMs := Sched.GetStats.MaxTickMs;
    Result.SchedulerTotalSlices := Sched.GetStats.TotalSlicesExecuted;
  finally
    Sched.Free;
    Grid.Free;
  end;
end;

function FormatSpatialBenchmarkReport(const Bench: TSpatialBenchmarkStats): string;
var
  NL: string;
begin
  NL := #13#10;
  Result :=
    '=== XSpatialGridFast 20,000-Unit Battle Benchmark (' + SPATIAL_FAST_ARCH + ') ===' + NL +
    'Units / Teams       : ' + IntToStr(Bench.UnitCount) + ' units / ' +
      IntToStr(Bench.TeamCount) + ' players' + NL +
    'Grid Geometry       : ' + FormatFixed(Bench.WorldSize, 0) + 'x' +
      FormatFixed(Bench.WorldSize, 0) + ' world, cell=' +
      FormatFixed(Bench.CellSize, 1) + ' (' + IntToStr(Bench.GridWidth) + 'x' +
      IntToStr(Bench.GridHeight) + ' = ' +
      IntToStr(Bench.GridWidth * Bench.GridHeight) + ' cells)' + NL +
    'O(N) Rebuild (' + IntToStr(Bench.UnitCount) + 'u) : avg ' +
      FormatFixed(Bench.AvgRebuildMs, 3) + ' ms/tick (min ' +
      FormatFixed(Bench.MinRebuildMs, 3) + ' ms, ' +
      IntToStr(Bench.HeapReallocsDuringBench) + ' heap allocs)' + NL +
    'FindNearestEnemy    : ' + IntToStr(Bench.NearestQueryCount) + ' queries (r=' +
      FormatFixed(Bench.NearestSearchRadius, 1) + ') in ' +
      FormatFixed(Bench.NearestTotalMs, 3) + ' ms (' +
      FormatFixed(Bench.NearestAvgUs, 2) + ' us/query, ' +
      IntToStr(Bench.NearestFoundCount) + ' hits)' + NL +
    '  Avg Search Work   : ' + FormatFixed(Bench.NearestAvgCellsVisited, 2) +
      ' cells / ' + FormatFixed(Bench.NearestAvgUnitsChecked, 2) + ' units per query' + NL +
    '  vs Brute-Force    : est ' + FormatFixed(Bench.BruteForceEst5000Ms, 2) +
      ' ms -> ' + FormatFixed(Bench.SpeedupVsBruteForce, 1) + 'x speedup' + NL +
    'QueryRadius (Sorted): ' + IntToStr(Bench.RadiusQueryCount) + ' queries (r=' +
      FormatFixed(Bench.RadiusSearchDist, 1) + ') in ' +
      FormatFixed(Bench.RadiusTotalMs, 3) + ' ms (' +
      FormatFixed(Bench.RadiusAvgUs, 2) + ' us/query, ' +
      IntToStr(Bench.RadiusTotalMatches) + ' matches)' + NL +
    'Combined Tick Cost  : ' + FormatFixed(Bench.CombinedTickMs, 3) +
      ' ms/tick (Rebuild + ' + IntToStr(Bench.NearestQueryCount) + ' combat queries)' + NL +
    'AI Budget Scheduler : ' + IntToStr(Bench.SchedulerTicks) + ' ticks @ ' +
      FormatFixed(Bench.SchedulerBudgetMs, 2) + ' ms cap -> avg ' +
      FormatFixed(Bench.SchedulerAvgTickMs, 3) + ' ms, max ' +
      FormatFixed(Bench.SchedulerMaxTickMs, 3) + ' ms (' +
      IntToStr(Bench.SchedulerTotalSlices) + ' slices)' + NL +
    'Determinism Checksum: ' + ChecksumToHex(Bench.ResultChecksum);
end;

{ Self-test helper state for TAIBudgetScheduler verification }
type
  PTestSchedState = ^TTestSchedState;
  TTestSchedState = record
    Scheduler: TAIBudgetScheduler;
    SimCostMs: Double;
    ItemsProcessedByPlayer: array[0..AI_SCHED_MAX_PLAYERS - 1] of LongInt;
    LowPrioExecCount: LongInt;
    CritExecCount: LongInt;
    FirstTaskOrder: array[0..31] of LongInt;
    OrderCount: LongInt;
  end;

procedure TestSchedChunkedTask(var Ctx: TAITaskContext);
var
  St: PTestSchedState;
  StepEnd, Processed: LongInt;
begin
  St := PTestSchedState(Ctx.UserData);
  StepEnd := Ctx.Cursor + Ctx.SliceSize;
  if StepEnd > Ctx.ItemCount then
    StepEnd := Ctx.ItemCount;
  Processed := StepEnd - Ctx.Cursor;
  Inc(St^.ItemsProcessedByPlayer[Ctx.OwnerPlayer], Processed);

  if Ctx.Priority = atpLow then
    Inc(St^.LowPrioExecCount)
  else if Ctx.Priority = atpCritical then
    Inc(St^.CritExecCount);

  if St^.OrderCount < Length(St^.FirstTaskOrder) then
  begin
    St^.FirstTaskOrder[St^.OrderCount] := Ctx.TaskId;
    Inc(St^.OrderCount);
  end;

  { Advance deterministic manual clock to simulate real CPU work }
  if St^.SimCostMs > 0.0 then
    St^.Scheduler.AdvanceManualClockMs(St^.SimCostMs);

  Ctx.Cursor := StepEnd;
  Ctx.CompletedPass := (Ctx.Cursor >= Ctx.ItemCount);
  Ctx.WorkUnitsSpent := 10;
end;

{===============================================================================
  Shared Reusable Spatial Grid Pool (Zero Per-Call Allocation)
===============================================================================}

var
  gSharedSpatialGrid: TFastSpatialGrid = nil;
  gSharedSpatialStamp: Int64 = -1;
  gSharedSpatialWorldTag: PtrUInt = 0;

function AcquireSharedSpatialGrid(AMinX, AMinY, AWorldWidth, AWorldHeight,
  ACellSize: Single; AInitialUnitCapacity: LongInt): TFastSpatialGrid;
var
  NeedRecreate: Boolean;
begin
  if AWorldWidth <= 1.0 then AWorldWidth := 1.0;
  if AWorldHeight <= 1.0 then AWorldHeight := 1.0;
  if ACellSize <= 0.001 then ACellSize := 16.0;

  NeedRecreate := (gSharedSpatialGrid = nil) or
    (Abs(gSharedSpatialGrid.MinX - AMinX) > 0.01) or
    (Abs(gSharedSpatialGrid.MinY - AMinY) > 0.01) or
    (Abs(gSharedSpatialGrid.WorldWidth - AWorldWidth) > 0.01) or
    (Abs(gSharedSpatialGrid.WorldHeight - AWorldHeight) > 0.01) or
    (Abs(gSharedSpatialGrid.CellSize - ACellSize) > 0.01);

  if NeedRecreate then
  begin
    FreeAndNil(gSharedSpatialGrid);
    gSharedSpatialGrid := TFastSpatialGrid.Create(AMinX, AMinY,
      AWorldWidth, AWorldHeight, ACellSize, AInitialUnitCapacity);
    gSharedSpatialStamp := -1;
    gSharedSpatialWorldTag := 0;
  end
  else if AInitialUnitCapacity > gSharedSpatialGrid.Capacity then
    gSharedSpatialGrid.ReserveUnits(AInitialUnitCapacity);

  Result := gSharedSpatialGrid;
end;

function GetSharedSpatialGrid: TFastSpatialGrid;
begin
  Result := gSharedSpatialGrid;
end;

procedure ReleaseSharedSpatialGrid;
begin
  FreeAndNil(gSharedSpatialGrid);
  gSharedSpatialStamp := -1;
  gSharedSpatialWorldTag := 0;
end;

function IsSharedSpatialGridFresh(ATickStamp: Int64; AWorldTag: PtrUInt): Boolean;
begin
  Result := (gSharedSpatialGrid <> nil) and
            (gSharedSpatialStamp = ATickStamp) and
            (gSharedSpatialWorldTag = AWorldTag) and
            (ATickStamp >= 0);
end;

procedure MarkSharedSpatialGridFresh(ATickStamp: Int64; AWorldTag: PtrUInt);
begin
  gSharedSpatialStamp := ATickStamp;
  gSharedSpatialWorldTag := AWorldTag;
end;

procedure InvalidateSharedSpatialGrid;
begin
  gSharedSpatialStamp := -1;
  gSharedSpatialWorldTag := 0;
end;

{ Helper verifying Reinforced kindb, annulus, early-out, and bounds queries }
function VerifyKindbSpatialQueries(out ErrMsg: string): Boolean;
const
  KINDB_UNITS = 1500;
  KINDB_QUERIES = 300;
var
  UnitsEx: TSpatialUnitInputExArray;
  GridEx: TFastSpatialGrid;
  OutSlots, OutUids, RefUids: TSpatialLongIntArray;
  Filter: TSpatialQueryFilter;
  NearestRes: TSpatialNearestResult;
  Rng, KMask, UFlags, UKind: LongWord;
  I, J, K, CntFast, CntSlots, CntRef, RefUid, TeamIdx: LongInt;
  CX, CY, MinR, MaxR, BRad: Single;
  CXD, CYD, MaxRD, DX, DY, DSq, MinRSq, MaxRSq, EffR, RefDistSq: Double;
  RefFound, FastAny, RefAny: Boolean;
begin
  Result := False;
  ErrMsg := '';
  SetLength(UnitsEx, KINDB_UNITS);
  Rng := LongWord($BADC0FFE);

  for I := 0 to KINDB_UNITS - 1 do
  begin
    TeamIdx := I mod 8;
    UFlags := UNIT_FLAG_ALIVE or UNIT_FLAG_ATTACKABLE;
    case (I mod 6) of
      0: begin UKind := SPATIAL_KIND_INFANTRY;  BRad := 0.5; end;
      1: begin UKind := SPATIAL_KIND_CAVALRY;   BRad := 0.9; end;
      2: begin UKind := SPATIAL_KIND_ARTILLERY; BRad := 1.4; UFlags := UFlags or UNIT_FLAG_ARTILLERY; end;
      3: begin UKind := SPATIAL_KIND_BUILDING;  BRad := 4.5; UFlags := UFlags or XSpatialGridFast.UNIT_FLAG_BUILDING; end;
      4: begin UKind := SPATIAL_KIND_PEASANT;   BRad := 0.4; UFlags := UFlags or UNIT_FLAG_PEASANT; end;
    else
      begin UKind := SPATIAL_KIND_TOWER or SPATIAL_KIND_BUILDING; BRad := 3.0; UFlags := UFlags or XSpatialGridFast.UNIT_FLAG_BUILDING; end;
    end;
    UnitsEx[I].UnitId := 50000 + I;
    UnitsEx[I].PosX := -15.0 + XorShiftFloat01(Rng) * 542.0;
    UnitsEx[I].PosY := -15.0 + XorShiftFloat01(Rng) * 542.0;
    UnitsEx[I].BoundRad := BRad;
    UnitsEx[I].Team := Byte(TeamIdx);
    UnitsEx[I].Reserved1 := 0;
    UnitsEx[I].Reserved2 := 0;
    UnitsEx[I].Flags := UFlags;
    UnitsEx[I].KindMask := UKind;
    UnitsEx[I].ObjPtr := Pointer(PtrUInt(I + 1));
  end;

  GridEx := TFastSpatialGrid.Create(0.0, 0.0, 512.0, 512.0, 8.0, KINDB_UNITS);
  try
    GridEx.ReserveQueryScratch(KINDB_UNITS);
    GridEx.ResetDiagnostics;
    GridEx.RebuildFromUnitsEx(@UnitsEx[0], KINDB_UNITS);

    SetLength(OutSlots, KINDB_UNITS);
    SetLength(OutUids, KINDB_UNITS);
    SetLength(RefUids, KINDB_UNITS);

    for I := 0 to KINDB_QUERIES - 1 do
    begin
      CX := -10.0 + XorShiftFloat01(Rng) * 532.0;
      CY := -10.0 + XorShiftFloat01(Rng) * 532.0;
      if (I mod 3) = 0 then
        MinR := 0.0
      else
        MinR := 4.0 + XorShiftFloat01(Rng) * 24.0;
      MaxR := MinR + 8.0 + XorShiftFloat01(Rng) * 70.0;
      CXD := CX;
      CYD := CY;
      MaxRD := MaxR;

      case (I mod 5) of
        0: KMask := SPATIAL_KIND_INFANTRY or SPATIAL_KIND_CAVALRY;
        1: KMask := SPATIAL_KIND_ARTILLERY;
        2: KMask := SPATIAL_KIND_BUILDING;
        3: KMask := SPATIAL_KIND_TOWER;
      else
        KMask := SPATIAL_KIND_MASK_ALL;
      end;

      Filter := MakeSpatialFilter(EnemyMaskForTeam(Byte(I mod 8)),
        UNIT_FLAG_ALIVE, UNIT_FLAG_NONE, UnitsEx[I mod KINDB_UNITS].UnitId);

      { 1. Verify FindNearestKind (annulus + kindb + ObjPtr) }
      GridEx.FindNearestKind(CX, CY, MinR, MaxR, Filter, KMask, NearestRes);
      RefFound := False;
      RefUid := SPATIAL_INVALID_INDEX;
      RefDistSq := 0.0;
      MinRSq := 1.0 * MinR * MinR;
      MaxRSq := 1.0 * MaxR * MaxR;
      for J := 0 to KINDB_UNITS - 1 do
      begin
        if (Filter.TeamMask and (LongWord(1) shl UnitsEx[J].Team)) = 0 then Continue;
        if ((UnitsEx[J].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
           ((UnitsEx[J].Flags and Filter.ExcludedFlags) <> 0) then Continue;
        if (UnitsEx[J].KindMask and KMask) = 0 then Continue;
        if UnitsEx[J].UnitId = Filter.ExcludeUnitId then Continue;
        DX := UnitsEx[J].PosX - CXD;
        DY := UnitsEx[J].PosY - CYD;
        DSq := DX * DX + DY * DY;
        if (MinR > 0.0) and (DSq < MinRSq) then Continue;
        if DSq > MaxRSq then Continue;
        if (not RefFound) or (DSq < RefDistSq) or
           ((DSq = RefDistSq) and (UnitsEx[J].UnitId < RefUid)) then
        begin
          RefFound := True;
          RefDistSq := DSq;
          RefUid := UnitsEx[J].UnitId;
        end;
      end;

      if (NearestRes.Found <> RefFound) or
         (RefFound and ((NearestRes.UnitId <> RefUid) or
          (NearestRes.ObjPtr <> Pointer(PtrUInt((RefUid - 50000) + 1))))) then
      begin
        ErrMsg := 'FAIL: FindNearestKind mismatch on query #' + IntToStr(I);
        Exit;
      end;

      { 2. Verify QueryRadiusKind (both UnitId and ReturnSlots modes) }
      CntFast := GridEx.QueryRadiusKind(CX, CY, MinR, MaxR, Filter, KMask,
        OutUids, KINDB_UNITS, False, True);
      CntSlots := GridEx.QueryRadiusKind(CX, CY, MinR, MaxR, Filter, KMask,
        OutSlots, KINDB_UNITS, True, True);
      CntRef := 0;
      for J := 0 to KINDB_UNITS - 1 do
      begin
        if (Filter.TeamMask and (LongWord(1) shl UnitsEx[J].Team)) = 0 then Continue;
        if ((UnitsEx[J].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
           ((UnitsEx[J].Flags and Filter.ExcludedFlags) <> 0) then Continue;
        if (UnitsEx[J].KindMask and KMask) = 0 then Continue;
        if UnitsEx[J].UnitId = Filter.ExcludeUnitId then Continue;
        DX := UnitsEx[J].PosX - CXD;
        DY := UnitsEx[J].PosY - CYD;
        DSq := DX * DX + DY * DY;
        if (MinR > 0.0) and (DSq < MinRSq) then Continue;
        if DSq > MaxRSq then Continue;
        RefUids[CntRef] := UnitsEx[J].UnitId;
        Inc(CntRef);
      end;
      if CntRef > 1 then
        SortLongIntAscending(@RefUids[0], CntRef);

      if (CntFast <> CntRef) or (CntSlots <> CntRef) then
      begin
        ErrMsg := 'FAIL: QueryRadiusKind count mismatch on query #' + IntToStr(I);
        Exit;
      end;
      for K := 0 to CntRef - 1 do
      begin
        if (OutUids[K] <> RefUids[K]) or (GridEx.GetUnitId(OutSlots[K]) <> RefUids[K]) then
        begin
          ErrMsg := 'FAIL: QueryRadiusKind order mismatch on query #' + IntToStr(I);
          Exit;
        end;
      end;

      { 3. Verify HasAnyInRadius }
      FastAny := GridEx.HasAnyInRadius(CX, CY, MaxR, Filter, KMask);
      RefAny := False;
      for J := 0 to KINDB_UNITS - 1 do
      begin
        if (Filter.TeamMask and (LongWord(1) shl UnitsEx[J].Team)) = 0 then Continue;
        if ((UnitsEx[J].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
           ((UnitsEx[J].Flags and Filter.ExcludedFlags) <> 0) then Continue;
        if (UnitsEx[J].KindMask and KMask) = 0 then Continue;
        if UnitsEx[J].UnitId = Filter.ExcludeUnitId then Continue;
        DX := UnitsEx[J].PosX - CXD;
        DY := UnitsEx[J].PosY - CYD;
        if (DX * DX + DY * DY) <= MaxRSq then
        begin
          RefAny := True;
          Break;
        end;
      end;
      if FastAny <> RefAny then
      begin
        ErrMsg := 'FAIL: HasAnyInRadius mismatch on query #' + IntToStr(I);
        Exit;
      end;

      { 4. Verify QueryRadiusWithBounds }
      CntSlots := GridEx.QueryRadiusWithBounds(CX, CY, MaxR, Filter, KMask,
        OutSlots, KINDB_UNITS, True);
      CntRef := 0;
      for J := 0 to KINDB_UNITS - 1 do
      begin
        if (Filter.TeamMask and (LongWord(1) shl UnitsEx[J].Team)) = 0 then Continue;
        if ((UnitsEx[J].Flags and Filter.RequiredFlags) <> Filter.RequiredFlags) or
           ((UnitsEx[J].Flags and Filter.ExcludedFlags) <> 0) then Continue;
        if (UnitsEx[J].KindMask and KMask) = 0 then Continue;
        if UnitsEx[J].UnitId = Filter.ExcludeUnitId then Continue;
        DX := UnitsEx[J].PosX - CXD;
        DY := UnitsEx[J].PosY - CYD;
        EffR := MaxRD + UnitsEx[J].BoundRad;
        if (DX * DX + DY * DY) <= (EffR * EffR) then
        begin
          RefUids[CntRef] := UnitsEx[J].UnitId;
          Inc(CntRef);
        end;
      end;
      if CntRef > 1 then
        SortLongIntAscending(@RefUids[0], CntRef);
      if CntSlots <> CntRef then
      begin
        ErrMsg := 'FAIL: QueryRadiusWithBounds count mismatch on query #' + IntToStr(I);
        Exit;
      end;
      for K := 0 to CntRef - 1 do
      begin
        if GridEx.GetUnitId(OutSlots[K]) <> RefUids[K] then
        begin
          ErrMsg := 'FAIL: QueryRadiusWithBounds UnitId mismatch on query #' + IntToStr(I);
          Exit;
        end;
      end;
    end;

    if GridEx.HeapReallocations <> 0 then
    begin
      ErrMsg := 'FAIL: Kindb queries triggered heap reallocations (' +
        IntToStr(GridEx.HeapReallocations) + ')';
      Exit;
    end;
  finally
    GridEx.Free;
  end;
  Result := True;
end;

function RunSpatialGridFastSelfTest(out Report: string): Boolean;
const
  TEST_UNITS = 2500;
  RADIUS_TESTS = 1000;
  NEAREST_TESTS = 1000;
  RECT_TESTS = 200;
var
  Units, RevUnits: TSpatialUnitInputArray;
  Grid, GridRev: TFastSpatialGrid;
  Sched, SchedDetA, SchedDetB: TAIBudgetScheduler;
  TestState, DetStateA, DetStateB: TTestSchedState;
  OutFast: TSpatialLongIntArray;
  OutFastRev: TSpatialLongIntArray;
  OutRef: TSpatialLongIntArray;
  Filter: TSpatialQueryFilter;
  NearestFast, NearestRev: TSpatialNearestResult;
  Bench: TSpatialBenchmarkStats;
  Rng: LongWord;
  I, J, CountFast, CountFastRev, CountRef, MaxRes: LongInt;
  CX, CY, Rad, X1, Y1, X2, Y2: Single;
  RefFound: Boolean;
  RefUid: LongInt;
  RefDistSq: Double;
  CkA, CkB, DetCkA, DetCkB: TSpatialChecksum64;
  TickStats: TAISchedulerTickStats;
  AllPlayersProgressed: Boolean;
  P: Integer;
  NL: string;
begin
  Result := False;
  Report := '';
  NL := #13#10;

  {-------------------------------------------------------------------------
    Test 1: Exact Agreement of QueryRadius (1,000 random queries vs O(N) ref)
            + Boundary/Clamped Units + Exact Distance Ties + Insertion Order
  -------------------------------------------------------------------------}
  GenerateBattlefieldUnits(Units, TEST_UNITS, 512.0, 8, LongWord($1234ABCD));

  { Inject tricky edge cases: out-of-bounds units, exact tie pairs on isolated
    teams 12/13 so random 0..7 battlefield units never shadow the tie-break test }
  Units[0].PosX := -25.0; Units[0].PosY := -12.0; Units[0].Team := 1;
  Units[1].PosX := 540.0; Units[1].PosY := 530.0; Units[1].Team := 2;
  Units[2].PosX := 200.0; Units[2].PosY := 200.0; Units[2].Team := 13; Units[2].UnitId := 500;
  Units[3].PosX := 200.0; Units[3].PosY := 200.0; Units[3].Team := 13; Units[3].UnitId := 400;
  Units[4].PosX := 210.0; Units[4].PosY := 200.0; Units[4].Team := 12; Units[4].UnitId := 300;
  Units[5].PosX := 190.0; Units[5].PosY := 200.0; Units[5].Team := 12; Units[5].UnitId := 250;
  Units[6].PosX := 200.0; Units[6].PosY := 210.0; Units[6].Team := 12; Units[6].UnitId := 275;
  Units[7].PosX := 200.0; Units[7].PosY := 190.0; Units[7].Team := 12; Units[7].UnitId := 225;

  SetLength(RevUnits, TEST_UNITS);
  for I := 0 to TEST_UNITS - 1 do
    RevUnits[I] := Units[TEST_UNITS - 1 - I];

  Grid := TFastSpatialGrid.Create(0.0, 0.0, 512.0, 512.0, 8.0, TEST_UNITS);
  GridRev := TFastSpatialGrid.Create(0.0, 0.0, 512.0, 512.0, 8.0, TEST_UNITS);
  try
    Grid.ReserveQueryScratch(TEST_UNITS);
    GridRev.ReserveQueryScratch(TEST_UNITS);
    Grid.ResetDiagnostics;
    GridRev.ResetDiagnostics;

    Grid.RebuildFromUnits(Units, TEST_UNITS);
    GridRev.RebuildFromUnits(RevUnits, TEST_UNITS);

    if (Grid.UnitCount <> TEST_UNITS) or (Grid.HeapReallocations <> 0) then
    begin
      Report := 'FAIL: Rebuild count or unexpected heap reallocation (' +
        IntToStr(Grid.HeapReallocations) + ')';
      Exit;
    end;

    SetLength(OutFast, TEST_UNITS);
    SetLength(OutFastRev, TEST_UNITS);
    HashInit(CkA);
    HashInit(CkB);
    Rng := LongWord($5A17F00D);

    for I := 0 to RADIUS_TESTS - 1 do
    begin
      CX := -10.0 + XorShiftFloat01(Rng) * 532.0;
      CY := -10.0 + XorShiftFloat01(Rng) * 532.0;
      Rad := XorShiftFloat01(Rng) * 90.0;

      if (I mod 5) = 0 then
        Filter.TeamMask := SPATIAL_TEAM_MASK_ALL
      else
        Filter.TeamMask := (XorShiftNext(Rng) and LongWord($FF)) or 1;

      if (I mod 3) = 0 then
        Filter.RequiredFlags := UNIT_FLAG_ALIVE or UNIT_FLAG_MILITARY
      else
        Filter.RequiredFlags := UNIT_FLAG_ALIVE;

      if (I mod 4) = 0 then
        Filter.ExcludedFlags := XSpatialGridFast.UNIT_FLAG_BUILDING
      else
        Filter.ExcludedFlags := XSpatialGridFast.UNIT_FLAG_NONE;

      if (I mod 2) = 0 then
        Filter.ExcludeUnitId := Units[XorShiftNext(Rng) mod LongWord(TEST_UNITS)].UnitId
      else
        Filter.ExcludeUnitId := SPATIAL_INVALID_INDEX;

      if (I mod 7) = 0 then
        MaxRes := 16
      else
        MaxRes := TEST_UNITS;

      CountFast := Grid.QueryRadius(CX, CY, Rad, Filter, OutFast, MaxRes, True);
      CountFastRev := GridRev.QueryRadius(CX, CY, Rad, Filter, OutFastRev, MaxRes, True);
      CountRef := BruteForceQueryRadius(Units, TEST_UNITS, CX, CY, Rad, Filter,
        OutRef, MaxRes);

      if (CountFast <> CountRef) or (CountFastRev <> CountRef) then
      begin
        Report := 'FAIL: QueryRadius mismatch on query #' + IntToStr(I) +
          ' (fast=' + IntToStr(CountFast) + ', rev=' + IntToStr(CountFastRev) +
          ', ref=' + IntToStr(CountRef) + ')';
        Exit;
      end;

      HashMixI32(CkA, CountFast);
      HashMixI32(CkB, CountFastRev);
      for J := 0 to CountRef - 1 do
      begin
        if (OutFast[J] <> OutRef[J]) or (OutFastRev[J] <> OutRef[J]) then
        begin
          Report := 'FAIL: QueryRadius UnitId mismatch on query #' + IntToStr(I) +
            ' idx=' + IntToStr(J) + ' (fast=' + IntToStr(OutFast[J]) +
            ', rev=' + IntToStr(OutFastRev[J]) + ', ref=' + IntToStr(OutRef[J]) + ')';
          Exit;
        end;
        HashMixI32(CkA, OutFast[J]);
        HashMixI32(CkB, OutFastRev[J]);
      end;
    end;

    if not ChecksumsEqual(CkA, CkB) then
    begin
      Report := 'FAIL: QueryRadius insertion-order checksum mismatch';
      Exit;
    end;

    {-------------------------------------------------------------------------
      Test 2: Exact Agreement of FindNearest / FindNearestEnemy (1,000 queries)
              including exact tie-breaking & out-of-bounds queries
    -------------------------------------------------------------------------}
    { Explicit tie-break test at (200, 200): Units 4..7 on Team 12 are all at exact
      distance 10.0 in four different cells, lowest UnitId is 225 }
    Filter := MakeSpatialFilter(TeamToMask(12), UNIT_FLAG_NONE, UNIT_FLAG_NONE, -1);
    Grid.FindNearest(200.0, 200.0, 50.0, Filter, NearestFast);
    GridRev.FindNearest(200.0, 200.0, 50.0, Filter, NearestRev);
    if (not NearestFast.Found) or (NearestFast.UnitId <> 225) or
       (not NearestRev.Found) or (NearestRev.UnitId <> 225) then
    begin
      Report := 'FAIL: Exact tie-breaking failed (expected UnitId 225, got ' +
        IntToStr(NearestFast.UnitId) + '/' + IntToStr(NearestRev.UnitId) + ')';
      Exit;
    end;

    { Explicit coincident-coordinate tie-break at (200, 200): UnitId 400 vs 500 }
    Filter := MakeSpatialFilter(TeamToMask(13), UNIT_FLAG_NONE, UNIT_FLAG_NONE, -1);
    Grid.FindNearest(200.0, 200.0, 5.0, Filter, NearestFast);
    GridRev.FindNearest(200.0, 200.0, 5.0, Filter, NearestRev);
    if (not NearestFast.Found) or (NearestFast.UnitId <> 400) or
       (not NearestRev.Found) or (NearestRev.UnitId <> 400) then
    begin
      Report := 'FAIL: Coincident tie-breaking failed (expected UnitId 400, got ' +
        IntToStr(NearestFast.UnitId) + '/' + IntToStr(NearestRev.UnitId) + ')';
      Exit;
    end;

    for I := 0 to NEAREST_TESTS - 1 do
    begin
      CX := -20.0 + XorShiftFloat01(Rng) * 552.0;
      CY := -20.0 + XorShiftFloat01(Rng) * 552.0;

      if (I mod 6) = 0 then
        Rad := 0.0  { Unlimited map-wide search }
      else
        Rad := 5.0 + XorShiftFloat01(Rng) * 140.0;

      Filter.TeamMask := EnemyMaskForTeam(Byte(I mod 8));
      if (I mod 4) = 0 then
        Filter.RequiredFlags := UNIT_FLAG_ALIVE or UNIT_FLAG_ARTILLERY
      else
        Filter.RequiredFlags := UNIT_FLAG_ALIVE;
      if (I mod 5) = 0 then
        Filter.ExcludedFlags := UNIT_FLAG_PEASANT
      else
        Filter.ExcludedFlags := UNIT_FLAG_NONE;
      Filter.ExcludeUnitId := Units[I mod TEST_UNITS].UnitId;

      Grid.FindNearest(CX, CY, Rad, Filter, NearestFast);
      GridRev.FindNearest(CX, CY, Rad, Filter, NearestRev);
      RefFound := BruteForceFindNearest(Units, TEST_UNITS, CX, CY, Rad, Filter,
        RefUid, RefDistSq);

      if (NearestFast.Found <> RefFound) or (NearestRev.Found <> RefFound) then
      begin
        Report := 'FAIL: FindNearest Found mismatch on query #' + IntToStr(I);
        Exit;
      end;

      if RefFound then
      begin
        if (NearestFast.UnitId <> RefUid) or (NearestRev.UnitId <> RefUid) then
        begin
          Report := 'FAIL: FindNearest UnitId mismatch on query #' + IntToStr(I) +
            ' (fast=' + IntToStr(NearestFast.UnitId) + ', rev=' +
            IntToStr(NearestRev.UnitId) + ', ref=' + IntToStr(RefUid) + ')';
          Exit;
        end;
        if Abs(NearestFast.DistSqExact - RefDistSq) > 1.0E-9 then
        begin
          Report := 'FAIL: FindNearest DistSq mismatch on query #' + IntToStr(I);
          Exit;
        end;
      end;
    end;

    {-------------------------------------------------------------------------
      Test 3: Exact Agreement of QueryRect (200 random queries vs O(N) ref)
    -------------------------------------------------------------------------}
    for I := 0 to RECT_TESTS - 1 do
    begin
      X1 := -10.0 + XorShiftFloat01(Rng) * 530.0;
      Y1 := -10.0 + XorShiftFloat01(Rng) * 530.0;
      X2 := X1 + XorShiftFloat01(Rng) * 120.0;
      Y2 := Y1 + XorShiftFloat01(Rng) * 120.0;
      Filter := MakeSpatialFilter(SPATIAL_TEAM_MASK_ALL, UNIT_FLAG_ALIVE,
        UNIT_FLAG_NONE, -1);

      CountFast := Grid.QueryRect(X1, Y1, X2, Y2, Filter, OutFast, TEST_UNITS, True);
      CountRef := BruteForceQueryRect(Units, TEST_UNITS, X1, Y1, X2, Y2, Filter,
        OutRef, TEST_UNITS);
      if CountFast <> CountRef then
      begin
        Report := 'FAIL: QueryRect count mismatch on query #' + IntToStr(I);
        Exit;
      end;
      for J := 0 to CountRef - 1 do
      begin
        if OutFast[J] <> OutRef[J] then
        begin
          Report := 'FAIL: QueryRect UnitId mismatch on query #' + IntToStr(I);
          Exit;
        end;
      end;
    end;

    if Grid.HeapReallocations <> 0 then
    begin
      Report := 'FAIL: Expected 0 heap reallocations during all spatial queries, got ' +
        IntToStr(Grid.HeapReallocations);
      Exit;
    end;
  finally
    GridRev.Free;
    Grid.Free;
  end;

  {---------------------------------------------------------------------------
    Test 4: TAIBudgetScheduler Governance, Fairness, Starvation Aging & Lockstep
  ---------------------------------------------------------------------------}
  Sched := TAIBudgetScheduler.Create(2.0, 64);
  SchedDetA := TAIBudgetScheduler.Create(2.0, 64);
  SchedDetB := TAIBudgetScheduler.Create(2.0, 64);
  try
    Sched.SetManualClockMode(True, 10000000);
    Sched.SetManualClockTick(0);
    Sched.MaxDeferTicks := 5;

    FillChar(TestState, SizeOf(TestState), 0);
    TestState.Scheduler := Sched;
    TestState.SimCostMs := 0.45; { ~4 slices fit in 2.0 ms budget -> 1.80..2.25 ms }

    { Register 8 AI players with high-priority formation tasks + 1 low-priority scan }
    for P := 0 to AI_SCHED_MAX_PLAYERS - 1 do
      Sched.RegisterTask(Byte(P), atcFormation, atpHigh, 2, 200, 50, 10,
        @TestSchedChunkedTask, PtrInt(@TestState), 0);

    { Low-priority task must not starve past MaxDeferTicks=5 }
    Sched.RegisterTask(0, atcIdleScan, atpLow, 1, 50, 50, 10,
      @TestSchedChunkedTask, PtrInt(@TestState), 0);

    for I := 0 to 29 do
    begin
      TickStats := Sched.ExecuteTick(I);
      { Each slice costs 0.45 ms; at 2.0 ms budget we stop at 5 slices = 2.25 ms max }
      if TickStats.ElapsedMs > 2.50 then
      begin
        Report := 'FAIL: TAIBudgetScheduler tick #' + IntToStr(I) +
          ' spiked to ' + FormatFixed(TickStats.ElapsedMs, 3) + ' ms (budget 2.0 ms)';
        Exit;
      end;
    end;

    AllPlayersProgressed := True;
    for P := 0 to AI_SCHED_MAX_PLAYERS - 1 do
    begin
      if TestState.ItemsProcessedByPlayer[P] <= 0 then
        AllPlayersProgressed := False;
    end;
    if not AllPlayersProgressed then
    begin
      Report := 'FAIL: TAIBudgetScheduler player fairness failed (a player received 0 work)';
      Exit;
    end;
    if TestState.LowPrioExecCount <= 0 then
    begin
      Report := 'FAIL: TAIBudgetScheduler starvation prevention failed (low-priority task starved)';
      Exit;
    end;

    { Deterministic lockstep mode check: identical work-unit traces across two runs }
    SchedDetA.BudgetMode := sbWorkUnits;
    SchedDetA.MaxWorkUnitsPerTick := 30;
    SchedDetB.BudgetMode := sbWorkUnits;
    SchedDetB.MaxWorkUnitsPerTick := 30;

    FillChar(DetStateA, SizeOf(DetStateA), 0);
    DetStateA.Scheduler := SchedDetA;
    DetStateA.SimCostMs := 0.0;
    FillChar(DetStateB, SizeOf(DetStateB), 0);
    DetStateB.Scheduler := SchedDetB;
    DetStateB.SimCostMs := 0.0;

    for P := 0 to AI_SCHED_MAX_PLAYERS - 1 do
    begin
      SchedDetA.RegisterTask(Byte(P), atcCombat, atpHigh, 3, 150, 50, 10,
        @TestSchedChunkedTask, PtrInt(@DetStateA), P mod 3);
      SchedDetB.RegisterTask(Byte(P), atcCombat, atpHigh, 3, 150, 50, 10,
        @TestSchedChunkedTask, PtrInt(@DetStateB), P mod 3);
    end;

    HashInit(DetCkA);
    HashInit(DetCkB);
    for I := 0 to 19 do
    begin
      TickStats := SchedDetA.ExecuteTick(I);
      HashMixU32(DetCkA, TickStats.TraceChecksum.Lo);
      HashMixU32(DetCkA, TickStats.TraceChecksum.Hi);
      TickStats := SchedDetB.ExecuteTick(I);
      HashMixU32(DetCkB, TickStats.TraceChecksum.Lo);
      HashMixU32(DetCkB, TickStats.TraceChecksum.Hi);
    end;

    if not ChecksumsEqual(DetCkA, DetCkB) then
    begin
      Report := 'FAIL: TAIBudgetScheduler deterministic lockstep trace mismatch';
      Exit;
    end;
  finally
    SchedDetB.Free;
    SchedDetA.Free;
    Sched.Free;
  end;

  {---------------------------------------------------------------------------
    Test 5: Live 20,000-Unit Rebuild + 5,000 Combat Query Benchmark
  ---------------------------------------------------------------------------}
  Bench := RunSpatialGridFastBenchmark(20000, 5000, 1000);
  if Bench.HeapReallocsDuringBench <> 0 then
  begin
    Report := 'FAIL: 20,000-unit benchmark triggered ' +
      IntToStr(Bench.HeapReallocsDuringBench) + ' heap reallocations';
    Exit;
  end;
  if Bench.NearestFoundCount <= 0 then
  begin
    Report := 'FAIL: 20,000-unit benchmark found 0 nearest enemies';
    Exit;
  end;

  {---------------------------------------------------------------------------
    Test 6: Reinforced kindb, Annulus, Early-Out HasAny, and Bounds Queries
  ---------------------------------------------------------------------------}
  if not VerifyKindbSpatialQueries(Report) then
    Exit;

  Result := True;
  Report :=
    'PASS: All XSpatialGridFast self-tests succeeded!' + NL +
    '  [OK] QueryRadius exact agreement : ' + IntToStr(RADIUS_TESTS) + '/' +
      IntToStr(RADIUS_TESTS) + ' random queries == O(N) brute-force (0 allocs, order-invariant ' +
      ChecksumToHex(CkA) + ')' + NL +
    '  [OK] FindNearest exact agreement : ' + IntToStr(NEAREST_TESTS) + '/' +
      IntToStr(NEAREST_TESTS) + ' random queries + tie-breaks == O(N) brute-force' + NL +
    '  [OK] QueryRect exact agreement   : ' + IntToStr(RECT_TESTS) + '/' +
      IntToStr(RECT_TESTS) + ' random queries == O(N) brute-force' + NL +
    '  [OK] Reinforced kindb/annulus    : 300/300 FindNearestKind + QueryRadiusKind + HasAny + Bounds (0 allocs)' + NL +
    '  [OK] TAIBudgetScheduler          : 8-player fairness, budget cap, starvation aging (' +
      IntToStr(TestState.LowPrioExecCount) + ' aged runs), lockstep trace ' +
      ChecksumToHex(DetCkA) + NL + NL +
    FormatSpatialBenchmarkReport(Bench);
end;

initialization

finalization
  ReleaseSharedSpatialGrid;
end.
