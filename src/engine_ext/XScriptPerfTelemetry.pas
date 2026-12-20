unit XScriptPerfTelemetry;

{===============================================================================
  Cossacks 3 Engine Extension: Deep Per-Script Telemetry & Ctrl+F11
  Performance Snapshot Profiler
  File: src/engine_ext/XScriptPerfTelemetry.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi) -> Full profiler
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)          -> Clean zero-cost stub
    - Linux builds                                        -> Clean zero-cost stub

  Design Guarantees:
    - ZERO background disk writes and ZERO disk caches.
    - Disk output (logs/oc3_perf_report.txt and logs/oc3_perf_report.json)
      occurs ONLY when a user-triggered Ctrl+F11 capture window completes.
    - ZERO overhead when idle: guarded by a single global boolean
      (gScriptPerfCaptureActive = False).
    - ZERO per-call heap allocations during active capture: flat 512-entry POD
      table + open-addressing pointer cache (4096 slots, ~5 ns lookup) +
      open-addressing name deduplication table (1024 slots).
    - Capture window: 1.5 seconds or 60 frames, whichever finishes second,
      capped at 2.5 seconds (generalized for custom durations).
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
  {$IFNDEF LINUX}
    {$DEFINE SCRIPT_PERF_WIN64}
  {$ENDIF}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  SysUtils;

const
  SCRIPT_PERF_VERSION    = '1.1.0';
  SCRIPT_PERF_MAX_STATES = 512;
  SCRIPT_PERF_TOP_COUNT  = 30;

  { Simulation sub-stage slots (zero overhead when gScriptPerfCaptureActive = False) }
  SIM_SUB_BEFORE_PROGRESS    = 0;
  SIM_SUB_SCENE_PROGRESS     = 1;
  SIM_SUB_SUBSCRIBERS_ALL    = 2;
  SIM_SUB_PROJECT_ONPROGRESS = 3;
  SIM_SUB_AFTER_PROGRESS     = 4;
  SIM_SUB_PLAYERS_TOTAL      = 5;
  SIM_SUB_PATH_FLUSH         = 6;
  SIM_SUB_GLOBAL_SM          = 7;
  SIM_SUB_GROUPS_SM          = 8;
  SIM_SUB_DELAY_EXEC         = 9;
  SIM_SUB_PHASE0_MOVEPREP    = 10;
  SIM_SUB_UNIT_STATEMACHINE  = 11;
  SIM_SUB_UNIT_MOVEMENT      = 12;
  SIM_SUB_UNIT_ANIM_BEHAV    = 13;
  SIM_SUB_PHASE2_TAIL_MT     = 14;
  SIM_SUB_PHASE3_TAIL_SER    = 15;
  { Nested in Unit.Phase1_Movement, only for prepared normal moves. }
  SIM_SUB_PREP_COORD         = 16;
  SIM_SUB_SKIP_WORLD         = 17;
  SIM_SUB_SKIP_OTHER         = 18;
  SIM_SUB_COUNT              = 19;

type
  TScriptPerfModInfo = record
    Title: AnsiString;
    DirPath: AnsiString;
    WorkshopID: Int64;
    IsWorkshop: Boolean;
    FileCount: Integer;
  end;
  TScriptPerfModInfoArray = array of TScriptPerfModInfo;

  TScriptPerfGetActiveModsProc = procedure(out Mods: TScriptPerfModInfoArray);
  TScriptPerfResetExtraProc = procedure;
  TScriptPerfGetExtraReportFn = function: AnsiString;

var
  { Hot-path capture flag: False when idle so evaluate hook is a single branch }
  gScriptPerfCaptureActive: Boolean = False;
  { Main-thread counters. Worker results may become stale before application. }
  gPerfPrepApplied, gPerfSkipReused, gPerfSkipLocal: Int64;
  gScriptPerfResetExtraProc: TScriptPerfResetExtraProc = nil;
  gScriptPerfGetExtraReportFn: TScriptPerfGetExtraReportFn = nil;

{ Fast query & status helpers }
function ScriptPerfIsCapturing: Boolean; {$IFDEF FPC}inline;{$ENDIF}
function ScriptPerfStatusText: AnsiString;
function ScriptPerfNowTicks: Int64; {$IFDEF FPC}inline;{$ENDIF}

{ One-frame main-pass skinned animation audit hooks (zero overhead when idle) }
function ScriptPerfWantsAnimAudit: Boolean; {$IFDEF FPC}inline;{$ENDIF}
procedure ScriptPerfBeginAnimAuditFrame;
procedure ScriptPerfRecordSkinnedAnimSample(
  UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
  LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow: Integer;
  PackedCol0W, PosX, PosZ: Single);
procedure ScriptPerfEndAnimAuditFrame;

{ Capture lifecycle }
procedure ScriptPerfStartCapture(DurationSec: Double = 1.5);
procedure ScriptPerfCancelCapture;

{ Hot-path recording hooks (zero heap allocations during capture) }
procedure ScriptPerfRecordState(StateObj: Pointer;
  const StateName, SourceFile: AnsiString;
  ElapsedTicks: Int64; UsedJit: Boolean);

{ Simulation sub-stage timers & tick/unit counters (guarded by gScriptPerfCaptureActive) }
procedure ScriptPerfRecordSimSub(Slot: Integer; ElapsedTicks: Int64; Calls: Int64 = 1);
procedure ScriptPerfRecordSimTick;
procedure ScriptPerfRecordSimUnitCounters(Units, PrepHit, PrepMiss, TailMt, TailSer: Integer);
procedure ScriptPerfRecordSlowJitHelper(KeyPtr: Pointer; const Name: AnsiString;
  IsExternal: Boolean; ElapsedTicks: Int64);
function ScriptPerfWantsExtSample: Boolean; {$IFDEF FPC}inline;{$ENDIF}
procedure ScriptPerfRecordMovePrepReject(Reason: Integer);

procedure ScriptPerfOnFrameEnd(FrameMs: Single;
  SkinnedMeshes: Integer = 0;
  GPUSkinnedMeshes: Integer = 0;
  MeshPoolRenders: Integer = 0;
  MatPoolRenders: Integer = 0;
  ImposterRenders: Integer = 0;
  WaterQuadsRenders: Integer = 0);

{ Optional GPU instancer per-frame hook for integration with XGPUInstancer }
procedure ScriptPerfRecordGpuInstancerFrame(
  InstancedBatches, InstancedObjects, SkinnedBatches, SkinnedUnits,
  UniquePoses, FallbackCalls: Integer);

{ Mod list callback registration (wired by XProject to XLiveModSwitcher) }
procedure ScriptPerfSetActiveModsProvider(Provider: TScriptPerfGetActiveModsProc);

{ Offline deterministic self-test (no disk writes unless OutputDir is non-empty) }
function RunScriptPerfTelemetrySelfTest: Boolean;

implementation

{$IFDEF SCRIPT_PERF_WIN64}
uses
  Windows, Classes, XPortSettings, XReplayLiveOverlay, XScriptJIT64, XGPUInstancer;

const
  cPtrHashSize    = 4096;
  cPtrHashMask    = cPtrHashSize - 1;
  cPtrHashMaxLoad = 3072;

  cNameHashSize   = 1024;
  cNameHashMask   = cNameHashSize - 1;

  cShortNameMax   = 95;
  cShortFileMax   = 159;

  cAnimAuditMaxBuckets      = 32;
  cAnimAuditMaxSamples      = 16;
  cAnimAuditMaxStandSamples = 8;
  cAnimAuditMaxMoveSamples  = 8;
  cAnimAuditMaxInspectedRow = 16;

  cSlowHelperMaxEntries = 256;
  cSlowHelperHashSize   = 512;
  cSlowHelperHashMask   = cSlowHelperHashSize - 1;

type
  TScriptShortName = string[cShortNameMax];
  TScriptShortFile = string[cShortFileMax];

  TSlowHelperEntry = record
    KeyPtr: Pointer;
    Name: TScriptShortName;
    IsExternal: Boolean;
    Calls: Int64;
    TotalTicks: Int64;
  end;

  { Pure POD entry: zero managed fields, zero heap allocations }
  TScriptPerfEntry = record
    Name: TScriptShortName;
    SourceFile: TScriptShortFile;
    KeyHash: LongWord;
    Calls: Int64;
    TotalTicks: Int64;
    MaxTicks: Int64;
    JitCalls: Int64;
    VmCalls: Int64;
  end;

  TScriptPtrBucket = record
    StateObj: Pointer;
    EntryIdx: SmallInt;
  end;

  TProcessMemoryCountersEx = record
    cb: DWORD;
    PageFaultCount: DWORD;
    PeakWorkingSetSize: PtrUInt;
    WorkingSetSize: PtrUInt;
    QuotaPeakPagedPoolUsage: PtrUInt;
    QuotaPagedPoolUsage: PtrUInt;
    QuotaPeakNonPagedPoolUsage: PtrUInt;
    QuotaNonPagedPoolUsage: PtrUInt;
    PagefileUsage: PtrUInt;
    PeakPagefileUsage: PtrUInt;
  end;
  PProcessMemoryCountersEx = ^TProcessMemoryCountersEx;

  TGetProcessMemoryInfoFn = function(Process: THandle;
    ppsmemCounters: PProcessMemoryCountersEx; cb: DWORD): BOOL; stdcall;

  TAnimAuditBucket = record
    AnimStart: Integer;
    AnimEnd: Integer;
    AnimMode: Integer;
    UnitCount: Integer;
    StandCount: Integer;
    MoveCount: Integer;
    MinCurFrame: Integer;
    MaxCurFrame: Integer;
    MinPoseRow: Integer;
    MaxPoseRow: Integer;
    DistinctPoseRows: Integer;
    FirstPoseRows: array[0..3] of Integer;
    PoseRows: array[0..(GPU_BONE_ATLAS_MAX_ROWS - 1) div 64] of UInt64;
    HasSampledStand: Boolean;
    HasSampledMove: Boolean;
  end;

  TAnimAuditUnitSample = record
    UniqueID: Integer;
    AnimStart: Integer;
    AnimEnd: Integer;
    CurrentFrame: Integer;
    AnimMode: Integer;
    StatesTag: Integer;
    MoveMode: Integer;
    LodLevel: Integer;
    KeyFrame: Integer;
    KeyFollowing: Integer;
    KeyQuantStep: Integer;
    PoseRow: Integer;
    PackedCol0W: Single;
    PosX: Single;
    PosZ: Single;
  end;

  TAnimAuditPoseRowInfo = record
    PoseRow: Integer;
    Valid: Boolean;
    AtlasFrame: Integer;
    AtlasFollowing: Integer;
    AtlasQuant: Integer;
    BoneCount: Integer;
    Bone0Hash: Cardinal;
    Bone0Tx: Single;
    Bone0Ty: Single;
    Bone0Tz: Single;
  end;

var
  { Flat static tables (zero heap allocations on hot path) }
  gEntries: array[0..SCRIPT_PERF_MAX_STATES - 1] of TScriptPerfEntry;
  gEntryCount: Integer = 0;

  gPtrHash: array[0..cPtrHashSize - 1] of TScriptPtrBucket;
  gPtrHashUsed: Integer = 0;

  gNameHash: array[0..cNameHashSize - 1] of SmallInt;

  { Script totals & overflow }
  gTotalScriptCalls: Int64 = 0;
  gTotalScriptTicks: Int64 = 0;
  gTotalJitCalls: Int64 = 0;
  gTotalVmCalls: Int64 = 0;
  gOverflowCalls: Int64 = 0;
  gOverflowTicks: Int64 = 0;

  { Timing & capture window parameters }
  gQpcFreq: Int64 = 0;
  gStartQpc: Int64 = 0;
  gMinDurationSec: Double = 1.5;
  gMaxDurationSec: Double = 2.5;
  gMinFrames: Integer = 60;

  { Frame accumulators }
  gFrameCount: Integer = 0;
  gSumFrameMs: Double = 0.0;
  gMinFrameMs: Double = 0.0;
  gMaxFrameMs: Double = 0.0;
  gMinFps: Double = 0.0;
  gMaxFps: Double = 0.0;

  { Stage timing accumulators (ms) }
  gSumCullMs: Double = 0.0;
  gSumShadowMs: Double = 0.0;
  gSumMainMs: Double = 0.0;
  gSumTerrainMs: Double = 0.0;
  gSumPostMs: Double = 0.0;
  gSumFowMs: Double = 0.0;
  gSumUiMs: Double = 0.0;
  gSumHudMs: Double = 0.0;
  gSumGuiMs: Double = 0.0;
  gSumSimMs: Double = 0.0;
  gSumPresMs: Double = 0.0;
  gSumRenderTotalMs: Double = 0.0;

  { Render counter accumulators }
  gSumDrawCalls: Int64 = 0;
  gMaxDrawCalls: Integer = 0;
  gSumTriangles: Int64 = 0;
  gMaxTriangles: Integer = 0;
  gSumTexBinds: Int64 = 0;
  gSumSkinnedMeshes: Int64 = 0;
  gSumGPUSkinnedMeshes: Int64 = 0;
  gSumMeshPoolRenders: Int64 = 0;
  gSumMatPoolRenders: Int64 = 0;
  gSumImposterRenders: Int64 = 0;
  gSumWaterQuadsRenders: Int64 = 0;

  { Optional GPU instancer frame accumulators }
  gGpuInstFrames: Integer = 0;
  gSumGpuInstBatches: Int64 = 0;
  gSumGpuInstObjects: Int64 = 0;
  gSumGpuSkinnedBatches: Int64 = 0;
  gSumGpuSkinnedUnits: Int64 = 0;
  gSumGpuUniquePoses: Int64 = 0;
  gSumGpuFallbackCalls: Int64 = 0;

  { Working set RAM samples (MB) }
  gSumWorkingSetMB: Int64 = 0;
  gWorkingSetSamples: Integer = 0;
  gPeakWorkingSetMB: Integer = 0;
  gLastWorkingSetMB: Integer = 0;

  { Dynamic psapi/kernel32 loader }
  gMemApiChecked: Boolean = False;
  gGetProcessMemoryInfo: TGetProcessMemoryInfoFn = nil;

  { Active mods provider registered by XProject }
  gActiveModsProvider: TScriptPerfGetActiveModsProc = nil;

  { Reentrancy guard for report flush }
  gFinalizing: Boolean = False;

  { One-frame main-pass animation audit state (zero heap allocations) }
  gAnimAuditCaptured: Boolean = False;
  gAnimAuditFrameIdx: Integer = -1;
  gAnimAuditPoolCount: Integer = 0;
  gAnimAuditTotalUnits: Integer = 0;
  gAnimAuditStandUnits: Integer = 0;
  gAnimAuditMoveUnits: Integer = 0;
  gAnimAuditLodCounts: array[0..GPU_SKINNED_LOD_COUNT - 1] of Integer;
  gAnimAuditBuckets: array[0..cAnimAuditMaxBuckets - 1] of TAnimAuditBucket;
  gAnimAuditBucketCount: Integer = 0;

  { Simulation sub-stage accumulators (POD, zero heap allocations) }
  gSimSubTicks: array[0..SIM_SUB_COUNT - 1] of Int64;
  gSimSubCalls: array[0..SIM_SUB_COUNT - 1] of Int64;
  gSimSubMaxTicks: array[0..SIM_SUB_COUNT - 1] of Int64;
  gSimSubTickCount: Int64 = 0;
  gSimSubUnitsStepped: Int64 = 0;
  gSimSubMovePrepHit: Int64 = 0;
  gSimSubMovePrepMiss: Int64 = 0;
  gSimSubTailMtCount: Int64 = 0;
  gSimSubTailSerCount: Int64 = 0;

const
  cSimSubNames: array[0..SIM_SUB_COUNT - 1] of AnsiString = (
    'Cadencer.BeforeProgress',
    'Cadencer.SceneProgress',
    'Cadencer.SubscribersAll',
    'Cadencer.ProjectOnProgress',
    'Cadencer.AfterProgress',
    'Players.DoProgressTotal',
    'Players.PathFlush',
    'Player.GlobalStateMachine',
    'Player.GroupsFormations',
    'Player.DelayExecutes',
    'Section.Phase0_MovePrepMT',
    'Unit.Phase1_StateMachine',
    'Unit.Phase1_Movement',
    'Unit.Phase1_AnimBehav',
    'Section.Phase2_TailMT',
    'Section.Phase3_TailSerial',
    'Move.CoordinateChanged',
    'Move.SkipRecalcWorld',
    'Move.SkipRecalcOther'
  );
  cSimSubKeys: array[0..SIM_SUB_COUNT - 1] of AnsiString = (
    'cadencer_before_progress',
    'cadencer_scene_progress',
    'cadencer_subscribers_all',
    'cadencer_project_on_progress',
    'cadencer_after_progress',
    'players_total',
    'players_path_flush',
    'player_global_sm',
    'player_groups_sm',
    'player_delay_exec',
    'section_phase0_moveprep_mt',
    'unit_phase1_statemachine',
    'unit_phase1_movement',
    'unit_phase1_anim_behav',
    'section_phase2_tail_mt',
    'section_phase3_tail_serial',
    'move_coordinate_changed',
    'move_skip_recalc_world',
    'move_skip_recalc_other'
  );

var
  gAnimAuditBucketOverflow: Integer = 0;
  gAnimAuditSamples: array[0..cAnimAuditMaxSamples - 1] of TAnimAuditUnitSample;
  gAnimAuditSampleCount: Integer = 0;
  gAnimAuditStandSamples: Integer = 0;
  gAnimAuditMoveSamples: Integer = 0;
  gAnimAuditPoseRows: array[0..cAnimAuditMaxInspectedRow - 1] of TAnimAuditPoseRowInfo;
  gAnimAuditPoseRowCount: Integer = 0;

  gSlowHelpers: array[0..cSlowHelperMaxEntries - 1] of TSlowHelperEntry;
  gSlowHelperHash: array[0..cSlowHelperHashSize - 1] of SmallInt;
  gSlowHelperCount: Integer = 0;
  gSlowHelperOverflow: Int64 = 0;
  gMovePrepRejects: array[0..11] of LongInt;

{------------------------------------------------------------------------------
  Low-Level Helpers (Zero-Allocation Hot Path)
------------------------------------------------------------------------------}

procedure EnsureQpcFreq; inline;
begin
  if gQpcFreq <= 0 then
  begin
    if (not Windows.QueryPerformanceFrequency(gQpcFreq)) or (gQpcFreq <= 0) then
      gQpcFreq := 10000000;
  end;
end;

function ScriptPerfNowTicks: Int64; inline;
begin
  Result := 0;
  Windows.QueryPerformanceCounter(Result);
end;

function ScriptPerfIsCapturing: Boolean; inline;
begin
  Result := gScriptPerfCaptureActive;
end;

function ScriptPerfWantsAnimAudit: Boolean; inline;
begin
  Result := gScriptPerfCaptureActive and (not gAnimAuditCaptured) and
    ((gAnimAuditFrameIdx = gFrameCount) or
     ((gAnimAuditFrameIdx < 0) and (gFrameCount >= 10)));
end;

procedure ResetAnimAuditTables;
begin
  gAnimAuditPoolCount := 0;
  gAnimAuditTotalUnits := 0;
  gAnimAuditStandUnits := 0;
  gAnimAuditMoveUnits := 0;
  gAnimAuditBucketCount := 0;
  gAnimAuditBucketOverflow := 0;
  gAnimAuditSampleCount := 0;
  gAnimAuditStandSamples := 0;
  gAnimAuditMoveSamples := 0;
  gAnimAuditPoseRowCount := 0;
  FillChar(gAnimAuditLodCounts, SizeOf(gAnimAuditLodCounts), 0);
  FillChar(gAnimAuditBuckets, SizeOf(gAnimAuditBuckets), 0);
  FillChar(gAnimAuditSamples, SizeOf(gAnimAuditSamples), 0);
  FillChar(gAnimAuditPoseRows, SizeOf(gAnimAuditPoseRows), 0);
end;

procedure ScriptPerfBeginAnimAuditFrame;
begin
  if not gScriptPerfCaptureActive then
    Exit;
  if gAnimAuditFrameIdx <> gFrameCount then
  begin
    gAnimAuditFrameIdx := gFrameCount;
    ResetAnimAuditTables;
  end;
  Inc(gAnimAuditPoolCount);
end;

procedure StoreAnimAuditSampleAt(SlotIdx: Integer;
  UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
  LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow: Integer;
  PackedCol0W, PosX, PosZ: Single); inline;
begin
  gAnimAuditSamples[SlotIdx].UniqueID := UniqueID;
  gAnimAuditSamples[SlotIdx].AnimStart := AnimStart;
  gAnimAuditSamples[SlotIdx].AnimEnd := AnimEnd;
  gAnimAuditSamples[SlotIdx].CurrentFrame := CurrentFrame;
  gAnimAuditSamples[SlotIdx].AnimMode := AnimMode;
  gAnimAuditSamples[SlotIdx].StatesTag := StatesTag;
  gAnimAuditSamples[SlotIdx].MoveMode := MoveMode;
  gAnimAuditSamples[SlotIdx].LodLevel := LodLevel;
  gAnimAuditSamples[SlotIdx].KeyFrame := KeyFrame;
  gAnimAuditSamples[SlotIdx].KeyFollowing := KeyFollowing;
  gAnimAuditSamples[SlotIdx].KeyQuantStep := KeyQuantStep;
  gAnimAuditSamples[SlotIdx].PoseRow := PoseRow;
  gAnimAuditSamples[SlotIdx].PackedCol0W := PackedCol0W;
  gAnimAuditSamples[SlotIdx].PosX := PosX;
  gAnimAuditSamples[SlotIdx].PosZ := PosZ;
end;

function FindDuplicateBucketSampleSlot(WantMoving: Boolean): Integer;
var
  I, J, SameCount: Integer;
  IsMovI, IsMovJ: Boolean;
begin
  Result := -1;
  for I := gAnimAuditSampleCount - 1 downto 0 do
  begin
    IsMovI := gAnimAuditSamples[I].MoveMode <> 0;
    if IsMovI <> WantMoving then
      Continue;
    SameCount := 0;
    for J := 0 to gAnimAuditSampleCount - 1 do
    begin
      IsMovJ := gAnimAuditSamples[J].MoveMode <> 0;
      if (IsMovJ = WantMoving) and
         (gAnimAuditSamples[J].AnimStart = gAnimAuditSamples[I].AnimStart) and
         (gAnimAuditSamples[J].AnimEnd = gAnimAuditSamples[I].AnimEnd) and
         (gAnimAuditSamples[J].AnimMode = gAnimAuditSamples[I].AnimMode) then
        Inc(SameCount);
    end;
    if SameCount >= 2 then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

procedure ScriptPerfRecordSkinnedAnimSample(
  UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
  LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow: Integer;
  PackedCol0W, PosX, PosZ: Single);
var
  I, BIdx, WordIdx, ReplaceSlot: Integer;
  BitMask: UInt64;
  IsMoving, WantSample: Boolean;
begin
  if not gScriptPerfCaptureActive then
    Exit;

  Inc(gAnimAuditTotalUnits);
  IsMoving := MoveMode <> 0;
  if IsMoving then
    Inc(gAnimAuditMoveUnits)
  else
    Inc(gAnimAuditStandUnits);

  if (LodLevel >= 0) and (LodLevel <= High(gAnimAuditLodCounts)) then
    Inc(gAnimAuditLodCounts[LodLevel]);

  { Locate or insert histogram bucket grouped by (AnimStart, AnimEnd, AnimMode) }
  BIdx := -1;
  for I := 0 to gAnimAuditBucketCount - 1 do
  begin
    if (gAnimAuditBuckets[I].AnimStart = AnimStart) and
       (gAnimAuditBuckets[I].AnimEnd = AnimEnd) and
       (gAnimAuditBuckets[I].AnimMode = AnimMode) then
    begin
      BIdx := I;
      Break;
    end;
  end;

  if BIdx < 0 then
  begin
    if gAnimAuditBucketCount < cAnimAuditMaxBuckets then
    begin
      BIdx := gAnimAuditBucketCount;
      Inc(gAnimAuditBucketCount);
      gAnimAuditBuckets[BIdx].AnimStart := AnimStart;
      gAnimAuditBuckets[BIdx].AnimEnd := AnimEnd;
      gAnimAuditBuckets[BIdx].AnimMode := AnimMode;
      gAnimAuditBuckets[BIdx].UnitCount := 0;
      gAnimAuditBuckets[BIdx].StandCount := 0;
      gAnimAuditBuckets[BIdx].MoveCount := 0;
      gAnimAuditBuckets[BIdx].MinCurFrame := CurrentFrame;
      gAnimAuditBuckets[BIdx].MaxCurFrame := CurrentFrame;
      gAnimAuditBuckets[BIdx].MinPoseRow := PoseRow;
      gAnimAuditBuckets[BIdx].MaxPoseRow := PoseRow;
      gAnimAuditBuckets[BIdx].DistinctPoseRows := 0;
      gAnimAuditBuckets[BIdx].HasSampledStand := False;
      gAnimAuditBuckets[BIdx].HasSampledMove := False;
    end
    else
      Inc(gAnimAuditBucketOverflow);
  end;

  if BIdx >= 0 then
  begin
    Inc(gAnimAuditBuckets[BIdx].UnitCount);
    if IsMoving then
      Inc(gAnimAuditBuckets[BIdx].MoveCount)
    else
      Inc(gAnimAuditBuckets[BIdx].StandCount);
    if CurrentFrame < gAnimAuditBuckets[BIdx].MinCurFrame then
      gAnimAuditBuckets[BIdx].MinCurFrame := CurrentFrame;
    if CurrentFrame > gAnimAuditBuckets[BIdx].MaxCurFrame then
      gAnimAuditBuckets[BIdx].MaxCurFrame := CurrentFrame;
    if PoseRow < gAnimAuditBuckets[BIdx].MinPoseRow then
      gAnimAuditBuckets[BIdx].MinPoseRow := PoseRow;
    if PoseRow > gAnimAuditBuckets[BIdx].MaxPoseRow then
      gAnimAuditBuckets[BIdx].MaxPoseRow := PoseRow;

    if (PoseRow >= 0) and (PoseRow < GPU_BONE_ATLAS_MAX_ROWS) then
    begin
      WordIdx := PoseRow shr 6;
      BitMask := UInt64(1) shl (PoseRow and 63);
      if (gAnimAuditBuckets[BIdx].PoseRows[WordIdx] and BitMask) = 0 then
      begin
        gAnimAuditBuckets[BIdx].PoseRows[WordIdx] :=
          gAnimAuditBuckets[BIdx].PoseRows[WordIdx] or BitMask;
        if gAnimAuditBuckets[BIdx].DistinctPoseRows < 4 then
          gAnimAuditBuckets[BIdx].FirstPoseRows[gAnimAuditBuckets[BIdx].DistinctPoseRows] := PoseRow;
        Inc(gAnimAuditBuckets[BIdx].DistinctPoseRows);
      end;
    end;
  end;

  { Capture up to 8 standing + 8 moving concrete unit samples, guaranteeing
    representation of minority (AnimStart, AnimEnd, AnimMode) buckets. }
  if not IsMoving then
  begin
    if (BIdx >= 0) and (not gAnimAuditBuckets[BIdx].HasSampledStand) then
    begin
      if (gAnimAuditStandSamples < cAnimAuditMaxStandSamples) and
         (gAnimAuditSampleCount < cAnimAuditMaxSamples) then
      begin
        StoreAnimAuditSampleAt(gAnimAuditSampleCount,
          UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
          LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
        Inc(gAnimAuditSampleCount);
        Inc(gAnimAuditStandSamples);
        gAnimAuditBuckets[BIdx].HasSampledStand := True;
      end
      else
      begin
        ReplaceSlot := FindDuplicateBucketSampleSlot(False);
        if ReplaceSlot >= 0 then
        begin
          StoreAnimAuditSampleAt(ReplaceSlot,
            UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
            LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
          gAnimAuditBuckets[BIdx].HasSampledStand := True;
        end;
      end;
    end
    else if (gAnimAuditStandSamples < cAnimAuditMaxStandSamples) and
            (gAnimAuditSampleCount < cAnimAuditMaxSamples) then
    begin
      WantSample := (gAnimAuditStandSamples < 4) or
        ((gAnimAuditStandUnits and 127) = 0);
      if WantSample then
      begin
        StoreAnimAuditSampleAt(gAnimAuditSampleCount,
          UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
          LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
        Inc(gAnimAuditSampleCount);
        Inc(gAnimAuditStandSamples);
      end;
    end;
  end
  else
  begin
    if (BIdx >= 0) and (not gAnimAuditBuckets[BIdx].HasSampledMove) then
    begin
      if (gAnimAuditMoveSamples < cAnimAuditMaxMoveSamples) and
         (gAnimAuditSampleCount < cAnimAuditMaxSamples) then
      begin
        StoreAnimAuditSampleAt(gAnimAuditSampleCount,
          UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
          LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
        Inc(gAnimAuditSampleCount);
        Inc(gAnimAuditMoveSamples);
        gAnimAuditBuckets[BIdx].HasSampledMove := True;
      end
      else
      begin
        ReplaceSlot := FindDuplicateBucketSampleSlot(True);
        if ReplaceSlot >= 0 then
        begin
          StoreAnimAuditSampleAt(ReplaceSlot,
            UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
            LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
          gAnimAuditBuckets[BIdx].HasSampledMove := True;
        end;
      end;
    end
    else if (gAnimAuditMoveSamples < cAnimAuditMaxMoveSamples) and
            (gAnimAuditSampleCount < cAnimAuditMaxSamples) then
    begin
      WantSample := (gAnimAuditMoveSamples < 4) or
        ((gAnimAuditMoveUnits and 127) = 0);
      if WantSample then
      begin
        StoreAnimAuditSampleAt(gAnimAuditSampleCount,
          UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
          LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow, PackedCol0W, PosX, PosZ);
        Inc(gAnimAuditSampleCount);
        Inc(gAnimAuditMoveSamples);
      end;
    end;
  end;
end;

procedure TryInspectAnimAuditPoseRow(PoseRow: Integer);
var
  I, Idx: Integer;
  F, Fol, Q, BC: Integer;
  H: Cardinal;
  Tx, Ty, Tz: Single;
  Ok: Boolean;
begin
  if (PoseRow < 0) or (gAnimAuditPoseRowCount >= cAnimAuditMaxInspectedRow) then
    Exit;
  for I := 0 to gAnimAuditPoseRowCount - 1 do
    if gAnimAuditPoseRows[I].PoseRow = PoseRow then
      Exit;

  Ok := GpuInstancerInspectBonePoseRow(PoseRow, F, Fol, Q, BC, H, Tx, Ty, Tz);
  Idx := gAnimAuditPoseRowCount;
  Inc(gAnimAuditPoseRowCount);
  gAnimAuditPoseRows[Idx].PoseRow := PoseRow;
  gAnimAuditPoseRows[Idx].Valid := Ok;
  gAnimAuditPoseRows[Idx].AtlasFrame := F;
  gAnimAuditPoseRows[Idx].AtlasFollowing := Fol;
  gAnimAuditPoseRows[Idx].AtlasQuant := Q;
  gAnimAuditPoseRows[Idx].BoneCount := BC;
  gAnimAuditPoseRows[Idx].Bone0Hash := H;
  gAnimAuditPoseRows[Idx].Bone0Tx := Tx;
  gAnimAuditPoseRows[Idx].Bone0Ty := Ty;
  gAnimAuditPoseRows[Idx].Bone0Tz := Tz;
end;

procedure ScriptPerfEndAnimAuditFrame;
var
  I, K, FirstCnt: Integer;
begin
  if not gScriptPerfCaptureActive then
    Exit;
  for I := 0 to gAnimAuditSampleCount - 1 do
    TryInspectAnimAuditPoseRow(gAnimAuditSamples[I].PoseRow);
  for I := 0 to gAnimAuditBucketCount - 1 do
  begin
    FirstCnt := gAnimAuditBuckets[I].DistinctPoseRows;
    if FirstCnt > 4 then FirstCnt := 4;
    for K := 0 to FirstCnt - 1 do
      TryInspectAnimAuditPoseRow(gAnimAuditBuckets[I].FirstPoseRows[K]);
  end;
end;

function QueryWorkingSetMB: Integer;
var
  HMod: HMODULE;
  PMC: TProcessMemoryCountersEx;
begin
  Result := 0;
  if not gMemApiChecked then
  begin
    gMemApiChecked := True;
    HMod := Windows.GetModuleHandleA('kernel32.dll');
    if HMod <> 0 then
      @gGetProcessMemoryInfo := Windows.GetProcAddress(HMod, 'K32GetProcessMemoryInfo');
    if not Assigned(gGetProcessMemoryInfo) then
    begin
      HMod := Windows.LoadLibraryA('psapi.dll');
      if HMod <> 0 then
        @gGetProcessMemoryInfo := Windows.GetProcAddress(HMod, 'GetProcessMemoryInfo');
    end;
  end;

  if Assigned(gGetProcessMemoryInfo) then
  begin
    FillChar(PMC, SizeOf(PMC), 0);
    PMC.cb := SizeOf(PMC);
    if gGetProcessMemoryInfo(Windows.GetCurrentProcess(), @PMC, SizeOf(PMC)) then
      Result := Integer(PMC.WorkingSetSize div (1024 * 1024));
  end;
end;

procedure CopyToShortName(const Src: AnsiString; var Dst: TScriptShortName); inline;
var
  L: Integer;
begin
  L := Length(Src);
  if L > cShortNameMax then
    L := cShortNameMax;
  Dst[0] := AnsiChar(L);
  if L > 0 then
    Move(Src[1], Dst[1], L);
end;

procedure CopyToShortFile(const Src: AnsiString; var Dst: TScriptShortFile); inline;
var
  L, StartIdx: Integer;
begin
  L := Length(Src);
  if L <= cShortFileMax then
  begin
    Dst[0] := AnsiChar(L);
    if L > 0 then
      Move(Src[1], Dst[1], L);
  end
  else
  begin
    { Keep the trailing path characters since filenames are at the end }
    StartIdx := L - cShortFileMax + 1;
    Dst[0] := AnsiChar(cShortFileMax);
    Move(Src[StartIdx], Dst[1], cShortFileMax);
  end;
end;

function ComputeKeyHash(const AName: TScriptShortName;
  const AFile: TScriptShortFile): LongWord; inline;
var
  I: Integer;
  H: LongWord;
begin
  H := 2166136261;
  for I := 1 to Length(AName) do
    H := (H xor Ord(AName[I])) * 16777619;
  H := (H xor $FF) * 16777619;
  for I := 1 to Length(AFile) do
    H := (H xor Ord(AFile[I])) * 16777619;
  Result := H;
end;

function FindOrInsertByName(const StateName, SourceFile: AnsiString): Integer;
var
  SName: TScriptShortName;
  SFile: TScriptShortFile;
  H: LongWord;
  Slot, Probe: Integer;
  Idx: SmallInt;
begin
  if StateName <> '' then
    CopyToShortName(StateName, SName)
  else
    SName := '<unnamed>';
  CopyToShortFile(SourceFile, SFile);
  H := ComputeKeyHash(SName, SFile);

  Slot := Integer(H and cNameHashMask);
  for Probe := 0 to cNameHashSize - 1 do
  begin
    Idx := gNameHash[Slot];
    if Idx < 0 then
    begin
      if gEntryCount >= SCRIPT_PERF_MAX_STATES then
      begin
        Result := -1;
        Exit;
      end;
      Result := gEntryCount;
      Inc(gEntryCount);
      gEntries[Result].Name := SName;
      gEntries[Result].SourceFile := SFile;
      gEntries[Result].KeyHash := H;
      gEntries[Result].Calls := 0;
      gEntries[Result].TotalTicks := 0;
      gEntries[Result].MaxTicks := 0;
      gEntries[Result].JitCalls := 0;
      gEntries[Result].VmCalls := 0;
      gNameHash[Slot] := SmallInt(Result);
      Exit;
    end;
    if (gEntries[Idx].KeyHash = H) and
       (gEntries[Idx].Name = SName) and
       (gEntries[Idx].SourceFile = SFile) then
    begin
      Result := Idx;
      Exit;
    end;
    Slot := (Slot + 1) and cNameHashMask;
  end;
  Result := -1;
end;

{------------------------------------------------------------------------------
  Locale-Invariant Formatting & JSON Escaping Helpers (Used Only on Flush)
------------------------------------------------------------------------------}

function FmtFixed(Value: Double; Decimals: Integer): AnsiString;
var
  Neg: Boolean;
  Scale, Rounded, Whole, Frac: Int64;
  I: Integer;
  FracStr: AnsiString;
begin
  if (Value <> Value) or (Value > 1e15) or (Value < -1e15) then
    Value := 0.0;
  Neg := Value < 0.0;
  if Neg then
    Value := -Value;
  if Decimals <= 0 then
  begin
    Whole := Trunc(Value + 0.5);
    if Neg and (Whole > 0) then
      Result := '-' + AnsiString(IntToStr(Whole))
    else
      Result := AnsiString(IntToStr(Whole));
    Exit;
  end;
  if Decimals > 6 then
    Decimals := 6;
  Scale := 1;
  for I := 1 to Decimals do
    Scale := Scale * 10;
  Rounded := Trunc(Value * Scale + 0.5);
  Whole := Rounded div Scale;
  Frac := Rounded mod Scale;
  FracStr := AnsiString(IntToStr(Frac));
  while Length(FracStr) < Decimals do
    FracStr := '0' + FracStr;
  if Neg and (Rounded > 0) then
    Result := '-' + AnsiString(IntToStr(Whole)) + '.' + FracStr
  else
    Result := AnsiString(IntToStr(Whole)) + '.' + FracStr;
end;

function PadRight(const S: AnsiString; Width: Integer): AnsiString;
var
  Len: Integer;
begin
  Len := Length(S);
  if Len >= Width then
    Result := Copy(S, 1, Width)
  else
    Result := S + StringOfChar(' ', Width - Len);
end;

function PadLeft(const S: AnsiString; Width: Integer): AnsiString;
var
  Len: Integer;
begin
  Len := Length(S);
  if Len >= Width then
    Result := S
  else
    Result := StringOfChar(' ', Width - Len) + S;
end;

function JsonEscape(const S: AnsiString): AnsiString;
var
  I, L: Integer;
  Ch: AnsiChar;
  B: Byte;
const
  cHex: array[0..15] of AnsiChar = '0123456789abcdef';
begin
  Result := '';
  L := Length(S);
  for I := 1 to L do
  begin
    Ch := S[I];
    case Ch of
      '"':  Result := Result + '\"';
      '\':  Result := Result + '\\';
      #8:   Result := Result + '\b';
      #9:   Result := Result + '\t';
      #10:  Result := Result + '\n';
      #12:  Result := Result + '\f';
      #13:  Result := Result + '\r';
    else
      B := Ord(Ch);
      if B < 32 then
        Result := Result + '\u00' + cHex[(B shr 4) and $F] + cHex[B and $F]
      else
        Result := Result + Ch;
    end;
  end;
end;

function FmtHex32(Value: Cardinal): AnsiString;
const
  cHex: array[0..15] of AnsiChar = '0123456789ABCDEF';
var
  I: Integer;
begin
  SetLength(Result, 10);
  Result[1] := '0';
  Result[2] := 'x';
  for I := 0 to 7 do
    Result[3 + I] := cHex[(Value shr ((7 - I) * 4)) and $F];
end;

function ResolveLogsDir: AnsiString;
var
  BaseDir: AnsiString;
begin
  BaseDir := AnsiString(ExtractFilePath(ParamStr(0)));
  if BaseDir <> '' then
    Result := BaseDir + 'logs'
  else
    Result := 'logs';
end;

procedure WriteTextFileAtomic(const FilePath, Content: AnsiString);
var
  FS: TFileStream;
begin
  FS := TFileStream.Create(string(FilePath), fmCreate);
  try
    if Length(Content) > 0 then
      FS.WriteBuffer(Content[1], Length(Content));
  finally
    FS.Free;
  end;
end;

{------------------------------------------------------------------------------
  Report Generation & Bottleneck Analysis (Called ONLY When Capture Finishes)
------------------------------------------------------------------------------}

procedure IdentifyPrimaryBottleneck(
  AvgFrameMs, AvgCullMs, AvgShadowMs, AvgMainMs, AvgTerrainMs, AvgPostMs,
  AvgFowMs, AvgUiMs, AvgHudMs, AvgSimMs, AvgPresMs, AvgScriptMs: Double;
  AvgDrawCalls: Double;
  const TopScriptName: AnsiString; TopScriptAvgFrameMs: Double;
  out PrimaryLabel, DominantStage: AnsiString;
  out DominantMs, DominantPct: Double;
  out SummaryNote: AnsiString);
var
  AvgUiTotalMs: Double;
  PS: PPortSettings;
  VSyncActive, CapActive: Boolean;
begin
  AvgUiTotalMs := AvgUiMs + AvgHudMs;

  DominantStage := 'Present';
  DominantMs := AvgPresMs;

  if AvgMainMs > DominantMs then
  begin
    DominantStage := 'Main';
    DominantMs := AvgMainMs;
  end;
  if AvgSimMs > DominantMs then
  begin
    DominantStage := 'Sim';
    DominantMs := AvgSimMs;
  end;
  if AvgTerrainMs > DominantMs then
  begin
    DominantStage := 'Terrain';
    DominantMs := AvgTerrainMs;
  end;
  if AvgShadowMs > DominantMs then
  begin
    DominantStage := 'Shadow';
    DominantMs := AvgShadowMs;
  end;
  if AvgCullMs > DominantMs then
  begin
    DominantStage := 'Cull';
    DominantMs := AvgCullMs;
  end;
  if AvgPostMs > DominantMs then
  begin
    DominantStage := 'Post';
    DominantMs := AvgPostMs;
  end;
  if AvgFowMs > DominantMs then
  begin
    DominantStage := 'FOW';
    DominantMs := AvgFowMs;
  end;
  if AvgUiTotalMs > DominantMs then
  begin
    DominantStage := 'UI+HUD';
    DominantMs := AvgUiTotalMs;
  end;

  if AvgFrameMs > 0.001 then
    DominantPct := (DominantMs * 100.0) / AvgFrameMs
  else
    DominantPct := 0.0;
  if DominantPct > 100.0 then
    DominantPct := 100.0;

  PS := GetPortSettings;
  VSyncActive := (PS <> nil) and (PS^.VSyncMode <> cVSyncOff);
  CapActive := (PS <> nil) and (PS^.FpsLimit > 0);

  if DominantStage = 'Present' then
  begin
    PrimaryLabel := 'GPU/Present-bound';
    if VSyncActive or CapActive then
      SummaryNote := 'SwapBuffers/wait dominates (' + FmtFixed(DominantMs, 2) +
        ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame); VSync or FPS cap is active.'
    else
      SummaryNote := 'GPU/SwapBuffers synchronization dominates (' + FmtFixed(DominantMs, 2) +
        ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else if DominantStage = 'Main' then
  begin
    PrimaryLabel := 'Main Render / Draw-Call-bound';
    SummaryNote := 'Main scene pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame, avg ' +
      FmtFixed(AvgDrawCalls, 0) + ' draw calls/frame).';
  end
  else if DominantStage = 'Sim' then
  begin
    if (AvgSimMs > 0.01) and (AvgScriptMs >= AvgSimMs * 0.45) then
    begin
      PrimaryLabel := 'CPU Script-bound (DWS)';
      SummaryNote := 'Simulation takes ' + FmtFixed(AvgSimMs, 2) +
        ' ms/frame (' + FmtFixed(DominantPct, 1) + '% of frame). DWS inclusive time is ' +
        FmtFixed(AvgScriptMs, 2) + ' ms/frame';
      if TopScriptName <> '' then
        SummaryNote := SummaryNote + '; hottest script: ' + TopScriptName +
          ' (' + FmtFixed(TopScriptAvgFrameMs, 2) + ' ms/frame).';
    end
    else
    begin
      PrimaryLabel := 'CPU Script/Sim-bound';
      SummaryNote := 'Simulation/DoProgress dominates (' + FmtFixed(DominantMs, 2) +
        ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame; DWS scripts = ' +
        FmtFixed(AvgScriptMs, 2) + ' ms/frame).';
    end;
  end
  else if DominantStage = 'Terrain' then
  begin
    PrimaryLabel := 'Terrain-bound';
    SummaryNote := 'Terrain pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else if DominantStage = 'Shadow' then
  begin
    PrimaryLabel := 'Shadow-pass-bound';
    SummaryNote := 'Shadow map pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else if DominantStage = 'Cull' then
  begin
    PrimaryLabel := 'CPU Culling/SpacePartition-bound';
    SummaryNote := 'Frustum culling/space partition dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else if DominantStage = 'Post' then
  begin
    PrimaryLabel := 'Post-process-bound';
    SummaryNote := 'Post-processing/HDR pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else if DominantStage = 'FOW' then
  begin
    PrimaryLabel := 'FOW-bound';
    SummaryNote := 'Fog of War pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end
  else
  begin
    PrimaryLabel := 'UI-bound';
    SummaryNote := 'UI + HUD pass dominates (' + FmtFixed(DominantMs, 2) +
      ' ms, ' + FmtFixed(DominantPct, 1) + '% of frame).';
  end;
end;

procedure BuildAndWriteReports(ElapsedSec: Double; const OutDirOverride: AnsiString;
  ShowCompletionToast: Boolean);
var
  SortedIdx: array[0..SCRIPT_PERF_MAX_STATES - 1] of Integer;
  I, J, KeyIdx, TopCount, FrameDiv, WsEnd: Integer;
  InvFreqMs, InvFreqUs: Double;
  AvgFrameMs, AvgFps: Double;
  AvgCullMs, AvgShadowMs, AvgMainMs, AvgTerrainMs, AvgPostMs: Double;
  AvgFowMs, AvgUiMs, AvgHudMs, AvgGuiMs, AvgSimMs, AvgPresMs, AvgRenderTotalMs: Double;
  AvgDrawCalls, AvgTriangles, AvgTexBinds: Double;
  AvgSkinned, AvgGPUSkinned, AvgMeshPool, AvgMatPool, AvgImposter, AvgWaterQuads: Double;
  AvgGpuInstBatches, AvgGpuInstObjects, AvgGpuSkinnedBatches, AvgGpuSkinnedUnits: Double;
  AvgGpuUniquePoses, AvgGpuFallbackCalls: Double;
  AvgWsMB: Integer;
  TotalScriptMs, AvgScriptMsPerFrame, TotalSimWindowMs, TotalFrameWindowMs, TotalJitPct: Double;
  TopScriptName: AnsiString;
  TopScriptAvgFrameMs: Double;
  PrimaryLabel, DominantStage, SummaryNote: AnsiString;
  DominantMs, DominantPct: Double;
  Mods: TScriptPerfModInfoArray;
  Txt, Json: TStringList;
  LogsDir, TxtPath, JsonPath, TimestampStr, Line, SrcStr: AnsiString;
  EIdx, K, FirstCnt: Integer;
  STotalMs, SAvgUs, SMaxMs, SPctSim, SPctFrame, SJitPct: Double;
  JitEnabled: Boolean;
  RangeStr, RowsStr, KeyStr, PosStr, HexStr: AnsiString;
begin
  EnsureQpcFreq;
  InvFreqMs := 1000.0 / gQpcFreq;
  InvFreqUs := 1000000.0 / gQpcFreq;

  { Final working set sample }
  WsEnd := QueryWorkingSetMB;
  if WsEnd > 0 then
  begin
    gLastWorkingSetMB := WsEnd;
    Inc(gSumWorkingSetMB, WsEnd);
    Inc(gWorkingSetSamples);
    if WsEnd > gPeakWorkingSetMB then
      gPeakWorkingSetMB := WsEnd;
  end;
  if gWorkingSetSamples > 0 then
    AvgWsMB := Integer(gSumWorkingSetMB div gWorkingSetSamples)
  else
    AvgWsMB := gLastWorkingSetMB;

  FrameDiv := gFrameCount;
  if FrameDiv <= 0 then
    FrameDiv := 1;

  AvgFrameMs := gSumFrameMs / FrameDiv;
  if AvgFrameMs > 0.001 then
    AvgFps := 1000.0 / AvgFrameMs
  else
    AvgFps := 0.0;

  AvgCullMs        := gSumCullMs / FrameDiv;
  AvgShadowMs      := gSumShadowMs / FrameDiv;
  AvgMainMs        := gSumMainMs / FrameDiv;
  AvgTerrainMs     := gSumTerrainMs / FrameDiv;
  AvgPostMs        := gSumPostMs / FrameDiv;
  AvgFowMs         := gSumFowMs / FrameDiv;
  AvgUiMs          := gSumUiMs / FrameDiv;
  AvgHudMs         := gSumHudMs / FrameDiv;
  AvgGuiMs         := gSumGuiMs / FrameDiv;
  AvgSimMs         := gSumSimMs / FrameDiv;
  AvgPresMs        := gSumPresMs / FrameDiv;
  AvgRenderTotalMs := gSumRenderTotalMs / FrameDiv;

  AvgDrawCalls   := gSumDrawCalls / FrameDiv;
  AvgTriangles   := gSumTriangles / FrameDiv;
  AvgTexBinds    := gSumTexBinds / FrameDiv;
  AvgSkinned     := gSumSkinnedMeshes / FrameDiv;
  AvgGPUSkinned  := gSumGPUSkinnedMeshes / FrameDiv;
  AvgMeshPool    := gSumMeshPoolRenders / FrameDiv;
  AvgMatPool     := gSumMatPoolRenders / FrameDiv;
  AvgImposter    := gSumImposterRenders / FrameDiv;
  AvgWaterQuads  := gSumWaterQuadsRenders / FrameDiv;

  if gGpuInstFrames > 0 then
  begin
    AvgGpuInstBatches    := gSumGpuInstBatches / gGpuInstFrames;
    AvgGpuInstObjects    := gSumGpuInstObjects / gGpuInstFrames;
    AvgGpuSkinnedBatches := gSumGpuSkinnedBatches / gGpuInstFrames;
    AvgGpuSkinnedUnits   := gSumGpuSkinnedUnits / gGpuInstFrames;
    AvgGpuUniquePoses    := gSumGpuUniquePoses / gGpuInstFrames;
    AvgGpuFallbackCalls  := gSumGpuFallbackCalls / gGpuInstFrames;
  end
  else
  begin
    AvgGpuInstBatches    := 0.0;
    AvgGpuInstObjects    := 0.0;
    AvgGpuSkinnedBatches := 0.0;
    AvgGpuSkinnedUnits   := 0.0;
    AvgGpuUniquePoses    := 0.0;
    AvgGpuFallbackCalls  := 0.0;
  end;

  { Sort entries by TotalTicks descending (insertion sort on up to 512 items) }
  for I := 0 to gEntryCount - 1 do
    SortedIdx[I] := I;
  for I := 1 to gEntryCount - 1 do
  begin
    KeyIdx := SortedIdx[I];
    J := I - 1;
    while (J >= 0) and (gEntries[SortedIdx[J]].TotalTicks < gEntries[KeyIdx].TotalTicks) do
    begin
      SortedIdx[J + 1] := SortedIdx[J];
      Dec(J);
    end;
    SortedIdx[J + 1] := KeyIdx;
  end;

  TopCount := gEntryCount;
  if TopCount > SCRIPT_PERF_TOP_COUNT then
    TopCount := SCRIPT_PERF_TOP_COUNT;

  TotalScriptMs := gTotalScriptTicks * InvFreqMs;
  AvgScriptMsPerFrame := TotalScriptMs / FrameDiv;
  TotalSimWindowMs := gSumSimMs;
  TotalFrameWindowMs := gSumFrameMs;
  if gTotalScriptCalls > 0 then
    TotalJitPct := (gTotalJitCalls * 100.0) / gTotalScriptCalls
  else
    TotalJitPct := 0.0;

  if TopCount > 0 then
  begin
    TopScriptName := gEntries[SortedIdx[0]].Name;
    TopScriptAvgFrameMs := (gEntries[SortedIdx[0]].TotalTicks * InvFreqMs) / FrameDiv;
  end
  else
  begin
    TopScriptName := '';
    TopScriptAvgFrameMs := 0.0;
  end;

  IdentifyPrimaryBottleneck(
    AvgFrameMs, AvgCullMs, AvgShadowMs, AvgMainMs, AvgTerrainMs, AvgPostMs,
    AvgFowMs, AvgUiMs, AvgHudMs, AvgSimMs, AvgPresMs, AvgScriptMsPerFrame,
    AvgDrawCalls, TopScriptName, TopScriptAvgFrameMs,
    PrimaryLabel, DominantStage, DominantMs, DominantPct, SummaryNote
  );

  Mods := nil;
  if Assigned(gActiveModsProvider) then
  begin
    try
      gActiveModsProvider(Mods);
    except
      Mods := nil;
    end;
  end;

  JitEnabled := (GlobalScriptJIT64 <> nil) and GlobalScriptJIT64.Enabled;
  TimestampStr := AnsiString(FormatDateTime('yyyy-mm-dd hh:nn:ss', Now));

  if OutDirOverride <> '' then
    LogsDir := OutDirOverride
  else
    LogsDir := ResolveLogsDir;

  try
    ForceDirectories(string(LogsDir));
  except
    Exit;
  end;

  TxtPath  := LogsDir + PathDelim + 'oc3_perf_report.txt';
  JsonPath := LogsDir + PathDelim + 'oc3_perf_report.json';

  { ---- 1. Human-Readable Text Report ---- }
  Txt := TStringList.Create;
  Json := TStringList.Create;
  try
    Txt.Add('================================================================================');
    Txt.Add('  COSSACKS 3 WIN64 - PERFORMANCE & DWS SCRIPT SNAPSHOT REPORT (Ctrl+F11)');
    Txt.Add('================================================================================');
    Txt.Add('Timestamp         : ' + string(TimestampStr));
    Txt.Add('Capture Window    : ' + string(FmtFixed(ElapsedSec, 2)) + ' s (' + IntToStr(gFrameCount) + ' frames)');
    Txt.Add('Script JIT64      : ' + string(AnsiString(BoolToStr(JitEnabled, 'Enabled', 'Disabled'))));
    Txt.Add('Primary Bottleneck: ' + string(PrimaryLabel));
    Txt.Add('Diagnosis         : ' + string(SummaryNote));
    Txt.Add('');

    Txt.Add('--- FRAME & MEMORY SUMMARY -----------------------------------------------------');
    Txt.Add(
      'Avg FPS: ' + string(FmtFixed(AvgFps, 1)) +
      ' | Min FPS: ' + string(FmtFixed(gMinFps, 1)) +
      ' | Max FPS: ' + string(FmtFixed(gMaxFps, 1))
    );
    Txt.Add(
      'Avg Frame: ' + string(FmtFixed(AvgFrameMs, 2)) + ' ms' +
      ' | Min Frame: ' + string(FmtFixed(gMinFrameMs, 2)) + ' ms' +
      ' | Max Frame: ' + string(FmtFixed(gMaxFrameMs, 2)) + ' ms'
    );
    Txt.Add(
      'Working Set RAM: ' + IntToStr(AvgWsMB) + ' MB avg' +
      ' | ' + IntToStr(gPeakWorkingSetMB) + ' MB peak'
    );
    Txt.Add('');

    Txt.Add('--- STAGE BREAKDOWN (AVG MS PER FRAME) -----------------------------------------');
    Txt.Add(
      'Cull   : ' + string(PadLeft(FmtFixed(AvgCullMs, 2), 6)) + ' ms   | ' +
      'Shdw   : ' + string(PadLeft(FmtFixed(AvgShadowMs, 2), 6)) + ' ms   | ' +
      'Main   : ' + string(PadLeft(FmtFixed(AvgMainMs, 2), 6)) + ' ms'
    );
    Txt.Add(
      'Terr   : ' + string(PadLeft(FmtFixed(AvgTerrainMs, 2), 6)) + ' ms   | ' +
      'Post   : ' + string(PadLeft(FmtFixed(AvgPostMs, 2), 6)) + ' ms   | ' +
      'FOW    : ' + string(PadLeft(FmtFixed(AvgFowMs, 2), 6)) + ' ms'
    );
    Txt.Add(
      'UI     : ' + string(PadLeft(FmtFixed(AvgUiMs, 2), 6)) + ' ms   | ' +
      'Hud    : ' + string(PadLeft(FmtFixed(AvgHudMs, 2), 6)) + ' ms   | ' +
      'Sim    : ' + string(PadLeft(FmtFixed(AvgSimMs, 2), 6)) + ' ms'
    );
    Txt.Add(
      'Pres   : ' + string(PadLeft(FmtFixed(AvgPresMs, 2), 6)) + ' ms   | ' +
      'Gui    : ' + string(PadLeft(FmtFixed(AvgGuiMs, 2), 6)) + ' ms   | ' +
      'RndTot : ' + string(PadLeft(FmtFixed(AvgRenderTotalMs, 2), 6)) + ' ms'
    );
    Txt.Add('');

    Txt.Add('--- SIMULATION TICK BREAKDOWN (PER SIM TICK & PER FRAME) -----------------------');
    if gSimSubTickCount > 0 then
    begin
      STotalMs := (gSimSubTicks[SIM_SUB_BEFORE_PROGRESS] +
                   gSimSubTicks[SIM_SUB_SCENE_PROGRESS] +
                   gSimSubTicks[SIM_SUB_SUBSCRIBERS_ALL] +
                   gSimSubTicks[SIM_SUB_PROJECT_ONPROGRESS] +
                   gSimSubTicks[SIM_SUB_AFTER_PROGRESS]) * InvFreqMs;
      if (gSimSubMovePrepHit + gSimSubMovePrepMiss) > 0 then
        SJitPct := (gSimSubMovePrepHit * 100.0) / (gSimSubMovePrepHit + gSimSubMovePrepMiss)
      else
        SJitPct := 0.0;
      Txt.Add(
        'Sim Ticks: ' + IntToStr(gSimSubTickCount) +
        ' | Avg Full Sim Tick: ' + string(FmtFixed(STotalMs / gSimSubTickCount, 2)) + ' ms' +
        ' | Units/Tick: ' + string(FmtFixed(gSimSubUnitsStepped / gSimSubTickCount, 0))
      );
      Txt.Add(
        'MovePrep Ready: ' + IntToStr(gSimSubMovePrepHit) + ' / ' +
        IntToStr(gSimSubMovePrepHit + gSimSubMovePrepMiss) +
        ' (' + string(FmtFixed(SJitPct, 1)) + '%)' +
        ' | Tail MT: ' + IntToStr(gSimSubTailMtCount) +
        ' (Serial fallback: ' + IntToStr(gSimSubTailSerCount) + ')'
      );
      Txt.Add(
        'MovePrep Applied: ' + IntToStr(gPerfPrepApplied) +
        ' | Rejected: ' + IntToStr(gMovePrepRejects[9]) +
        ' | Skip reused: ' + IntToStr(gPerfSkipReused) +
        ' (local: ' + IntToStr(gPerfSkipLocal) + ')' +
        ' | Recalc (world/other): ' + IntToStr(gSimSubCalls[SIM_SUB_SKIP_WORLD]) +
        '/' + IntToStr(gSimSubCalls[SIM_SUB_SKIP_OTHER])
      );
      Txt.Add(
        'MovePrep Rejects: ' +
        'guard=' + IntToStr(gMovePrepRejects[0]) +
        ' pt/dt=' + IntToStr(gMovePrepRejects[1]) +
        ' spdScl=' + IntToStr(gMovePrepRejects[2]) +
        ' turn0=' + IntToStr(gMovePrepRejects[3]) +
        ' normArr=' + IntToStr(gMovePrepRejects[4]) +
        ' prePhs=' + IntToStr(gMovePrepRejects[5]) +
        ' preSpd=' + IntToStr(gMovePrepRejects[6]) +
        ' preCur=' + IntToStr(gMovePrepRejects[7]) +
        ' preArr=' + IntToStr(gMovePrepRejects[8]) +
        ' normOk=' + IntToStr(gMovePrepRejects[10]) +
        ' preOk=' + IntToStr(gMovePrepRejects[11])
      );
      Txt.Add('');
      Txt.Add('Sub-Stage                     Calls  Total ms  ms/Tick  ms/Frm  %Sim   Avg us  Max ms');
      Txt.Add('-------------------------- -------- --------- -------- ------- ----- -------- -------');
      for I := 0 to SIM_SUB_COUNT - 1 do
      begin
        if (gSimSubCalls[I] = 0) and (gSimSubTicks[I] = 0) then
          Continue;
        SMaxMs := gSimSubTicks[I] * InvFreqMs;
        if gSimSubCalls[I] > 0 then
          SAvgUs := (gSimSubTicks[I] * InvFreqUs) / gSimSubCalls[I]
        else
          SAvgUs := 0.0;
        if STotalMs > 0.001 then
          SPctSim := (SMaxMs * 100.0) / STotalMs
        else
          SPctSim := 0.0;
        Line :=
          PadRight(cSimSubNames[I], 26) + ' ' +
          PadLeft(AnsiString(IntToStr(gSimSubCalls[I])), 8) + ' ' +
          PadLeft(FmtFixed(SMaxMs, 2), 9) + ' ' +
          PadLeft(FmtFixed(SMaxMs / gSimSubTickCount, 2), 8) + ' ' +
          PadLeft(FmtFixed(SMaxMs / FrameDiv, 2), 7) + ' ' +
          PadLeft(FmtFixed(SPctSim, 1), 5) + ' ' +
          PadLeft(FmtFixed(SAvgUs, 1), 8) + ' ' +
          PadLeft(FmtFixed(gSimSubMaxTicks[I] * InvFreqMs, 2), 7);
        Txt.Add(string(Line));
      end;
    end
    else
      Txt.Add('  (No full simulation ticks recorded during capture window)');
    Txt.Add('');

    Txt.Add('--- RENDER & POOL COUNTERS (AVG PER FRAME) -------------------------------------');
    Txt.Add(
      'DrawCalls         : ' + string(PadLeft(FmtFixed(AvgDrawCalls, 1), 8)) +
      ' (max ' + IntToStr(gMaxDrawCalls) + ')' +
      '   | Triangles     : ' + string(PadLeft(FmtFixed(AvgTriangles, 0), 9)) +
      ' (max ' + IntToStr(gMaxTriangles) + ')'
    );
    Txt.Add(
      'TexBinds          : ' + string(PadLeft(FmtFixed(AvgTexBinds, 1), 8)) +
      '              | WaterQuads    : ' + string(PadLeft(FmtFixed(AvgWaterQuads, 1), 8))
    );
    Txt.Add(
      'SkinnedMeshes     : ' + string(PadLeft(FmtFixed(AvgSkinned, 1), 8)) +
      '              | GPUSkinned    : ' + string(PadLeft(FmtFixed(AvgGPUSkinned, 1), 8))
    );
    Txt.Add(
      'MeshPoolRenders   : ' + string(PadLeft(FmtFixed(AvgMeshPool, 1), 8)) +
      '              | MatPoolRenders: ' + string(PadLeft(FmtFixed(AvgMatPool, 1), 8))
    );
    Txt.Add(
      'ImposterRenders   : ' + string(PadLeft(FmtFixed(AvgImposter, 1), 8))
    );
    if gGpuInstFrames > 0 then
    begin
      Txt.Add(
        'GPU StaticInst    : ' + string(PadLeft(FmtFixed(AvgGpuInstBatches, 1), 8)) +
        ' batches (' + string(FmtFixed(AvgGpuInstObjects, 0)) + ' objs)' +
        ' | SkinnedInst: ' + string(FmtFixed(AvgGpuSkinnedBatches, 1)) +
        ' batches (' + string(FmtFixed(AvgGpuSkinnedUnits, 0)) + ' units)'
      );
      Txt.Add(
        'GPU BonePoses     : ' + string(PadLeft(FmtFixed(AvgGpuUniquePoses, 1), 8)) +
        ' atlas rows/frame | SkinnedFallback: ' + string(FmtFixed(AvgGpuFallbackCalls, 1)) + ' calls'
      );
    end;
    Txt.Add('');

    Txt.Add('--- ANIMATION AUDIT (1 SAMPLED MAIN-PASS FRAME) --------------------------------');
    if gAnimAuditTotalUnits > 0 then
    begin
      Txt.Add(
        'Audited Units: ' + IntToStr(gAnimAuditTotalUnits) +
        ' (Stand[Move=0]: ' + IntToStr(gAnimAuditStandUnits) +
        ' | Move[Move<>0]: ' + IntToStr(gAnimAuditMoveUnits) + ')' +
        ' | FrameIdx: ' + IntToStr(gAnimAuditFrameIdx) +
        ' | Pools: ' + IntToStr(gAnimAuditPoolCount) +
        ' | Buckets: ' + IntToStr(gAnimAuditBucketCount) +
        ' (overflow ' + IntToStr(gAnimAuditBucketOverflow) + ')'
      );
      Txt.Add(
        'LOD Split    : LOD0=' + IntToStr(gAnimAuditLodCounts[0]) +
        ' | LOD1=' + IntToStr(gAnimAuditLodCounts[1]) +
        ' | LOD2=' + IntToStr(gAnimAuditLodCounts[2]) +
        ' | LOD3=' + IntToStr(gAnimAuditLodCounts[3]) +
        ' | LOD4=' + IntToStr(gAnimAuditLodCounts[4]) +
        ' | LOD5=' + IntToStr(gAnimAuditLodCounts[5])
      );
      Txt.Add('Animation Range Histogram (AnimStart..AnimEnd, AnimMode):');
      Txt.Add('  Range         Mode   Units   Stand    Move  CurFrm[min..max]  PoseRow[min..max]  DistRows  SampleRows');
      Txt.Add('  ------------- ---- ------- ------- ------- ----------------- ------------------ --------- --------------------');
      for I := 0 to gAnimAuditBucketCount - 1 do
      begin
        RangeStr := AnsiString(IntToStr(gAnimAuditBuckets[I].AnimStart)) + '..' +
          AnsiString(IntToStr(gAnimAuditBuckets[I].AnimEnd));
        RowsStr := '';
        FirstCnt := gAnimAuditBuckets[I].DistinctPoseRows;
        if FirstCnt > 4 then FirstCnt := 4;
        for K := 0 to FirstCnt - 1 do
        begin
          if K > 0 then RowsStr := RowsStr + ', ';
          RowsStr := RowsStr + AnsiString(IntToStr(gAnimAuditBuckets[I].FirstPoseRows[K]));
        end;
        Line :=
          '  ' +
          PadRight(RangeStr, 13) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditBuckets[I].AnimMode)), 4) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditBuckets[I].UnitCount)), 7) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditBuckets[I].StandCount)), 7) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditBuckets[I].MoveCount)), 7) + ' ' +
          PadRight(
            AnsiString(IntToStr(gAnimAuditBuckets[I].MinCurFrame)) + '..' +
            AnsiString(IntToStr(gAnimAuditBuckets[I].MaxCurFrame)), 17) + ' ' +
          PadRight(
            AnsiString(IntToStr(gAnimAuditBuckets[I].MinPoseRow)) + '..' +
            AnsiString(IntToStr(gAnimAuditBuckets[I].MaxPoseRow)), 18) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditBuckets[I].DistinctPoseRows)), 9) + ' ' +
          RowsStr;
        Txt.Add(string(Line));
      end;
      Txt.Add('');
      Txt.Add('Concrete Unit Samples (' + IntToStr(gAnimAuditSampleCount) +
        ': ' + IntToStr(gAnimAuditStandSamples) + ' Stand + ' +
        IntToStr(gAnimAuditMoveSamples) + ' Move):');
      Txt.Add('  UID       Move AnimRange     CurFrm Mode StatesTag  LOD Key(F/N/Q)      Row    Col0W Pos(X, Z)');
      Txt.Add('  --------- ---- ------------- ------ ---- ---------- --- -------------- ---- -------- --------------------');
      for I := 0 to gAnimAuditSampleCount - 1 do
      begin
        RangeStr := AnsiString(IntToStr(gAnimAuditSamples[I].AnimStart)) + '..' +
          AnsiString(IntToStr(gAnimAuditSamples[I].AnimEnd));
        KeyStr := AnsiString(IntToStr(gAnimAuditSamples[I].KeyFrame)) + '/' +
          AnsiString(IntToStr(gAnimAuditSamples[I].KeyFollowing)) + '/' +
          AnsiString(IntToStr(gAnimAuditSamples[I].KeyQuantStep));
        HexStr := FmtHex32(Cardinal(gAnimAuditSamples[I].StatesTag));
        PosStr := '(' + FmtFixed(gAnimAuditSamples[I].PosX, 1) + ', ' +
          FmtFixed(gAnimAuditSamples[I].PosZ, 1) + ')';
        Line :=
          '  ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].UniqueID)), 9) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].MoveMode)), 4) + ' ' +
          PadRight(RangeStr, 13) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].CurrentFrame)), 6) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].AnimMode)), 4) + ' ' +
          PadRight(HexStr, 10) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].LodLevel)), 3) + ' ' +
          PadRight(KeyStr, 14) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditSamples[I].PoseRow)), 4) + ' ' +
          PadLeft(FmtFixed(gAnimAuditSamples[I].PackedCol0W, 2), 8) + ' ' +
          PosStr;
        Txt.Add(string(Line));
      end;
      Txt.Add('');
      Txt.Add('Bone Pose Atlas Staging Rows (' + IntToStr(gAnimAuditPoseRowCount) + ' inspected):');
      Txt.Add('  Row  Valid Atlas(F/N/Q)     Bones Bone0Hash  Bone0T(x, y, z)');
      Txt.Add('  ---- ----- ---------------- ----- ---------- ------------------------------');
      for I := 0 to gAnimAuditPoseRowCount - 1 do
      begin
        KeyStr := AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasFrame)) + '/' +
          AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasFollowing)) + '/' +
          AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasQuant));
        HexStr := FmtHex32(gAnimAuditPoseRows[I].Bone0Hash);
        PosStr := '(' + FmtFixed(gAnimAuditPoseRows[I].Bone0Tx, 3) + ', ' +
          FmtFixed(gAnimAuditPoseRows[I].Bone0Ty, 3) + ', ' +
          FmtFixed(gAnimAuditPoseRows[I].Bone0Tz, 3) + ')';
        if gAnimAuditPoseRows[I].Valid then
          RowsStr := 'Yes'
        else
          RowsStr := 'No';
        Line :=
          '  ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditPoseRows[I].PoseRow)), 4) + ' ' +
          PadRight(RowsStr, 5) + ' ' +
          PadRight(KeyStr, 16) + ' ' +
          PadLeft(AnsiString(IntToStr(gAnimAuditPoseRows[I].BoneCount)), 5) + ' ' +
          PadRight(HexStr, 10) + ' ' +
          PosStr;
        Txt.Add(string(Line));
      end;
    end
    else
      Txt.Add('  (No GPU-skinned instanced units recorded on sampled main-pass frame)');
    Txt.Add('');

    Txt.Add('--- TOP ' + IntToStr(TopCount) + ' DWS SCRIPTS (SORTED BY TOTAL TIME, INCLUSIVE) -------------------');
    Txt.Add(
      'Distinct States: ' + IntToStr(gEntryCount) +
      ' | Total Calls: ' + IntToStr(gTotalScriptCalls) +
      ' | Total Time: ' + string(FmtFixed(TotalScriptMs, 2)) + ' ms' +
      ' (' + string(FmtFixed(AvgScriptMsPerFrame, 2)) + ' ms/frame)'
    );
    Txt.Add(
      'JIT64 / VM Split: ' + IntToStr(gTotalJitCalls) + ' JIT (' +
      string(FmtFixed(TotalJitPct, 1)) + '%) / ' + IntToStr(gTotalVmCalls) + ' VM' +
      string(AnsiString(
        ' | Overflow Calls (>512 states): ' + IntToStr(gOverflowCalls)
      ))
    );
    Txt.Add('');
    Txt.Add(
      '#  State Name                     Calls  Total ms   Avg us  Max ms  %Sim  %Frm   JIT/VM    Source'
    );
    Txt.Add(
      '-- ---------------------------- ------- --------- -------- ------- ----- ----- --------- -------------------------'
    );
    for I := 0 to TopCount - 1 do
    begin
      EIdx := SortedIdx[I];
      STotalMs := gEntries[EIdx].TotalTicks * InvFreqMs;
      if gEntries[EIdx].Calls > 0 then
        SAvgUs := (gEntries[EIdx].TotalTicks * InvFreqUs) / gEntries[EIdx].Calls
      else
        SAvgUs := 0.0;
      SMaxMs := gEntries[EIdx].MaxTicks * InvFreqMs;
      if TotalSimWindowMs > 0.001 then
        SPctSim := (STotalMs * 100.0) / TotalSimWindowMs
      else
        SPctSim := 0.0;
      if TotalFrameWindowMs > 0.001 then
        SPctFrame := (STotalMs * 100.0) / TotalFrameWindowMs
      else
        SPctFrame := 0.0;
      if gEntries[EIdx].Calls > 0 then
        SJitPct := (gEntries[EIdx].JitCalls * 100.0) / gEntries[EIdx].Calls
      else
        SJitPct := 0.0;

      SrcStr := gEntries[EIdx].SourceFile;
      if SrcStr = '' then
        SrcStr := '(inline)';

      Line :=
        PadLeft(AnsiString(IntToStr(I + 1)), 2) + ' ' +
        PadRight(gEntries[EIdx].Name, 28) + ' ' +
        PadLeft(AnsiString(IntToStr(gEntries[EIdx].Calls)), 7) + ' ' +
        PadLeft(FmtFixed(STotalMs, 2), 9) + ' ' +
        PadLeft(FmtFixed(SAvgUs, 1), 8) + ' ' +
        PadLeft(FmtFixed(SMaxMs, 2), 7) + ' ' +
        PadLeft(FmtFixed(SPctSim, 1), 5) + ' ' +
        PadLeft(FmtFixed(SPctFrame, 1), 5) + ' ' +
        PadLeft(FmtFixed(SJitPct, 0) + '%J', 9) + ' ' +
        SrcStr;
      Txt.Add(string(Line));
    end;
    if TopCount = 0 then
      Txt.Add('  (No DWS state evaluations recorded during capture window)');
    Txt.Add('');

    if gSlowHelperCount > 0 then
    begin
      Txt.Add('--- TOP SLOW JIT64 HELPER CALLS (Host & External) ------------------------------');
      Txt.Add('#  Kind Callee Name                               Calls  Total ms   Avg us');
      Txt.Add('-- ---- -------------------------------------- -------- --------- --------');
      for I := 0 to gSlowHelperCount - 1 do
      begin
        if I >= 15 then Break;
        EIdx := I;
        for K := I + 1 to gSlowHelperCount - 1 do
          if gSlowHelpers[K].TotalTicks > gSlowHelpers[EIdx].TotalTicks then
            EIdx := K;
        if EIdx <> I then
        begin
          gSlowHelpers[cSlowHelperMaxEntries - 1] := gSlowHelpers[I];
          gSlowHelpers[I] := gSlowHelpers[EIdx];
          gSlowHelpers[EIdx] := gSlowHelpers[cSlowHelperMaxEntries - 1];
        end;
        STotalMs := gSlowHelpers[I].TotalTicks * InvFreqMs;
        if gSlowHelpers[I].Calls > 0 then
          SAvgUs := (gSlowHelpers[I].TotalTicks * InvFreqUs) / gSlowHelpers[I].Calls
        else
          SAvgUs := 0.0;
        if gSlowHelpers[I].IsExternal then
          SrcStr := 'Ext '
        else
          SrcStr := 'Host';
        Line :=
          PadLeft(AnsiString(IntToStr(I + 1)), 2) + ' ' +
          SrcStr + ' ' +
          PadRight(gSlowHelpers[I].Name, 38) + ' ' +
          PadLeft(AnsiString(IntToStr(gSlowHelpers[I].Calls)), 8) + ' ' +
          PadLeft(FmtFixed(STotalMs, 2), 9) + ' ' +
          PadLeft(FmtFixed(SAvgUs, 2), 8);
        Txt.Add(string(Line));
      end;
      if gSlowHelperOverflow > 0 then
        Txt.Add('  (Overflow slow helper calls: ' + IntToStr(gSlowHelperOverflow) + ')');
      Txt.Add('');
    end;

    if Assigned(gScriptPerfGetExtraReportFn) then
    begin
      Line := gScriptPerfGetExtraReportFn();
      if Line <> '' then
      begin
        Txt.Add(string(Line));
        Txt.Add('');
      end;
    end;

    Txt.Add('--- ACTIVE MODS (' + IntToStr(Length(Mods)) + ') -------------------------------------------------------');
    if Length(Mods) = 0 then
      Txt.Add('  (Vanilla / no active mods reported by XLiveModSwitcher)')
    else
      for I := 0 to Length(Mods) - 1 do
      begin
        Line := '  - ' + Mods[I].Title;
        if Mods[I].IsWorkshop and (Mods[I].WorkshopID > 0) then
          Line := Line + ' [Workshop #' + AnsiString(IntToStr(Mods[I].WorkshopID)) + ']'
        else
          Line := Line + ' [Local]';
        if Mods[I].FileCount > 0 then
          Line := Line + ' (' + AnsiString(IntToStr(Mods[I].FileCount)) + ' files)';
        if Mods[I].DirPath <> '' then
          Line := Line + ' : ' + Mods[I].DirPath;
        Txt.Add(string(Line));
      end;
    Txt.Add('================================================================================');

    { ---- 2. Structured JSON Report (Identical Data) ---- }
    Json.Add('{');
    Json.Add('  "version": "' + SCRIPT_PERF_VERSION + '",');
    Json.Add('  "timestamp": "' + string(JsonEscape(TimestampStr)) + '",');
    Json.Add('  "capture": {');
    Json.Add('    "duration_sec": ' + string(FmtFixed(ElapsedSec, 3)) + ',');
    Json.Add('    "frames": ' + IntToStr(gFrameCount) + ',');
    Json.Add('    "qpc_freq_hz": ' + IntToStr(gQpcFreq) + ',');
    Json.Add('    "jit64_enabled": ' + string(AnsiString(LowerCase(BoolToStr(JitEnabled, True)))));
    Json.Add('  },');

    Json.Add('  "bottleneck": {');
    Json.Add('    "primary": "' + string(JsonEscape(PrimaryLabel)) + '",');
    Json.Add('    "dominant_stage": "' + string(JsonEscape(DominantStage)) + '",');
    Json.Add('    "dominant_stage_ms": ' + string(FmtFixed(DominantMs, 3)) + ',');
    Json.Add('    "dominant_stage_pct": ' + string(FmtFixed(DominantPct, 2)) + ',');
    Json.Add('    "summary": "' + string(JsonEscape(SummaryNote)) + '"');
    Json.Add('  },');

    Json.Add('  "frame_stats": {');
    Json.Add('    "frames": ' + IntToStr(gFrameCount) + ',');
    Json.Add('    "avg_fps": ' + string(FmtFixed(AvgFps, 2)) + ',');
    Json.Add('    "min_fps": ' + string(FmtFixed(gMinFps, 2)) + ',');
    Json.Add('    "max_fps": ' + string(FmtFixed(gMaxFps, 2)) + ',');
    Json.Add('    "avg_frame_ms": ' + string(FmtFixed(AvgFrameMs, 3)) + ',');
    Json.Add('    "min_frame_ms": ' + string(FmtFixed(gMinFrameMs, 3)) + ',');
    Json.Add('    "max_frame_ms": ' + string(FmtFixed(gMaxFrameMs, 3)) + ',');
    Json.Add('    "working_set_mb": ' + IntToStr(AvgWsMB) + ',');
    Json.Add('    "peak_working_set_mb": ' + IntToStr(gPeakWorkingSetMB));
    Json.Add('  },');

    Json.Add('  "stage_timings_ms": {');
    Json.Add('    "cull": ' + string(FmtFixed(AvgCullMs, 3)) + ',');
    Json.Add('    "shadow": ' + string(FmtFixed(AvgShadowMs, 3)) + ',');
    Json.Add('    "main": ' + string(FmtFixed(AvgMainMs, 3)) + ',');
    Json.Add('    "terrain": ' + string(FmtFixed(AvgTerrainMs, 3)) + ',');
    Json.Add('    "post": ' + string(FmtFixed(AvgPostMs, 3)) + ',');
    Json.Add('    "fow": ' + string(FmtFixed(AvgFowMs, 3)) + ',');
    Json.Add('    "ui": ' + string(FmtFixed(AvgUiMs, 3)) + ',');
    Json.Add('    "hud": ' + string(FmtFixed(AvgHudMs, 3)) + ',');
    Json.Add('    "gui": ' + string(FmtFixed(AvgGuiMs, 3)) + ',');
    Json.Add('    "sim": ' + string(FmtFixed(AvgSimMs, 3)) + ',');
    Json.Add('    "present": ' + string(FmtFixed(AvgPresMs, 3)) + ',');
    Json.Add('    "render_total": ' + string(FmtFixed(AvgRenderTotalMs, 3)));
    Json.Add('  },');

    Json.Add('  "sim_sub_stages": {');
    Json.Add('    "sim_ticks": ' + IntToStr(gSimSubTickCount) + ',');
    Json.Add('    "units_stepped": ' + IntToStr(gSimSubUnitsStepped) + ',');
    Json.Add('    "moveprep_hit": ' + IntToStr(gSimSubMovePrepHit) + ',');
    Json.Add('    "moveprep_miss": ' + IntToStr(gSimSubMovePrepMiss) + ',');
    Json.Add('    "moveprep_applied": ' + IntToStr(gPerfPrepApplied) + ',');
    Json.Add('    "moveprep_rejected": ' + IntToStr(gMovePrepRejects[9]) + ',');
    Json.Add('    "moveprep_skip_reused": ' + IntToStr(gPerfSkipReused) + ',');
    Json.Add('    "moveprep_skip_local": ' + IntToStr(gPerfSkipLocal) + ',');
    Json.Add('    "tail_mt_count": ' + IntToStr(gSimSubTailMtCount) + ',');
    Json.Add('    "tail_serial_count": ' + IntToStr(gSimSubTailSerCount) + ',');
    Json.Add('    "stages": {');
    for I := 0 to SIM_SUB_COUNT - 1 do
    begin
      SMaxMs := gSimSubTicks[I] * InvFreqMs;
      if gSimSubTickCount > 0 then
        STotalMs := SMaxMs / gSimSubTickCount
      else
        STotalMs := 0.0;
      Line :=
        '      "' + cSimSubKeys[I] + '": {"calls": ' + AnsiString(IntToStr(gSimSubCalls[I])) +
        ', "total_ms": ' + FmtFixed(SMaxMs, 3) +
        ', "ms_per_tick": ' + FmtFixed(STotalMs, 3) +
        ', "ms_per_frame": ' + FmtFixed(SMaxMs / FrameDiv, 3) +
        ', "max_ms": ' + FmtFixed(gSimSubMaxTicks[I] * InvFreqMs, 3) + '}';
      if I < SIM_SUB_COUNT - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('    }');
    Json.Add('  },');

    Json.Add('  "render_counters": {');
    Json.Add('    "avg_draw_calls": ' + string(FmtFixed(AvgDrawCalls, 2)) + ',');
    Json.Add('    "max_draw_calls": ' + IntToStr(gMaxDrawCalls) + ',');
    Json.Add('    "avg_triangles": ' + string(FmtFixed(AvgTriangles, 1)) + ',');
    Json.Add('    "max_triangles": ' + IntToStr(gMaxTriangles) + ',');
    Json.Add('    "avg_tex_binds": ' + string(FmtFixed(AvgTexBinds, 2)) + ',');
    Json.Add('    "avg_skinned_meshes": ' + string(FmtFixed(AvgSkinned, 2)) + ',');
    Json.Add('    "avg_gpu_skinned_meshes": ' + string(FmtFixed(AvgGPUSkinned, 2)) + ',');
    Json.Add('    "avg_mesh_pool_renders": ' + string(FmtFixed(AvgMeshPool, 2)) + ',');
    Json.Add('    "avg_mat_pool_renders": ' + string(FmtFixed(AvgMatPool, 2)) + ',');
    Json.Add('    "avg_imposter_renders": ' + string(FmtFixed(AvgImposter, 2)) + ',');
    Json.Add('    "avg_water_quads_renders": ' + string(FmtFixed(AvgWaterQuads, 2)));
    Json.Add('  },');

    Json.Add('  "gpu_instancer": {');
    Json.Add('    "samples": ' + IntToStr(gGpuInstFrames) + ',');
    Json.Add('    "avg_instanced_batches": ' + string(FmtFixed(AvgGpuInstBatches, 2)) + ',');
    Json.Add('    "avg_instanced_objects": ' + string(FmtFixed(AvgGpuInstObjects, 2)) + ',');
    Json.Add('    "avg_skinned_batches": ' + string(FmtFixed(AvgGpuSkinnedBatches, 2)) + ',');
    Json.Add('    "avg_skinned_units": ' + string(FmtFixed(AvgGpuSkinnedUnits, 2)) + ',');
    Json.Add('    "avg_unique_poses": ' + string(FmtFixed(AvgGpuUniquePoses, 2)) + ',');
    Json.Add('    "avg_fallback_calls": ' + string(FmtFixed(AvgGpuFallbackCalls, 2)));
    Json.Add('  },');

    Json.Add('  "animation_audit": {');
    Json.Add('    "captured": ' + string(AnsiString(LowerCase(BoolToStr(gAnimAuditTotalUnits > 0, True)))) + ',');
    Json.Add('    "sampled_frame": ' + IntToStr(gAnimAuditFrameIdx) + ',');
    Json.Add('    "pools": ' + IntToStr(gAnimAuditPoolCount) + ',');
    Json.Add('    "total_units": ' + IntToStr(gAnimAuditTotalUnits) + ',');
    Json.Add('    "stand_units": ' + IntToStr(gAnimAuditStandUnits) + ',');
    Json.Add('    "move_units": ' + IntToStr(gAnimAuditMoveUnits) + ',');
    Json.Add('    "lod_counts": [' +
      IntToStr(gAnimAuditLodCounts[0]) + ', ' +
      IntToStr(gAnimAuditLodCounts[1]) + ', ' +
      IntToStr(gAnimAuditLodCounts[2]) + ', ' +
      IntToStr(gAnimAuditLodCounts[3]) + ', ' +
      IntToStr(gAnimAuditLodCounts[4]) + ', ' +
      IntToStr(gAnimAuditLodCounts[5]) + '],');
    Json.Add('    "bucket_overflow": ' + IntToStr(gAnimAuditBucketOverflow) + ',');
    Json.Add('    "buckets": [');
    for I := 0 to gAnimAuditBucketCount - 1 do
    begin
      RowsStr := '';
      FirstCnt := gAnimAuditBuckets[I].DistinctPoseRows;
      if FirstCnt > 4 then FirstCnt := 4;
      for K := 0 to FirstCnt - 1 do
      begin
        if K > 0 then RowsStr := RowsStr + ', ';
        RowsStr := RowsStr + AnsiString(IntToStr(gAnimAuditBuckets[I].FirstPoseRows[K]));
      end;
      Line :=
        '      {"anim_start": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].AnimStart)) +
        ', "anim_end": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].AnimEnd)) +
        ', "anim_mode": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].AnimMode)) +
        ', "units": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].UnitCount)) +
        ', "stand": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].StandCount)) +
        ', "move": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].MoveCount)) +
        ', "min_cur_frame": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].MinCurFrame)) +
        ', "max_cur_frame": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].MaxCurFrame)) +
        ', "min_pose_row": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].MinPoseRow)) +
        ', "max_pose_row": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].MaxPoseRow)) +
        ', "distinct_pose_rows": ' + AnsiString(IntToStr(gAnimAuditBuckets[I].DistinctPoseRows)) +
        ', "sample_pose_rows": [' + RowsStr + ']}';
      if I < gAnimAuditBucketCount - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('    ],');
    Json.Add('    "unit_samples": [');
    for I := 0 to gAnimAuditSampleCount - 1 do
    begin
      Line :=
        '      {"unique_id": ' + AnsiString(IntToStr(gAnimAuditSamples[I].UniqueID)) +
        ', "move_mode": ' + AnsiString(IntToStr(gAnimAuditSamples[I].MoveMode)) +
        ', "anim_start": ' + AnsiString(IntToStr(gAnimAuditSamples[I].AnimStart)) +
        ', "anim_end": ' + AnsiString(IntToStr(gAnimAuditSamples[I].AnimEnd)) +
        ', "current_frame": ' + AnsiString(IntToStr(gAnimAuditSamples[I].CurrentFrame)) +
        ', "anim_mode": ' + AnsiString(IntToStr(gAnimAuditSamples[I].AnimMode)) +
        ', "states_tag": ' + AnsiString(IntToStr(gAnimAuditSamples[I].StatesTag)) +
        ', "lod_level": ' + AnsiString(IntToStr(gAnimAuditSamples[I].LodLevel)) +
        ', "key_frame": ' + AnsiString(IntToStr(gAnimAuditSamples[I].KeyFrame)) +
        ', "key_following": ' + AnsiString(IntToStr(gAnimAuditSamples[I].KeyFollowing)) +
        ', "key_quant_step": ' + AnsiString(IntToStr(gAnimAuditSamples[I].KeyQuantStep)) +
        ', "pose_row": ' + AnsiString(IntToStr(gAnimAuditSamples[I].PoseRow)) +
        ', "packed_col0_w": ' + FmtFixed(gAnimAuditSamples[I].PackedCol0W, 3) +
        ', "pos_x": ' + FmtFixed(gAnimAuditSamples[I].PosX, 2) +
        ', "pos_z": ' + FmtFixed(gAnimAuditSamples[I].PosZ, 2) + '}';
      if I < gAnimAuditSampleCount - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('    ],');
    Json.Add('    "pose_rows": [');
    for I := 0 to gAnimAuditPoseRowCount - 1 do
    begin
      HexStr := FmtHex32(gAnimAuditPoseRows[I].Bone0Hash);
      Line :=
        '      {"pose_row": ' + AnsiString(IntToStr(gAnimAuditPoseRows[I].PoseRow)) +
        ', "valid": ' + AnsiString(LowerCase(BoolToStr(gAnimAuditPoseRows[I].Valid, True))) +
        ', "atlas_frame": ' + AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasFrame)) +
        ', "atlas_following": ' + AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasFollowing)) +
        ', "atlas_quant": ' + AnsiString(IntToStr(gAnimAuditPoseRows[I].AtlasQuant)) +
        ', "bone_count": ' + AnsiString(IntToStr(gAnimAuditPoseRows[I].BoneCount)) +
        ', "bone0_hash": "' + HexStr + '"' +
        ', "bone0_tx": ' + FmtFixed(gAnimAuditPoseRows[I].Bone0Tx, 4) +
        ', "bone0_ty": ' + FmtFixed(gAnimAuditPoseRows[I].Bone0Ty, 4) +
        ', "bone0_tz": ' + FmtFixed(gAnimAuditPoseRows[I].Bone0Tz, 4) + '}';
      if I < gAnimAuditPoseRowCount - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('    ]');
    Json.Add('  },');

    Json.Add('  "scripts_summary": {');
    Json.Add('    "distinct_states": ' + IntToStr(gEntryCount) + ',');
    Json.Add('    "total_calls": ' + IntToStr(gTotalScriptCalls) + ',');
    Json.Add('    "total_ms": ' + string(FmtFixed(TotalScriptMs, 3)) + ',');
    Json.Add('    "avg_ms_per_frame": ' + string(FmtFixed(AvgScriptMsPerFrame, 3)) + ',');
    Json.Add('    "jit_calls": ' + IntToStr(gTotalJitCalls) + ',');
    Json.Add('    "vm_calls": ' + IntToStr(gTotalVmCalls) + ',');
    Json.Add('    "jit_pct": ' + string(FmtFixed(TotalJitPct, 2)) + ',');
    Json.Add('    "overflow_calls": ' + IntToStr(gOverflowCalls) + ',');
    Json.Add('    "overflow_ms": ' + string(FmtFixed(gOverflowTicks * InvFreqMs, 3)));
    Json.Add('  },');

    Json.Add('  "top_scripts": [');
    for I := 0 to TopCount - 1 do
    begin
      EIdx := SortedIdx[I];
      STotalMs := gEntries[EIdx].TotalTicks * InvFreqMs;
      if gEntries[EIdx].Calls > 0 then
        SAvgUs := (gEntries[EIdx].TotalTicks * InvFreqUs) / gEntries[EIdx].Calls
      else
        SAvgUs := 0.0;
      SMaxMs := gEntries[EIdx].MaxTicks * InvFreqMs;
      if TotalSimWindowMs > 0.001 then
        SPctSim := (STotalMs * 100.0) / TotalSimWindowMs
      else
        SPctSim := 0.0;
      if TotalFrameWindowMs > 0.001 then
        SPctFrame := (STotalMs * 100.0) / TotalFrameWindowMs
      else
        SPctFrame := 0.0;
      if gEntries[EIdx].Calls > 0 then
        SJitPct := (gEntries[EIdx].JitCalls * 100.0) / gEntries[EIdx].Calls
      else
        SJitPct := 0.0;

      Line :=
        '    {"rank": ' + AnsiString(IntToStr(I + 1)) +
        ', "name": "' + JsonEscape(gEntries[EIdx].Name) + '"' +
        ', "source_file": "' + JsonEscape(gEntries[EIdx].SourceFile) + '"' +
        ', "calls": ' + AnsiString(IntToStr(gEntries[EIdx].Calls)) +
        ', "total_ms": ' + FmtFixed(STotalMs, 3) +
        ', "avg_us": ' + FmtFixed(SAvgUs, 2) +
        ', "max_ms": ' + FmtFixed(SMaxMs, 3) +
        ', "pct_of_sim": ' + FmtFixed(SPctSim, 2) +
        ', "pct_of_frame": ' + FmtFixed(SPctFrame, 2) +
        ', "jit_calls": ' + AnsiString(IntToStr(gEntries[EIdx].JitCalls)) +
        ', "vm_calls": ' + AnsiString(IntToStr(gEntries[EIdx].VmCalls)) +
        ', "jit_pct": ' + FmtFixed(SJitPct, 2) + '}';
      if I < TopCount - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('  ],');

    Json.Add('  "active_mods": [');
    for I := 0 to Length(Mods) - 1 do
    begin
      Line :=
        '    {"title": "' + JsonEscape(Mods[I].Title) + '"' +
        ', "dir_path": "' + JsonEscape(Mods[I].DirPath) + '"' +
        ', "workshop_id": ' + AnsiString(IntToStr(Mods[I].WorkshopID)) +
        ', "is_workshop": ' + AnsiString(LowerCase(BoolToStr(Mods[I].IsWorkshop, True))) +
        ', "file_count": ' + AnsiString(IntToStr(Mods[I].FileCount)) + '}';
      if I < Length(Mods) - 1 then
        Line := Line + ',';
      Json.Add(string(Line));
    end;
    Json.Add('  ]');
    Json.Add('}');

    try
      WriteTextFileAtomic(TxtPath, AnsiString(Txt.Text));
      WriteTextFileAtomic(JsonPath, AnsiString(Json.Text));
      if ShowCompletionToast then
        GetReplayLiveOverlay.ShowToast('Perf report saved: logs/oc3_perf_report.txt', 3.0);
    except
      if ShowCompletionToast then
        GetReplayLiveOverlay.ShowToast('Failed to write logs/oc3_perf_report.txt', 3.0);
    end;
  finally
    Json.Free;
    Txt.Free;
  end;
end;

{------------------------------------------------------------------------------
  Public API Implementation (Win64 FPC)
------------------------------------------------------------------------------}

function ScriptPerfStatusText: AnsiString;
var
  NowQpc: Int64;
  ElapsedSec, RemainSec: Double;
begin
  if not gScriptPerfCaptureActive then
  begin
    Result := '';
    Exit;
  end;
  EnsureQpcFreq;
  NowQpc := ScriptPerfNowTicks;
  ElapsedSec := (NowQpc - gStartQpc) / gQpcFreq;
  if ElapsedSec < 0.0 then
    ElapsedSec := 0.0;
  if ElapsedSec < gMinDurationSec then
  begin
    RemainSec := gMinDurationSec - ElapsedSec;
    if RemainSec < 0.0 then
      RemainSec := 0.0;
    Result := '[REC ' + FmtFixed(RemainSec, 1) + 's]';
  end
  else
    Result := '[REC ' + AnsiString(IntToStr(gFrameCount)) + '/' +
              AnsiString(IntToStr(gMinFrames)) + 'f]';
end;

procedure ScriptPerfStartCapture(DurationSec: Double = 1.5);
var
  WsStart: Integer;
begin
  if gFinalizing then
    Exit;

  { Disarm while resetting tables }
  gScriptPerfCaptureActive := False;
  EnsureQpcFreq;

  if DurationSec < 0.25 then
    DurationSec := 0.25
  else if DurationSec > 10.0 then
    DurationSec := 10.0;

  gMinDurationSec := DurationSec;
  gMaxDurationSec := DurationSec + 1.0; { 1.5s default -> 2.5s cap }
  if DurationSec >= 1.5 then
    gMinFrames := 60
  else
  begin
    gMinFrames := Round(DurationSec * 40.0);
    if gMinFrames < 10 then
      gMinFrames := 10;
  end;

  { Zero static POD tables with zero heap allocations }
  gEntryCount := 0;
  gPtrHashUsed := 0;
  FillChar(gEntries, SizeOf(gEntries), 0);
  FillChar(gPtrHash, SizeOf(gPtrHash), 0);
  FillChar(gNameHash, SizeOf(gNameHash), $FF); { -1 in SmallInt }

  gTotalScriptCalls := 0;
  gTotalScriptTicks := 0;
  gTotalJitCalls := 0;
  gTotalVmCalls := 0;
  gOverflowCalls := 0;
  gOverflowTicks := 0;

  gFrameCount := 0;
  gSumFrameMs := 0.0;
  gMinFrameMs := 0.0;
  gMaxFrameMs := 0.0;
  gMinFps := 0.0;
  gMaxFps := 0.0;

  gSumCullMs := 0.0;
  gSumShadowMs := 0.0;
  gSumMainMs := 0.0;
  gSumTerrainMs := 0.0;
  gSumPostMs := 0.0;
  gSumFowMs := 0.0;
  gSumUiMs := 0.0;
  gSumHudMs := 0.0;
  gSumGuiMs := 0.0;
  gSumSimMs := 0.0;
  gSumPresMs := 0.0;
  gSumRenderTotalMs := 0.0;

  gSumDrawCalls := 0;
  gMaxDrawCalls := 0;
  gSumTriangles := 0;
  gMaxTriangles := 0;
  gSumTexBinds := 0;
  gSumSkinnedMeshes := 0;
  gSumGPUSkinnedMeshes := 0;
  gSumMeshPoolRenders := 0;
  gSumMatPoolRenders := 0;
  gSumImposterRenders := 0;
  gSumWaterQuadsRenders := 0;

  gGpuInstFrames := 0;
  gSumGpuInstBatches := 0;
  gSumGpuInstObjects := 0;
  gSumGpuSkinnedBatches := 0;
  gSumGpuSkinnedUnits := 0;
  gSumGpuUniquePoses := 0;
  gSumGpuFallbackCalls := 0;

  gAnimAuditCaptured := False;
  gAnimAuditFrameIdx := -1;
  ResetAnimAuditTables;

  FillChar(gSimSubTicks, SizeOf(gSimSubTicks), 0);
  FillChar(gSimSubCalls, SizeOf(gSimSubCalls), 0);
  FillChar(gSimSubMaxTicks, SizeOf(gSimSubMaxTicks), 0);
  gSimSubTickCount := 0;
  gSimSubUnitsStepped := 0;
  gPerfPrepApplied := 0;
  gPerfSkipReused := 0;
  gPerfSkipLocal := 0;
  gSimSubMovePrepHit := 0;
  gSimSubMovePrepMiss := 0;
  gSimSubTailMtCount := 0;
  gSimSubTailSerCount := 0;

  FillChar(gSlowHelpers, SizeOf(gSlowHelpers), 0);
  FillChar(gSlowHelperHash, SizeOf(gSlowHelperHash), $FF);
  FillChar(gMovePrepRejects, SizeOf(gMovePrepRejects), 0);
  gSlowHelperCount := 0;
  gSlowHelperOverflow := 0;
  if Assigned(gScriptPerfResetExtraProc) then
    gScriptPerfResetExtraProc();

  gSumWorkingSetMB := 0;
  gWorkingSetSamples := 0;
  gPeakWorkingSetMB := 0;
  gLastWorkingSetMB := 0;
  WsStart := QueryWorkingSetMB;
  if WsStart > 0 then
  begin
    gSumWorkingSetMB := WsStart;
    gWorkingSetSamples := 1;
    gPeakWorkingSetMB := WsStart;
    gLastWorkingSetMB := WsStart;
  end;

  gStartQpc := ScriptPerfNowTicks;
  gScriptPerfCaptureActive := True;
end;

procedure ScriptPerfCancelCapture;
begin
  gScriptPerfCaptureActive := False;
end;

procedure ScriptPerfRecordSimSub(Slot: Integer; ElapsedTicks: Int64; Calls: Int64 = 1);
begin
  if (not gScriptPerfCaptureActive) or (Slot < 0) or (Slot >= SIM_SUB_COUNT) then
    Exit;
  if ElapsedTicks < 0 then
    ElapsedTicks := 0;
  Inc(gSimSubTicks[Slot], ElapsedTicks);
  Inc(gSimSubCalls[Slot], Calls);
  if ElapsedTicks > gSimSubMaxTicks[Slot] then
    gSimSubMaxTicks[Slot] := ElapsedTicks;
end;

procedure ScriptPerfRecordSimTick;
begin
  if gScriptPerfCaptureActive then
    Inc(gSimSubTickCount);
end;

procedure ScriptPerfRecordSimUnitCounters(Units, PrepHit, PrepMiss, TailMt, TailSer: Integer);
begin
  if not gScriptPerfCaptureActive then
    Exit;
  Inc(gSimSubUnitsStepped, Units);
  Inc(gSimSubMovePrepHit, PrepHit);
  Inc(gSimSubMovePrepMiss, PrepMiss);
  Inc(gSimSubTailMtCount, TailMt);
  Inc(gSimSubTailSerCount, TailSer);
end;

procedure ScriptPerfRecordSlowJitHelper(KeyPtr: Pointer; const Name: AnsiString;
  IsExternal: Boolean; ElapsedTicks: Int64);
var
  Slot, Probe, Idx, NLen: Integer;
  H: PtrUInt;
begin
  if (not gScriptPerfCaptureActive) or (KeyPtr = nil) then
    Exit;
  if ElapsedTicks < 0 then
    ElapsedTicks := 0;
  H := PtrUInt(KeyPtr);
  Slot := Integer(((H shr 4) xor (H shr 13) xor Ord(IsExternal)) and cSlowHelperHashMask);
  for Probe := 0 to cSlowHelperHashSize - 1 do
  begin
    Idx := gSlowHelperHash[Slot];
    if Idx < 0 then
    begin
      if gSlowHelperCount >= cSlowHelperMaxEntries - 1 then
      begin
        Inc(gSlowHelperOverflow);
        Exit;
      end;
      Idx := gSlowHelperCount;
      Inc(gSlowHelperCount);
      gSlowHelpers[Idx].KeyPtr := KeyPtr;
      gSlowHelpers[Idx].IsExternal := IsExternal;
      NLen := Length(Name);
      if NLen > cShortNameMax then NLen := cShortNameMax;
      SetLength(gSlowHelpers[Idx].Name, NLen);
      if NLen > 0 then
        Move(Name[1], gSlowHelpers[Idx].Name[1], NLen);
      gSlowHelpers[Idx].Calls := 1;
      gSlowHelpers[Idx].TotalTicks := ElapsedTicks;
      gSlowHelperHash[Slot] := SmallInt(Idx);
      Exit;
    end;
    if (gSlowHelpers[Idx].KeyPtr = KeyPtr) and (gSlowHelpers[Idx].IsExternal = IsExternal) then
    begin
      Inc(gSlowHelpers[Idx].Calls);
      Inc(gSlowHelpers[Idx].TotalTicks, ElapsedTicks);
      Exit;
    end;
    Slot := (Slot + 1) and cSlowHelperHashMask;
  end;
  Inc(gSlowHelperOverflow);
end;

function ScriptPerfWantsExtSample: Boolean; inline;
begin
  { Sample direct opCallExternal callees on exactly 1 sim tick (tick #5) of Ctrl+F11 capture }
  Result := gScriptPerfCaptureActive and (gSimSubTickCount = 5);
end;

procedure ScriptPerfRecordMovePrepReject(Reason: Integer);
begin
  if gScriptPerfCaptureActive and (Reason >= 0) and (Reason <= High(gMovePrepRejects)) then
    InterlockedIncrement(gMovePrepRejects[Reason]);
end;

procedure ScriptPerfRecordState(StateObj: Pointer;
  const StateName, SourceFile: AnsiString;
  ElapsedTicks: Int64; UsedJit: Boolean);
var
  Slot, Probe, Idx: Integer;
  CurPtr: Pointer;
  PtrResolved: Boolean;
begin
  if not gScriptPerfCaptureActive then
    Exit;

  if ElapsedTicks < 0 then
    ElapsedTicks := 0;

  Inc(gTotalScriptCalls);
  Inc(gTotalScriptTicks, ElapsedTicks);
  if UsedJit then
    Inc(gTotalJitCalls)
  else
    Inc(gTotalVmCalls);

  Idx := -1;
  if StateObj <> nil then
  begin
    { ~5 ns open-addressing pointer cache lookup }
    PtrResolved := False;
    Slot := Integer(((PtrUInt(StateObj) shr 4) * LongWord(2654435761)) and cPtrHashMask);
    for Probe := 0 to 63 do
    begin
      CurPtr := gPtrHash[Slot].StateObj;
      if CurPtr = StateObj then
      begin
        Idx := gPtrHash[Slot].EntryIdx;
        PtrResolved := True;
        Break;
      end;
      if CurPtr = nil then
      begin
        Idx := FindOrInsertByName(StateName, SourceFile);
        if (Idx >= 0) and (gPtrHashUsed < cPtrHashMaxLoad) then
        begin
          gPtrHash[Slot].StateObj := StateObj;
          gPtrHash[Slot].EntryIdx := SmallInt(Idx);
          Inc(gPtrHashUsed);
        end;
        PtrResolved := True;
        Break;
      end;
      Slot := (Slot + 1) and cPtrHashMask;
    end;
    if not PtrResolved then
      Idx := FindOrInsertByName(StateName, SourceFile);
  end
  else
    Idx := FindOrInsertByName(StateName, SourceFile);

  if Idx >= 0 then
  begin
    Inc(gEntries[Idx].Calls);
    Inc(gEntries[Idx].TotalTicks, ElapsedTicks);
    if ElapsedTicks > gEntries[Idx].MaxTicks then
      gEntries[Idx].MaxTicks := ElapsedTicks;
    if UsedJit then
      Inc(gEntries[Idx].JitCalls)
    else
      Inc(gEntries[Idx].VmCalls);
  end
  else
  begin
    Inc(gOverflowCalls);
    Inc(gOverflowTicks, ElapsedTicks);
  end;
end;

procedure ScriptPerfRecordGpuInstancerFrame(
  InstancedBatches, InstancedObjects, SkinnedBatches, SkinnedUnits,
  UniquePoses, FallbackCalls: Integer);
begin
  if not gScriptPerfCaptureActive then
    Exit;
  Inc(gGpuInstFrames);
  if InstancedBatches > 0 then Inc(gSumGpuInstBatches, InstancedBatches);
  if InstancedObjects > 0 then Inc(gSumGpuInstObjects, InstancedObjects);
  if SkinnedBatches > 0 then Inc(gSumGpuSkinnedBatches, SkinnedBatches);
  if SkinnedUnits > 0 then Inc(gSumGpuSkinnedUnits, SkinnedUnits);
  if UniquePoses > 0 then Inc(gSumGpuUniquePoses, UniquePoses);
  if FallbackCalls > 0 then Inc(gSumGpuFallbackCalls, FallbackCalls);
end;

procedure ScriptPerfOnFrameEnd(FrameMs: Single;
  SkinnedMeshes: Integer = 0;
  GPUSkinnedMeshes: Integer = 0;
  MeshPoolRenders: Integer = 0;
  MatPoolRenders: Integer = 0;
  ImposterRenders: Integer = 0;
  WaterQuadsRenders: Integer = 0);
var
  Dt, InstFps, SimMs, PresMs, ElapsedSec: Double;
  NowQpc: Int64;
  WsMB: Integer;
begin
  if not gScriptPerfCaptureActive then
    Exit;

  Dt := FrameMs;
  if Dt < 0.05 then
    Dt := 0.05
  else if Dt > 5000.0 then
    Dt := 5000.0;

  if (gAnimAuditFrameIdx >= 0) and (not gAnimAuditCaptured) then
  begin
    if gAnimAuditTotalUnits > 0 then
      gAnimAuditCaptured := True
    else
      gAnimAuditFrameIdx := -1;
  end;

  Inc(gFrameCount);
  gSumFrameMs := gSumFrameMs + Dt;
  if Dt > gMaxFrameMs then
    gMaxFrameMs := Dt;
  if (gMinFrameMs <= 0.0) or (Dt < gMinFrameMs) then
    gMinFrameMs := Dt;

  InstFps := 1000.0 / Dt;
  if (gMinFps <= 0.0) or (InstFps < gMinFps) then
    gMinFps := InstFps;
  if InstFps > gMaxFps then
    gMaxFps := InstFps;

  if gFrameStageTimings.CullMs > 0.0 then gSumCullMs := gSumCullMs + gFrameStageTimings.CullMs;
  if gFrameStageTimings.ShadowMs > 0.0 then gSumShadowMs := gSumShadowMs + gFrameStageTimings.ShadowMs;
  if gFrameStageTimings.MainMs > 0.0 then gSumMainMs := gSumMainMs + gFrameStageTimings.MainMs;
  if gFrameStageTimings.TerrainMs > 0.0 then gSumTerrainMs := gSumTerrainMs + gFrameStageTimings.TerrainMs;
  if gFrameStageTimings.PostMs > 0.0 then gSumPostMs := gSumPostMs + gFrameStageTimings.PostMs;
  if gFrameStageTimings.FowMs > 0.0 then gSumFowMs := gSumFowMs + gFrameStageTimings.FowMs;
  if gFrameStageTimings.UiMs > 0.0 then gSumUiMs := gSumUiMs + gFrameStageTimings.UiMs;
  if gFrameStageTimings.HudMs > 0.0 then gSumHudMs := gSumHudMs + gFrameStageTimings.HudMs;
  if gFrameStageTimings.GuiMs > 0.0 then gSumGuiMs := gSumGuiMs + gFrameStageTimings.GuiMs;
  if gFrameStageTimings.SceneSimMs > gFrameStageTimings.SimMs then
    SimMs := gFrameStageTimings.SceneSimMs
  else
    SimMs := gFrameStageTimings.SimMs;
  if SimMs > 0.0 then gSumSimMs := gSumSimMs + SimMs;
  if gFrameStageTimings.TotalMs > 0.0 then gSumRenderTotalMs := gSumRenderTotalMs + gFrameStageTimings.TotalMs;

  if gFrameStageTimings.SwapMs > 0.0 then
    PresMs := gFrameStageTimings.SwapMs
  else
    PresMs := Dt - gFrameStageTimings.TotalMs - SimMs;
  if PresMs < 0.0 then
    PresMs := 0.0;
  gSumPresMs := gSumPresMs + PresMs;

  if gFrameStageTimings.DrawCalls > 0 then
  begin
    Inc(gSumDrawCalls, gFrameStageTimings.DrawCalls);
    if gFrameStageTimings.DrawCalls > gMaxDrawCalls then
      gMaxDrawCalls := gFrameStageTimings.DrawCalls;
  end;
  if gFrameStageTimings.Triangles > 0 then
  begin
    Inc(gSumTriangles, gFrameStageTimings.Triangles);
    if gFrameStageTimings.Triangles > gMaxTriangles then
      gMaxTriangles := gFrameStageTimings.Triangles;
  end;
  if gFrameStageTimings.TexBinds > 0 then
    Inc(gSumTexBinds, gFrameStageTimings.TexBinds);

  if SkinnedMeshes > 0 then Inc(gSumSkinnedMeshes, SkinnedMeshes);
  if GPUSkinnedMeshes > 0 then Inc(gSumGPUSkinnedMeshes, GPUSkinnedMeshes);
  if MeshPoolRenders > 0 then Inc(gSumMeshPoolRenders, MeshPoolRenders);
  if MatPoolRenders > 0 then Inc(gSumMatPoolRenders, MatPoolRenders);
  if ImposterRenders > 0 then Inc(gSumImposterRenders, ImposterRenders);
  if WaterQuadsRenders > 0 then Inc(gSumWaterQuadsRenders, WaterQuadsRenders);

  { Sample WorkingSetMB periodically (every 16 frames) during capture }
  if (gFrameCount and 15) = 0 then
  begin
    WsMB := QueryWorkingSetMB;
    if WsMB > 0 then
    begin
      gLastWorkingSetMB := WsMB;
      Inc(gSumWorkingSetMB, WsMB);
      Inc(gWorkingSetSamples);
      if WsMB > gPeakWorkingSetMB then
        gPeakWorkingSetMB := WsMB;
    end;
  end;

  EnsureQpcFreq;
  NowQpc := ScriptPerfNowTicks;
  ElapsedSec := (NowQpc - gStartQpc) / gQpcFreq;

  { Finish when (Elapsed >= MaxDuration) OR (Elapsed >= MinDuration AND Frames >= MinFrames) }
  if (ElapsedSec >= gMaxDurationSec) or
     ((ElapsedSec >= gMinDurationSec) and (gFrameCount >= gMinFrames)) then
  begin
    gScriptPerfCaptureActive := False;
    gFinalizing := True;
    try
      BuildAndWriteReports(ElapsedSec, '', True);
    finally
      gFinalizing := False;
    end;
  end;
end;

procedure ScriptPerfSetActiveModsProvider(Provider: TScriptPerfGetActiveModsProc);
begin
  gActiveModsProvider := Provider;
end;

function RunScriptPerfTelemetrySelfTest: Boolean;
var
  FakeA, FakeB, FakeC: Pointer;
  Row: Integer;
  PrimaryLabel, DomStage, Summary: AnsiString;
  DomMs, DomPct: Double;
begin
  Result := False;

  { 1. Idle state must have zero activity }
  ScriptPerfCancelCapture;
  if ScriptPerfIsCapturing then Exit;
  if ScriptPerfStatusText <> '' then Exit;

  { 2. Arm capture and verify pointer hash + name deduplication }
  ScriptPerfStartCapture(1.5);
  try
    if not ScriptPerfIsCapturing then Exit;
    if Copy(ScriptPerfStatusText, 1, 5) <> '[REC ' then Exit;

    FakeA := Pointer($100010);
    FakeB := Pointer($100020);
    FakeC := Pointer($100030);

    { Same StateObj hit twice }
    ScriptPerfRecordState(FakeA, 'DoProgress', 'data\scripts\dmscript.global', 12000, True);
    ScriptPerfRecordState(FakeA, 'DoProgress', 'data\scripts\dmscript.global', 18000, True);
    { Different StateObj with same Name+SourceFile must merge into same entry }
    ScriptPerfRecordState(FakeB, 'DoProgress', 'data\scripts\dmscript.global', 10000, False);
    { Distinct script state }
    ScriptPerfRecordState(FakeC, 'AITick', 'data\scripts\lib\ai.script', 5000, False);

    if gEntryCount <> 2 then Exit;
    if gTotalScriptCalls <> 4 then Exit;
    if gTotalJitCalls <> 2 then Exit;
    if gTotalVmCalls <> 2 then Exit;
    if gEntries[0].Calls <> 3 then Exit;
    if gEntries[0].TotalTicks <> 40000 then Exit;
    if gEntries[0].MaxTicks <> 18000 then Exit;
    if gEntries[1].Calls <> 1 then Exit;

    { The fifth distinct row used to be counted again on every occurrence. }
    ScriptPerfBeginAnimAuditFrame;
    for Row := 657 to 661 do
      ScriptPerfRecordSkinnedAnimSample(1, 26, 49, 26, 2, 0, 1, 4, 26, 26, 0, Row, 0, 0, 0);
    ScriptPerfRecordSkinnedAnimSample(2, 26, 49, 26, 2, 0, 1, 4, 26, 26, 0, 661, 0, 0, 0);
    if (gAnimAuditBuckets[0].DistinctPoseRows <> 5) or (gAnimAuditLodCounts[4] <> 6) then Exit;

    { 3. Verify bottleneck classification }
    IdentifyPrimaryBottleneck(
      20.0, 0.5, 1.0, 12.0, 1.5, 0.5, 0.5, 0.5, 0.5, 2.0, 1.0, 0.5,
      1800.0, 'DoProgress', 0.4, PrimaryLabel, DomStage, DomMs, DomPct, Summary
    );
    if PrimaryLabel <> 'Main Render / Draw-Call-bound' then Exit;

    IdentifyPrimaryBottleneck(
      25.0, 0.5, 1.0, 2.0, 1.0, 0.5, 0.5, 0.5, 0.5, 16.0, 2.5, 11.0,
      500.0, 'DoProgress', 8.0, PrimaryLabel, DomStage, DomMs, DomPct, Summary
    );
    if PrimaryLabel <> 'CPU Script-bound (DWS)' then Exit;

    { 4. Verify JSON escaping and locale-invariant formatting }
    if JsonEscape('a"b\c' + #10) <> 'a\"b\\c\n' then Exit;
    if FmtFixed(12.345, 2) <> '12.35' then Exit;
  finally
    { Cancel without touching disk }
    ScriptPerfCancelCapture;
  end;

  if ScriptPerfIsCapturing then Exit;
  Result := True;
end;

{$ELSE}
{------------------------------------------------------------------------------
  Win32 Delphi 7 / Linux Clean Zero-Overhead Stubs
------------------------------------------------------------------------------}

function ScriptPerfIsCapturing: Boolean;
begin
  Result := False;
end;

function ScriptPerfStatusText: AnsiString;
begin
  Result := '';
end;

function ScriptPerfNowTicks: Int64;
begin
  Result := 0;
end;

function ScriptPerfWantsAnimAudit: Boolean;
begin
  Result := False;
end;

procedure ScriptPerfBeginAnimAuditFrame;
begin
end;

procedure ScriptPerfRecordSkinnedAnimSample(
  UniqueID, AnimStart, AnimEnd, CurrentFrame, AnimMode, StatesTag, MoveMode,
  LodLevel, KeyFrame, KeyFollowing, KeyQuantStep, PoseRow: Integer;
  PackedCol0W, PosX, PosZ: Single);
begin
  if (UniqueID = 0) and (AnimStart = 0) and (AnimEnd = 0) and (CurrentFrame = 0) and
     (AnimMode = 0) and (StatesTag = 0) and (MoveMode = 0) and (LodLevel = 0) and
     (KeyFrame = 0) and (KeyFollowing = 0) and (KeyQuantStep = 0) and (PoseRow = 0) and
     (PackedCol0W = 0.0) and (PosX = 0.0) and (PosZ = 0.0) then ;
end;

procedure ScriptPerfEndAnimAuditFrame;
begin
end;

procedure ScriptPerfStartCapture(DurationSec: Double = 1.5);
begin
  if DurationSec < 0.0 then ;
end;

procedure ScriptPerfCancelCapture;
begin
  gScriptPerfCaptureActive := False;
end;

procedure ScriptPerfRecordState(StateObj: Pointer;
  const StateName, SourceFile: AnsiString;
  ElapsedTicks: Int64; UsedJit: Boolean);
begin
  if (StateObj = nil) and (StateName = '') and (SourceFile = '') and
     (ElapsedTicks = 0) and (not UsedJit) then ;
end;

procedure ScriptPerfRecordSimSub(Slot: Integer; ElapsedTicks: Int64; Calls: Int64 = 1);
begin
  if (Slot = 0) and (ElapsedTicks = 0) and (Calls = 0) then ;
end;

procedure ScriptPerfRecordSimTick;
begin
end;

procedure ScriptPerfRecordSimUnitCounters(Units, PrepHit, PrepMiss, TailMt, TailSer: Integer);
begin
  if (Units = 0) and (PrepHit = 0) and (PrepMiss = 0) and (TailMt = 0) and (TailSer = 0) then ;
end;

procedure ScriptPerfRecordSlowJitHelper(KeyPtr: Pointer; const Name: AnsiString;
  IsExternal: Boolean; ElapsedTicks: Int64);
begin
  if (KeyPtr = nil) and (Name = '') and (not IsExternal) and (ElapsedTicks = 0) then ;
end;

function ScriptPerfWantsExtSample: Boolean;
begin
  Result := False;
end;

procedure ScriptPerfRecordMovePrepReject(Reason: Integer);
begin
  if Reason = 0 then ;
end;

procedure ScriptPerfOnFrameEnd(FrameMs: Single;
  SkinnedMeshes: Integer = 0;
  GPUSkinnedMeshes: Integer = 0;
  MeshPoolRenders: Integer = 0;
  MatPoolRenders: Integer = 0;
  ImposterRenders: Integer = 0;
  WaterQuadsRenders: Integer = 0);
begin
  if (FrameMs < 0.0) and (SkinnedMeshes = 0) and (GPUSkinnedMeshes = 0) and
     (MeshPoolRenders = 0) and (MatPoolRenders = 0) and
     (ImposterRenders = 0) and (WaterQuadsRenders = 0) then ;
end;

procedure ScriptPerfRecordGpuInstancerFrame(
  InstancedBatches, InstancedObjects, SkinnedBatches, SkinnedUnits,
  UniquePoses, FallbackCalls: Integer);
begin
  if (InstancedBatches = 0) and (InstancedObjects = 0) and
     (SkinnedBatches = 0) and (SkinnedUnits = 0) and
     (UniquePoses = 0) and (FallbackCalls = 0) then ;
end;

procedure ScriptPerfSetActiveModsProvider(Provider: TScriptPerfGetActiveModsProc);
begin
  if Assigned(Provider) then ;
end;

function RunScriptPerfTelemetrySelfTest: Boolean;
begin
  Result := True;
end;

{$ENDIF}

end.
