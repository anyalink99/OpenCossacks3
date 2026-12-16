unit XScriptHandleTable;

{===============================================================================
  Cossacks 3 Engine Extension: Win64 31-Bit Generational Script Handle Table
  File: src/engine_ext/XScriptHandleTable.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Purpose (Phase 0 of docs/SCRIPT_VM_X64_AUDIT.md):
    Cossacks 3's .script language and all 4,854 XDScript*.pas host callbacks
    pass engine TObject / Pointer instances through 32-bit signed Integer
    handles. On 64-bit Windows (ASLR heap > 4 GiB), truncating a 64-bit
    pointer into a 32-bit Integer causes immediate Access Violations.

    TScriptHandleTable provides a fast, thread-safe bijective registry mapping
    64-bit/32-bit Pointers <-> positive 31-bit generational handles:
      - Bit 31      : Always 0 (strictly positive Int32 in 1 .. $7FFFFFFF)
      - Bits 20..30 : 11-bit generation tag (1 .. 2,047; 0 is never valid)
      - Bits  0..19 : 20-bit slot index (1 .. 1,048,575; 0 is reserved)

  Preserved Cossacks 3 Sentinel Values (NEVER allocated as object handles):
    -  0            : nil / invalid handle
    - -1 .. -4      : GUI layer sentinels (FBottomLayer, FInputLayer,
                      FTopLayer, FProject.GetGuiBaseControl)
    - $8000xxxx     : TGroupHandle packed [playerIdx or $8000, groupIdx or $8000]
                      (bit 31 always 1 -> negative Int32 -> zero collision)

  Algorithmic Complexity & Thread Safety:
    - Handle -> Pointer : O(1) direct array index + generation check
    - Pointer -> Handle : O(1) open-addressed linear-probing hash table with
                          Knuth Algorithm R backward-shift deletion (zero
                          tombstones even after millions of spawns/despawns)
    - Concurrency       : Dynamic Win32/Win64 SRWLOCK (shared concurrent readers,
                          exclusive writers) with automatic TRTLCriticalSection
                          fallback on pre-Vista systems
    - Memory Safety     : Immediate stale-handle rejection on Unregister/Clear
                          and optional TObject type-tag + class verification
                          (replaces FastMM4.DetectClassInstance safely)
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
  SCRIPT_HANDLE_TABLE_VERSION = '1.0.0';

  {$IFDEF CPUX86_64}
  SCRIPT_HANDLE_ARCH = 'x86_64';
  {$ELSE}
  SCRIPT_HANDLE_ARCH = 'i386';
  {$ENDIF}

  { 31-bit generational handle layout (bit 31 is ALWAYS 0 -> Handle > 0) }
  SCRIPT_HANDLE_SLOT_BITS = 20;
  SCRIPT_HANDLE_GEN_BITS  = 11;
  SCRIPT_HANDLE_GEN_SHIFT = 20;
  SCRIPT_HANDLE_SLOT_MASK = LongWord($000FFFFF); { 1,048,575 }
  SCRIPT_HANDLE_GEN_MASK  = LongWord($000007FF); { 2,047 }
  SCRIPT_HANDLE_MAX_SLOTS = LongWord($000FFFFF); { max concurrent live handles }
  SCRIPT_HANDLE_MAX_GEN   = Word($07FF);         { 1..2047; 0 is reserved/invalid }

  SCRIPT_HANDLE_MIN_CAPACITY     = LongWord(64);
  SCRIPT_HANDLE_DEFAULT_CAPACITY = LongWord(4096);

  { Cossacks 3 reserved sentinel values (NEVER allocated by this table) }
  SCRIPT_HANDLE_NIL        = 0;
  SCRIPT_HANDLE_GUI_BOTTOM = -1; { FProject.GetGuiBaseControl.FBottomLayer }
  SCRIPT_HANDLE_GUI_INPUT  = -2; { FProject.GetGuiBaseControl.FInputLayer }
  SCRIPT_HANDLE_GUI_TOP    = -3; { FProject.GetGuiBaseControl.FTopLayer }
  SCRIPT_HANDLE_GUI_ROOT   = -4; { FProject.GetGuiBaseControl }
  SCRIPT_GROUP_HANDLE_MASK = LongWord($80008000); { TGroupHandle packed mask }

  { Per-slot status flags }
  SCRIPT_SLOT_FLAG_ALIVE  = Byte($01);
  SCRIPT_SLOT_FLAG_OBJECT = Byte($02); { Registered via RegisterObject (safe TObject) }

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(Int32)}
  Int32 = LongInt;
      {$IFEND}
      {$IF not Declared(UInt32)}
  UInt32 = LongWord;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = LongInt;
      {$IFEND}
      {$IF not Declared(PtrUInt)}
  PtrUInt = LongWord;
      {$IFEND}
    {$ELSE}
  Int32 = LongInt;
  UInt32 = LongWord;
  PtrInt = LongInt;
  PtrUInt = LongWord;
    {$ENDIF}
  {$ENDIF}

  { Strictly 32-bit signed integer matching Cossacks 3 .script Integer ABI }
  TScriptHandle = Int32;

  { Forward-table slot record (16 bytes on Win64, 12 bytes on Win32) }
  PScriptHandleSlot = ^TScriptHandleSlot;
  TScriptHandleSlot = record
    Ptr: Pointer;
    NextFree: LongWord; { FIFO free-list link when ALIVE = 0; 0 = end }
    Gen: Word;          { 1..2047; incremented on unregister/clear }
    Flags: Byte;        { SCRIPT_SLOT_FLAG_* }
    Tag: Byte;          { Optional user/subsystem tag }
  end;

  { Open-addressed reverse-map bucket (Pointer -> SlotIdx; empty iff SlotIdx = 0) }
  TScriptPtrHashBucket = record
    Key: Pointer;
    SlotIdx: LongWord;
  end;
  TScriptPtrHashBucketArray = array of TScriptPtrHashBucket;

  { Diagnostics & telemetry snapshot (all counters updated under exclusive lock) }
  TScriptHandleTableStats = record
    LiveCount: LongWord;
    PeakLiveCount: LongWord;
    SlotCapacity: LongWord;
    HighWaterSlot: LongWord;
    FreeListCount: LongWord;
    HashCapacity: LongWord;
    TotalRegistrations: Int64;
    TotalUnregistrations: Int64;
    GenerationWraps: Int64;
    RehashCount: Int64;
    UsesSRWLock: Boolean;
  end;

  { Structured output from the built-in 100k self-test & benchmark }
  TScriptHandleBenchmarkResult = record
    ItemCount: LongWord;
    RegisterTotalMs: Double;
    RegisterNsPerOp: Double;
    ReverseLookupTotalMs: Double;
    ReverseLookupNsPerOp: Double;
    ForwardLookupSmallN: LongWord;
    ForwardLookupSmallNsPerOp: Double;
    ForwardLookupLargeNsPerOp: Double;
    ForwardLookupTotalMs: Double;
    UnregisterTotalMs: Double;
    UnregisterNsPerOp: Double;
    StaleRejectTotalMs: Double;
    StaleRejectNsPerOp: Double;
    UsesSRWLock: Boolean;
  end;

  { Windows Vista+ SRWLOCK (single pointer, zero kernel handle allocation) }
  TScriptSRWLock = Pointer;

  TScriptHandleTable = class(TObject)
  private
    FSlots: array of TScriptHandleSlot;
    FSlotCapacity: LongWord;
    FHighWater: LongWord;     { Next never-allocated slot index; starts at 1 }
    FFreeHead: LongWord;      { FIFO free-list head (0 = empty) }
    FFreeTail: LongWord;      { FIFO free-list tail (0 = empty) }
    FFreeListCount: LongWord;

    FHashBuckets: TScriptPtrHashBucketArray;
    FHashCapacity: LongWord;  { Always a power of 2 }

    FLiveCount: LongWord;
    FPeakLiveCount: LongWord;
    FTotalRegistrations: Int64;
    FTotalUnregistrations: Int64;
    FGenerationWraps: Int64;
    FRehashCount: Int64;

    FThreadSafe: Boolean;
    FUseSRWLock: Boolean;
    FOwnerThreadId: DWORD;
    FMultiThreadSeen: LongInt; { -1 = non-threadsafe, 0 = owner zero-lock fast path, 1 = multi-thread locks }
    FOwnerInWrite: LongInt;    { Non-zero during unlocked owner bulk write (Clear/Reserve/Grow) }
    FSRWLock: TScriptSRWLock;
    FCritSec: TRTLCriticalSection;

    function LockReadSlow: Boolean;
    procedure UnlockReadSlow;
    function LockWriteSlow: Boolean;
    procedure UnlockWriteSlow;
    function LockReadFast: Boolean; {$IFDEF FPC}inline;{$ENDIF}
    procedure UnlockReadFast(WasLocked: Boolean); {$IFDEF FPC}inline;{$ENDIF}
    function LockWriteFast: Boolean; {$IFDEF FPC}inline;{$ENDIF}
    procedure UnlockWriteFast(WasLocked: Boolean); {$IFDEF FPC}inline;{$ENDIF}

    function InternalFindBucket(Ptr: Pointer): LongInt;
    procedure InternalInsertHash(Ptr: Pointer; SlotIdx: LongWord);
    procedure InternalDeleteBucket(BucketIdx: LongWord);
    function InternalGrowSlots(MinCapacity: LongWord): Boolean;
    procedure InternalGrowHashTable(MinCapacity: LongWord);
    function InternalRegisterLocked(Ptr: Pointer; ExtraFlags, Tag: Byte): TScriptHandle;
    procedure InternalReleaseSlotLocked(SlotIdx: LongWord);

    function GetLiveCount: LongWord;
    function GetSlotCapacity: LongWord;
  public
    constructor Create(InitialCapacity: LongWord = SCRIPT_HANDLE_DEFAULT_CAPACITY;
      AThreadSafe: Boolean = True);
    destructor Destroy; override;

    { Core O(1) Pointer <-> 31-bit Handle operations }
    function GetOrRegisterHandle(Ptr: Pointer; Tag: Byte = 0): TScriptHandle;
    function FindHandle(Ptr: Pointer): TScriptHandle;
    function ResolveHandle(Handle: TScriptHandle): Pointer;
    function TryResolveHandle(Handle: TScriptHandle; out Ptr: Pointer): Boolean;
    function TryResolveHandleEx(Handle: TScriptHandle; out Ptr: Pointer;
      out Tag: Byte; out IsObject: Boolean): Boolean;
    function IsValidHandle(Handle: TScriptHandle): Boolean;
    function UnregisterPointer(Ptr: Pointer): Boolean;
    function UnregisterHandle(Handle: TScriptHandle): Boolean;

    { Type-safe TObject registration & resolution (replaces FastMM4.DetectClassInstance) }
    function RegisterObject(Obj: TObject; Tag: Byte = 0): TScriptHandle;
    function ResolveObject(Handle: TScriptHandle; ExpectedClass: TClass = nil): TObject;
    function DetectObjectClass(Handle: TScriptHandle): TClass;
    function UnregisterObject(Obj: TObject): Boolean;

    { Maintenance & Diagnostics }
    procedure Clear;
    procedure Reserve(MinCapacity: LongWord);
    function GetStats: TScriptHandleTableStats;

    property LiveCount: LongWord read GetLiveCount;
    property SlotCapacity: LongWord read GetSlotCapacity;
    property ThreadSafe: Boolean read FThreadSafe;
    property UsesSRWLock: Boolean read FUseSRWLock;
  end;

{ Handle classification & encoding/decoding helpers }
function IsObjectHandle(Handle: TScriptHandle): Boolean; {$IFDEF FPC}inline;{$ENDIF}
function IsNullHandle(Handle: TScriptHandle): Boolean; {$IFDEF FPC}inline;{$ENDIF}
function IsSentinelHandle(Handle: TScriptHandle): Boolean; {$IFDEF FPC}inline;{$ENDIF}
function IsGuiLayerSentinel(Handle: TScriptHandle): Boolean; {$IFDEF FPC}inline;{$ENDIF}
function IsGroupHandle(Handle: TScriptHandle): Boolean; {$IFDEF FPC}inline;{$ENDIF}
function ExtractHandleSlot(Handle: TScriptHandle): LongWord; {$IFDEF FPC}inline;{$ENDIF}
function ExtractHandleGeneration(Handle: TScriptHandle): Word; {$IFDEF FPC}inline;{$ENDIF}
function PackScriptHandle(SlotIdx: LongWord; Generation: Word): TScriptHandle; {$IFDEF FPC}inline;{$ENDIF}

{ Process-wide singleton table & convenient wrappers for XDMScript / XDScript* }
var
  gGlobalScriptHandleTable: TScriptHandleTable = nil;

function GlobalScriptHandleTable: TScriptHandleTable; {$IFDEF FPC}inline;{$ENDIF}
function ScriptPtrToHandle(Ptr: Pointer; Tag: Byte = 0): TScriptHandle; {$IFDEF FPC}inline;{$ENDIF}
function ScriptHandleToPtr(Handle: TScriptHandle): Pointer; {$IFDEF FPC}inline;{$ENDIF}
function ScriptObjToHandle(Obj: TObject; Tag: Byte = 0): TScriptHandle; {$IFDEF FPC}inline;{$ENDIF}
function ScriptHandleToObj(Handle: TScriptHandle; ExpectedClass: TClass = nil): TObject; {$IFDEF FPC}inline;{$ENDIF}
function ScriptDetectClass(Handle: TScriptHandle): TClass;
function ScriptUnregisterPtr(Ptr: Pointer): Boolean;
function ScriptUnregisterObj(Obj: TObject): Boolean;
function ScriptUnregisterHandle(Handle: TScriptHandle): Boolean;

{ Built-in self-test + 100,000-handle O(1) throughput benchmark }
function RunScriptHandleTableSelfTest(out SummaryReport: string): Boolean; overload;
function RunScriptHandleTableSelfTest(out SummaryReport: string;
  out BenchResult: TScriptHandleBenchmarkResult): Boolean; overload;

implementation

type
  TInitializeSRWLockProc       = procedure(var SRWLock: TScriptSRWLock); stdcall;
  TAcquireSRWLockExclusiveProc = procedure(var SRWLock: TScriptSRWLock); stdcall;
  TReleaseSRWLockExclusiveProc = procedure(var SRWLock: TScriptSRWLock); stdcall;
  TAcquireSRWLockSharedProc    = procedure(var SRWLock: TScriptSRWLock); stdcall;
  TReleaseSRWLockSharedProc    = procedure(var SRWLock: TScriptSRWLock); stdcall;

  { Test classes for type-safe ResolveObject & DetectObjectClass verification }
  TTestScriptEntity = class(TObject)
  public
    EntityId: Integer;
  end;

  TTestScriptUnit = class(TTestScriptEntity)
  public
    Health: Integer;
  end;

  TTestScriptGui = class(TObject)
  public
    LayerId: Integer;
  end;

  PStressWorkerCtx = ^TStressWorkerCtx;
  TStressWorkerCtx = record
    Table: TScriptHandleTable;
    ThreadIndex: LongWord;
    OpsPerThread: LongWord;
    SharedPtrs: ^Pointer;
    SharedHandles: ^TScriptHandle;
    SharedCount: LongWord;
    Errors: LongWord;
  end;

  {$IFDEF FPC}
  TWorkerThreadId = TThreadID;
  {$ELSE}
  TWorkerThreadId = LongWord;
  {$ENDIF}

const
  cCRLF = #13#10;
  cMaxHashCapacity = LongWord($00400000); { 4,194,304 buckets (max 25% load at 1M slots) }
  cMinHashCapacity = LongWord(128);

var
  gSRWResolved: Boolean = False;
  gSRWAvailable: Boolean = False;
  gInitSRWLock: TInitializeSRWLockProc = nil;
  gAcquireSRWExclusive: TAcquireSRWLockExclusiveProc = nil;
  gReleaseSRWExclusive: TReleaseSRWLockExclusiveProc = nil;
  gAcquireSRWShared: TAcquireSRWLockSharedProc = nil;
  gReleaseSRWShared: TReleaseSRWLockSharedProc = nil;

{===============================================================================
  Fast current thread ID lookup (Win64 TEB gs:[0x48] without kernel32 call)
===============================================================================}

{$IFDEF CPUX86_64}
{$IFDEF FPC}
function FastCurrentThreadId: DWORD; assembler; nostackframe;
asm
  movl %gs:72, %eax
end;
{$ELSE}
function FastCurrentThreadId: DWORD;
begin
  Result := GetCurrentThreadId;
end;
{$ENDIF}
{$ELSE}
function FastCurrentThreadId: DWORD;
begin
  Result := GetCurrentThreadId;
end;
{$ENDIF}

{ Out-of-line exception-safe class check so ResolveObject stays register-allocated }
function SafeCheckObjectClass(RawPtr: Pointer; ExpectedClass: TClass): TObject;
begin
  try
    if PPointer(RawPtr)^ = Pointer(ExpectedClass) then
      Result := TObject(RawPtr)
    else if TObject(RawPtr) is ExpectedClass then
      Result := TObject(RawPtr)
    else
      Result := nil;
  except
    Result := nil;
  end;
end;

{===============================================================================
  Dynamic kernel32 SRWLOCK resolution (zero load-time import dependency)
===============================================================================}

procedure ResolveSRWLockAPIs;
var
  HMod: HMODULE;
begin
  if gSRWResolved then
    Exit;
  gSRWResolved := True;
  gSRWAvailable := False;

  HMod := GetModuleHandleA('kernel32.dll');
  if HMod = 0 then
    Exit;

  @gInitSRWLock         := GetProcAddress(HMod, 'InitializeSRWLock');
  @gAcquireSRWExclusive := GetProcAddress(HMod, 'AcquireSRWLockExclusive');
  @gReleaseSRWExclusive := GetProcAddress(HMod, 'ReleaseSRWLockExclusive');
  @gAcquireSRWShared    := GetProcAddress(HMod, 'AcquireSRWLockShared');
  @gReleaseSRWShared    := GetProcAddress(HMod, 'ReleaseSRWLockShared');

  if Assigned(gInitSRWLock) and
     Assigned(gAcquireSRWExclusive) and
     Assigned(gReleaseSRWExclusive) and
     Assigned(gAcquireSRWShared) and
     Assigned(gReleaseSRWShared) then
    gSRWAvailable := True;
end;

{===============================================================================
  Fast pointer hashing & power-of-two sizing utilities
===============================================================================}

function HashPointer(P: Pointer): LongWord; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF CPUX86_64}
var
  X: QWord;
begin
  { SplitMix64 finalizer: full avalanche across all 64 address bits }
  X := QWord(PtrUInt(P));
  X := (X xor (X shr 30)) * QWord($BF58476D1CE4E5B9);
  X := (X xor (X shr 27)) * QWord($94D049BB133111EB);
  X := X xor (X shr 31);
  Result := LongWord(X);
end;
{$ELSE}
var
  X: LongWord;
begin
  { Thomas Mueller 32-bit bijective hash: full avalanche on aligned heap ptrs }
  X := LongWord(PtrUInt(P));
  X := (X xor (X shr 16)) * LongWord($045D9F3B);
  X := (X xor (X shr 16)) * LongWord($045D9F3B);
  X := X xor (X shr 16);
  Result := X;
end;
{$ENDIF}

function NextPowerOfTwo(Value, MinValue, MaxValue: LongWord): LongWord;
begin
  if Value <= MinValue then
  begin
    Result := MinValue;
    Exit;
  end;
  if Value >= MaxValue then
  begin
    Result := MaxValue;
    Exit;
  end;
  Result := MinValue;
  while Result < Value do
    Result := Result shl 1;
  if Result > MaxValue then
    Result := MaxValue;
end;

{===============================================================================
  Handle Classification & Encoding / Decoding Helpers
===============================================================================}

function IsObjectHandle(Handle: TScriptHandle): Boolean;
begin
  Result := Handle > 0;
end;

function IsNullHandle(Handle: TScriptHandle): Boolean;
begin
  Result := Handle = SCRIPT_HANDLE_NIL;
end;

function IsSentinelHandle(Handle: TScriptHandle): Boolean;
begin
  Result := Handle < 0;
end;

function IsGuiLayerSentinel(Handle: TScriptHandle): Boolean;
begin
  Result := (Handle <= SCRIPT_HANDLE_GUI_BOTTOM) and
            (Handle >= SCRIPT_HANDLE_GUI_ROOT);
end;

function IsGroupHandle(Handle: TScriptHandle): Boolean;
begin
  Result := (LongWord(Handle) and SCRIPT_GROUP_HANDLE_MASK) = SCRIPT_GROUP_HANDLE_MASK;
end;

function ExtractHandleSlot(Handle: TScriptHandle): LongWord;
begin
  if Handle <= 0 then
    Result := 0
  else
    Result := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
end;

function ExtractHandleGeneration(Handle: TScriptHandle): Word;
begin
  if Handle <= 0 then
    Result := 0
  else
    Result := Word((LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT) and SCRIPT_HANDLE_GEN_MASK);
end;

function PackScriptHandle(SlotIdx: LongWord; Generation: Word): TScriptHandle;
begin
  if (SlotIdx = 0) or (SlotIdx > SCRIPT_HANDLE_MAX_SLOTS) or
     (Generation = 0) or (Generation > SCRIPT_HANDLE_MAX_GEN) then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;
  { Bit 31 is guaranteed 0 because Generation <= $7FF (11 bits) and SlotIdx <= $FFFFF (20 bits) }
  Result := TScriptHandle((LongWord(Generation) shl SCRIPT_HANDLE_GEN_SHIFT) or SlotIdx);
end;

{===============================================================================
  TScriptHandleTable
===============================================================================}

constructor TScriptHandleTable.Create(InitialCapacity: LongWord;
  AThreadSafe: Boolean);
var
  MaxSlotArr: LongWord;
  Cap: LongWord;
  HashCap: LongWord;
begin
  inherited Create;
  ResolveSRWLockAPIs;

  FThreadSafe := AThreadSafe;
  FUseSRWLock := AThreadSafe and gSRWAvailable;
  FOwnerThreadId := GetCurrentThreadId;
  if FThreadSafe then
    FMultiThreadSeen := 0
  else
    FMultiThreadSeen := -1;
  FOwnerInWrite := 0;
  FSRWLock := nil;
  if FThreadSafe then
  begin
    if FUseSRWLock then
      gInitSRWLock(FSRWLock)
    else
      InitializeCriticalSection(FCritSec);
  end;

  MaxSlotArr := SCRIPT_HANDLE_MAX_SLOTS + 1; { 1,048,576 entries: indices 0..1,048,575 }
  if InitialCapacity < SCRIPT_HANDLE_MIN_CAPACITY then
    InitialCapacity := SCRIPT_HANDLE_MIN_CAPACITY;
  if InitialCapacity > SCRIPT_HANDLE_MAX_SLOTS then
    InitialCapacity := SCRIPT_HANDLE_MAX_SLOTS;

  Cap := NextPowerOfTwo(InitialCapacity + 1, SCRIPT_HANDLE_MIN_CAPACITY, MaxSlotArr);
  HashCap := NextPowerOfTwo(Cap * 2, cMinHashCapacity, cMaxHashCapacity);

  SetLength(FSlots, Cap);
  FSlotCapacity := Cap;
  FHighWater := 1; { Slot 0 is permanently reserved }
  FFreeHead := 0;
  FFreeTail := 0;
  FFreeListCount := 0;

  SetLength(FHashBuckets, HashCap);
  FHashCapacity := HashCap;

  FLiveCount := 0;
  FPeakLiveCount := 0;
  FTotalRegistrations := 0;
  FTotalUnregistrations := 0;
  FGenerationWraps := 0;
  FRehashCount := 0;
end;

destructor TScriptHandleTable.Destroy;
begin
  FSlots := nil;
  FHashBuckets := nil;
  if FThreadSafe and (not FUseSRWLock) then
    DeleteCriticalSection(FCritSec);
  inherited Destroy;
end;

function TScriptHandleTable.LockReadSlow: Boolean;
begin
  if not FThreadSafe then
  begin
    Result := False;
    Exit;
  end;
  if FMultiThreadSeen = 0 then
  begin
    if InterlockedCompareExchange(FMultiThreadSeen, 1, 0) = 0 then
    begin
      while FOwnerInWrite <> 0 do
        Sleep(0);
      Sleep(1);
    end;
  end;
  if FUseSRWLock then
    gAcquireSRWShared(FSRWLock)
  else
    EnterCriticalSection(FCritSec);
  Result := True;
end;

procedure TScriptHandleTable.UnlockReadSlow;
begin
  if FUseSRWLock then
    gReleaseSRWShared(FSRWLock)
  else
    LeaveCriticalSection(FCritSec);
end;

function TScriptHandleTable.LockWriteSlow: Boolean;
begin
  if not FThreadSafe then
  begin
    Result := False;
    Exit;
  end;
  if FMultiThreadSeen = 0 then
  begin
    if InterlockedCompareExchange(FMultiThreadSeen, 1, 0) = 0 then
    begin
      while FOwnerInWrite <> 0 do
        Sleep(0);
      Sleep(1);
    end;
  end;
  if FUseSRWLock then
    gAcquireSRWExclusive(FSRWLock)
  else
    EnterCriticalSection(FCritSec);
  Result := True;
end;

procedure TScriptHandleTable.UnlockWriteSlow;
begin
  if FUseSRWLock then
    gReleaseSRWExclusive(FSRWLock)
  else
    LeaveCriticalSection(FCritSec);
end;

function TScriptHandleTable.LockReadFast: Boolean;
begin
  if (FMultiThreadSeen = 0) and (FastCurrentThreadId = FOwnerThreadId) then
    Result := False
  else
    Result := LockReadSlow;
end;

procedure TScriptHandleTable.UnlockReadFast(WasLocked: Boolean);
begin
  if WasLocked then
    UnlockReadSlow;
end;

function TScriptHandleTable.LockWriteFast: Boolean;
begin
  if (FMultiThreadSeen = 0) and (FastCurrentThreadId = FOwnerThreadId) then
    Result := False
  else
    Result := LockWriteSlow;
end;

procedure TScriptHandleTable.UnlockWriteFast(WasLocked: Boolean);
begin
  if WasLocked then
    UnlockWriteSlow;
end;

function TScriptHandleTable.InternalFindBucket(Ptr: Pointer): LongInt;
var
  Mask: LongWord;
  Idx: LongWord;
  SlotIdx: LongWord;
begin
  Mask := FHashCapacity - 1;
  Idx := HashPointer(Ptr) and Mask;
  while True do
  begin
    SlotIdx := FHashBuckets[Idx].SlotIdx;
    if SlotIdx = 0 then
    begin
      Result := -1;
      Exit;
    end;
    if FHashBuckets[Idx].Key = Ptr then
    begin
      Result := LongInt(Idx);
      Exit;
    end;
    Idx := (Idx + 1) and Mask;
  end;
end;

procedure TScriptHandleTable.InternalInsertHash(Ptr: Pointer; SlotIdx: LongWord);
var
  Mask: LongWord;
  Idx: LongWord;
begin
  Mask := FHashCapacity - 1;
  Idx := HashPointer(Ptr) and Mask;
  while FHashBuckets[Idx].SlotIdx <> 0 do
    Idx := (Idx + 1) and Mask;
  FHashBuckets[Idx].Key := Ptr;
  FHashBuckets[Idx].SlotIdx := SlotIdx;
end;

procedure TScriptHandleTable.InternalDeleteBucket(BucketIdx: LongWord);
var
  Mask: LongWord;
  Hole: LongWord;
  Curr: LongWord;
  Home: LongWord;
begin
  { Knuth Algorithm R (backward-shift deletion for linear probing).
    Maintains zero tombstones forever so probe lengths stay O(1). }
  Mask := FHashCapacity - 1;
  Hole := BucketIdx;
  Curr := (Hole + 1) and Mask;
  while FHashBuckets[Curr].SlotIdx <> 0 do
  begin
    Home := HashPointer(FHashBuckets[Curr].Key) and Mask;
    if (LongWord(Hole - Home) and Mask) < (LongWord(Curr - Home) and Mask) then
    begin
      FHashBuckets[Hole] := FHashBuckets[Curr];
      Hole := Curr;
    end;
    Curr := (Curr + 1) and Mask;
  end;
  FHashBuckets[Hole].Key := nil;
  FHashBuckets[Hole].SlotIdx := 0;
end;

function TScriptHandleTable.InternalGrowSlots(MinCapacity: LongWord): Boolean;
var
  MaxSlotArr: LongWord;
  NewCap: LongWord;
begin
  MaxSlotArr := SCRIPT_HANDLE_MAX_SLOTS + 1;
  if FSlotCapacity >= MaxSlotArr then
  begin
    Result := False;
    Exit;
  end;

  if MinCapacity <= FSlotCapacity then
    NewCap := FSlotCapacity * 2
  else
    NewCap := NextPowerOfTwo(MinCapacity, SCRIPT_HANDLE_MIN_CAPACITY, MaxSlotArr);

  if NewCap > MaxSlotArr then
    NewCap := MaxSlotArr;

  SetLength(FSlots, NewCap);
  FSlotCapacity := NewCap;
  Result := True;
end;

procedure TScriptHandleTable.InternalGrowHashTable(MinCapacity: LongWord);
var
  NewCap: LongWord;
  NewMask: LongWord;
  NewBuckets: TScriptPtrHashBucketArray;
  I: LongWord;
  Idx: LongWord;
  SlotIdx: LongWord;
  KeyPtr: Pointer;
begin
  if MinCapacity <= FHashCapacity then
    NewCap := FHashCapacity * 2
  else
    NewCap := NextPowerOfTwo(MinCapacity, cMinHashCapacity, cMaxHashCapacity);

  if NewCap > cMaxHashCapacity then
    NewCap := cMaxHashCapacity;
  if NewCap <= FHashCapacity then
    Exit;

  SetLength(NewBuckets, NewCap);
  NewMask := NewCap - 1;

  if FHashCapacity > 0 then
  begin
    for I := 0 to FHashCapacity - 1 do
    begin
      SlotIdx := FHashBuckets[I].SlotIdx;
      if SlotIdx <> 0 then
      begin
        KeyPtr := FHashBuckets[I].Key;
        Idx := HashPointer(KeyPtr) and NewMask;
        while NewBuckets[Idx].SlotIdx <> 0 do
          Idx := (Idx + 1) and NewMask;
        NewBuckets[Idx].Key := KeyPtr;
        NewBuckets[Idx].SlotIdx := SlotIdx;
      end;
    end;
  end;

  FHashBuckets := NewBuckets;
  FHashCapacity := NewCap;
  Inc(FRehashCount);
end;

function TScriptHandleTable.InternalRegisterLocked(Ptr: Pointer;
  ExtraFlags, Tag: Byte): TScriptHandle;
var
  BucketIdx: LongInt;
  SlotIdx: LongWord;
begin
  if Ptr = nil then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;

  { 1. Reverse-map check: preserve strict Pointer <-> Handle bijection }
  BucketIdx := InternalFindBucket(Ptr);
  if BucketIdx >= 0 then
  begin
    SlotIdx := FHashBuckets[LongWord(BucketIdx)].SlotIdx;
    if ExtraFlags <> 0 then
      FSlots[SlotIdx].Flags := FSlots[SlotIdx].Flags or ExtraFlags;
    if (Tag <> 0) and (FSlots[SlotIdx].Tag = 0) then
      FSlots[SlotIdx].Tag := Tag;
    Result := PackScriptHandle(SlotIdx, FSlots[SlotIdx].Gen);
    Exit;
  end;

  { 2. Enforce 20-bit slot ceiling (1,048,575 concurrent live handles) }
  if FLiveCount >= SCRIPT_HANDLE_MAX_SLOTS then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;

  { 3. Keep reverse hash table load factor <= 62.5% (avg ~1.3 probes) }
  if (FLiveCount + 1) * 8 >= FHashCapacity * 5 then
    InternalGrowHashTable(FHashCapacity * 2);

  { 4. Obtain slot from FIFO free list (maximizes reuse distance) or bump high-water }
  if FFreeHead <> 0 then
  begin
    SlotIdx := FFreeHead;
    FFreeHead := FSlots[SlotIdx].NextFree;
    if FFreeHead = 0 then
      FFreeTail := 0;
    FSlots[SlotIdx].NextFree := 0;
    Dec(FFreeListCount);
    { Gen was already bumped to 1..2047 upon unregister }
  end
  else
  begin
    if FHighWater >= FSlotCapacity then
    begin
      if not InternalGrowSlots(FSlotCapacity * 2) then
      begin
        Result := SCRIPT_HANDLE_NIL;
        Exit;
      end;
    end;
    SlotIdx := FHighWater;
    Inc(FHighWater);
    FSlots[SlotIdx].Gen := 1;
  end;

  FSlots[SlotIdx].Ptr := Ptr;
  FSlots[SlotIdx].NextFree := 0;
  FSlots[SlotIdx].Flags := SCRIPT_SLOT_FLAG_ALIVE or ExtraFlags;
  FSlots[SlotIdx].Tag := Tag;

  InternalInsertHash(Ptr, SlotIdx);

  Inc(FLiveCount);
  if FLiveCount > FPeakLiveCount then
    FPeakLiveCount := FLiveCount;
  Inc(FTotalRegistrations);

  Result := PackScriptHandle(SlotIdx, FSlots[SlotIdx].Gen);
end;

procedure TScriptHandleTable.InternalReleaseSlotLocked(SlotIdx: LongWord);
begin
  FSlots[SlotIdx].Ptr := nil;
  FSlots[SlotIdx].Flags := 0;
  FSlots[SlotIdx].Tag := 0;

  { Bump generation immediately so any stale copy of the old handle fails
    even before this slot is ever reused; wrap 2047 -> 1 (0 is never valid). }
  if FSlots[SlotIdx].Gen >= SCRIPT_HANDLE_MAX_GEN then
  begin
    FSlots[SlotIdx].Gen := 1;
    Inc(FGenerationWraps);
  end
  else
    Inc(FSlots[SlotIdx].Gen);

  { Append to FIFO free-list tail }
  FSlots[SlotIdx].NextFree := 0;
  if FFreeTail <> 0 then
    FSlots[FFreeTail].NextFree := SlotIdx
  else
    FFreeHead := SlotIdx;
  FFreeTail := SlotIdx;
  Inc(FFreeListCount);

  Dec(FLiveCount);
  Inc(FTotalUnregistrations);
end;

function TScriptHandleTable.GetOrRegisterHandle(Ptr: Pointer;
  Tag: Byte): TScriptHandle;
var
  WasLocked: Boolean;
  BucketIdx: LongInt;
  SlotIdx: LongWord;
begin
  if Ptr = nil then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;
  { Multi-threaded read-first fast path: avoid exclusive lock when already present }
  if FMultiThreadSeen > 0 then
  begin
    WasLocked := LockReadFast;
    BucketIdx := InternalFindBucket(Ptr);
    if BucketIdx >= 0 then
    begin
      SlotIdx := FHashBuckets[LongWord(BucketIdx)].SlotIdx;
      if (Tag = 0) or (FSlots[SlotIdx].Tag <> 0) then
      begin
        Result := PackScriptHandle(SlotIdx, FSlots[SlotIdx].Gen);
        UnlockReadFast(WasLocked);
        Exit;
      end;
    end;
    UnlockReadFast(WasLocked);
  end;

  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  Result := InternalRegisterLocked(Ptr, 0, Tag);
  if not WasLocked then
    FOwnerInWrite := 0
  else
    UnlockWriteSlow;
end;

function TScriptHandleTable.FindHandle(Ptr: Pointer): TScriptHandle;
var
  BucketIdx: LongInt;
  SlotIdx: LongWord;
  WasLocked: Boolean;
begin
  if Ptr = nil then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;
  WasLocked := LockReadFast;
  BucketIdx := InternalFindBucket(Ptr);
  if BucketIdx >= 0 then
  begin
    SlotIdx := FHashBuckets[LongWord(BucketIdx)].SlotIdx;
    Result := PackScriptHandle(SlotIdx, FSlots[SlotIdx].Gen);
  end
  else
    Result := SCRIPT_HANDLE_NIL;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.ResolveHandle(Handle: TScriptHandle): Pointer;
var
  SlotIdx: LongWord;
  Gen: Word;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  { Fast-path sentinel rejection: 0 (nil), -1..-4 (GUI layers), $8000xxxx (TGroupHandle) }
  if Handle <= 0 then
  begin
    Result := nil;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  { Pure read-only lookup: zero locks on owner thread while single-threaded }
  WasLocked := LockReadFast;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    if ((Slot^.Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0) and (Slot^.Gen = Gen) then
      Result := Slot^.Ptr
    else
      Result := nil;
  end
  else
    Result := nil;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.TryResolveHandle(Handle: TScriptHandle;
  out Ptr: Pointer): Boolean;
var
  SlotIdx: LongWord;
  Gen: Word;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  Ptr := nil;
  if Handle <= 0 then
  begin
    Result := False;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  WasLocked := LockReadFast;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    if ((Slot^.Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0) and (Slot^.Gen = Gen) then
    begin
      Ptr := Slot^.Ptr;
      Result := True;
    end
    else
      Result := False;
  end
  else
    Result := False;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.TryResolveHandleEx(Handle: TScriptHandle;
  out Ptr: Pointer; out Tag: Byte; out IsObject: Boolean): Boolean;
var
  SlotIdx: LongWord;
  Gen: Word;
  Flags: Byte;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  Ptr := nil;
  Tag := 0;
  IsObject := False;
  if Handle <= 0 then
  begin
    Result := False;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  WasLocked := LockReadFast;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    Flags := Slot^.Flags;
    if ((Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0) and (Slot^.Gen = Gen) then
    begin
      Ptr := Slot^.Ptr;
      Tag := Slot^.Tag;
      IsObject := (Flags and SCRIPT_SLOT_FLAG_OBJECT) <> 0;
      Result := True;
    end
    else
      Result := False;
  end
  else
    Result := False;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.IsValidHandle(Handle: TScriptHandle): Boolean;
var
  SlotIdx: LongWord;
  Gen: Word;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  if Handle <= 0 then
  begin
    Result := False;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  WasLocked := LockReadFast;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    Result := ((Slot^.Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0) and (Slot^.Gen = Gen);
  end
  else
    Result := False;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.UnregisterPointer(Ptr: Pointer): Boolean;
var
  BucketIdx: LongInt;
  SlotIdx: LongWord;
  WasLocked: Boolean;
begin
  if Ptr = nil then
  begin
    Result := False;
    Exit;
  end;

  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  BucketIdx := InternalFindBucket(Ptr);
  if BucketIdx >= 0 then
  begin
    SlotIdx := FHashBuckets[LongWord(BucketIdx)].SlotIdx;
    InternalDeleteBucket(LongWord(BucketIdx));
    InternalReleaseSlotLocked(SlotIdx);
    Result := True;
  end
  else
    Result := False;
  if not WasLocked then
    FOwnerInWrite := 0
  else
    UnlockWriteSlow;
end;

function TScriptHandleTable.UnregisterHandle(Handle: TScriptHandle): Boolean;
var
  SlotIdx: LongWord;
  Gen: Word;
  Ptr: Pointer;
  BucketIdx: LongInt;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  if Handle <= 0 then
  begin
    Result := False;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    if ((Slot^.Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0) and (Slot^.Gen = Gen) then
    begin
      Ptr := Slot^.Ptr;
      BucketIdx := InternalFindBucket(Ptr);
      if BucketIdx >= 0 then
        InternalDeleteBucket(LongWord(BucketIdx));
      InternalReleaseSlotLocked(SlotIdx);
      Result := True;
    end
    else
      Result := False;
  end
  else
    { Stale or invalid handle: reject safely without corrupting newer generation }
    Result := False;
  if not WasLocked then
    FOwnerInWrite := 0
  else
    UnlockWriteSlow;
end;

function TScriptHandleTable.RegisterObject(Obj: TObject;
  Tag: Byte): TScriptHandle;
var
  WasLocked: Boolean;
  BucketIdx: LongInt;
  SlotIdx: LongWord;
  Slot: PScriptHandleSlot;
begin
  if Obj = nil then
  begin
    Result := SCRIPT_HANDLE_NIL;
    Exit;
  end;
  { Multi-threaded read-first fast path: avoid exclusive lock when already registered as object }
  if FMultiThreadSeen > 0 then
  begin
    WasLocked := LockReadFast;
    BucketIdx := InternalFindBucket(Pointer(Obj));
    if BucketIdx >= 0 then
    begin
      SlotIdx := FHashBuckets[LongWord(BucketIdx)].SlotIdx;
      Slot := @FSlots[SlotIdx];
      if ((Slot^.Flags and SCRIPT_SLOT_FLAG_OBJECT) <> 0) and
         ((Tag = 0) or (Slot^.Tag <> 0)) then
      begin
        Result := PackScriptHandle(SlotIdx, Slot^.Gen);
        UnlockReadFast(WasLocked);
        Exit;
      end;
    end;
    UnlockReadFast(WasLocked);
  end;

  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  Result := InternalRegisterLocked(Pointer(Obj), SCRIPT_SLOT_FLAG_OBJECT, Tag);
  if not WasLocked then
    FOwnerInWrite := 0
  else
    UnlockWriteSlow;
end;

function TScriptHandleTable.ResolveObject(Handle: TScriptHandle;
  ExpectedClass: TClass): TObject;
var
  SlotIdx: LongWord;
  Gen: Word;
  RawPtr: Pointer;
  Slot: PScriptHandleSlot;
  WasLocked: Boolean;
begin
  if Handle <= 0 then
  begin
    Result := nil;
    Exit;
  end;

  SlotIdx := LongWord(Handle) and SCRIPT_HANDLE_SLOT_MASK;
  Gen := Word(LongWord(Handle) shr SCRIPT_HANDLE_GEN_SHIFT);

  RawPtr := nil;
  WasLocked := LockReadFast;
  if SlotIdx < FSlotCapacity then
  begin
    Slot := @FSlots[SlotIdx];
    if ((Slot^.Flags and (SCRIPT_SLOT_FLAG_ALIVE or SCRIPT_SLOT_FLAG_OBJECT)) =
        (SCRIPT_SLOT_FLAG_ALIVE or SCRIPT_SLOT_FLAG_OBJECT)) and
       (Slot^.Gen = Gen) then
      RawPtr := Slot^.Ptr;
  end;
  UnlockReadFast(WasLocked);

  if RawPtr = nil then
  begin
    Result := nil;
    Exit;
  end;

  if ExpectedClass = nil then
  begin
    Result := TObject(RawPtr);
    Exit;
  end;

  { Perform exception-safe class check in out-of-line helper so this fast path stays register-allocated }
  Result := SafeCheckObjectClass(RawPtr, ExpectedClass);
end;

function TScriptHandleTable.DetectObjectClass(Handle: TScriptHandle): TClass;
var
  Obj: TObject;
begin
  Obj := ResolveObject(Handle, nil);
  if Obj = nil then
  begin
    Result := nil;
    Exit;
  end;
  try
    Result := Obj.ClassType;
  except
    Result := nil;
  end;
end;

function TScriptHandleTable.UnregisterObject(Obj: TObject): Boolean;
begin
  Result := UnregisterPointer(Pointer(Obj));
end;

procedure TScriptHandleTable.Clear;
var
  SlotIdx: LongWord;
  WasLocked: Boolean;
begin
  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  try
    if FHashCapacity > 0 then
      FillChar(FHashBuckets[0], FHashCapacity * SizeOf(TScriptPtrHashBucket), 0);

    FFreeHead := 0;
    FFreeTail := 0;
    FFreeListCount := 0;

    { Bump generations on all previously live slots and rebuild free list so
      zero pre-Clear handles can collide with post-Clear registrations. }
    if FHighWater > 1 then
    begin
      for SlotIdx := 1 to FHighWater - 1 do
      begin
        if (FSlots[SlotIdx].Flags and SCRIPT_SLOT_FLAG_ALIVE) <> 0 then
        begin
          FSlots[SlotIdx].Ptr := nil;
          FSlots[SlotIdx].Flags := 0;
          FSlots[SlotIdx].Tag := 0;
          if FSlots[SlotIdx].Gen >= SCRIPT_HANDLE_MAX_GEN then
          begin
            FSlots[SlotIdx].Gen := 1;
            Inc(FGenerationWraps);
          end
          else
            Inc(FSlots[SlotIdx].Gen);
          Inc(FTotalUnregistrations);
        end;
        FSlots[SlotIdx].NextFree := 0;
        if FFreeTail <> 0 then
          FSlots[FFreeTail].NextFree := SlotIdx
        else
          FFreeHead := SlotIdx;
        FFreeTail := SlotIdx;
        Inc(FFreeListCount);
      end;
    end;

    FLiveCount := 0;
  finally
    if not WasLocked then
      FOwnerInWrite := 0
    else
      UnlockWriteSlow;
  end;
end;

procedure TScriptHandleTable.Reserve(MinCapacity: LongWord);
var
  NeedSlots: LongWord;
  NeedHash: LongWord;
  WasLocked: Boolean;
begin
  if MinCapacity = 0 then
    Exit;
  if MinCapacity > SCRIPT_HANDLE_MAX_SLOTS then
    MinCapacity := SCRIPT_HANDLE_MAX_SLOTS;

  WasLocked := LockWriteFast;
  if not WasLocked then
    FOwnerInWrite := 1;
  try
    NeedSlots := MinCapacity + 1;
    if NeedSlots > FSlotCapacity then
      InternalGrowSlots(NeedSlots);

    NeedHash := MinCapacity * 2;
    if NeedHash > FHashCapacity then
      InternalGrowHashTable(NeedHash);
  finally
    if not WasLocked then
      FOwnerInWrite := 0
    else
      UnlockWriteSlow;
  end;
end;

function TScriptHandleTable.GetLiveCount: LongWord;
var
  WasLocked: Boolean;
begin
  WasLocked := LockReadFast;
  Result := FLiveCount;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.GetSlotCapacity: LongWord;
var
  WasLocked: Boolean;
begin
  WasLocked := LockReadFast;
  Result := FSlotCapacity;
  UnlockReadFast(WasLocked);
end;

function TScriptHandleTable.GetStats: TScriptHandleTableStats;
var
  WasLocked: Boolean;
begin
  WasLocked := LockReadFast;
  Result.LiveCount            := FLiveCount;
  Result.PeakLiveCount        := FPeakLiveCount;
  Result.SlotCapacity         := FSlotCapacity;
  Result.HighWaterSlot        := FHighWater;
  Result.FreeListCount        := FFreeListCount;
  Result.HashCapacity         := FHashCapacity;
  Result.TotalRegistrations   := FTotalRegistrations;
  Result.TotalUnregistrations := FTotalUnregistrations;
  Result.GenerationWraps      := FGenerationWraps;
  Result.RehashCount          := FRehashCount;
  Result.UsesSRWLock          := FUseSRWLock;
  UnlockReadFast(WasLocked);
end;

{===============================================================================
  Global Singleton & Convenience Wrappers
===============================================================================}

function GlobalScriptHandleTable: TScriptHandleTable;
begin
  Result := gGlobalScriptHandleTable;
end;

function ScriptPtrToHandle(Ptr: Pointer; Tag: Byte): TScriptHandle;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.GetOrRegisterHandle(Ptr, Tag)
  else
    Result := SCRIPT_HANDLE_NIL;
end;

function ScriptHandleToPtr(Handle: TScriptHandle): Pointer;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.ResolveHandle(Handle)
  else
    Result := nil;
end;

function ScriptObjToHandle(Obj: TObject; Tag: Byte): TScriptHandle;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.RegisterObject(Obj, Tag)
  else
    Result := SCRIPT_HANDLE_NIL;
end;

function ScriptHandleToObj(Handle: TScriptHandle;
  ExpectedClass: TClass): TObject;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.ResolveObject(Handle, ExpectedClass)
  else
    Result := nil;
end;

function ScriptDetectClass(Handle: TScriptHandle): TClass;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.DetectObjectClass(Handle)
  else
    Result := nil;
end;

function ScriptUnregisterPtr(Ptr: Pointer): Boolean;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.UnregisterPointer(Ptr)
  else
    Result := False;
end;

function ScriptUnregisterObj(Obj: TObject): Boolean;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.UnregisterObject(Obj)
  else
    Result := False;
end;

function ScriptUnregisterHandle(Handle: TScriptHandle): Boolean;
begin
  if gGlobalScriptHandleTable <> nil then
    Result := gGlobalScriptHandleTable.UnregisterHandle(Handle)
  else
    Result := False;
end;

{===============================================================================
  Built-In Self-Test & 100,000-Handle Throughput Benchmark
===============================================================================}

function FormatFloat2(Value: Double): string;
var
  Scaled: Int64;
  WholePart: Int64;
  FracPart: Int64;
begin
  if Value < 0 then
    Value := 0;
  Scaled := Round(Value * 100.0);
  WholePart := Scaled div 100;
  FracPart := Scaled mod 100;
  if FracPart < 10 then
    Result := IntToStr(WholePart) + '.0' + IntToStr(FracPart)
  else
    Result := IntToStr(WholePart) + '.' + IntToStr(FracPart);
end;

function StressWorkerFunc(Parameter: Pointer): PtrInt;
type
  PPointerArr = ^TPointerArr;
  TPointerArr = array[0..65535] of Pointer;
  PHandleArr = ^THandleArr;
  THandleArr = array[0..65535] of TScriptHandle;
var
  Ctx: PStressWorkerCtx;
  I: LongWord;
  BaseAddr: PtrUInt;
  P: Pointer;
  H, H2: TScriptHandle;
  SharedIdx: LongWord;
  SharedPtrs: PPointerArr;
  SharedHandles: PHandleArr;
  LocalHandles: array of TScriptHandle;
  LocalPtrs: array of Pointer;
begin
  Ctx := PStressWorkerCtx(Parameter);
  if FastCurrentThreadId <> GetCurrentThreadId then
    Inc(Ctx^.Errors);
  SharedPtrs := PPointerArr(Ctx^.SharedPtrs);
  SharedHandles := PHandleArr(Ctx^.SharedHandles);
  SetLength(LocalHandles, Ctx^.OpsPerThread);
  SetLength(LocalPtrs, Ctx^.OpsPerThread);

  {$IFDEF CPUX86_64}
  BaseAddr := PtrUInt($00007F0000000000) + PtrUInt(Ctx^.ThreadIndex + 1) * PtrUInt($0000001000000000);
  {$ELSE}
  BaseAddr := PtrUInt($10000000) + PtrUInt(Ctx^.ThreadIndex + 1) * PtrUInt($08000000);
  {$ENDIF}

  for I := 0 to Ctx^.OpsPerThread - 1 do
  begin
    P := Pointer(BaseAddr + PtrUInt(I + 1) * 16);
    LocalPtrs[I] := P;
    H := Ctx^.Table.GetOrRegisterHandle(P, Byte(Ctx^.ThreadIndex + 1));
    if H <= 0 then
      Inc(Ctx^.Errors);
    H2 := Ctx^.Table.GetOrRegisterHandle(P);
    if H2 <> H then
      Inc(Ctx^.Errors);
    if Ctx^.Table.ResolveHandle(H) <> P then
      Inc(Ctx^.Errors);
    LocalHandles[I] := H;

    { Interleave concurrent shared-table reads }
    SharedIdx := I mod Ctx^.SharedCount;
    if Ctx^.Table.ResolveHandle(SharedHandles^[SharedIdx]) <> SharedPtrs^[SharedIdx] then
      Inc(Ctx^.Errors);
  end;

  for I := 0 to Ctx^.OpsPerThread - 1 do
  begin
    if (I and 1) = 0 then
    begin
      if not Ctx^.Table.UnregisterHandle(LocalHandles[I]) then
        Inc(Ctx^.Errors);
    end
    else
    begin
      if not Ctx^.Table.UnregisterPointer(LocalPtrs[I]) then
        Inc(Ctx^.Errors);
    end;
    if Ctx^.Table.ResolveHandle(LocalHandles[I]) <> nil then
      Inc(Ctx^.Errors);
  end;

  Result := 0;
end;

function RunScriptHandleTableSelfTest(out SummaryReport: string): Boolean;
var
  Bench: TScriptHandleBenchmarkResult;
begin
  Result := RunScriptHandleTableSelfTest(SummaryReport, Bench);
end;

function RunScriptHandleTableSelfTest(out SummaryReport: string;
  out BenchResult: TScriptHandleBenchmarkResult): Boolean;
const
  cBenchCount       = LongWord(100000);
  cSmallBenchCount  = LongWord(1000);
  cSmallLookupReps  = LongWord(100); { 1000 * 100 = 100,000 lookups }
  cClusterCount     = LongWord(10000);
  cGenCycles        = LongWord(2100); { Exceeds 2,047 to prove wraparound }
  cStressThreads    = 4;
  cStressOpsPerThr  = LongWord(4000);
  cStressSharedCnt  = LongWord(256);
var
  Passed: Integer;
  Failed: Integer;
  Tbl: TScriptHandleTable;
  BenchTbl: TScriptHandleTable;
  SmallTbl: TScriptHandleTable;
  Freq: Int64;
  T0, T1: Int64;

  { Test 1..5 locals }
  SentinelOk: Boolean;
  P1, P2, P3, ResolvedPtr: Pointer;
  H1, H2, H3, PrevH, CurH: TScriptHandle;
  TagOut: Byte;
  IsObjOut: Boolean;
  EntObj: TTestScriptEntity;
  UnitObj: TTestScriptUnit;
  GuiObj: TTestScriptGui;
  HEnt, HUnit, HGui, HRaw: TScriptHandle;
  GenOk: Boolean;
  SawMaxGen, SawWrapTo1: Boolean;
  Cycle: LongWord;
  ExpectedGen: Word;
  Stats: TScriptHandleTableStats;

  { Test 6 cluster integrity locals }
  ClusterPtrs: array of Pointer;
  ClusterHandles: array of TScriptHandle;
  ClusterNewHandles: array of TScriptHandle;
  ClusterOk: Boolean;
  I: LongWord;

  { Test 7 concurrency locals }
  StressSharedPtrs: array of Pointer;
  StressSharedHandles: array of TScriptHandle;
  WorkerCtxs: array[0..cStressThreads - 1] of TStressWorkerCtx;
  WorkerHandles: array[0..cStressThreads - 1] of THandle;
  WorkerId: TWorkerThreadId;
  StartedCount: Integer;
  W: Integer;
  TotalThreadErrors: LongWord;
  ThreadOk: Boolean;

  { Test 8 100k benchmark locals }
  BenchPtrs: array of Pointer;
  BenchHandles: array of TScriptHandle;
  SmallPtrs: array of Pointer;
  SmallHandles: array of TScriptHandle;
  BenchOk: Boolean;
  Rep: LongWord;
  HitCount: LongWord;
  StaleRejectCount: LongWord;
  BaseAddr: PtrUInt;
  ElapsedMs: Double;

  procedure Check(Condition: Boolean; const Name, Detail: string);
  begin
    if Condition then
    begin
      Inc(Passed);
      SummaryReport := SummaryReport + '  [PASS] ' + Name + ' (' + Detail + ')' + cCRLF;
    end
    else
    begin
      Inc(Failed);
      SummaryReport := SummaryReport + '  [FAIL] ' + Name + ' (' + Detail + ')' + cCRLF;
    end;
  end;

  function TicksToMs(DeltaTicks: Int64): Double;
  begin
    if Freq > 0 then
      Result := (DeltaTicks * 1000.0) / Freq
    else
      Result := 0.0;
  end;

begin
  Passed := 0;
  Failed := 0;
  FillChar(BenchResult, SizeOf(BenchResult), 0);
  QueryPerformanceFrequency(Freq);

  SummaryReport :=
    '=== XScriptHandleTable Self-Test & Benchmark (' + SCRIPT_HANDLE_ARCH +
    ', v' + SCRIPT_HANDLE_TABLE_VERSION + ') ===' + cCRLF;

  { 1. ABI & Sentinel Preservation }
  Tbl := TScriptHandleTable.Create(256, True);
  try
    Check((SizeOf(TScriptHandle) = 4) and (FastCurrentThreadId = GetCurrentThreadId),
      'ABI.HandleSize32Bit', 'SizeOf(TScriptHandle)=' + IntToStr(SizeOf(TScriptHandle)) +
      ', SizeOf(Pointer)=' + IntToStr(SizeOf(Pointer)) +
      ', FastTID=' + IntToStr(FastCurrentThreadId));

    SentinelOk :=
      IsNullHandle(SCRIPT_HANDLE_NIL) and
      (not IsObjectHandle(SCRIPT_HANDLE_NIL)) and
      (not IsSentinelHandle(SCRIPT_HANDLE_NIL)) and
      (Tbl.GetOrRegisterHandle(nil) = 0) and
      (Tbl.RegisterObject(nil) = 0) and
      (Tbl.ResolveHandle(0) = nil) and
      (Tbl.ResolveObject(0) = nil) and
      (not Tbl.UnregisterPointer(nil)) and
      (not Tbl.UnregisterHandle(0));
    Check(SentinelOk, 'Sentinel.NilZero', '0 -> nil preserved');

    SentinelOk :=
      IsGuiLayerSentinel(SCRIPT_HANDLE_GUI_BOTTOM) and
      IsGuiLayerSentinel(SCRIPT_HANDLE_GUI_INPUT) and
      IsGuiLayerSentinel(SCRIPT_HANDLE_GUI_TOP) and
      IsGuiLayerSentinel(SCRIPT_HANDLE_GUI_ROOT) and
      (not IsGuiLayerSentinel(0)) and
      (not IsGuiLayerSentinel(-5)) and
      (not IsObjectHandle(-1)) and (not IsObjectHandle(-4)) and
      (Tbl.ResolveHandle(-1) = nil) and (Tbl.ResolveHandle(-2) = nil) and
      (Tbl.ResolveHandle(-3) = nil) and (Tbl.ResolveHandle(-4) = nil) and
      (Tbl.ResolveObject(-1) = nil) and (not Tbl.UnregisterHandle(-2));
    Check(SentinelOk, 'Sentinel.GuiLayersNeg1ToNeg4', '-1..-4 never allocated & safely rejected');

    SentinelOk :=
      IsGroupHandle(TScriptHandle(LongWord($80008000))) and
      IsGroupHandle(TScriptHandle(LongWord($80018007))) and
      IsGroupHandle(TScriptHandle(LongWord($FFFF8000))) and
      IsSentinelHandle(TScriptHandle(LongWord($80008000))) and
      (not IsObjectHandle(TScriptHandle(LongWord($80008000)))) and
      (not IsObjectHandle(Low(TScriptHandle))) and
      (Tbl.ResolveHandle(TScriptHandle(LongWord($80008000))) = nil) and
      (Tbl.ResolveHandle(TScriptHandle(LongWord($8007801F))) = nil) and
      (not Tbl.UnregisterHandle(TScriptHandle(LongWord($80008000))));
    Check(SentinelOk, 'Sentinel.GroupHandleBit31', '$8000xxxx negative handles preserved');

    { Invalid positive bit patterns: Gen = 0 or SlotIdx = 0 or out-of-range }
    SentinelOk :=
      (Tbl.ResolveHandle(1) = nil) and
      (Tbl.ResolveHandle($000FFFFF) = nil) and
      (Tbl.ResolveHandle($00100000) = nil) and
      (Tbl.ResolveHandle($7FF00000) = nil) and
      (Tbl.ResolveHandle($001FFFFF) = nil) and
      (not Tbl.IsValidHandle(1)) and
      (not Tbl.IsValidHandle($00100000)) and
      (PackScriptHandle(0, 1) = 0) and
      (PackScriptHandle(1, 0) = 0);
    Check(SentinelOk, 'Sentinel.InvalidPositivePatterns', 'Gen=0 / Slot=0 / OOB rejected');

    { 2. High-address 64-bit / high-bit 32-bit pointer bijection & aliasing immunity }
    {$IFDEF CPUX86_64}
    { Identical low 32 bits ($00000010), distinct upper 32 bits! }
    P1 := Pointer(PtrUInt($0000000100000010));
    P2 := Pointer(PtrUInt($0000000200000010));
    P3 := Pointer(PtrUInt($00007FF123456780));
    {$ELSE}
    { High-bit Win32 LAA pointers (> 2 GiB, bit 31 set) map to positive 31-bit handles }
    P1 := Pointer(PtrUInt($80000010));
    P2 := Pointer(PtrUInt($90000010));
    P3 := Pointer(PtrUInt($FEDCBA90));
    {$ENDIF}

    H1 := Tbl.GetOrRegisterHandle(P1, 7);
    H2 := Tbl.GetOrRegisterHandle(P2, 8);
    H3 := Tbl.GetOrRegisterHandle(P3, 9);

    Check(
      IsObjectHandle(H1) and IsObjectHandle(H2) and IsObjectHandle(H3) and
      (H1 <> H2) and (H2 <> H3) and (H1 <> H3) and
      (Tbl.GetOrRegisterHandle(P1) = H1) and
      (Tbl.GetOrRegisterHandle(P2) = H2) and
      (Tbl.FindHandle(P3) = H3) and
      (Tbl.ResolveHandle(H1) = P1) and
      (Tbl.ResolveHandle(H2) = P2) and
      (Tbl.ResolveHandle(H3) = P3) and
      Tbl.TryResolveHandleEx(H1, ResolvedPtr, TagOut, IsObjOut) and
      (ResolvedPtr = P1) and (TagOut = 7) and (not IsObjOut),
      'Bijection.HighAddressRoundTrip',
      'H1=$' + IntToHex(H1, 8) + ', H2=$' + IntToHex(H2, 8) + ', H3=$' + IntToHex(H3, 8));

    { 3. Type-Safe TObject Resolution & Raw Pointer Isolation }
    EntObj := TTestScriptEntity.Create;
    UnitObj := TTestScriptUnit.Create;
    GuiObj := TTestScriptGui.Create;
    try
      EntObj.EntityId := 101;
      UnitObj.EntityId := 202;
      UnitObj.Health := 500;
      GuiObj.LayerId := 303;

      { Register EntObj first as raw pointer, then upgrade via RegisterObject -> MUST keep same handle }
      HRaw := Tbl.GetOrRegisterHandle(Pointer(EntObj));
      HEnt := Tbl.RegisterObject(EntObj, 11);
      HUnit := Tbl.RegisterObject(UnitObj, 12);
      HGui := Tbl.RegisterObject(GuiObj, 13);

      Check(
        (HRaw = HEnt) and
        IsObjectHandle(HEnt) and IsObjectHandle(HUnit) and IsObjectHandle(HGui) and
        (Tbl.ResolveObject(HEnt, TTestScriptEntity) = EntObj) and
        (Tbl.ResolveObject(HUnit, TTestScriptEntity) = UnitObj) and
        (Tbl.ResolveObject(HUnit, TTestScriptUnit) = UnitObj) and
        (Tbl.ResolveObject(HEnt, TTestScriptUnit) = nil) and
        (Tbl.ResolveObject(HGui, TTestScriptEntity) = nil) and
        (Tbl.ResolveObject(HGui, TTestScriptGui) = GuiObj) and
        (Tbl.DetectObjectClass(HUnit) = TTestScriptUnit) and
        (Tbl.DetectObjectClass(HGui) = TTestScriptGui) and
        { Raw non-object handle H1 must NOT resolve as TObject }
        (Tbl.ResolveObject(H1, nil) = nil) and
        (Tbl.DetectObjectClass(H1) = nil),
        'Objects.TypeSafeResolveAndIsolation',
        'Inheritance checks + DetectObjectClass + raw-ptr isolation OK');

      Check(
        Tbl.UnregisterObject(UnitObj) and
        (Tbl.ResolveObject(HUnit, TTestScriptEntity) = nil) and
        (Tbl.ResolveHandle(HUnit) = nil) and
        (not Tbl.UnregisterObject(UnitObj)) and
        (not Tbl.UnregisterHandle(HUnit)),
        'Objects.UnregisterInvalidatesStale',
        'Double-unregister safely returns False');

      Tbl.UnregisterObject(EntObj);
      Tbl.UnregisterObject(GuiObj);
    finally
      GuiObj.Free;
      UnitObj.Free;
      EntObj.Free;
    end;

    { 4. Clear() Stale Handle Invalidation }
    Tbl.Clear;
    H2 := Tbl.GetOrRegisterHandle(P1);
    Check(
      (Tbl.ResolveHandle(H1) = nil) and
      (H2 > 0) and (H2 <> H1) and
      (Tbl.ResolveHandle(H2) = P1) and
      (Tbl.LiveCount = 1),
      'Lifecycle.ClearBumpsGenerations',
      'Old H1=$' + IntToHex(H1, 8) + ' rejected, new H2=$' + IntToHex(H2, 8));
  finally
    Tbl.Free;
  end;

  { 5. Full 2,047-Generation Wraparound & Stale-Handle Rejection }
  Tbl := TScriptHandleTable.Create(64, True);
  try
    GenOk := True;
    SawMaxGen := False;
    SawWrapTo1 := False;
    PrevH := 0;
    P1 := Pointer(PtrUInt($00000040));
    ExpectedGen := 1;

    for Cycle := 1 to cGenCycles do
    begin
      CurH := Tbl.GetOrRegisterHandle(P1);
      if (CurH <= 0) or
         (ExtractHandleSlot(CurH) <> 1) or
         (ExtractHandleGeneration(CurH) <> ExpectedGen) or
         (CurH = PrevH) or
         (Tbl.ResolveHandle(CurH) <> P1) then
      begin
        GenOk := False;
        Break;
      end;

      if ExpectedGen = SCRIPT_HANDLE_MAX_GEN then
        SawMaxGen := True;
      if (Cycle > SCRIPT_HANDLE_MAX_GEN) and (ExpectedGen = 1) then
        SawWrapTo1 := True;

      if (PrevH <> 0) and (Tbl.ResolveHandle(PrevH) <> nil) then
      begin
        GenOk := False;
        Break;
      end;

      if not Tbl.UnregisterHandle(CurH) then
      begin
        GenOk := False;
        Break;
      end;

      { Immediate stale check }
      if (Tbl.ResolveHandle(CurH) <> nil) or Tbl.UnregisterHandle(CurH) then
      begin
        GenOk := False;
        Break;
      end;

      PrevH := CurH;
      if ExpectedGen >= SCRIPT_HANDLE_MAX_GEN then
        ExpectedGen := 1
      else
        Inc(ExpectedGen);
    end;

    Stats := Tbl.GetStats;
    Check(
      GenOk and SawMaxGen and SawWrapTo1 and (Stats.GenerationWraps = 1) and (Stats.LiveCount = 0),
      'Generations.Wraparound2047To1',
      IntToStr(cGenCycles) + ' cycles on Slot 1, wraps=' + IntToStr(Stats.GenerationWraps));
  finally
    Tbl.Free;
  end;

  { 6. Open-Addressed Backward-Shift Deletion Cluster Integrity (10k churn) }
  Tbl := TScriptHandleTable.Create(128, True);
  try
    SetLength(ClusterPtrs, cClusterCount);
    SetLength(ClusterHandles, cClusterCount);
    SetLength(ClusterNewHandles, cClusterCount);
    ClusterOk := True;

    {$IFDEF CPUX86_64}
    BaseAddr := PtrUInt($0000012300000000);
    {$ELSE}
    BaseAddr := PtrUInt($20000000);
    {$ENDIF}

    for I := 0 to cClusterCount - 1 do
    begin
      ClusterPtrs[I] := Pointer(BaseAddr + PtrUInt(I + 1) * 16);
      ClusterHandles[I] := Tbl.GetOrRegisterHandle(ClusterPtrs[I]);
      if ClusterHandles[I] <= 0 then
        ClusterOk := False;
    end;

    { Delete all odd indices (mix UnregisterPointer & UnregisterHandle) }
    for I := 0 to cClusterCount - 1 do
    begin
      if (I and 1) = 1 then
      begin
        if (I and 2) = 0 then
        begin
          if not Tbl.UnregisterPointer(ClusterPtrs[I]) then
            ClusterOk := False;
        end
        else
        begin
          if not Tbl.UnregisterHandle(ClusterHandles[I]) then
            ClusterOk := False;
        end;
      end;
    end;

    { Verify all even survive intact (both forward & reverse) and all odd are dead }
    for I := 0 to cClusterCount - 1 do
    begin
      if (I and 1) = 0 then
      begin
        if (Tbl.ResolveHandle(ClusterHandles[I]) <> ClusterPtrs[I]) or
           (Tbl.FindHandle(ClusterPtrs[I]) <> ClusterHandles[I]) then
          ClusterOk := False;
      end
      else
      begin
        if (Tbl.ResolveHandle(ClusterHandles[I]) <> nil) or
           (Tbl.FindHandle(ClusterPtrs[I]) <> 0) then
          ClusterOk := False;
      end;
    end;

    { Re-register 5,000 new pointers (reusing freed slots with bumped generations) }
    for I := 0 to cClusterCount - 1 do
    begin
      if (I and 1) = 1 then
      begin
        P1 := Pointer(BaseAddr + PtrUInt($10000000) + PtrUInt(I + 1) * 16);
        ClusterNewHandles[I] := Tbl.GetOrRegisterHandle(P1);
        if (ClusterNewHandles[I] <= 0) or
           (ClusterNewHandles[I] = ClusterHandles[I]) or
           (Tbl.ResolveHandle(ClusterHandles[I]) <> nil) or
           (Tbl.ResolveHandle(ClusterNewHandles[I]) <> P1) then
          ClusterOk := False;
      end;
    end;

    Check(ClusterOk and (Tbl.LiveCount = cClusterCount),
      'HashTable.BackwardShiftChurn10k',
      'Live=' + IntToStr(Tbl.LiveCount) + ', Rehashes=' + IntToStr(Tbl.GetStats.RehashCount));
  finally
    Tbl.Free;
  end;

  { 7. Multi-Threaded Concurrency Stress Test (4 concurrent threads) }
  Tbl := TScriptHandleTable.Create(512, True);
  try
    SetLength(StressSharedPtrs, cStressSharedCnt);
    SetLength(StressSharedHandles, cStressSharedCnt);
    for I := 0 to cStressSharedCnt - 1 do
    begin
      StressSharedPtrs[I] := Pointer(PtrUInt($00400000) + PtrUInt(I + 1) * 32);
      StressSharedHandles[I] := Tbl.GetOrRegisterHandle(StressSharedPtrs[I]);
    end;

    StartedCount := 0;
    for W := 0 to cStressThreads - 1 do
    begin
      WorkerCtxs[W].Table := Tbl;
      WorkerCtxs[W].ThreadIndex := LongWord(W);
      WorkerCtxs[W].OpsPerThread := cStressOpsPerThr;
      WorkerCtxs[W].SharedPtrs := @StressSharedPtrs[0];
      WorkerCtxs[W].SharedHandles := @StressSharedHandles[0];
      WorkerCtxs[W].SharedCount := cStressSharedCnt;
      WorkerCtxs[W].Errors := 0;

      WorkerId := 0;
      WorkerHandles[W] := THandle(BeginThread(nil, 0, @StressWorkerFunc,
        @WorkerCtxs[W], 0, WorkerId));
      if WorkerHandles[W] <> 0 then
        Inc(StartedCount);
    end;

    if StartedCount > 0 then
      WaitForMultipleObjects(DWORD(StartedCount), @WorkerHandles[0], True, 30000);

    TotalThreadErrors := 0;
    for W := 0 to cStressThreads - 1 do
    begin
      if WorkerHandles[W] <> 0 then
        CloseHandle(WorkerHandles[W]);
      Inc(TotalThreadErrors, WorkerCtxs[W].Errors);
    end;

    ThreadOk := (StartedCount = cStressThreads) and (TotalThreadErrors = 0) and
                (Tbl.LiveCount = cStressSharedCnt);
    for I := 0 to cStressSharedCnt - 1 do
      if Tbl.ResolveHandle(StressSharedHandles[I]) <> StressSharedPtrs[I] then
        ThreadOk := False;

    Check(ThreadOk,
      'Concurrency.MultiThreadStress',
      IntToStr(cStressThreads) + ' threads x ' + IntToStr(cStressOpsPerThr) +
      ' reg/resolve/unreg ops, errors=' + IntToStr(TotalThreadErrors) +
      ', SRWLock=' + BoolToStr(Tbl.UsesSRWLock, True));
  finally
    Tbl.Free;
  end;

  { 8. 100,000-Handle Throughput & O(1) Latency Benchmark }
  SmallTbl := TScriptHandleTable.Create(2048, True);
  BenchTbl := TScriptHandleTable.Create(SCRIPT_HANDLE_DEFAULT_CAPACITY, True);
  try
    BenchOk := True;
    BenchResult.ItemCount := cBenchCount;
    BenchResult.ForwardLookupSmallN := cSmallBenchCount;
    BenchResult.UsesSRWLock := BenchTbl.UsesSRWLock;

    { 8a. Small-table baseline (N = 1,000, 100,000 lookups) for O(1) scaling comparison }
    SetLength(SmallPtrs, cSmallBenchCount);
    SetLength(SmallHandles, cSmallBenchCount);
    {$IFDEF CPUX86_64}
    BaseAddr := PtrUInt($00007FF010000000);
    {$ELSE}
    BaseAddr := PtrUInt($30000000);
    {$ENDIF}
    for I := 0 to cSmallBenchCount - 1 do
    begin
      SmallPtrs[I] := Pointer(BaseAddr + PtrUInt(I + 1) * 32);
      SmallHandles[I] := SmallTbl.GetOrRegisterHandle(SmallPtrs[I]);
    end;

    HitCount := 0;
    QueryPerformanceCounter(T0);
    for Rep := 1 to cSmallLookupReps do
      for I := 0 to cSmallBenchCount - 1 do
        if SmallTbl.ResolveHandle(SmallHandles[I]) = SmallPtrs[I] then
          Inc(HitCount);
    QueryPerformanceCounter(T1);
    ElapsedMs := TicksToMs(T1 - T0);
    BenchResult.ForwardLookupSmallNsPerOp :=
      (ElapsedMs * 1000000.0) / (cSmallBenchCount * cSmallLookupReps);
    if HitCount <> cSmallBenchCount * cSmallLookupReps then
      BenchOk := False;

    { 8b. 100,000 registrations (organic dynamic growth from default 4,096!) }
    SetLength(BenchPtrs, cBenchCount);
    SetLength(BenchHandles, cBenchCount);
    {$IFDEF CPUX86_64}
    BaseAddr := PtrUInt($00007FF040000000);
    {$ELSE}
    BaseAddr := PtrUInt($40000000);
    {$ENDIF}
    for I := 0 to cBenchCount - 1 do
      BenchPtrs[I] := Pointer(BaseAddr + PtrUInt(I + 1) * 32);

    QueryPerformanceCounter(T0);
    for I := 0 to cBenchCount - 1 do
    begin
      BenchHandles[I] := BenchTbl.GetOrRegisterHandle(BenchPtrs[I]);
      if BenchHandles[I] <= 0 then
        BenchOk := False;
    end;
    QueryPerformanceCounter(T1);
    BenchResult.RegisterTotalMs := TicksToMs(T1 - T0);
    BenchResult.RegisterNsPerOp := (BenchResult.RegisterTotalMs * 1000000.0) / cBenchCount;

    { 8c. 100,000 idempotent reverse lookups (GetOrRegisterHandle on existing pointers) }
    HitCount := 0;
    QueryPerformanceCounter(T0);
    for I := 0 to cBenchCount - 1 do
      if BenchTbl.GetOrRegisterHandle(BenchPtrs[I]) = BenchHandles[I] then
        Inc(HitCount);
    QueryPerformanceCounter(T1);
    BenchResult.ReverseLookupTotalMs := TicksToMs(T1 - T0);
    BenchResult.ReverseLookupNsPerOp :=
      (BenchResult.ReverseLookupTotalMs * 1000000.0) / cBenchCount;
    if HitCount <> cBenchCount then
      BenchOk := False;

    { 8d. 100,000 forward lookups at N = 100,000 (100x larger table than 8a) }
    HitCount := 0;
    QueryPerformanceCounter(T0);
    for I := 0 to cBenchCount - 1 do
      if BenchTbl.ResolveHandle(BenchHandles[I]) = BenchPtrs[I] then
        Inc(HitCount);
    QueryPerformanceCounter(T1);
    BenchResult.ForwardLookupTotalMs := TicksToMs(T1 - T0);
    BenchResult.ForwardLookupLargeNsPerOp :=
      (BenchResult.ForwardLookupTotalMs * 1000000.0) / cBenchCount;
    if HitCount <> cBenchCount then
      BenchOk := False;

    { 8e. 100,000 unregistrations }
    HitCount := 0;
    QueryPerformanceCounter(T0);
    for I := 0 to cBenchCount - 1 do
      if BenchTbl.UnregisterPointer(BenchPtrs[I]) then
        Inc(HitCount);
    QueryPerformanceCounter(T1);
    BenchResult.UnregisterTotalMs := TicksToMs(T1 - T0);
    BenchResult.UnregisterNsPerOp :=
      (BenchResult.UnregisterTotalMs * 1000000.0) / cBenchCount;
    if (HitCount <> cBenchCount) or (BenchTbl.LiveCount <> 0) then
      BenchOk := False;

    { 8f. 100,000 stale-handle rejections }
    StaleRejectCount := 0;
    QueryPerformanceCounter(T0);
    for I := 0 to cBenchCount - 1 do
      if BenchTbl.ResolveHandle(BenchHandles[I]) = nil then
        Inc(StaleRejectCount);
    QueryPerformanceCounter(T1);
    BenchResult.StaleRejectTotalMs := TicksToMs(T1 - T0);
    BenchResult.StaleRejectNsPerOp :=
      (BenchResult.StaleRejectTotalMs * 1000000.0) / cBenchCount;
    if StaleRejectCount <> cBenchCount then
      BenchOk := False;

    Stats := BenchTbl.GetStats;
    Check(BenchOk,
      'Benchmark.100kScaleAndO1Latency',
      'Reg=' + FormatFloat2(BenchResult.RegisterNsPerOp) + ' ns/op (' +
      FormatFloat2(BenchResult.RegisterTotalMs) + ' ms), ' +
      'RevMap=' + FormatFloat2(BenchResult.ReverseLookupNsPerOp) + ' ns/op, ' +
      'Resolve@1k=' + FormatFloat2(BenchResult.ForwardLookupSmallNsPerOp) + ' ns/op, ' +
      'Resolve@100k=' + FormatFloat2(BenchResult.ForwardLookupLargeNsPerOp) + ' ns/op, ' +
      'Unreg=' + FormatFloat2(BenchResult.UnregisterNsPerOp) + ' ns/op, ' +
      'StaleRej=' + FormatFloat2(BenchResult.StaleRejectNsPerOp) + ' ns/op, ' +
      'Peak=' + IntToStr(Stats.PeakLiveCount));
  finally
    BenchTbl.Free;
    SmallTbl.Free;
  end;

  { 9. Global singleton smoke test }
  P1 := Pointer(PtrUInt($00005550));
  H1 := ScriptPtrToHandle(P1);
  Check(
    (GlobalScriptHandleTable <> nil) and
    IsObjectHandle(H1) and
    (ScriptHandleToPtr(H1) = P1) and
    ScriptUnregisterPtr(P1) and
    (ScriptHandleToPtr(H1) = nil),
    'Global.SingletonWrappers',
    'GlobalScriptHandleTable ready, SRWLock=' +
    BoolToStr(GlobalScriptHandleTable.UsesSRWLock, True));

  SummaryReport := SummaryReport +
    'Summary: ' + IntToStr(Passed) + ' passed, ' + IntToStr(Failed) + ' failed.' + cCRLF;
  Result := (Failed = 0);
end;

initialization
  ResolveSRWLockAPIs;
  gGlobalScriptHandleTable := TScriptHandleTable.Create(SCRIPT_HANDLE_DEFAULT_CAPACITY, True);

finalization
  FreeAndNil(gGlobalScriptHandleTable);

end.
